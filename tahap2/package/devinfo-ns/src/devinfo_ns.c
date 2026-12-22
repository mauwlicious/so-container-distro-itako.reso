// SPDX-License-Identifier: GPL-2.0
#include <linux/module.h>
#include <linux/miscdevice.h>
#include <linux/fs.h>
#include <linux/slab.h>
#include <linux/mutex.h>
#include <linux/uaccess.h>
#include <linux/string.h>
#include <linux/sched.h>
#include <linux/pid.h>
#include <linux/cred.h>
#include <linux/nsproxy.h>
#include <linux/utsname.h>
#include <linux/ipc_namespace.h>
#include <linux/pid_namespace.h>
#include <linux/user_namespace.h>
#include <linux/cgroup.h>
#include <net/net_namespace.h>
#define DEV_NAME    "itakoreso"
#define GROUP_TOKEN "0810"
#define BUF_SZ      1024

struct devinfo_ctx {
    struct mutex lock;
    char *buf;
    size_t len;
};

static void build_info(struct devinfo_ctx *c, int pid)
{
    struct task_struct *t;
    struct nsproxy *ns;
    unsigned int uts = 0, ipc = 0, net = 0, cgns = 0, pidns = 0, usrns = 0;
    char comm[TASK_COMM_LEN] = "?";
    char *cg;

    rcu_read_lock();
    t = pid_task(find_vpid(pid), PIDTYPE_PID);
    if (t) {
        get_task_struct(t);
        pidns = task_active_pid_ns(t)->ns.inum;
        usrns = __task_cred(t)->user_ns->ns.inum;
    }
    rcu_read_unlock();

    if (!t) {
        c->len = scnprintf(c->buf, BUF_SZ,
                           "[%s] PID %d tidak ditemukan\n", GROUP_TOKEN, pid);
        return;
    }

    task_lock(t);
    ns = t->nsproxy;
    if (ns) {
        uts  = ns->uts_ns->ns.inum;
        ipc  = ns->ipc_ns->ns.inum;
        net  = ns->net_ns->ns.inum;
        cgns = ns->cgroup_ns->ns.inum;
    }
    task_unlock(t);

    get_task_comm(comm, t);
    cg = kzalloc(256, GFP_KERNEL);
    if (cg) { rcu_read_lock(); if (cgroup_path(task_dfl_cgroup(t), cg, 256) < 0) strscpy(cg, "?", 256); rcu_read_unlock(); }
        strscpy(cg, "?", 256);

    c->len = scnprintf(c->buf, BUF_SZ,
                       "[%s] info proses PID=%d (%s)\n"
                       "uts_ns=%u ipc_ns=%u pid_ns=%u net_ns=%u user_ns=%u cgroup_ns=%u\n"
                       "cgroup=%s\n",
                       GROUP_TOKEN, pid, comm,
                       uts, ipc, pidns, net, usrns, cgns,
                       cg ? cg : "?");

    kfree(cg);
    put_task_struct(t);
}

static int dev_open(struct inode *inode, struct file *f)
{
    struct devinfo_ctx *c = kzalloc(sizeof(*c), GFP_KERNEL);
    if (!c)
        return -ENOMEM;

    c->buf = kzalloc(BUF_SZ, GFP_KERNEL);
    if (!c->buf) {
        kfree(c);
        return -ENOMEM;
    }

    mutex_init(&c->lock);
    c->len = scnprintf(c->buf, BUF_SZ,
                       "[%s] tulis PID ke /dev/%s lalu baca hasilnya\n",
                       GROUP_TOKEN, DEV_NAME);
    f->private_data = c;
    return 0;
}

static ssize_t dev_write(struct file *f, const char __user *ubuf,
                         size_t count, loff_t *ppos)
{
    struct devinfo_ctx *c = f->private_data;
    char kbuf[16];
    int pid, ret;

    if (count == 0 || count >= sizeof(kbuf))
        return -EINVAL;
    if (copy_from_user(kbuf, ubuf, count))
        return -EFAULT;

    kbuf[count] = '\0';
    ret = kstrtoint(strim(kbuf), 10, &pid);
    if (ret)
        return ret;

    mutex_lock(&c->lock);
    build_info(c, pid);
    mutex_unlock(&c->lock);
    return count;
}

static ssize_t dev_read(struct file *f, char __user *ubuf,
                        size_t count, loff_t *ppos)
{
    struct devinfo_ctx *c = f->private_data;
    ssize_t r;

    mutex_lock(&c->lock);
    r = simple_read_from_buffer(ubuf, count, ppos, c->buf, c->len);
    mutex_unlock(&c->lock);
    return r;
}

static int dev_release(struct inode *inode, struct file *f)
{
    struct devinfo_ctx *c = f->private_data;
    kfree(c->buf);
    kfree(c);
    return 0;
}

static const struct file_operations devinfo_fops = {
    .owner   = THIS_MODULE,
    .open    = dev_open,
    .read    = dev_read,
    .write   = dev_write,
    .release = dev_release,
};

static struct miscdevice devinfo_misc = {
    .minor = MISC_DYNAMIC_MINOR,
    .name  = DEV_NAME,
    .fops  = &devinfo_fops,
    .mode  = 0666,
};

static int __init devinfo_init(void)
{
    int ret = misc_register(&devinfo_misc);
    if (ret)
        return ret;
    pr_info("[%s] /dev/%s terdaftar\n", GROUP_TOKEN, DEV_NAME);
    return 0;
}

static void __exit devinfo_exit(void)
{
    misc_deregister(&devinfo_misc);
    pr_info("[%s] /dev/%s dilepas\n", GROUP_TOKEN, DEV_NAME);
}

module_init(devinfo_init);
module_exit(devinfo_exit);
MODULE_LICENSE("GPL");
MODULE_DESCRIPTION("Info namespace/cgroup proses Kelompok 5");

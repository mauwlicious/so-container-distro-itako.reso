cat > external.mk << 'EOF'
include $(sort $(wildcard $(BR2_EXTERNAL_CONTAINER_PATH)/package/*/*.mk))
EOF

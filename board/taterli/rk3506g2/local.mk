# Keep the user-mode SDK and client in sync with the local OP-TEE source,
# a sibling of this tree. Pass OPTEE_OS_OVERRIDE_SRCDIR=... (and the
# client equivalent) on the make command line to use another checkout.
OPTEE_OS_OVERRIDE_SRCDIR ?= $(abspath $(TOPDIR)/../tf-a/optee_os)
OPTEE_CLIENT_OVERRIDE_SRCDIR ?= $(abspath $(TOPDIR)/../tf-a/optee_client)

# Buildroot builds only the ARM TA SDK. The core itself is built
# separately, so skip the core build dependencies here.
ifeq ($(BR2_TARGET_OPTEE_OS_CORE),)
override OPTEE_OS_DEPENDENCIES = toolchain
endif

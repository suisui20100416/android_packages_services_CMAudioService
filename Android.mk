# Copyright (C) 2016 The CyanogenMod Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

LOCAL_PATH:= $(call my-dir)

#
# CM Audio Service
#
include $(CLEAR_VARS)

LOCAL_PACKAGE_NAME := CMAudioService

LOCAL_STATIC_JAVA_LIBRARIES := org.cyanogenmod.platform.internal

LOCAL_SRC_FILES := $(call all-java-files-under, src)

LOCAL_RESOURCE_DIR := $(LOCAL_PATH)/res

LOCAL_PROGUARD_ENABLED := disabled

LOCAL_JNI_SHARED_LIBRARIES := libcmaudio_jni

LOCAL_PRIVILEGED_MODULE := true

# CM_AGS_W09: 上游在非 test-keys 构建时使用 Cyanogen 私有 cyngn-priv-app
# 密钥（社区自编译无法获得，且与其它系统应用密钥不一致）。自编译 ROM
# 统一使用 PRODUCT_DEFAULT_DEV_CERTIFICATE（本设备为 releasekey）。
# LOCAL_CERTIFICATE := cyngn-priv-app

include $(BUILD_PACKAGE)

ifeq ($(strip $(LOCAL_PACKAGE_OVERRIDES)),)

# make jni
include $(call all-makefiles-under, $(LOCAL_PATH))

endif

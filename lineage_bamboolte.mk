$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

$(call inherit-product, device/qcom/msm8909-common/ril.mk)
$(call inherit-product, vendor/qcom/msm8909-common/msm8909-ril-vendor.mk)

$(call inherit-product, device/lenovo/bamboo/bamboo.mk)

$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

PRODUCT_PACKAGES += \
    Msm8909OverlayLteData \
    Msm8909OverlayLteVoice \
    Msm8909OverlayLteSystemUI

PRODUCT_COPY_FILES += \
    vendor/lenovo/bamboo/proprietary/vendor/lib/libtime_genoff.so:$(TARGET_COPY_OUT_VENDOR)/lib/libtime_genoff.so

PRODUCT_CHARACTERISTICS := tablet

PRODUCT_GMS_CLIENTID_BASE := android-lenovo
PRODUCT_NAME := lineage_bamboolte
PRODUCT_DEVICE := bamboolte
PRODUCT_BRAND := lenovo
PRODUCT_MANUFACTURER := Lenovo
PRODUCT_MODEL := Lenovo Yoga Tab 3 8 LTE

PRODUCT_BUILD_PROP_OVERRIDES += \
    PRIVATE_BUILD_DESC="msm8909-user 6.0.1 MMB29M YT3-850M_USR_S126_190311_Q1241_ROW release-keys"

BUILD_FINGERPRINT := Lenovo/YT3-850M/YT3-850M:6.0.1/MMB29M/YT3-850M_USR_S126_190311_Q1241_ROW:user/release-keys

PRODUCT_PROPERTY_OVERRIDES += \
    ro.lenovo.sim=single \
    ro.lenovo.signalbars=four

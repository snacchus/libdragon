BUILD_DIR=build
include $(N64_INST)/include/n64.mk

src = mgfxmodeltest.c
assets_png = $(wildcard assets/*.png)
assets_glb = $(wildcard assets/*.glb)

assets_conv = $(addprefix filesystem/,$(notdir $(assets_png:%.png=%.sprite))) \
			  $(addprefix filesystem/,$(notdir $(assets_glb:%.glb=%.mgfx)))

MKSPRITE_FLAGS ?=

all: mgfxmodeltest.z64

filesystem/%.sprite: assets/%.png
	@mkdir -p $(dir $@)
	@echo "    [SPRITE] $@"
	@$(N64_MKSPRITE) --compress -o "$(dir $@)" "$<"

filesystem/%.mgfx: assets/%.glb
	@mkdir -p $(dir $@)
	@echo "    [MODEL] $@"
	@$(N64_MKMODEL) --compress 0 -o "$(dir $@)" "$<"

$(BUILD_DIR)/mgfxmodeltest.dfs: $(assets_conv)
$(BUILD_DIR)/mgfxmodeltest.elf: $(src:%.c=$(BUILD_DIR)/%.o)

mgfxmodeltest.z64: N64_ROM_TITLE="Mgfx model test"
mgfxmodeltest.z64: $(BUILD_DIR)/mgfxmodeltest.dfs

clean:
	rm -rf $(BUILD_DIR) filesystem/ mgfxmodeltest.z64

-include $(wildcard $(BUILD_DIR)/*.d)

.PHONY: all clean

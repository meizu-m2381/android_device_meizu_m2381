// Copyright 2025 The LineageOS Project.
// SPDX-License-Identifier: Apache-2.0

package mkdir

import (
	"android/soong/android"
	"path/filepath"
)

func MkdirFactory() android.Module {
	module := &Mkdir{}
	module.AddProperties(&module.properties)
	android.InitAndroidArchModule(module, android.DeviceSupported, android.MultilibCommon)
	return module
}

type MkdirProperties struct {
	Dir string `android:"arch_variant"`
}

type Mkdir struct {
	android.ModuleBase

	properties MkdirProperties

	installDir android.InstallPath
	output     android.ModuleOutPath
}

func (this *Mkdir) GenerateAndroidBuildActions(ctx android.ModuleContext) {
	if filepath.Clean(this.properties.Dir) != this.properties.Dir {
		ctx.PropertyErrorf("dir", "Should be a clean filepath")
		return
	}

	out := android.PathForModuleOut(ctx, "out.txt")
	android.WriteFileRuleVerbatim(ctx, out, "")
	this.output = out

	this.installDir = android.PathForModuleInstall(ctx, "", this.properties.Dir)
}

func (this *Mkdir) AndroidMkEntries() []android.AndroidMkEntries {
	return []android.AndroidMkEntries{{
		Class:      "FAKE",
		OutputFile: android.OptionalPathForPath(this.output),
		Include:    "device/meizu/m2381/configs/aosp/soong_mkdir/mkdir.mk",
		ExtraEntries: []android.AndroidMkExtraEntriesFunc{
			func(ctx android.AndroidMkExtraEntriesContext, entries *android.AndroidMkEntries) {
				entries.SetString("LOCAL_SOONG_INSTALL_DIR", this.installDir.String())
			},
		},
	}}
}

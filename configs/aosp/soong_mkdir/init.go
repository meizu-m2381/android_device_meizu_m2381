// Copyright 2025 The LineageOS Project.
// SPDX-License-Identifier: Apache-2.0

package mkdir

import (
	"android/soong/android"
)

var pctx = android.NewPackageContext("m2381/soong/mkdir")

func init() {
	RegisterBuildComponents(android.InitRegistrationContext)
}

func RegisterBuildComponents(ctx android.RegistrationContext) {
	ctx.RegisterModuleType("mkdir", MkdirFactory)
}

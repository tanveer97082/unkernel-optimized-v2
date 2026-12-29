# SPDX-License-Identifier: GPL-2.0-or-later
# Copyright (C) 2026 Aditya Salunkhe
# The pins every android release shares (release.sh sources them first): the
# preinstalled apps and microG. Each release's image pins: versions/R/version.sh.

# The preinstalled apps: F-Droid's builds as $ANDROID_APPS_URL/FILE serves
# them, each "FILE SHA256" (sources linked from f-droid.org/packages/PACKAGE).
# F-Droid keeps an app's newest versions in its repo and moves older ones to
# its archive, $ANDROID_APPS_ARCHIVE_URL/FILE, where the build then gets it.
# Calculator, Notes and File Manager (Fossify) and Etar: GPL-3.0 or later,
# as F-Droid signed them. Fennec F-Droid 160.0.1 (MPL-2.0): the default
# browser, its native libraries extracted into the image and its APK changed and signed again (apk-edits).
# Aurora Store 77 (GPL-3.0 or later), as F-Droid signed it.
ANDROID_APPS_URL="https://f-droid.org/repo"
ANDROID_APPS_ARCHIVE_URL="https://f-droid.org/archive"
ANDROID_APPS=()
# No preinstalled F-Droid apps: keeps image small and RAM low for app review.
# ANDROID_APPS_LIBS stays empty too.
ANDROID_APPS_LIBS=()

# No privileged microG apps: GmsCore and Aurora Store stay out, so no
# background Play Services run and RAM stays low.
ANDROID_PRIV_APPS_URL=""
ANDROID_PRIV_APPS=()
ANDROID_PRIV_APPS_LIBS=()

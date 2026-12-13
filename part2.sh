#!/bin/bash
#
#Copyright 2021-2024 yangxu52<https://github.com/yangxu52>
#
#Licensed under the Apache License, Version 2.0 (the "License");
#you may not use this file except in compliance with the License.
#You may obtain a copy of the License at
#
#    http://www.apache.org/licenses/LICENSE-2.0
#
#Unless required by applicable law or agreed to in writing, software
#distributed under the License is distributed on an "AS IS" BASIS,
#WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
#See the License for the specific language governing permissions and
#limitations under the License.

set -euo pipefail

echo '替换jerrykuku的luci argon主题'
# rm -rf feeds/luci/themes/luci-theme-argon
# git clone -b master --single-branch https://github.com/jerrykuku/luci-theme-argon feeds/luci/themes/luci-theme-argon
echo '=========Replace luci theme argon OK!========='

echo '替换golang到1.27.x'
rm -rf feeds/packages/lang/golang
git clone --depth=1 -b 27.x --single-branch https://github.com/sbwml/packages_lang_golang feeds/packages/lang/golang
echo '=========Replace golang OK!========='

echo '替换Passwall软件'
pw_tmp="$(mktemp -d)"
trap 'rm -rf "$pw_tmp"' EXIT
git clone --depth=1 -b main --single-branch https://github.com/Openwrt-Passwall/openwrt-passwall "$pw_tmp/openwrt-passwall"
test -d "$pw_tmp/openwrt-passwall/luci-app-passwall"
rm -rf feeds/luci/applications/luci-app-passwall
cp -a "$pw_tmp/openwrt-passwall/luci-app-passwall" feeds/luci/applications/
rm -rf "$pw_tmp"
trap - EXIT
echo '=========Replace passwall source OK!========='

echo '修改Passwall检测规则'
#sed -i 's/socket" "iptables-mod-//g' feeds/luci/applications/luci-app-passwall/root/usr/share/passwall/app.sh
echo '=========ALTER passwall denpendcies check OK!========='

echo '升级 Rust 语言环境到 1.95.x'
rm -rf feeds/packages/lang/rust
git clone --depth=1 -b 1.95.x --single-branch https://github.com/yangxu52/openwrt-rust-backports feeds/packages/lang/rust
echo '<<< Completed Replace Rust 1.95.x <<<'

echo '刷新本地软件源索引'
./scripts/feeds update -i packages
./scripts/feeds update -i luci

# set -euo pipefail
# CONFIG_GENERATE="package/base-files/files/bin/config_generate"
# MTWIFI_SH="package/mtk/applications/mtwifi-cfg/files/mtwifi.sh"

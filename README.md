# DOIOS

Aarch64用お遊びOS

## 対応デバイス

- QEMU virt

## ビルドに必要なツール

- meson（1.3.0以降）

## ビルド方法

```
git clone git@github.com:HayatoDoi/doios.git
cd doios
./configure
meson setup --cross-file aarch64.ini build
cd build
ninja
```

# DOIOS

お勉強用 ミニミニLinux

## 対応デバイス

- QEMU-AARCH64 virt

## ビルドソフトウェア

sudo apt install bison flex libssl-dev libgnutls28-dev bc libncurses-dev bzip2 dosfstools mtools gcc make

## ビルド方法

ソースコードのダウンロード
```
git clone git@github.com:HayatoDoi/doios.git
cd doios
```

環境変数の読み込み
```
source env.sh
```

ブートローダーのビルド
```
cd ${TOP_DIR}/u-boot-2025.10
make distclean
make qemu_arm64_defconfig
make -j$(nproc)
```

Linuxのビルド
```
cd ${TOP_DIR}/linux-6.18
make distclean
make defconfig
make -j$(nproc) Image
```

ルートファイルシステムのビルド
```
cd ${TOP_DIR}/busybox-1_36_1
make distclean
make defconfig
sed -i 's/^# CONFIG_STATIC .*/CONFIG_STATIC=y/' .config
make -j$(nproc)
make install
```

initスクリプトの追加
```
cd ${TOP_DIR}/busybox-1_36_1/_install/
mkdir -p dev proc sys
mkdir -p etc/init.d
cat <<EOF > init
#!/bin/sh
mount -t proc none /proc
mount -t sysfs none /sys
mount -t devtmpfs none /dev
echo "Welcome to DOIOS (QEMU ARM64 virt)!"
exec /bin/sh
EOF
chmod +x init
```

Flashイメージの作成
```
cd ${TOP_DIR}
qemu-img create -f raw flash.img 64M
dd if=u-boot-2025.10/u-boot.bin of=flash.img conv=notrunc
```

USBイメージの作成
```
cd ${TOP_DIR}
dd if=/dev/zero of=boot.img bs=1M count=64
mkfs.vfat -F 32 -n "BOOT" boot.img
mcopy -i boot.img linux-6.18/arch/arm64/boot/Image ::Image

mkfs.ext4 -F -L rootfs -d busybox-1_36_1/_install/ root.img 192M

dd if=/dev/zero of=mbr.img bs=1M count=1
cat mbr.img boot.img root.img > usb.img
cat mbr.cmd | sfdisk usb.img
```

## 実行方法
QEMU-ARMの起動
```
cd ${TOP_DIR}
qemu-system-aarch64 \
    -M virt \
    -cpu cortex-a57 \
    -m 2048 \
    -nographic \
    -bios flash.img \
    -device qemu-xhci,id=xhci \
    -device usb-storage,bus=xhci.0,drive=usbstick \
    -drive if=none,id=usbstick,format=raw,file=usb.img
```

QEMNUコマンドの実行
```
usb start
fatload usb 0:1 ${kernel_addr_r} Image
setenv bootargs "console=ttyAMA0 root=/dev/sda2 rw rootwait init=/init"
booti ${kernel_addr_r} - ${fdt_addr}
```

# OrangeFox Recovery Project for Moto Edge 50 (tank/msi)

## 1. Getting Started
To get started with OrangeFox, you'll need to get familiar with [Git and Repo](https://source.android.com/source/using-repo.html).

### Initialize the OrangeFox 12.1 Manifest
```bash
mkdir ~/OrangeFox_12.1 && cd ~/OrangeFox_12.1
git clone https://gitlab.com/OrangeFox/sync.git
cd sync
./orangefox_sync.sh --branch 12.1 --path ~/OrangeFox_12.1
```

## 2. Preparing the Device Tree
Clone this repository into the `device/motorola/tank` directory:
```bash
cd ~/OrangeFox_12.1
git clone https://github.com/Nagendra9Kumar/android_device_motorola_tank.git device/motorola/tank
```

## 3. Building
The building process is handled via the standard AOSP environment setup.

```bash
# Set up the environment
source build/envsetup.sh

# Choose the target (OrangeFox specific target)
lunch orange_tank-eng

# Build the recovery image
mka recoveryimage
```

### Note for Motorola Edge 50:
- This device uses **Virtual A/B** and ships with **Android 16** components.
- The build produces both a flashable `.img` and a `.zip` installer.
- **Support for both `tank` and `msi` variants** is included in the `.zip` installer.
- **Maintainer:** AJU_GEORGE_98

## 4. Flashing
Once the build finishes, you can find the output in `out/target/product/tank/`.

**To test the build without permanent flashing:**
```bash
fastboot boot OrangeFox-R11.3_1-Unofficial-tank.img
```

**To flash permanently:**
```bash
fastboot flash recovery OrangeFox-R11.3_1-Unofficial-tank.img
```
(Or flash the `.zip` from within an existing custom recovery).

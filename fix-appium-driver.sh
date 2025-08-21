#!/bin/bash

echo "=== Fix Appium uiautomator2 driver install ==="

# Cek Node & npm
echo "Cek versi Node.js dan npm..."
node -v
npm -v

# Bersihkan cache npm
echo "Bersihkan cache npm..."
npm cache clean --force

# Pastikan Appium terinstall
echo "Pastikan Appium global sudah ada..."
npm install -g appium@latest

# Coba install ulang driver via Appium
echo "Install ulang driver uiautomator2..."
appium driver uninstall uiautomator2 || true
appium driver install --source=npm appium-uiautomator2-driver

# Tambahan: install langsung lewat npm jika masih gagal
echo "Install langsung via npm juga..."
npm install -g appium-uiautomator2-driver

# Cek hasil
echo "=== Driver yang sudah terinstall ==="
appium driver list --installed


{ config, pkgs, ... }:

{
  imports = [ ./hardware-configuration.nix ];

  # إعدادات الإقلاع UEFI
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # إعدادات الشبكة والوقت
  networking.hostName = "nixos";
  networking.networkmanager.enable = true;
  time.timeZone = "Africa/Cairo";

  # تفعيل الصوت عبر Pipewire
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  # تفعيل Hyprland وشاشة الدخول SDDM
  programs.hyprland.enable = true;
  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
  };

  # تمكين تكنولوجيا Nix Flakes
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # الحزم والبرامج والجماليات الأساسية
  environment.systemPackages = with pkgs; [
    git
    curl
    wget
    kitty               # محاكي الطرفية Terminal
    rofi-wayland        # قائمة البرامج
    dunst               # الإشعارات
    swww                # إدارة وتغيير الخلفيات
    grim                # سكرين شوت
    slurp               # تحديد جزء من الشاشة
    wl-clipboard        # النسخ واللصق
    papirus-icon-theme  # ثيم الأيقونات
    bun                 # البيئة التشغيلية لـ Ax-Shell
    dart-sass           # لتجميع أنماط CSS للواجهة
  ];

  # إعداد الخطوط الجمالية والأيقونات
  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    nerd-fonts.fira-code
    noto-fonts
    noto-fonts-emoji
  ];

  # إعداد xdg-portal للتوافق مع Hyprland
  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-hyprland ];
  };

  # إنشاء حساب المستخدم (يمكنك تغيير user1 لأي اسم بالإنجليزية)
  users.users.youseef = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" "video" "audio" ];
  };

  system.stateVersion = "26.05";
}

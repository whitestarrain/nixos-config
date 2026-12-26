{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # basic
    vim
    neovim
    wget
    curl
    git
    tmux
    screen
    which
    gnutar
    zip
    rsync
    gnused
    gawk
    file
    which
    tree
    ripgrep
    silver-searcher-ng # ag
    gzip
    bzip2
    rar

    # monitor
    btop # bashtop, replacement of htop/nmon
    iotop # io monitoring
    iftop # network monitoring
    tcpdump
    sysstat
    smartmontools
    upower
    lm_sensors # for `sensors` command

    # system call monitoring
    strace # system call monitoring
    ltrace # library call monitoring
    lsof # list open files

    # system tools
    psmisc # killall/pstree/prtstat/fuser/...
    ethtool
    pciutils # lspci
    usbutils # lsusb
    lshw
    parted
    hdparm
    dmidecode

    # wireless
    wirelesstools
    iw

    # usb
    udisks
    eject

    # boot
    efibootmgr

    # misc
    hyfetch
    gnupg
    just
    zstd
    mlocate
    openssl
    nix-tree
  ];

  # BCC - Tools for BPF-based Linux IO analysis, networking, monitoring, and more
  # https://github.com/iovisor/bcc
  # programs.bcc.enable = true;

  # replace default editor with neovim
  environment.variables.EDITOR = "nvim";
}

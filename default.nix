{
  lib,
  stdenv,
  fetchFromGitHub,
  pkg-config,
  cmake,
  ninja,
  python3,
  libjpeg,
  openssl,
  libopus,
  ffmpeg,
  openh264,
  crc32c,
  libvpx,
  libx11,
  libxtst,
  libxcomposite,
  libxdamage,
  libxext,
  libxrender,
  libxrandr,
  libxi,
  glib,
  abseil-cpp,
  dav1d,
  pipewire,
  libgbm,
  libdrm,
  libGL,
  apple-sdk_15,
  unstableGitUpdater,
}:
stdenv.mkDerivation {
  pname = "tg_owt";
  version = "0-unstable-2026-12-25";

  src = fetchFromGitHub {
    owner = "desktop-app";
    repo = "tg_owt";
    rev = "6ead2b16525ec47a88c5fabce5169c5267577df7";
    hash = "sha256-f1B+1cRkzRwbVIV7Pvx3PWLCF3qu2cMXOQdZWpXK+5Y=";
    fetchSubmodules = true;
  };

  patches = [
  ];

  postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
    substituteInPlace src/modules/desktop_capture/linux/wayland/egl_dmabuf.cc \
      --replace-fail '"libEGL.so.1"' '"${lib.getLib libGL}/lib/libEGL.so.1"' \
      --replace-fail '"libGL.so.1"' '"${lib.getLib libGL}/lib/libGL.so.1"' \
      --replace-fail '"libgbm.so.1"' '"${lib.getLib libgbm}/lib/libgbm.so.1"' \
      --replace-fail '"libdrm.so.2"' '"${lib.getLib libdrm}/lib/libdrm.so.2"'
  '';

  outputs = [
    "out"
    "dev"
  ];

  nativeBuildInputs = [
    pkg-config
    cmake
    ninja
    python3
  ];

  propagatedBuildInputs =
    [
      libjpeg
      openssl
      libopus
      ffmpeg
      openh264
      crc32c
      libvpx
      abseil-cpp
      dav1d
    ]
    ++ lib.optionals stdenv.hostPlatform.isLinux [
      libx11
      libxtst
      libxcomposite
      libxdamage
      libxext
      libxrender
      libxrandr
      libxi
      glib
      pipewire
      libgbm
      libdrm
      libGL
    ]
    ++ lib.optionals stdenv.hostPlatform.isDarwin [
      apple-sdk_15
    ];

  passthru.updateScript = unstableGitUpdater {};

  meta = {
    description = "Fork of Google's webrtc library for telegram-desktop";
    homepage = "https://github.com/desktop-app/tg_owt";
    license = lib.licenses.bsd3;
    maintainers = with lib.maintainers; [fractal-l];
    platforms = lib.platforms.linux ++ ["aarch64-darwin"];
  };
}

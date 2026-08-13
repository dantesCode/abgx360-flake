{ lib, stdenv, fetchurl, zlib, curl, autoconf, automake, libtool }:

stdenv.mkDerivation rec {
  pname = "abgx360";
  version = "1.0.7";

  src = fetchurl {
    url = "https://abgx360.hadzz.com/dl/abgx360-1.0.7.tar.gz";
    hash = "sha256-DyYafMtHMtcTjVHXVINt+7CQgHi6eRMMDy9LG/h06xQ=";
  };

  nativeBuildInputs = [ autoconf automake libtool ];
  buildInputs = [ zlib curl ];

  NIX_CFLAGS_COMPILE = "-w";

  preConfigure = ''
    cp ${automake}/share/automake-*/config.guess .
    cp ${automake}/share/automake-*/config.sub .
  '';

  postConfigure = ''
    touch aclocal.m4 Makefile.in configure config.h.in
  '';

  meta = with lib; {
    description = "Xbox 360 ISO verification and auto-fix tool (Hadzz fork)";
    homepage = "https://abgx360.hadzz.com";
    license = licenses.unfree;
    platforms = platforms.linux;
    mainProgram = "abgx360";
  };
}

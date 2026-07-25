{ lib, stdenv, fetchFromGitHub, zlib, curl, autoconf, automake, libtool }:

stdenv.mkDerivation rec {
  pname = "abgx360";
  version = "1.0.6";

  src = fetchFromGitHub {
    owner = "vin047";
    repo = "abgx360";
    rev = "4534b1c2b7cea273110adfa495746eadf9d8b2d3";
    sha256 = "1pcg14lv786v4v4iyvgrmcvgq2wyjlj16dihfi2jqxb576shgm5g";
  };

  nativeBuildInputs = [ autoconf automake libtool ];
  buildInputs = [ zlib curl ];

  makeFlags = [ "CFLAGS=-g -O2 -w" ];

  postPatch = ''
    sed -i 's/abgx360.net/www.abgx360.cc/g' src/abgx360.c
  '';

  preConfigure = ''
    cp ${automake}/share/automake-*/config.guess .
    cp ${automake}/share/automake-*/config.sub .
  '';

  postConfigure = ''
    touch aclocal.m4 Makefile.in configure config.h.in
  '';

  meta = with lib; {
    description = "Xbox 360 ISO verification and auto-fix tool";
    homepage = "https://github.com/vin047/abgx360";
    license = licenses.unfree;
    platforms = platforms.linux;
    mainProgram = "abgx360";
  };
}

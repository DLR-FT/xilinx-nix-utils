final: prev: {
  zynq-srcs = {
    bootgen-src = prev.applyPatches {
      name = "bootgen-src-patched";
      src = prev.fetchFromGitHub {
        owner = "Xilinx";
        repo = "bootgen";
        rev = "xilinx_v2025.2";
        hash = "sha256-F1daWkZwcvejmtjF5xjGvE9Y9FrYVsGNreRWVdacjIk=";
      };
      # https://github.com/Xilinx/bootgen/pull/42
      patches = [ ./patches/bootgen-pr42.patch ];
    };

    embeddedsw-src = prev.applyPatches {
      name = "embeddedsw-src-patched";
      src = prev.fetchFromGitHub {
        owner = "Xilinx";
        repo = "embeddedsw";
        rev = "xilinx_v2025.2";
        hash = "sha256-kYHIt+zmn+supLPZxOblVbaU969FjNPEa/qGcv5pDLY=";
      };

      # https://github.com/Xilinx/embeddedsw/issues/373
      postPatch = ''
        find . -type f -print0 | xargs -0 sed -i "s/cmake_minimum_required(VERSION 3\.3)/cmake_minimum_required(VERSION 3.15)/"
      '';
    };

    sdt-src = prev.fetchFromGitHub {
      owner = "Xilinx";
      repo = "system-device-tree-xlnx";
      rev = "xilinx_v2025.2";
      hash = "sha256-BoXGTFW1MmS78xfZ0bBTG5ImjcYKhtvigaMnAZW/Wg0=";
    };

    tfa-src = prev.fetchFromGitHub {
      owner = "Xilinx";
      repo = "arm-trusted-firmware";
      rev = "xilinx-v2025.2";
      hash = "sha256-fSLsn9R/qonjFbKk0MpRceDIAeqot5guckRUqaGUTYQ=";
    };

    optee-os-src = prev.fetchFromGitHub {
      owner = "Xilinx";
      repo = "optee_os";
      rev = "xlnx_rebase_v4.5.0_2025.2";
      hash = "sha256-srRIKCHDRh3/pvWf04AHEavsybAk/jXCbWk3zXnJkUM=";
    };

    dt-src = prev.fetchFromGitHub {
      owner = "Xilinx";
      repo = "device-tree-xlnx";
      rev = "xilinx_v2025.2";
      hash = "sha256-rj/POzuH1GX6R6K5ipnu/8Bad0Y6iYhnnW6AjkUaFpw=";
    };

    uboot-src = prev.fetchFromGitHub {
      owner = "Xilinx";
      repo = "u-boot-xlnx";
      rev = "xilinx-v2025.2";
      hash = "sha256-Onbe0LZ50LulRNzXKVzq10cZfxBCnhFVDVMP9wrlKxA=";
    };

    lopper-src = prev.fetchFromGitHub {
      owner = "devicetree-org";
      repo = "lopper";
      rev = "v0.2025.x";
      hash = "sha256-bbCHaaPDH0fM2Md0/sRuKEkLWuvL+WEEVW5deAQoxcs=";
    };
  };
}

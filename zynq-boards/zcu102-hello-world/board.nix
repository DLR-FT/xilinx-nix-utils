{
  stdenvNoCC,
  zynq-modules,
}:
zynq-modules.mkZynqFirmware {
  modules = [
    (
      { lib, ... }:
      {
        name = lib.mkDefault "xilinx-zcu102";
        description = lib.mkDefault "Base Firmware for the Xilinx ZCU102 Dev Board";

        plat = "zynqmp";

        hwplat.package = stdenvNoCC.mkDerivation (finalAttrs: {
            name = "zcu102-hello-world-hwplat";

            src = null;

            dontUnpack = true;
            dontPatch = true;
            dontConfigure = true;
            dontBuild = true;

            installPhase = ''
                runHook preInstall

                mkdir $out
                cp -- ${./zcu102-hello-world.xsa} $out/zcu102-hello-world.xsa
                cp -- ${./zcu102-hello-world.bit} $out/zcu102-hello-world.bit

                runHook postInstall
            '';

            dontFixup = true;

            passthru = {
                xsa = "${finalAttrs.finalPackage.out}/zcu102-hello-world.xsa";
                bit = "${finalAttrs.finalPackage.out}/zcu102-hello-world.bit";
            };
        }); 

        linux-dt = {
          extraLops = [
            "./lopper/lops/lop-a53-imux.dts"
          ];
        };

        uboot.extraPatches = [ ./patches/uboot-el2.patch ];

        uboot.extraConfigs = lib.mkBefore [
          "CONFIG_ENV_IS_NOWHERE=n"
          "CONFIG_ENV_IS_IN_FAT=n"
          "CONFIG_ENV_IS_IN_NAND=n"

          "CONFIG_TFTP_PORT=y"

          "CONFIG_LOG=y"
          "CONFIG_CMD_LOG=y"
          "CONFIG_LOG_DEFAULT_LEVEL=4"
          "CONFIG_LOG_MAX_LEVEL=7"
          "CONFIG_LOG_CONSOLE=y"
        ];

        # todo: does not work
        # boot-image.dualQspiMode = lib.mkDefault "parallel";

        flash-qspi.flashPart = lib.mkDefault "qspi-x8-dual_parallel";
      }
    )
  ];
}

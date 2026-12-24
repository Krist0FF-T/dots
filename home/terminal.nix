{ config, pkgs, ... }:
{
  home.packages = with pkgs; [
    # dev
    cloc # count lines of code

    # global python for experimentation.
    (python3.withPackages (pp: [
      pp.pygame-ce
      pp.requests
      pp.matplotlib
      pp.pandas
    ]))

    ncdu # TUI disk usage
    tree
    file
    jq # json parser (used by scripts like search_yt.sh)
    sshfs # mount over ssh
    trash-cli # use `trash` instead of `rm`

    yt-dlp
    ffmpeg
    libqalculate # provides qalc (calculator)
    python314Packages.qrcode # qr "some text"
    tealdeer # `tldr`, useful examples

    # fun stuff
    fastfetch
    microfetch
    cowsay
    cava
    tty-clock # > tty-clock -cs
    morse-linux # > morse -w12 "lorem ipsum"
    # sl figlet toilet lolcat # some more

    nmap
    gocryptfs # encrypted directories
  ];

  programs.bash.enable = true;

  programs.starship = {
    enable = true;
    settings.battery.disabled = true;
  };

  programs.yazi = {
    enable = true;
    enableBashIntegration = config.programs.bash.enable;
    # allows to "cd" visually! been wanting this for years
    shellWrapperName = "y";
  };

  programs.neovim = {
    enable = true;
    # package = pkgs.neovim-unwrapped;
    defaultEditor = true;
    withPython3 = true;
    withRuby = false;
    sideloadInitLua = true;
    extraPackages = with pkgs; [
      tree-sitter
      fd ripgrep
      basedpyright # python LS
      clang-tools # clangd
      lua-language-server
      rust-analyzer-unwrapped
      stylua
      shfmt
      kdePackages.qtdeclarative # for QML LS
      astro-language-server
      nil # nix ls
      nodejs-slim
      sqlite
    ];
  };
}

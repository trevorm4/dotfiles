{ dir, importModule }:
builtins.map importModule (
  builtins.filter (f: builtins.match ".*\\.mod\\.nix" f != null) (
    builtins.attrNames (builtins.readDir dir)
  )
)

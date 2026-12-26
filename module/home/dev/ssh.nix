{
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    settings = {
      "*" = {
        AddKeysToAgent = "yes";
      };
      "github.com" = {
        IdentityFile = "~/.ssh/git_id_ed25519";
        IdentitiesOnly = "yes";
      };
      "catbox" = {
        Hostname = "100.111.110.89";
        User = "homecat";
        IdentityFile = "~/.ssh/catbox";
        IdentitiesOnly = "yes";
      };
      "ews" = {
        Hostname = "linux.ews.illinois.edu";
        User = "dubiner2";
        IdentityFile = "~/.ssh/ews_id_ed25519";
        IdentitiesOnly = "yes";
        ForwardAgent = "yes";
      };
    };
  };
}

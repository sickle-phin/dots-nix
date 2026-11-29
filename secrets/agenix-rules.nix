let
  pink = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOXnuxd6+ndf+gMN+glSFqlKvh1tWObr8AwRL1+JwECW root@pink";
  irukaha = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIMVkcvUZHbn43CwfL7ckBW8wEtPXcn2IwwNRJrNqcIIo root@irukaha";
  labo = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIK1lY4tOD34w5SL7cVY+CwYXZ+3oaRDE5hNcn0ECBO7m root@labo";
  systems = [
    pink
    irukaha
    labo
  ];
in
{
  "./login-password.age" = {
    publicKeys = systems;
    armor = true;
  };
}

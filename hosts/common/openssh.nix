{ pkgs, lib, config, secrets, ... }:

let
  acceptedPubkeyAlgorithms = [
    "ssh-mldsa44-ed25519"
    "ecdsa-sha2-nistp384"
    "rsa-sha2-512"
  ];
  acceptedHostKeyAlgorithms = acceptedPubkeyAlgorithms;
  acceptedKexAlgorithms = [
    "mlkem768x25519-sha256"
    "sntrup761x25519-sha512"
    "sntrup761x25519-sha512@openssh.com"
  ];
in
{
  services.openssh = {
    enable = true;

    generateHostKeys = true;
    enableRecommendedAlgorithms = true;

    hostKeys = [
      {
        type = "rsa";
        bits = 4096;
        path = "/etc/ssh/ssh_host_rsa_key";
      }
      {
        type = "ecdsa";
        bits = 384;
        path = "/etc/ssh/ssh_host_ecdsa_key";
      }
      {
        type = "mldsa44-ed25519";
        bits = 4096;
        path = "/etc/ssh/ssh_host_mldsa44_ed25519_key";
      }
    ];

    settings = {
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
      PermitRootLogin = "no";

      # TODO: Remove once Nixpkgs gets rid of curve25519 KEX
      KexAlgorithms = lib.mkForce acceptedKexAlgorithms;
      HostKeyAlgorithms = lib.strings.join "," acceptedHostKeyAlgorithms;
      PubkeyAcceptedAlgorithms = lib.strings.join "," acceptedPubkeyAlgorithms;

      TrustedUserCAKeys = "none";
      HostbasedAuthentication = "no";
    };
  };

  programs.ssh = {
    pubkeyAcceptedKeyTypes = acceptedPubkeyAlgorithms;
    hostKeyAlgorithms = acceptedHostKeyAlgorithms;
    macs = config.services.openssh.settings.Macs;
    ciphers = config.services.openssh.settings.Ciphers;

    # knownHosts won't work since you can't add multiple keys per host
    knownHostsFiles = [
      # https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/githubs-ssh-key-fingerprints
      (pkgs.writeText "github.com" ''
        github.com ecdsa-sha2-nistp256 AAAAE2VjZHNhLXNoYTItbmlzdHAyNTYAAAAIbmlzdHAyNTYAAABBBEmKSENjQEezOmxkZMy7opKgwFB9nkt5YRrYMjNuG5N87uRgg6CLrbo5wAdT/y6v0mKV0U2w0WZ2YB/++Tpockg=
        github.com ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABgQCj7ndNxQowgcQnjshcLrqPEiiphnt+VTTvDP6mHBL9j1aNUkY4Ue1gvwnGLVlOhGeYrnZaMgRK6+PKCUXaDbC7qtbW8gIkhL7aGCsOr/C56SJMy/BCZfxd1nWzAOxSDPgVsmerOBYfNqltV9/hWCqBywINIR+5dIg6JTJ72pcEpEjcYgXkE2YEFXV1JHnsKgbLWNlhScqb2UmyRkQyytRLtL+38TGxkxCflmO+5Z8CSSNY7GidjMIZ7Q4zMjA2n1nGrlTDkzwDCsw+wqFPGQA179cnfGWOWRVruj16z6XyvxvjJwbz0wQZ75XK5tKSb7FNyeIEs4TT4jk+S4dhPeAUC5y+bDYirYgM4GC7uEnztnZyaVWQ7B381AK4Qdrwt51ZqExKbQpTUNn+EjqoTwvqNj4kqx5QUCI0ThS/YkOxJCXmPUWZbhjpCg56i+2aB6CmK2JGhn57K5mj0MNdBXA4/WnwH6XoPWJzK5Nyu2zB3nAZp+S5hpQs+p1vN1/wsjk=
      '')

      # https://docs.gitlab.com/user/gitlab_com/#ssh-known_hosts-entries
      (pkgs.writeText "gitlab.com" ''
        gitlab.com ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQCsj2bNKTBSpIYDEGk9KxsGh3mySTRgMtXL583qmBpzeQ+jqCMRgBqB98u3z++J1sKlXHWfM9dyhSevkMwSbhoR8XIq/U0tCNyokEi/ueaBMCvbcTHhO7FcwzY92WK4Yt0aGROY5qX2UKSeOvuP4D6TPqKF1onrSzH9bx9XUf2lEdWT/ia1NEKjunUqu1xOB/StKDHMoX4/OKyIzuS0q/T1zOATthvasJFoPrAjkohTyaDUz2LN5JoH839hViyEG82yB+MjcFV5MU3N1l1QL3cVUCh93xSaua1N85qivl+siMkPGbO5xR/En4iEY6K2XPASUEMaieWVNTRCtJ4S8H+9
        gitlab.com ecdsa-sha2-nistp256 AAAAE2VjZHNhLXNoYTItbmlzdHAyNTYAAAAIbmlzdHAyNTYAAABBBFSMqzJeV9rUzU4kWitGjeR4PWSa29SPqJ1fVkhtj3Hw9xjLVXVYrU9QlYWrOLXBpQ6KWjbjTDTdDkoohFzgbEY=
        gitlab.com ssh-mldsa44-ed25519 AAAAE3NzaC1tbGRzYTQ0LWVkMjU1MTkAAAVA0Uz39fSn2FbwvYI1Le2MiR8Xh7UrNeYM9n4jxTKNhkSqi3UwE1WqE45/Qbj2C8jvfi78FaveeBiz47OTBulQFW6e4AmDvsVfH7fRDjrY5Lcyrz8NgpEYcQncofqsA+ugWwtZ+zZQ/fdr9jxCkhQ3BLjGYFnKJofMOIeQRyQet/x4lwme1Q20AwqcDX/dMFE2bglT68M/86W06ShiQTSFYQV2FlgFdIUJDT4d+tFWVAAm6ywf+cZXHVwqdAqZeAGDLIuvpiqRmx5gb2KJlUwPe4XSGxe/tGIYcuCzRhONY2AX/VNKKHxDltf1p5myKenVRgJrIi3PpwXe12jlmDNDVSI3SCyhf55wTXhYBD/OZsxLDevIsffXcejwVud97h6JyH10NveKQjVa2aewkj01H7OgGx573EKpXe9CnImVZX3KZGYF5X5kcewgr868xjgZ68XdjrPMZvFmKjydQ8jBWz0lv22CD1Mq9UANNrDNRbbTC2UpngOVkGR3Ww+8Kqoa9QxTvuer0pOhBy29O20bEUlNY0z8ili38kgZfLdQA2P8RauifITDULMCF3Sm/70O7HKgz4gGNJxDmps3QVbXEfxjuemPVgCoGrce2ERX8nR1FaULpKAHhTDaB0e8eDWaCi4vcZQXo9RbieGBbwoFaYFbyfeVfvyFyg6hO/bHiyBpOdX7ndEtoLsY5I+lLqGaPFpOfh+8b0OFjRj+O7+jUW0NZXcvAYHZ51dRGImq/e1UK+o4UUrRkjDVE/+6QQuSP4qn07bOY0EHXzFufRwrKPq14ViCwfGbUO1tX+UVEeuvfz1IrcEzaFrNFcUT+CxXwPF/In85eRBoMR6tzvbjDsyZ9fyGNkrjMw92VcOHzBGgUKaMc1tRJZeWZGlwgMjhBKx1sf09Q/99LuqYeHwanRI+8PvjOaeE+gIRaIY9kRBeWbdGgYCj/jjmsjiXtxsEkZGWWiUnUGRMUU2UNIL2DvQ3ZcrM6/hB+QhOmotCM5Rmn2+U5sbvudvpTurpWGWOL7zoDOO5nJYQxEOCNrfPPCrcfdXKJyYhAZ90ibZBZ2DtNqlF56qWlUdQTJX0N6KUt+rWrmw6hVchVhwyjRf2LhYjrLfJvRvHow6jmmJ/5i8u2WcHWR9L30i0KqphNmNoxvB5u8GseTCdyVvHoYSsIzSH50d8pCAvP/GIQr6oAAfAGe3AAlJfwvAPyhKCEiy12ezOElj4i4UPTV7QBe2Jt6G0cYtdrfyPZYfuaoGh1+NCLBq5CaFoOWZxEc3NnX0gj7T040Ai+HMap4Jduure2r4+lSKY/hwe/EqcK7sErtzMvV2SsuE83pc+MEOtvMffN1DQrqLtiRd1tuwYAR5mhn6Gdylr+dNNlNuGzMX7+9salZ4nteChaHawBusSJBYSvQY5VdwxkeKz4QHOxnnv8scgmoqDsVkBKFvRPbLxklqqeN6BLcI4IFWJhX8HWb7VDyWFBxSxoPktyoD6FBrWwGO0d5zuZXieJm9/11ifVONA/PXKxWuPE833hG4wP7YrnXd0MptzEuA2lDDrufDpt9ZkfJBmht94jKAYiFMhT+qMn9lJnhj/7h8rb9Gx5FCsGRg9H2yblaffyVQHUT1zYJm4Nl+Krj8ovZ7oG+bQ0iXcTRmvxJwI6dZ2hLgf7WgdtH6P/MCFodOMFh6e695QB5g3S3frm5sAGPSg9fj7mtIEunrqPRul1RUMi1E89MdUroq1kD8GprQsvrBtOOmK3wsTvx5Iz8V+U6Ht+5wIPeXydfGEoDdREsso80yHCF9o
      '')

      # https://codeberg.org/Codeberg/org/src/branch/main/Imprint.md#ssh-fingerprints
      (pkgs.writeText "codeberg.org" ''
        codeberg.org ecdsa-sha2-nistp256 AAAAE2VjZHNhLXNoYTItbmlzdHAyNTYAAAAIbmlzdHAyNTYAAABBBL2pDxWr18SoiDJCGZ5LmxPygTlPu+cCKSkpqkvCyQzl5xmIMeKNdfdBpfbCGDPoZQghePzFZkKJNR/v9Win3Sc=
        codeberg.org ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQC8hZi7K1/2E2uBX8gwPRJAHvRAob+3Sn+y2hxiEhN0buv1igjYFTgFO2qQD8vLfU/HT/P/rqvEeTvaDfY1y/vcvQ8+YuUYyTwE2UaVU5aJv89y6PEZBYycaJCPdGIfZlLMmjilh/Sk8IWSEK6dQr+g686lu5cSWrFW60ixWpHpEVB26eRWin3lKYWSQGMwwKv4LwmW3ouqqs4Z4vsqRFqXJ/eCi3yhpT+nOjljXvZKiYTpYajqUC48IHAxTWugrKe1vXWOPxVXXMQEPsaIRc2hpK+v1LmfB7GnEGvF1UAKnEZbUuiD9PBEeD5a1MZQIzcoPWCrTxipEpuXQ5Tni4mN
        codeberg.org ssh-mldsa44-ed25519 AAAAE3NzaC1tbGRzYTQ0LWVkMjU1MTkAAAVA6RaMlNac6l8wqM7KUrSVywWKAs/25ONOor/vvQFtLQfzdVZC8c9EYk8F2FzhPguovsD+XcOoNGLdfaMY7U9b1a8FAVdxa59FhDafSC6WJ2w4l6Uy3PB49JBqQrk6+6wJO1U+XhX5awIbx8BlYivyo0IL/s/HO4v6jzSqZbS9Z5mb8dr4q4FkLgTJRNfAvydw+meusbIsElvpMpgBPVRODXmYv1p1m7L7bv7oonOAeP4pfxJTvakYKUGV8VqH8aHs908HCDe4on6QDRKtf4+Wi3uB3/zelLkph+aXeynyCHYoBtCWpof4LLKwIVRph9lcihffpa+AEcTQZj0N4Zq3Vy23wZU4QU53YOGx0nu1wcbsFBXBop0cOniyQ5Z/hD67aRSDSONFxWMcssMKhk/yYlp4HYKsh+iCvqmowAJSSpG6iAQOcHWBCvVUQ2+xzD+FSkOs0qpFfygqp6mCZdW+Dh/Q9bJh3Re3e51A3K9fGdYMdBWaCPYntiybKAZDfAMHVi6XhsOfCqmv+remAOwM48FfSZXlr8l/u7iDwlpaaChBKaSoWXwRFNpBa+S1qEOlk9J+hAArBsSmH4iyZ+nHWtoCjHWyjbWA02hxV14GL313yXBFW/DOrSRTzPI2FuDTnOrZt207EVwo+eQe3jeUAK8SpAdRXmgr2mNG9TiWQIZAvqNi5mbVIIe0WNAb/WHYAxTsdINEuu3Ut6u6odWb17REnEFvy2bnKU7VPpWjiR0rPFAnIKXP8n2gOoL4gtZOzaOkWsZhMNRZz50a8p161K1TYORAiB4w31vfaw1irGgTHuQYXyjdHkL1PMc1WxaYdKg0muMV46x8ETrByqrTU2XGSYanE28z7jOz/V2O+CDlEH3bZGq7GYFqVebvSZm/cYeUkUOWo78/5AmmBJHlfCUUftymvggWIUgcY8O6rPaIcJTfbjYjrPpgDqXpSlwEXeEwcihvUi+YLV972soOXneSu6coUtmnVCGRyTZyC8p2S9EL6fXaXHdTXWDEp8eAwro0rlfc8I5wGW1IxFYQmNXccKzGCeGB7TOIkVGOy9LeVlDjof2iSVCdq1ozpA+BFyBhxVxR9+O7LKR9a+nbmlG7PegS6G7UqsPgcI94RBWmGS2RF7QN94Qx3QadB+P3pzXn88XA93bod/YvDEtg53hDMSo2o7i9QLR3KH20fPpT8j5vr3Vrpkj9eO4l3pcvWSFWVjytjF6v+4gyPJNjx3M4yU0mzARsc1eGwf3frjoOf+MmXSydkevR1KAWnKrCPdoOFF6jLDIoa5rs+TnZkA1Yh/7edj+IoktYEUh2VhmM2RjQS0O48XpiBjSlyiDl6X8y96AFOYqmZIZ7Z8oAYahyZPcoDPrcnj6Py767wcyqiYLrQ7RKLE6j/Ar1Lm10hSdQm1eRqZPv6srqfF65eqXhRacSx3Zue4CzIYcRzOAPo1tWxz7rQyrYz8E4aTqrIjGxJTINBJ1RgpjisfrVREeB/R+pDB9koI6jLcGvwWQhUNXVSbQLZTLJLsM7/nEZRKo7PyFoqo6qsM0CG1crCkltYxuo1rNffHwb3EqL14WhNC0TYCDCXz2fyBp6ZRVoBffRC3Ed5OsuZVAcHEwlEGEunny2dhfKOZHeYOoQnvwe+v6bHoaM/eGaT+54jYyD8b7VSKccxOtRpm2sOgupV5/cxbhS1TfbyZYxIcvJ27jEG2vJj1HmwogLsmboKETyp6qOebAH1uCpe9mnd6PugSoHX2eQmJAD9D4ouTpDm3C8kdSyQFtJWEXbswswAskO
      '')

      (pkgs.writeText "sighery.com" secrets.wilem.ssh.publicKeys)
      (pkgs.writeText "loxez" secrets.loxez.ssh.publicKeys)
      (pkgs.writeText "tiber" secrets.tiber.ssh.publicKeys)
      (pkgs.writeText "sonar" secrets.sonar.ssh.publicKeys)
    ];
  };
}

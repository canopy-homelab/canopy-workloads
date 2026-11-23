FROM nixos/nix:2.24.12 AS nix-src
RUN tar -czf /nix-seed.tar.gz -C /nix .

FROM myoung34/github-runner:ubuntu-noble@sha256:4c5ebb26d973b16e55250de938a498afb2f7714ef391709f3abb9d8b666b8515

# Regular file (never a symlink into /nix/store) so nix-store volume mounts cannot break it
RUN mkdir -p /etc/nix /nix && \
    printf '%s\n' \
      'sandbox = false' \
      'experimental-features = nix-command flakes' \
      'trusted-public-keys = cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=' \
      > /etc/nix/nix.conf

COPY --from=nix-src /nix /nix
COPY --from=nix-src /nix-seed.tar.gz /opt/nix-seed.tar.gz
COPY entrypoint-nix.sh /usr/local/bin/entrypoint-nix.sh
RUN chmod +x /usr/local/bin/entrypoint-nix.sh && \
    chown -R runner:runner /nix

ENV PATH="/usr/local/bin:/nix/var/nix/profiles/default/bin:/usr/local/sbin:/usr/sbin:/usr/bin:/sbin:/bin"

ENTRYPOINT ["/usr/local/bin/entrypoint-nix.sh"]
CMD ["./bin/Runner.Listener", "run", "--startuptype", "service"]

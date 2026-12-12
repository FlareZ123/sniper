# Sharp T9=43 exact reproduction package

See [complete mathematical proof](../../im-results/nine-direction-sharp-agent6.md). These five raw binary parts are the identical 13,160-byte local xz archive, split into 3000-byte pieces for reliable transfer. The verified Git object SHA of the reconstructed archive is 863c47583f4c036d374d7b58f7827a4cb4764bc4.

From this directory:

    cat part-00 part-01 part-02 part-03 part-04 > /tmp/dir9-sharp.tar.xz
    echo 'd3f7174110a5a32b8df0d25809da29e766f65ad8b5c6cc66fc0c95cf852a44d7  /tmp/dir9-sharp.tar.xz' | sha256sum -c
    mkdir -p /tmp/dir9-sharp-replay
    tar -xJf /tmp/dir9-sharp.tar.xz -C /tmp/dir9-sharp-replay
    cd /tmp/dir9-sharp-replay
    python3 run.py --jobs 4 --lean /path/to/lean

The full scan is large (176,026,520,668 normalized bases); the AVX512VBMI path is optional, with a portable integer fallback. Use --primes 47 53 for the two exceptional prime cases, and --portable to force the portable path. LEDGER.txt contains the actual completed local exact runs; the packaged p53 replay and Lean module were also run successfully. The normalized p47 full moment/top/lower components were executed separately with the stated complete counts. The code package consolidates these components with the disjoint-prime range assertions and a portable fallback. No independent review is claimed.

Git blob hashes: part-00 358f8c31e21efef18e37f3317c219c145b350b48; part-01 ec1c57e691faa93cac95810d6df642992e3eabdc; part-02 700cb4f5e483bb6841750626ad921e17d8e69ed2; part-03 262eda29218c6d6a02470aa2f64965a0c447589c; part-04 9ac5fbf6ba8ce2afaf77061c2700fe563778ab71.

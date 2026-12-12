# Degree-eight exact scans and ten-direction witness

Run in a fresh directory, Python 3 (sympy for the prefix driver), C++17 with AVX512VBMI support (e.g. GCC on suitable AMD/Intel hardware). Assertions must remain enabled.

    python witness43.py
    lean --error=hasSorry TenDirection43.lean
    python verify_fourier10.py
    g++ -O3 -march=native -std=c++17 scan8.cpp -o scan8
    g++ -O3 -march=native -std=c++17 scan8_wide.cpp -o scan8_wide
    for p in 47 53 59 61; do python scan8_run.py "$p"; done
    python run8_wide.py 59 5664
    python run8_wide.py 61 6222
    python check_caps.py
    python run8_wide.py 67
    python run8_wide.py 71

The aggregate counts and eligible shape tables are in the [proof](../../im-results/ten-direction-agent6.md). Each prefix produces a shard file containing all exact shift survivors and its exact tested/gated/pass counts. The drivers validate completed shards and resume partial runs. Optional arguments to run8_wide.py are p, integer cap (or default), first prefix index and exclusive final prefix index. Use a fresh directory for an independent full replay. The first four small-prime scans used the one-vector implementation; the cap and larger scans used the wide implementation. Both are integer implementations; the trigonometric table and all rejection thresholds are rationally certified. No portable scalar performance claim is made.

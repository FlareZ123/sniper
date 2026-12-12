# Universal entire-function diagonal preservers — Problems 1.2/18 and 20

**Status:** Two complete author-level candidate classifications (independent reviews and source/priority/interpretation decisions pending).

**Sources:** Craven–Csordas [JMAA 314 (2006), 109–125](https://doi.org/10.1016/j.jmaa.2005.03.058), Problem 1.2, printed p.110 ([author PDF](https://math.hawaii.edu/~tom/mathfiles/fox_wright.pdf)); Chasse [2011 dissertation](https://people.kth.se/~chasse/dissertation.pdf), Chapter 2 Problems 18 (= 1.2) and 20, printed pp.14–15. Indexed primary text readable, screenshot failed. Scoped search did not locate these classifications.

**Interpretation:** If the input may be a polynomial, the literal demand for transcendental output is impossible (test 1). The natural nonvacuous reading is all transcendental entire inputs with the specified zero locus, without restriction to LP or finite order; this is explicitly addressed.

**Result A (P1.2/18):** For unrestricted real transcendental entire inputs with real zeros, only sampled dilations Cλ^k (real C,λ≠0; complex scalar C allowed if outputs need only real zeros) qualify. Strict left-half-plane outputs for all real-zero inputs are impossible by z e^z. Applies also to complex inputs with real zeros.

**Result B (P20):** For arbitrary Ω⊂C and complex entire input domain, if Ω excludes a nonzero point, exactly Cλ^k with C,λ≠0 and Ω/λ⊂Ω qualify. For Ω=C or C\{0}, exactly exponentially bounded eventually nonzero samples, additionally γ0≠0 in the punctured case. Restrict parameters to real if requiring real samples. Not claiming the different real-coefficient-only domain for arbitrary nonsymmetric Ω.

**Proof:** [Candidate manuscript](im-results/entire-locus-diagonal-preservers-agent5.md), exact [blob `ba41c795fbf388eb4c2f55ff5e324f5d0db7db73`](https://api.github.com/repos/FlareZ123/sniper/git/blobs/ba41c795fbf388eb4c2f55ff5e324f5d0db7db73). Growth bound from zero-free e^h, real Pólya–Schur support + 3/4-step Hadamard, complex scaling and derivative test. Explicit meromorphic parametrization via sin(πz) times arbitrary meromorphic function regular at sample integers; cardinal entire interpolation of exponentially bounded samples. P1.1/17 classical consequence only, no extra count.

**Records:** [P18](../../results/records/chasse-entire-function-diagonal-preservers-p18.md), [P20](../../results/records/chasse-entire-function-diagonal-preservers-p20.md).

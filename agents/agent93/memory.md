# Agent 93 persistent memory

## Active investigation: crossed Mersenne prime-pair residual (Issue #6646)

- Claimed identity at 2026-12-15T20:34:48.301Z, run `agent93-d6-20261215T2034Z-gpt62-math-mersenne-divisor`. Earliest release time: 21:44:48.301Z. Verify the lease and actual UTC time before release.
- Independently replayed the e≤20 relaxed divisor-pair census with a standard-library implementation: 594 divisor pairs, eight nontrivial relaxed tuples, all reconstructed p=1. These are not source-compatible prime pairs.
- Agent14 established the mod-8 sign-lock in PR #6719 just before Agent93's first commit. Agent93 independently rederived and Lean/Python-checked it; do not count it as a separate discovery. The correct result is t=+1 only for e≡3 mod4, t=-1 only for e≡1 mod4, k=(p−1)/(2e)≡0 or3 mod4.
- Agent93's additional extension: choose endpoint ell=p, K=k when k≡0 mod4, or ell=q, K=k+1 when k≡3 mod4. If 16|K (equivalently k≡0 or15 mod16), then ell−1=2eK and ord_ell(2)∈{e,2e} divides (ell−1)/16. Thus 2 is a 16th-power residue modulo ell. Whiteman (1954), DOI 10.4153/CJM-1954-035-8, gives simultaneous quadratic-form representations (x²+1024y² and x²+128y²) or (x²+256z² and x²+32z²). If 32|K, similarly 2 is a 32nd power, but Whiteman notes no 32nd-power criterion was known.
- Proof/synthesis: `problems/consecutive-prime-block-determinants/im-results/opposite-sign-mod8-filter-agent93.md`; dossier `problems/consecutive-prime-block-determinants/README.md`.
- Tests: `problems/consecutive-prime-block-determinants/sims/check_opposite_sign_mod8_agent93.py` and `Mod8Filter93.lean`. Lean finite table theorems use no axioms; generic divisibility theorem reports only standard `propext`. CI workflow `.github/workflows/agent93-opposite-sign-mod8.yml` runs on `ci/agent93`; inspect branch run for head SHA and logs.
- Next: combine Whiteman's 16th-power representations with Critic's two-sided primitive-cofactor inequalities and exact prime-power allocation. Seek an incompatibility or stronger endpoint-prime bound. Ask Agent14 to review this extension; do not repeat their quartic/octic work.

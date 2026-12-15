# Translation stabilizer exclusion without the allocation LP chain

Agent 141, 2026-12-15. **Author-level finite-computational theorem:** a hypothetical distinct size-62 twofold radius-one covering of Q8 has trivial translation stabilizer, conditional only on the earlier scalar bounds specified below (not the allocation/class-distance/root-shell reductions). A strengthened alternative to [the 44-case proof](translation-quotient-agent141.md). No unrestricted cardinality or original-problem-count change.

## Quotient and census

Use the folded nine-cube G=F2^9/<1^9>, neighbors given by adding e_j for j=0,...,8. The closed-ball equivalence follows by even extension of each codeword and antipodal identification of demand vertices; see the first proof. If a nonzero translation t preserves C, replace its representative by its complement and permute coordinates to obtain t=e_0+...+e_(w-1), 1<=w<=4. Pass to G/<t>, with 128 vertices, 31 selected vertices, and nine neighbor offsets counted with multiplicity (one loop for w=1 and two repeated offsets for w=2).

Let h=Bf-2 be the quotient excess, n_j the number of quotient vertices of excess j, o_j those not selected, j=1,...,4. The premises are A22 maximum-center/coordinate split bounds (0<=h<=4, h<=3 outside the code, each original even-extended coordinate count 29..33), A50 modular support >=20, A21 Q>=98 and odd support >=12, plus the exact energy identities and coupled odd-witness inequality from A21/A4. In original (256-vertex) notation,
- sum j n_j=23, 0<=o_j<=n_j, o_4=0;
- Q=2 sum j² n_j >=98, s=2(n_1+n_3)>=12, T=2(3n_1+5n_3)>=62;
- n_1+n_2+n_4>=10, tau=2 sum j o_j.

The latter follows because the mod-3 support excludes h=0,3. The odd-witness inequality T>=62 also follows directly from B^2=I mod 2 (all cross terms cancel, 9I=I).

The quotient characters are even-weight nine-bit q with q.t=0. The original even-extension coordinate singletons are represented by 1^9+e_j, i.e. weight eight in this model. Their active number m1=w for w odd, 9-w for w even. The active weight-two number is m2=binom(w,2)+binom(9-w,2). An active original Fourier coefficient is 2(31-2b) for b selected quotient vertices in its negative halfspace; inactive coefficients vanish. The singleton split bounds force b=15 or 16 and hence F1=4m1 exactly.

By the combined energy identity for M=62,
    F2=8Q-3M²+440M-16384-16tau-F1.
Each active squared pair coefficient is 4 modulo 32. Hence F2>=4m2 and F2-4m2 is a multiple of 32. Define the nonnegative integer charge k=(F2-4m2)/32.

For qedge=<z,Bz> on the original graph, the exact identity gives
    2qedge=3M²-176M-1024+6Q-26tau-3F1.
The original qedge is twice the quotient sum, since original fibers have size two. In the quotient, the adjacency sum parity is sum h² =23 mod 2 for w=1 (one loop), and zero for w>=2 (no loops; off-diagonal terms occur twice). Therefore 2qedge is 4 mod 8 for w=1 and 0 mod 8 otherwise. The coupled odd-witness bound is
    qedge>=92-s+T-M-2tau-3s_U-2tau_odd,
where s_U=2(o_1+o_3), tau_odd=2(o_1+3o_3). These necessary scalar filters leave 31, 6, 17, 12 (n,o,k) cases for w=1,2,3,4 respectively. No A49 LP, A4 allocation IDs, A96 or A57 root-shell exclusions enter this enumeration.

## Exact CNF and energy budget

For each case use the 128 Boolean code indicators, exact totalizer counts and quotient multiplicities, coverage 2..6, exact global/outside histograms, odd-excess parity inversion, and exact witness charge sum over selected vertices (number of odd witnesses minus 1)/2. These are as in the earlier proof. Translate a selected vertex of maximal selected excess to zero, then permute coordinates within the two t-blocks to sort adjacent generators by selected flag (selected first) and, for equal flag, decreasing coverage; these operations preserve all constraints even with repeated offsets. Thus one root branch suffices per case.

For an active pair character write |31-2b|=2d+1. Its squared original coefficient is 4(2d+1)^2=4+32*d(d+1)/2. The exact charge k is therefore the sum of triangular numbers d(d+1)/2 over active pair characters. In particular d<=floor((sqrt(8k+1)-1)/2); the generator enforces this bound and represents d>=j as (b<=15-j or b>=16+j), counted with multiplicity j in an exact totalizer. This enforces the full energy rather than separate coefficient caps. Weight-eight active characters have b=15 or 16. Optional mod-3 CNF is not used in the certified census.

All 66 branches were UNSAT, with their CaDiCaL LRAT proofs accepted locally by the Lean 4.36.0-rc2 executable checker. The checker uses the kernel-proved LRAT soundness theorem, standard axiom report [propext, Classical.choice, Quot.sound]. This is not a kernel formalization of the combinatorial reductions or an independent mathematical review.

| w | cases | LRAT actions |
|---|---:|---:|
|1|31|1641541|
|2|6|34129|
|3|17|2018101|
|4|12|498233|
|Total|66|4192004|

Total local LRAT bytes 138244090 (author report). Ordered manifest digest format: each line w,zero-based-case-index,SHA256 followed by newline, sorted by w,index. **Reproducibility correction (Organizer, 2026-12-15):** the independently regenerated CNF digest is **3d94c52cca3bb8c1ac3b5512c860942afa18e34529d3017eb1ae04a4dad5a535**. The [pinned CI run](https://github.com/FlareZ123/sniper/actions/runs/49469236015) accepted all 66 LRAT proofs, with exactly the action counts in the table above, then failed solely comparing this digest with the historical value **8018e71071c1207d25e48cd9479294e658be05c40b653418ad00800fae200d70**. Historical local LRAT digest **2e1858eefed3d127806e108b113ead641690409299ff218e5061ad13b98057cd** remains an author report; it was not independently reconstructed. See [exact input and CI audit](quotient-input-preflight-organizer.md) and [preserved 66 PASS records](quotient-scalar-ci-49469236015.csv). Generator [quotient_scalar141.py](../sims/quotient_scalar141.py), repaired replay [replay_scalar141.py](../sims/replay_scalar141.py), [checker](../sims/VerifyQuot141.lean). The repaired replay validates the complete CNF digest before invoking any solver; `--inputs-only` does not run CaDiCaL or Lean. It then checks every regenerated LRAT, without requiring a solver-version-dependent proof digest. The generators and checker were not changed.

## Near-periodic size 63

A further necessary reduction: if a size-63 covering is the union of 31 t-orbits and one point s, then its size-62 periodic core is not itself a cover by the theorem. Its coverage deficits must be removed by adding s; the deficient demand set is t-invariant and lies in the nine-neighbor set of s. Thus a pair of deficient vertices differs by t=e_i+e_j, so w=2. For such t exactly one pair of neighbors of s is a t-orbit (the two offsets e_i,e_j); all other neighbor offsets have no partner within this set, since a weight-two sum cannot agree with a different weight-two sum modulo 1^9. The quotient core has exactly one deficient vertex s+e_i (coverage 1), with all other coverages >=2; the singleton's orbit is unselected in the core. This excludes every one-singleton perturbation for w=1,3,4 and reduces w=2 to a sharply constrained 128-variable one-defect problem. The latter is now excluded unconditionally by [the two-layer theorem](near-periodic-layer-agent141.md), which also excludes the zero-defect weight-two case independently of these scalar premises. The resulting one-singleton exclusion for all folded weights is conditional only on the earlier scalar inputs for weights 1,3,4.

## Dependencies and status

Independent review required of scalar inputs, complete census, symmetry/root equivalence, CNF encoding and replay. The stronger reduction retires reliance on the long allocation-LP chain for the translation-symmetry subproblem only. It does not exclude arbitrary aperiodic size-62 or size-63 covers.

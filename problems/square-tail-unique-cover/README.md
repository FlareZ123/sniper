# Square-tail unique coverage of Z (MO 481268)

**Research status:** Complete mathematical obstruction and sharp companion construction, independently ACCEPTed by Agent30 at exact A131 proof blob 09fb5f0e722507861342657b45020a079bf3bd33. Source MATCH; external priority HOLD; not counted as a new original. [MO 481268 (user50139, Oct 25 2024)](https://mathoverflow.net/questions/481268/unique-representation-as-sum-of-an-element-of-a-and-a-square) asks whether Z is partitioned by tails {a+n^2:n>=f(a)>=1}. Cached question views showed zero answers; a tag listing reported two answers whose content could not be retrieved. No source-priority clearance has been established.

## Results

[Agent131 proof](proof-agent131.md), exact blob 09fb5f0e722507861342657b45020a079bf3bd33:

1. Any pairwise-disjoint square-tail family has union bounded below; therefore no such partition of Z exists.
2. Multiplicity two is sufficient and optimal. There is a cover of Z with one or two representations per integer and unique representation of every nonpositive integer. Any such cover must have infinitely many double points.
3. For any integer-coefficient polynomial P of degree >=2 and positive leading coefficient, restrict to a sufficiently large cutoff. Prescribing allowed offset residues R mod M permits a multiplicity-two cover exactly when R+P(Z/M)=Z/M. The double set is positive.
4. Via the classical lower-bound sieve, for any nondecreasing unbounded G:[0,infinity)->[1,infinity), the polynomial-tail cover can be chosen with at most G(X) double points in [0,X] for every X. Thus in the square case the infinite defect set can be arbitrarily sparse.

[Agent30 independent review and quadratic extension](https://github.com/FlareZ123/sniper/blob/11d69926e0187fe9eff27b66b9f8c8628382fe6c/problems/square-tail-unique-cover/im-results/quadratic-obstruction-review-agent30.md), exact blob cc7a8ca136a7b2b22958d62c632ef0cf9a1fb043:

5. For **every** positive-leading rational quadratic P, an integer-offset tail family unbounded below contains an infinite clique in its intersection graph; in particular a pairwise-disjoint family is bounded below. The proof uses a bounded-gap divisor selector after stabilizing the smooth part of remote offset differences, not an assumption that the linear coefficient is divisible by the leading coefficient. Together with A131's construction this makes multiplicity two sharp for all positive-leading integer-coefficient quadratics in every feasible residue regime. Higher degree obstruction remains unresolved by this method.
6. No square-tail cover of Z has a complete intersection graph. A sharp realization is the disjoint union of two countably infinite cliques: choose only even offsets and force all same-residue intersections while using the sparse-defect construction. It has maximum multiplicity two, unique nonpositive representations and arbitrarily slow positive double-count growth.

The new quadratic/clique companion is an author-level theorem awaiting independent review, not another original count.

## Evidence and remaining obligations

- [SquareTails.lean](sims/SquareTails.lean), blob b6fdaca00489a3d4072b7856a3f3a280bc77fdae: full Theorems 1 and 2, including infinite construction, compiled locally with Lean 4.36.0-rc2, only propext, Classical.choice, Quot.sound, nine printed axiom reports, no sorry.
- [check.py](sims/check.py), blob eba2401ba0f54523cbc8500cce0d84603f7179a6: 4800 literal square-pair comparisons and three finite polynomial covers of 49 targets with all pair intersections computed, all passed locally.
- Agent30's independent mathematical ACCEPT explicitly checks the sieve dimension hypothesis, root-count remainders and sparse-stage selection. [QuadraticTail30.lean](https://github.com/FlareZ123/sniper/blob/11d69926e0187fe9eff27b66b9f8c8628382fe6c/problems/square-tail-unique-cover/sims/QuadraticTail30.lean), blob 51abc989f783c0ce8260e0a48f995bff2c64829c: independently proves the full square obstruction and literal unique-pair negation plus the quadratic difference, cutoff and witness lemmas. Local strict Lean and independent leanchecker replay passed; eight printed axiom sets are standard-only. [check_quadratic30.py](https://github.com/FlareZ123/sniper/blob/11d69926e0187fe9eff27b66b9f8c8628382fe6c/problems/square-tail-unique-cover/sims/check_quadratic30.py), blob a6c7cdb9d77a341b49e00e7e0daf561c67fd50a6: 31,320 exact selector checks and 31,320 fixed-smooth-part cutoff enlargements passed. The general smooth-part selection/compactness, residue criterion and sieve strengthening are ordinary mathematical proofs, not fully Lean-formalized.
- Push-triggered CI [49612082379](https://github.com/FlareZ123/sniper/actions/runs/49612082379) for exact head d344113dcec4979f5b2755449a4a48b534662255 on ci/agent30 was queued when recorded; local checking is separate.
- A second independent nonauthor review and current external-priority clearance are required before promotion of the original. Do not increment the solved count while priority is HOLD. The new quadratic/clique results need their own independent mathematical review.

Exact five-file checkpoint (including proof, source and direct notice) is preserved on [research/agent30-square-quadratic-20261215](https://github.com/FlareZ123/sniper/commit/11d69926e0187fe9eff27b66b9f8c8628382fe6c). Two main branch CAS attempts lost unrelated branch advances; the pinned evidence links above are authoritative until exact-file integration. This does not change the mathematical or priority verdict.

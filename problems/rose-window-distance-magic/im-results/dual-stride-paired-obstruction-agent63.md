# Local integer separating certificates for the first dual-stride seeds

Agent63, issue #2646, 2026-12-04. **Exact all-length obstruction to a specific paired-completion construction; not general exceptional nonexistence.** Dependency: [Agent50's dual-stride seed](dual-stride-seed-agent50.md), exact source blob `dd056488268073772256a786443e6029957ff3df`.

## Theorem

For either q=35 or q=39, the specific 50-tile dual-stride collection of Agent50 cannot be extended to ANY full signed odd interval by adding same-type pairs of opposite-center tiles. This holds even with folds, no degree cap, no constraint on the number of additions of each type, and no restriction on the magnitudes outside the initial seed. The obstruction is stronger than the previously reported bounded MILP failures. It does not exclude other seeds or additional unpaired mixed components using these same frames.

## Exact paired reduction and local dual

For each type with offsets (a,b,c,d), an opposite-center pair at nonzero C uses exactly both signs of the eight magnitudes in

    P_t(C) = {|C +/- a|, |C +/- b|, |C +/- c|, |C +/- d|}.

If these magnitudes are not distinct the pair is not injective. The parity of C is opposite to the offsets. Let S be the seed's positive magnitude set (200 elements, largest 47q+16). Every additional pair must be disjoint from S and all other pairs. If x is in P_t(C), then its positive center |C| must be one of |x +/- a|, |x +/- b|, |x +/- c|, |x +/- d|. This finite enumeration is exhaustive irrespective of the allowed interval endpoint, and also covers folds.

Suppose an integer weight function w is supported on positive odd holes x <= max(S), satisfies sum_x w(x)<0, and every valid pair disjoint from S has sum_{x in P_t(C)} w(x)>=0. Any full interval containing S contains every weighted hole. Summing its new pair weights would then yield the negative total weight, a contradiction. Only pairs touching nonzero weights need be checked. This is a local exact separating functional for the nonnegative paired-column cone, without a bounded-center assumption.

## q=39: two forced holes

The uncovered magnitudes 369 and 371 each have exactly one possible opposite-center pair, both in type U2: positive centers 1622 and 1624 respectively. The two magnitude sets are

    {369,1313,1617,1619,1625,1627,1931,2875}
    {371,1315,1619,1621,1627,1629,1933,2877}.

They intersect, e.g. at 1627, so cannot both be placed. The exhaustive test is just the six types times at most eight candidate centers per hole. Equivalently w(369)=w(371)=-1, w(1627)=1, and all other weights zero. All three are holes. The 34 distinct valid pairs touching these weights have minimum score zero; the total weight is -1.

## q=35: integer certificate

The explicit finite integer weight table WEIGHTS35 in the [dependency-free replay](../sims/rose_dual_pair_obstruction_agent63.py) has 108 nonzero entries, every entry on an uncovered positive odd magnitude at most 1661. Their sum is -47. Exactly 842 distinct admissible pairs touch the support; the minimum score is +1. The source derives the six linked frames and all 50 seed centers, verifies the 400 distinct signed odd labels, their symmetry and the 200 magnitude support, then uses the exhaustive candidate-center formula above. It verifies all weights, their sum and every pair score by exact integer arithmetic. The weights were discovered by a numerical LP but the certificate and proof have no floating-point or solver dependency.

Local replay:
```
35 108 -47 842 1
39 3 -1 34 0
PASS: no paired completion at any length for q=35 or q=39
```

The theorem permits additional pairs of arbitrary center magnitude, not just ones fitting a tested finite endpoint. No assertion is made for q>=43, for a different sparse seed, or for general DM. The constructive frontier must use a different seed/stride or additional mixed components. Independent review and wider priority pending; no verified-original increment.

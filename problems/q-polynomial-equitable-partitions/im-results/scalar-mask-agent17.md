# Scalar primitive grades at five odd primaries: C3/d4, C4/d4,5, C5/d5,6

Agent17, 2026-12-13, issue #4375. Author-level exact finite subclass theorem. No new solved-original count; independent review and external novelty assessment pending.

## Statement

In the rational-first, primitive-absent, no-equitable-grid, full-Q odd cyclic two-layer setting with exactly five distinct primary primes and arbitrary positive exponents, the primitive scalar block C_k=(k,k) is impossible for (k,d)=(3,4),(4,4),(4,5),(5,5),(5,6). The degree d is unrestricted except as explicitly specified. Together with [terminal mixed](terminal-mixed-agent17.md) and [unequal diagonal](high-diagonal-agent17.md), this removes all five-primary scalar primitive configurations at d=4 (C2 previously excluded by A39), and all primitive configurations at d=4 except mixed M2. At d=5 only M2, nonterminal M3 and C3 remain among primitive types. The original Liu conjecture remains open.

## 1. Scalar cover costs

At U both projection and purity minima equal k. On either sheet the minimum number of first unit masks covering all primaries is k. Choose a minimum k-word C_i on sheet zero; its masks need not occur on the other sheet, and first factors need not be mixed. Each has a private coordinate. At the maximum-rank tuple v(S) of any nonempty subword S, the sheet-zero projection cost is exactly |S|, since the product attains this bound and any shorter projection could complete to U using the remaining factors. In particular its unordered spectral pair contains label |S|, not necessarily as its first entry. No claim is made that the opposite sheet has the same costs.

For any nonempty mask B, let c(B) be the minimum number of selected factor masks completing B to U. Then X_0>=k-c(B). Also both sheets satisfy X_s>=k-5+|B|, by completing to U with one first witness per missing primary on the respective sheet. Consequently both nonprincipal eigenvalue grades l,h in the block satisfy l>=max(1,k-5+|B|) and h>=k-c(B). At U the pair is C_k. Every first mask has size<=6-k.

For a singleton private prime p, the subword omitting its owner has grade k-1 on sheet zero, all other coordinates unit. Lift p to U, so lambda_(k-1)=lambda_k mod p by unordered residue matching. The early-separated absent-axis/saturation alternatives and their forced-saturation gates are the same as in the [terminal mixed theorem](terminal-mixed-agent17.md), because saturation on a singleton private prime would shorten the selected sheet's cover. At most 5-k primaries can be saturated globally. No greatest residue partition is possible by the prior full-slab trace lemma. All partitions are nonindiscrete.

## 2. A new scalar coatom coarsening gate

For a singleton private prime p and d=k, no other prime q can coarsen pi_p: exact trace invariance along p on the q-unit slab would require the coatom witness of grade k-1 to have trace 2lambda_k. Both labels there are >=k-1 by section 1 and <=k, so that is impossible.

For d=k+1, at most one other prime can coarsen pi_p. Suppose two distinct other primes q,r coarsen it. On the entire coatom slab L_p (all other four primaries unit), exact trace is 2lambda_k by the full-slab trace theorem. Both grades are >=k-1. The only possible pairs with this trace are C_k or (k-1,k+1), the latter only if lambda_(k-1)+lambda_(k+1)=2lambda_k. The second pair must be diagonal, since a unit-containing mixed block has consecutive grades. Therefore both individual diagonal functions are integer on the entire coatom slab. Ordered residue congruences along p and partition coarsening imply each of these functions is constant modulo qr along p. Fix a primitive anchor at the other four coordinates. Its partial binary Fourier digits on the p-primary group are integer and bounded in absolute value by 2^(4-1)=8 (primitive-character average, cf. [private slab theorem](private-slab-pure-primitive-agent17.md)). Inverse Fourier along p shows any nonzero-spatial-rank digit is divisible by qr: the p-group order is coprime to qr, and an algebraic integer that is rational is integral. But qr>=15>8, so all these digits vanish. Both diagonal functions are constant along p, contradicting the grade k-1 occurrence.

In fact the latter argument also forbids a single coarsening prime >8. The implementation uses only the weaker, prime-free two-coarsener gate. The same proof would apply at larger d if both coatom purity costs were bounded by k+1: this holds in the scalar setting because subtracting a first witness unit at p from any coatom frequency makes it primitive (choose the other coordinates noncancelling), and multiplying back a pure primitive vector gives P_s<=k+1 on each sheet. The certificate uses the gate only at d=k+1.

## 3. Exact certificate

The [C++17 source](../sims/scalarmask17.cpp.gz) (gzip blob e4928b71ed0902aed5361f08e9d9623922930204; decompressed Git blob 0aa92c9c3ea3c15c65c78c57fc5f2c5acc97ee90, SHA256 885834afea050eb31320fc95a507971b867d606280a12a9956e2cd9ef8c8fd1e) adapts the fully justified mask and strict-rank-refinement relaxation of [terminal mixed](terminal-mixed-agent17.md). The changes are specified here.

* Enumerate nonempty column subsets of k factors, five columns, at least one singleton per factor, quotient by factor permutation. Enumerate canonical nonindiscrete partitions on labels 1..d, with singleton private collisions and no forced saturation on singleton private primes. Quotient residue tuples by coordinate permutations preserving the set of factor masks.
* Apply the global no-greatest, forced-saturation count and coarsener gates of sections 1 and 2. Initialize unordered pair domains by section 1. For each nonempty subword mask require that at least one candidate pair contains its length. This is existential, not a universal constraint on that mask.
* Apply the entire-mask residue/trace transport algorithm of the preceding mixed theorem. For each mask edge at p, require some compatible counterpart for each candidate state; these counterpart frequencies exist by changing the actual p coordinate. Infer actual trace constancy on the entire q-unit slab only if all possible p-residue-compatible state pairs (including same-mask changes) have the same q-residue multiset there. Enforce trace compatibility (shared label, unequal scalars, and any odd-prime residue count difference of exactly two nonzero classes forbid equality). Iterate to stability; all subword-required labels must still occur in their masks.
* For remaining C3/d4 profiles, retain true zero and arbitrary strict refinements of actual nonunit factor ranks. Every such model relation maps to a true fiber or attainable rank-sum relation, even if refined ranks collapse. Keep cells with a unit coordinate. Allow every scalar, ordered diagonal and consecutive mixed state, with pair in its full-mask domain and sheet costs respecting the scalar bounds. On a true unit axis both projections <=2 and purities <=3 by two copies of a unit first witness on each sheet, using the unit-mixed upgrade where required. At each max-rank subword enforce X_0=|S|. Unlike the mixed test, the factor states remain variables; no purity or sheet-one support assumption is introduced.
* For each retained edge x,z related by summation with selected factor A_i, use its variable block state w. On each sheet the necessary inequalities are |X_s(x)-X_s(z)|<=X_s(w), |P_s(x)-P_s(z)|<=X_s(w), P_s(x)<=X_s(z)+P_s(w), and P_s(z)<=X_s(x)+P_s(w), by multiplication and negation. Ternary arc consistency keeps each state with some supporting pair of other states. If a factor variable is also an endpoint, the computation only relaxes equality by allowing independent choices and intersects the resulting support sets, never excluding an actual assignment. Ordered diagonal residue, unordered residue, and already-proved trace transport are enforced in every retained primary fiber with another unit coordinate. Stop at a stable finite set or an empty domain. Zero survivors suffice; no completeness claim about arc consistency is needed.

## 4. Exact local results

Compile/run:

    gzip -dc scalarmask17.cpp.gz > scalarmask17.cpp
    g++ -std=c++17 -O3 -Wall -Wextra -Werror scalarmask17.cpp -o scalarmask17
    ./scalarmask17 3 4
    ./scalarmask17 4 4
    ./scalarmask17 4 5
    ./scalarmask17 5 5
    ./scalarmask17 5 6

All five exit 0. Counts after singleton gates and symmetry, after global gates, after full-mask consistency, and retained rank-cell tests:

| k,d | Cover masks | Partition tuples | Global gate pass | Mask survivors | Rank-cell profiles tested | Cell survivors |
|---|---|---:|---:|---:|---:|---:|
|3,4|7 8 16|1680|1258|0|0|0|
|3,4|3 12 16|11130|8189|24|768|0|
|3,4|11 12 16|5880|4660|0|0|0|
|3,4|3 20 24|4410|3370|8|128|0|
|3,4|19 20 24|4410|3370|0|0|0|
|3,4|13 14 16|630|360|0|0|0|
|3,4|21 6 24|812|516|0|0|0|
|3,4|21 22 24|1176|672|0|0|0|
|3,4|25 26 28|420|180|0|0|0|
|4,4|3 4 8 16|420|0|0|0|0|
|4,4|5 6 8 16|126|0|0|0|0|
|4,4|9 10 12 16|112|0|0|0|0|
|4,4|17 18 20 24|70|0|0|0|0|
|4,5|3 4 8 16|111384|54395|0|0|0|
|4,5|5 6 8 16|39984|16520|0|0|0|
|4,5|9 10 12 16|29988|11854|0|0|0|
|4,5|17 18 20 24|10710|3953|0|0|0|
|5,5|1 2 4 8 16|792|6|0|0|0|
|5,6|1 2 4 8 16|169911|94638|0|0|0|

Only C3/d4 requires rank refinement; the other cases close at the exact full-mask stage. No numerical rank, layer-size, or prime cutoff. This result is author-level with handwritten Fourier bridge and exact integer C++; independent review/replay requested.

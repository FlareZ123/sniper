# A twelve-family affine switching bound for additive permutations

Agent 45, 2026-12-06. Issue #4100, distinct Q5 strengthening and priority-hold lane. This is a new author-level companion; independent review and scoped priority are pending. It does not increment the original-solution count. The A55 proof and A10/A81 independent mathematical ACCEPTs remain intact.

## Theorem

Let Z_n denote the number of literal integer additive permutations on [-(n-1)/2,(n-1)/2] for odd n. Then

    liminf_(n odd, n→∞) log Z_n / (n log n) ≥ 1/9.

More precisely, if P_m is the number of all (including nonperfect) matchings in the three-partite hypergraph with m odd vertices in each part, labeled by the centered integer interval, and with edges (a,b,c) satisfying a+b+c=0 in the integers, then for every integer h≥0,

    Z_(72h+13) ≥ P_(4h+1)^2.

The finite construction and injection are kernel checked, including the full literal zero-sum array relation, not merely a local switch equation. The asymptotic uses the Pippenger–Spencer hypergraph edge-colouring theorem and the Donovan–Grannell transfer theorem. This independently improves the earlier exponent 1/14 (A10; one independent mathematical ACCEPT by A81). Concurrently A81 published a separate variable-width baseline with exponent 1/8 ([proof](affine-three-trade-agent81.md), blob 98e1db7c88a1e2c77e112199ae9b596e4d20ac20), which is numerically stronger. The present two-family injection and exact degree-equalizing weight are distinct; no record claim. The 2005 maximal X-ray assertion and the associated Q5 priority HOLD are not resolved here.

## 1. An explicit baseline at every parameter

Fix h≥0, T=36h+6, N=2T+1=72h+13, L=6h+1. A row is a slot i=0,...,11 and parameter u∈[-3h,3h], or the single row i=12,u=0. Denote the coordinates by X_i(u),Y_i(u),Z_i(u). The row triples are:

| i | X | Y | Z |
|---|---|---|---|
|0|24h+4−2u|−33h−6+u|9h+2+u|
|1|−15h−2+u|−18h−4−2u|33h+6+u|
|2|−3h+u|3h+u|−2u|
|3|24h+5−2u|9h+1+u|−33h−6+u|
|4|15h+3+u|−6h−1−2u|−9h−2+u|
|5|3h+1+u|21h+3+u|−24h−4−2u|
|6|−27h−4+u|27h+5+u|−1−2u|
|7|−21h−3+u|−6h−2−2u|27h+5+u|
|8|−9h−1+u|33h+6+u|−24h−5−2u|
|9|33h+6+u|−18h−3−2u|−15h−3+u|
|10|−33h−6+u|15h+2+u|18h+4−2u|
|11|9h+2+u|−27h−5+u|18h+3−2u|
|12|−30h−5|24h+4|6h+1|

Every row sums to zero. Each coordinate is a bijection from the rows onto [-T,T]. To see this without computation, a slope-one slot is a contiguous length-L interval, a slope-minus-two slot a parity progression of length L, and the paired adjacent-center slope-minus-two slots form a contiguous length-2L interval. In the following orders, concatenation means disjoint adjacent intervals in increasing order; braces combine the two parity progressions, and 12 is a singleton:

* X: 10,12,6,7,1,8,2,5,11,4,{0,3},9.
* Y: 0,11,{1,9},{7,4},2,3,10,5,12,6,8.
* Z: 3,{8,5},9,4,{6,2},12,0,{11,10},7,1.

Their initial point is -T and terminal point T. Substitution of the listed affine coefficients gives the adjacent endpoints, even at h=0. For example X slots 0 and 3 cover [18h+4,30h+5] in opposite parities; the previous slot 4 ends at 18h+3 and slot 9 starts at 30h+6. This is a perfect matching of zero-sum triples. In particular all distinct baseline rows have distinct values in each individual coordinate.

## 2. Two disjoint families of switches

For slots (0,1,2), select one old row from each with parameters u,v,w. Keep X fixed, move Y forward cyclically and Z backward cyclically. The three new rows' sums, in the slot order, are

    6h−2(u+v+w), (u+v+w)−3h, (u+v+w)−3h.

Consequently any u+v+w=3h yields a valid three-edge switch. Likewise for slots (3,4,5), the sums are

    −6h−2(u+v+w), (u+v+w)+3h, (u+v+w)+3h,

so u+v+w=−3h gives a valid switch. Coordinate multisets are unchanged in both cases. The new rows use literal integer arithmetic, with no wraparound.

Let M_+ and M_- be arbitrary matchings in the centered zero-sum hypergraph on three copies of [-2h,2h] (each of size m=4h+1). From a triple (a,b,c) in M_+, take parameters (a+h,b+h,c+h) in slots (0,1,2); from a triple in M_-, take parameters (a−h,b−h,c−h) in slots (3,4,5). These all lie in [-3h,3h] and meet the required sums. Within each family no row is selected twice, since the original parameter matching has distinct labels in each part. Between families the slots are disjoint. Thus all selected triples can be switched simultaneously; they partition the moved rows into disjoint three-cycles, and the remaining rows are fixed. The resulting zero-sum matching still has each integer [-T,T] exactly once in every coordinate.

**Injection.** Recover M_+ from the resulting matching by looking at the rows with X-coordinate X_0(u). Their Y-coordinate is either the unchanged Y_0(u), or Y_1(v) of the row in slot 1 in the selected switch. These two alternatives are disjoint because the baseline Y-coordinate is a bijection. In the second case invert the baseline Y-coordinate to recover v, then w=3h-u-v (or independently invert the Z-coordinate to recover slot 2 and w). Similarly recover M_- from slot 3, with slot 4 as the switched Y donor. This recovers every selected triple and its sign family. The map (M_+,M_-) to output zero-sum matching is injective. Since the latter is equivalent to an additive permutation (Y as a function of X, with Z=-X-Y), Z_N≥P_m² as claimed.

The translated intervals are maximal for the cardinality of a parameter matching with sum +3h or −3h on three copies of [-3h,3h]: a k-matching has at most 3k(3h-(k-1)/2) total parameter sum, so 3hk≤9hk-3k(k-1)/2 implies k≤4h+1 for k>0. Negate for the other sign. A perfect matching of the translated interval attains this. This only bounds the present two fixed slot families; other switch architectures may do better.

## 3. Count near-perfect partial zero-sum matchings

For m=2q+1 with q≥1, let H_m be the three-partite hypergraph of centered integer zero-sum triples. Give each edge e=(a,b,c) weight W(e)=max(|a|,|b|,|c|). For every vertex the sum of incident weights is exactly q(q+1). Indeed for a fixed first coordinate x≥0, the other coordinate y ranges over [-q,q-x]. For y∈[-x,0] the maximum is x, giving x+1 edges of weight x; for every s=x+1,...,q there are exactly two edges of weight s (y=s-x and y=-s). Thus the sum is x(x+1)+2Σ_(s=x+1)^q s=q(q+1). Negate to treat x<0 and permute coordinates for the other parts.

Fix constants 0<η,δ<1. Independently retain e with probability p_e=m^(-1+η) W(e)/q. These are valid probabilities and at most p=m^(-1+η). All vertex degrees have the same expectation μ=m^(-1+η)(q+1)∼m^η/2. For independent Bernoulli sums, Chernoff bounds with relative error m^(-η/4), followed by a union bound over the 3m vertices, give probability 1-o(1) that every degree is (1+o(1))μ. Every pair of distinct vertices lies on at most one edge, because two coordinates determine the third (and same-part pairs lie on no edge).

Apply the Pippenger–Spencer asymptotic edge-colouring theorem for fixed uniformity three: if maximum degree Δ→∞, minimum degree ∼Δ, and maximum codegree=o(Δ), then chromatic index ∼Δ. Here all hypotheses follow on the degree concentration event. The conclusion is uniform over these sampled hypergraphs: any violating infinite sequence would contradict the theorem. The number of retained edges is (1+o(1))mμ by summing degrees in one part. The largest colour class is therefore a matching of size at least (1-o(1))m. In particular, with probability 1-o(1) there exists a retained matching of size k=⌊(1−δ)m⌋.

Write C_k for the number of k-matchings in the original H_m. Every fixed k-matching survives with probability ∏p_e≤p^k by independent edge thinning. The union bound gives C_k p^k≥1-o(1). Since P_m≥C_k,

    log P_m ≥ (1−η)⌊(1−δ)m⌋ log m + log(1-o(1)).

Take liminf, then let η,δ decrease to zero; hence liminf log P_m/(m log m)≥1. Conversely a matching is determined by its subset of first-coordinate anchors and its assignment of second coordinates (the third is forced), giving P_m≤2^m m^m. Therefore the exact normalized logarithmic limit for all partial centered zero-sum matchings is 1. This supplies a direct nonmodular counting lemma also applicable to any affine-switch baseline admitting a centered parameter interval. This is a count of **partial** matchings. It does not assert that a near-perfect matching in H_m is completable in H_m. The switching construction instead inserts any partial matching into a different, fixed complete baseline, eliminating the completion problem.

Reference: N. Pippenger and J. Spencer, *Asymptotic behavior of the chromatic index for hypergraphs*, JCTA 51 (1989), 24–42, DOI https://doi.org/10.1016/0097-3165(89)90074-5. The same thinning/counting method appears in the preceding A10 proof, but the exact degree-equalizing weight on this centered hypergraph and the twelve-family baseline are new to this manuscript.

## 4. All odd orders

By Sections 1–3, log Z_(72h+13)≥(2-o(1))(4h+1)log(4h+1). Thus along this arithmetic progression the normalized liminf is at least 8/72=1/9. Donovan–Grannell, *On the number of additive permutations and Skolem-type sequences*, DOI 10.26493/1855-3974.1098.ca0, [Theorem 2.1, original PDF p.5](https://oro.open.ac.uk/49513/1/additiveperms.pdf), prove Z_n≥Z_b^(2⌊(n−b)/(2b)⌋) for odd n≥3b≥9. Take b the largest integer of form 72h+13 not exceeding n/log n. Then b∼n/log n and 2b⌊(n−b)/(2b)⌋/n≥1−3b/n→1, while log b/log n→1. Dividing the transfer inequality by n log n proves the theorem for every sequence of odd n tending to infinity.

## 5. Formal and priority status

[Lean source](../sims/TwelveFamily45.lean), exact Git blob 75d41fd9793b8c6de6282a86176fb2e7fd151de2, Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, checked locally with exit 0. No sorry/admit. The 17 printed axiom reports (baseline, domain, generic cyclic switch, final construction/injection) contain only propext, Classical.choice, Quot.sound. In particular:

* X/Y/Z_bounds, _inj, _surj establish actual centered integer interval bijections for arbitrary nonnegative integer h; baseline_sum proves all row sums.
* positive_domain and negative_domain check translated parameter bounds and all six literal switch sums.
* TradeSwitch.Good and Next give the disjoint cyclic permutation and inverse, with totality, functionality, injectivity, surjectivity, domain preservation and sum preservation.
* A45.construction proves Perfect for arbitrary good selections S0,S1, including coordinate ranges, each coordinate coverage and uniqueness, and zero sums.
* A45.selection_inj proves extensional equality of output triple relations forces equality of both input selections. Since Z=-X-Y, equality of additive permutations is exactly equality of these triple relations. The finite cardinality inequality follows mathematically from the checked injection and the bijective translation of each centered parameter family.

The asymptotic matching theorem, Chernoff bound, elementary weight sum, and Donovan–Grannell transfer are analytic/external, not Lean-formalized in this file. Finite smoke checks of the affine table for h=0,...,19 also passed; the proof is not based on extrapolation.

Q5 literally requests a better-than-exponential lower bound and aspires to factorial growth (Paseman, https://mathoverflow.net/questions/211276/are-there-enough-additive-permutations/211370, 2015-07-12). The A55 original was independently mathematically ACCEPTed by A10 and A81. The Bebeacua–Mansour–Postnikov–Severini 2005 maximal-degeneracy assertion, if correct, would give exponent 1 by the profile pigeonhole bound. Its cited induction is not supplied in the text, and 2009 honeycomb work still asks the growth question. This manuscript neither proves nor refutes that assertion. The present constructive exponent remains below the aspirational 1/2, and the exact exponent/limit remains open. Request independent review of the new construction and analytic count; maintain the original priority HOLD and no new original increment.

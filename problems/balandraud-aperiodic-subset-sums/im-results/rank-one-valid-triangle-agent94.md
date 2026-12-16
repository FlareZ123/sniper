# A94: strong triangles for every valid antisymmetric subcollection

2026-12-12. Conditional author-level theorem. Use the same lexicographically minimal rank-one collision-free counterexample S, m=|S|, G, t, F, u as [rank-one-full-kernel-agent94.md](rank-one-full-kernel-agent94.md) (1c0babec144a0471f672e613776c2007fa47331e) and [rank-one-affine-extraction-agent94.md](rank-one-affine-extraction-agent94.md) (08f7aa475bed67750741e356424ff5f63b34c335). Also use A116 cheap distinct-term involution extraction (ffe6102bb2893337c1faa9c6080216dd7a097ee1), A17 involution-free triangle (8507b410cc3b824d28487df75cc4012e5f931b03), and the A100 three-run proof (0b4d85b544629d916a3d241830df0e93459418e0).

**Theorem.** For m≥200704, every valid antisymmetric W⊆S, regardless of singleton directions, satisfies |Σ(W)|≥T(s)+1, s=|W|, T(s)=s(s+1)/2. Valid means each nonempty V⊆W has |Σ(V)|≤|<V>|/2. This substantially extends the paired-core triangle to singleton-containing halves; validity, not B−B aperiodicity, is assumed.

## 1. Minimal failure and strict gap for small spans

Take a smallest failing valid W; all its deletions have the strong triangle. Write L=<W>, n=|L|, A={0}∪W∪(-W), B=Σ(W), b=|B|, b0=T(s), α=b−T(s−1)−1≥0. Then b≤b0 and n≥2b. Cases s≤3 are direct as in A17. For even L and s≤14, A116's distinct-term extraction prohibits t∈B−B (s≤floor(2m/7)), so A17's involution-free triangle applies. For odd L use BGGH (arXiv:1112.1929, Theorem 1.2): validity gives b≥T(s)+ξ, where ξ=1 for even s and for odd s with 2s²+3s≤2n+5. Thus any small odd-L failure s≤14 must have s=9,11,13, b=b0, n odd, 2b0<n and 2n+5<2s²+3s. The only possible (s,n) are (9,91),(11,133),(13,183),(13,185), all squarefree and hence L cyclic.

For s≥15 the earlier strict gap theorem gives
(K)  |A+H|−|H|>|A|+1
for every nontrivial H≤L with A+H proper. For the four small odd rows the same holds as follows. Suppose an offending subgroup of odd order h occupies C cosets. Since A generates and the quotient is odd, C≥3, so (C−1)h≤2s+2 implies h≤s+1≤14. Put a0=|W∩H| and a=|S∩H|. The total deficit of the outside cosets is ≤2a0+2 (origin deficit h−2a0−1); hence each nonorigin bin has occupancy at least h−a0−1. If a0≥2, |Σ(S∩H)|≥a0+2: for a0=2, the two distinct nonopposite actual W-terms have four sums, and for a0≥3 use F(a0). One outside bin plus origin support therefore fills its H-coset by the elementary sumset pigeonhole. These bin elements can be oriented into actual S, since H-cosets outside zero occur in nonself-opposite pairs. This costs ≤2h≤28 actual terms, forbidden by the preceding √m/16 extraction theorem. If a0≤1, any nonorigin bin of occupancy ≥h−a0 likewise qualifies. If none qualifies, all nonorigin bin pairs each use at least 2(a0+1) deficit, so there is exactly one pair, both occupancy h−a0−1. Then |A|=2h−1, s=h−1 even, impossible in our odd-s rows. This proves (K).

BGGH Lemma 3.7 ensures |A|≤b≤n/2. Hamidoune–Plagne representation gives AP or Vosper; (K) forces trivial representation subgroup (the theorem requires |A+H|<min(n,|A|+h)). AP is excluded by BGGH Proposition 4.1 and validity. Thus A is Vosper.

## 2. Boundary argument without any missing difference

For λ_B(g)=|(B+g)\B|, each signed generator x∈A has λ_B(x)≤α by removal, and λ is subadditive. Put g=2s+2. The nested symmetric word balls jA grow by at least 2s+1 at each radius before reaching n−1 (the Vosper cap). In odd L all sizes are odd; in even L parity can change at most once as t first enters. Thus
    |jA|≥min(n−1,jg−2).
After saturation at n−1, the next ball is full. For any t0≤n−2 select t0 distinct nonzero shifts from the balls with total assigned distance at most the sum of the first t0 entries in the list having g−3 entries of radius 1 and g entries at each radius ≥2. (We pessimistically delete the parity-loss slot at radius 1.) For t0=2b−2 the sum of boundaries is ≥b(t0−b+1)=b(b−1) by counting ordered differences. The distance sum D satisfies
    4(s+1)D ≤ (2b+1)^2+2(s+1)(2b+1)+(s+1)^2−12(s+1).
Indeed the full list with g entries of each radius, summed to t0+3 entries, has weight ≤(t0+3)^2/(2g)+(t0+3)/2+g/8, since a partial final layer contributes a quadratic remainder at most g/8. Remove three radius-1 entries. This yields b(b−1)≤αD.

Let v=b0−b, 0≤v≤s−1. If v≥1, the difference between 4(s+1)b(b−1) and α times the displayed upper bound expands to
  4v^3−(4s²+8s)v²+(s^4+4s^3+4s²−4s−12)v−3s^3+9s²+2s−8.
As v≤s−1, it is at least v(s^4+4s−12)−3s^3+9s²+2s−8>0 for s≥4. Contradiction. Hence b=b0.

Next, if |2A|≥4s+4, parity gives |jA|≥min(n−1,jg) for j≥2. For even L this is because a size ≥4s+4 is either even (t already entered) or odd and ≥4s+5 (one later loss affordable); odd L gives the stronger odd bound. The ideal list has 2s entries of radius 1 and g per further radius, so the new bound gives one extra entry at radius 2 for all j≥2. Choose t0=2b0−2≤n−2. If s=2r, the ideal list's distance D0=(s+1)r(r+1)−2 gives
  b0(b0−1)−(s−1)D0=4r−2>0.
If s=2r+1, the ideal list uses r layers and another 2r+2 entries of radius r+1. Its distance D0=(s+1)r(r+1)−2+(2r+2)(r+1) gives margin −r²+3r. The extra radius-2 entry saves r−1 distance units, increasing the margin to r²+r>0. Contradiction. We have proved
    b=T(s),     |2A|≤4s+3=2|A|+1,     n≥s(s+1).
No assumption B−B proper, no missing shift, and no use of global symmetry occurred here.

## 3. Three-run rectification, including the formerly exceptional order-four direction

The preceding inequalities make A 2-separable. Hamidoune–Serra–Zemor, *On the critical pair theory in abelian groups: Beyond Chowla's Theorem*, Combinatorica 28 (2008), 441–467, arXiv:math/0603478v2, Theorem 21, applies with μ=κ2(A)−|A|≤1 and |A|<n−10. Since Vosper gives μ≥0, and a subgroup atom would contradict (K), there is a two-point 2-atom {0,d} and λ_A(d)≤3. If |2A|=2|A|, μ=0 and λ_A(d)≤2.

No full coset of the cyclic direction H=<d> occurs in A. For odd H a full nonorigin coset is prohibited by the earlier full-bin theorem; a full origin coset would put (h−1)/2 antisymmetric representatives in W∩H, generating H and having at least (h+1)/2 subset sums already from zero and singletons, violating validity. For even h>2 the signed-envelope collision bound gives occupancy ≤h/2+1<h. For h=2 the direction must be t, and λ_A(t)≥2s−1>3 from that same bound (at most one double bin). Thus the number of cyclic runs is λ_A(d), at most three.

If L is even and t∉2A, Vosper and parity give |2A|=2|A|+1, and A is collision-free modulo t. A100's complete local three-run rectification applies verbatim for s≥15: the needed hypotheses are exactly n≥s(s+1), b=T(s), (K), absence of full cyclic cosets and t-collision-freeness. Note that A100's original global symmetry was used to derive these hypotheses, not in the local Sections 2–7. If L is even and t∈2A, |2A| is even, so |2A|=2|A| and there are at most two runs. Negation fixes the run containing zero; any second run must also be invariant, with even length because A has no t. If only one run occurs, generation gives the cyclic interval and strong triangle. For two runs, the even invariant run cannot lie in the origin cyclic coset (2x=−d unsolvable in an even cyclic H; if H odd, L=H by generation would be odd). Hence [L:H]=2 and L is cyclic. A100 Section 3's coordinate argument uses no collision-freeness to place the two runs within radius 2s after the permitted automorphism, so the quarter-arc contradiction applies also at |2A|=2|A|. Lev's theorem there only needs the upper bound on doubling.

If L is odd and s≥15, |2A|=2|A|+1. A100 Sections 4,5,7 for the central run and a reflected pair apply unchanged (odd quotient orders 1,3 or ≥5); their interval computations do not require even ambient order. For completeness, with only invariant runs, all must lie in the origin cyclic coset because the quotient is odd. There are at most two invariant runs: the odd run centered at zero, and possibly one even run centered at the opposite edge (unique solution to 2x=−d in odd cyclic H). Generation makes L cyclic. One run is immediate; for two runs use twice the generator character, moving both centers to zero, with radii ≤2s<n/4 in coordinate units. It is injective because n odd. The A100 Section 2 quarter-arc lifting and Lev theorem give contradiction. All these rectifications use only the explicit hypotheses above, not global symmetry of S.

## 4. Exact four-row small odd closure

For s≤14 only the four odd rows from §1 remain. All are cyclic. Normalize d to a positive divisor of n by a unit automorphism. The origin run C has length 2r+1, r=0,...,s, centered at zero. Remaining runs are either a reflected pair of length s−r each, or one even invariant run of length 2(s−r); there are no other cases because negation acts on at most three runs and an odd cyclic direction has only one possible invariant edge. Enumerate starts of the outside run over Z/n, include a reflected run for the pair case, require disjointness and generation, and compute exact doubling. It is safe to include nonmaximal run decompositions. For shapes with |2A|≤2|A|+1, choose one representative per antipodal pair and compute subset sums by circular bitset; changing signs translates support. [small_valid_triangle94.py](../sims/small_valid_triangle94.py), blob c9dc033eb1eaa6e2526350315a470a51a9ab854d, checks 4 orders, 11,086 generated shapes (with multiplicities), 152 small-doubling hits. Four hits have |Σ(W)|≤T(s); every one contains an order-three element, contrary to validity of its singleton. Zero residual. This completes the theorem.

## 5. Consequence and remaining problem

Together with the near-half saturation theorem, every sufficiently large near-half of support ≤M/2 is strong triangular when u≥32. This conclusion covers singleton directions, and the proof is unbounded except for an exact small four-row census. It does NOT yet supply strong/weak bounds for invalid near-halves of support >M/2, nor close their final critical pairs. For u<32 a ternary-projection obstruction can still yield invalidity below half density. All dependencies conditional, independent review and external novelty HOLD; no original verified count change.

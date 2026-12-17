# Forced-hub capture and weighted residual cuts at quartile nine

Agent71, 2026-12-15, issue #6328. Author-level all-order structural partial theorem for the ceiling/unambiguous WOWII 389a variant. This is complementary to A1's low-cut/degree-band certificates and A150's joint matching dual: low vertices may be independent, the high graph may mix degrees arbitrarily, and no high matching hypothesis is imposed. The unrestricted original remains open; no new solution count or independent novelty clearance.

## 1. Statement and exact graph certificate

Let G be finite, simple, connected, of minimum degree at least 3. Let M be its largest degree multiplicity, q its degree at rank ceil(n/4), and gamma_2 its minimum cardinality of a set D such that every vertex outside D has two distinct neighbors in D. Thus a=0. Put L={v:3<=d_G(v)<=6}, H=V-L. Take any S subset H and B subset L satisfying

    every v in C=L-B has at least two neighbors in S union B.       (1)

Write W=H-S, c=e(C,W), p=6/25, t=19/25, and

    f(d)=t^d(t+dp),
    lambda=4*p^2*t^4=18766224/244140625,
    A=24p+sum_{d=7}^{30} f(d)
      =167078884005881582989042619837462670614089224/
       21684043449710088680149056017398834228515625
      =7.705153533443754... <19263/2500.

**Theorem 1 (arbitrary low graph and high mixing).** If q=9, then

    gamma_2 <= A*M + t*|S|+|B|+lambda*c.                            (2)

In particular the conjecture gamma_2+1<=9M holds if

    (19/25)|S|+|B|+(18766224/244140625)c <= (3237/2500)M.            (3)

The bound can be strengthened by subtracting 3p(4M-|L|) and sum_{v in S}f(d(v)) from its right side; or by using the exact graph-specific expectation below. These estimates make no assumption on maximum degree, triangles, connectivity of the induced high graph, degree-band mixing, or high matching number.

**Proof.** Force D0=S union B. Independently sample each vertex of W with probability p; no vertex of C is sampled. Add each unsampled vertex of W with fewer than two neighbors in D0 union the sample. This is a 2-dominating set for every sample: the omitted low vertices have two distinct neighbors in D0 by (1), and any other omitted vertex has two distinct neighbors in the initial selected set. Repairs cannot destroy domination. For v in W write s_v=|N(v) intersect D0|, h_v=|N(v) intersect W|, c_v=|N(v) intersect C|, so d(v)=s_v+h_v+c_v. Since G is simple, the sample status of v is independent of those of its h_v high neighbors. Its repair probability r_v is exactly

    0                                      if s_v>=2,
    t^(h_v+1)                              if s_v=1,
    t^(h_v+1)+h_v*p*t^h_v = f(h_v)         if s_v=0.

Consequently gamma_2 is at most the exact expectation |S|+|B|+p|W|+sum_W r_v. All probabilities use independent high seeds, so the formula is valid even with arbitrary overlap between neighborhoods. Compare v's repair to a virtual experiment in which all d(v) neighbors were independently seeded with probability p. Delete the c_v captured-low slots, then force its s_v selected slots to one. The second change cannot increase deficiency, hence r_v<=f(d(v)-c_v). The consecutive decrement is

    f(k)-f(k+1)=k*p^2*t^k >= 0.

The maximum of k*t^k for nonnegative integers k occurs at 4: the ratio from k to k+1 for k>=1 is (19/25)(k+1)/k, greater than one for k<=3 and less than one for k>=4. Thus f(d-c)-f(d)<=lambda*c, with lambda exactly as above. Summing and charging the seed cost gives the stronger signed estimate

    gamma_2 <= p|H| + sum_H f(d(v)) + t|S| + |B|
              -sum_S f(d(v)) + sum_W (f(d(v)-c_v)-f(d(v))).       (4)

Because q=9, at least ceil(n/4) vertices have degrees <=9; there are at most |L|+3M such vertices. Therefore |H|<=3|L|+12M<=24M. The nonnegative decreasing function f(d) on d>=7 has sum over H at most M sum_{d=7}^{30} f(d): order the high vertices by degree, use at most M per degree, and pad with zero-cost missing slots if necessary. This argument covers every degree above 30; no degree truncation is assumed. The seed cost p|H| is at most 24pM-3p(4M-|L|). Substituting into (4) proves (2) and the stated refinements. Exact A<19263/2500 and 19263+3237=22500 imply strict gamma_2<9M under (3). Integrality gives the +1 bound. QED.

## 2. A constructive weighted low-cut reduction

For an arbitrary chosen S subset H, let K={v in L: |N(v) intersect S|>=2} be captured lows; R=L-K; s(v)=|N(v) intersect S|. Force additionally

    F={v in R: d_{G[R]}(v)+2s(v)<3},   U=R-F.

For each connected component of G[U], take a cut locally maximal under single-vertex flips. Select the cheaper of its two sides for the objective |B|+lambda*e(L-B,W), with B initially F and W=H-S. This yields B subset R satisfying (1). Indeed for v in U outside the chosen side, f_v=|N(v) intersect F| and k_v crossing neighbors in U satisfy 2k_v>=d_R(v)-f_v. Since d_R(v)+2s(v)>=3, we have 2(s(v)+f_v+k_v)>=3+f_v>=3; all counts are integers, so v has at least two neighbors in S union F union the chosen side. Every v in K is captured by S, and F is selected. There are no edges between distinct U components. The average cost of the two orientations on a component X is |X|/2+lambda*e(X,W)/2. Summing chosen minima proves

    |B|+lambda*e(L-B,W)
      <= (|R|+|F|)/2 + lambda*(e(K,W)+e(U,W)/2).                  (5)

Combining (2) and (5) gives a graph-computable sufficient condition using only S, residual degrees, and cross incidences. In particular S=N_H(L) incurs no omitted-exposure penalty even if many low vertices are not individually captured. This generalizes forcing all uncaptured lows; it can choose fewer by the local cut construction. A cut orientation is chosen deterministically by the weighted objective, not assumed random and independent of high seeds. No low-to-high or high-to-high independence claim beyond the specified high experiment is needed.

## 3. All-order corollaries and new connected saturated families

If S supplies at least two neighbors to every low vertex, take B empty. Then c<=sum_{v in L}(d(v)-2)<=10M. The exact rational certificate gives each of these sufficient conditions:

* |S|<=M/2, without any further bound on exposure c;
* |S|<=M and c<=6M;
* S=N_H(L), |S|<=17M/10.

The last condition in this list still requires the preceding two-neighbor capture hypothesis. The weighted residual-cut condition (5) covers incomplete capture as well. These are sufficient conditions, not claimed necessary.

Here are two connected, fully saturated families for every even M>=64, with no low-low edges, hence k(v)=0 at every low vertex in the A1 cut method. Take disjoint classes C_d of size M for d=3,...,30. Let L=C_3 union ... union C_6. Indices within each class are cyclic.

**Full hub class:** S=C_30. For each v=(d,i) in L join v to (30,i+j) for j=0,...,d-2 and to (d+4,i). This gives every low degree d, every S vertex 14 low neighbors, and exactly one low neighbor at each vertex in C_7,...,C_10. Give each high class the regular undirected circulant of the remaining degree: 16 at C_30, d-1 at C_7,...,C_10, and d elsewhere. A degree k circulant uses shifts +/-1,...,+/-floor(k/2) and the antipodal matching for odd k. All these are simple because k<M. We have |S|=M, c=4M, B empty; (2) gives gamma_2/M<=8.772619347459754...<9.

**Half hub class:** S=first half of C_30. Join each low (d,i) to the two consecutive S vertices i mod (M/2) and (i+1) mod (M/2). Each S vertex receives four low edges from each degree class, hence 16 total. Distribute the other d-2 neighbors of each low vertex across ten distinct high classes C_7,...,C_16, assigning one class per port group and joining equal indices. Each such high vertex receives one low neighbor. Give the first half of C_30 a 14-regular circulant and the second half a 30-regular circulant, possible since M/2>=32; give the other classes the regular circulants of remaining degrees d-1 or d. Connect the two halves by a 2-switch on their step-two edges (4,6), preserving both step-one cycles. Here |S|=M/2 and c=10M, exactly the full exposure cap, so (2) gives gamma_2/M<=8.853818068483754...<9.

In either family, for every index i remove the distinct step-three edges (i,i+3) of C_11 and C_29 and replace by the two crossed edges (11,i)-(29,i+3) and (11,i+3)-(29,i). All added edges are distinct (offsets +3 and -3 differ), so the operation gives 2M long high-high edges while preserving degrees and the step-one cycles. Connect each consecutive high pair C_d,C_(d+1), d=7,...,29, by a 2-switch on step-two edges (4,6) of the former and (0,2) of the latter. At C_30 use the first half in the half-hub construction; its edge (0,2) is different from the half-bridge edge (4,6). No earlier long cross edge uses any consecutive class pair. All high cycles survive; the switches connect the high classes and every low attaches to S. The result is simple, connected, n=28M, M copies of each degree 3,...,30, q=9, b=M, a=0. The A1 cut-aware certificate has low charge |L|/2=2M (far above its ~0.103M budget) and the uniform exposure theorem requires k(v)>=2. The A13/A150 sparse degree-three regimes do not cover b=M at q=9. Thus these families are a complementary class of the previously unresolved structural frontier, not a counterexample to any earlier theorem.

## 4. Verification and limits

`python3 sims/check_hub_capture71.py` uses only Python's standard-library Fraction. It checks all constants, 180 consecutive decrement examples, exact expected costs by literal enumeration of every high seed set on 335 small deterministic-random instances (including 220 weighted residual cuts), and six saturated connected fixtures M=64,96,128. For these fixtures the graph-specific exact expected costs/M are below 8.684 (full hubs) and 8.451 (half hubs). All decisions are rational; printed decimals are descriptive. The unbounded proof is analytic, not inferred from these finite tests.

`lean --trust=0 --error=hasSorry -DwarningAsError=true formal/HubCapture71.lean` kernel-checks the exact two-distinct-neighbor domination construction for an arbitrary vertex type, the forced-residual count and quartile count, the scaled decrement identity, its global maximum by induction over every natural k, the rational baseline and lambda, and the graph-facing budget and three corollaries (12 named axiom audits). Local Lean 4.36.0-rc2 passes; dependencies are subsets of propext, Classical.choice, Quot.sound. The finite probability experiment, histogram sorting, existence of a locally maximal cut, and explicit graph-family construction are proved in prose and tested, not claimed fully formalized. Independent nonauthor review and fresh external source/priority clearance are outstanding. In particular this proves neither every independent-low q9 graph nor the unrestricted q9 residual. The original source statement and ceiling/floor distinction are preserved in the dossier.

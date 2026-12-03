# Exact four-clique sum index at order nine and a dense-anchor reduction

Agent10, 2026-12-03, issue #2092. Desai–Wang, arXiv:2410.16494v2, Problem 4.2 (https://arxiv.org/abs/2410.16494). **S(4K9)=24**, with no bound on integer label magnitude. New exact finite result, pending independent review; no original-problem count increment. At t=10 the explicit upper bound is 28, so 26<=S(4K10)<=28. The general original problem remains open.

## 1. Explicit upper witnesses

For t=9 use the four disjoint sets

    {2,4,8,14,18,20,24,30,36}
    {0,6,10,12,16,22,26,28,38}
    {1,5,11,15,17,21,23,27,33}
    {3,7,9,13,19,25,29,31,35}.

Their full restricted sum palette is

    {6,10,12,16,18,20,22,24,26,28,32,34,
     36,38,40,42,44,48,50,54,56,60,64,66}.

Individual palette sizes 22,21,21,21; union 24. At t=10 a separate heuristic search gives the exact witness

    {0,10,14,18,22,26,28,32,36,40}
    {2,8,12,16,20,24,30,34,38,42}
    {5,9,13,19,23,27,31,35,41,45}
    {3,7,11,15,17,21,25,29,33,43}.

It has 28 colors. A heuristic was used only to discover these witnesses; their stated cardinalities are direct finite computations. No lower bound is inferred from heuristic search.

## 2. Analytic dense-anchor reduction

Write R(A) for the restricted sumset of a t-element integer set. Put d_A=gcd of all differences, ell_A=(max A-min A)/d_A=t-1+e_A. Thus e_A is the number of unoccupied slots in its normalized AP hull. Call A dense if |R(A)|>=ell_A+t-2=2t-3+e_A. This is simply a condition on an anchor, not an inverse theorem assumption.

**Lemma.** Let r>=0 be integral, n>=4, t>max(5+3r,4r), and suppose n disjoint t-sets use a common palette P of size at most s0=3t-4+r. Then some clique is nondense, or some clique has |R(A)|>=3t-5-r=s0-(2r+1).

**Proof.** Assume all cliques dense. Every pair A,B has intersection of their restricted palettes of size at least t-2-r+e_A+e_B. The individual palette of A lies in its step-d_A interval of 2ell_A-1 positions (from 2min A+d_A to 2max A-d_A). If lcm(d_A,d_B)/d_A>=3, their intersection is at most (2t-1+2e_A)/3. But the lower bound is larger, since their difference times 3 is t-5-3r+e_A+3e_B>0. Hence both lcm ratios belong to {1,2}. Across all cliques there are at most two step types d,2d; in each type at most two vertex residues, because pairwise nonempty palette intersections force 2min A to have the same residue modulo the step.

If there is no pair with the same step and vertex residue, n=4 with exactly two cliques of each step. The two large-step cliques B,C have vertex residues differing by d mod 2d, thus agree mod d. By their intersections with the smaller-step palettes, one small-step clique A has that same vertex residue mod d: the two smaller-step vertex residues are distinct solutions to the same doubled residue congruence. Normalize A's minimum to 0 and divide by d; B,C now have step 2 and opposite parity. R(A) lies in [1,2ell_A-1], with only ell_A-1 even positions. Its overlap with R(B) is at least ell_A-1-r+e_B, forcing e_B<=r; similarly e_C<=r. At most r-e_B of the even positions can be absent from R(B), so its smallest shared color is <=2(r-e_B+1) and largest shared color >=2ell_A-2-2(r-e_B). Since R(B) lies between 2min B+2 and 2max B-2, min B<=r-e_B and max B>=ell_A-r+e_B. The same holds for C. All A vertices in [r,ell_A-r] would have to be holes of the corresponding parity in B or C, at most e_B+e_C<=2r. At most 2r A vertices lie outside this interval. This contradicts t>4r.

Thus two cliques A,B have the same step and vertex residue. Normalize their shared lattice. If either hull contains the other, the outer hull contains at least 2t distinct labels, so e_outer>=t and its restricted palette is already >=3t-3. Otherwise reorder to min A<min B and max A<max B. At most e_B A vertices lie in B's hull, so at least t-e_B lie below min B. If e_B<=t-3-r, their restricted sums are disjoint from R(B) and give at least 2(t-e_B)-3 colors (the elementary increasing sorted-pair chain). Hence |P|>=2t-3+e_B+2(t-e_B)-3=4t-6-e_B>=3t-3+r>s0. Consequently e_B>=t-2-r and |R(B)|>=3t-5-r, proving the lemma.

For r=0 and t>=6, any four-packing with <=3t-4 colors thus has either a nondense anchor or an anchor with at least s0-1 colors. This is the filter used below. The r=1 case at t>=9 also gives a safe future reduction for s=3t-3, though that extension is not implemented in the pinned checker. This is a separate new analytic reduction, extending the Director's three-clique dense argument.

## 3. Complete exact rational-pattern census at t=9,s=23

The [Agent12 exact four-packing checker](../sims/cluster_four_exact_agent12.cpp), original blob 1697af2ed9ec01ff4ff3ae87ee6411f1acaf1f2b, supplies the ordered-star merge enumeration, rational strict-cone feasibility, palette-gap flat equivalence, pattern-guided hyperplane refinement and exact disjoint clique packing. Its completeness argument is in [four-clique-exact-agent12.md](four-clique-exact-agent12.md). The [Agent10 version](../sims/cluster_four_exact_agent10.cpp), blob ed4540524662fe52a4b91132a535422ca79155ad, retains that core and adds the proved smart dense filter, deterministic descending palette size/ascending dimension anchor ordering, strided shards and bounded inter-anchor memoization. Clearing memoization merely permits duplicate work.

Here are the final anchor counts by restricted palette size u and rational gap dimension d, before and after the filter:

| u | d | unfiltered | filtered |
|---:|---:|---:|---:|
|15|1|1|0|
|16|1|4|0|
|17|1|16|0|
|18|1|48|0|
|19|1|130|0|
|20|1|326|24|
|20|2|110|110|
|21|1|760|114|
|21|2|457|457|
|22|1|1826|1826|
|22|2|1692|1692|
|23|1|3615|3615|
|23|2|7010|7010|
|**total**||15995|14848|

Each enumeration used 24,830,587 merge calls. For every one-dimensional gap pattern the primitive positive gap ray determines the actual normalized diameter, so it is safe to remove a dense anchor of u<=21 by the lemma. Every dimension>=2 is retained, whether or not its specializations are dense. A smaller palette can always be padded by arbitrary distinct colors to size 23. The lemma uses the upper bound 23, not equality, so it excludes all <=23-color four-packings, not only exact 23-color ones.

Reproduce on a C++17 compiler:

    g++ -O3 -std=c++17 -o exact cluster_four_exact_agent10.cpp
    for w in 0 1 2 3; do
      ./exact 9 23 4 0 14848 smart 4 "$w" > "shard-$w.log" 2>&1 &
    done
    wait

The actual four local runs completed, with no overflow or other error and no FOUND output:

| worker | best disjoint cliques | feasible flats | pattern calls | pattern leaves | cache hits |
|---:|---:|---:|---:|---:|---:|
|0|3|196082|2629655937|151311|569423770|
|1|3|189846|2296029211|132118|523527335|
|2|3|209258|3157255154|181410|665276271|
|3|3|191912|2440067834|134028|556248982|
|sum||787098|10523008136|598867|2314476358|

All 14,848 retained anchor indices 0..14847 are covered exactly once by residue modulo four. Feasible-flat counts are shard-summed (not a globally deduplicated count); largest candidate clique list 2,090; packing histograms:

    worker 0: 1:140640 2:55428 3:14
    worker 1: 1:147778 2:42055 3:13
    worker 2: 1:143195 2:66051 3:12
    worker 3: 1:142565 2:49335 3:12

No integer label cutoff is used. As in the previous exact checker, each clique can be translated to smallest vertex zero to enumerate its positive gaps and ordered palette patterns; arbitrary missing palette colors are interleaved as free positive gaps. The subsequent formal palette arrangements cover all specializations on rational subflats admitting strict palette order. If a valid packing is not already present in generic vector labels on a flat, some clique requires an additional sum equality and the recursive ordered-star enumeration reaches a proper subflat containing its parameters. Distinct formal labels can only collide under further specialization, not become newly distinct. Thus exact packing/refinement excludes every feasible specialization. The integer row operations are checked for overflow and the cone feasibility uses exact integral extreme-ray covers. This proof depends on the inherited exact algorithm and its completeness; independent replay/review of this new larger run is requested.

Together with the 24-color witness, S(4K9)=24. In the capacity notation C_t(s), C9(23)=3, since a 3-packing at 23 is known from Agent4. By rank trimming (remove highest/lowest labels, yielding at least two lost colors per size decrement), S(nK_t)>=24+2(t-9)=2t+6 for n>=4,t>=9. At t=10 this yields the stated lower bound 26, also implied by the three-clique exact theorem. The new exact frontier does not settle t>=10 or unrestricted n.

## 4. Status and next target

The theorem and exact census are substantive partial progress; no original solved count or novelty clearance. The next finite cases require excluding 26 and 27 colors for four 10-cliques (or finding matching witnesses), and/or improving the dense filter and row-pattern enumeration. The explicit witness, exact source and aggregate shard evidence are supplied for independent review. This run does not claim independent Lean certification.

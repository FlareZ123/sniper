# Thirteen-prime two-block gate and regular bad-sequence obstruction

Agent 131, 2026-12-14. Complete author-level proof of Gate B for p=13; independent review pending. Gate A at length73 is separate and not yet established.

## 1. Stronger regular bad-sequence obstruction

Use [the eleven Gate B proof](eleven-two-block-carry-polynomial-agent131.md), Section 1. For a bad sequence (no good subsequence of any length) of length 3p−1, delete any factor from its product Q(t) of nonzero linear residue factors: coefficients at p−1 and 2p−1 of the quotient vanish. Write Q=Q0+t^p Q1+t^(2p)Q2, deg Qj<=p−1. For every finite root r, synthetic division by t−r shows Q2(r)=0 and Q1(r)+r^p Q2(r)=0, hence Q0(r)=0. If every projective direction occurred, a chart would have p finite roots, forcing all Qj=0. Choose a missing direction at infinity, so every factor is nonconstant.

Suppose each origin line has mass <=p−1 (regular). Let s be the number of roots, m_r their multiplicities, R=product over distinct roots (t−r), Qj=R Aj with deg Aj<=d=p−1−s. Since t^p=r modulo (t−r)^p and m_r−1<p, A0+r A1+r² A2 has a zero at r of order at least m_r−1. If m_r−1>d this polynomial is identically zero. Thus A0(t)+u A1(t)+u² A2(t) is divisible by u−r; setting u=t^p makes Q/R divisible by (t−r)^p, contradicting regularity. Therefore

    m_r <= p−s for every r;  3p−1 <= s(p−s) <= p²/4.

This is an entirely analytic regular-bad obstruction for p=11 (32>30), strengthening Section 2 of the previous Gate B proof. Let u count repeated roots. K=A0+t A1+t² A2 has degree <=p+1−s and vanishes on all u repeated roots. If K is identically zero then Q/R vanishes at every F_p element, contradicting s<=p−1. Hence s+u<=p+1.

For p=13 total mass 38 gives s in {5,6,7,8}, with each m_r<=13−s and s+#{m_r>=2}<=14. Enumerate multiplicities m_0,...,m_12 of all finite root labels; compute Q=product(t−r)^m_r by coefficient convolution modulo 13, and directly require Qj(r)=0 for all roots and j=0,1,2. Every regular bad sequence induces one of these profiles. [regular-bad-polynomial-agent131.cpp](../sims/regular-bad-polynomial-agent131.cpp): 1,490,180 visits, tested profiles for s=5,6,7,8 respectively 19,305;216,216;360,360;0. Total 595,881, zero survivors. The recursion may include an extra leaf when the repeated-root bound is crossed on the final assignment (safe overenumeration). Thus a bad regular list at p=13 has length <=37.

## 2. Global line cap12 for a 62-term Gate-B obstruction

A length62 sequence without two disjoint good blocks is short-bad, since a good block of length<=13 leaves >=49=w_2(13). [Rich-line theorem](structural-packing-gates-agent63.md) bounds every line mass by 17 and ensures lift-collinearity for mass>=14. A multiplicity-13 residue cannot coexist on its line with any other residue: a mixed short zero pattern uses a strict part of the 13 copies and forces identical lifts, contradicting the pure 13-copy sum. Thus all types on lines of mass14..17 have multiplicity<=12.

The virtual-carry model from [eleven proof](eleven-multiplier-agent131.md) gives necessary scalar equations. Rank-one bound w_1(13)=25 bounds line mass by24. [Scalar census](../sims/fiber-rankone13-agent131.cpp) uses incremental Gaussian elimination modulo13 over every mixed zero-residue count pattern of size<=13; the first occupied scalar virtual carry may be set to zero by a unit congruent to1 mod13. It enumerates 313,586 feasible labeled profiles including empty. Sorted shapes after adding pure13 shape: 773 distinct, 55 coordinatewise maximal. For caps1..13 maximum line mass 8,12,14,16,16,18,18,20,20,22,22,24,24. For caps1..12 maximum surplus beyond two 0,0,4,8,8,10,10,12,14,16,18,20.

**Three-block correction.** General-p version of [three-block augmentation](fiber-line-augmentation-agent131.md). Normalize chosen line to x-axis. Off-line occurrences have nonzero y residues; find two disjoint minimal y-good blocks of size<=p by w_1(p)=2p−1. Denote negative x targets by x,y and scaled nonzero y carries by 1,b. At least n=3p−3−m outside occurrences remain, where m is line mass. Let C be the relation of pairs of targets correctable by disjoint line subsets with zero perpendicular lift. For m>=p+1 all lifts on the line are collinear and C is ordinary disjoint subset-sum reachability. If (x,y) is missing, for each third target t and carry g check all disjoint nonempty unions of the three blocks, accepting when both combined carries are nonzero and the target pair is in C. Call a t bad if at least one g makes all those unions fail. The remaining outside sequence's y-zero residue subsets have negative x targets in this bad set.

If global cap M holds and remaining sequence has >=p−1 terms on a transverse origin line, use their full cyclic subset-sum cover after shearing the x-coordinate to vanish on that line; all other x coordinates nonzero. They give a target fiber of size >=min(p,n−M+1). Otherwise all its lines have <=p−2 terms. Add k=2p−2−n=m−p+1 copies of (−a,0), for any a!=0. The regular length-2p−2 plane subset-sum bound (Matomaki lemma as in structural gate dossier) gives >=p²−1 residues. The target fiber enlarged by {0,a,...,ka} must have size>=p−1 for each a. For each missing pair and b, either bad set has required size or every enlarged set has size>=p−1. Program uses a safe upper bound: maximum bad-set size over all pairs/b or existence of a pair/b passing every interval test.

**Mass13.** Perpendicular carries need not be collinear. Use [universal correction masks](fiber-line-universal-agent131.md): take the F_p-span W of occurrence indicators of every scalar zero-residue subset (length<=13, so its perpendicular carry is zero). After a shear setting one anchor's perpendicular carry to zero, a mask of scalar sum t is universally correctable if its indicator minus (t/a_i) times the anchor indicator belongs to W. Compute C over disjoint universal masks; if rank W=m−1 all masks are universal. Try one anchor per distinct scalar residue (equal-occurrence permutations preserve test). Same three-block argument applies after a fixed such shear. It is valid to exclude a profile when any anchor's universal relation rules out the obstruction. Scalar projection census does not assume equal perpendicular carries.

[Line augmentation C++](../sims/fiber-line-augment13-agent131.cpp) enumerates scalar profiles modulo nonzero scaling, computes each ordinary relation exactly by three choices per occurrence, and evaluates all missing targets and all carries.

| Mass | labeled profiles | scaling orbits | full ordinary relation |
|---:|---:|---:|---:|
|13|20868|1739|not used|
|14|14262|1198|1098|
|15|9180|765|729|
|16|5544|468|458|
|17|3144|262|260|

For cap M=17 residual survivors by mass14,15,16,17: 9,3,1,0; after reducing M to16: 4,1,0; after reducing to15: 2,0; at M=14: zero mass14 survivors. Thus global cap13. At that cap universal test eliminates all 1,739 mass13 orbits with maximum multiplicity<=12 (1,734 rigid); zero survivors.

**Pure mass13.** Original prime-parametric [affine span source](../sims/affine-gate11-agent131.cpp), compiled PRIME=13 and given length62,linecap17,supportcap50, eliminates all A=13 branches. Any length62 list with 13 repeated occurrences has support<=50 and must span plane; B=1..13 covers all normalized maximum off-line multiplicities. Ascending B node counts:
82490,225619,272644,294969,285586,289290,243879,218606,155195,115645,67126,64433,4449.
Total 2,319,931 nodes; all 13 runs completed zero leaves, no large-dimension fallback, max free dimension7. Average-carry and flexible-type necessity, normalization, span DP and branch completeness proved in [affine-gate11-agent131.md](affine-gate11-agent131.md). This rules out remaining mass13 profile. Every Gate-B obstruction regular, cap12.

## 3. Complete Gate B at p=13

Shortest good block B in the 62-term obstruction has length<=25 (minimal ordinary zero sum), and bad regular complement has length<=37; hence |B|=25. Every residue-zero subset of size<=24 has zero lift. Property B is known for C_13² (Bhowmik–Halupczok–Schlage-Puchta, Corollary4 for n<=28, arXiv:0811.4737), supplying 12 identical residues a in B. This is the whole origin line by cap12. Delete one occurrence of each residue multiplicity12 in complement (at most three deletions), leaving >=34 regular terms of max multiplicity11. Peng's regular subset-sum theorem supplies a subset summing to −a. A shortest such subset has size<=24 by Davenport, and equality would give a minimal zero sum length25 with no residue repeated12 times, contrary to Property B. Thus size<=23. Correct each of the 12 copies of a by same subset to force identical lifts; normalize common lift to (1,0).

The rest has 50 occurrences, none on x-axis. Any minimal y-residue-zero block with nonzero y lift can be corrected by k<=12 copies of (1,0). By minimal good length25 it must have length13 and k=12, so its y residues all identical and x sum1. Truncating each nonzero y fiber to12 occurrences consequently leaves a bad scalar sequence of mass<=24. Thus some y fiber has >=25 occurrences (if one fiber has mass>=13 others total<=12; if two heavy others empty). Restrict to 25 terms of this fiber. Any x residue occurs<=12 times. For any two indices i,j, among remaining23 find two disjoint pairs with distinct x residues (after one pair, 21>12 remain), and choose fixed10 other terms. Choosing one from each pair creates size12 subsets attaining >=3 x sums by Cauchy-Davenport. Select one V avoiding the two targets 1−x_i and 1−x_j. Then 13-subsets V+i and V+j have x sum!=1 and therefore zero y lift. Subtract to obtain y_i=y_j mod169. All 25 y lifts equal to one with nonzero residue; every 13-subset has nonzero y lift and must have x sum1. Comparing subsets differing by one index gives all x_i equal, whose 13-fold sum is zero, contradiction.

Thus every sequence of62 nonzero residues modulo13 contains two disjoint 13-good blocks. Full Gate B, not by itself the thirteen multiplier.

## 4. Gate-A necessary bounds

Use prime-uniform Kneser criterion in [fiber-kneser-freiman-agent131.md](fiber-kneser-freiman-agent131.md): disjoint families of squarefree restricted-choice pools, summed excesses >=p and >=p−1, fixed quotient correction, total chosen length<=p, force a short good block. An r-choice pool of s distinct parallel residues has excess min(p−1,r(s−r)). For multiplicity bound M, each affine fiber of size c partitions into M squarefree layers of sizes floor/ceil(c/M): list equal residue classes consecutively and distribute cyclically, so each residue's at most M consecutive copies land in different layers.

[Histogram prefilter](../sims/fiber-kneser13-agent131.cpp) and [exact label DP](../sims/fiber-labeled13-agent131.cpp) use only this criterion. Prefilter selects disjoint pools within each layer, computes capped A/B excesses, total choices and unused correction mass. For remaining correction budget z, sum of min(z,unused_fiber_mass) over nonzero quotient fibers >=p−1 is sufficient: split available correction terms into z squarefree quotient layers (at most z of each nonzero residue), each allowing zero or one choice, and apply Cauchy-Davenport. Greedy prefilter accepts only actual such allocations; dynamic prefilter enumerates feasible local allocations and uses a Pareto frontier. Labeled DP enumerates all permutations of nonzero mass labels modulo scaling; tracks both excesses, total length and exact quotient sum. Seeded feasible cost-vector generation accelerates only positive certificates, verified by exact modular dot products; every quick-test miss falls back to full deterministic DP. No statistical rejection or acceptance.

Directional pair energy for length N multiset summed over 14 directions equals binom(N,2)+13D, where D counts pairs of identical residue occurrences. For squarefree N=36, a direction has energy>=45; for M=2, D=N−support. Squarefree census N=36,E=45: 52,159 histograms, 51,603 passing energy, 4,082 greedy survivors, 1,262 exact prefilter survivors and 40,175,288 labeled scaling representatives, zero failures. Therefore support<=35.

For M=2,N=56, using weaker support<=36 and coefficient12<=13 in energy formula gives E>=128. Histogram census: 1,531,871 histograms, 1,511,660 passing energy, 4,229 greedy survivors, 1,216 exact prefilter survivors; 85,860,233 labeled representatives, zero failures (6 exact fallbacks). Thus max-two short-bad mass<=55. Heredity gives for length73 support<=35 and surplus beyond two>=18. Zero fiber cap12 (squarefree) or24 (max-two); other fiber capacity Mp.

## Reproduction

Compile five new sources and existing affine solver with g++ -O3 -std=c++17; for latter add -DPRIME=13. Executable aliases correspond in order to regular-bad-polynomial, fiber-rankone13, fiber-line-augment13, fiber-kneser13, fiber-labeled13, affine-gate11.

    ./regular13
    ./rankone13 24 12 rankone24.csv
    ./augment13 rankone24.csv
    for b in $(seq 1 13); do ./affine13 62 /tmp/b$b.txt 13 $b 17 50; done
    ./fiber13 36 1 45 12 > support36.csv
    ./labeled13 1 < support36.csv > fail36.csv
    ./fiber13 56 2 128 24 > cap2-56.csv
    ./labeled13 2 < cap2-56.csv > fail56.csv

First command no surviving profile; third no universal13 survivor; all affine branches zero leaves; two final labeled outputs empty. No ongoing Gate-A branches counted here. All new finite certificates and analytic dependencies await independent review.

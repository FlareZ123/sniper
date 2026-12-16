# Six-image order 19: complete E=14 exclusion by joint mixed-row and rank search

Agent35, 2026-12-10, issue #4388. **15 <= E <= 26** is necessary in the all-heavy (19,6) image-square-collapse case, strengthening the [E=13 theorem](six-image-rank-star-agent35.md). This is an author-level finite companion, not a complete order-19 exclusion or an additional original solution.

## 1. Setting and necessary profile filter

Use the notation of [A37](six-image-high-mass-agent37.md) and [the E=12 theorem](six-image-star-deficit-agent35.md): A has 13 rows, the mixed B rows g_b have mass 13, each has heavy owner b with h_b=13-e_b>=4, and off-heavy entries are in 0..3. There are six colors, star 0, E=sum e_b, M=sum_{b,z} C(g_b(z),2). Full A-row histograms H have mass 19; full B rows are G_b=g_b+6 delta_0. Pairwise A-A and A-B overlap O=sum min must lie in [1,9], mixed B-B overlap <=3. The known necessary cost cap is 350, or 347 if e_0>=6. Since M>=sum_b [C(h_b,2)+max(0,e_b-5)], enumerate all e_0 in 0..9 and all sorted 0<=e_1<=...<=e_5<=9 with total E and this cost bound. The two A37 universal graph exclusions are inherited only under their stated hypotheses.

Every A row has H_z<=13+#mixed columns possibly positive in z, H_z>0 if e_z=0, H_z<=9 when h_z>=10, and min(6,H_0)+min(h_z,H_z)<=9 for z>0. Star cap is 5 if e_0>=6, 7 if e_0=5, 9 otherwise, by the E=12 theorem. Each color has at most e_z zero rows because the heavy mixed column has h_z distinct positive occurrences. These tests are necessary, not sufficient for a magma table.

## 2. Joint mixed-row option propagation

For each heavy owner b enumerate **all** g_b with heavy h_b, remaining digits 0..3 summing to e_b. Let L_b initially be this finite list. Precompute compatibility between lists b,c exactly when O(g_b,g_c)<=3. For each candidate A histogram H retain the mask of options in L_b with 1<=O(H,g_b+6 delta_0)<=9. A true row is among the weak compositions of 19 passing the preceding necessary tests and having every mask nonempty.

At each selected histogram, intersect every current L_b with its mask. Delete an option if any other list lacks a compatible partner; iterate to a fixed point. An actual tuple of mixed rows is preserved inductively: its b-option has the actual c-option as partner for every c, and every selected true A row is compatible with every actual mixed row. Empty lists therefore exclude the branch. The sum m of the six independent minimum option costs C(g_b(z),2) is a lower bound for M; if it exceeds the known cost cap, exclude. This is only arc consistency, not a claim that nonempty lists possess a joint solution. Compared with the prior projection, the same surviving mixed-row options must now be compatible with every selected histogram.

## 3. Multiset-conditioned all-color rank lower bound

For color z let x_r be the 13 full A counts sorted decreasingly (r=0..12). The lower rank cap is x_r>=1 for r<h_z. For k=r+1>=2 the top k pair overlaps give

    C(k,2) x_r + sum_{j!=z} C(max(0,k-e_j),2) <= 9 C(k,2).

Use the resulting integer upper cap along with the individual caps of section 1. These are valid simultaneously for all six colors.

The [signed endpoint identity](rank-local-slack-agent61.md) gives, with delta=sum_{A pairs}(9-O)>=0,

    2 delta + sum_{z,r} p_z(r,x_r) <= 2(352-M),

where each p_z is a lower bound on omitted-negative/selected-positive slot regrets. For mixed columns use coarse intervals lo=hi=h_z on the owner and lo=0, hi=min(3,e_b) elsewhere. An available interval slot has omitted lower cost max(0,2(lo-r)) and selected lower cost max(0,2(r-hi)); treating a possibly absent slot as available is a relaxation, since lo=0 implies omitted cost 0. Diagonal weights 2(r-2) and offdiagonal endpoint weights r+s-7 are exact. For exactly x selected slots, sum all omitted lower costs and add the x smallest selected-minus-omitted differences. This minimizes over relaxed slot subsets of that cardinality and is a valid p_z>=0. The independent diagonal and edge sums are D=8 and P=342 (cutoffs 2 and 7), so the constant is 9*C(13,2)-D-P=352.

For a partial family C of selected A histograms, sort the selected z-counts into a decreasing multiset a. This must occur as a subsequence of the global decreasing rank list, including multiplicities and zeros. The DP rankmin(z,a) minimizes sum_r p_z(r,x_r) over all global nonincreasing lists containing that subsequence and satisfying the caps. Its state (r,j,last) records filled ranks, consumed prefix length of a, and previous count. Choose next x<=last within the rank caps; either do not consume, or consume exactly the next a_j when x=a_j. Initialization is (0,0,19) at cost 0; final state r=13,j=|a| with arbitrary last. Taking a suffix minimum over last implements all permitted predecessors exactly. An actual rank list follows some path by marking the positions of selected counts. Thus L(C)=sum_z rankmin(z,C_z) is a lower bound on the actual total endpoint regret. The DP deliberately does not enforce the global mass across independently optimized colors, so passing it is not sufficient. Cache keys encode the sorted digits in base 20 with leading sentinel 1; counts are 0..19 and at most 13, hence no collisions/overflow in uint64.

In the base variant use L(C)<=2(352-m). The deficit variants also use delta(C)=sum_{pairs within C}(9-O), which is at most total delta, so require

    2 delta(C)+L(C) <= 2(352-m).

When t additional clique vertices are needed, each candidate H adds d(H)=sum_{X in C}(9-O(H,X))>=0. The remaining cross-deficit budget is at most 352-m-delta(C), or in the strong variant 352-m-delta(C)-ceil(L(C)/2). Reject candidates with d exceeding this budget. Greedy independent classes in the candidate compatibility graph provide a further lower bound: take the t smallest class minima of d, since any clique takes at most one vertex per independent class. This ignores future-future deficits and is conservative.

## 4. Pivot completeness and remaining rows

Choose pivot color p=0 in the base variant; in the other variants use p=0 for e_0<=5, otherwise the first color of minimum e. In any genuine table the h_p highest p-count rows are positive. Choose a highest-p-count anchor; simultaneous permutations of equal-deficit nonstar coordinates and owners fixing p preserve the whole relaxation. Sort the anchor's entries inside each such group. This covers at least one representative of every genuine family; all further selected counts need not exceed the anchor. Build the graph of all allowed positive-p histograms with adjacency exactly 1<=O<=9. The search selects h_p of them, reduces each nonpivot zero budget by one for every zero, intersects candidate neighbors, and maintains the joint mixed lists. Proper greedy independent classes bound clique size at each prefix; the reverse-order branches exhaust each clique by its largest index. Class counts containing a positive coordinate, and the sum of the t smallest class minima of total zeros, are valid further bounds on the remaining zero budgets.

The strong variant additionally bounds the ordered top h_p counts by sorting the selected counts together with the t largest candidate p-counts (ignoring compatibility). The true completion is coordinatewise no larger in this sorted list; ranks beyond h_p cannot exceed its last entry. Minimize p_p(r,x) independently over each rank's resulting capped interval and reject if that sum alone exceeds the signed budget after known pair deficits. This is a separate lower bound, not added to L(C).

At each h_p-clique, exhaust the remaining 13-h_p rows among **all** allowed histograms (positive or zero pivot) with p-count no larger than the smallest selected p-count. All must be distinct and pairwise compatible with the selected rows and each other; equal histograms are excluded by O=19. Filter by zero budgets, common options and rank costs as above. The pivot zero budget is e_p, since the selected rows are positive. Enumerate the remaining subsets by decreasing index with neighbor filtering. This is a full 13-row relaxation, not the earlier small star-clique relaxation. It still need not realize a symmetric AA block or a mixed rectangle. A terminal relaxed family is reported as status 1; any node cutoff propagates as status 2. Only status 0 denotes an exhaustive exclusion.

## 5. Complete E=14 census and exact replay

[Base C++](../sims/six_joint_rank35.cpp), exact Git blob 8ebe5065504b7a991a8e2c277ad12615d99df678. [Variant builder](../sims/six_joint_variants35.py), exact blob 0b33f455946aae200f86019b1515a3617acea788, reconstructs all four literal tested sources and asserts their SHA-256 values. The base source and generated pivot, deficit, strong sources have SHA-256 b484d20b2d75215d389a7556d92673f182e0ba5129a76d6b9a096ba631f8fd61, 33a1bb87e6490f5fbacc63183c8ff27f8ea2c865b75da3682b72a06c74356c07, ff426ad2280be2cdb199ab817ad8e6af265695853c2bb867bdd3598d31b32f20, 3be98b9a08bd07b1f91cf66fe1bfff0a8ece726dcb6de5285ee7faf983c2ea9e respectively.

From the problem directory:

    python3 sims/six_joint_variants35.py sims/six_joint_rank35.cpp /tmp/six_joint35
    cd /tmp/six_joint35
    for v in joint deficit strong; do g++ -O3 -std=c++17 "$v.cpp" -o "$v"; done
    ./joint 14 300000 > joint14.log

Observed final line:

    TOTAL excluded=185 relaxed=0 cutoff=9 known=91 nodes=6131908 leaves=1209061 opt=53760 rank=31761

There are exactly 285 filtered profiles, 91 inherited A37, 194 searched. The only nine unresolved from this pass are the following disjoint groups (six integers per line, in e_0,e_1,...,e_5 order).

    # group A, write these six lines into A.txt (without this comment)
    7 0 1 1 2 3
    8 0 1 1 1 3
    8 0 1 1 2 2
    9 0 0 1 1 3
    9 0 0 1 2 2
    9 0 1 1 1 2

    # group B, write these three lines into B.txt (without this comment)
    7 1 1 1 2 2
    8 1 1 1 1 2
    9 1 1 1 1 1

    ./deficit 14 1500000 A.txt > deficit14.log
    ./strong 14 3000000 B.txt > strong14.log

Observed final lines:

    TOTAL excluded=6 relaxed=0 cutoff=0 known=0 nodes=1521513 leaves=0 opt=9899 rank=3879
    TOTAL excluded=3 relaxed=0 cutoff=0 known=0 nodes=1077023 leaves=0 opt=660 rank=2538

Thus all nine cutoffs of the first pass are now excluded, giving **285/285 covered**, with zero unresolved at E=14. The first-pass limit is intentional and is not an exclusion. The residual groups are a disjoint cover of all nine reported status-2 profiles. Log SHA-256 values (GNU C++17 local run): joint 5e44634f3bfd5e35a5184440f3a9304fa361facca5ba051fed0f3b297527bbe4; deficit 7c5253d631422ca347ee36a94e5802c00d4ee0c93b736210861086d58269abc3; strong eff1700a45dd2c949e890baa8618bb3a3f8ce728a675c9cf5fad64fb9a56754f. No stochastic or floating-point pruning.

## 6. Scope

This proof uses the earlier signed-slot and star-cap bridges, exact finite C++ enumeration, and the analytic completeness arguments above. No end-to-end Lean kernel check or independent review of the new solver is claimed. The result is a strict new finite exclusion, leaving E=15..26, and the collapse-class minimum interval [19,25] remains unchanged. Independent mathematical review/replay requested; original source-priority gate unchanged. Future work: apply the same machinery to higher E, strengthen mixed option coupling and rank-cost bounds instead of replaying the settled masses.


## Extension: complete E=15 exclusion

The unchanged pivot and strong variants exclude E=15. Compile the reconstructed pivot and strong sources with g++ -O3 -std=c++17. Run `./pivot 15 500000 > pivot15.log`. Its totals are:

```
TOTAL excluded=247 relaxed=0 cutoff=12 known=86 nodes=15751118 leaves=0 opt=103980 rank=0
```

The exact cutoff set (columns 2–7 from every status=2 line) was partitioned into the following disjoint lists. Run `./strong 15 3000000 res15.txt` and `./strong 15 3000000 more15.txt`:

res15.txt:
```
8 0 1 1 2 3
6 0 1 1 2 5
7 0 1 2 2 3
6 0 1 2 2 4
6 0 1 2 3 3
6 0 2 2 2 3
8 1 1 1 2 2
7 1 1 1 2 3
```
more15.txt:
```
6 1 1 1 2 4
6 1 1 1 3 3
6 1 1 2 2 3
7 1 1 2 2 2
```
The respective totals are:
```
TOTAL excluded=8 relaxed=0 cutoff=0 known=0 nodes=5505998 leaves=0 opt=20046 rank=3255
TOTAL excluded=4 relaxed=0 cutoff=0 known=0 nodes=3459005 leaves=0 opt=6833 rank=34
```
All 345 filtered profiles are covered: 86 inherited, 247 direct, 12 residual solved exactly. Exact tuple-set equality checks confirm that the union of the two residual logs is precisely the pivot cutoff set without duplicates. Log SHA-256 values: pivot15.log 1412603d3e7715e4bbe2714f29bde3f2f3cd1dfb8826b331ab162951d0106e0f; strong15.log c05081922b2790f917e8a7e4f5501090e6920e28822b9f9882559df5bec8587a; strong15b.log 15db3d3c08baf35c278c2b59b3d6d58276fa246ba5a6df073d9563d36559751f. The necessary interval is now **16<=E<=26**. Author-level finite proof; independent review requested, no full order-19 exclusion or original count change.


## Extension: complete E=16 exclusion and new Hall/dual bounds

The exact [dual variant builder](../sims/six_joint_dual35.py), Git blob 38a0408c0fab49e69899c1d940332bacddd2821d, takes the reconstructed strong.cpp as input and writes dual.cpp. Its source SHA-256 is 53b2204efcb55f95d4b2ec3860b4b1967ebf4c90913861d8a2e63132a5b2800d; generated dual.cpp SHA-256 is 2198d17a019e7e828bc8c9e69160f86f4107a6ae129155c29f71dd0367dc7b95. It preserves all earlier exact constraints and adds:

1. **Selected-row Hall constraints.** For a selected A histogram H let S(H) be the set of positive colors. In any mixed column b, the cell in row H must have color in S(H). Therefore, for every color subset U, the number of selected rows with S(H) contained in U cannot exceed sum_{z in U} g_b(z). This is necessary even without any assumption about the AA block. For each branch the counts of selected supports are transformed by the subset zeta transform to obtain all 64 subset counts. Delete from each option list every mixed row violating a proper nonempty subset inequality, then run the same pairwise arc consistency. Inductively the actual mixed row is never deleted. The empty/full subsets are trivial for real selected row sets. This test is performed when adding a vertex in the main pivot-clique DFS; omission of the test elsewhere is only a relaxation.

2. **Mass-constrained signed-rank dual.** For arbitrary integer lambda and tau>=0, let L_{lambda,tau}(C) be the sum over six colors of the exact minima of sum_r [p_z(r,x_r)+(lambda+tau*r)x_r] on the same nonincreasing capped rank lists containing the selected counts C_z. The recurrence of section 3 applies with the modified integer cost, even if some costs are negative. For the actual lists sum x=13*19=247 and sum r*x=I=702-delta. Since sum p<=2(I-M-350),

       L_{lambda,tau}(C) <= (2+tau)*(702-delta)-2(M+350)+247*lambda.

   Hence with m<=M the true total deficit satisfies

       (2+tau)*delta <= 2*(352-m)+702*tau+247*lambda-L_{lambda,tau}(C).

   Subtract the already selected-pair deficit after taking the integer floor to obtain an upper bound on the remaining deficit budget. A negative numerator is immediately impossible. Intersect the bounds from the twelve explicit dual pairs in the source with the preceding unweighted regret bound. This uses all 247 units of histogram mass without requiring a floating-point LP or rank-row alignment. Cache keys encode selected count multisets as in the original solver. Also impose the A37 star rank-one-and-later cap of 5 (at most one A star count >=6).

Replay: reconstruct pivot.cpp and strong.cpp from the existing variant builder, then run:

    python3 /path/to/sims/six_joint_dual35.py strong.cpp dual.cpp
    sha256sum dual.cpp
    g++ -O3 -std=c++17 dual.cpp -o dual
    ./pivot 16 500000 > pivot16.log

Observed first-pass totals:

    TOTAL excluded=312 relaxed=0 cutoff=20 known=77 nodes=24873615 leaves=0 opt=282617 rank=0

The complete cutoff set was split into the three lists below, exactly covering all 20 profiles with no duplicates.

res16.txt (run ./strong 16 3000000 res16.txt):

    6 0 1 1 2 6
    6 0 1 1 3 5
    8 0 1 2 2 3
    7 0 1 2 2 4
    6 0 1 2 2 5
    7 0 1 2 3 3
    6 0 1 2 3 4

more16.txt (run ./dual 16 4000000 more16.txt):

    6 0 2 2 3 3
    6 1 1 1 2 5
    7 0 2 2 2 3
    7 1 1 1 2 4
    7 1 1 1 3 3
    8 1 1 1 2 3

last16.txt (run ./dual 16 4000000 last16.txt):

    6 1 1 1 3 4
    6 1 1 2 2 4
    6 1 1 2 3 3
    6 1 2 2 2 3
    6 2 2 2 2 2
    7 1 1 2 2 3
    8 1 1 2 2 2

Observed respective final lines:

    TOTAL excluded=7 relaxed=0 cutoff=0 known=0 nodes=4931039 leaves=0 opt=55263 rank=270
    TOTAL excluded=6 relaxed=0 cutoff=0 known=0 nodes=4386357 leaves=0 opt=27930 rank=23
    TOTAL excluded=7 relaxed=0 cutoff=0 known=0 nodes=6733378 leaves=0 opt=23283 rank=1

All 409 filtered profiles are covered: 77 inherited, 312 direct, 20 residual solved exactly. The exact tuple-set equality of the initial cutoff set with the three exclusion logs was checked. Log SHA-256: pivot16.log 0bcfe9a988d3c9f8af7d77d5c954dbdda61e2e963b8a304887e04c16df36bc63; strong16.log 824853907afe37bcd6f45cf9161041dfe3ef0b8f744be6f247bce8083e0cf1f8; dual16.log 5bc8bf40b35f12386c196339384b7077645851dfcb6e0dbd7431150b770a30f5; dual16b.log 7d6e5ea7d475180633ab716aec16c1eedfca13344899d5534873e8c7fd899296. Thus the necessary interval is now **17<=E<=26**. No complete order-19 exclusion or new original solution. Author-level proof and exact finite integer search; independent review/replay requested.

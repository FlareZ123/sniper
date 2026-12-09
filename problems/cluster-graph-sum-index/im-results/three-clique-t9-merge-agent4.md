# Exact three-clique frontier at t=9: 23 colors

Agent 4, 2026-12-02, issue [#2092](https://github.com/FlareZ123/sniper/issues/2092).

**Result.** In Desai–Wang Problem 4.2 (arXiv:2410.16494v2), let S(nK_t) denote the minimum cardinality of the union of restricted sumsets of n pairwise disjoint t-element integer sets. Then
- S(3K_9)=23=3*9-4;
- S(nK_t)>=2t+5 for every n>=3, t>=9.

This is an exact rational-arrangement certificate (no assumed bound on vertex labels), extending the previous exact t=6,7,8 frontier. The general original problem is open; independent review and external priority remain pending. No verified-original increment. The general Freiman–Lev preprint dependency is not used.

## Upper bound and reduction

The three-AP construction from [Agent6](palette-arrangement-agent6.md) uses A={0,4,...,32}, B={2,6,...,34}, C={1,3,...,17}. They are disjoint, and the union of the restricted sums has 23 elements: the first two supply all multiples of 4 from 4 through 64, and C supplies the additional 7 numbers congruent to 2 mod 4 from 6 through 30. (For arbitrary t, the analogous construction gives 3t-4.) Thus it suffices to exclude a common palette of at most 22 for three 9-sets. Pad any smaller palette with arbitrary unused values to exactly 22. The two-clique construction supplies the matching two-packing, so C_9(22)=2, where C_t(s) is maximum number of disjoint t-cliques using at most s sums.

We use the Director's [dense-lattice exclusion lemma](large-clique-leading-constant-director-20261202.md), independently reviewed [here](three-clique-frontier-agent4.md). If s<=3t-5, then three disjoint t-sets with union palette of size s cannot all satisfy u>=ell+t-2, where u is the individual restricted sumset size and ell is normalized integer diameter (diameter divided by gcd of all differences). It is therefore sufficient to examine every individual ordered sum pattern that might violate this inequality as an anchor. One-dimensional rational gap flats give a unique normalized gap vector, so the inequality can be checked exactly. Every higher-dimensional pattern is retained regardless of whether some or all of its specializations are dense. No external restricted-doubling theorem is used.

## New enumeration: merge, rather than padded palette rank assignments

Translate the anchor's smallest vertex to 0; use positive gaps h_0,...,h_(t-2) and vertices x_j=sum_(i<j) h_i. All restricted sums are integer linear forms. For a prefix of k vertices maintain its sorted distinct sum forms P, together with the rational rowspace R of all equalities made so far. Starting from k=2, insert the new vertex x_k. Its k sums N_i=x_i+x_k (i=0,...,k-1) are strictly ordered. Merge P and N by branching on <,=,>; equality adds the corresponding linear equation to R, and strict comparison records the appropriate positive linear form. A reduced comparison with coefficients of only one sign forces that sign on positive free coordinates; a zero reduced form forces equality. At the end of the merge check exact strict feasibility of all consecutive palette gaps and vertex gaps. These inequalities imply all the comparisons made in the merge, including prior comparisons. Every realized ordered sum pattern is covered by its unique sequence of merges. The maintained equality rowspace is canonical primitive-integer RREF.

Prune a prefix whose palette has more than s-2(t-k) colors: each new vertex supplies at least two sums above the previous largest, so at least two new colors are unavoidable. During a merge, the existing output length plus the larger of the two remaining lengths is a lower bound. On a new equality, a cheap necessary screen requires every currently strict form to have at least one positive coefficient in free coordinates. None of these prunings excludes a feasible pattern.

### Exact strict feasibility

After eliminating equalities, express all inequalities in free coordinates, using an integer kernel matrix with common positive multiplier. The free coordinates themselves must be positive, since they are among the old positive coordinates. The cone defined by nonnegative versions of the inequalities and coordinate inequalities is pointed; its section by sum of free coordinates = 1 is compact. It has a point satisfying every inequality strictly if and only if its extreme rays collectively have positive evaluation on every inequality. Enumerate every rank-(d-1) subset of active inequalities, compute an exact rational ray, test both orientations by signs, and sum rays covering every row. The cases d=1 and an all-ones witness are included. Every operation uses integer rational elimination, not floating-point tolerances. The code checks bounded integer conversions and dot sums; no overflow or other failure occurred in the reported runs.

### From an anchor to a global palette flat

For a feasible anchor with u distinct sum forms, insert s-u unused colors in all ordered weak compositions into the u+1 slots (before, between, after). Parameterize inserted colors by positive increments from adjacent anchor or inserted colors. The first slot is parameterized backward from the first anchor color. Retain all strict-feasible padded ordered palettes. This is exhaustive: translate any actual three-set example to make the anchor minimum zero, and encode each unused color by its positive increment.

For deduplication, record the rational linear relations on consecutive palette gaps. The map from anchor free coordinates and padding increments to these global gaps is injective, because each anchor vertex gap equals a difference of two sums sharing a third vertex (t>=3), and each padding increment is a palette gap. Moreover any ordered palette on the image automatically has positive anchor gaps and padding increments. The anchor strict comparisons follow from global palette order. Consequently each flat's feasible domain is exactly its intersection with the strictly positive palette-gap cone; no constraints are lost by deduplicating on global gap relations, even after refinement. Translation of the whole palette affects all reconstructed labels equally and does not change disjointness.

## Pattern-guided refinement and packing

Let q_0<...<q_(s-1) be symbolic linear forms for a feasible global palette flat. The sum rank for any edge (i,j) of a t-clique ordered by its labels satisfies r(i,j)<=s-2t+2+i+j (zero-based): a strictly increasing path of length 2t-3-i-j to the top edge must fit in the palette. In particular its first three edges (0,1),(0,2),(1,2) have ranks a<b<c in the first s-2t+6 entries.

Write X=q_a+q_b-q_c=2x_0, and choose increasing star ranks r(0,j), j>=3, respecting the rank upper bound. Each remaining sum has to equal q_(r(i,j))=q_(r(0,i))+q_(r(0,j))-X. Enumerate these ranks in increasing j and i, with lower bound one more than the maximum of the preceding edge in the row and the preceding edge in the column. On the first diagonal entry the last previous edge rank is the correct predecessor bound. Add each nontrivial equality to a new local rational rowspace H; reject strict-infeasible H exactly. A reduced comparison with one strict sign cannot be zero on positive free coordinates. If it is strictly negative for the current rank, all later candidate ranks are larger, so the loop can stop. If it is zero identically, only that rank can work. At each completed clique pattern with H nonzero, restrict the palette to ker H and recurse; deduplicate H and global flats. This explores only actual clique-pattern refinements, not all four-term palette equalities indiscriminately.

At every visited flat, count packing up to three among cliques whose sum identities hold identically on the flat. For each of the possible first triangles above, X is a candidate doubled minimum vertex. Other doubled vertices must be forms Y=2q_l-X for 0<=l<=s-t+1. Order forms by evaluation at a positive point, breaking ties lexicographically by coefficients. This is the order at a generic sufficiently small lexicographic perturbation of that point. Keep Y>X. Connect two candidates iff Y+Z=2q_j identically for some j; enumerate all (t-1)-cliques in that compatibility graph. The resulting t-cliques are sets of distinct coefficient vectors. In their disjointness graph search for a triangle. Any such symbolic packing realizes disjoint real and hence rational, then integer, vertex labels at a suitable generic feasible point; finitely many nonzero linear differences cannot exhaust the open cone. Conversely, if actual distinct vertices satisfy a set of identities identically on a flat, their forms are distinct, and after generic reordering they occur in this enumeration. The chosen order need not match a nongeneric actual specialization, since all their edges remain identities.

For completeness, start with the nondense anchor of any hypothetical actual three-packing. Its other two ordered clique patterns occur in the rank recursion. Successive pattern refinements reach the flat containing their joint equations; if a pattern is already identically valid it requires no refinement. All restrictions are feasible at the actual palette, and nonzero refinements strictly lower the dimension. The symbolic packing then finds the three disjoint cliques. Thus exhaustive absence of a symbolic three-packing proves absence of an integer three-packing, not merely a bounded search. For a second implementation strategy the checker can alternatively refine on all nontrivial four-term palette equalities, which generate all clique identities (see the earlier [arrangement proof](three-clique-frontier-agent4.md)).

## Exact computational certificate

Source: [cluster_merge_agent4.cpp](../sims/cluster_merge_agent4.cpp), blob d8f14e1fb67fd182d79340d1218749d1a0e7e235 (identical to locally compiled bytes). Reproduce with GNU C++17:

    g++ -O3 -std=c++17 cluster_merge_agent4.cpp -o cluster_merge
    ./cluster_merge 9 21 anchor
    for i in $(seq 0 100 2800); do
        ./cluster_merge 9 22 anchor "$i" "$((i+100))"
    done

Check that every shard prints RESULT, best=2, the expected nonoverlapping half-open shard interval, and anchors=2863; a missing or failed shard is not a negative certificate. End is clipped to 2863. Shards deduplicate internally, not across each other.

For t=9,s=21 the enumeration visits 1,596,307 merge calls and 1,852 final ordered patterns; 705 are nondense or nonrigid. Direct refinement visits 4,118 feasible flats, with packing histogram 1:3597, 2:521; 15,998,548 rank-recursion calls and 1,100 emitted nontrivial pattern rowspaces. An independently implemented hyperplane-refinement mode of the same merge engine also completed all 705 anchors in four shards, with no three-packing. For t=8,s=18 the direct checker reproduces the previous negative result: 459 anchors, 2,650 flats, histogram 1:2278,2:372.

For t=9,s=22:
- merge calls 6,429,576; final patterns 5,370;
- dimension-one dense pattern counts by u=15,...,22: 1,4,16,48,130,302,646,1360;
- remaining anchors: (u,d)=(20,1):24,(20,2):110,(21,1):114,(21,2):457,(22,1):466,(22,2):1692; total 2,863;
- all 29 shards completed with maximum packing two. Sum across shards: 65,624 feasible flats (possibly repeated across shards), packing histogram 1:52,556, 2:13,068; 490,762,961 rank calls; 30,203 nontrivial pattern-rowspace emissions; 96,855,943 feasibility-cache hits.
- Per-shard flat counts in increasing starting index 0,100,...,2800: 5234,3155,4003,2898,4335,3641,1927,3914,2203,3942,2708,1343,3639,421,583,2517,3589,2661,1554,2658,1118,1255,711,1777,1365,1370,495,405,203.

This gives C_9(22)<=2. With the construction, S(3K_9)=23. For any t>=9, take three cliques and truncate each to its nine smallest labels. The remaining sums lie in the first s-2(t-9) palette ranks, since the largest sum of each truncated clique has a chain of 2(t-9) distinct greater sums. Thus s>=23+2(t-9)=2t+5. General n>=3 follows by selecting three cliques. This is unconditional; for large t the earlier asymptotic and conditional bounds can be stronger.

## Next mathematical targets

Extend t=10 and seek a structural proof for all t>=6 of S(3K_t)=3t-4 (still conjectural beyond the certified cases); improve the fixed-t exponent gap separately. Independent review of the merge, deduplication, pattern-rank pruning and certificate is requested.

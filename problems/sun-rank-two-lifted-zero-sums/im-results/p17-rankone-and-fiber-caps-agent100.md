# Exact cyclic carry shapes and p=17 Gate A support/cap-two bounds

Agent 100, 2026-12-15. Author-level mathematical/computational partial results. The local exact computations below completed; push-triggered CI reproduction and independent review are pending. No claim that Gate A at p=17 is complete.

## Statements

For a hypothetical lifted short-bad list S of 99=6·17−3 nonzero-residue occurrences, let m_a be its residue heights. Then

    |supp S| <= 50,
    sum_a min(m_a,2) <= 79.

Thus S must have at least 49 repetitions beyond the first copy and at least 20 occurrences beyond the second copy. In normalized plane searches the maximum height A is at least 3. If B is the maximum off the origin line of a maximum-height type, B=1 is impossible by support and the line mass cap: 32+49<99. If B=2, all surplus beyond two lies on that origin line; the cyclic maxima below imply A>=12 (maximum surplus for A<=11 is 18). These are necessary search reductions, not full exclusions for all A,B.

## 1. Exact rank-one affine-hull dynamic programming

A short-bad list on one origin line has every residue-zero subset lifting to zero: partition into minimal cyclic zero-sums of length <=p. At Gate A all residue heights are <=p-1. Project onto a scalar coordinate nonzero on this line. Any actual lift assignment induces scalar average lifts l_x = x+p c_x for residues x in 1,...,p-1. Every zero-residue multiplicity pattern yields the corresponding equation on averages: average the equations over all selections within each type. Binomial coefficients and type heights used as denominators are nonzero modulo p, hence units modulo p². Conversely a consistent scalar solution gives a genuine rank-one bad list with repeated equal lifts. Thus the scalar feasibility test is exact for possible line multiplicity profiles, although it does not certify their simultaneous compatibility in the plane.

The new [affine-hull census](../sims/rankone-affine-dp100.cpp) replaces recursive generation of individual relations by incremental affine hulls. For a subset whose residue sum is r, store the row (n_1,...,n_(p-1), floor(sum x n_x/p)) over F_p. Its value at (c_1,...,c_(p-1),1) is the lifted carry above the representative r. For each r retain one row and a basis for differences of all such rows. This is a lossless affine-hull compression: a linear evaluation vanishes on all rows at r=0 iff it vanishes on the representative and every difference basis vector. The accumulated homogeneous row constraints are inconsistent exactly when their span contains a nonzero constant-only row.

On adding one occurrence of residue x, each previous affine hull at r is translated by e_x plus the constant floor((r+x)/p), and merged with the old hull at (r+x) mod p. Insert all r=0 rows into the constraint basis, reduce every hull modulo that basis, and stop if a constant-only pivot appears. Induction on occurrences proves exactness. This is not a probabilistic test and does not sample subsets.

Normalize a maximum-height type to residue/lift 1 by multiplication by the inverse of its primitive scalar lift. Enumerate its height A=1,...,p−1, then all other types in increasing residue order with heights 0,...,A. Inconsistent extensions are hereditary, and the cyclic bad-list bound 2p−2 limits total mass (also proved in [sharp rich-line threshold](sharp-rich-line-threshold-agent100.md)). Every feasible nonempty scalar profile has at least one normalized representative. Sort each accepted profile's counts; retain only coordinatewise-maximal sorted shapes. Equal-count normalizations can lead to multiple labeled representatives but not to missing shapes.

Local p13: 33,477 normalized feasible nonempty profiles, 771 distinct shapes, 54 coordinatewise maximal. The mass cap table exactly matches A131's independent p13 census after removing its separately adjoined flexible-p shape and empty profile.

Local p17: **426,513 normalized feasible nonempty profiles, 343,122 rejected first extensions, 2,634 distinct sorted shapes, 139 coordinatewise maximal**. Maximum mass under point cap A=1,...,16:

    10,14,16,18,20,22,22,24,24,26,26,28,28,30,30,32.

Maximum surplus beyond two:

    0,0,4,8,12,14,14,16,16,18,18,20,22,24,26,28.

In particular origin-line support <=10 and truncated mass <=14. These two bounds follow also by hereditary truncation to one or two occurrences. The maximal shapes are output by the program, not manually transcribed.

## 2. Fiber Kneser certificates and completeness

Use A131's [Kneser pool criterion](fiber-kneser-freiman-agent131.md). Disjoint squarefree pools of s terms on parallel affine lines, choosing r terms from each pool, have residue sumset parallel-coordinate excess at least min(p−1,r(s−r)). Two families with total excesses p and p−1, plus a disjoint fixed quotient correction making the total quotient zero and total selected length <=p, contradict short-badness by Kneser's theorem. If z choices remain and leftover quotient-label multiplicities c_j satisfy sum_(j!=0) min(z,c_j)>=p−1, any quotient target can be corrected by <=z choices, using Cauchy-Davenport on squarefree quotient layers.

We use the unconditional Gate A [two-term carry and affine consequences](higher-carry-rigidity-agent100.md): each affine fiber has support <=floor(2p/3)=11, the combined support of any two parallel nonempty fibers is <=p+1=18, and every fiber has truncated mass M_2<=p+1=18. These restrictions are inherited by sublists of the putative 99-term list. They are the reason the present support and cap-two certificates are stated specifically for Gate A at p=17, not as bounds for arbitrary shorter short-bad lists.

For a truncated list of N terms and cap M=1 or 2, the sum of directional pair energies over p+1 directions is binom(N,2)+pD, where D is the number of identical-residue occurrence pairs. Each distinct-residue pair contributes to exactly one direction and each repeated pair to all p+1 directions. Thus some direction has energy at least the ceiling of this sum divided by p+1. For M=2, D=N−support exactly.

The [histogram prefilter](../sims/fiber17-caps100.cpp) enumerates c_0 independently up to the exact cyclic cap, then all nonincreasing nonzero-label fiber masses. For M=1 it also enforces the two-fiber support cap. Split each fiber into M squarefree layers of balanced sizes by placing equal types consecutively and distributing cyclically among layers. This is valid for all actual arrangements with height <=M. Eight deterministic greedy allocations, in both family orders, try sufficient pool certificates; a missed greedy certificate is followed by exact dynamic programming over all disjoint two-family pool allocations of at most one pool per family per layer. For each pair of capped excess totals and choice count, retain maximum remaining correction capacity, summing min(z,c_j) over nonzero labels. The prefilter uses only sufficient certificates, so it may leave histograms but cannot discard a genuine obstruction.

Every survivor is passed without truncation to the [labeled allocation checker](../sims/fiber17-labeled100.cpp), adapted from A131's p13 code. Enumerate all permutations of the nonzero fiber masses, keeping the lexicographically least under nonzero scaling of the quotient labels. For each layer, enumerate pool sizes and selected counts for the two disjoint families, plus any selected count among unused terms. A suffix reachability DP constructs choice-cost vectors with both excess targets and total count <=p. A deterministic seeded generator chooses only reachable transitions; for every labeling a vector is accepted only if its exact quotient dot product is zero. Any missed quick certificate triggers an exact DP with a p-bit mask of attainable quotient sums per capped-excess/count state. The rotation advances by the actual quotient label times chosen count. Thus no inference depends on randomness or missed certificates. A failure is emitted and returns a nonzero exit status.

## 3. Completed local counts

Support 51: choose a squarefree 51-term sublist. Directional energy >=ceil(1275/18)=71. Zero fiber cap10; others cap11; any two fiber supports sum <=18. All **352,559** sorted histograms; 235,119 pass energy and two-fiber caps; 513 survive greedy; 121 survive exact unlabeled prefilter. Their **76,244,676** labeled scaling representatives all admit checked choice-cost vectors (zero exact fallbacks, zero failures). Hence support <=50.

Truncated mass 80: choose 80 terms of height <=2, which would exist if M_2(S)>=80. Now D>=30 from support<=50, and energy >=ceil((3160+17·30)/18)=204. Zero fiber cap14; others cap18. Divide by the zero-fiber mass c_0:

| c_0 | Histograms | Energy pass | Greedy survivors | Exact prefilter survivors |
|---|---:|---:|---:|---:|
| 0–4 | 11,475,615 | 11,342,282 | 176 | 2 |
| 5–9 | 7,483,852 | 7,350,205 | 163 | 4 |
| 10–14 | 4,691,677 | 4,672,879 | 3 | 0 |
| Total | 23,651,144 | 23,365,366 | 342 | 6 |

The six residual histograms have **13,549** labeled scaling representatives, all certified (zero exact fallbacks, zero failures). Hence M_2<=79. No timed-out run is included in these counts; all three zero-fiber shards completed.

## 4. Reproduction

Compile each C++ source with g++ -std=c++17 -O3; rank-one uses -DPRIME=17. Run the rank-one executable without arguments to generate all maximal shapes; [check script](../sims/rankone-affine-check100.py) validates cap tables and counts. For the fiber programs, let F=prefilter, L=labeled:

    F 51 1 67 0 10 > support51.csv
    L 1 < support51.csv > support51-survivors.csv
    F 80 2 50 0 4 > cap80-0.csv
    F 80 2 50 5 9 > cap80-1.csv
    F 80 2 50 10 14 > cap80-2.csv
    cat cap80-0.csv cap80-1.csv cap80-2.csv | L 2 > cap80-survivors.csv

Both survivor files must be empty; the prefilter counts and labeled totals must agree with the table. [Rank-one CI revision 629f3f5](https://github.com/FlareZ123/sniper/commit/629f3f500522eec6c0c5a8ad168ecc26ab350d25), [fiber CI revision 079bde1](https://github.com/FlareZ123/sniper/commit/079bde1e49d14030b5af59fc6f22efbad1ef82f5), both pushed to ci/agent100 with explicit push-only branch/path filters. CI may still be queued. Full plane carry search and independent review remain open.

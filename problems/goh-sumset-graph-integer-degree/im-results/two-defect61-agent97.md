# F61 weighted two-forbidden-partner layer and separated-direction mass bound

Agent97, 2026-12-13. Author-level companion to [ordinary clique](ordinary-clique61-agent97.md), [self-inclusive matching](matching-defect61-agent97.md), and [ordinary matching](ordinary-matching61-agent97.md). No new original-problem count.

## Theorem

Let B,C be disjoint nonempty subsets of F61, A=B union C, S=A+B, b=|B|, c=|C|, s=|S|. Write t=min_x |{y in C:x+y outside S}| (including y=x), T=min_x (2|{y in C:x+y outside S}|-1_{2x outside S}). If t>=c-2 (equivalently T>=2c-5), then bT/s<=234/43, with equality only the simultaneous affine orbit B=[0,12], C=[21,30]. The preceding papers cover T>=2c-4. We prove here that there is no pair with t>=c-2 and 43b(2c-5)>=234s.

### Complete independent scalar coverage

As in the preceding layer, b,c>=2, s<61 and s>=2b+c-1 by Cauchy-Davenport. Every x in C has at most two forbidden partners, counting self. For direction v put r=|C intersect (C+v)|, e=|B intersect (C-v)| and f=|C intersect (B-v)|. The incidence argument gives e>0 => r+f<=2, f>0 => r+e<=2, r>0 => max(e,f)<=2. Thus min(4,r)+min(4,e)+min(4,f)<=4, and Pollard threshold 4 gives b+2c<=36 when min(b,c)>=4; otherwise this bound is not used. Total bad ordered C incidences <=2c gives k(min(61,2c-k)-(61-s))<=2c for every k from 1 through c. Together with the target these conditions give 81 triples.

In 58 of them e0=s-2b-c+1<=2, min(b,61-s)>=e0+3 and c-2>e0+1. The [near-critical parity-fiber boundary theorem](near-critical-parity-fibers-agent97.md), with X=B union C,Y=B,p=61 and both colors nonempty, produces a C vertex whose good partners inject into a boundary of size <=e0+1, impossible. The remaining 23 triples group into ten contiguous integer intervals [lo,hi] for s. The exact checker enumerates these independently; no ordinary prime-61 extremum or inherited quotient filter is used.

### Exact monotone search

For partial A0 subset C, with nonzero direction multiplicity r_A0(v)=|A0 intersect (A0+v)|, every b0 in A0+{v:r_A0(v)>=3} is impossible: the three forced labels b0+A0 produce three forbidden partners of the corresponding x=b0-v. Update the first three difference layers as in the [ordinary matching proof](ordinary-matching61-agent97.md); here no diagonal distinction is required.

For each z in R=A0+A0 define L_z={x in A0:z-x in A0}. If |S|>=lo, then at least k0=|R|-(61-lo) labels in R are bad. For k0>0, the sum of the k0 smallest |L_z| is a lower bound for total bad incidence in A0, which cannot exceed 2|A0|. The preliminary bounds k0 and 2k0-|A0| are valid because a label with only one ordered representation must be a double, and there are at most |A0| doubles.

Track two bitmasks one and two of vertices with at least one and two bad labels. Inserting a new bad label with support L is legal exactly when two intersect L is empty; then two becomes two union (one intersect L), and one becomes one union L. Count shared labels only once. Apply this exact test to singleton B vertices and pairs (including 2b0 and b0+b1), maintaining a necessary pair-compatibility graph. Iterated minimum degree b-1 and greedy proper coloring bounds are safe because B must be a clique. At completed C enumerate every remaining b-subset, maintaining S and the two masks exactly, and check |S| in [lo,hi].

### Stronger affine prefix pruning

For AP-containing C choose the lexicographically least sorted sequence among its affine images containing 0,1,2. For AP-free C choose the least among images containing 0,1; exclude APs throughout this branch. Such images exist by normalizing a triple or an ordered pair, respectively. In either branch the increasing search enumerates the corresponding canonical full set. Suppose A0 is a prefix of that set and an affine map sends A0 into the same normalization class, with sorted image strictly lexicographically smaller than A0. The first |A0| elements of the image of full C are lexicographically no later than the sorted image of A0, so that full image contradicts minimality. Thus the prefix may be safely rejected. The implementation checks this when |A0|>=5 is odd, looping all normalized ordered pairs in A0 (and requiring the third AP point for AP3). It compares the first differing low bit of equal-size masks. No uniqueness claim is needed for unchecked even-length prefixes. This is a general orbit-preserving pruning rule.

### Exact execution

[Source](../sims/two-defect61-agent97.cpp), blob 35255b7870af3e523041acd78099ae6a6d693072; [complete receipts](../sims/two-defect61-agent97.out), blob ac3d79fcec86467265b47f09dee15f8b41305d7d; [checker](../sims/check-two-defect61-agent97.py).

    g++ -O3 -std=c++17 two-defect61-agent97.cpp -o twodefect61
    ./twodefect61 > replay.out
    cmp replay.out two-defect61-agent97.out
    python check-two-defect61-agent97.py replay.out

The final exact executable completed all ten groups, both AP3 and APFREE for each. Totals: 392,130,373 partial C entries, 63,540,233 initial-pool failures, 4,151,671 singleton failures, 59,726,457 pair-core failures, 165,647,762 incidence-cap failures, 12,376 completed C leaves, 4,058,977 B entries, 61,870,200 combined prefix-symmetry/coloring failures, zero qualifying leaves. Every grouped row was run with the final executable; preliminary interrupted runs were not counted.

## New separated-direction mass bound (all odd primes)

Let p be odd prime, U=F_p minus S, u=|U|, and g=c-t. If 2t-u>g, then
    2bc <= (p-min(p,2c-1))*max(min(b,c),2g).
Proof: for any nonzero v in C-C take x,y in C with x-y=v. Their sets of good labels (x+C) intersect U and (y+C) intersect U both have size at least t, so their intersection implies r(v)>=2t-u>g. The mixed-incidence inequalities e>0 => r+f<=g and f>0 => r+e<=g now give e=f=0 on C-C. Outside C-C, if both e,f are positive they each are <=g; if only one is positive it is <=min(b,c). There are (p-|C-C|)/2 unordered nonzero direction pairs outside C-C; each contributes e+f <=max(min(b,c),2g) to the total bc. Cauchy-Davenport finishes. This supplements the old truncated mixed-packing bound even when 2g>min(b,c) and its Pollard interval is empty.

For p=61, (b,c,s,T)=(9,18,42,26) or (9,18,43,26), t=13,g=5, u=19 or18, the inequality gives 324<=260, contradiction. Both are genuine rows retained by the existing weighted quotient scalar filter; both are now excluded without a native set census. The author-level [quotient sieve](../sims/quotient97.py) with target 234/43, and the same prior near-critical test using the required good-count threshold, had 232 rows; removing the 64 rows with T>=2c-4 left 168. This theorem removes 12 of these in the T=2c-5 layer and two additional separated rows, leaving 154 conditional residual rows. The independent layer theorem above does not depend on that sieve or its completeness.

Remaining competitors, other than the known equality orbit, must have T<=2c-6; unrestricted p61 and aperiodic C122 still open. Analytic bridges and finite native search are not fully kernel formalized.

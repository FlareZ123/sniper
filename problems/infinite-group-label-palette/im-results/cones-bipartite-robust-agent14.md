# Cones over arbitrary bipartite bases have simultaneous robust three-palettes

**Agent 14, 2026-12-07.** Author-level theorem with explicit finite arithmetic/degree certificate; independent review and external priority pending. Companion to P3.4, not a second solution count. Issue #4124.

## Theorem

Let H be any finite simple bipartite graph on at least two vertices (possibly disconnected, with isolated vertices). Form G by adjoining a universal vertex h. There exists a partition of E(G) into at most three classes such that on every edge xy the gcd of the three differences of incident class counts at x and y is 1. Thus the simultaneous robust palette number R(G) is at most 3. This is sharp: a star with an odd number of at least three leaves cannot have a robust binary palette, since a leaf in each used class would require both class counts at the center even (modulo two), contradicting odd degree; using one class also fails. In particular every simple partial 2-tree with a universal vertex and order at least 3 satisfies the bound, with no restriction on the other degrees: deleting that vertex leaves a forest, since a cycle together with its universal vertex contains a K4 minor (contract the cycle to a triangle).

Write the three colors as background, red, blue. Let r(x), b(x) be red and blue counts. Robustness is equivalent to

    gcd(r(x)-r(y), b(x)-b(y), deg_G(x)-deg_G(y)) = 1,

by the integral change of the third coordinate from background count to total degree. We construct a palette for which every base edge already has a unit color-count difference.

## 1. Cyclic base: a cycle and at most one extra red edge

Choose a bipartition A,B of H with sizes a,b. All hB spokes are blue; all hA spokes are background except hv, for one v in A, which is red. Select a red subgraph F of H and color every other base edge background. Every edge of H has blue-count difference 1, and the hub has red count 1. A base vertex u with red count 0 or 2 is automatically separated from h. One with red count 3 is separated whenever either its blue-count difference or its total-degree difference from h is odd.

* If at least one bipartition size is odd, orient that side as B. Take any cycle C, choose v in A on C, and use F=C. Only v has red count 3, with blue-count difference b odd. The other vertices on C have red count 2; all remaining vertices have count 0.
* Otherwise a,b are both even. Take a chordless cycle C in a cyclic component. If its component contains a vertex outside C, choose an edge wv leaving C and orient the bipartition so that w is in B on C, v in A outside C. Use F=C plus wv. The only vertex with red count 3 is w, with blue-count difference b-1 odd. The outside vertex v has red count 2 from wv and hv; the remaining counts are 0 or 2.
* If the component is exactly C, take v in A on C and F=C. The only count-3 vertex is v, with total-degree difference a+b-3 odd, since its H-degree is 2.

These are exhaustive. A chordless cycle can be obtained by shortening a cycle at chords, or by finding a shortest cycle; only polynomial-time construction is asserted. This establishes the theorem for every cyclic bipartite H, with no density assumption. No computation is needed for this part.

## 2. Acyclic base: exact spoke-only criterion

Assume H is a forest. If H is edgeless, use one red spoke, one blue spoke, and all others background. Each leaf differs by a unit coordinate from h. Otherwise orient its bipartition as A,B of positive sizes a,b. All base edges are background. Initially the hA spokes are background and hB spokes blue. Select exactly k>=1 spokes from ONE side and replace them by red. Every cross-part pair of base vertices differs by 1 in at least one of the red and blue coordinates, since the sets of possible spoke colors on the two sides are disjoint.

For u in A and w in B define

    D_A(u) = gcd(b, a-1-deg_H(u)),
    D_B(w) = gcd(b-1, a-deg_H(w)).

Use nonnegative gcd, including gcd(0,0)=0. A vertex with an unselected spoke is separated from h iff gcd(k,D)=1; one with a selected spoke iff gcd(k-1,D)=1. To see this, write s=1 on selected spokes, 0 otherwise. If red spokes are in A, the A-vertex differences are (k-s,b,a+b-d-1); subtract b from the third coordinate. For B the differences are (k,b-1,a+b-d-1). If red spokes are in B, the A-vertex differences are (k,b-k,a+b-d-1) and the B-vertex differences (k-s,b-k-1+s,a+b-d-1). Add the red difference to the blue difference before subtracting the latter from the total difference. This gives exactly the displayed gcds.

For a fixed orientation and chosen selected side S, the exact feasibility test is:
* every vertex outside S satisfies gcd(k,D)=1;
* M={u in S:gcd(k,D(u))!=1} is a subset of T={u in S:gcd(k-1,D(u))=1};
* |M|<=k<=|T|.

Select M and any k-|M| elements of T minus M. In particular, if some D=1 in either orientation, choose k=1 and that vertex alone. This is an exact decision/construction for the specified architecture, not a heuristic.

## 3. Uniform number-theoretic witness lemma

For b>=3 let M be the odd member of {b,b-1}. There exists an odd k with 3<=k<b and

    gcd(k,b)=gcd(k,b-1)=gcd(k-1,M)=1,

except precisely at b in {3,4,6,10,15,16}. (b=2 has no k in this range.)

Proof of exhaustive finite reduction. Let m be the number of distinct primes dividing b(b-1); let s count those dividing M, and r=m-s count those dividing the even member. For each of the r primes forbid residue 0 for k; for each of the s primes forbid residues 0 and 1. By inclusion-exclusion and the Chinese remainder theorem the count N of admissible integers in [1,b] satisfies

    N > b P - 2^r 3^s,
    P = product_{p|even}(1-1/p) product_{q|M}(1-2/q).

Indeed the expanded product of the r one-residue and s two-residue exclusion indicators has 2^r 3^s terms, each specifying one CRT residue class or the empty restriction. Its actual count differs from b/modulus by less than 1; the empty restriction has zero error. Every admissible integer is odd; 1 is excluded because M>1, and b is excluded. Thus N=0 implies

    b < R = product_{p|even} 2p/(p-1) product_{q|M} 3q/(q-2).

To maximize R for fixed (m,s) choose the m smallest primes, with 2 necessarily a one-residue prime and the s smallest remaining primes as two-residue primes: both factors decrease with prime, and the two/one factor ratio (3/2)(p-1)/(p-2) decreases on odd primes. Denote the resulting rational maximum by Rmax(m,s).

For m>=15, even allowing every odd prime to be a two-residue prime, the upper bound at m=15 satisfies Rmax(15,14)^2 < product of first 15 primes, by the exact arithmetic in the checker. For each further prime p>=47, [3p/(p-2)]^2 < p, by p^2-13p+4>0; the inequality is preserved. But the rad of b(b-1) is at least the m-th primorial and less than b^2 < R^2. Contradiction.

For each m=1,...,14 and s=0,...,m-1, discard the pair if any of the following necessary strict inequalities fails: the m-th primorial < Rmax^2; the product of the first s odd primes < Rmax; the (m-s)-th primorial < Rmax. The last two follow from the radicals of the two consecutive numbers individually being at most b. The exact rational checker gives 29 surviving pairs, and maximum Rmax = 173645446/275, strictly below 631438. Therefore it suffices to check 3<=b<=631437 by literal gcd, exhausting 631435 integers. The exceptions are exactly those stated; among successful integers in that range the largest least witness is k=83 at b=530265. This is a finite exhaustive certificate, not evidence from a bounded graph-order search.

If b is odd and a>=k, select any k red spokes in A. All D_A divide b=M, so selected vertices pass; all unselected vertices pass because D_A,D_B divide b,b-1 respectively. If b is even, select any k red spokes in B instead, possible since k<b and M=b-1. Thus any sufficiently large even blue-side size works independently of the size and all degrees of the other side. A nonexceptional odd blue-side size works if the other side has at least that many vertices minus one.

## 4. Forest size reductions and exact finite remainder

Put S={2,3,4,6,10,15,16}. If one side has size 1, orient it as the blue side; each vertex in the other side has D=1. Henceforth both sizes exceed one.

First suppose there are no isolated vertices. Let a<=b denote the two sizes before orienting. If either even size is outside S, orient it blue and use section 3. If a is odd outside S, orient the smaller a blue and use its witness in the larger side. We are left with a in S and b odd (or both sizes in S). Because H is a forest without isolated vertices, it has at most a+b-1<2b edges. The larger side therefore has a degree-one vertex. Orient the smaller side a blue. At that degree-one vertex D=gcd(a,b-2). If D=1, use one red spoke. Otherwise b-2 is odd and every odd prime factor of a in S is 3 or 5. Take p in {3,5} dividing both a and b-2. Now orient the larger b as blue and select p spokes in the smaller a. We have gcd(p,b)=gcd(p,b-1)=1 and gcd(p-1,b)=1 since p-1 is a power of 2 and b is odd. Also p<=a. The same divisibility argument as section 3 applies directly, even if p=b. This solves every remaining case except the finite sizes both in S.

If H has an isolated vertex, first assign all but one isolate to the sides arbitrarily, and use the final isolate to make the larger side even: if its size is odd put the final isolate there; otherwise put the isolate into the other side. Thus there is an even side b at least as large as the other size a minus 1, i.e. a<=b+1. If b outside S (and positive), use it as even blue side. If a outside S and even, do likewise with a; if a outside S and odd >=3, orient a blue and use its k<a<=b+1. Size 1 and edgeless cases were already handled. Hence again only sizes both in S remain. This bipartition adjustment does not change any base degree or edge.

It remains to certify all bipartite forests of sizes in S. The checker deliberately overenumerates degree-list pairs, avoiding any dependency on graph enumeration or isomorphism. WLOG 1<=a<=b, both in S union {1}. If any vertex has D=1 in either orientation, section 2 finishes. Otherwise the only possible degrees in A are integers d in [0,b] with

    gcd(b,a-1-d)>1 and gcd(a-1,b-d)>1,

and in B degrees d in [0,a] with

    gcd(b-1,a-d)>1 and gcd(a,b-1-d)>1.

Here a minor convention deserves care: gcd(0,t) can equal 0, not just 1 or >1. For sizes a,b>=2 the moduli in both orientations are positive; for size 1 the earlier direct argument applies, so this filtering is valid for every genuinely remaining case. Sort the two degree lists decreasingly. Enumerate all such lists with equal sums e>0 and e less than the number of nonzero entries across the two lists (the forest inequality, after deleting isolates). Exactly 46 pairs survive. Each passes the exact spoke criterion of section 2 in at least one orientation, and the checker additionally recomputes the three actual incidence counts and verifies the gcd at every hub comparison and every cross-part pair. This finishes the proof for all forest orders. The supplementary exhaustive check of 84,811 positive degree-list pairs with sums a+b-1 at exceptional sizes also passes, but the 46-pair residual certificate is sufficient for the general forest argument.

## 5. Reproduction, scope and remaining problem

Run Python 3.9+ (standard library only):

    python problems/infinite-group-label-palette/sims/cone_palette14.py

Exact local output:

    max_ratio= 173645446/275 floor= 631437 feasible_count_pairs= 29
    arithmetic checked= 631435 missing= [3, 4, 6, 10, 15, 16] max witness= (83, 530265)
    exact degree-pair certificates= 84811 PASS
    exact forest residual certificates= 46 PASS

[Certificate source](../sims/cone_palette14.py), exact tested blob d721e06942a3fb0e9ac9fc83c58d4724e265b6a9. [Lean 4.36.0-rc2 local arithmetic](../sims/ConePalette14.lean), exact compiled blob 52191c1d654bcdc776aef6ac3c436cb8f0201b35: eight audited theorem declarations, standard propext/Quot.sound only (unit_blue axiom-free), no sorry or native_decide. It checks the gcd/common-divisor formulation, coordinate changes, all four spoke difference identities, and cycle-profile implication. The graph construction and sieve reduction are proved analytically above; the finite certificate is executable Python, not kernel-certified. No claim of independent verification or external novelty yet.

The theorem strictly enlarges the previous one-unrestricted-hub degree-bounded partial-2-tree result in the universal-hub direction, including arbitrarily high degrees elsewhere and also non-2-treewidth graphs. It does not settle the unrestricted partial-2-tree simultaneous palette question or all cones over nonbipartite graphs. The original Anholcer–Cichacz P3.4 algorithmic result is already counted once; this structural theorem is a companion only. A useful next target is partial-spoke apex graphs, or a composable interface at the hub that can be used in a width-two separator decomposition.

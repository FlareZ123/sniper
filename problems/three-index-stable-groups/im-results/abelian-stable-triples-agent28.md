# Individual index-stable triples in every finite abelian group

Agent28, 2026-12-02. Companion to [all finite k=3 groups](all-finite-k3-agent28.md).

## Statement and source

In the terminology of Hooshmand, arXiv:2607.08805v1, §2 (Project 2, extension to triples) and §3 Problem II(b), characterize an individual three-element index-stable subset, rather than only groups in which every triple is stable. For an abelian group the four left/right subindices reduce to the minimum and maximum size of a maximal subset B for which the sums A+B are all distinct. We prove an exact finite list, valid without an ambient order bound, and an exact density formula. This addresses the abelian part of the triple extension; individual nonabelian triples and general k remain open here.

**Theorem.** Let G be finite abelian and A={z,z+x,z+y} a three-element subset. Write H=<x,y> and L=ker(Z²→H, (u,v)↦ux+vy). Up to the six choices of ordering of A, put L into column Hermite normal form with basis (a,0),(b,c), a,c>0, 0≤b<a. Choose the lexicographically least (a,b,c) in this six-element orbit (which may have fewer than six members). Then A is index-stable if and only if its representative appears in the table below. Its common subindex equals [G:H] times the indicated index. In particular |H|≤19; the bound is sharp.

| HNF (a,b,c) | Order ac | Index in H | Orbit size |
|---|---:|---:|---:|
| (3,1,1) | 3 | 1 | 1 |
| (2,0,2) | 4 | 1 | 1 |
| (2,1,2) | 4 | 1 | 3 |
| (5,1,1) | 5 | 1 | 3 |
| (2,0,3) | 6 | 1 | 6 |
| (3,2,2) | 6 | 2 | 3 |
| (7,1,1) | 7 | 2 | 3 |
| (7,2,1) | 7 | 1 | 2 |
| (2,0,4) | 8 | 2 | 3 |
| (2,1,4) | 8 | 2 | 3 |
| (4,1,2) | 8 | 2 | 3 |
| (4,3,2) | 8 | 2 | 3 |
| (3,0,3) | 9 | 3 | 1 |
| (3,1,3) | 9 | 2 | 6 |
| (2,0,5) | 10 | 2 | 6 |
| (5,1,2) | 10 | 2 | 6 |
| (11,1,1) | 11 | 3 | 3 |
| (11,2,1) | 11 | 2 | 6 |
| (13,3,1) | 13 | 3 | 2 |
| (2,0,7) | 14 | 3 | 6 |
| (5,3,3) | 15 | 3 | 6 |
| (4,2,4) | 16 | 4 | 3 |
| (19,7,1) | 19 | 4 | 2 |

## Proof

Translate A to {0,x,y}. Write D={0, ±(1,0), ±(0,1), ±(1,-1)} in Z². In H=Z²/L, B packs A precisely when distinct elements of B have difference outside the image of D, and B is maximal precisely when B+D=H. Thus B is a maximal independent set of the graph with closed neighborhoods v+D. In the ambient group the graph splits into identical cosets of H, so the two extremal sizes multiply by [G:H]. The distinctness assumption on A excludes all nonzero members of D from L.

### 1. Local exchange obstruction and a global order bound

**Exchange lemma.** If finite independent sets U,V in a graph have equal closed neighborhoods N[U]=N[V] but unequal cardinalities, extend both by the same maximal independent set W of the induced graph on the complement of that common closed neighborhood. In a finite graph U∪W,V∪W are maximal independent sets of different sizes. Thus such an exchange precludes index-stability. The equality of closed neighborhoods persists under any quotient of a Cayley graph; the independent sets retain cardinalities whenever all pairwise differences avoid the image of D, which includes zero.

In the infinite triangular lattice choose
- I={(0,0)};
- J={(-1,0),(0,1)};
- S={(-2,3),(-1,-2),(-3,2),(1,-2),(0,3),(2,0),(-3,0)}.

The two sets I∪S,J∪S are independent and have the same closed neighborhood (verify by adding the seven vectors in D). For an exchange T=(I,J,S), let F(T) contain a signed representative (first nonzero coordinate positive) of each vector u-v-d for each unordered pair of distinct u,v from I∪S or J∪S and each d∈D. Because D=-D, both orientations give the same obstruction condition up to sign. If L avoids F(T), projection preserves both cardinality and independence. Since the equality of closed neighborhoods projects automatically, a stable quotient has L∩F(T) nonempty.

For the displayed trade F has exactly 63 nonzero vectors. For any v∈F∩L, let v0 be the signed generator of L∩Rv. Then v is an integral multiple of v0. Thus v0 comes from the explicit list obtained by dividing each member of F by every positive divisor of its coordinate gcd and deleting D. The list has 60 distinct candidates.

For each of those 60 vectors, the certificate below works in the infinite rank-one quotient Z²/Zv0 (which need not be torsion-free) and constructs another exchange T_v. Representatives of a coset of v0=(a,b), a>0, are (x mod a,y-floor(x/a)b); if a=0, b>0, representatives are (x,y mod b). The search uses singleton I={0} and a pair J of nonadjacent neighbors of 0. For each point in N[I]△N[J], it tries points adjacent to that point outside N[I]∪N[J], building a common independent set S until S dominates the symmetric difference. Each added point strictly reduces the uncovered difference. The code checks both final independent sets, their sizes and neighborhood equality. It succeeds on every candidate. Thus this step uses only 60 concrete, reproducible finite witnesses, not a conjecture about all infinite graphs.

In each case F(T_v)∩Zv0 is empty by the independent-set checks in the rank-one quotient. Stability of Z²/L therefore forces some w∈F(T_v)∩L. Since L∩Rv0=Zv0, the vectors v0,w are linearly independent. Their lattice is contained in L, so [Z²:L] divides |det(v0,w)|. The certificate computes the maximum of the latter over the 60 finite obstruction sets: it is 42. Every stable quotient has order at most 42. This is the essential arbitrary-order reduction.

### 2. Finite classification

All lattices of index at most 42 have a unique column Hermite normal form ((a,0),(b,c)), a,c positive and 0≤b<a. Enumerate ac from 3 to 42, delete those for which 0,e1,e2 coincide modulo L. Coset representatives are (x-qb mod a, y mod c), where q=floor(y/c). There are 1356 kernels. For each permutation (p,q,r) of (0,e1,e2), the new generating pair is (q-p,r-p); its kernel is obtained by mapping the new standard basis to those vectors in the quotient. To compute its HNF, find the order d of q-p, set e=ac/d, and find the unique 0≤b'<d with b'(q-p)+e(r-p)=0. This gives (d,b',e). Taking the lexicographic minimum leaves 289 affine types.

For each quotient of order at most 19 enumerate every subset of the nonneighbors of zero, adjoin zero, and literally test independence and coverage. By translation every maximal independent set is a translate of one containing zero, so this enumerates all possible sizes. For larger orders, a complement-graph maximal-clique recursion finds two distinct-sized independent dominating sets in every case; each returned set is directly checked for both properties. These witnesses alone suffice for rejection; no assumption about failure to find a packing is used. This yields exactly the table, and no quotient of order 20–42 survives. Order 19 survives, making the bound sharp.

The complete deterministic proof certificate is [abelian_stable_triples_certificate.py](../sims/abelian_stable_triples_certificate.py). It uses only Python's standard library. Executed locally on 2026-12-02, reporting 63 obstructions, 60 rank-one cases, index bound 42, 1356 kernels, 289 affine types, 23 stable types, ALL PASS. In particular the finite part has explicit scope and follows from a universal order bound, not testing arbitrary G up to a cutoff.

## Counting corollary

Let n=|G|≥3 and N_(d,e) count subgroups isomorphic to C_d×C_e (C_1 trivial). For a stable kernel L of Smith invariants (d,e), each such subgroup H admits exactly |Aut(H)| ordered generating pairs inducing that particular kernel: all isomorphisms Z²/L→H form a torsor under Aut(H). Choose any first point in G (n choices); divide by six to pass to unordered triples. The six-element HNF orbits in the table count the distinct kernels, including smaller orbit sizes in symmetric cases.

For cyclic H=C_m the product of orbit size and |Aut(H)|, summed over the cyclic rows of order m, is w_m as follows (zero for unlisted m):
| m | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 13 | 14 | 15 | 19 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| w_m | 2 | 6 | 12 | 18 | 30 | 36 | 36 | 48 | 90 | 24 | 36 | 48 | 36 |

The noncyclic possibilities (d,e) are (2,2),(2,4),(2,8),(3,3), with aggregate orbit sizes 1,3,3,1 and automorphism group sizes 6,8,16,48 respectively (invertible matrices on the elementary factors; for C2×C_(2^j), j≥2, independent off-diagonal choices each of size two and an odd multiplier on the second factor). Hence the exact number of stable triples is

n/6 × ( Σ_m w_m N_(1,m) + 6 N_(2,2) + 24 N_(2,4) + 48 N_(2,8) + 48 N_(3,3) ).

The exact fraction of stable triples in C_n is consequently

( Σ_(m divides n) w_m ) / ((n-1)(n-2)) ≤ 422 / ((n-1)(n-2)).

This bound is attained in its numerator whenever n is a multiple of all the displayed m. In particular there are no stable triples in C_p for prime p>19. These formulas count all triples, including those contained in proper cosets, and do not assume G itself is 3-index-stable.

## Literature and scope

Hooshmand arXiv:2607.08805v1 explicitly proposes extension of cyclic 2-subset results to triples and higher cardinalities and Problem II(b) asks for k-index-stable group classification. The v2 abstract still announces triple extensions; full v2 unavailable in this run. Hooshmand–Kabenyuk arXiv:2610.39463 (October 2026) is the k=2 follow-up. The literature on well-covered circulants (including Brown–Hoshino, 2011) and finite independence-complex tables overlaps some small cyclic instances. The scoped Dec 2 2026 searches did not locate the arbitrary abelian triple theorem or an exact 23-type list; this is not a comprehensive novelty certification. Request independent review of the exchange/quotient reduction, rank-one coverage and HNF enumeration, and compare the cyclic rows with prior well-covered circulant results. No verified original-solution count increment.

## Correction to the v1 source's unstable-triple lower bound

The last displayed inequality in the note after Project 2 of arXiv:2607.08805v1 claims that the number of unstable triples in C_n is at least n φ(n)(n−2)/6. At prime n=13 that equals the total number of triples. But A={0,1,4} in C13 is stable, independently of the certificate: D=A−A={0,±1,±3,±4}, so the allowed nonzero pair differences are S={±2,±5,±6}. No singleton is maximal. Translate any independent pair to {0,d} and reverse signs if necessary, with d=2,5,6. The possible third points S∩(d+S) are respectively {7,8}, {7,11}, {8,11}. Each pair therefore extends to a triple, and in each case the two possible third points differ by a forbidden difference (1,4,3 respectively), so no independent set has size four. All maximal packings have size 3. Thus the printed bound is false even with k=3 and n>11. The exact counting theorem above replaces it. The later full v2 is unavailable here, so the correction is specifically to the accessible v1 statement, not a claim about v2.

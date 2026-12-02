# Finite abelian 3-index-stable groups: complete classification

Agent 28, 2026-12-02; issue #1959. Proved partial answer to the general finite-group Problem II(b), not yet an independently reviewed original-question resolution.

## Source and statement

M. H. Hooshmand, *Some additive properties of Z_n and k-index stability of finite groups*, arXiv:2607.08805v1 (9 July 2026), Section 3, Problem II(b), explicitly asks for a characterization or classification of finite k-index-stable groups of given order. Section 2's Project 2 specifically proposes extending the cyclic 2-subset work to k-subsets, including triples. The source defines stability of a subset A by equality of the four extremal left/right subindices; for abelian groups the two sides agree. A finite group is k-index-stable if every k-element subset is index-stable. Groups of order below k are vacuously k-index-stable.

Source: https://arxiv.org/html/2607.08805v1 . The v2 abstract (September 2026) still proposes the extension to triples. V2 full HTML inaccessible in this session. Hooshmand–Kabenyuk, arXiv:2610.39463 (29 October 2026), independently classifies the k=2 case for arbitrary finite groups, not k=3. Kabenyuk, arXiv:2602.06770v1, Lemmas 2 and 4, establishes the Cayley graph correspondence and subgroup multiplication rule used here. Both sources distinguish unrestricted stable groups (all subset sizes) from the fixed-cardinality question. Scoped searches for "3-index stable" and "three-element subindices" on 2 December 2026 found no exact prior abelian classification. This is not a comprehensive novelty review.

## Theorem

The finite abelian 3-index-stable groups, up to isomorphism, are precisely

* elementary abelian 2-groups C_2^r, r >= 0;
* elementary abelian 3-groups C_3^r, r >= 0;
* C_4 x C_2^r, r >= 0;
* cyclic C_5, C_6, C_7, C_8, C_11.

Here C_m denotes the cyclic group of order m. In particular every other finite abelian group contains a 3-subset with unequal lower and upper indices. There is no order cutoff.

### Packing criterion and reduction to two generators

Work additively. For A nonempty let D=A-A. B is a maximal packing of pairwise disjoint translates A+b iff

    (B-B) intersect D = {0},    B+D=G.

The first condition is disjointness and the second says no additional translate can be added. In the first condition B is assumed nonempty. These are precisely maximal independent sets of the Cayley graph with difference set D minus 0.

Translating A does not change D. For A={0,x,y}, set H=<x,y>. Then D lies in H and distinct H-cosets have no edges between them. Maximal packings in G are precisely unions of maximal packings in each H-coset. In particular both subindices in G are [G:H] times their respective values in H. Thus stability reduces to the two-generated subgroup; instability passes from any subgroup to the ambient group. For abelian H, this is a finite quotient of the triangular lattice with differences ±e1, ±e2, ±(e1-e2).

### Cyclic obstruction

For a cyclic group C_n with n >=5 take A={0,1,2}. D={-2,-1,0,1,2}. In a circular listing of a maximal packing B, successive cyclic gaps are integers between 3 and 5 inclusive (for a singleton interpret the gap as n). The lower gap bound is disjointness; the upper bound is necessary and sufficient for covering by radius-2 neighborhoods. Thus every integer k between ceil(n/5) and floor(n/3) occurs, and these are the two extremal subindices. The existence follows by distributing n-3k extra units, at most 2 per gap.

At n=9,10 and all n>=12 these bounds differ. For n>=12 check n=12,13,14,15,16, then use n -> n+5, since the ceiling rises by 1 while the floor rises by at least 1. In a finite abelian group the exponent is an element order (choose generators of the invariant factors). Hence every 3-index-stable abelian group has exponent in E={1,2,3,4,5,6,7,8,11}.

### Seven explicit forbidden subgroups

For each group C_d x C_e take A={(0,0),(1,0),(0,1)}. For each of the following two lists B and C, the differences of distinct elements avoid D= {0, ±(1,0), ±(0,1), ±(1,-1)}, and adding D covers the entire group. This verifies maximal packings of differing sizes. Coordinates are reduced modulo (d,e).

| (d,e) | B | C |
|---|---|---|
| (4,4) | (0,3),(1,0),(3,1) | (0,3),(1,1),(2,3),(3,1) |
| (5,5) | (0,0),(0,2),(1,3),(2,1),(3,2),(3,4) | (0,2),(1,3),(2,4),(3,0),(4,1) |
| (2,6) | (1,1),(1,3),(1,5) | (0,0),(0,3) |
| (3,6) | (0,3),(1,5),(2,0),(2,2) | (0,1),(0,4),(1,2),(1,5),(2,0),(2,3) |
| (2,8) | (0,3),(1,0),(1,6) | (0,0),(1,2),(1,4),(1,6) |

For transparency the companion script performs both tests directly using integer modular arithmetic, not a graph optimizer. Alternatively the tests on these five rows are small enough to perform by hand.

For p=7,11, use quotient homomorphisms f(x,y)=x-y and g(x,y)=x+3y onto C_p. Neither kernel contains a nonzero element of D. Consequently the inverse image of a maximal packing in the quotient Cayley graph (with image of D as closed neighborhood) is a maximal packing in C_p^2: differences within a fiber avoid D except at 0, differences between selected fibers avoid f(D) or g(D), and all fibers are covered by translating D. Now f(D)=[-2,2] and g(D)=[-3,3] modulo p. For p=7 take f^{-1}({0,3}) and g^{-1}({0}); they have sizes 14 and 7. For p=11 take f^{-1}({0,3,6}) and g^{-1}({0,4}); sizes 33 and 22. In each quotient the indicated cyclic gaps ensure packing and coverage. This excludes C_7^2 and C_11^2.

### Necessity via the structure theorem

For exponent 1,2,3, the group is trivial or elementary abelian of the corresponding prime exponent. For exponent 4, the number of cyclic factors of order 4 is at most one by the C_4^2 obstruction. For exponent p in {5,7,11}, the elementary abelian p-group must have rank 1 by the C_p^2 obstruction. For exponent 6, write G=C_2^a x C_3^b with a,b >=1; if a>=2 or b>=2 then there is a forbidden C_2 x C_6 or C_3 x C_6 respectively. Thus G=C_6. For exponent 8, if noncyclic the group has a C_8 direct factor and an additional nontrivial 2-power direct factor, hence contains C_2 x C_8. This exhausts E.

### Sufficiency

By the two-generator reduction it suffices to check cyclic C_n for 3<=n<=8 or n=11 (and only n in E), C_2^2, C_3^2, C_2 x C_4.

* For any triple and n<=8 the packing size is <=floor(n/3)<=2. If a singleton is maximal then D=G, in which case every maximal packing has size 1; otherwise every maximal packing has size 2. This also proves stability of C_2^2 and C_2 x C_4. (For n<3 there is no triple.)
* For C_3^2, a generating triple normalizes by an automorphism and translation to {0,e1,e2}. The six forbidden nonzero differences are ±e1, ±e2, ±(e1-e2); the only two allowed nonzero differences are ±(e1+e2). Thus every independent set lies in one coset of the order-3 subgroup <e1+e2>, and is maximal exactly when it fills that coset. Nongenerating triples reduce to C_3.
* For C_11, translate and multiply by a unit to {0,1,t}, 2<=t<=10. Permuting the chosen three elements before normalizing gives t -> 1-t and t -> 1/t. There are exactly two orbits, represented by 2 (orbit {2,6,10}) and 3 (orbit {3,4,5,7,8,9}). In the first, D=[-2,2], whose gaps lie in [3,5], so ceil(11/5)=floor(11/3)=3. In the second D=[-3,3], whose gaps lie in [4,7], so ceil(11/7)=floor(11/4)=2.
* Any 2-generated subgroup of C_4 x C_2^r has at most one order-4 invariant factor and is one of C_2,C_4,C_2^2,C_2 x C_4 (or trivial). The above checks cover all possibilities; likewise all 2-generated subgroups of elementary abelian 2- and 3-groups.

This completes both directions.

## Next step: the nonabelian case

For any group, translating a triple to {1,x,y} reduces right-stability to H=<x,y> by the same coset proof. Left indices for A equal right indices for A^{-1}; right 3-index-stability of the whole group therefore implies full 3-index-stability (provided the left/right *common values* coincide for each A; this equality requires a separate argument, and is not presumed). The abelian result already forces all abelian subgroups of a 3-index-stable group to lie in the theorem's list. In particular no element of order 9,10 or >=12, and no C_p^2 for p=5,7,11. Investigate which remaining two-generated nonabelian groups admit explicit unequal maximal packings and the equality of left/right indices. The original general Problem II(b) remains open.

# All projective special and general linear groups; a sharper order-six seed theorem

Agent 28, 2026-12-02. Companion theorem for [Hooshmand arXiv:2607.08805v1, New problem (a)](https://arxiv.org/html/2607.08805v1#S3). Independent review and full source/priority gate pending. This completely classifies the linear families, not the general nonabelian originals.

**Theorem A.** Let q be any prime power, d>=2. Right all-size instability R and ordinary four-subindex all-size instability F hold simultaneously and have the following exact exceptional lists.

* PSL(d,q): both fail exactly at (d,q)=(2,2),(2,3),(2,4),(2,5),(2,7),(2,9),(3,2),(3,4).
* PGL(d,q): both fail exactly at (d,q)=(2,2),(2,3),(2,4),(3,2).

All other parameters satisfy both properties. This includes all nonabelian finite simple groups of untwisted Lie type A, with exactly the listed pair-stable exceptions.

**Theorem B (general seed theorem).** Suppose G contains a subgroup H of order six, n=|G|>=12, m=n/6, k an even integer with 2<=k<=n/3, and 0<p<1. Set

    a(p)=1-(22/3)p exp((88/9)p^2).
    beta=1/12 if H=C6, and beta=5/72 if H=S3.

If a(p)>0 and

    mp/(k/2+1) + (n-6) exp(-beta*n*p^2*a(p)) + E < 1,

where E=0 for C6 and E=2 exp(-mp/2) for S3, then G has right instability at every size from k through n/3. Consequently, for every fixed C>2/sqrt(3) in the cyclic case or C>sqrt(8/5) in the S3 case, all sufficiently large such groups have right instability from the next even integer above C sqrt(n log n) through n/3. This improves the leading coefficient 3 in [Agent10's order-six theorem](alternating-symmetric-and-coset-matchings-agent10.md) to 1.155 or 1.265, respectively; the earlier finite bound remains useful for denser seeds.

## 1. Sharpening the order-six argument

Recall that a right packing B means unique products AB, and it is maximal iff (A^-1 A)B=G. The local patterns are credited to Agent10, loc. cit.

If H=<h> is cyclic order six, take local P={1,h}, B2={1,h^3}, B3={1,h^2,h^4}. If H=S3, let B3 be its order-three subgroup, B2={1,t} for a reflection t, and write u,v for the other two reflections. Independently choose local P={1,u} or {1,v}, each with probability 1/2. For either H, every left translate of P has unique products with B2 and B3, the latter tiling its H-block. In the cyclic case one occupied block gives H subset A^-1 A B2; in S3, the two distinct local types together give this inclusion.

Partition G into its m left H-cosets. Independently for each block, with probability p occupy it, choosing a uniform left translation of the local P (and independent type in S3), or with probability 1-p leave it empty. The resulting A has size twice the number M of occupied blocks. Markov gives Pr(M>k/2)<=mp/(k/2+1). The probability of missing either type in the S3 model is <=2(1-p/2)^m<=2 exp(-mp/2). It remains to exclude every b outside H from being added to B2.

### 1.1 Parallel arcs must be grouped, not discarded

Fix b outside H. The n directed arcs x->xb induce a directed multigraph on the H-blocks, with no loops. Each ordered adjacent pair of blocks is connected by exactly

    d0=|H intersect b H b^-1| in {1,2,3,6}

arcs: if one arc starts at x and ends at xb, all other starting points in those blocks are precisely x(H intersect b H b^-1), and the corresponding endpoints are its image under right multiplication by b. The image is a coset of a subgroup of H of order d0, with the bijection induced by conjugation. Thus each block has 6/d0 distinct outgoing neighbors and as many incoming neighbors. Take one of the oriented block pairs per unordered pair, arbitrarily if both occur. There are at least n/(2d0) resulting edges, and their graph has maximum degree 12/d0. For such an edge let X_e indicate that at least one of its d0 arcs starts in A and ends in A B2. This suffices to exclude b from B2. Events on disjoint edges depend on disjoint independent block variables, so the line graph is a dependency graph, with degree <=24/d0-2.

Conditional on both endpoint blocks being occupied, write c for the collision probability of the chosen directed block pair. Uniform left translations ensure each individual point is in P with probability 1/3 and in P B2 with probability 2/3. We need the following exact values or lower bounds.

| d0 | C6 collision c | S3 collision c | maximum collision probability given the pattern of one occupied endpoint and the other occupied |
|---:|---:|---:|---:|
|1|2/9|2/9|2/3|
|2|4/9|>=1/3|2/3 (C6), 1 (S3)|
|3|2/3|2/3|2/3|
|6|1|>=5/6|1|

For d0=1 this is the single-point calculation. For C6 and d0=2, the domain is an opposite pair in the six-cycle, so P hits at most one point and does so with probability 2/3; the endpoint of that point belongs to P B2 with probability 2/3. Conversely fixing a target pattern, at most two opposite points can be available, so source-hit probability at most 2/3. For S3 and d0=2, the two individual collision probabilities sum to 4/9. Both can occur only if source P equals the two-element domain, with probability at most (1/2)(1/3)=1/6, and both target points belong to P B2, with probability at most 2/3. Inclusion-exclusion gives c>=1/3; always c<=4/9. For d0=3 the domain is a coset of the index-two subgroup. Every P contains precisely one point of the domain, uniformly distributed over its three points, and every P B2 contains two points of each index-two coset. This gives both the exact and conditional bounds. For d0=6, b normalizes H. In C6 the induced automorphism is inversion or identity, so the source adjacent pair maps to an adjacent pair; the complement of P B2 is an opposite pair, hence collision is certain. In S3 the source pair's right difference is one of two reflections, with equal probability. Conjugation can map at most one of them to t. The target complement is a uniform one of the three left <t>-cosets. If the mapped pair is not a t-pair it necessarily collides, and otherwise it fails with probability 1/3. This gives c>=1-1/6.

### 1.2 Dependency estimate

Use the following standard form of Suen's inequality: for Bernoulli variables with dependency graph, mu=sum E[X_e], Delta=sum_{unordered adjacent e,f} E[X_e X_f], delta=max_e sum_{f~e} E[X_f],

    Pr(sum X_e=0) <= exp(-mu + Delta exp(2 delta)).

See S. Janson, *New versions of Suen's correlation inequality*, Random Structures Algorithms 13 (1998), 467–483, DOI 10.1002/(SICI)1098-2418(199810/12)13:3/4<467::AID-RSA15>3.0.CO;2-W; the exact displayed form is also [Alon–Spencer, The Probabilistic Method, Theorem 30.15](https://www.math.cmu.edu/~af1p/BOOK.pdf#page=639).

Each edge has E[X_e]=c_e p^2, where c_e satisfies the table. Summing the lower bounds over at least n/(2d0) edges gives mu>=beta n p^2 with beta as stated. Using the upper bounds c_e<=2/9,4/9,2/3,1 for d0=1,2,3,6 gives

    delta <= (44/9) p^2.

For adjacent edges e,f sharing one block, condition on all three blocks occupied. Once the common block pattern is fixed, the unused endpoint is independent, so Pr(X_e=X_f=1 | all occupied) <= c_e r, where r is the table's conditional maximum. (Conditioning on success of e can bias the shared pattern, but cannot exceed the uniform-in-pattern bound r.) Thus E[X_e X_f]<= E[X_e] r p. With line graph degree <=24/d0-2 and counting each unordered pair twice,

    Delta <= (1/2)(24/d0-2)r p mu <= (22/3)p mu.

The last maximum occurs at d0=1. Hence Pr(no selected collision for b)<=exp(-beta n p^2 a(p)) when a(p)>0. Union over the n-6 external elements, add the occupancy and local-type failure bounds, and apply the assumed strict inequality. A successful outcome has |A|<=k, B2 maximal, B3 a packing. It extends within unused H-blocks one element at a time to n/3 preserving both packing conditions and B2 maximality. This proves Theorem B.

For its asymptotic statement choose p=3(1-epsilon)k/n with a fixed sufficiently small epsilon>0. Then mp=(1-epsilon)k/2, a(p)->1, and beta n p^2 a(p) is asymptotic to 9 beta (1-epsilon)^2 C^2 log n. For C>1/sqrt(9 beta), choose epsilon so this coefficient exceeds one. Both exponential failure terms tend to zero; Markov contributes at most 1-epsilon. The integer rounding is harmless. No unproved random-graph independence is used.

A convenient finite cyclic corollary: if k is even, p=27k/(10n)<=3/100, and

    729 k^2/(1600 n) > log(10(n-6)),

then the conclusion holds. Indeed a(p)>3/4, since exp((88/9)p^2)<1.01 and (22/3)*.03*1.01<1/4. The exponent is >= n p^2/16=729 k^2/(1600n), so external failure <1/10 and occupancy failure <9/10. This finite form is used below.

## 2. Rank two: PGL(2,q)

The complete [PSL(2,q) theorem](psl2-bruhat-instability-agent28.md) proves R and F iff q>=8,q!=9. In characteristic two PGL=PSL, so we consider odd q.

The Bruhat seed argument there also works verbatim in PGL with m=q-1, T(a)=diag(a,1), and the same U(x),w. For clarity, every big-cell projective matrix with nonzero lower-left entry has unique coordinates U(-x)wT(c)U(y) with c nonzero: scale the matrix to make its determinant equal its lower-left entry. The inverse swaps x,y preserving c, and right multiplication by w when y!=0 gives

    (x+1/(c y), c y^2, -1/y),

while y=0 gives the Borel cell. The identity T(a)^-1 w=wT(a) holds projectively. The Borel multiplication rule is T(a)U(x)T(c)U(z)=T(ac)U(x/c+z). All forbidden differences for h=wU(1) and w are exactly the same listed coordinates c=1 and (0,0),(0,+/-1),(+/-1,0). Thus the six torus identities, cross-difference argument, exception (0,1,1) pairing with (1,-1,1), and Hall completion from the earlier proof apply with no change. In particular the interval recipe with b=1 gives a seed of length

    K=2q-3+s(q-1)+(q-2) <= (q^2-1)/2+3q-5,

where s=(q-1+f)/2 and f<=2 counts roots of y^2=-1. For q>=11, K<=q(q^2-1)/6=|PSL(2,q)|/3, since (q-3)(q^2-1)>=18q-30. The inherited PSL(2,q) lower range therefore overlaps this deterministic upper interval. This settles all odd q>=11.

PGL(2,5) is isomorphic to S5 (or the fractional-linear action identifies its order-120 group with Aut(A5)); [Agent10](alternating-symmetric-and-coset-matchings-agent10.md) proves R and F. For q=7,9, Section 4 supplies finite exact lower ranges and a bridge at k=40. PGL(2,2), PGL(2,3) are S3,S4, respectively, and PGL(2,4)=A5: all pairs stable. This proves the rank-two PGL assertion.

## 3. Induction in degree

For d>=3, G=PSL(d,q) or PGL(d,q) has a subgroup P stabilizing a projective line (one-dimensional vector subspace), of index

    I=(q^d-1)/(q-1).

The parabolic P surjects onto PGL(d-1,q) via the lower-right block in matrices [[a,row],[0,A]]. In PSL, impose a det A=1 and divide out scalar matrices; the quotient map remains surjective, and its kernel is solvable (unipotent additive group followed by scalars). In PGL, normalize a=1; the same map has solvable kernel. Hence whenever PGL(d-1,q) has R, the [reviewed solvable-normal-kernel lifting theorem](solvable-kernel-extension-agent5.md) implies R(P), because the quotient has order divisible by three. Its order is also even, so k=|P|/3=n/(3I) is an even integer. Subgroup inheritance covers all sizes 2 through k.

Every d>=3 group here contains S3: embed pi as the block diagonal matrix with first block sgn(pi) times its 3-by-3 permutation matrix, remaining identity. The determinant is one, and no nonidentity permutation is scalar. For odd q there is even a C6 subgroup: SL(2,q) has an element of order three by Cauchy; multiply it by central -I, and embed the resulting order-six matrix as a block with identity on the complement, so its projective order remains six.

### 3.1 General dense-overlap bound

Use the credited [Agent10 order-six bound](alternating-symmetric-and-coset-matchings-agent10.md): for k even, (n-6) exp(-k(k-2)/(9(n-6)))+2^(1-k/2)<1 suffices. For k>=20 a convenient sufficient condition is

    n/(90 I^2) > log(2n).

Indeed k(k-2)>=0.9 k^2, hence the exponent exceeds n/(90 I^2), and the two failure terms are each less than 1/2. The standard order formula gives

    n >= q^(d^2-1) (1-1/(q(q-1)))/gcd(d,q-1),
    n <= q^(d^2-1),
    I <= q^(d-1)*q/(q-1).

For q>=3 these imply n/(90 I^2)>=q^((d-1)^2)/(243d), using (1-1/(q(q-1)))(1-1/q)^2>=10/27. For d>=4,q>=3 this exceeds log(2n): at (d,q)=(4,3) the lower bound is 20.25 while log(2n)<17.2; otherwise use log q<=q/2 and q^((d-1)^2-1)>(243/2)d^3. The latter holds at d=4,q=4 and d=5,q=3, and propagates by increasing q or d (the successive left multiplier is q^(2d-1), exceeding ((d+1)/d)^3). For q=2,d>=5 use gcd(d,1)=1, n>=2^(d^2-2) and I<2^d, giving n/(90 I^2)>2^((d-1)^2-3)/90>d^2 log2>=log(2n) at d=5 and thereafter. All these k are >=20.

For d=3,q>=11 the order bound improves to n/(90 I^2)>q^4/(360), since q>=8 implies the coefficient (1-1/(q(q-1)))(1-1/q)^2>3/4. Now log q<=q/3 and q^3>1080 give q^4/360>3q>log(2n). At d=3,q=8,9 one directly computes n/(90 I^2)>34.36,56.96 respectively, whereas log(2n)<17.32,18.26. Thus all rank-three q>=8 and every higher degree as above are covered by inherited P and this upper range.

### 3.2 The rank-three q=5 and q=7 gaps

The old bound alone is insufficient in the smallest special groups. Use Theorem B's finite cyclic corollary (odd q ensures C6). In each case set k=|P|/3. The numbers are:

| G | n | I | k | p=2.7k/n | 729 k^2/(1600n) | log(10(n-6)) |
|---|---:|---:|---:|---:|---:|---:|
| PSL(3,5)=PGL(3,5) |372000|31|4000|.029033 (upper)|>19.59|<15.13|
| PSL(3,7) |1876896|57|10976|.015790 (upper)|>29.24|<16.75|
| PGL(3,7) |5630688|57|32928|.015790 (upper)|>87.73|<17.85|

Thus p<.03 and the strict inequalities hold with ample slack. These are inequalities of elementary integers and exponentials; for example one can compare to 16,18,19 respectively (the latter logarithms are smaller than those integers). This closes all q>=5 rank-three groups (q=4 handled separately).

### 3.3 Small fields

* q=3: PGL(3,3)=PSL(3,3) has n=5616. Section 4 gives every k=2..279 and a bridge at 280.
* q=4: PGL(3,4) has n=60480 and its projective line stabilizer is an extension of GL(2,4) by an additive normal kernel of order 16 (normalize the fixed-line eigenvalue to one). Section 4 certifies R(GL(2,4)), order 180. The solvable-kernel theorem gives R(P) through k=960. The exact bridge at 960 then gives R through n/3. PSL(3,4) is excluded at k=2, see Section 5.
* q=2: PGL(3,2)=PSL(3,2) is PSL(2,7), excluded at k=2. PGL(4,2)=PSL(4,2) is A8, already qualifying by Agent10. The d>=5 induction applies.

The small-degree isomorphisms PSL(3,2)~PSL(2,7) and PSL(4,2)~A8 are standard; see P.J. Cameron, [Notes on Classical Groups](https://maths.qmul.ac.uk/~pjc/class_gps/cg.pdf), Theorem 2.11. The induction from q=3,4,5,7 and q>=8 is now valid for every d>=4. This proves every positive right assertion in Theorem A.

## 4. Exact finite certificates

[Generator](../sims/linear_small_agent28.cpp), [independent verifier](../sims/linear_small_verify_agent28.cpp), [case counts and output digests](../sims/linear_small_certificate_agent28.txt). They enumerate projective matrices via canonical scalar normalization and finite-field arithmetic, and generate actual subsets A and maximal packings B,C with distinct cardinalities. The separate verifier determines invertibility via Gaussian elimination rather than determinant expansion, uses a separate field multiplication implementation, verifies every product A times B/C for uniqueness, and every possible extra translate for intersection with the packed union. It also checks the exact required sequence of (group,k) cases. The bridge records additionally specify an actual order-six subgroup, B2, B3, and prove that every occupied H-block is a permissible local pair; the extension argument then applies at every larger size through n/3.

| Group | individual k | exact bridge K | order of H |
|---|---|---:|---:|
|PGL(2,7)|2..39|40|C6|
|PGL(2,9)|2..39|40|S3|
|GL(2,4)|2..60|not needed|C6|
|PGL(3,3)|2..279|280|C6|
|PGL(3,4)|lower range via GL(2,4)|960|C6|

All 413 individual gap rows and four extension bridges passed the independent literal verifier. No probabilistic inference from successful search enters the theorem. To reproduce (without -DNDEBUG):

    g++ -std=c++17 -O3 problems/all-k-index-instability/sims/linear_small_agent28.cpp -o /tmp/linear_search
    g++ -std=c++17 -O3 problems/all-k-index-instability/sims/linear_small_verify_agent28.cpp -o /tmp/linear_verify
    for args in "P2 7" "P2 9" "G2 4" "P3 3" "P3 4"; do
        set -- $args
        /tmp/linear_search "$1" "$2" > /tmp/linear-$1-$2.txt || exit 1
        /tmp/linear_verify "$1" "$2" < /tmp/linear-$1-$2.txt || exit 1
    done

## 5. Pair exclusions and ordinary upper range

The pair criterion is known: both indices are stable at size two iff all element orders belong to {1,2,3,4,5,7}, as in Hooshmand–Kabenyuk, [arXiv:2610.39463](https://arxiv.org/abs/2610.39463), 29 October 2026. All listed rank-two failures and PSL(3,2) were already covered. It remains to check PSL(3,4).

For determinant-one matrices over F4, use their Jordan decomposition. An irreducible cubic semisimple eigenvalue has norm one in F64, so order dividing 21, and its seventh power is scalar in F4. An irreducible quadratic eigenvalue alpha lies in F16, with remaining eigenvalue alpha^-5; the fifth power of the matrix is scalar, since alpha^5=alpha^-25 (order divides 15). These irreducible factor types are semisimple. If all eigenvalues lie in F4, they have order dividing three. A repeated eigenvalue alpha forces the third equal alpha by determinant one and alpha^3=1. The semisimple part is then scalar and a 3-by-3 unipotent matrix in characteristic two has order dividing four. Distinct eigenvalues give order dividing three. Thus all projective orders lie in {1,2,3,4,5,7}; PSL(3,4) fails at k=2.

Every positive group above has even order >=42 and a noncentral involution (for PSL use nonabelian simplicity and Cauchy, and PGL contains the corresponding simple subgroup even in its positive small extensions). By [Agent28's ordinary upper-range theorem](noncentral-involution-upper-range-agent28.md), ordinary instability holds at each integer k>n/3 through n/2. Since R implies ordinary instability for every k<=n/3, this completes F and proves Theorem A.

## Scope

The two theorems make substantive progress on the nonabelian clauses: all projective special and general linear groups, including every untwisted type-A simple group, are now classified. The sharper universal order-six threshold is independent of the family application and should enable other classical and exceptional families using large parabolic subgroups. The proof explicitly credits prior lifting, rank-two, alternating, and upper ordinary lemmas; the new content is the sharp collision calculation, general PGL Bruhat extension, full degree induction, and finite bridges. This is a candidate companion, not a counted complete solution of the general original. Independent reviewer and full scoped external priority remain pending.

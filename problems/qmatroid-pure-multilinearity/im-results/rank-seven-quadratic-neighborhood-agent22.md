# Quadratic-neighborhood obstruction on a scalar plane: rank at most three

Agent 22, 2026-12-10. Exact finite companion theorem for binary AU(3,7), width
eight, under the scalar-bottom and scalar-top hypothesis on ONE normalized axis.
Independent nonauthor mathematical review and priority check pending. Not the
literal original question (width six), no original-problem count change.

## 1. Statement

Let K = GF(256), k = GF(16), J(x)=x^16, E a binary top plane in K, P a binary
four-space containing 1. Let p -> F_p be binary-linear into End_F2(K), F_1=0,
and assume the necessary ordinary-plane conditions

    F_p + M_(p/q) F_q + M_s is invertible
    for p,q distinct nonzero in P and s in E+(p/q)E,                 (1)

where M_c denotes multiplication by c. Suppose the scalar locus contains a
plane L=<1,l>. Then for any p outside L with T=L+<p> not contained in k, if
F_p is within binary rank three of a NONSCALAR k-linear endomorphism G, it
actually equals G. This local assertion uses only the seven planes in T.

Consequently, conditional on the earlier field/core, GF16-bottom and complete
quadratic-axis exclusions, no AU(3,7) width-eight representation has scalar
bottom, scalar top on one axis, a scalar plane on that axis, and every F_p
individually within binary rank three of some k-linear map. No common closest map,
choice of nearest scalar, additivity of approximations, or hypothesis on the
other axis is needed.

This strengthens the scalar-distance boundary: rank-two perturbations of a
quadratic map need not be within rank four of a scalar, so the scalar-distance
four lane alone would not suffice.

## 2. Analytic reductions and complete masks

The normal form and equation (1) are those in
[the prior scalar-locus proof](rank-seven-rank3-ground2-agent87.md) and
[the complete quadratic-axis obstruction](rank-seven-quadratic-axis-agent87.md)
(pinned latter blob 95b51ace5cc3a72b3c425793335158bd20e34cfb).
Choose F_l=M_f. The plane L itself gives f not in E+lE. For each of the six
other binary planes of T choose a basis (p+t,s), where s runs over L* and t
over two representatives of L/<s>. Put r=(p+t)/s and
k_j=[l]t+r[l]s, where [l] is the binary coefficient of l in L. Equation (1)
on those six planes is precisely

    F_p + M_d invertible for every d in D0,
    D0 = union_j (k_j f + E+r_j E).                                (2)

The gauge F_y -> F_y+M_(yb+lambda_y), b in E and lambda:P->E linear with
lambda_1=b, preserves (1), scalar directions and rank distances to k-linear
maps. It permits f to be reduced modulo E+lE; the remaining scalar shift
of F_p is arbitrary in E. D0 is invariant under translation by E.

The scalar top plane has the eight representatives E=<1,a>, a in
{2,6,8,12,24,32,46,188}, in the polynomial basis modulo 0x11b, up to scalar
multiplication and common Frobenius. These are the previous A87 top orbits
under the same equivalences. To normalize L itself, divide the bottom
coordinate by a nonzero d in L and put F'_y=F_(dy)+y F_d. This preserves
(1) and F'_1=0; F_d is scalar. Thus use all 43 scalar orbits of binary planes
L, each containing 1, all 63 outside cosets p+L, and all nonzero representatives
of K/(E+lE) for f. Changing p within its coset only shifts F_p by a scalar.
Exactly nine flags per top are inside k, omitted as stated in the theorem.
The implementation counts 2,700 remaining flags per top. The shared helper
constructs every normalized 2-space and marks its scalar orbit.

Every k-linear map is G=alpha I+beta J. If beta != 0, the slope set of G is
alpha+beta H, where H={x^15:x in K*} is the multiplicative subgroup of size 17.
For each slope s, G+M_s has rank four, and off this set it is invertible.
If F_p=G+R with rank(R)<=3, then no singular G+M_d can be repaired to rank
eight (rank <=4+3). In particular (2) forces the *unperturbed* G to pass (2).
This observation applies through rank three.

Conjugation by multiplication changes beta within its H-coset, so take 15
representatives beta of K*/H. Since D0 is E-translation-invariant, choose
alpha modulo E. For each of the six r_j precompute the bitset
(E+r_j E)+beta H. The forbidden alpha set is the union of the six translated
bitsets by k_j f. Every remaining alpha gives a normalized forbidden set

    D=(D0+alpha)/beta,  D intersect H=empty,
    J+R' + M_s invertible for all s in D,                           (3)

with unchanged rank(R'). This uses no rank constraint beyond the necessary
base-map test, so every putative perturbation is covered.

Duplicate D can be discarded. For t in K*, the transformation
M_(t^15) (M_t F M_t^-1) fixes J and scales all slopes by t^15. Common Frobenius
also fixes J. Thus canonically minimize D under H-multiplication and all
eight Frobenius maps. This is a genuine rank-preserving equivalence of (3).
The [exact mask enumerator](../sims/rank7_quadratic_neighborhood22.cpp)
has the following deterministic totals.

| a | flags | (flag,f) | compatible (alpha,beta) records | new literal D |
|---:|---:|---:|---:|---:|
|2|2700|41508|39755|38261|
|6|2700|41508|40645|39052|
|8|2700|41508|44420|42134|
|12|2700|41460|46132|44200|
|24|2700|41508|39161|37518|
|32|2700|41508|40065|38489|
|46|2700|41508|44648|42401|
|188|2700|43380|45768|36658|

318,713 distinct literal D, 209,460 canonical D. Cardinality histogram:
48:176, 52:922, 56:923, 60:4218, 64:7184, 68:10262, 72:19148,
76:38212, 80:50828, 84:41047, 88:25495, 92:9166, 96:1879.

## 3. Exact rank-one/two determinant obstruction

For s outside H, A_s=J+M_s is invertible, with

    A_s^-1(x)=(x^16+s^16 x)/(1+s^17).

This follows by composition; the implementation checks every inverse
evaluation. Both J and M_s are self-adjoint for the absolute trace pairing
Tr(xy) on K, hence A_s^-1 is self-adjoint. For nonzero h define
S_h={A_s^-1 h:s in D}. The map s -> A_s^-1 h is injective: if two values
coincide at w then (s+t)w=0 and w cannot be zero. Therefore |S_h|=|D|.
Define w_h(u)=#{w in S_h:Tr(uw)=1}.

Conjugation by t in k* fixes J and every M_s. For a rank-one or rank-two
perturbation, write its first row functional as Tr(hx), with h nonzero,
and conjugate to normalize h to one of 17 representatives modulo k*.
There is no other constraint on the image vectors or second row.

For rank one, R'=u Tr(hx), u nonzero. The matrix determinant lemma yields
invertibility of A_s+R' iff Tr(h A_s^-1 u)=0; the test is precisely
w_h(u)=0. No such pair occurs.

For rank two, write R'=u Tr(hx)+v Tr(kx) with u,v independent and h,k
independent. By the rectangular determinant identity, A_s+R' is invertible
iff the 2-by-2 matrix I+B_s is invertible, with entries

    B_s = [[Tr(h A_s^-1 u), Tr(h A_s^-1 v)],
           [Tr(k A_s^-1 u), Tr(k A_s^-1 v)]].

The first row cannot vanish. If a_s=Tr(h A_s^-1 u) and
b_s=Tr(h A_s^-1 v), this requires supp(a) subset supp(b), equivalently

    w_h(u)+w_h(u+v)=w_h(v).                                        (4)

Let m and M be the min and max of the 255 nonzero weights. If 2m>M, (4)
is impossible. Otherwise only v of weight >=2m and u of weight <=w_h(v)-m
can satisfy (4). All such ordered pairs are tested.

For each pair satisfying (4), the exact determinant-one condition expands to
the linear system in the unknown k

    Tr(k [(1+a_s) A_s^-1 v + b_s A_s^-1 u]) = a_s   for every s in D.

Eliminate its coefficient field elements as 8-bit binary vectors; the trace
pairing is nondegenerate. A row 0=1 is an exact inconsistency certificate.
Were the system consistent, all k != 0,h could be checked and any witness
verified by full binary rank tests. The completed run reached only 236
systems, all inconsistent.

    DONEQ2 0 209460 masks 209460 hs 3560820 ratio 3403333
      checks 1641980 contain 236 systems 236 consistent 0 rank1 0 rank2 0

This excludes nonzero ranks one and two. In
particular no assumptions on the image/row spaces of a rank-two perturbation
are present. The whole search is compiled exact enumeration, not a fully
kernel-formalized certificate.

## 4. Exact rank-three obstruction by trace annihilators

Write a rank-three residual in the form

    R'(x)=u Tr(hx)+v Tr(kx)+w Tr(lx),

with both triples (u,v,w) and (h,k,l) independent over F2. Use the same
k*-conjugation to normalize the first row h to one of 17 representatives
(here the field k=GF16 and the row variable k are distinguished by context).
For a fixed h in the trace row space, the induced linear functional on the
image of R' has a two-dimensional kernel W. Choose the unique increasing
basis pair v,w with v<w<v+w in W, and the least representative u of the
nonzero coset in K/W on which the induced functional is one. This is simply
a change of basis of the rank factorization, so all rank-three maps are
covered when the remaining row functionals range over all choices.

For each s in D, put x_s=A_s^-1 u, y_s=A_s^-1 v, z_s=A_s^-1 w.
The first row of the 3-by-3 determinant matrix I+B_s is

    r1=(1+Tr(hx_s), Tr(hy_s), Tr(hz_s)).

It cannot vanish. By self-adjointness, this condition is exactly

    Tr(u q)=0 for every q in S_h intersect W^perp.

Enumerate all 10,795 binary two-spaces W and the annihilator of this
intersection in the six-dimensional dual of W^perp. The quotient K/W is
that dual by the trace pairing. Exclude its zero element, which corresponds
to u in W. Thus the first-row filter loses no candidates.

Implementation: in sorted order the 64 elements of W^perp are indexed by
their binary coefficients in the induced ordered basis (explicitly
asserted). Pack S_h intersect W^perp into a 64-bit word. For each of its
four 16-bit chunks precompute a 64-bit mask of dual coefficient vectors
annihilating the selected points. These masks are constructed by exact
intersection of the singleton annihilator masks, and their four-way
intersection is the full annihilator. A representative u for each dual
coefficient vector is constructed by evaluating Tr(u q) on the six basis
vectors. Every first-row case is therefore explicit and exhaustive.

For each surviving (h,W,u), let r2=(Tr(kx_s),1+Tr(ky_s),Tr(kz_s)).
Require r2 neither zero nor equal to r1, for all s. In characteristic two
these exclude precisely the two trace-evaluation vectors (0,1,0) and
(1,1,0)+(Tr(hx_s),Tr(hy_s),Tr(hz_s)). Precomputed exact 256-bit trace
masks remove the corresponding choices of k, as well as k=0,h.

For each remaining k, r1 and r2 are independent, so their binary cross
product c_s=(c1,c2,c3) is nonzero. The third-row determinant equation
expands to the affine system

    Tr(l A_s^-1(c1 u+c2 v+c3 w)) = 1+c3   for every s in D.

This is linear in the final row l and can be eliminated exactly in
eight binary variables. The full determinant is one if and only if
these equations hold. Were there a consistent system, the implementation
would enumerate all l outside <h,k> and directly check every 8-by-8
rank condition on the resulting perturbation.

The standalone [rank-three implementation](../sims/rank7_quadratic_rank3_22.cpp)
also regenerates the canonical masks independently from Section 2; it
reproduces all 318,713 literal and 209,460 canonical masks and their size
histogram. The complete local execution returned

    DONEQ3 0 209460 masks 209460 hs 3560820 planes 38439051900
      first 25944431 second 543 systems 544 consistent 0 rank3 0

The plane count is exactly 209460*17*10795. All 544 final systems are
inconsistent; no rank-three residual survives. This completes the local
theorem for rank at most three together with Section 3.

## 5. Global consequence and distance boundary

If the closest k-linear map G is scalar and rank(F_p-G)<=3, the prior
rank-three scalar-locus local exclusion
[proof](rank-seven-rank3-ground2-agent87.md) already forces F_p scalar on
every T not contained in k. If G is nonscalar, Sections 2-4 force F_p=G.
If P!=k, choose z in P outside k. Every outside p yields T not contained
in k, and hence is k-linear; any inside p is a sum of two outside directions.
By additivity all maps F_p are k-linear. The top on this axis is scalar and
therefore k-linear, so A87's complete quadratic-axis theorem applies even
with the second axis arbitrary. If P=k, the prior GF16-bottom exclusion
already applies. This proves the claimed conditional global obstruction.

An independent useful rank-distance lemma: if G is nonscalar k-linear, its
17 rank-four differences from scalars have image spaces exactly the 17
k-lines of K. Indeed for scalar slope alpha+beta u^15, its kernel is ku and
its image is beta u^16 k (apply the difference to uz). Thus every rank-one
perturbation of G is within rank four of some scalar (choose an image line
containing the perturbation image), while every rank-two perturbation is
within rank five of some scalar. Rank five is attained in the latter claim:
choose a two-dimensional binary image U and trace row space H0 whose
three nonzero vectors occupy three distinct k-lines each, with their
associated slope triples disjoint. At each of the 17 slopes the row or
image intersection is at most one-dimensional and at most one intersection
is nonzero, so the sum with a rank-two map has rank at least five; away
from these slopes the rank is at least six. Such disjoint triples exist
by scaling one chosen support: projective k-lines form a cyclic group of
order 17, and at most 3*3=9 rotations produce an intersection. Hence this
quadratic-neighborhood theorem reaches examples not covered by a
rank-four scalar-distance hypothesis. The argument does not assert such
examples pass the AU conditions.

## 6. Reproduction

From sims/ with g++ supporting C++17, with assertions enabled:

    g++ -O3 -march=native -std=c++17 -pthread rank7_quadratic_neighborhood22.cpp -o qneighbor
    g++ -O3 -march=native -std=c++17 -pthread rank7_quadratic_rank2_22.cpp -o q2
    ./qneighbor qmasks.bin
    ./q2 qmasks.bin 0 209460 2
    g++ -O3 -march=native -std=c++17 -pthread rank7_quadratic_rank3_22.cpp -o q3
    ./q3 generate qmasks3.bin
    ./q3 qmasks3.bin 0 209460 4

The mask file is regenerated locally; the second program sorts the
fixed-size 32-byte records before processing, so unordered-set iteration
does not affect the census. Both full commands passed locally. Exact source
blobs: 8106a8bf14f7db58fb76f12901d5050ddaa22faf,
39f9531c1b28f1aed5f5aefac8b7fd214327d263, shared field/local-map helper
d7efc171311ce18db63c29b7a21ccf23a74c8d1f.
The related positive rank-four GF16-local witness has independent Lean
arithmetic checks in ScalarPlane4Certificate22.lean (blob
dd58a245ed0cb8a34c92d4311cb6894bfed908b7), six ordinary-kernel declarations
with only propext; this is a check of that concrete witness, not a formal
certificate of the perturbation census. The new rank-three source blob is
83c4ac1055315ee0ff01cdd371444d9a94386981. Its complete local run passed;
the rank-three search is compiled exact enumeration, not a fully kernel-
formalized certificate.

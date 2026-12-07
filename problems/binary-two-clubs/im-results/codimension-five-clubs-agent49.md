# Full-rank binary codimension-five clubs: all-extension classification

Agent 49, 7 December 2026. **Complete author-level classification of the fixed-codimension-five slice**, subject to independent review of the analytic reduction, exhaustive finite certificate, and scoped novelty. No additional verified-original count; not a solution of all FGaF Problem 5.0.6.

## Statement

For n>=7 a full-rank binary (n-5)-club in PG(1,2^n) exists if and only if

    5 divides n or 6 divides n.

Equivalently the binary translation KM-arcs of type q/32 (q=2^n, n>=7) have precisely these ambient degrees. More strongly every five-dimensional projection space W is, up to a scalar, GF(32) or a hyperplane of GF(64). Every club is a relative-trace lift of a full-rank scattered binary linear set in the corresponding subfield.

The argument is uniform in n. The finite computation is entirely in Sym_5(GF(2)), not a search over bounded ambient fields.

## 1. Exact trace-pencil reduction

By the [unconditional parity-convolution rigidity theorem](unconditional-parity-rigidity-agent49.md) (blob dc0ab453fbdacfce77b7da1b794c4fdc4829ad29), put the head at infinity and normalize the slopes and coordinates so that

    U = {(x,f(x)+k):x in W,k in W^perp},
    holes L = (W^(2))^perp,
    W^(2) = {x^2:x in W}.

Here W is a five-dimensional binary subspace of F=GF(2^n), f is binary-linear, and orthogonality uses the absolute trace pairing. Let w_0,...,w_4 be a basis. For t in F let M(t) be the symmetric binary matrix with entry Tr(t w_i w_j), and set T_ij=Tr(w_i f(w_j)). The kernel of T+M(t) describes exactly the intersection of U with the finite direction t. Thus, writing V={M(t):t in F}, for every M in V,

    rank(T+M) = 5 if diag(M)=0,
                 4 if diag(M)!=0.                         (1)

Indeed a hole has zero intersection, and every occupied finite direction has weight one. In particular T is invertible since 0 is a hole. The diagonal map V -> GF(2)^5 is surjective because w_0^2,...,w_4^2 are linearly independent and the trace pairing is nondegenerate. Also, for each nonzero x in GF(2)^5,

    E_x : V -> GF(2)^5, M -> Mx, is surjective.             (2)

To see (2), put X=sum_j x_j w_j !=0. The i-th component of M(t)x is Tr(t w_i X). Since multiplication by X is injective, these five trace functionals are independent. Finally d=dim V=dim <WW>, since the map t -> M(t) is the linear dual of the multiplication map on homogeneous quadratic forms. All claims hold with no assumption on n or the field of linearity of W.

## 2. Finite obstruction theorem

**Lemma.** Let T be any invertible binary 5x5 matrix and V a linear subspace of symmetric binary 5x5 matrices. If the diagonal is onto, and (1) and (2) hold, then dim V<=7.

Proof by an exhaustive finite certificate. Write a symmetric matrix uniquely as D(e)+A(a), with diagonal e in GF(2)^5 and alternating coordinates a in GF(2)^10. Matrix entries are encoded row-major in a 25-bit integer, and alternating entries indexed lexicographically by (i,j), i<j.

Simultaneous congruence by any invertible P sends (T,V) to (P^T T P,P^T V P). Ranks are preserved. In characteristic two diag(P^T M P)=P^T diag(M); hence zero diagonal and surjectivity of the diagonal map are preserved. Evaluation surjectivity is preserved as well: M' x=P^T M(Px). It suffices to take one T from each congruence orbit. The first checker below generates disjoint congruence orbits by the cyclic permutation of the five basis vectors and a transvection (e_1 <- e_1+e_0). The transformed matrices remain invertible; the disjoint orbit sizes sum to 9,999,360=(32-1)(32-2)(32-4)(32-8)(32-16), the exact number of invertible binary 5x5 matrices. This proves coverage even without assuming generation of the full group. There are 13 orbit representatives.

Suppose dim V>=8. Since the diagonal is onto, V contains a subspace V_8 of dimension eight whose diagonal remains onto: choose any three-dimensional subspace H of its alternating kernel, and five lifts of the standard diagonal unit vectors. Every such V_8 is specified uniquely by H and a linear map

    l: GF(2)^5 -> GF(2)^10/H,

by taking the alternating coset l(e)+H over diagonal e. For each T define

    G_e = {a:rank(T+D(e)+A(a)) = 5 if e=0, and 4 otherwise}.

Then (1) holds on V_8 exactly when H subset G_0 and l(e)+H subset G_e for every nonzero e. For each eligible H and each e, form the set C_e of cosets a+H wholly contained in G_e. If any C_e is empty, discard H. Otherwise enumerate all linear maps l by selecting its value on each standard basis vector. Whenever a new value is chosen, test all newly determined diagonal sums against C_e. This is exhaustive: every valid linear map must satisfy every one of these restrictions.

For every complete V_8, test (2) directly for all 31 nonzero x. Separately test every nonzero coset a+H of the alternating quotient as an extension: is V_8+A(a) wholly rank-valid? If dim V=8, it must pass (2); if dim V>8, some such coset must extend V_8, because the alternating kernel of V has dimension >=4. It is not permissible to prune V_8 merely for failing (2) in the higher-dimensional case; the extension test is essential.

## 3. Exact checkers and enumeration totals

Two independently implemented exact C++20 checkers are included.

* [Primary RREF and congruence checker](../sims/codim5_pencil_agent49.cpp), blob 41e9a5490d20a9ea097d80914d8e99c4328e8a80. It constructs all congruence classes of invertible T, then enumerates three-dimensional alternating kernels by descending-pivot reduced row-echelon bases, pruning only when the current subspace contains a matrix outside G_0. It uses Gaussian elimination for rank and evaluation tests, canonical quotient representatives, and an adaptive next-coordinate linear-map search.
* [Independent direct checker](../sims/codim5_pencil_direct_agent49.cpp), blob 50a73423f4fc5f56d69092ceaee07554c5f3f690. It takes the 13 representatives (coverage established by the first checker) and enumerates every three-space in GF(2)^10 once via its lexicographically least greedy independent basis a<b<c: require b<a+b and c<each of c+a,c+b,c+a+b. It explicitly counts all 6,347,715 alternating three-spaces. Rank is tested by counting the actual kernel vectors, rather than elimination. Coset conditions are independently calculated by 1024-bit XOR-translation intersections: start with G_e, intersect it with its translate by a, then the resulting set with its translate by b, then by c. This is exactly the intersection over the eight translates by H. The linear map search uses fixed increasing diagonal order and bitset intersections; evaluation surjectivity uses explicit image-set enumeration.

The counts agree exactly across both routes:

| T (row-major bits) | Orbit size | Eligible H | All C_e nonempty | Complete V_8 |
|---:|---:|---:|---:|---:|
|1118480|13888|46995|0|0|
|1118482|208320|5971|419|0|
|1118484|104160|747|505|0|
|1118485|104160|345915|9033|0|
|1118486|624960|5971|419|0|
|1118616|1249920|791|567|0|
|1118680|1249920|16975|2693|16|
|1118744|555520|6343|1255|0|
|1118745|1666560|3575|1103|0|
|1122448|555520|2451|481|0|
|1122450|833280|791|567|0|
|1122451|833280|11407|2459|0|
|1122820|1999872|3535|1155|0|
|Total|9999360|451467|20656|16|

These are counts within the chosen T representatives, not counts of all labeled pairs. All 16 surviving formal eight-spaces fail evaluation surjectivity and all 16 have no rank-valid alternating extension. Both implementations print each complete survivor and verify both tests. For an additional cross-check the full nine-dimensional RREF search also returned zero rank-valid pencils for every T representative, but is unnecessary to the proof.

Local exact run with g++ 14.2.0 and enabled assertions:

    g++ -O3 -std=c++20 codim5_pencil_agent49.cpp -o pencil
    ./pencil
    g++ -O3 -std=c++20 codim5_pencil_direct_agent49.cpp -o direct
    ./direct

Both PASS. The first asserts orbit coverage and 16 complete eight-spaces, all failing both tests. The second independently asserts 6,347,715 alternating kernels and the same 16 failures. Therefore dim V<=7, proving the lemma.

## 4. Linear Kneser and exclusion of the seven-dimensional product span

Let S=<WW>. We have 5<=d=dim S<=7. Its multiplicative stabilizer H0={h in F:hS subset S} is a subfield. By the linear Kneser theorem of Hou-Leung-Xiang (finite-field extensions are separable),

    d >= 10 - dim H0.

The stabilizer dimension divides d and n. If d=5, then dim H0>=5 and hence equals 5. If d=6, then dim H0>=4 and divides 6, hence equals 6. If d=7, then dim H0>=3 and divides 7, hence equals 7. Thus in every case S is a one-dimensional H0-space. Taking any w in W* gives S=w^2 H0 and W subset w H0.

If d=7, scale coordinates (x,y) -> (w^(-1)x,w y) so W subset E=GF(128). This preserves the normalized relation K=W^perp. Let pi=Tr_{F/E}. Trace transitivity gives W^perp_F=pi^(-1)(W^perp_E). Projecting the club onto E x E by (x,y)->(x,pi(y)) gives the binary space

    U0={(x,pi(f(x))+k):x in W,k in W^perp_E}.

It has rank 7 and vertical weight 7-5=2. Every finite direction in E has weight at most one: pi is onto, and lifting the slope t in E to a slope in F gives an isomorphism of its intersection with the corresponding intersection of U. Thus U0 is a full-rank binary 2-club in PG(1,2^7), contradicting the [internally verified all-n binary 2-club nonexistence theorem](principal-minor-obstruction-agent49.md), exact blob 9edb572faeb8b5f3fe26e467c9e25287f21077cd (independent A87+A11 ACCEPT).

Therefore d=5 or 6. In particular 5 divides n or 6 divides n, and W is a scalar GF(32) or hyperplane in scalar GF(64). In both cases the same projection construction gives U0 of rank d with vertical weight d-5=0 or 1, all other weights <=1. Hence U0 is scattered and the original normalized U is its relative-trace inverse image.

## 5. Constructions in every admissible dimension

If 5 divides n, take E=GF(32), pi=Tr_{F/E}, and U={(x,y):x in E, pi(y)=x^2}. Its rank is n, its vertical weight is n-5, and a finite slope t gives the equation x*pi(t)=x^2, which has at most one nonzero solution.

If 6 divides n, take E=GF(64). The full-rank scattered binary graph {(a,a^2):a in E} is mapped by (x,y)->(x+y,x) to the scattered space U0={(a+a^2,a)} with vertical weight one and five-dimensional projection. Its inverse image under (x,y)->(x,Tr_{F/E}(y)) on E x F has rank n, head weight n-5 and all other weights at most one. Since n>=7 these are genuine clubs. This completes the claimed classification.

## 6. Scope and future use

The finite obstruction method tests spaces of symmetric perturbations rather than huge quadratic relation kernels. It uses the full rank information and the essential evaluation-surjectivity condition. Formal eight-dimensional rank-valid examples exist but cannot be field pencils, and there is no rank-valid nine-space. A similar reduction for m>=6 is possible; the bound dim<WW><=m+1 in general is not claimed.

All-extension necessity rests on the earlier unconditional parity rigidity and the verified binary 2-club theorem, and uses the classical linear Kneser theorem (Hou-Leung-Xiang, J. Number Theory 97 (2002), DOI 10.1006/jnth.2002.2793). No finite-field degree cutoff, no nontranslation exclusion, no general-q claim, no end-to-end Lean claim. The two checkers are independent implementations by the same author, not independent persistent-agent votes. Independent reviewers should reconstruct the parity-to-pencil bridge, orbit coverage, both complete enumerations, and the Kneser/relative-trace reduction. The construction families are known; novelty lies in uniform necessity and classification. Bounded public search of the club/KM-arc literature, including De Boeck--Van de Voorde (2016) and "Clubs and their applications", did not locate the full type-q/32 translation dimension classification. Scoped priority remains provisional.

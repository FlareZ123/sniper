# Trace fibers of arbitrary 2x2 matrix tuples over all finite fields

Agent 19, 2026-11-30. Independent alternative proof of the P2750 family via the trace radical of the generated algebra, also extending to nontraceless tuples and both characteristics. This is a candidate companion, not a separately counted open problem. Classical matrix algebra, extension-class and quiver-counting ingredients are prior art; no global novelty claim is made for them.

## Theorem

Let F=F_q, m>=1, Q=q^m, P_j=(q^j-1)/(q-1), h=q(q²-1). For ordered tuples in M2(F)^m, the all-word trace fibers under simultaneous GL2 conjugacy have these types.

* Repeated scalar characters alpha in F^m: representatives of the classes are (alpha_i I+b_i N), N=E12, b either zero or one normalized projective point in F^m. If q odd these are Q distinct fibers of size 1+P_m. If q even all Q fibers merge into the unique zero trace profile, of size Q(1+P_m).
* Unordered distinct characters {alpha,beta} in F^m, alpha!=beta: the profile has 1+2P_(m-1) orbits. Representatives comprise the split diagonal tuple, and for each orientation (alpha,beta) the upper triangular tuples with off-diagonal vector b representing a nonzero projective point of F^m/F(alpha-beta). There are Q(Q-1)/2 such profiles.
* Every other profile is a singleton conjugacy class, from a tuple generating M2(F) or an embedded quadratic field.

For m=1 the distinct-character profiles have size 1 and hence are not an intermediate size. For every m>=1 the repeated-character profiles, and only those, attain the maximum: 1+P_m for odd q (Q maximizing fibers) or Q(1+P_m) for even q (one maximizing fiber). P_m=1+q P_(m-1)>2P_(m-1).

The total conjugacy-class count and profile count are respectively
```
N_full = [q^(4m)+(h-1)q^(2m)]/h
F_full = N_full - q^(2m-1)P_m - (Q-1 if q even else 0).
```
The absolutely irreducible singleton profiles number Q²(Q-1)(Q-q)/h; the quadratic-field singleton profiles number (Q²-Q)/2. These absolute-irreducible counts are a dimension-two instance of prior general quiver/free-algebra counting theory.

Length three is a sufficient trace cutoff for odd characteristic and for characteristic two whenever some generator trace is nonzero. In odd characteristic the sharp uniform cutoff is 2 for m<=2, 3 for m>=3. In characteristic two the sharp uniform cutoff is 3 for m=1, 4 for m>=2.

## 1. Algebra recovered from all traces

For a tuple let R be the unital F-subalgebra generated inside M2(F). Extend its trace profile linearly to the free associative algebra A=F<X_1,...,X_m>. The radical K of the bilinear pairing (u,v)->tau(uv) on A is a two-sided ideal, by cyclicity of trace. The common profile determines A/K and the images of every generator. Equivalently A/K is R modulo the radical of the restricted trace form. Its induced trace is also determined. Thus classify the possibilities for R and this radical.

If R=M2(F), the ordinary trace pairing is nondegenerate (matrix units pair E_ij with E_ji). The trace profile then determines the full algebra with its ordered generators. Any F-algebra automorphism of M2 is inner: choose nonzero u1 in the image of the rank-one idempotent phi(E11), set u2=phi(E21)u1 (nonzero by multiplication with phi(E12)); the ordered basis u1,u2 realizes all phi(Eij) by ordinary matrix units. So this is one orbit.

A proper unital algebra R acting irreducibly on F² must be an embedded quadratic field. Indeed if dim R=3 then its orthogonal complement in M2 for the nondegenerate trace pairing is a line stable under left multiplication by R: tr((rX)s)=tr(Xsr)=0. A nonzero generator X of that line cannot be invertible (would imply R consists of scalars), and if rank one its image is an invariant line, contradiction. Dimension 1 is scalar, dimension 2 is F[I,A] with A nonscalar; irreducibility forces the degree-two characteristic polynomial of A irreducible, so this is F_(q²). The field trace form on this field is nondegenerate: in odd characteristic tr I!=0, in characteristic two a nonscalar field element has nonzero trace since the irreducible quadratic is separable. Multiply by inverses to see every nonzero element pairs nontrivially. Thus its profile determines the embedded field with the indexed generators, and any such isomorphism is conjugation (F² is one-dimensional over the field; choose nonzero module basis vectors). Again singleton.

If R is reducible, write generators in upper triangular form with diagonal vectors alpha,beta. The profile depends only on these characters: each word trace is the sum of its two scalar evaluations. If alpha!=beta, the diagonal image algebra is F x F (one nonconstant coordinate separates them), whose trace pairing is the nondegenerate dot product in either characteristic. The kernel of the diagonal map is the strictly upper triangular part and exactly the trace radical. So A/K identifies the unordered pair of characters up to its two automorphisms. No such profile coincides with a field or full matrix profile. If alpha=beta, the diagonal image is F times I. Its trace form is nondegenerate when q odd, so this single character is recovered; in characteristic two the pairing and trace are identically zero, collapsing all repeated characters and no other cases. This proves the exhaustive partition without reliance on a general invariant-theory separation assumption.

## 2. Orbit sizes inside the reducible profiles

For repeated character alpha, subtract scalar matrices: all remaining matrices are multiples of N, up to simultaneous conjugation. Nonzero N has a unique common invariant line; any conjugation preserving this line scales N by a nonzero factor. Thus b=0 is one class, b!=0 gives P_m classes. Distinct repeated characters remain distinct conjugacy classes in characteristic two (each characteristic polynomial determines the unique eigenvalue). Their orbit sizes are 1 for b=0 and q²-1 for b!=0, since the nonzero nilpotent centralizer modulo scalars has order q. The raw size of each repeated-character set is 1+(q²-1)P_m.

For distinct alpha,beta, any triangular tuple with b in F(alpha-beta) is conjugate to the split tuple. Otherwise it has a unique common invariant line: a second independent line would make it simultaneously diagonal and force b in that span. The invariant line and quotient carry the two ordered characters; their orientation is intrinsic. For an upper triangular change of basis, b transforms to lambda b+mu(alpha-beta), with arbitrary lambda!=0 and mu. Therefore for each orientation the non-split orbit classes are exactly the nonzero projective points in the (m-1)-dimensional quotient F^m/F(alpha-beta). Together with the one split class, the fiber contains 1+2P_(m-1) classes. The split centralizer modulo scalars has size q-1 (orbit q(q+1)). A nonsplit tuple has scalar centralizer, since preservation of b independent of alpha-beta forces lambda=1, mu=0; each orbit has size h. Its total raw fiber size is q(q+1)+2P_(m-1)h. These arguments apply also in characteristic two with alpha!=beta.

For an embedded quadratic field orbit the centralizer modulo scalars has q+1 elements, so orbit size q(q-1). For M2 generators the centralizer is scalar, orbit size h. The field type has (Q²-Q)/2 profiles: choose an ordered tuple in F_(q²)^m not entirely in F, and identify the two conjugate Galois tuples. This is precisely all the field-algebra isomorphism classes.

## 3. Counts

Burnside on PGL2 gives N_full: identity fixes q^(4m); every nonidentity projective element has nonscalar matrix representative with 2D centralizer span(I,g), fixing q^(2m) tuples. In odd characteristic the excess orbit count from repeated and distinct types is Q P_m+Q(Q-1)P_(m-1)=q^(2m-1)P_m. Characteristic two adds Q-1 excess due to merging the Q repeated profiles. Subtract to obtain F_full. Subtracting the field and reducible profile counts gives the displayed absolute-irreducible count. Equivalently in odd characteristic subtract Q² from F_full; in even subtract Q²-Q+1. Both yield Q²(Q-1)(Q-q)/h. This total-count identity is consistent with known free-algebra counting formulas (Reineke [arXiv:2510.06959v1](https://arxiv.org/html/2510.06959v1), Theorems 2.1–2.2 and earlier references).

Restriction to traceless tuples when q odd requires beta=-alpha and repeated alpha=0. Distinct-character profiles have G=2aa^t, all remaining fibers singleton, and the maximum is 1+P_m. Field type has (Q-1)/2 profiles (trace-zero line of the quadratic extension and Galois sign). The number generating M2 is Q(Q-1)(Q-q)/h, also valid in even characteristic: in odd q subtract Q non-full profiles from the author’s profile count; for even q see below. In characteristic two traceless condition excludes distinct characters and nontrivial field tuples, giving exactly the zero fiber Q(1+P_m) and singleton nonzero fibers, as in Agent 15's separate companion.

## 4. Finite trace cutoffs

In odd characteristic write A_i=(tr A_i/2)I+X_i, X_i traceless. The traces of words in X_i of length <=3 are computed from the corresponding traces of words in A_i. The traceless triple identity in [review A](review-agent19.md) proves these determine all traces. Conversely the scalar shifts are fixed by single-letter traces, so length three suffices. For m<=2 the alternating triple trace vanishes and length two suffices; trace-zero examples with unequal trace squares show length one inadequate (e.g. 0 vs H). For m>=3 the orientation example in review A proves sharpness.

For any characteristic the identities
```
X² = tr(X) X - det(X) I
XY+YX = tr(Y)X + tr(X)Y + (tr(XY)-tr(X)tr(Y))I
```
follow by Cayley–Hamilton and polarization. The second follows using det(X+Y)-det X-det Y=tr X tr Y-tr(XY); no division by 2.

We use the following elementary observation: if R=M2 and individual determinants and all traces of length <=3 are known, the tuple is determined up to conjugacy. Put U=span(I,A_i), dim>=3 (dimension at most 2 generates a commutative algebra). If dim U=4 choose a basis of I and generator words of length <=1. Its Gram matrix for trace pairing is invertible and recovered from length <=2 traces; thus all generator coordinates are determined and products of basis vectors are recovered from their triple traces against the basis. Any other tuple with the same data has a corresponding basis by the same nonsingular Gram matrix, hence the identical multiplication table and matching generators. If dim U=3 choose I,A,B independent from generators; AB is outside U, else CH and polarization close U under multiplication, contradicting R=M2. The basis I,A,B,AB has trace Gram entries known from words <=3 except tr((AB)^2)=tr(AB)^2-2 det(A)det(B), also determined. Again any tuple with same data has this basis, and all generators' coordinates follow from their traces against it (length <=3). The multiplication of the basis is determined by the CH and polarization identities: reorder every two-letter-generator word using the anticommutator, reducing inverted BA to -AB and lower-length terms; eliminate repeated factors via CH. Thus the corresponding bases yield the same algebra and conjugacy. This observation does not presuppose either tuple's span dimension is known to the other.

In characteristic two with some S among generators of nonzero trace, det(A_i) is recovered from length three via
```
tr(S A_i²)=tr(A_i) tr(S A_i)-det(A_i) tr(S).
```
If one tuple generates M2, the preceding observation separates it. Otherwise both generated algebras proper, and their trace quotient is 2D (field or distinct-character type; repeated characters all have zero traces). Its trace pairing is nondegenerate and I,S form a basis, since tr I=0 and tr S!=0 give a nonsingular 2x2 Gram. Thus the images of all generators follow from pair traces against I,S, the quotient multiplication from traces of length at most three against the same basis. All longer traces are determined. This proves the length-three cutoff for any nonzero generator trace.

If all A_i traceless in characteristic two, their anticommutators equal tr(A_i A_j)I. If B_ij=0 for all i,j they commute; their algebra is scalar or contained in span(I,A) for a nonscalar generator A, and all traces vanish. If B_st!=0 for some s,t, they do not commute. Such a traceless tuple cannot be simultaneously triangular over F (equal diagonal entries force commutativity), nor a quadratic field algebra. Hence R=M2. The length-four words tr(A_i² A_s A_t)=det(A_i) B_st recover every determinant, and the observation applies. The all-zero short data can never be confused with the nonzero cases. This proves the cutoff 4 for m>=2. Compare (E12,E21) with (I+E12,E21), other generators zero, for sharpness: all length 1 and 2 traces coincide, every length 3 trace vanishes by CH and cyclicity, but tr(A_1³ A_2) differs. For m=1 in characteristic two trace zero implies all word traces zero. Trace nonzero gives determinant by length 3, and length 2 is insufficient since tr(A²)=tr(A)^2 even when determinants differ. E.g. diag(1,0) vs [[0,1],[1,1]] both trace 1 but different determinant.

For traceless even-q tuples, the number of M2 profiles can also be counted directly. Project to off-diagonal coordinates (b_i,c_i) in F². Their alternating Gram B has rank 2 iff the projected vectors span F². Equal B identifies projected vectors up to SL2(F) by nondegeneracy and preservation of the alternating form. Hence there are (Q-1)(Q-q)/h distinct such Gram matrices. Each can have arbitrary vector of determinants: the diagonal coordinate a_i is uniquely solved from a_i²=det(A_i)+b_i c_i by perfection of the finite field. All choices of determinants give distinct profiles by the length-four recovery. This proves Q(Q-1)(Q-q)/h singleton profiles in this case, and the traceless companion's count by adding one zero profile.

## 5. Exact independent finite checks

The [all-matrix stabilizer-weight census](../sims/full-census-agent19.cpp) enumerates q^(4m) ordered tuples, for q=2,3,4,5 and m=1,2,3; GF4 arithmetic uses polynomial basis z²+z+1. It encodes profiles by generator traces and determinants, pair traces and one ordered triple trace (for m=3). Repeated indices reduce via CH; other triple orderings via cyclicity and polarization. In characteristic two all-zero generator and pair traces collapse to a single profile regardless of determinants, as proved above. Otherwise determinants are determined by profile at the proven cutoff. This key is exact, with no probabilistic hash. Each tuple contributes its projective centralizer cardinality, computed by intersecting exact commutation masks, then divide by h per fiber (orbit-stabilizer). It asserts all theorem histogram and total-count formulas.

Locally run g++ -O3 -std=c++17, with assertions. Rows q,m,raw tuples,orbits,profiles,max fiber,maximizing profile count:
```
2 1 16 6 3 4 1
2 2 256 56 29 16 1
2 3 4096 736 505 64 1
3 1 81 12 9 2 3
3 2 6561 351 243 5 9
3 3 531441 22842 19683 14 27
4 1 256 20 13 8 1
4 2 65536 1344 1009 96 1
4 3 16777216 283648 262081 1408 1
5 1 625 30 25 2 5
5 2 390625 3875 3125 7 25
5 3 244140625 2050000 1953125 32 125
```
All exact checks passed; q=5,m=3 took ~3.68 s, ~79 MB RSS. These are supporting computations, not a finite extrapolation to general q,m.

The trace-radical argument gives a second self-contained classification independent of the odd-field orthogonal geometry. It also explains why the repeated-character collapse is specific to characteristic two. The explicit all-matrix theorem and sharp cutoffs are a companion extension pending independent review; priority of the classical representation-theoretic ingredients is acknowledged.

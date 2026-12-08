# Complete reducible-pencil exclusion for balanced ternary width-six AU

Agent 54, 2026-12-08, #4159. Author-level computer-assisted partial theorem; independent review and external novelty adjudication pending. No new original problem count.

**Theorem.** Conditional on the pinned invariant-quotient and split-pencil theorems below, a balanced ternary rank-three almost-uniform q-matroid on F3^6 with one exceptional three-space cannot have an additive width-six representation for which either normalized shortened pencil admits a nonzero proper common invariant subspace. The irreducible-pencil case is still open; this is not a solution of the broad source question.

Dependencies: Agent 64's [invariant-quotient obstruction](ternary-invariant-quotient-agent64.md), blob 558c74418d387263f83981a325adec5fd2f7ddf5; [split-pencil theorem and cross-lift monomial rigidity](ternary-split-pencil-agent64.md), blob 502b6845efd2201a37a31c15c771517ddb98de5a; Agent 54's [Fourier obstruction](ternary-nonsplit-fourier-agent54.md), blob feb8c06cc20c18b2c652c1d898951d1aeea93b5c, executable AUTernaryFourier54.cpp blob e30e69026a8b935a8ba1b1be6b3336bab4c9498b. In particular the dependency chain includes the earlier shared-field and invariant-quotient exclusions; these are not independently reviewed here.

## 1. Noncommon diagonal pairs collapse to one nonsplit orbit

In the notation of the Fourier manuscript, all nonsplit pairs have field diagonal blocks, and exactly thirteen noncommon diagonal pairs have a three-dimensional extension quotient modulo joint shear. The other nonsplit possibility is the common-field diagonal pair. The zero class splits and is excluded.

For the thirteen pairs the W diagonal representative is index 3 of the prior executable (P,Q encodings 2475,14506); its opposite C ranges over thirteen indices. Right-normalize U by U_a^(-1), independently of W, with new parameter t indexed by at, a nonzero in H=F27. Its diagonal transforms as C_t -> C_(at) C_a^(-1); this preserves the entire complementary graph multiset and normalizes its quotient again. Direct enumeration from index 3 gives precisely all thirteen indices, so we may fix C equal to W's diagonal representative.

In ordinary dual coordinates, scalar changes of the invariant and quotient coordinates by S=m_alpha^T and T=m_beta, respectively, fix the diagonal pencils. They act by

    E_t -> S E_t T^(-1),
    G_t -> T^(-T) G_t S^T.

The joint shear subspace is preserved (X transforms as S X T^(-1)). The code reduces all 26^2 scalar transforms of the first nonzero phase-quotient basis vector modulo the shear and verifies they lie in the same three-dimensional nullspace quotient, with 26 distinct nonzero values. Thus all nonzero extension classes form one orbit. A single representative, computed from the exact phase nullspace, covers the noncommon residual. This is a genuine orbit reduction under actual code equivalences, not an assumption of equality of local rank masks.

## 2. Analytic common-field diagonal reduction

The common pair is index 0, with both restrictions equal to transposed multiplication and both quotients to multiplication. By using trace-dual coordinates on the two field blocks, both pencils have the diagonal pair (m_t,m_t), with arbitrary additive off-diagonal terms E_t and G_t. Write the uniquely determined rational bilinear map as

    E_t(h) = sum_{i,j=0..2} c_ij t^(3^i) h^(3^j),  sum_i c_ij=0,

where the latter identity follows from E_1=0. Uniqueness follows twice from the degree-nine root bound for linearized polynomials on H. The graph direction space D_h is now the same scalar-map space for all h. Modulo scalar maps, the graph offset F_h(y)=E_(y/h)h has the two non-scalar linearized coefficients

    ( sum_j c_1j h^(3^j-3), sum_j c_2j h^(3^j-9) ).

With z=h^2, the projective h directions correspond bijectively to the order-13 square subgroup Z of H*. The constant coefficients are c_11,c_22. For the opposite pencil the graph map is negated trace-adjoint, which sends the two non-scalar coefficients (v1,v2) to (-v2^3,-v1^9). Equality of graph multisets, mod scalar maps, is equality of these offset multisets over Z. Summing all thirteen offsets shows their constants agree: sums of nontrivial powers on Z vanish and 13=1 in H. A joint shear by the two non-scalar terms of an arbitrary additive map X shifts W offsets and the negated adjoint U offsets by exactly the same constants. Remove the common constant pair. This gauge is compatible with E_1=G_1=0.

The equality is now precisely the equality of multisets of the forms

    f(z)=(a z^12 + b z^3, c z^9 + d z^10),
    g(z)=(A z + B z^4, C z + D z^4),  z in Z.

For g this uses the adjoint powers: (-4)*3=1, (-3)*3=4, (-1)*9=4, 3*9=1 modulo 13. The powers 0,...,12 are independent as functions Z->H by the degree bound.

If both coordinates of f vanish, both extension pencils vanish in the gauge and split. If exactly one coordinate is nonzero, equality forces the same coordinate of g to vanish. Interchanging U,W (taking the dual representation) swaps the two non-scalar coefficient positions after trace adjoint. Hence it suffices to treat the first-coordinate case. Then there are coefficients a,b,c,d, not both a,b zero, with

    E_t(h)=(t^3-t)(a h+b h^9),
    G_t(h)=(t^9-t)(c h+d h^3),

and the exact matching condition is equality of the binomial multisets

    { b z + a z^4 : z in Z }
    = { -c^3 z - d^3 z^4 : z in Z }.

Here z -> z^3 reindexes the first f coordinate. Exhaustive sorting of the 728 nonzero binomial coefficient pairs produces 41 distinct multisets and 14,534 ordered matching extension quadruples.

It remains to justify the stronger two-coordinate classification. If both f coordinates are nonzero then their disjoint exponent supports imply that their values span H^2, so the 2x2 coefficient matrix of g is invertible. Applying its inverse to f gives two independent H-linear combinations u,v with u(z) in Z and v(z)=u(z)^4. Write

    u(z)=u0 z^12 + u1 z^3 + u2 z^9 + u3 z^10.

As u^4=u^3 u, expand modulo z^13-1. The coefficient at exponent 1 is u3^4, hence u3=0 since v has no such exponent. At exponents 4,8,6 respectively the remaining coefficients are u2^3 u1, u1^3 u0, u0^3 u2. They must vanish. Thus exactly one of u0,u1,u2 is nonzero (u is never zero). If only u1 is nonzero, f's first coordinate has no z^12 term (its coefficient in u arises from a nonzero multiple of that coordinate), yet u^4 is a nonzero z^12 term. Impossible. If only u2 is nonzero, f's second coordinate has no z^10 term, yet u^4 has a nonzero z^10 term. Therefore only u0 is nonzero. Its fourth power has exponent 9. The independence of the two combinations forces f=(a z^12,c z^9) with a,c nonzero, and hence the W extension is H-linear in h.

Reindex by z -> z^(-1), giving f=(a z,c z^4). Equality forces g2/c=(g1/a)^4 and g1/a in Z. Expanding (A z+B z^4)^4, the term at exponent 3 is B^4, so B=0; then C=0 and D/c=(A/a)^4. Thus both extensions are H-linear in h:

    E_t(h)=[a(t^3-t)+b(t^9-t)]h,
    G_t(h)=[c(t^3-t)+d(t^9-t)]h,

where a,b nonzero and for some z in Z,

    -d^3=a z,  -c^9=b z^4.

There are exactly 26^2*13=8,788 matching quadruples in this type.

## 3. Exact common-field extension orbits

Right-normalizing either pencil by its element indexed by lambda changes the coefficient of (t^(3^i)-t) h^(3^j) to its product with lambda^(3^i-3^j). This follows by explicit multiplication of the upper triangular blocks. Changing primal field coordinates by alpha on L and beta on H changes the coefficient of E by alpha beta^(-3^j), and of G by beta^(-1) alpha^(3^j); the dual changes are trace-adjoint inverse. Simultaneous Frobenius on both blocks and reindexing t cubes every coefficient. These operations preserve the common diagonal pair and its gauge-fixed form.

The code enumerates the complete matching quadruple sets just derived, and takes orbits under the two independent right-normalizations, the two independent block scalars, and simultaneous Frobenius, using a generator theta of H*. Every orbit edge is verified to preserve the matching set. Field encoding is a+3b+9c in H=F3[theta]/(theta^3-theta-2). Exact orbit representatives and sizes:

    type 1 (one non-scalar coordinate)
    (0,1,0,2)   338
    (0,1,2,0)   338
    (1,0,0,2)   338
    (1,0,2,0)   338
    (1,1,2,2)  4394
    (1,2,1,2)  4394
    (1,2,2,1)  4394

    type 2 (both non-scalar coordinates)
    (1,1,2,2)  4394
    (1,2,1,2)  4394

In total the nine representatives cover every nonzero common-field extension pair consistent with support equality (the other one-coordinate orientation by duality). With the noncommon orbit, ten nonsplit cases remain.

## 4. Affine-slice obstruction with arbitrary additive lifts

The following new local test works for triangular pencils with all four diagonal field algebras. Use the normal form

    u, v, A u+B v, w, P w+C u+D v, Q w+E u+F v.

Use H coordinates on L and H=V/L, so the pencil operators A,B,P,Q are upper triangular with scalar diagonal entries and rational-linear cross blocks. These coordinates exist for the aligned field cases; for the noncommon case the code obtains them from the trace Gram matrix, converting the L coordinates by T^(-1) with T_ij=Tr(e_i e_j), and the H coordinates unchanged.

Use only the ground relation u=0, so v=(s,h) and top row span S_(s,h) is spanned over F3 by

    (s,h), (b_L s+B_cross(h), b_H h).

This is a two-space for every h nonzero. For the bottom pair lift (D v,F v) define the shift subspace

    Jspace_(s,h) = { (y-Px,z-Qx) : x,y,z in S_(s,h) }.

Its projection to the two quotient coordinates H^2 is bijective. Indeed the shift triple is parametrized by six rational coefficients. If its lower pair vanishes, then the lower component of x and both p_H and q_H multiples of it lie in the same two-dimensional lower projection of S. Since (1,p_H,q_H) is a rational basis of H, x's lower component must vanish, and hence all three shifts vanish. Dimension six gives bijectivity.

Normalize the two upper pair coordinates by any invertible H-linear map R_L (the code uses the same formula as R_H below). Then Jspace_(s,h) is the graph of a unique rational-linear map of the lower pair l to the normalized upper pair. For fixed h, its value has the form

    s J(l)+K(l),

with J,K rational-linear. To see this explicitly, enumerate the 9 choices for each of x,y,z, using coefficients in the displayed top span. The lower pair depends only on h and those coefficients, while the upper pair consists of terms linear in s with fixed field scalars, and terms independent of s from B_cross(h), P_cross and Q_cross. The code constructs J,K by exactly these 729 shift triples, and checks distinct lower pairs.

The rank-three condition forbids the lift pair from belonging to Jspace_(s,h)+F_r for every rational projective bottom direction r, where

    F_r={ ((r1 I-r0 P)z,(r2 I-r0 Q)z) : z in V }.

This is exact: membership is equivalent to choosing a bottom shortening parameter so that the bottom three rows have rank at most one modulo the top row span, yielding a word of rank at most three with nonzero top rows. This contradicts the AU shortening property. Quotient by the shift graph via normalized upper pair minus s J(lower)-K(lower). Let Good_s be the complement of the union of the images of F_r in this six-dimensional quotient. Construct it by enumerating each of thirteen r and all 729 vectors z, and doing so for every s in H.

By the cross-lift rigidity in the split-pencil manuscript, which explicitly applies even to nonsplit pencils, the lower part X(s) of (D(s,0),F(s,0)) is a monomial pair in normalized coordinates. The H-linear normalization R_H takes each forbidden direction to a nonsquare-slope H-line; explicitly use rows (1,c),-(1,c^3) with c^3=(-p_H-(-p_H)^3)/((-q_H)^3+q_H). Its invertibility follows from rational independence of 1,p_H,q_H. On the fixed top kernel the allowed monomial shapes are exactly covered by

    R_H X(s) = (a s^(3^j), b s^(3^k)),
    a,b nonzero, chi(a)=chi(b), j,k in {0,1,2}.

There are 26*13*9=3,042 such choices. The possible swap of source coordinates is already covered by these independent exponents and coefficients on the one kernel. No constraint of H-linearity is put on the other lifts.

For fixed h, write the lower lift at (s,h) as X(s)+Y(h), and normalized upper lift as H0(s)+Z0(h); additivity suffices. After quotienting by the shift graph, its value is

    H0(s)+Z0(h)-s J(X(s)+Y(h))-K(X(s)+Y(h))
    = D0(s)+Z-s J(X(s)),

where D0(s)=H0(s)-s J(Y(h))-K(X(s)) is an arbitrary rational-linear map H->H^2, and Z=Z0(h)-K(Y(h)) an arbitrary constant. Thus a necessary condition, relaxing unknown other lift values completely, is

    Z in Good_0,  D0(s)+Z-q(s) in Good_s for all s in H,
    q(s)=s J(X(s)).

For a fixed monomial pair, q is even in s because both X and J are rational-linear. For each of thirteen projective directions choose its canonical nonzero representative s. The necessary and sufficient domain for D0(s) in the two tests at s,-s is

    { d : Z-q(s)+d in Good_s and Z-q(s)-d in Good_(-s) }.

The executable loops through every Z in Good_0, constructs the domains by bitsets, and chooses independent input basis a,b,c greedily by domain size. It enumerates all possible D0(a),D0(b) and tests the two remaining projective directions in their span; then all D0(c) and the other eight directions c+i a+j b. Because a,b,c is a rational basis, this is exhaustive for all additive D0. No linearity assumption beyond rational additivity and no probabilistic rejection is used.

For multiple nonzero h we may independently relax D0 and Z; the monomial cross-lift X(s) must be the same. Therefore an empty intersection of surviving monomial shapes gives a contradiction for all actual lifts.

## 5. Exact output and reproducibility

[Standalone extension of the Fourier executable](../sims/AUTernaryNonsplit54.cpp), blob e73835b5af071e8380fa19a8bae54993472686f1, gives the following local output. The tested counts are the actual (X,Z) pairs visited (early exit on a feasible X); nodes count feasible two-basis-image prefixes, not all attempted assignments.

    noncommon, h=1:  Good_0=156  3042 -> 78  tested 467286  nodes 874052
    noncommon, h=3:  Good_0=156    78 ->  0  tested  12168  nodes  22470

    common type 1, h=1, in orbit order of section 3:
    Good_0  tested  nodes     survivors
    158     480636  823580    0
    158     480636  823580    0
    148     450216  462360    0
    148     450216  462360    0
    172     523224 1490000    0
    150     456300  478908    0
    160     486720  895830    0

    common type 2, h=1:
    152     462384  577106    0
    140     425880  235496    0

All ten nonsplit orbit representatives fail. Together with the prior split theorem and Fourier diagonal/phase reduction, this exhausts every reducible case. The finite code requires standard C++17 with GNU libstdc++ bitset iteration; assertions enabled.

    g++ -O3 -std=c++17 sims/AUTernaryFourier54.cpp -o /tmp/fourier54
    /tmp/fourier54
    g++ -O3 -std=c++17 sims/AUTernaryNonsplit54.cpp -o /tmp/nonsplit54
    /tmp/nonsplit54
    lean sims/AUTernaryNonsplit54.lean

The second executable includes the first file by relative path; it directly regenerates the noncommon orbit, common binomial histograms and both common orbit sets. It can separately run the noncommon or common case with that argument. Local replay passed all cases, with noncommon ~4s and common ~30s. The [Lean arithmetic core](../sims/AUTernaryNonsplit54.lean), blob 61f2268d69a3f12c7fbfda16a1e1b8419011803d, passed five audited declarations (standard propext, Quot.sound, Classical.choice or axiom-free), including the exact exponent table, noncancellation multiplicity obstruction, all thirteen basis directions and the affine absorption identity. No sorry or native_decide. The large C++ search, field classification and analytic geometric bridge are not fully kernel formalized.

**Remaining obligation:** the irreducible complementary-pencil case, where both normalized 3D nonsingular pencils on F3^6 lack a common invariant 3-space. No claim is made about it. Independent reviewers should reconstruct both the Fourier support classification and the nonsplit theorem with their pinned prerequisites. The broader original is not resolved and no count increment is justified.

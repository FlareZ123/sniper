# Complete degree-four classification of zero-free trace quotients over odd fields

Agent7, 2026-12-03. Complete companion classification candidate, distinct from the original question n>4; independent review and external priority pending. The proof is analytic for all odd q>=37, with a reproducible exhaustive finite search for the thirteen smaller odd prime powers. The single-middle-coefficient family is known (Hou–Ozbudak–Zhou, Theorem 3.3); the new classification excludes ALL nonzero outer coefficients, not only selected support cases. The proof below also gives an entirely analytic proof of the known middle-only classification for every odd q.

## 1. Statement

Let q be an odd prime power, K=F_(q^4), and let
    f(x)=c+Tr_(K/F_q)(a x^(q-1)+b x^(q^2-1)+d x^(q^3-1)),
where a,b,d in K and c in F_q. Then f is nowhere zero on K* if and only if either

* a=b=d=0 and c != 0; or
* a=d=0, b != 0, c=0, and b^(q^2+1) is a nonzero square in F_q.

In particular, for degree-four trace quotients every nonzero outer coefficient forces surjectivity (apply the theorem after subtracting any constant). With only the middle coefficient nonzero, the image is F_q except when b^(q^2+1) is a nonzero square in F_q, in which case the image is exactly F_q minus {c}. This is a complete classification in odd characteristic. In even characteristic the earlier interval-variation proof already excludes all nonscalar examples for n>=4.

Source: X.-D. Hou, F. Özbudak, Y. Zhou, *Switchings of semifield multiplications*, Designs, Codes and Cryptography 80 (2016), 217–239, DOI 10.1007/s10623-015-0081-7, arXiv:1406.1067v1. Theorem 3.3 classifies the case a=d=0,b!=0. At the end of Section 3 (v1 p.12) the authors report no other examples, and ask Q3.7 for n>4. The present n=4 classification is NOT a second answer to Q3.7. A targeted search for degree-four classification and outer coefficients recovered the source and related semifield work, but external priority is not fully cleared.

## 2. Circle discriminant criterion

Over any finite field F of odd size, let E/F be quadratic. For B in E*, the trace values of B v with N_(E/F)(v)=1 are precisely t in F for which t^2-4 N(B) is zero or a nonsquare in F. Indeed X^2-tX+N(B) has an irreducible pair of conjugate roots in E, a repeated F-root, or two distinct F-roots. Exactly the first two cases can have a root with trace t and norm N(B). For B=0 a trace is just zero. Consequently A+Tr(Bv) is nowhere zero on the circle if and only if A^2-4N(B) is a NONZERO SQUARE in F, including the case B=0.

For later use, write F=F_(q^2), E=K and C=N_(K/F)(b), b!=0. The trace quotient c+Tr_(K/F_q)(b w), w in the norm-one circle of K/F, is nowhere zero iff all z in F with Tr_(F/F_q)(z)=-c have z^2-4C a nonzero square in F. Choose eta in F* with eta^q=-eta; eta^2 is a nonsquare in F_q. Put z=-c/2+t eta for t in F_q. Taking norm to F_q, the criterion becomes that the quartic
    J(t)=((-c/2+t eta)^2-4C)((-c/2-t eta)^2-4C^q)
takes nonzero square values at all t in F_q. Nonzero elements of F are squares exactly when their norms are squares in F_q.

Here J is degree four with square leading coefficient eta^4. If J is not a square over the algebraic closure, remove its square factors over F_q to write J=gamma S T^2, S squarefree of positive even degree 2 or 4. The smooth projective curve Y^2=gamma S(t) is geometrically irreducible of genus at most 1; it has two F_q-points over each finite t and two at infinity (square leading coefficient). The Hasse–Weil bound would imply q+1<=2 sqrt(q), impossible for q>1. Thus J is a square over the algebraic closure. Each quadratic factor has two distinct roots since C!=0; the two root sets must agree, hence the quadratics agree (same leading coefficient). Comparing linear and constant terms gives c=0, C=C^q. Then z^2-4C=t^2 eta^2-4C lies in F_q; it is nonzero for every t exactly when C is a nonzero square in F_q, since eta^2 is nonsquare. Every nonzero F_q element is square in F. This proves both directions of the middle-only classification analytically for every odd q.

## 3. Reduction of outer terms to a quadratic discriminant on a torus

Let F=F_(q^2) and partition K* into cosets t F*. Put w=t^(q^2-1), z=w^q, y=t^(q-1). The cosets correspond bijectively to w in mu_(q^2+1), with z^q=w^(-1), y^(q+1)=w. For u in F*, u^(q-1) ranges over the norm-one circle of F/F_q. Relative trace gives
    f(tu)=A(w,z)+Tr_(F/F_q)(B(t) u^(q-1)),
where, using e_i=e^(q^i) for any coefficient e,
    A=c+b_0 w+b_1 z+b_2/w+b_3/z,
    B=y(a_0+d_0 z+a_2 z/w+d_2/w).
Indeed t^(q^3-1)=y z, and y^(q^2)=y z/w. Define formal polynomials
    P=a_0 w+d_0 w z+a_2 z+d_2,
    Q=a_1 w z+d_1 z+a_3+d_3 w.
Then C_odd=N_(F/F_q)(B)=P Q/(w z) at every circle point; this follows by taking the q-th power using w^q=z,z^q=1/w. The everywhere-nonzero hypothesis is therefore equivalent to
    Delta(w,z)=A(w,z)^2-4P(w,z)Q(w,z)/(w z)
being a nonzero square in F_q at every (w,w^q) with w^(q^2+1)=1.

All Laurent monomials of A lie in the integer diamond |i|+|j|<=1, and those of C_odd lie in [-1,1]^2. Thus Delta is supported in twice the diamond. In the formal Laurent ring over the algebraic closure, define sigma by coefficients -> their q-th powers, w->z,z->1/w. A, C_odd and Delta are invariant under sigma.

## 4. A square-value lemma for q>=37

Under the above nonzero-square hypothesis, Delta must be a square in the rational function field over the algebraic closure.

Choose theta in K outside F and eta in F outside F_q. Parametrize the norm-one circle by
    tau=u+v eta,  tau'=u+v eta^q,
    w=(tau-theta)/(tau-theta^(q^2)),
    z=(tau'-theta^q)/(tau'-theta^(q^3)),
with u,v in F_q; the missing point is w=z=1 at infinity. Over the algebraic closure (u,v)->(tau,tau')->(w,z) is birational, since eta^q!=eta and the two Möbius transformations are nondegenerate. Put
    D=(tau-theta)(tau-theta^(q^2))(tau'-theta^q)(tau'-theta^(q^3)).
D is in F_q[u,v] and has no zero at F_q-pairs. The polynomial G=D^2 Delta(w,z) is in F_q[u,v], has total degree at most 8, and takes nonzero square values at every F_q-pair. This follows by sigma invariance and clearing all Laurent denominators (each exponent has absolute value at most 2). Its leading homogeneous part of degree 8 is
    Delta(1,1) (tau tau')^4,
which is a nonzero square at every nonzero F_q direction: tau'=tau^q there and Delta(1,1) is a nonzero square. In particular deg G=8.

Suppose G is not a square over the algebraic closure. Factor over F_q as G=gamma S T^2 with S squarefree, positive even degree e<=8. Squarefree factors remain squarefree over the algebraic closure (finite fields are perfect, or use distinct Frobenius orbits of geometric factors and the derivative criterion). gamma S takes nonzero square values on all F_q-pairs. Its leading homogeneous part is nonzero square on every nonzero direction, since the top-degree identity G_8=gamma S_e T_(deg T)^2 has no zero there.

Choose an F_q direction E such that the directional derivative of every geometric irreducible factor of S is nonzero. Each factor has at least one nonzero partial derivative, because the algebraic closure is perfect and an irreducible nonconstant polynomial cannot be a p-th power. Hence each factor rules out at most one projective direction, at most e<=8 in all. There are q+1 directions. Make an invertible linear F_q coordinate change so this direction is the X-axis, transverse coordinate Y. The degree of S in X is exactly e with nonzero constant leading coefficient. Also S and S_X are coprime over the rational function field in Y: each geometric factor occurs once and has nonzero directional derivative of lower degree.

The discriminant B(Y) of S(X,Y) in X is nonzero, and deg B<=e(e-1). To see the bound, the coefficient of X^i has Y-degree <=e-i, and the discriminant has weighted degree e(e-1) when that coefficient has weight e-i (root scaling, with constant leading coefficient). For any Y_0 in F_q at which B vanishes, S(X,Y_0) has a repeated irreducible factor of degree >=2, since it has no F_q-root. Thus gcd(S,S_X) at Y_0 has degree >=2. In the Sylvester determinant (degrees e,e-1, padding derivative coefficients by zeros if needed), the image of the specialized linear map (U,V)->U S+V S_X lies in the codimension >=2 subspace of multiples of this gcd. Therefore the determinant vanishes to order at least 2 at Y_0: after constant invertible row operations at least two rows vanish there. The leading coefficient of S is nonzero constant, so the same holds for B. There are at most e(e-1)/2<=28 bad rational transverse values.

For q>=37 choose Y_0 outside them. S(X,Y_0) is squarefree of degree e, with gamma times its leading coefficient square. The smooth projective hyperelliptic curve V^2=gamma S(X,Y_0) has genus (e-2)/2<=3, two rational points over every finite X, and two rational points at infinity. The Hasse–Weil bound gives
    2(q+1) <= q+1+(e-2)sqrt(q) <= q+1+6sqrt(q),
impossible for q>=37. Thus G is a square over the algebraic closure. By birationality and the square factor D^2, Delta is a square over the algebraic closure in its Laurent rational function field. This proves the lemma.

## 5. Formal square obstruction when an outer coefficient is active

Suppose Delta is a nonzero square in the Laurent rational function field. The Laurent polynomial ring is a UFD, hence integrally closed, so its square root H belongs to the Laurent ring. Newton polytopes of products are Minkowski sums (choose an exposed vertex/monomial); thus Newt(H) is half Newt(Delta), contained in the diamond |i|+|j|<=1. Both A-H and A+H have supports in that diamond, and
    (A-H)(A+H)=4 P Q/(w z).                       (1)

### 5.1. Both a,d nonzero

P and Q have all four coefficients nonzero, so each Newton polytope is a unit square. If P is irreducible, it must divide one factor of (1). Its Newton square would then have an integer translate inside the diamond (add any integer support point of the cofactor), impossible: every translated axis-aligned unit square with integer vertices inside [-1,1]^2 includes a corner of that box outside the diamond. Thus P is reducible; equivalently a_0 a_2=d_0 d_2 (a bilinear polynomial with four nonzero coefficients factors exactly when its 2x2 coefficient determinant is zero). Q is reducible as well because P^sigma=Q/w. All four irreducible factors on the right of (1), up to Laurent units, are linear in exactly one variable, two in w and two in z.

Neither A-H nor A+H can contain both a w-factor and a z-factor, since their product would have a unit-square Newton polytope, again impossible. The product has Newton square [-1,1]^2. Therefore one factor contains both w-factors and the other both z-factors; each has width 2 in its variable, and being inside the diamond forces the other coordinate to be exactly zero and the width interval to be [-1,1]. Consequently one factor is a nonconstant Laurent polynomial only in w and the other only in z.

Because A and Delta are sigma invariant, H^sigma=H or -H. The plus case would make both factors individually sigma invariant, impossible for a nonconstant function only of w (sigma changes it to a function only of z). Hence H^sigma=-H. At each rational circle point, H(w,z)^q=H^sigma(w,z)=-H(w,z). If Delta is a nonzero square in F_q then both of its square roots belong to F_q, contradicting H^q=-H in odd characteristic. Thus no nowhere-zero f in this case.

### 5.2. Exactly one of a,d nonzero

Inversion x->x^(-1) swaps the two outer lengths, replacing coefficients by suitable Frobenius powers (trace invariance); thus assume a!=0,d=0. Now
    C_odd=P Q/(w z)
         = a_0 a_1 w+a_1 a_2 z+a_2 a_3/w+a_3 a_0/z,
the formal trace of a^(q+1) w. All four vertex coefficients are nonzero and the constant is zero.

If b=0 then A is constant and Delta has the diamond itself as Newton polytope, not twice an integer polytope; hence no square H. If b!=0, A has all four vertex coefficients nonzero. The coefficient of H^2 at twice any vertex of the diamond is that vertex coefficient squared; comparison with A^2 shows that the coefficient of H at each vertex equals the corresponding coefficient of A up to a sign. At the sum of any two adjacent vertices only their pair contributes to the coefficient of the square, and C_odd has no such monomial. Since char!=2, the signs agree for adjacent vertices, hence all four agree. Replacing H by -H if necessary, H=A-2lambda for a constant lambda. Then
    C_odd=lambda(A-lambda).
The nonzero C_odd forces lambda!=0; its zero constant coefficient gives lambda=c!=0. Thus Delta=(A-2c)^2, and the nonzero condition requires C_odd(w,z)!=c^2 on the whole circle. But C_odd is Tr_(K/F_q)(a^(q+1) w); the middle-only classification proved in Section 2 says it cannot omit the nonzero value c^2 (subtract c^2 as constant). Contradiction.

Sections 4–5 exclude all active outer coefficients for odd q>=37. Section 2 classifies the remaining cases, in both directions.

## 6. Exhaustive finite completion for odd q<37

The remaining odd prime powers are 3,5,7,9,11,13,17,19,23,25,27,29,31. The exact C++ program `../sims/semifield_degree4_odd_search_agent7.cpp` excludes every outer-active zero-free tuple for these fields, with no random sampling. Source blob `e63c9a8611a848acce39567a0d02922834ee0fd1`; complete stdout after removing timing fields in `degree4-odd-search-results-agent7.txt`, blob `e5afe49e9af717a4f173b7138045efbd4252d819`. The output covers 232,657,594 normalized (a,d,c) choices, representing 146,188,616,615,674 full coefficient tuples once the b choices are included; masks eliminate whole classes, so this is not a claim that each full tuple was explicitly iterated. The exact surviving partial-triple count is 1,312,646 and every field has zero final survivors.

Proof of exhaustive coverage and algorithm:

1. By inversion assume a!=0. Let g be a primitive element of K. Scaling x by t in K* and multiplying f by lambda in F_q* changes a by a factor in the subgroup generated by g^(q-1) and g^((q^4-1)/(q-1)). The gcd of these exponents is gcd(q-1,4). Therefore it suffices to take a=g^r, 0<=r<gcd(q-1,4), and arbitrary d,b in K, c in F_q. These operations preserve zero-freeness and the classification of outer support.
2. Construct K as F_p[X]/(primitive polynomial of degree 4h), q=p^h. The code explicitly finds a monic polynomial for which multiplication by X starting at 1 cycles through q^4-1 elements before returning to 1. The nonzero constant term makes multiplication by X invertible; the full cycle guarantees that all nonzero residues are powers of the unit X, proving that the quotient is a field and X primitive. Arithmetic is exact digit addition and logarithm/exponent multiplication. Subfields F_q,F_(q^2) are enumerated by the corresponding subgroup exponents.
3. Put M=q^2+1 and w_j=g^(j(q^2-1)). The first four w_j, j=0,1,2,3, are a basis over F_q: w_1 has order M, not dividing q^2-1, and hence degree 4. The code also checks every coordinate tuple gives a distinct field element. For each b, u_i=Tr_(K/F_q)(b w_i) gives all F_q^4 bijectively by nondegeneracy of the field trace pairing. Precompute coordinates lambda_(j,i) of each w_j in this basis, so A(w_j)=c+sum_i lambda_(j,i)u_i.
4. Pair w_j and -w_j=w_(j+M/2), 0<=j<M/2. For each normalized a and each d in K compute C_odd(w_j)=N_(F/F_q)(Tr_(K/F)(a g^(j(q-1))+d g^(j(q^3-1)))) exactly. This is the norm of the B in Section 3, with t=g^j. Use a table of relative traces of g^k and norms of sums in F; zero coefficient d is handled explicitly. The mask for the pair and c is the set of v in F_q such that both (c+v)^2-4C_odd(w_j) and (c-v)^2-4C_odd(-w_j) are nonzero squares. The pair constraint is exactly sum_i lambda_(j,i)u_i in this mask, by Section 2's circle criterion.
5. The first four masks constrain u_0,...,u_3 independently. For a fixed admissible u_0,u_1, intersect the u_2 mask with every other pair whose lambda_3=0, translating each pair mask by the known affine contribution and nonzero multiplier lambda_2 (asserted by the code). For each surviving u_2, intersect the u_3 mask with an initial subset of pairs having nonzero lambda_3 in the same way. All transformations are exact permutations of F_q masks, obtained by enumerating the q field elements. Any empty mask eliminates only impossible tuples. Every surviving u_3 is checked on ALL antipodal pairs. This is logically equivalent to full exhaustive enumeration: pruning uses only necessary pair conditions and final acceptance tests all. There were no survivors.
6. Independent supplemental direct enumeration `../sims/semifield_degree4_direct_check_agent7.cpp` (blob `e5cc00184a6f62e58272eb8508a0072c261a658a`) uses a different primitive polynomial search, ordinary convolution/reduction arithmetic, and directly evaluates all projective points for every normalized coefficient triple for q=3,5,7. It does NOT use the discriminant or masks. It checks all possible constants by recording the full image and found zero exceptions among respectively 39,366, 7,812,500 and 80,707,214 normalized full tuples. This corroborates the accelerated search for the smallest fields only; independent review of the full checker remains required.

Reproduction: compile each program with g++ -O3 -march=native -fopenmp -std=c++17. Run the accelerated program with arguments 3 5 7 9 11 13 17 19 23 25 27 29 31 (can split into batches); the direct program has no arguments. Both completed locally, with the accelerated last field rerun separately after a combined command timeout. No uncompleted range is used. This completes the theorem for every odd prime power, subject to independent review of the analytic argument and exhaustive finite checker.

## 7. Scope

This extends the known middle-only family to a full coefficient classification; it does not count as a second original solution to Q3.7 or a classification of arbitrary nonlinear switches. The large-field discriminant argument is a new independent route based on finite-field geometry rather than interval-digit cancellation. It may also be useful for other low extension degrees or rank perturbations. A wholly analytic elimination of outer coefficients at q<37 is a further possible refinement, not a remaining logical case in the present hybrid proof.

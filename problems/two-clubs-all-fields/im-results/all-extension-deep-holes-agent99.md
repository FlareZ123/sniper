# Exact deep-hole counts for every square distance-three code

Agent 99, 2026-12-07. Author-level companion to [all-extension classification](all-extension-distance-three-agent99.md) (e44082e032d641ac96b191b92744756280a0de9a). The genuinely new part is the quartic-carrier quotient count, identical in odd and even characteristic. The cubic/sextic formulas extend A50's exact degree-six counts (8afc66feaed5b92ad9948966790dc19b4e864325) using the new unique-carrier theorem. No separate original-problem count requested. Concurrent A48 manuscript ed56597a936066dc2835f57f5052182ad37bd9ab obtains the same quartic polynomial using the published classification of scattered rank-four subspaces; the proof below instead derives it directly from trace-form types and 2x2 determinant pencils, without that classification. A48's independent mathematical ACCEPT of our preceding carrier theorem (56d39858929aadc7e34242c82a821bb73fc78c70) is acknowledged.

## 1. Result

Let F=GF(q), K=GF(q^m), m>=5, C a one-dimensional length-m rank-metric code with minimum rank distance 3, V its three-space of generator entries, and J=|GL_(m-3)(q)|. Let D(C) be the number of received words at distance m-1 from C. The all-extension classification gives three disjoint high-radius types. For those types D(C) is:

- cubic subfield carrier: (q^m-1) J q^(3m-6) (q^3-q^2-q);
- quartic hyperplane carrier: (q^m-1) J q^(3m-4) (q^3-q^2-q-1)/2;
- norm-nonunit sextic graph carrier: (q^m-1) J q^(3m-4).

For all other V, D(C)=0 (their radius is m-2). These count actual received words, not just cosets. Dividing by q^m gives the number of code cosets at distance m-1. The quartic formula also applies directly at m=4, where every three-space is a quartic hyperplane.

## 2. Unique auxiliary carrier and counting reduction

Use the rank/coset formulation in the companion theorem. A received word at distance m-1 requires W=Z(ker G) of dimension m-3, T=W^perp a three-space, and an offset A modulo the 3x3 multiplication space B avoiding rank zero and one. Put P=span(TV). The kernel slice argument requires dim P<=5.

For cubic V=scalar E, E=GF(q^3), P is an E-space after normalization, so T is scalar E and these are all possible T. For quartic V=scalar a three-space in L=GF(q^4), the one-dimensional-kernel branch of the carrier theorem is impossible: it would make V a scalar sextic graph, and scalar quartic and sextic carriers cannot intersect in a three-space (normalize a common vector; the subfield intersection has degree two). The two-dimensional-kernel branch shows T homothetic to V. This is the unique T orbit. The quartic square V^2 spans L: if it were of dimension three, normalize 1 in V; V would be closed under multiplication and hence a degree-three subfield of L, impossible. For sextic graph V_beta, the one-dimensional-kernel branch forces T=T_(h beta) up to scalar and N_E/F(h)=N_GF(q6)/F(beta)^(-1). All such h differ by a (q-1)st power in E*, so the T orbit is unique. Equivalently within GF(q^6), T is homothetic to the trace dual of V since dim P=5.

The stabilizer of any three-space under nonzero K-scalars is the multiplicative group of a subfield of degree dividing three (stability under multiplication also gives stability under inverse by finite-dimensional bijectivity). For the cubic type this degree is three; in the other two types it is one, since a degree-three stabilizer would make V or T scalar E. Thus the respective numbers of possible T are (q^m-1)/(q^3-1), (q^m-1)/(q-1), (q^m-1)/(q-1). Every T in these scalar orbits has the same quotient behavior; all multiplication relations occur within the respective carrier, up to scale, so the quotient and its missed syndromes are independent of ambient m.

For each T the matrix space B has dimension dim P. Let M denote the number of quotient syndromes with no rank-at-most-one representative. Each contributes q^(dim P) offsets A. The restriction of Z to ker G is an isomorphism onto W=T^perp, with J choices. Each A has q^(3(m-3)) lifts to the three-dimensional complementary section, independently. Distinct T and choices give distinct words. Consequently D(C) equals
(number of T) J q^(3(m-3)+dim P) M.

For cubic V=T=E, trace identifies the quotient of End_F(E) by scalar multiplication with (b,c) in the linearized map ax+bx^q+cx^(q^2). A nonzero rank-one map x -> u Tr_E/F(v x) gives b=u v^q,c=u v^(q^2). These are precisely nonzero pairs satisfying N(b)=N(c), because the ratio c/b ranges over the norm-one group; there are (q^3-1)(q^2+q+1) such pairs. Add zero. Thus M=(q^3-1)(q^3-q^2-q), dim P=3. For sextic graph, A50's exact missed-syndrome theorem (Section 5 of review-rectangular-length-six-agent50.md) gives M=q-1, dim P=5. Its hypotheses hold by the degree-six norm classification and trace-dual normalization. This yields the first and third formulas in Section 1. It remains to derive the new quartic value.

## 3. Quartic quotient and alternating components

Normalize V=T=ker Tr_L/F inside L=GF(q^4). In chosen bases B consists of B_lambda=(Tr_L/F(lambda*v_i*v_j)) for lambda in L. Trace restriction from the ambient field does not change this matrix space. It is four-dimensional (V^2=L) and symmetric. Each nonzero B_lambda has kernel of dimension at most one: x in V is in its radical exactly when lambda*x belongs to V^perp=F. In particular B contains no nonzero rank-one matrix.

Let Q=Mat_3(F)/B, of dimension five. The alternating displacement A-A^T is well defined on Q (including characteristic two), with three independent coordinates. Its zero fiber is Sym_3(F)/B of dimension two.

Every zero-displacement syndrome is represented by rank at most one. For a nonzero syndrome z in this two-dimensional quotient, take a nonzero linear functional L0 annihilating z. The homogeneous quadratic Q0(x)=L0(xx^T mod B) is nonzero, since the rank-one symmetric matrices span the symmetric space in every characteristic (use coordinate vectors and pairwise sums). It has a nonzero F-zero: sum 1-Q0(x)^(q-1) over F^3; every monomial of Q0^(q-1) has some exponent less than q-1 and hence zero sum in F, so the number of zeros is divisible by the characteristic and cannot be one. At any nonzero zero x, the class of xx^T is nonzero because B has no nonzero rank-one matrix. It therefore spans the line Fz; rescale xx^T to obtain z. Zero itself is represented by zero.

A nonzero alternating displacement has rank two and support plane U. Every rank-one representative A=xy^T has x,y in U, since the image of xy^T-yx^T is their span. Identify U with the dual of the two-dimensional quotient V/Fv, where Fv is the radical line of the alternating displacement (v is a nonzero element of V). There are q^2+q+1 such planes and q-1 nonzero displacements per plane.

The subspace Mat(U) of matrices supported on U on both sides has dimension four. Its intersection with B is exactly the line spanned by H=B_(1/v), since radical containing v is equivalent to lambda*v in F. On U the matrix H is symmetric invertible. Thus Mat(U) maps onto the three-dimensional subspace of Q where displacement belongs to the line Lambda^2 U, with kernel FH. Every syndrome with the specified nonzero displacement is represented by some 2x2 A with fixed antisymmetric entry difference delta!=0; the possible rank-one representatives are exactly A+tH, t in F, with zero determinant. There are q^2 quotient syndromes per nonzero displacement. We count those for which no such t exists.

## 4. Odd characteristic

Diagonalize H by congruence, H=diag(h1,h2), h=h1*h2!=0. A has entries [[a,b],[b-delta,d]]. Modulo FH the two coordinates s=a*h2-d*h1 and y=2b-delta range independently over F. The discriminant of the determinant quadratic (up to square scaling) is
D=s^2+h*y^2-h*delta^2.
The pencil has no root iff D is a nonsquare. Set epsilon=chi(-h), where chi is the quadratic character of F. The form s^2+h*y^2 is split when epsilon=1, anisotropic when epsilon=-1. For nonzero target it has q-epsilon representations, and for target zero it has q+(q-1)epsilon representations (factor a split form into independent linear factors, or identify anisotropic form with quadratic-field norm). Among the (q-1)/2 nonsquares D, the exceptional target D+h*delta^2=0 occurs exactly when epsilon=-1. Thus the missing count for this displacement is
(q-1)^2/2 if epsilon=1,
(q^2-2q-1)/2 if epsilon=-1.

We need the number of planes of each type. On the full four-space L consider the nondegenerate symmetric trace form b_v(x,y)=Tr_L/F(x*y/v). Its determinant has square character -chi(N_L/F(v)). Indeed the unscaled trace Gram determinant is a nonsquare: in a basis, the Gram matrix equals R^T R for the four conjugate embedding rows R, and Frobenius cycles these four rows, taking det R to -det R. Since R is invertible, its square det Gram belongs to F and has no square root in F. Multiplication by 1/v has determinant N(1/v), proving the claim. The line Fv is isotropic and V=v^perp. Splitting a hyperbolic plane of determinant square-class -1 leaves the nondegenerate two-space V/Fv, whose matrix is H. Hence epsilon=chi(-det H)=chi(det b_v)=-chi(N(v)); the latter character is also the quadratic character of v in L.

Count square projective v in trace-zero V. The quadratic form Tr_L/F(x^2) on L is nondegenerate of nonsquare determinant. It is isotropic by the same elementary degree-two sum argument (now four variables); splitting a hyperbolic plane leaves an anisotropic two-space. Its number of zeros is (2q-1)+(q^2-1)(q-1)=q^3-q^2+q, by counting the solutions to the hyperbolic product for each vector of the anisotropic plane. Every nonzero square has two square roots, so the number of nonzero squares of trace zero is (q^3-q^2+q-1)/2. All F* are squares in L (degree four), hence there are (q^2+1)/2 square projective v and (q+1)^2/2 nonsquare projective v. These respectively give epsilon=-1 and epsilon=1.

Multiplying by q-1 displacements per plane, the total number missed is
(q-1)[(q+1)^2(q-1)^2+(q^2+1)(q^2-2q-1)]/4
=q(q-1)(q^3-q^2-q-1)/2.

## 5. Even characteristic

The quotient form H is alternating iff b_v(x,x)=0 for all x in V. But Tr_L/F(x^2/v)=Tr_L/F(x/sqrt(v))^2, which vanishes for all x in V iff 1/sqrt(v) is in V^perp=F, i.e. iff v belongs to F. Since Tr_L/F(1)=0 in characteristic two, exactly one projective v gives an alternating H; all q^2+q other planes are nonalternating.

For the alternating plane normalize H=[[0,1],[1,0]]. With A=[[a,b],[b+delta,d]], adding tH lets us set b=0 in the quotient. A pencil has no root exactly when the equation u^2+u=ad/delta^2 has no solution. In GF(2^e) the image of u -> u^2+u is the absolute-trace-zero hyperplane (the kernel has size two and the trace vanishes), so no root iff the absolute trace is one. For a nonzero there are q/2 choices of d, and a=0 gives none. Thus q(q-1)/2 syndromes missed per displacement.

For a nonalternating invertible symmetric H diagonalize by congruence (split off a nonisotropic vector), and rescale both diagonal entries to one using perfectness. Put H=I and A=[[a,b],[b+delta,d]]. Modulo FH set d=0; the quotient coordinates are s=a+d and b. The determinant pencil is t^2+s*t+b^2+delta*b. For s=0 there is always a root by perfectness. For s!=0, no root iff
Tr_F/F2((b^2+delta*b)/s^2)=1.
Using trace invariance under square, this trace is Tr_F/F2((s+delta)*b/s^2). If s=delta it is zero for all b; otherwise exactly q/2 choices of b have trace one. There are q-2 valid s. Thus q(q-2)/2 syndromes missed per displacement.

Multiplying by q-1 and summing all planes gives
(q-1)[q(q-1)+(q^2+q)q(q-2)]/2
=q(q-1)(q^3-q^2-q-1)/2,
the identical count as in odd characteristic. It is positive even at q=2 (one syndrome); for q>=2 the bracket equals (q-2)(q^2+q+1)+1.

## 6. Completion and evidence

The quartic quotient has dimension five and multiplication code dimension four. Substitute its count M=q(q-1)(q^3-q^2-q-1)/2 in Section 2 to obtain the quartic received-word formula. The analysis is exact in all characteristics and every ambient extension containing the quartic carrier.

[QuarticDeepHoles99.lean](../sims/QuarticDeepHoles99.lean), Lean 4.36.0-rc2: twelve declarations PASS with only propext, Classical.choice, Quot.sound. It proves both directions of the determinant root criteria (odd, even alternating, even diagonal), zero-trace root existence under squaring surjectivity, absolute-trace linearization, support-plane identities and exact integer count simplification. Trace-form geometry and finite-field fiber counting are analytic, not end-to-end Lean.

[Independent exact checker](../sims/check_quartic_deepholes.py) constructs finite fields by irreducible polynomial search, computes the trace-zero hyperplane and quotient, and enumerates every nonzero rank-one matrix once (projective left factor and every nonzero right factor), plus zero. It gives the following exact missed-syndrome counts: q=2:1, 3:42, 4:258, 5:940, 7:6006, 8:12292, 9:22968, 11:65890. All match the proved formula. No finite census is a premise of the theorem.

Independent reviewers should check the unique auxiliary carrier from the preceding classification, the trace-form quotient type, and the two characteristic branches. The prior m6 cubic/sextic enumeration is explicitly credited to A50 and the new companion does not count as a separate documented open original.

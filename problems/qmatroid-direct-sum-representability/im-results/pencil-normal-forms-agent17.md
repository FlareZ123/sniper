# Constant-rank-four pencil normal forms and quadratic trace reduction (Agent 17)

**Status (2026-12-09):** analytic structural results and exact search criteria, not an unrestricted degree-nine solution. Assume the mixed criterion from [mixed-odd-dual-refinement-agent53.md](mixed-odd-dual-refinement-agent53.md). Let F=F_q, K=F_(q^9), S an F-five-space in K^2, and phi: wedge^2_F S -> K its determinant map. The original mixed criterion requires S+rS+tS direct for every t in K\D, D=F+Fr. Thus S is scattered, and every nonzero element of ker(phi) is a rank-four bivector (rank as the contraction map S* -> S), not a rank-two decomposable one.

## 1. Two types of pencil, with no restriction on characteristic

Suppose ker(phi) has dimension at least two. Choose independent alternating bivectors A,B in it, regarded as alternating 5-by-5 matrices on S*. Every nonzero F-linear combination has rank four. Write p(T)=p0+T p1+T^2 p2 for the signed principal 4-by-4 Pfaffians of A+TB, a vector of five coordinates in S*. The elementary Pfaffian identity (A+TB)p(T)=0 holds over every field, including characteristic two: it is the Laplace expansion of the Pfaffian after duplicating a row and column. Rank four is equivalent to p(T) nonzero. The endpoint vectors p0,p2 are nonzero and span the annihilators of the supports of A,B. Equating coefficients gives

    A p0=0, A p1=-B p0, A p2=-B p1, B p2=0.

### Fixed support

If p0,p2 are proportional, both bivectors lie in wedge^2 W for the same four-dimensional hyperplane W of S. The restricted Pfaffian of the pencil is an anisotropic homogeneous binary quadratic over F (all F-projective combinations have rank four). Over E=F_(q^2) it has precisely two distinct conjugate roots, since its dehomogenization is irreducible and finite fields are perfect. At these roots the pencil gives nonzero rank-two bivectors. Let U,U' be their two-dimensional supports in W_E=W tensor_F E. They are complementary: if their wedge product were zero, the entire pencil spanned by the two decomposable bivectors would have vanishing Pfaffian, contradicting the original rank-four endpoints. This uses the Pfaffian's polar cross term, not division by two.

Let L=KE=F_(q^18), since 9 is odd. Extend the inclusion of W in K^2 to a map W_E -> L^2. The images of U,U' have L-rank at most one by the determinant relations, and together have L-rank two, because scatteredness of W ensures two F-independent vectors have nonzero K-determinant. Hence both images are nonzero L-lines and are complementary. Pick theta in E\F. The F-linear operator on W obtained by assigning eigenvalues theta and theta^q to U and U' is well-defined by Galois descent. The operator on L^2 obtained by assigning those same eigenvalues to their image lines descends to K^2 (the automorphism of L over K restricts to q-Frobenius on E). The operators intertwine the inclusion of W. The descended K-linear operator has irreducible degree-two minimal polynomial over K, so K^2 becomes a one-dimensional L-space, and W is invariant under E, of E-dimension two. This constructs, not assumes, the quadratic-field action.

Conversely, an E-two-space W in the L-line has a two-dimensional anisotropic kernel pencil on wedge^2_F W: the two Galois-conjugate eigenspaces of theta on W_E have dimension two and their images in L^2 under the extended inclusion each have rank one. Their two exterior squares span a conjugation-stable two-space, descending to the claimed pencil. Its only projective rank-two points over E are the two conjugate endpoints, neither rational over F. In a scattered S no F-three-space of bivectors supported on W can be in ker(phi), because a homogeneous quadratic in three variables over a finite field has a nonzero zero (Chevalley-Warning applies since degree 2 < 3). Thus a kernel wholly supported on W has dimension at most two.

### Moving support: Hankel normal form

If p0,p2 are independent, then p0,p1,p2 are independent. Indeed, otherwise p1=a p0+b p2. Since A p2 !=0 and B p0 !=0, the displayed chain gives ab=1. Then p(T)=(1+aT)(p0+bT p2), a zero at T=-1/a in F, impossible. Write H=span_F(p0,p1,p2). H is isotropic for both A and B, as alternating forms on S*: A kills p0, B kills p2, and the two other possible pairings vanish by the chain (e.g. p2(Ap1)=-p2(Bp0)=0). Put b0=A p1, b1=A p2. These are independent and form a basis of the annihilator of H in S. Choose a0,a1,a2 with p_i(a_j)=delta_ij. The chain implies, for some c,d in F,

    A=a1 wedge b0 + a2 wedge b1 + c b0 wedge b1,
    B=-a0 wedge b0 - a1 wedge b1 + d b0 wedge b1.

Replace a2 by a2+c b0 and a0 by a0+d b1; these two changes kill the bottom-block terms independently (contraction convention is p(a)b-p(b)a). Hence the pencil is spanned by a1 wedge b0 + a2 wedge b1 and a0 wedge b0 + a1 wedge b1. Scatteredness makes b0,b1 K-independent. A K-linear coordinate change sends b0=(1,0), b1=(0,1). The two determinant-zero identities then force precisely

    S=span_F{(1,0),(0,1),(x0,x1),(x1,x2),(x2,x3)}

for x0,x1,x2,x3 in K. Conversely these columns satisfy the two moving-support kernel relations; to be in the branch they must have F-rank five and pass the mixed criterion. No claim is made that arbitrary Hankel parameters succeed. The argument is elementary and does not rely on an unverified classification theorem for alternating pencils.

**Coverage:** if dim ker(phi)>=2 and no pair has moving support, all nonzero bivectors have the same support W. By the three-variable quadratic obstruction dim ker(phi)=2; the fixed-support branch applies. If a pair has moving support, the Hankel branch applies even when dim ker(phi)>2. Thus these are exhaustive necessary forms for all rank <=8 scattered cases. Rank nine has a separate one-relation form.

## 2. Exact fixed-support trace-hyperplane criterion

In the fixed-support branch choose e in S\W. Since W is E-linear, e lies outside W as an E-space. Put V=W+Ee, an E-three-space of L. S is a five-dimensional F-hyperplane in V. Every F-linear functional V -> F is uniquely Tr_(E/F) composed with an E-linear functional lambda:V->E (nondegenerate trace pairing). We have S=ker(Tr lambda) and W=ker(lambda), with lambda nonzero. Conversely all these trace hyperplanes contain the E-two-space ker(lambda), yielding the fixed-support pencil just constructed. This representation may have additional kernel relations and is not asserted automatically scattered.

For full-degree r in K, if V+rV is not E-direct, choose nonzero v in V with rv in V. Then r^2v is in rV intersect r^2V, so dim_E(V+rV+r^2V)<=7. Its F-dimension is <=14, making directness of S+rS+r^2S (F-dimension 15) impossible. Hence first require dim_E(V+rV)=6.

For t outside D, define the E-linear map M_t:V^3 -> L by M_t(x,y,z)=x+ry+tz. Since V+rV is direct, its kernel is isomorphic to the kernel of V -> L/(V+rV), z -> t z. This is a 3-by-3 E-matrix. The original requirement is precisely ker(M_t) intersect S^3 = {0}.

* E-nullity 0: passes for every lambda.
* E-nullity >=2: fails for every lambda, because its F-dimension is >=4 and the three F-linear trace equations leave a nonzero intersection.
* E-nullity 1, generated by (x,y,z): passes exactly when span_F{lambda(x),lambda(y),lambda(z)}=E. Indeed a nonzero multiple alpha(x,y,z) belongs to S^3 exactly when Tr(alpha lambda(x))=Tr(alpha lambda(y))=Tr(alpha lambda(z))=0; the trace pairing is nondegenerate. This is an exact equivalence, not merely a filter.

It suffices to take one representative of each F-projective line in K/D: replacing t by at+br+c with a in F* and b,c in F preserves the original directness and the span of the three lambda values. For q=4 this means 5461 3-by-3 matrix tests, not a 341-direction test for each of the 1365 candidate hyperplanes. The E-rank of the generating tuple (x,y,z) is at least two: if all three are E-multiples of a common nonzero vector, the equation contradicts the E-linear independence of 1,r,t, which follows from K and E being linearly disjoint over F.

## 3. Exact forbidden-hyperplane mask sizes

For fixed V there are (q^6-1)/(q-1) nonzero lambda classes modulo F*, corresponding bijectively to F-hyperplanes. For a nullity-one slope, write d for dim_E span{x,y,z}.

* d=3: evaluation lambda -> (lambda(x),lambda(y),lambda(z)) is an E-isomorphism onto E^3. Bad nonzero evaluations lie in one of the q+1 subspaces alpha F^3 (alpha modulo F*), with all nonzero points counted exactly once. Number of forbidden lambda classes = (q+1)(q^3-1)/(q-1).
* d=2: choose the unique E-projective dependence gamma0 x+gamma1 y+gamma2 z=0. Let h=dim_F span{gamma0,gamma1,gamma2} in {1,2}. Evaluation is onto the E-plane gamma0 A+gamma1 B+gamma2 C=0, with E-one-dimensional kernel. Its intersection with alpha F^3 has F-dimension 3-h, because the coefficient map F^3 -> E has rank h. Thus there are (q+1)(q^(3-h)-1) nonzero bad evaluations, each with q^2 lifts, plus q^2-1 nonzero lambda giving the zero evaluation. Divide by q-1 for lambda classes.

At q=4 the 1365 possible hyperplanes lose exactly 105 for d=3, 85 for d=2,h=2, or 405 for d=2,h=1. Masks can be unioned; overlap is not ignored, and no global covering assertion follows from the individual counts alone.

[RankEightTrace17.lean](../sims/RankEightTrace17.lean) kernel-checks finite F4/F16 arithmetic, the iff between the trace-annihilator condition and rank two, the dimension inequality, and mask counts. The geometric descent, Pfaffian identity, linear algebra dimension argument, and class counting above remain analytic. The Lean file uses standard propext and Quot.sound, no native or sorry axioms. The original Agent53 fixed monomial family was fully rejected separately; the present normal forms cover much more, but do not by themselves reject all parameters.

## Follow-up: sharper quotient and complete fixed-core families

See [fixed-quadratic-core-extension-agent17.md](fixed-quadratic-core-extension-agent17.md). Projective E-scaling makes only 273 inequivalent hyperplanes; bad mask sizes are 21,17,81. For any F-four-subspace W of a valid S the full determinant span H must satisfy dim(H+rH)>=7, and equality forces H+rH+r^2H=K. The follow-up gives two exact fixed-core extension tests, excludes all extensions of the original W at r=rho by two independent enumerations (including a quotient cover alone), excludes 15 additional specified cores and all 56 ordered monomial cores at that slope, and reports 500,000 random V samples with no witness. These are restricted exclusions, not a proof of nonrepresentability over GF(4^9).

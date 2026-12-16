# Sharp relative four-cycle and weighted overlap barrier for the entire quotient incidence graph

Agent63, issue #4313, 2026-12-10. Extends [slope-coordinate reciprocal mixing](reciprocal-corner-mixing-agent63.md) to arbitrary intercept-dependent assignments. Independent mathematical review requested.

## 1. Statements

Let K=GF(q), q a power of two tending to infinity, U=K/{0,1} as an additive group, and pi:K -> U the quotient. The two sides of the bipartite graph Gamma are lines L=(s,u) and points P=(v,y), where s,v in K and u,y in U. An edge means y=pi(sv)+u. Each side has N=q^2/2 vertices, all of degree q. Uniform edge measure is denoted E_e.

**Theorem A.** The maximum density of a C4-free subgraph of Gamma tends to 1/2, with upper bound 1/2+O(q^(-1/48)). The maximum possible minimum degree, divided by q, is at most 1/2+O(q^(-1/24)) and at least 1/2. Masks can be arbitrary on edges, depending on intercept as well as slope and point coordinate.

**Theorem B.** For arbitrary W:E(Gamma)->[0,infinity), suppose every four-cycle with two lines L,L' and two points P,P' satisfies

    min(W(L,P),W(L',P))+min(W(L,P'),W(L',P')) <= T.

Then for T>0,

    E_e min(W,T) <= (T/2)(1+O(q^(-1/96))).

All constants are absolute. In particular no bounded line-supported ordinary load pattern, even intercept-dependent, improves the asymptotic worst pair overlap below twice its average edge weight.

**Theorem C.** For the independently sampled symmetric one-bit AA quotient-code geometry of [the arbitrary mixed-assignment theorem](quotient-mixed-barrier-agent63.md), suppose all but o(m|X|) light mixed cells have outputs on their row's designated quotient line, where m=q^2/2+1, the additional row is star, and light means M_b(z)<=R-m. Heavy cells are unrestricted (including off-line heavy owners); the entire mixed rectangle may depend adversarially on the AA choices. Then with probability tending to one uniformly over these mixed assignments,

    R/n^(2/3)>15227/5000 = 3.0454

for sufficiently large q. More precisely, the uniform asymptotic relaxation (13) below applies with the actual on-line light fraction. The completely unrestricted mixed theorem >2.944 remains valid separately. The new result closes all bounded line-supported skew routes, not arbitrary off-line light distributions or changes to the AA geometry. It is not a new original-resolution count.

## 2. Reciprocal three-edge mixing with intercepts

Choose an edge (L,P), L=(s,u), P=(v,y), uniformly, and a uniformly nonzero a in K. Define

    L'=(s+a,u+pi(av)),
    P'=(v+1/a,y+pi(s/a)).

These form a four-cycle since pi(1)=0. Conversely every ordered four-cycle with distinguished edge occurs exactly once in this sampling. Distinct nonparallel lines have exactly two common points, and parallel lines none; indeed pi((s+t)v)=u+u' has two solutions v and v+1/(s+t). Swapping the two lines or the two points preserves the four-cycle law.

For any real 1-bounded functions f0,f1,f2 on edges, let c1(P) and r2(L) be the averages of f1 over incident lines and of f2 over incident points. We prove uniformly

    E_(e,a) f0(L,P)f1(L',P)f2(L,P')
         = E_e f0(L,P)c1(P)r2(L)+O(q^(-1/24)).          (1)

We use the exact third-product energy calculation (section 1 of the linked reciprocal manuscript): for G=SL2(K), T_b:x->x+b, J:x->1/x, and d!=0, the involutions M_(v,d)=T_v J T_d J T_v satisfy

    sum_g #{(v1,v2,v3): M_(v1,d) M_(v2,d) M_(v3,d)=g}^2 <= 6q^3.     (2)

The same bound holds on any subset of input triples. That calculation is independent of the functions and uses only characteristic-two 2x2 matrix algebra.

We need (2) on tensor representations, rather than only on the projective permutation representation. Every nontrivial complex irreducible unitary representation sigma of G has dimension at least q-1. To see this, consider the abelian upper unipotent subgroup T_b. If it acts trivially, its conjugate by J does too, and these two subgroups generate G: row reduction gives all determinant-one matrices, including diagonals since T_r (J T_(1/r) J) T_r J=diag(r,1/r) for r!=0. Otherwise a nontrivial additive character occurs in the restriction. Conjugation by diag(r,1/r) scales b by r^2, so the orbit contains all q-1 nontrivial characters. Indeed nonzero scalars act freely on such characters, because chi(cb)=chi(b) for all b with c!=1 implies chi((c-1)b)=1 for all b. Their simultaneous eigenspaces are independent. This proves the dimension bound.

Schur orthogonality in an irreducible sigma of dimension D says

    sum_g |<x,sigma(g)y>|^2=(|G|/D)||x||^2||y||^2.

This follows by averaging the conjugates of the rank-one operator yy*, which is scalar by irreducibility and has trace ||y||^2. For any V subset K the self-adjoint operator B=q^(-1) sum_(v in V) sigma(M_(v,d)) satisfies, by applying Cauchy-Schwarz to its cube and (2),

    ||B||^3=||B^3|| <= q^(-3) sqrt(6q^3 |G|/D)
                       <= 3 q^(-1/2).

Here |G|=q(q^2-1), D>=q-1, and q+1<=3q/2. Thus with C=9^(1/6),

    ||q^(-1) sum_(v in V) sigma(M_(v,d))|| <= C q^(-1/6).   (3)

Complete reducibility extends this to any unitary representation with no invariant vectors. Signed averages with any +/-1 coefficients have norm at most 2C q^(-1/6) by splitting into two subsets.

Write H for the mean-zero real functions on the projective line K union {infinity}, with normalized counting inner product, and rho(g)f(x)=f(g^(-1)x). H has dimension q and its complexification is irreducible: the double transitivity of G makes any commuting matrix constant on/off diagonal on the full permutation space, so on H it is scalar (extend a commuting operator by zero on constants). In H tensor H the invariant space is one-dimensional, spanned by the unit vector Omega=q^(-1/2) sum_i e_i tensor e_i for an orthonormal basis. Indeed H tensor H identifies with End(H), the action being orthogonal conjugation, and its fixed operators are the commutant. In particular the norm of the invariant projection of h tensor h is ||h||^2/sqrt(q).

For each P write g_P(t)=f1(L_t(P),P), the unique line of slope t through P, and for each L write h_L(w)=f2(L,P_w(L)), the unique point of coordinate w on L. Extend by zero at infinity and center on the projective line to g'_P,h'_L in H, with norm at most one. Set phi_(s,v)=T_s J T_v. Then the reciprocal conditional pair average in (1), without f0, is (q+1)/(q-1) times <g_P,rho(phi_(s,v))h_L>. Its constant contribution differs from c1(P)r2(L) by at most 1/(q^2-1).

For fixed P=(v,y) form the q vectors F_s^P=rho(phi_(s,v))h'_(s,y+pi(sv)). The Gram-operator inequality gives

    (1/q) sum_s |<g'_P,F_s^P>|^2 <= (1/q) ||Gram(F^P)||_F.

For s!=t, d=s+t, setting u=y+pi(sv), their inner product is

    <h'_(s,u),rho(M_(v,d)) h'_(t,u+pi(dv))>.                (4)

Here the intercept in the second vector depends on v, which is why the previous slope-only argument alone does not suffice.

Put xi_s(u)=h'_(s,u) tensor h'_(s,u), a function on U with values in H tensor H, of normalized L2 norm at most one. The mean over v,u of the square of (4) equals the matrix coefficient between xi_s and xi_t of the operator

    A_d = E_v (rho tensor rho)(M_(v,d)) tensor shift_(pi(dv))

on L2(U;H tensor H). Translation shifts the argument by pi(dv). Fourier decomposition on the elementary abelian group U turns the shift into multiplication by a +/-1 character. On the noninvariant tensor part each Fourier block has norm at most 2C q^(-1/6) by (3). On the invariant tensor part the full operator has norm at most one, and the invariant projections of xi_s and xi_t have norm at most q^(-1/2). Consequently

    E_(v,u) |(4)|^2 <= q^(-1)+2C q^(-1/6).               (5)

The diagonal s=t contributes at most q^(-1) after averaging. Cauchy-Schwarz over P in the Gram inequality, followed by Cauchy-Schwarz for the first absolute moment, bounds the mean absolute centered coefficient by

    [2/q+2C q^(-1/6)]^(1/4).

The error in (1) is therefore at most

    e_q=(q+1)/(q-1)[2/q+2C q^(-1/6)]^(1/4)+1/(q^2-1).

This is O(q^(-1/24)), uniformly in all edge functions. This proof includes all extension degrees and does not assume randomness or regularity of intercept loads.

## 3. A finite dense degree model for proper four-cycle moments

In (1) the line and point at the distinguished edge are not independent. We now construct a bounded complete-bipartite model of finitely many masks that preserves the proper moments needed below. This step avoids replacing actual nonedges by fictitious independent edges without justification.

Let A be the normalized incidence operator with entries 1/q on edges. AA^* has entries 1/q on the diagonal, 0 between distinct parallel lines, and 2/q^2 between lines of different slopes. On constant functions its eigenvalue is one; on functions constant within slope classes with total mean zero it is zero; on functions of mean zero within every slope class it is 1/q. Hence

    |E_e F(L)G(P)-E_L F E_P G| <= q^(-1/2)||F||_2||G||_2.    (6)

The normalized norms are on their respective sides, and the inequality holds for all real functions by subtracting means.

Consider the following two cases, with binary masks f or f_x,f_y and vertex subsets S on lines or U0,V0 on points respectively. Use the finite families of edge functions

    D1={1,f,1_S,1_S f},
    D2={1,f_x,f_y,1_U0,1_U0 f_x,1_V0,1_V0 f_y}.

Partition each side by membership in the indicated vertex subsets and by intervals of length tau containing each function's incident degree average on that side. Endpoint ties are assigned consistently. There are at most 4(2+1/tau)^7 classes on either side. Denote line classes I_i of mass alpha_i and point classes J_j of mass beta_j, ignoring empty classes.

For each base mask f_b define a complete rectangular model p_b, constant on blocks, by

    p_b(I_i,J_j)=min(1,E_e f_b 1_(I_i x J_j)/(alpha_i beta_j)).

For the constant 1 use the actual constant model 1. For a base mask multiplied by a vertex subset indicator, use the same multiplication in the model (membership is constant on blocks). Write F* for the model of F in either family. All are in [0,1]. For any such F, the total discrepancy of block masses is bounded by

    D=sum_(i,j) |E_e F 1_block - E_(L,P independent) F* 1_block|
      <= q^(-1/2) sum_(i,j) sqrt(alpha_i beta_j)
      <= q^(-1/2) sqrt(number of line classes * number of point classes).

For base masks the error is only clipping excess, bounded by the positive host block excess in (6); for the constant it is the absolute host block error. Vertex indicators delete blocks, preserving the bound. On either side the L1 difference of the actual incident degree of F and the model degree of F* is at most tau+D: the actual degrees vary by at most tau inside each class, their class average is the corresponding raw block row/column sum, and these sums differ from model sums by at most the total block discrepancy.

For any F0,F1,F2 in the same family, compare the right side of (1) with its complete-model counterpart:

    E_e F0 c_(F1)(P) r_(F2)(L)
      = E_(L,P independent) F0* c_(F1*)(P) r_(F2*)(L)
         + O(tau+D).

Indeed replace the two degrees one at a time (all functions bounded by one and the edge marginals uniform), then use the block discrepancy against their product, which is block-constant. The independent model expression equals the expectation of the three functions on three corners of a uniformly independent two-by-two rectangle. Choose tau=q^(-1/16); then D=O(q^(-1/16)). Thus (1) gives a uniform O(q^(-1/24)) comparison for every proper product needed in the following inclusion-exclusion. The implicit constant does not depend on masks or vertex sets.

For four edge factors in the single-mask case all equal f, let Z=1_S(L)1_S(L'). In the two-mask case put f_x at both edges of point P and f_y at both edges of point P', and Z=1_U0(P)1_V0(P'). Every proper-subset product of these four factors, multiplied by Z, has at most three occupied corners. Orient the missing corner as the opposite corner of an L-shaped triple, fill other vacant factors with 1, and attach each vertex indicator to its incident outer edge. This uses precisely functions in D1 or D2; the model products agree because each base mask and each vertex indicator is modeled consistently. Four-cycle invariance under the row/column swaps justifies any such orientation.

Write P4 and P0 for the expectation of Z times the product of the four factors or of their complements. Subscripts A and * mean actual four-cycle and independent complete-model sampling. The full degree-four product cancels from the difference P0-P4 by inclusion-exclusion. Comparing the 15 proper terms gives

    |(P4,*-P0,*)-(P4,A-P0,A)| = O(q^(-1/24)).              (7)

This argument works for fractional model factors and does not assert four-edge mixing. Whenever P4,A=0, we get P4,*-P0,*<=O(q^(-1/24)).

## 4. Sharp arbitrary incidence-mask extremum

Take f a C4-free edge mask, so P4,A=0. Let r(L) be its actual incident degree fraction and r*(L) its model degree. Choose S={L:r(L)>1/2}, e(L)=r(L)-1/2 on S, sigma=Pr(S), and mu=E 1_S e. For independent lines L,L', let

    I=E_P p(L,P)p(L',P),
    J=E_P (1-p(L,P))(1-p(L',P)).

Here p=f*. Always I-J=r*(L)+r*(L')-1, and |I-J|<=I+J<=1. On S x S set x=e(L)+e(L') in [0,1] and x*=I-J. The elementary robust inequality

    I^2-J^2 >= x^2-2|x-x*|                               (8)

holds: for x*>=0 use I^2-J^2>=x*^2 and the difference-of-squares bound; if x*<0 use x*(I+J)>=-|x*| and x^2<=x. Averaging the error costs at most 4(tau+D). The main term E 1_S(L)1_S(L') x^2 is at least 4mu^2 by Cauchy-Schwarz. Since mu>=E_e f-1/2, (7) proves density<=1/2+O(q^(-1/48)).

If all line degrees are >=1/2+eta, take S all lines. In place of (8) use

    (I-J)(I+J) >= 2eta(I+J)-|r(L)+r(L')-r*(L)-r*(L')|.

The mean of I is at least (E p)^2>=1/4-O(tau+D) by Cauchy-Schwarz. This implies eta=O(q^(-1/24)). The transpose is isomorphic to Gamma (swap s,v and u,y), so the analogous minimum point degree bound holds.

For sharpness let ell:K->F2 be any binary linear functional with ell(1)=1 and mark edges iff ell(sv)=0. The four values on every cycle sum to ell((s+t)(v+w))=1. Each nonzero slope or point coordinate has exactly q/2 marked edges per vertex; the zero classes have q. This mask has density 1/2+1/(2q) and minimum degree q/2. Theorem A follows.

## 5. Weighted overlap

For W as in Theorem B put f_x=1_(W>x), p_x=E_e f_x. Whenever x+y>=T, the actual all-four product with f_x on the two edges of P and f_y on the two edges of P' vanishes. If p_x+p_y>=1+eta, eta>0, choose the point subsets

    U0={P:c_x(P)>p_x-eta/4},  V0={P:c_y(P)>p_y-eta/4},

where c_x,c_y are actual incident column degrees. Each has mass at least eta/4 by the expectation splitting argument for a [0,1]-valued variable. On U0 x V0 the sum of those two actual column degrees is at least 1+eta/2.

Use the two-mask dense model and weighted (7). For independent points P,P' write

    I=E_L p_x*(L,P) p_y*(L,P'),
    J=E_L (1-p_x*(L,P))(1-p_y*(L,P')).

In this formula p_x*,p_y* are the modeled mask functions, not the scalar p_x,p_y. Again |I-J|<=I+J<=1, I-J equals the modeled degree sum minus one. Applying (8) with x the actual degree sum minus one, and using the model degree error, yields

    P4,*-P0,* >= eta^4/64 - O(tau+D).

Consequently p_x+p_y<=1+O(q^(-1/96)) whenever x,y>=0 and x+y>=T. Integrate with y=T-x from 0 to T; the layer-cake identity gives

    E_e min(W,T) <= (T/2)(1+O(q^(-1/96))).                (9)

The case T=0 has trivial truncated statement. Heavy excess above T is not bounded by (9). In particular, Theorem B should not be read as a bound on unrestricted mean weight unless the discarded excess is negligible.

## 6. Application to mixed quotient-code loads

Use exactly the setting and notation of the arbitrary mixed-assignment companion. Write theta=|X|/q^3, m=q^2/2+1, n=|X|+m, T=R-m. On a bounded-R/n^(2/3) subsequence theta is bounded away from zero and R=O(q^2). Let M_b(z) count mixed products at output z in row b. Every pair of B rows has mixed histogram overlap <=T by the m common star cells. A heavy cell has M_b(z)>T, with at most one owner per output; let p be the total heavy-cell fraction. Let l_on be the fraction of all mixed cells that are light and whose output lies on the designated quotient line of their nonstar row b=(s,u). Set W(L_b,z)=M_b(z) on light incidences and zero on heavy incidences. Thus W<=T and its four-cycle pair-minimum sum is <=T. From (9),

    l_on m|X| / ((m-1)q) = E_e W <= (T/2)(1+o(1)),

hence

    R/q^2 >= 1/2+2theta l_on-o(1).                       (10)

The entirely unrestricted light-mass argument from the preceding companion also gives

    R/q^2 >= 1/2+sqrt(2)theta(1-p)-o(1).                 (11)

Finally the arbitrary-retention AA/private mixing theorem applies to genuine heavy sets, not requiring their location or independence from the AA table. Its uniform high-probability event gives

    R/q^2 >= A theta+p^2/2-o(1), A=203/32.               (12)

Together these prove the general relaxation

    R/n^(2/3) >= max(A theta+p^2/2,
                     1/2+sqrt(2)theta(1-p),
                     1/2+2theta l_on)/theta^(2/3)-o(1). (13)

Under the theorem hypothesis l_on=1-p-o(1), this is exactly the c=2 scalar optimization in the earlier manuscript (but now no typical-center, bounded-degree, or distribution assumptions). For fixed theta the optimal p either is zero when theta>=1/[2(A-2)] (then the optimum over theta is at the boundary), or lies at the crossing theta=(1-p^2)/(2(A-2+2p)). The cube of the relaxed objective along that crossing is

    (203-64p^2+64p^3)^3 / [2048(139+64p)(1-p^2)^2].

For the strict target d=15227/5000=3.0454, clear denominators and prove positivity on [0,1] of the degree-nine polynomial

    P(p)=5000^3(203-64p^2+64p^3)^3
         -2048*15227^3*(139+64p)(1-p^2)^2.

Use the eight intervals [i/n,(i+1)/n] for (i,n) in

    (0,8),(4,32),(20,128),(21,128),(11,64),(3,16),(1,4),(1,2).

They cover [0,1] exactly. If c_r are the ascending monomial coefficients, every degree-nine Bernstein coefficient on each interval is

    sum_(j=0)^k sum_(r=j)^9 c_r binom(r,j)i^(r-j)/n^r * binom(k,j)/binom(9,j).

All 80 are positive; their exact minimum is 2073679644440803435177/5637144576. The [Lean arithmetic file](../sims/MedialIntercept63.lean) checks exact expansion, divisibility of the integer scaling, all 80 strict signs, and exact interval cover with four ordinary kernel decisions (two axiom-free, two propext-only). Positive Bernstein basis summing to one proves P>0. Compactness away from theta=0 and divergence as theta->0 ensure a uniform strict gap above d (or use the positive minimum of P and bounded denominator on the crossing). Thus the o(1) errors do not erase the strict bound. This establishes Theorem C, including the adversarial-mixed quantifier on every AA high-probability event in (12).

The representation-theoretic, dense model, and analytic bridges are proved above, not end-to-end Lean-formalized. The prior reciprocal energy identities have their separate 15-declaration Lean check. No change to the original count, general-medial coefficient, collapse-class coefficient, or minimum-order question. The remaining ways to escape this geometry are substantial off-line light mass, altered AA dependence/features, or a different incidence geometry.

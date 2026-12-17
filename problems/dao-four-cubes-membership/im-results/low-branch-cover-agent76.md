# Low-branch and pencil-support exclusions for regular-triple common septics

Agent 76, 2026-12-15. Issue [#6281](https://github.com/FlareZ123/sniper/issues/6281). Author-level proofs; independent mathematical review and scoped novelty pending. These are restrictions on a still-open positive-degree regime of the externally refuted unrestricted Dao assertion.

## Statements

Let A_1,A_2,A_3,A_4 be pairwise-coprime nonzero homogeneous septics over C, and suppose A_1,A_2,A_3 form a projectively basepoint-free triple. A full relation

    sum_i L_i A_i^3 = 0,     deg L_i=4, L_i != 0

cannot have any of the following properties:

1. The reduced branch divisor of the Kummer cover adjoining cube roots of L_i/L_4 has degree at most four.
2. All irreducible factors of the cubefree parts of the L_i are lines through one common point, with no restriction on the number of such lines. The cubic factors of the coefficients may be arbitrary linear cubes, not necessarily through that point.

More generally, any hypothetical relation has primitive coefficient tuple, and, for d the Kummer branch degree, l=deg lcm(L_1,L_2,L_3), every simple external pair-sum component R of degree c has a lift of degree k=e_R c (indeed every lift), where e_R is its residue-field degree, satisfying

    (34 - 2(d+l)) k <= 6.                                    (1)

Here 1<=k is integral and e_R is 1 or 3. Thus d+l>=14; when d+l<=15, every simple external component is a split line. This necessary condition uses arbitrary weighted basepoints, shared weighted factors, reducible coefficients and singularities.

By the [additive Jacobian theorem](additive-jacobian-agent76.md), the reduced weighted map is dominant, no external curve is contracted, and at least 43 distinct simple external degrees occur across the three pair partitions. In the exact regular-triple residue problem a sparse witness is harmless by two-generator Briancon--Skoda, and noncoprime pairs are covered by [A115](pair-gcd-mixed-degree-agent115.md). Hence the two exclusions apply to every quartic annihilator admitting a representation with the stated coefficient property. This is not a full resolution of the residue implication. The single reduced original-basepoint case and the case with no regular actual triple are not asserted here.

## 1. Kummer surface and loss envelope

Put F_i=L_i A_i^3. Primitivity of the L_i follows from the additive Jacobian theorem. Let pi:X->P^2 be the connected normal Kummer cover of the ratios L_i/L_4, let H denote the pullback of a plane line, and let d be the sum of degrees of its branch primes. At a branch prime the tame inertia is 3; elsewhere it is 1. The canonical formula is

    K_X ~_Q aH,       a = -3+2d/3.

At an unbranched plane prime the four coefficient valuations agree modulo 3 and at least one is zero; hence they are all multiples of 3. At a branched prime pullback multiplies valuations by 3. Thus the rational divisors (1/3)pi^*div(L_i) are integral Weil divisors on X. They are Q-Cartier since three times each is Cartier, and differences are principal (the cube-root ratios).

Take a minimal resolution rho:S->X. On S put D_i=(1/3)(pi rho)^*div(L_i). The four D_i have the same fractional part F, since their differences are integral principal divisors. This effective fractional divisor is exceptional. The effective integral divisors floor(D_i)=D_i-F are linearly equivalent. Let alpha_i be sections with these zero divisors of their common invertible sheaf. They may be scaled so that alpha_i^3 equals the pullback L_i with the common divisor 3F removed. The raw sections alpha_i A_i therefore give a rational map h:S -> Y, Y the smooth Fermat cubic surface sum U_i^3=0, with common numerical line class M=(25/3)H-F. The cube-coordinate map kappa:Y->P^2 is finite; its composite with h is the original weighted map composed with pi rho. Hence h is dominant.

Use here the regular actual triple: Q=max_{i=1,2,3} floor(D_i) (componentwise divisor maximum). Since some A_i with i<=3 is a unit at every point of S, the local equation of Q belongs to the ideal of the raw sections. Moreover

    F+Q = max_{i<=3} D_i
        <= (1/3)(pi rho)^*div(lcm(L_1,L_2,L_3)).

Remove the common fixed divisor Z of the raw sections, and resolve the remaining finite base ideal by point blowups p:S'->S. Write B=sum b_j E_j^* in the total-transform exceptional basis, where the base multiplicities b_j are positive integers. The morphism h':S'->Y has pullback hyperplane class

    M'=p^*M-E,       E=p^*Z+B <= p^*Q.

The inequality follows by pulling back the ideal containment. The relative canonical correction K_p=sum E_j^* satisfies K_p<=B<=E as effective divisors. Pullbacks in intersection formulae below are understood.

The minimal resolution satisfies K_S.C_0<=a H.C_0 for every nonexceptional irreducible C_0. Indeed its discrepancies are nonpositive: K_S.E_j>=0 for each exceptional component by adjunction and minimality, and the negative-definite exceptional intersection matrix with nonnegative off-diagonal entries excludes a nonzero positive part of the discrepancy vector (intersect the discrepancy with its positive part). This is also the argument used in [A50's finite-map theorem](quartic-transverse-kummer-agent50.md).

## 2. Simple lifts and adjunction

An external prime R divides none of the A_i,L_i, hence neither the common weighted gcd nor the Kummer branch. For a simple R in a pair sum, the cover is unramified at its generic point. At each prime above R the two within-pair cube ratios are already cubes in C(R) by the relation; at most one independent cross-pair root remains. Thus the residue degree e_R is 1 or 3. On S' its strict transform C maps onto a Fermat line T, since the two complementary linear cancellation equations of cube roots hold there. It is not contracted, by the external noncontraction theorem and finiteness of kappa. Its multiplicity in h'^*T is one: the pulled back pair-sum vanishes to order one generically on C, and only one of the corresponding nine Fermat lines contains its generic image (all coordinates are nonzero). Put k=H.C=e_R deg R>0.

All the fixed, fractional, and exceptional divisors in Section 1 have no C component; their intersections with C are nonnegative. By projection formula T^2=-1, and multiplicity one gives C^2<=-M'.C. Adjunction gives C^2+K_S'.C>=-2. Hence M'.C-K_S'.C<=2, and therefore

    (25/3-a)k <= 2+F.C+E.C+K_p.C
               <= 2+F.C+2E.C
               <= 2+2(F+Q).C
               <= 2+(2l/3)k.

This proves (1), including weighted basepoint losses; no finite-map assumption is made.

For d=4, l=12, k=3 the endpoints are equal, so F.C=0 and E.C=12. The first three coefficients must be pairwise coprime (l=12). On the normalization of C let beta_i be the zero orders of the raw alpha_i sections and a_i' those of A_i at a point. The base divisor order is min_i(beta_i+a_i'), because after removing E the resolved system is basepoint-free. Some a_i' for i<=3 is zero, so

    min_i(beta_i+a_i') <= max_{i<=3} beta_i <= sum_{i<=3} beta_i.

The total on the left is E.C=12, and the total on the right is 3*(4/3)*k-3F.C=12. Thus there is equality pointwise. At each point at most one of the first three coefficient orders is positive. If beta_i>0 then the image p is a weighted basepoint, only L_i among the first three vanishes there, and A_i(p)!=0 while the other two A_j(p)=0. Here F.C=0 ensures that the orders beta_i are exactly one third of the pulled back plane coefficient orders, including points on a resolution exceptional curve. In particular every intersection with each of the first three coefficient curves must be such a weighted basepoint.

A simple external conic is impossible independently of the cover. On its normalization the two paired A-ratio degrees d_1,d_2 are each <=floor(8/3)=2. The restricted partial derivatives of the original degree-25 pair sum vanish along twice the two disjoint A-pair common-zero divisors. Their residual common line bundle has degree <=48-2((14-d_1)+(14-d_2))<=0. Simplicity gives a nonzero derivative. Hence the degree is zero and all derivatives are scalar multiples of one section. Euler's identity gives a nonzero linear equation on R, contradiction. This uses original basepoint-freeness only, not weighted basepoint-freeness.

## 3. Concurrent branch lines, with arbitrary cube parts

Write L_i=M_i^3 N_i, with M_i a constant or linear form, N_i cubefree, r_i=deg N_i in {1,4}, m_i=deg M_i=(4-r_i)/3. By primitivity every factor of N_i is a Kummer branch prime. Suppose they are all lines through p. Blow up p to S_0=F_1 with classes H_0, E_0, f_0=H_0-E_0, ruling over P^1. The cubefree N_i are binary forms of degrees r_i in the pencil variables. Take the connected smooth curve B' of the field extension adjoining cube roots of ratios of these forms after dehomogenizing by a common pencil variable. Degrees r_i differ by multiples of three, so the cover is the Kummer extension of the ratios as functions on the ruling base; cube parts M_i do not change it. Denote the degree by n. It is divisible by 3: otherwise every residual coefficient exponent would be divisible by 3, incompatible with r_i=1 or4.

On B' each D_i'=(1/3)pi_B^*div(N_i) is integral (inertia 3 at branch, and residual orders all congruent modulo 3 with minimum zero at unbranched points). Their differences are linearly equivalent to (r_i-r_j)/3 times pi_B^*O(1), by the cube-root ratios. The smooth ruled surface X_0=S_0 x_(P^1) B' has projection pi_0, negative section E'=pi_0^*E_0, fiber f', pi_0^*H_0=E'+nf' numerically. Define coefficient root divisors on X_0 by

    pi_0^*div(M_i) + ((r_i-1)/3) E' + pr_B^*D_i'.

All are linearly equivalent (use H_0=E_0+f_0 and the stated differences of D_i'). Three times each equals the pullback plane divisor of L_i minus the common E'. Consequently there are root sections alpha_i of a common line bundle of numerical class E'+(4n/3)f', whose cubes are the pulled back L_i with E' removed. The arbitrary M_i need not be binary. The four alpha_i A_i yield a dominant Fermat map with raw line class M=8E'+(25n/3)f'.

Remove fixed divisors and resolve its basepoints as in Section 1. The original regular triple again ensures E<=Q, with Q bounded by the sum of the first three coefficient root divisors, numerically 3E'+4nf'. The relative canonical correction from the base blowups is <=E. On the smooth ruled surface, K_(X_0/B')=-2E'-nf'. Therefore any strict horizontal curve C lifting an external R, distinct from E', satisfies

    (M'-K_(X'/B')).C
      >= (M-K_(X_0/B')-2Q).C
      >= (4E'+(4n/3)f').C > 0.

For a simple C mapping onto T, projection formula gives C^2<=-M'.C as above. Riemann--Hurwitz on the normalization C->B' of positive degree k_f=f'.C yields 2p_a(C)-2>=k_f(2g(B')-2). Adjunction then implies (M'-K_(X'/B')).C<=0. Contradiction. Thus all simple external R must be vertical: plane lines through p.

There are at most 8 such lines per partition. Choose one paired group i,j in that partition with some A_i(p) or A_j(p) nonzero. On any external simple line, the degree of A_i/A_j is <=1, because its cube is a ratio of quartic sections. The two A-sections have common-zero degree >=6 on the line, all away from p. Distinct lines through p are disjoint away from p, and at each such point the intersection length of the coprime A_i,A_j dominates the common restriction order on the line. Bezout gives 6 times the line count <=49. The three partitions thus have at most 24 simple external degrees, contrary to >=43. This proves Statement 2, strictly extending the binary coefficient property in the regular-triple setting.

## 4. Four nonconcurrent branch lines

If all branch factors are among four distinct lines spanning the three-dimensional space of plane linear forms, take the auxiliary complete root cover in P^3 with coordinates u_1,...,u_4:

    u_4^3 = a u_1^3+b u_2^3+c u_3^3,

where the first three line equations are independent and the fourth is their indicated combination. The map to P^2 by their first three cubes has degree 27, is finite, and is unramified away from the four lines. Let h_X denote the hyperplane class of this cubic surface; the pullback of a plane line is 3h_X. The surface is smooth if a,b,c are nonzero, or a cone over a smooth plane cubic if exactly one is zero (at least two are nonzero by distinctness). In either case it is normal, K_X=-h_X, and the minimal resolution has K_S.C<=-h_X.C for nonexceptional C. In the cone case one blowup of the vertex resolves it and has discrepancy -1.

Every L_i pulls back to a cube of a degree-four section on this cover: use the cube parts M_i and the coordinate roots of the line equations. Thus on the resolution the raw Fermat map has line class 25h_X. Its fixed and basepoint divisor E is bounded by the sum of the first three coefficient root divisors, of class 12h_X, with canonical blowup correction <=E. For each simple external lift C, the same adjunction proof gives

    26 k_X <= 2+24 k_X,    k_X=h_X.C>=1.

Consequently k_X=1, and the image of C on the cubic covering surface is a line. If the surface is smooth, its 27 lines bound the total simple external degree: the preimage of the union of such plane curves has degree 9 sigma_ext on the cubic (intersection with h_X), so 9 sigma_ext<=27. If it is a cone, every line passes through the vertex (projection from the vertex would otherwise give a line in the smooth cubic plane section). Its image under the cube map is a line through the image p of the vertex, the triple concurrence point. Section 3's Bezout bound gives sigma_ext<=24. Both contradict sigma_ext>=43. For three nonconcurrent branch lines one can use the same construction with an additional general fourth line; at most one external simple degree could lie on that extra line, still leaving a contradiction. All-concurrent cases were already handled in Section 3.

## 5. All remaining branch-degree <=4 cases

Since the coefficient tuple is primitive, its nonbranch exponents are multiples of 3, and its cubefree parts have degrees 1 or 4. A prime of degree 5 or more cannot occur. For branch degree <=4 the only possible multisets of irreducible branch degrees are

    (1,1); (1,1,1); (1,2); (1,1,1,1); (1,1,2); (2,2).

Indeed a single line divides every coefficient; a single conic must occur squared in every coefficient; a single cubic cannot supply degree 1 or4; a single quartic divides every coefficient; with a cubic and a line, every coefficient must contain the line. Degree zero would make all coefficients cubes, impossible in degree four. These exclusions also follow by the finite companion enumeration. The all-line cases were excluded above. In the two-conic case every coefficient is one of the products of the two conics of total exponent 2, so l<=8, contradicting (1).

For the conic-plus-line case, d=3 and l<=12, so k=1 by (1). For conic-plus-two-lines with l<=11, again k=1. In either case R is a split line. At each point of R the vector of orders of L_i/L_4 modulo 3 vanishes. Each irreducible branch prime has nonzero vector, and primes off the branch have zero vector. A point on R intersecting just one branch component with order 1 or2 cannot therefore occur.

For a smooth conic C_0 and one branch line, all conic intersections on a split line must occur at its intersection with the branch line; thus it is tangent to C_0 there, giving at most two lines. For a conic and two branch lines x=0,y=0, if their intersections on R are distinct, each must lie on C_0 (otherwise it is a singleton of order 1). There are at most four chords joining these two finite sets of at most two points. If they coincide at p=(x=y=0), all intersections with C_0 must occur at p, giving at most its one tangent. Thus at most five split lines.

It remains only d=4,l=12, branch support C_0,x,y (one irreducible conic and two lines). The first three coefficients have disjoint support and each has a nonempty cubefree part, hence after permutation they are

    L_1=C_0^2,  L_2=x M_2^3,  L_3=y M_3^3

for linear M_2,M_3 (which may equal x,y respectively). L_4 cannot contain C_0: otherwise restriction to C_0 gives a two-term relation with the last two surviving terms L_2 A_2^3,L_3 A_3^3. They are nonzero on C_0, since vanishing of one would force both A_2,A_3 divisible by C_0. It would make x/y a cube in C(C_0), although that nonconstant function has degree at most 2. Contradiction.

Now k<=3 by (1). The k=1 split lines have the five-line bound; k=2 would mean a simple conic, impossible by Section 2. If k=3, equality in the loss envelope holds, and Section 2 shows that every intersection with C_0 must project to a weighted basepoint p where L_1 alone of the first three vanishes and A_1(p)!=0, A_2(p)=A_3(p)=0. At that point x,y are nonzero. Since L_4 has no C_0 factor and all its noncube factors are x,y, it is locally a unit times a cube. At a weighted basepoint F_4 vanishes, hence has order >=3. Also F_2,F_3 have order >=3, while F_1=C_0^2 A_1^3 has order exactly 2 (C_0 smooth). The syzygy is impossible in the local ring. Such an intersection necessarily exists, since C_0 has positive degree and the lift maps to a curve not contained in it. Thus no k=3 lift exists. Altogether sigma_ext<=5, contradiction. Statement 1 follows.

## Reproducibility and residual scope

The eleven scalar statements in [DaoLowBranch76.lean](../sims/DaoLowBranch76.lean) compile on Lean 4.36.0-rc2 with --trust=0, --error=hasSorry and warnings-as-errors, and replay with leanchecker. Their axiom lists contain only standard axioms (propext, Quot.sound, and Classical.choice for two statements). [The exact support-profile enumeration](../sims/check_low_branch76.py) independently enumerates the necessary cubefree exponent patterns through branch degree four. The geometric steps (normal Kummer surfaces, resolution, adjunction, Riemann--Hurwitz, and the local equality argument) are not formalized by these scalar certificates.

The outstanding regular-triple case has branch degree >=5, nonconcurrent support, and d+l>=14. The theorem does not impose a weighted-basepoint-free hypothesis; however it does not yet exclude arbitrary branch degree up to 16. The main obstacle to extending (1) is the degree of the coefficient-root basepoint loss, which must be substantially reduced for larger branch support.

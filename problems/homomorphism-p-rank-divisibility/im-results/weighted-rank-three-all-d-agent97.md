# Complete moment classification for binary sign support of rank at most three in every ambient dimension

Agent 97, 2026-12-12, issue #4273. Author-level quantitative companion theorem to Wang (4.1), no change to the original-problem count. This closes the arbitrary-primary-shape, moment-deficient rank-three gap isolated in the [preceding weighted-profile envelopes](weighted-dependent-rank-four-envelope-agent97.md), including the explicit asymmetric six-factor example there. Independent review and external novelty assessment are pending.

## 1. Statement

Let P=C_2^d, d>=3, n=2^d and c=binom(d,2). Let N be an arbitrary finite abelian odd-order P-module, written as sign isotypes N_{ell,chi}, including the trivial character. Suppose the nonzero sign support spans V<=P* of dimension at most three. For every odd prime ell=3 mod 4 and h>=1 define the primary-height moment

    m_{ell,h}=sum_chi (number of cyclic summands of N_{ell,chi}
                      of height >=h mod 2) chi,
    D_N=span{m_{ell,h}}, epsilon=1 if dim D_N=3 and 0 otherwise.

Set G=N semidirect P, and let nu_G(r) be the minimum v_2 |Hom(G,H)| over all finite groups H of elementary abelian 2-rank exactly r.

**Theorem.** For every integer r>=0,

    nu_G(r)=min(r, r-floor((r+epsilon*(2^(d-2)+1))/n)+c).       (1)

Thus the first strict saving is (c+1)n-(n/4+1) if the moments span rank three, and (c+1)n otherwise. No target solvability, normality or nilpotency assumptions enter. The d=3 case was proved in [A13's weighted rank-three theorem](weighted-dependent-binary-rank-three-agent13.md), blob f13a289f180efef1c24db11170904bf17c65e9fa. The new proof is for every d>=4. Its two new components are a graded exterior-algebra splitting theorem at the sharp radical budget, and a determinant cancellation on unordered injections of cyclic primary factors. The latter handles an arbitrary number of independent target switches rather than only a single transposition.

For example, take simple source factors at prime 3 with character e1, at 7 with e2, at 11 with e3,e1+e3, and at 19 with e1+e3,e2+e3. The support has rank three, the color symmetry is trivial, and the moment span has rank two. The previous profile lower and cyclic upper envelopes were (c,n/4) versus (c,0); the exact answer is now (c,0), first saving112 at d=4,352 at d=5,1024 at d=6.

## 2. Pinned group-orbit and radical inputs

We use the variable-weight invariant-core orbit formula of [A13 weighted rank three](weighted-dependent-binary-rank-three-agent13.md), section 2, and [A97 saturated normalizer](saturated-normalizer-rank-four-agent97.md), blob 709c1c5aa9ee3ce73dcea580ba4055fbe477913f, section 2, based on the affine lemma in [A13 dependent binary](dependent-binary-rank-four-agent13.md), blob 7058d1abbf42b63eabef82088227bfad46bee15c. The following is the precise input needed.

For a maximum elementary abelian E<=H of rank r, let K be the image of N, k the total number of primary cyclic slots of K, kappa conjugation on K, and A the action image of P, rank j<=3. Write e(alpha) for the number of alpha-equivariant epimorphisms N->K, and E_A=sum_{alpha:P onto A}e(alpha). Let T be the largest phi(P)-invariant subgroup of E intersect the normalizer of the pair (K,A), U=ker(kappa|T), C=kappa(T), W=C intersect A, D=C intersect the centralizer of A in Aut(K). Write u=dim U,w=dim W,h=dim C/D,z=dim D-w; dim T=u+w+h+z<=r. T0=preimage W in T is an extension of U by a trivial P-module W, with affine labels gamma+S0, where S0 is the cocycle image in Hom(P,W). Write v=v_2 N_A, N_A the number of onto labels in this translate, delta=u-dim Z^1(P,U), q=u-n delta>=0. Empty strata are discarded. Precomposition by GL_d gives valuation on a faithful full orbit

    r-w-h-z-delta+c-binom(j,2)+v+v_2 E_A.                  (2)

The nonfaithful strata are divisible by 2^r. The same formula holds when an additional conjugation label, e.g. a torus, is included in the outer stabilizer. Since AD is elementary abelian, j+z<=k. Free postcomposition gives

    v_2 E_A >= v_2 |C_Aut(K)(A)| + v_2 |N_Aut(K)(A)/C_Aut(K)(A)| >= k+h.

The affine inequality for j<=3 is

    w+h+delta-v <= floor((u+w+h)/n)+1.                     (3)

For j=0 use w=h=v=0 and delta<=floor(u/n). In particular all j<=2 orbits have valuation at least a=r-L+c, where r=nL+s, 0<=s<n, except that the nonfaithful strata are bounded by r. For j=3 the same bound is a-1; equality in a faithful orbit requires

    h=0, k=3+z, v_2 E_A=k, w+delta-v=L+1.                  (4)

Call such an orbit critical. We need only L>=c; otherwise a-1>=r. The centralizer of A in a critical pair has elementary abelian Sylow 2-subgroups of rank k, and normalizer quotient of odd order, by the displayed weight bound.

For an extension with the equality (4), the module-only equality reduction from [A39 scalar threshold](tagged-sharp-scalar-threshold-agent39.md), section 3, and the radical bounds in [A39 binary general](tagged-binary-general-agent39.md), blob 44202af9c92be99483f04268b9c5a6f64ed75811, sections 2-6, give the following. Nonzero invariant lifts in W are impossible in the critical subextension. Use the regular injective embedding of U and the Frobenius annihilator of its quotient to form a module over

    R=F_2[x_1,...,x_d]/(x_i^2)=Lambda(X), dim X=d,
    n=dim R, m=(X), omega=x_1 ... x_d.

Its top is W*, its radical length is at least (n-1)w-q, and omega kills the module. Its first layer E1=mM/m^2M, with derivative beta:X times W* -> E1, is dual to S0. Passing to associated grading preserves the first layer and radical dimension. Put K0=ker(P->A/W) under gamma; dim K0=d-3+w. There is a subspace Y of the top of dimension l=1 or 2, such that beta(K0,Y)=E1, v=l-1, and its R-span contains the entire radical. The bounds for the radical length D are

    D <= Q=n/4+1            if v=0,
    D <= n+Q                if v=1.                        (5)

These bounds and their equality reduction are module-only, permitting affine shifts and dependent characters. We will apply (5) also to graded modules with the same first layer and generating property, because those are exactly the hypotheses of the A39 radical arguments. In the free two-generator case e=dim E1=2d, w=3, v=1, A39 section 6 proves more specifically that quotienting by the R-span of a generic top line (over the rational function field in its coordinates) leaves first layer of dimension d and radical length at most Q. Indeed the squarefree product of determinant factors of the two-plane derivative has Pluecker degree >=3 by its odd two-plane count; after the generic top quotient it gives a generic cyclic operator of minimal polynomial degree >=3, and the exterior invariant-factor bound gives Q. This intermediate bound does not require the strict inequality D>n+Q used in A39's contradiction proof.

We will use two other algebraic inputs explicitly. A39 section 3 shows that the exterior ideal generated by x wedge F(x), for a nonscalar linear endomorphism F of a u-dimensional space, has dimension at least 2^(u-1)-1. More precisely, if its ascending invariant-factor degrees are a_i, i=1,...,t, then the radical dimension of the quotient exterior algebra is sum_i a_i 2^(t-i); if the minimal polynomial degree is at least R0, this is at most 2^(u-R0+1)+R0-2. Equality for R0>=2 occurs only for degree list (1,...,1,R0), as splitting any other list strictly improves the bound. Finally, the following independent published linear algebra theorem is used: C. de Seguins Pazzis, "Range-compatible homomorphisms on matrix spaces", Linear Algebra Appl. 484 (2015), 237-289, DOI 10.1016/j.laa.2015.06.024, Theorem 1.2 (arXiv:1307.3574). A linear map f on a subspace L of Hom(K^p,K^d) satisfying f(M) in im M for all M in L is evaluation at a fixed vector if codim L<=2d-3 over fields with more than two elements (<=2d-4 over F_2). We use only p=2 and codim <=d, with d>=4. All descent from extension fields is by solving linear equations over the base field.

## 3. A determinant cancellation for primary-slot injections (new)

Here dim V=3 and dim D_N<3. Let D0=F_2^k be the full sign torus of a fixed primary cyclic decomposition of K, and let F<=D0 be any codimension-three subspace. Put pi:D0->D0/F. Suppose m0 disjoint pairs of target slots have identical prime and height, and for each pair (i,j), e_i+e_j belongs to F and the coordinate-sum functional e_i*+e_j* vanishes on F. Then

    sum_{alpha:P->D0, pi alpha onto} e(alpha) = 0 mod 2^(k+m0+1).        (6)

Here e(alpha) is the equivariant epimorphism count; positive labels have all their coordinate covectors in V. The pair swaps preserve the quotient and act freely on qualifying labels: each coordinate sum descends to a nonzero quotient functional, so its evaluation on an onto label is nonzero and the two rows are distinct. Hence it suffices to show that the sum of e(alpha)/2^k over label orbits of the full product of the m0 swaps is even.

Order target slots of each prime by nonincreasing height. Write f_t for a slot's label, M_t(f) for the number of source cyclic summands at that prime of height >=h_t with label f, and C_t(f) for the number of earlier same-prime target slots with that label. Reduction modulo the odd prime counts the epimorphisms by nested row spaces:

    e(alpha) = (odd lift factor) product_t (ell_t^M_t(f_t)-ell_t^C_t(f_t)).

If an epimorphism is impossible its count is zero. When any target prime is 1 mod4 all normalized weights are even, giving (6). Otherwise all target primes are 3 mod4 and the parity of the normalized weight is the parity of the product of M_t(f_t)-C_t(f_t). This product counts exactly the injections of target cyclic slots into source cyclic slots, with the same prime, same character and source height at least target height. To see the product, assign rows in the prescribed order, so all earlier assigned same-character slots remain eligible at the current height. No actual isomorphism of source summands is asserted: the injection representation is a parity identity. The zero-count cases agree. Dropping the requirement of preassigned labels, every injection induces its row label tuple. Therefore the sum over label orbits of the normalized parity equals the number modulo two of injections, modulo the m0 target pair swaps, whose induced quotient label is onto. Each qualifying label orbit contributes its injection count because the target action on qualifying labels is free.

Choose nonzero p in V* annihilating the moment span. At every exact source height and every prime 3 mod4, the number of cyclic summands with chi(p)=1 is even: subtract successive primary-height moments. Pair these source slots arbitrarily at each prime and exact height. The disjoint swaps of these source pairs act on all height-compatible injections modulo target swaps. They need not preserve the qualifying labels, so weight each injection orbit point by the determinant of its quotient label, evaluated on V*. Work over F_2, choosing first basis vector p in V*. The determinant is exactly the onto indicator; it is unchanged by the target swaps.

Fix an injection modulo target swaps. Its source-swap stabilizer is generated by those swaps whose two slots are both unused or both assigned within a single unordered target pair. Indeed source slots are distinguishable, injections are injective, and compensation by target swaps can only interchange the two assigned source slots of that same pair. All other source swaps are independent free parameters in this orbit. For an active source pair t let a_t be the sum of quotient columns pi(e_i) at the target positions occupied by its one or two source slots; write Delta_t for the sum of their source characters. Swapping the pair changes the quotient-label matrix by a_t tensor Delta_t, where Delta_t(p)=0. Inactive pairs contribute zero to the p-column: if used in an unordered target pair, its two quotient columns are equal. Every slot of p-value one belongs to one source pair, so the first column of every matrix in the orbit is a=sum_t a_t over the active pairs.

The determinant of M+sum_t eps_t a_t tensor Delta_t is multi-affine in these Boolean parameters: selecting the same rank-one update twice in the column expansion yields zero. Summing over the orbit extracts the coefficient of the product of all active eps_t. In each term of this coefficient, every a_t is used as a column, in addition to the first column a=sum_t a_t, so the determinant vanishes. If there are no active pairs, the first column is zero. If there are too many active pairs, the coefficient is zero by degree. Thus every source-swap orbit has even total determinant. This proves (6).

In particular, for m0=0, this proves cancellation for every complement of F simultaneously. It also recovers the m0=1 identity in A13 section 4, and works for any number of disjoint target switches satisfying the two stated conditions, any cyclic primary heights and trivial isotypes.

## 4. Graded splitting: strict cubic budget

We isolate the required linear algebra. Work in a graded R-module M killed by omega, with top V_A direct sum Z, dim V_A=w<=3, dim Z=t>=1. Let M_A=M/RZ, D and D_A be the respective radical lengths, and J=ker(R tensor Z -> RZ). Its dimension is

    dim J=(n-1)t-D+D_A.                                      (7)

Let L_A be the degree-one relation space of M_A, a subspace of X tensor V_A. If J has no degree-one part, the degree-one relation space of M is the graph of a linear map f:L_A->X tensor Z. We want f to be local in the following sense:

    f(r)=(I_X tensor theta)(r) for some linear theta:V_A->Z.    (8)

Then change the chosen top lifts of V_A by theta. The degree-one relations have no components in Z, so the dual first layer has all Hom(X,Z*) directions independently of the others. This is a first-layer splitting only; higher relations need not split.

A homogeneous nonzero degree-a exterior element generates an ideal of dimension at least n/2^a. For any nonzero monomial term, multiply by all squarefree products of the complementary variables; the coefficient on the chosen variable set makes the products independent. The same lower bound applies to a nonzero coordinate projection of a vector-valued relation ideal. Hence dim J<n/4 rules out degree-one and degree-two relations in J.

We need a stronger bound on cubic graph obstructions. Let F,G be linear endomorphisms of X, and consider the ideal I generated by x wedge F(x) wedge G(x) over an infinite extension field. If some triple wedge is nonzero, then

    dim I >= n/4-1.                                          (9)

Indeed choose x0 with x0,Fx0,Gx0 independent and call these e1,e2,e3. Extract the linear coefficient in t from the cubic expression at e1+t y. Modulo e1 it is y wedge e2 wedge e3 for all y in a complement W' of their three-space. Thus the image of I in R/(e1) has dimension at least 2^(d-3)-1. Its kernel contains the ideal of e1 e2 e3, of dimension 2^(d-3). Sum the dimensions. All coefficients are legitimate relations over the extension field: polynomial evaluation is performed there, and coefficients are obtained by interpolation. Dimension is unchanged by scalar extension.

Suppose now dim J<n/4-1, and the radical of M_A is generated by one top y0, with beta(K0,y0)=E1, so beta(-,y0) is onto. For each further top z, consider the relation subspace L_z supported on y0,z, whose codimension in X tensor span(y0,z) is e=dim E1<=d. Each coordinate of f on L_z is range-compatible. For a rank-one relation r, multiplication by its common variable kills the projected relation, and any extra component not in its line gives a nonzero quadratic element of a projection of J, impossible. For a rank-two relation, write r=F(x)y0+x z with x nonzero; choose a linear F lifting beta(-,z) through beta(-,y0) and taking the required value at x. This is possible since the latter map is onto. The entire graph r_x=F(x)y0+x z is in L_z. If an extra coordinate of f(r_x) lies outside span(x,Fx), multiplying the lifted relation by x wedge F(x) generates the cubic obstruction (9) in that coordinate projection of J, impossible. Thus all rank-one and rank-two relations in L_z are range-compatible. Apply the published theorem in section 2: f on each L_z is local coordinatewise.

These local expressions have a common coefficient on y0. If ker beta(-,y0) is nonzero this follows immediately by comparing their values on a nonzero one-top relation. If that kernel is zero then e=d and, as beta(K0,y0) is onto, dim K0=d, w=3. Write the two other derivatives as F_1,F_2 after identifying E1 with X. When the critical label count is odd, I,F_1,F_2 are linearly independent: the parity of the onto count is sum_{a,b,c in F_2} det(a I+b F_1+c F_2), by counting kernel vectors of each affine row map; a dependence pairs the determinant values and makes the sum even. For each coordinate of f, write its graph expressions G_i=a_i F_i+b_i I and similarly for the graph corresponding to their sum F_1+F_2. Since G_1+G_2=a_12(F_1+F_2)+b_12 I and the three matrices are independent, a_1=a_2=a_12. Thus the expressions are local with one common coefficient on y0. The whole relation space is generated by the two-top graph relations and the one-top kernel relations, proving (8). When w=1 only the one-top kernel occurs. This proves strict-budget splitting for the odd one-generator critical case. We will also use the simpler two-top version without any odd-count assumption: if w=2 and one top generates the first layer, the whole relation space is one L_z and the same range-compatibility theorem gives (8) directly.

## 5. Tight cubic budget: the odd one-generator case

For the critical application in section 7 below, the only non-strict case with extra tops is

    t=z=1, h_g=0, s=n-1, dim J=n/4-1, D_A=Q=n/4+1, v=0.     (10)

Here z denotes the centralizer surplus and h_g the global torus permutation rank. We prove (8) in this case as well.

### 5.1 Equality structure of the cyclic radical

The proof of A39's one-generator bound (section 4 of the binary general note) gives a useful equality structure. Write B=R y0 for the cyclic module generating the whole radical of M_A. Identify it with a quotient exterior algebra. Its degree-one space has dimension e<=d. Let Z0 be the subspace of degree one annihilating every other degree-one element, dimension a0, and let U0=E1/Z0, dimension u0=e-a0. Then D_A=a0+D_core, where the core B/(Z0) has no nonzero isolated degree-one element. The parity-determinant argument of A39 gives distinct-factor degree at least u0-d+3 for the generic compatible endomorphism of the core, and hence the invariant-factor dimension bound in section 2.

If u0<d-2, the elementary bound D_A<=d-u0+2^u0-1 is strictly below Q for d>=4. If u0=d-1, equality would require e=d, a0=1, minimal polynomial degree exactly two and invariant-factor degrees (1,...,1,2). If u0=d, equality would require a0=0, minimal polynomial degree exactly three and invariant-factor degrees (1,...,1,3). To see the equality requirements, the bound 2^(u0-R0+1)+R0-2 strictly decreases with R0 through the possible range, and the invariant-factor splitting improvement is strict unless the listed degree pattern occurs. In either case there is at least one degree-one invariant factor, all such factors are the same (T-lambda), and there is a largest cyclic block of degree R0>=2 divisible by T-lambda. Its nonzero (F-lambda I) image is isolated in the exterior quotient: within that cyclic block all exterior squares over K[T] vanish, and across the other blocks balancing moves T-lambda to their annihilator. Equality of dimensions makes the core exactly this exterior quotient, contradicting the absence of isolated elements, which persists after scalar extension. This also covers irreducible or repeated factors in the largest block, because the degree-one invariant factor divides it.

The sole possibility is u0=d-2, a0=2, e=d and the core is the full exterior algebra on d-2 variables. Thus w=3, K0=P, and the cyclic module B has full degree-one space X with its entire quadratic ideal Z0 wedge X for a two-space Z0<=X. The two other top derivatives F_1,F_2 can be shifted by scalar multiples of I so that im F_i lies in Z0: the relations x wedge F_i x project to zero in Lambda^2(X/Z0), which forces a scalar action modulo Z0 (and preservation of Z0). Choose this basis change over F_2. Write A_i=F_i|Z0. The odd label count is

    1=sum_{a,b,c in F_2} det(a I+b F_1+c F_2)
     =det(A_1+A_2)+det A_1+det A_2.                         (11)

The last identity follows from the block form and a^(d-2)=a on the binary cube. Call this the nonzero mixed determinant condition. It implies A_1,A_2 independent, at least one nonscalar, and their images span Z0. Also I,F_1,F_2 are independent.

### 5.2 Equality structure of the cubic ideal

We strengthen (9) at equality. If the ideal of the cubic graph wedges x wedge F(x) wedge G(x) has dimension exactly n/4-1, then its degree-three part is

    U_2 wedge U_2 wedge X                                  (12)

for a two-space U_2<=X over the extension field. Moreover F and G each induce a scalar modulo U_2.

Use the coordinates e1,e2,e3,W' in the proof of (9). Equality means the image modulo e1 is exactly the ideal of e2e3 times the positive radical of Lambda(W'), and the kernel exactly the ideal of e1e2e3. For y in W', the extracted cubic coefficient is

    r'_y=y e2 e3 + e1 F(y) e3 + e1 e2 G(y).

Multiplying by y gives an element of the kernel. Its components in e1e3 Lambda^2(W') and e1e2 Lambda^2(W') must vanish separately. Therefore the W'-projections of F,G are scalar on W' (every vector is an eigenvector); call the scalars a,b. Thus r'_y modulo e1e2e3 equals (e2+a e1)(e3+b e1)y. The degree-three part has dimension exactly d-2 by the projection and kernel equalities, and these derivatives together with e1e2e3 span it. This proves (12), with U_2=span(e2+a e1,e3+b e1).

For generic x the nonzero decomposable triple wedge has support containing U_2, so span(x,Fx,Gx)=span(x,U_2). The identity pi_U(x) wedge pi_U(Fx)=0 holds identically, and similarly for G. Since the quotient dimension d-2>=2, evaluating this identity at x and x+u for u in U_2 shows that F,G preserve U_2; their induced endomorphisms have every vector an eigenvector and hence are scalar. The two-space in (12) is unique, as the intersection of supports of all nonzero decomposable elements of the degree-three space.

### 5.3 Excluding a nonsplit extra direction

Let y' generate the single extra top. The degree-one relation lifts are

    x y_i + F_i(x)y0 + G_i(x)y'=0, i=1,2.

Suppose (8) fails. Then on at least one of the three two-top graphs corresponding to F_1,F_2,F_1+F_2 the extra derivative is not local; otherwise independence of I,F_1,F_2 gives common coefficients as in section 4. Change the two other top basis vectors so this graph is i=1. Work over an infinite extension; nonlocality persists by linear-system descent. No quadratic obstruction is possible since dim J=n/4-1. A nonlocal graph thus has a nonzero cubic wedge, by the range-compatibility theorem; otherwise every graph relation is range-compatible. The graph ideal has dimension at least n/4-1 and lies in J, so equals J. By (12) its degree-three part is U_2 wedge U_2 wedge X, and F_1,G_1 are scalar modulo U_2.

Any of the three graphs with nonzero cubic wedge has the same ideal J, hence both its matrices are scalar modulo the same U_2. If its cubic wedge is zero, its G is a linear combination of F and I, by the rank-one obstruction and range-compatibility. Suppose F_2 were not scalar modulo U_2. Then F_2 and F_1+F_2 would both be local graphs. Writing G_2=a_2 F_2+b_2 I and G_1+G_2=a_12(F_1+F_2)+b_12 I and using that G_1,F_1 are scalar modulo U_2 forces a_12=a_2. This would make G_1 local, a contradiction. Consequently both F_i are scalar modulo U_2, and both G_i are too.

Since im F_i<=Z0 and the images span Z0 by (11), we have U_2=Z0 unless Z0 maps onto X/U_2. In that exceptional possibility, necessarily d=4 and Z0 is complementary to U_2. A scalar action of F_i modulo U_2 then gives a scalar restriction A_i on Z0, contrary to (11). Hence U_2=Z0. Subtract the scalar quotient action of each G_i by changing the lift y_i by a multiple of y'; we can assume im G_i<=Z0.

For p in Z0 wedge X, the degree-two relation p y0 in M_A lifts to T(p)y' in M, with unique T(p) in Lambda^2 X because J has no degree-two part. The linear map T satisfies

    T(x wedge F_i x)=x wedge G_i x,
    x T(p) in J_3 whenever x p=0.                          (13)

Choose a complement W' to Z0. For z in Z0 and w in W', use p=z wedge w. Multiplication by z in (13) rules out any Lambda^2 W' component of T(p), because J_3=Lambda^2 Z0 wedge X. Multiplication by w rules out any Z0 tensor W' component except Z0 tensor span(w). Varying w and using linearity shows that this component is M0(z) wedge w for a fixed linear map M0:Z0->Z0. Also T(omega_Z0)=t0 omega_Z0: at least one A_i is nonscalar, so for some z in Z0 the first identity (13) has z wedge F_i z nonzero and its right side lies in Lambda^2 Z0.

For x=z+w with w nonzero, compare Z0 tensor W' components of (13). They give G_i x=M0 F_i x, hence this holds for all x by linearity. On Z0, the same equation gives that (M0+t0 I) A_i is scalar I for both i, since z wedge (M0+t0 I) A_i z=0 for every z. If M0+t0 I has rank one, the scalar matrices must be zero and both A_i have image in a common line, violating (11). If it has rank two, both A_i are multiples of its inverse, also violating (11) in characteristic two. Thus M0=t0 I, giving G_i=t0 F_i (up to the scalar shifts already removed). This is local with common coefficient and contradicts our assumption. This proves tight-budget splitting. The argument is valid over the extension field and descends because (8) is a linear system over F_2.

## 6. The two-generator critical case

We prove a structural improvement of A39's v=1 argument that is needed for surplus splitting. Let M_A have top dimension w<=3, radical D_A>n, and the critical two-generator data beta(K0,Y)=E1, dim Y=2, v_2 N_A=1. Then

    w=3, dim E1=2d.                                        (14)

Let R1 be the degree-one relations on the two generating tops y1,y2. By the linear-pair lemma in A39 section 5, if dim R1>=2 and they are not all rank-one in one common top direction, their generated ideal in R^2 has dimension at least n, forcing D_A<=n-2. Otherwise R1 is zero, consists of rank-one relations in a common direction, or is one rank-two line.

In the common rank-one case, with t1>=1 relation directions, the initial quotient is R/(t1 independent variables) direct sum R/(omega), of radical length n+2^(d-t1)-3. The extra homogeneous kernel has dimension strictly below n/2-3 because D_A>n. The derivative of any other top on the full second degree-one block must be scalar: otherwise the projected exterior ideal x wedge F(x), modulo omega, has dimension at least n/2-2, exceeding the kernel budget. Subtract this scalar multiple of the second top. There is then an independent free full row of covectors in the affine label space. For fixed independent other w-1 rows, the number of completions is 2^(d-dim K0)(2^dim K0-2^(w-1)), divisible by four because d-dim K0+w-1=2. Dependent other rows give zero. This contradicts v=1.

For one rank-two line, put it in the form x1 y1+x2 y2, S=span(x1,x2), W' a complement of dimension m=d-2. The initial quotient B0 is Lambda(W') tensor C with C0 of dimension two, C1 of dimension three, and all S-products on C1 zero. Multiplication by x1 on C0 is injective. Its radical length is 5n/4-2, so the extra kernel K has dimension strictly below n/4-2. Also e=2d-1 implies dim K0=d and w=3. Let U' be the projection of K onto Lambda(W') tensor C0 modulo the S-generated part. Multiplication by x1 injects U' into K intersect the C1 part; hence dim K>=2 dim U'. As in A39 section 5.2, the projected two W' endomorphisms of the third top must be scalar, else the projected derivative ideal has dimension >=n/8-1 and dim K>=n/4-2. Subtract their scalar multiples of y1,y2. Polarizing the square-zero relation between s in S and x in W' similarly shows the W' tensor C0 part of beta(s,z) vanishes: any nonzero vector would give the ideal x wedge a of dimension n/8-1 in U'. Thus the third derivative beta(-,z) takes values entirely in C1. A further improvement is that beta(s,z)=0 for s in S. Indeed polarization now gives x beta(s,z)=0 for every x in W', because S kills C1. If beta(s,z) were nonzero, K would contain its product with the positive radical of Lambda(W'), of dimension n/4-1, impossible.

Fix the three C1 dual parameters. The third row is then fixed, and the two generating rows vary independently by the space ann(S) of dimension m>=2. If the third row is zero, no full rank is possible. If it is nonzero in ann(S), quotienting by it gives a multiplicity four. Otherwise its restriction to S is nonzero, and in the quotient by that row the varying space has codimension one. Two cosets of this space have independent ordered completions divisible by four unless both cosets are the space itself: in that case the number is (2^m-1)(2^m-2), congruent to two mod four. This follows by counting nonzero first vectors and excluding their span for the second; the other cases give 2^m(2^m-1). The third row's restriction to S is fixed independently of the three C1 parameters because beta(S,z)=0. For a fixed nonzero such restriction, the condition that each generating row restricts proportionally to it consists of two independent linear equations in the three C1 parameters: the two rows have coordinates (c,a),(b,c) up to arbitrary fixed affine shifts, and the three nonzero restrictions (1,0),(0,1),(1,1) give respectively two coordinate equations or a=c+constant,b=c+constant. Thus exactly two parameter choices contribute the value two modulo four. Total count is zero modulo four, contradicting v=1. This eliminates the rank-two-line case. R1 is zero, so e=2d, and beta(K0,Y)=E1 implies w=3. This proves (14).

Now suppose M is an extension by extra top space Z as in section 4 with

    dim J <= n/4-1,
    D >= (n-1)t+2n-s+z+h_g,  s<=n-1, z>=1.                (15)

The first layer of M_A has the free two-generator data (14). Extend scalars to the rational function field of a generic top y in V_A. Quotient M and M_A by their respective R y submodules, keeping the t extra tops. Denote the new radical lengths by D',D_A'. Section 2's generic cyclic bound gives D_A'<=Q and first layer of dimension d, generated by one of the two remaining tops. Since omega kills M, a cyclic top submodule has radical at most n-2, so D'>=D-(n-2). Therefore the new extra-block relation kernel J' has dimension at most

    (n-1)t-D'+D_A'
       <= Q-n+s-z-h_g-2
       <= n/4-z-h_g-2 < n/4-1.

In particular it has no linear relations, and the strict two-top splitting of section 4 applies. Its local map on the projected relation space descends to a local map on the original relation space over the extension field: projection dropping y sends each original relation r to r', and f'(r')=f(r) by uniqueness of the extra component. Composition of the evaluation map with V_A->V_A/<y> is the desired theta. Descend to F_2 by solving the linear system (8). This completes the two-generator surplus splitting.

## 7. Free directions in every critical augmented orbit

Assume dim V=3 and dim D_N<3. The normalized injection cancellation (6) with k=3 and no pair shows v_2 E_A>=k+1, so no k=3 critical pair exists. Every critical pair has surplus z=k-3>=1. Augment each rank-three homomorphism by a choice of rank-k elementary abelian sign torus D0 containing A in Aut(K). For a critical pair the number of choices is odd: all are Sylow 2-subgroups of the centralizer of A, since that centralizer has 2-valuation k, and every such Sylow contains the central subgroup A. Noncritical original orbit contributions are divisible by 2^a (or 2^r when that is enough); multiplying by a number depending only on the pair preserves divisibility. Thus the augmented count is congruent to the original rank-three count modulo 2^a whenever a<=r, which is the case L>=c under consideration.

Regroup augmented maps by (K,D0) under E-conjugation. Let T be the invariant core in the stabilizer of this pair, U=ker kappa|T, W=kappa(T) intersect D0, T0 the preimage of W, B the image of kappa(T) in the permutation action on D0, h_g=dim B. The torus D0 is the full sign-change torus on k cyclic slots: maximal rank k forces its simultaneous characters to be independent and each to carry just one slot. A normalizer permutes coordinates of identical prime and height. An involution centralizing this torus belongs to it, by its elementary rank maximality. Thus dim T=u+dim W+h_g. The same affine orbit construction, keeping labels of rank three, gives for faithful U the common factor (up to an odd GL stabilizer factor)

    2^(r-dim W-h_g-delta+c-3) sum_{A:rank A=3} N_A E_A,   (16)

where N_A is the number of labels in the full affine translate gamma+S0 with image exactly A. The group B fixes W pointwise and preserves the affine translate (by the compensating coboundaries). Each B-orbit of planes contributes its size. For an individual plane A the core in the stabilizer of (K,A,D0) is the preimage of the B-stabilizer B_A inside T: it is invariant under phi(P) because the labels lie in A<=D0. Its kernel is still U, W_A=W intersect A, and the cocycle image for its preimage of W_A is exactly S0 intersect Hom(P,W_A). Subtracting its core dimension rather than dim T in (16) gives precisely (2). Therefore all noncritical B-orbits are already divisible by 2^a; the same reasoning with nonfaithful U gives divisibility by 2^r. We need only a faithful global orbit containing a critical plane A.

For such A, (4) shows its core image centralizes A and is contained in the normalizer of a Sylow torus of that centralizer. The normalizer quotient of that torus within the centralizer has odd order, so its elementary 2-subgroup lies in the torus. Thus B_A=1 and its image is W. Maximal saturation gives A+W=D0, dim W=w+z with w=dim W_A. The larger dimension budget is

    u+w+z+h_g<=nL+s, w+delta-v=L+1.                         (17)

Let W0 be the image of invariant lifts in T0, dimension b. It meets W_A trivially because invariant lifts are forbidden in the critical subextension. Split off their lifts as a trivial summand and choose a complement W1 containing W_A. Thus b<=z, all Hom(P,W0) directions are free, and the remaining extension over W1 has no invariant lifts. Form its annihilator module Xmod as in section 2, with top W1*, and extra top subspace Z=ann(W_A) of dimension t=z-b. Its quotient by RZ is the annihilator for the critical subextension. Use M=gr Xmod and M_A=M/RZ. Even if grading and this quotient do not commute in higher degrees, the first layer does commute: m Xmod intersect RZ=m RZ because Z has independent top images, and hence the induced quotient of first layers is exactly the first layer of the critical annihilator. Its affine count and generating property are unchanged, so (5) applies to M_A. The radical D of M has the lower bound (n-1)(w+t)-q. Combining (17) with q=u-n delta gives

    D >= (n-1)t+n(v+1)-s+z+h_g.
    dim J=(n-1)t-D+D_A <= D_A-n(v+1)+s-z-h_g
                          <= n/4-z-h_g.                    (18)

When t=0 all desired free directions were already invariant lifts. Otherwise dim J<=n/4-1, so no quadratic or linear extra-block relations occur. For v=0, either dim J<n/4-1 and section 4 applies, or equality forces exactly (10), and section 5 applies. For v=1, D_A>=n(v+1)-s+z+h_g>n by (18) and dim J>=0; use section 6 and (15). In every case the extra-block relation lift is local. The first-layer splitting (8), dualized, therefore gives a subspace F<=W of dimension z, disjoint from A, such that

    Hom(P,F) <= S0.                                        (19)

Specifically the shifted top complement to Z restricts isomorphically to W_A*, so its annihilator in W1 is disjoint from W_A and has dimension t; combine it with W0. This proves (19) without claiming that the whole P-module splits.

## 8. Cancellation of all critical contributions

Project the affine translate to D0/F. Let N0 be the number of onto quotient labels. For each complement A' of F, every onto quotient label has a unique lift into A', which belongs to the translate by (19). Consequently N_A'=N0 for all complements, and v_2 N0=v (since the original A is a complement). If a three-plane A' meets F in dimension b'>0, then over each fixed quotient label with image pi(A'), the number of lifts of rank three into A' is either zero or

    2^(b'(3-b')) |Surj(F_2^(d-3+b'),F_2^b')|.

Its valuation is b'(3-b')+binom(b',2)>=2. Here lifts on a complement of the quotient kernel are free, and on the kernel their F-intersection component must be onto. Therefore N_A' is divisible by four and cannot be critical, since (5) requires v<=1. Their B-orbits are already divisible by 2^a.

For v=1, section 6 gave w=3; hence W=D0 and B=1 because B fixes W pointwise. Apply (6) with no pairs. For v=0, N0 is odd. The B-action on the quotient translate is defined because B fixes F pointwise; its induced group on D0/F acts freely on onto labels. Oddness implies that induced group is trivial. Thus (b-1)D0<=F for every b in B. Also B fixes W pointwise. Its coordinate permutation orbits have size at most two: if b moves e_i to e_j then e_i+e_j belongs to F and is fixed by all of B, forcing all of B to preserve this unordered pair. There are m0 disjoint active pairs, each of identical prime and height, with their difference vectors in F. Their coordinate-sum functionals vanish on W (some b swaps each pair and W is pointwise fixed), thus on F. B embeds into the product of m0 swaps, so h_g<=m0. Apply (6) with all these pairs. In both cases,

    sum_{A' complementary to F} E_A'
      =sum_{alpha:P->D0, pi_F alpha onto} e(alpha)
      =0 mod 2^(k+h_g+1).

The equality holds because positive labels factor through the rank-three support V, so quotient surjectivity forces exact action rank three and complementary image. In (16) the remaining terms have the common factor N0, valuation v; since dim W=w+z, k=3+z and w+delta-v=L+1, the total valuation is at least

    r-w-z-h_g-delta+c-3 + v + k+h_g+1 = r-L+c=a.

This proves full correction for every moment-deficient source of support rank three, including all ambient dimensions. Rank at most two was already covered by (2)-(3).

For sharpness when moments are deficient, the regular-module and rank-one padding witnesses of the preceding weighted-profile theorem realize min(r,r-floor(r/n)+c). When the moment rank is three, choose three independent primary-height moments. The normalized E_A for the corresponding three cyclic target slots is odd after division by 2^3, since its parity is the determinant of these moments. The cyclic upper-envelope construction in that theorem attains cost c, window Q=n/4+1. Every lower-envelope profile has j<=3 and cost>=c; equality at j=3 forbids a nontrivial normalizer pair by the additional free label action, so its window is at most Q. This gives equality and proves (1).

## 9. Scope and review

The proof resolves the entire rank-three sign-support companion, not an additional original open-problem count. It uses the pinned previously established orbit formula, affine equality reduction and A39 exterior invariant-factor/generic cyclic bounds. New proofs are the injection parity (6), the strict and tight cubic-budget splitting, the strengthened two-generator nonfree exclusion, and the larger-core cancellation. The two-dimensional linear algebra theorem is explicitly cited above. This is an analytic proof, not a fully Lean-formalized group argument. Independent review should particularly examine the tight cubic equality argument, the degree-one quotient passage in (18), and the free-direction cancellation across augmented orbits. The rank-four moment-deficient case remains separate: rank-four action profiles can have cost c-2 or c-1 even when moments span less than three, as the dependent moment-two exact family in the preceding note demonstrates.

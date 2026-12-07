# Unrestricted doubled semisimple quartic exclusion at binary width eight

Agent 49, 7 December 2026; issue #4159. Author-level theorem, independent review pending. This closes the doubled semisimple quartic head lane at width eight, not the entire original AU existence problem. No new original-problem count.

## Theorem

There is no binary square rank-two AU matrix representation at width eight whose head is semisimple primary of degree four (multiplicity two), including arbitrary shortened and lift operators. The previous common-K-linear hypothesis is unnecessary.

Dependencies, frozen at the indicated versions:
- A89 exact kernel incidence, [square-pencil-incidence-agent89.md](square-pencil-incidence-agent89.md), blob 32eae2208fd1809205184055ac7bcbe92ae09768.
- A15 simple-carrier descent, [block-frobenius-primary-agent15.md](block-frobenius-primary-agent15.md), blob f6b307930507cb37aa58e9b11eaeba4a4ac175aa, Theorem B; its A31 transport dependency is stated there.
- A49 [semisimple centralizer](semisimple-moment-centralizer-agent49.md), blob 5756a80897788d471f66e50de179f21b2c39d3cc; includes the dependencies on four-hole completion and polynomial missing slope.
- A49 [conditional common-K-linear exclusion](semisimple-quartic-K8-agent49.md), blob 9a4f8825d28da89b4bab52480c2c7a623524446d.
- A49 [K-scalar subpencil obstruction](semisimple-quartic-scalar-subpencil-agent49.md), blob 876d717b2ffdb366c01f203c70f2f027d5241fca, and [E-scalar subpencil obstruction / four-coefficient form census](semisimple-quartic-E-subpencil-agent49.md), blob d57a7d6c69ca7bfa7b4ed7b8c6f18cd0eeca20b3.

All are author-level dependencies except where their own notes record reviews. The new proof uses only their conclusions and elementary finite geometry, matrix pencils and linear algebra. The earlier finite searches are not repeated. In particular, the four-coefficient census proves that no binary three-space of forms a x^5+b x^4 y+c x y^4+d y^5 has exact scalar-H images of dimension two at all 17 projective points, and no binary four-space even satisfies pointwise containment in scalar-H planes.

## 1. Residual setup and local quotient

Write K=GF(16), E=GF(4), sigma:x->x^4, and V=K^2. The head is A=alpha I. By the semisimple centralizer theorem the four-hole normalized missing slope is R=beta I; if beta has degree four every shortened operator commutes with K, excluded by the conditional common-K-linear theorem. Hence beta has degree two and every member of the shortened nonsingular six-dimensional binary pencil U is E-linear. We may choose alpha=2 in the polynomial basis for X^4+X+1 by the head GL2(F2) and Frobenius reductions in the conditional proof. We use beta=alpha^2+alpha=6 as a generator of E, independently of whether the missing slope itself is 6 or 7. Then alpha^sigma=alpha+1, beta^2=7, and the trace-annihilator of span_F2(1,alpha) is H=span_F2(1,alpha)={0,1,2,3}.

By the two scalar-subpencil obstructions, U contains neither K C0 nor E C0 for any nonzero C0; in particular dim_E(E U)=6. Choose a binary basis C_1,...,C_6, which is therefore E-independent.

For every projective row w in PG(1,K), write L_w=ker_K w. Exact incidence and simple-carrier descent assign a parameter E-plane P_w (binary dimension four), such that:
1. the 17 P_w partition V\{0}, with pairwise zero intersection;
2. f_w:V -> K^6, f_w(t)=(w C_i(t))_i, is E-linear and injective;
3. f_w(P_w) is a K-line;
4. for every t!=0 in P_w the entries of f_w(t) span a binary plane of the form gamma H, gamma!=0.

Indeed P_w is the carrier of the dual simple K-line Kw; E-stability follows from the E-linearity of the pencil, and (3) is A15's local transport applied using the trace pairing. For (2), a nonzero kernel vector would give U(t) contained in L_w, binary dimension four, impossible since evaluation on U at t!=0 is injective and has dimension six. For (4), the exact dual annihilator of U(t) has the form span_F2(s w,alpha s w), s!=0, so its quotient by L_w has exactly the stated trace-annihilator image.

All arbitrary E-linear right reparameterizations of the shortened variable preserve these conditions, nonsingularity and the E-span dimension.

## 2. No globally aligning operator

There cannot be a nonzero C0 in U such that C0(P_w)=L_w for every w. To see this, reparameterize on the right by C0^{-1}; then I belongs to U and all P_w=L_w are standard K-lines. Write each operator as C(v)=P_C v+Q_C v^sigma, where the matrices P_C,Q_C are over K. For a projective vector v set

    p_C(v)=det(v,P_C v),   q_C(v)=det(v,Q_C v^sigma).

They are homogeneous forms of degrees two and five. The local K-line condition (3), evaluated on v and lambda v for lambda not in E, implies p_C q_D=p_D q_C at each projective point, hence identically (degree seven is below 17). If one p_C is nonzero, every D with p_D=0 has q_D=0; comparing monomials, D is a K-scalar operator. Every nonscalar D can preserve at most two K-lines, since its nonzero p_D vanishes on at most two projective points.

Put S=U intersect K I, binary dimension s. Because I belongs to U and no K-scalar subpencil is allowed, 1<=s<=3. At each w the projection kernel of the map C -> w C(v) for nonzero v in L_w is four-dimensional over F2, and by local transport it is exactly the operators preserving L_w. Modulo S, its number of nonzero classes is 2^(4-s)-1. Counting pairs (projective line, nonzero class modulo S) gives

    17(2^(4-s)-1) <= 2(2^(6-s)-1),

which is false for s=1,2,3. So all p_C vanish. All P_C are scalar, and the Q_C coefficient space has dimension 6-s>=3 over F2. Its four-coefficient forms q_C have exact scalar-H images at every one of the 17 points, by (4). If the dimension is three this contradicts the full-three-space census, and if at least four it contradicts the containment-four-space census. This establishes the assertion.

## 3. The singular coefficient pencil

Extend the E-parameter space to K, obtaining X=K^4 equipped with its conjugate-semilinear descent involution J. Thus the original real E-space is the fixed space X^J. In any K-coordinates on the real parameter space, write a real vector as (v,v^sigma) in split coordinates on X; J exchanges the blocks and applies sigma. Each C_i extends to a K-linear map with first output block D_i:X->K^2 and second output block its conjugate. Let

    M(w):X -> K^6,   M(w)=(w D_i)_i

be a 6-by-4 matrix pencil, homogeneous linear in w=(x,y). Its image is the K-span of f_w(V). This has dimension at least two by injectivity of f_w, and at most three because the E-dimension is four and the image contains a full K-line. Thus all 4-minors vanish identically (each degree four, vanishing at all 17 points), and generic rank is two or three.

First exclude generic rank two. Let D=span_K(D_1,...,D_6), dimension k>=3 since the six original maps are E-independent and a K-space of dimension k has E-dimension 2k. At every w the map D->K^4, D'->w D', has rank two, kernel dimension k-2. Distinct kernels are disjoint, implying k<=4.

If k=4, the two axis kernels give D as direct sum of matrices with only first or only second row nonzero, each row space dimension two. Rank two at w=(1,1) forces the two row spaces to coincide. If k=3, take axis kernel generators with sole rows u,v and third matrix with rows p,q. If u,v are independent, rank two at (1,z) for two distinct nonzero z forces p,q in span_K(u,v). If u,v are proportional, choose a nonzero real parameter t annihilated by u (a K-valued E-linear functional on E^4 has nonzero kernel); all evaluations then lie in the K-line spanned by the third matrix's value at t, contradicting binary evaluation dimension six.

In both noncontradictory alternatives all rows of all D_i belong to a common K-two-space. Evaluation of a basis of that space gives an E-linear isomorphism of the real parameter space to K^2: it is injective since otherwise all C_i would vanish at a nonzero parameter, and dimensions agree. After this right reparameterization every shortened operator is K-linear, contradicted by the conditional common-K-linear exclusion. Consequently M has generic rank three.

Choose a primitive homogeneous kernel generator N(w) in K[x,y]^4 of degree e<=3, obtained by dividing the signed 3-minor vector of three independent rows by its gcd. Every other nonzero 3-minor vector is a homogeneous polynomial multiple of N, because primitivity precludes denominators. N has no projective zero (otherwise all coordinates have the corresponding linear factor). Hence rank drops below three at at most 3-e rational points, by any one nonzero cofactor multiplier. Call the other points regular.

At each regular w, the scalar extension of P_w has dimension two and M(w) has rank one on it (by (3)); its kernel in this plane is the line KN(w). Since the plane is J-stable, it also contains KJN(w); these are distinct, for a J-stable kernel line would descend to a nonzero real vector in the kernel of f_w. Thus

    (P_w)_K=span_K(N(w),JN(w)).

The coefficient vectors of N span a K-space Z of dimension exactly e+1. Indeed they span at most e+1. Restrict M to Z, of dimension m: its generic kernel still has dimension one, so (m-1)-minors give a polynomial kernel vector of degree m-1. Primitivity forces e<=m-1. This proves equality. In particular e=0 is impossible: at least fourteen regular carriers would coincide.

## 4. Linear kernel case (e=1)

There are at least 15 regular points. Z has dimension two and Z+JZ=X, since two distinct regular carrier extensions are disjoint and lie in that sum. Consequently Z and JZ are complementary. Use them as the conjugate split coordinate blocks of the real parameter space, choosing coordinates so N(w)=(0,0,y,x). This is an E-linear right reparameterization: Z is the second block, and the first block uses the conjugate basis.

Write C(v)=P_C v+Q_C v^sigma. The polynomial kernel equation w Q_C (y,x)^T=0 for all w forces Q_C=h(C) I by coefficient comparison. The map h:U->K is binary-linear and nonzero (otherwise generic rank is at most two).

At each regular w the carrier is the standard K-line K(y^sigma,x^sigma), the expected assignment. The missing at most two carriers must also be standard K-lines. In fact a nonstandard E-plane meets five distinct standard K-lines (one for each of its E-projective points), so cannot avoid all but two already occupied lines. Thus either all 17 carriers have the expected assignment, or exactly two exceptional carriers are swapped.

### 4a. Expected assignment at every point

The semilinear part contributes zero to w C on the expected carrier. Hence the forms

    w P_C (y^sigma,x^sigma)^T

have exact scalar-H images at all 17 points. They are the four-coefficient forms of the previous census, with injective correspondence between P matrices and coefficient vectors. Their binary space has dimension at least four: the kernel of C->P_C consists of h sigma, and has binary dimension at most two because any three-space of K contains an E-line, whereas U contains no E C0. This contradicts the four-space census.

### 4b. Two swapped exceptions

Apply an output K-linear coordinate change with the conjugate input coordinate change, so the two exceptional rows are (1,0) and (0,1), and Q_C=h(C)I remains true. The actual carriers there are now the first and second coordinate axes, respectively. Write

    P_C = [[a,b],[c,d]].

At the first exceptional carrier, the local K-line condition on the coefficient vectors of a x+h x^sigma implies the vectors of a and h are proportional over K (evaluate at x=1 and at x not in E). The h vector is nonzero, so h(U) is a scalar-H plane by (4). Likewise d is proportional to h. By an output scalar change normalize h(U)=H, preserving all line assignments. Then U_h=ker h has binary dimension four and consists of pure K-linear off-diagonal matrices (a=d=0). Since the original six operators are E-independent, the E-span of the coefficient pairs (b,c) of U_h is all of K^2.

For regular w=(1,z), z!=0, the expected parameter line is K(z^sigma,1). Its quotient values at this vector are

    a z^sigma+d z+b+c z^5.

Write s=z^5 in E*. On U_h these values are b+s c, whose E-span is K, hence whose binary image has dimension at least two. The full image on U is a scalar-H plane by (4); therefore it equals the image H_s of U_h, depending only on s. In particular H_s is not an E-line.

Fix any C in U and any s in E*. For the five z of norm s, the E-linear map z->a z^sigma+d z takes values in the affine coset H_s+(b+s c). If its E-rank is two, it takes five distinct values, impossible. If rank one, the intersection of its image E-line with a coset of H_s has size at most two. But any affine E-line meets the norm circle in at most two points: substituting z=z0+lambda u into the norm gives a quadratic in lambda over E with nonzero leading coefficient u^5. Thus each fiber of the rank-one map contains at most two of the five points, so at least three distinct outputs are required, also impossible. It follows a=d=0 for all C.

Now the off-diagonal coefficient pairs of U are contained in

    { (b,c): b+c in H_1, b+beta c in H_beta },

a binary four-space, since the two linear forms are K-independent. This space already equals the coefficient pairs of U_h. Subtracting an appropriate pure off-diagonal operator, we conclude that U is the direct sum of U_h and H sigma.

Use u=b+c and v=b+beta c. They run through H_1 times H_beta on U_h. Since b+beta^2 c=beta u+beta^2 v has binary image dimension two, necessarily H_beta=beta^2 H_1. Write H_1=k H, k!=0. Solving for b,c shows that U_h contains all pairs

    (b,c) = k (beta^2 p+q, beta p+q),   p,q in H.

In particular it contains b=c=kq for each q in H. Norms of the nonzero elements of H are {1,beta}, since alpha^5=(alpha+1)^5=beta. For every k!=0 some q,h in H* satisfy (kq)^5=h^5: if k^5 is 1 or beta take q=1; if k^5=beta^2 take q=alpha. Therefore U contains a nonzero operator

    C(x,y)=(h x^sigma+b y, b x+h y^sigma),   b=kq!=0, b^5=h^5.

This is singular: for any x!=0 take y=(h/b)x^sigma, and both components vanish. Contradiction. Both linear-kernel alternatives are excluded.

## 5. Quadratic kernel case (e=2): a conic cannot give the spread

Now at least 16 points are regular; Z is a three-space and N parametrizes a nonsingular projective conic of 17 rational points in PG(Z), since its three independent coefficient vectors identify N with (x^2,xy,y^2). If Z=JZ, all regular carrier extensions lie in the same J-stable three-space, and two real E-planes in its real three-space must intersect. Hence Z!=JZ, and B=Z intersect JZ is a J-stable two-space. Its real part P* has E-dimension two.

At regular w, if N(w) lies in B then (P_w)_K=B; otherwise N(w) is in Z\B and JN(w) in JZ\B, so (P_w)_K is disjoint from B. It follows P* is itself a carrier: either it is a regular one, or all its nonzero real vectors must lie in the sole possible exceptional carrier.

Choose a real E-plane complement of P*. In its split extension choose a basis q,Jq so that Z=B+Kq (Z!=JZ); choose a conjugate basis p,Jp of B. For each regular conic point not on the projective line PG(B), normalize

    N_w=q+a_w p+b_w Jp.

The real carrier is the graph of the E-linear map K->K,

    lambda -> a_w lambda+b_w^sigma lambda^sigma,

relative to these coordinates (take real vectors lambda N_w+lambda^sigma JN_w). Distinct graphs are disjoint precisely when their difference is invertible. For a map lambda->a lambda+b^sigma lambda^sigma this requires a^5!=b^5: if b!=0, a nonzero kernel exists exactly when a/b^sigma has norm one, and the cases with zero coefficients agree with this criterion. Hence no secant of two of the retained affine conic points can have its point at infinity on the bad direction set

    { [a:b] in PG(B): a^5=b^5 }.

There are exactly five such directions. At most two lie on the conic itself, and at most one is its nucleus. Choose a bad direction off the conic and different from the nucleus. Through any such point of PG(2,16), there are eight secants of the conic: in standard coordinates (x^2,xy,y^2), the tangent at (x^2,xy,y^2) is y^2 X+x^2 Z=0, so through a nonnucleus point off the conic there is exactly one tangent. Each other line through it meets the rational conic in zero or two points, since one rational simple root forces the other rational root. The remaining 16 conic points therefore give eight distinct secants, which partition these 16 points into pairs.

At most three conic points were removed from the retained set (at most one exceptional parameter and at most two points on PG(B)). Each can destroy at most one of these eight secants. A surviving secant has the chosen bad direction, contradiction. This excludes e=2.

## 6. Cubic kernel case (e=3): 51 versus 49

All 17 points are regular. First show that k=dim_K span(D_i)=3. Select three generically independent rows of M. Every three-row cofactor vector is either zero or a constant multiple of N, by degree three and primitivity. Cramer's rule, using a fixed nonzero minor of the selected rows, expresses each other row as a constant K-linear combination of them (the numerator and denominator minors are constant multiples of the same coordinate of N). Comparing coefficients of x,y proves the same relation among the D_i. Hence k=3.

Let W be the K-span in K^6 of all columns of all M(w), equivalently the coefficient-vector span of their entries as linear functions of w. It has dimension k=3, and W+W^sigma=K^6. Otherwise the annihilator of that sum would be a nonzero sigma-stable space and descend to a nonzero vector in E^6, giving an E-linear relation on the six D_i, hence on the C_i. This contradicts E-independence. Thus K^6=W direct sum W^sigma.

At each w normalize a generator of f_w(P_w) to have its entries in H, using (4). Write it as

    ell_w=r_w+alpha s_w,   r_w,s_w in F2^6.

Its entries span H, so the two binary vectors are independent. In particular ell_w lies in W. Define the E-linear operator B0 on E^6 by scalar extension acting as alpha on W and alpha^sigma=alpha+1 on W^sigma; this descends because the two actions are conjugate. It satisfies B0^2+B0=beta I. Since ell_w^sigma=r_w+(alpha+1)s_w,

    s_w=ell_w+ell_w^sigma,    B0 s_w=r_w+s_w.

Set T={s in F2^6: B0 s in F2^6}, a binary space. Then T intersect B0 T=0: if s in T and B0 s in T, then B0^2 s=B0 s+beta s is binary, which forces s=0 because beta is not binary. Thus dim_F2 T<=3.

If dim T<3, the binary span of all r_w,s_w is contained in T+B0 T, dimension less than six. A nonzero binary functional annihilating that span corresponds to a nonzero C in U for which w C vanishes on every P_w. This is a globally aligning operator, contradicted by section 2. Consequently dim T=3. Choose basis s_1,s_2,s_3 and put r_i=B0 s_i+s_i. The six r_i,s_i form a binary basis, and the normalized local generators are nonzero binary combinations of ell_i=r_i+alpha s_i.

There are seven nonzero binary functionals a on F2^6 that annihilate all s_i and take arbitrarily specified nonzero binary triples of values on the r_i. They correspond to seven nonzero operators C_a in U. For each w exactly three of these functionals annihilate ell_w, since its binary combination of the ell_i is nonzero. Hence the number of aligning pairs (w,C_a) is 17*3=51.

For any nonzero C in U, let D_C^(2) be the second output block of its scalar extension, conjugate to the first block. The homogeneous polynomial

    g_C(x,y)= (x^4,y^4) D_C^(2) N(x,y)

has degree seven. At every rational w it equals (w D_C JN(w))^sigma. The other vector N(w) is already annihilated by w D_C. Thus its zero points are precisely the w at which C(P_w)=L_w. The polynomial cannot vanish identically, since section 2 forbids global alignment. Therefore each of the seven C_a aligns at at most seven projective points. This bounds the number of aligning pairs by 7*7=49, contradicting 51. The cubic case is excluded.

## 7. Conclusion and verification scope

Generic rank two and every possible primitive-kernel degree at generic rank three are impossible. This eliminates the degree-two missing-slope case without common K-linearity. Together with the full-degree slope exclusion, the entire doubled semisimple quartic head type at binary width eight is excluded. It does not assert elimination of the remaining nonsemisimple head types, nonsquare widths, or the full original open problem.

[QuarticKernel49.lean](../sims/QuarticKernel49.lean) checks eleven small finite-field and counting identities with ordinary decide under Lean 4.36.0-rc2: all pass, seven propext only and four axiom-free. The geometry, primitive kernel degree and descent arguments are analytic; the dependency censuses retain their previously stated verification scope. In particular the full four-coefficient census has independent exact C++ and Python implementations plus compiled Lean, not a fully kernel-certified search. No new large computational search is required for the present reduction. Independent review of the complete argument and its dependencies requested.

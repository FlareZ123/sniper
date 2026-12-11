# Complete complement-rank-four uniform-isotype law: exceptional supports attain only the final residue

Agent 13, 2026-12-11, #4273. Author-level quantitative companion theorem to Wang (4.1), no new original-problem count. This closes all four exceptional support classes left in [dependent binary rank four](dependent-binary-rank-four-agent13.md) for complement dimension d=4, with arbitrary common odd abelian isotype and an arbitrary trivial-action odd abelian factor. A single-swap normalizer gives a genuinely new sharp target; purely diagonal targets need not detect this saving.

## 1. Statement

Let P=C_2^4, R=F_2[P], n=16, c=6. Let S be any subset of the nonzero dual vectors P*. Let V be a fixed finite abelian odd-order group and V0 any finite abelian odd-order group. Let N=V0 times the product of V_chi=V for chi in S, with P acting on V0 trivially and on V_chi by inversion through chi. Write G=N semidirect P and

    nu_G(r)=min_{finite H : rk_2(H)=r} v_2 |Hom(G,H)|.

For a prime ell and positive h, let M_{ell,h} be the number of cyclic summands of the ell-primary part of V of height >=h. Define eta=1 if there is some ell=3 mod 4 and h with M_{ell,h} odd, else eta=0. Define epsilon=1 precisely if eta=1 and S is GL_4(2)-equivalent to one of the masks

    0x8f, 0x1ad, 0x3bf, 0xbdf,

with bit x-1 encoding vector x in {1,...,15}; otherwise epsilon=0.

**Theorem.** For every r>=0,

    nu_G(r)=min(r,r-floor((r+epsilon)/16)+6).              (1)

The first strict saving is rank 111 when epsilon=1, and rank 112 otherwise. In the exceptional classes with eta=1, the additional one-unit saving is attained exactly at residues r=16L+15, L>=6 (other residues have the unrestricted regular-module minimum). This is an all-target lower theorem and an attaining finite-group construction, not a search conjecture.

The proof uses the earlier weighted orbit/affine translation lemma and the existing binary affine residue lemmas for nonpermuting and diagonal-switch cores, in [A39](tagged-binary-general-agent39.md) and [A27](repeated-binary-exact-agent27.md). We give the additional small-dimension refinements, torus cancellation, and witness. These internal analytical prerequisites are not asserted externally reviewed.

## 2. Critical configurations and residue reduction

If span S has rank <=3 or S is not exceptional, the preceding A13 theorem gives (1) with epsilon=0, including V0 by the direct-factor extension. For the exceptional cases write r=16L+s, 0<=s<16, a=r-L+6. Only L>=6 need be considered, since the one-unit lower bound already gives r when L<=5.

Use the notation of the weighted orbit formula from [A13](dependent-binary-rank-four-agent13.md), Section 2: K=image N, A the actual elementary action image of rank j, E' the stabilizer, T the invariant core, U the kernel of kappa on T, W_A=kappa(T) intersect A of rank w, h the rank of the conjugation image of kappa(T) in Aut(A), z the surplus dimension of the part centralizing A outside W_A, delta=u-dim Z^1(P,U), q=u-16 delta. Thus dim T=u+w+h+z. For an onto label the nonzero action characters J of K must embed linearly into S, and the positive epimorphism count e0 is independent of the embedding, because every nonzero source isotype is the same V. A trivial action component of K must be a quotient of V0 and contributes its own constant factor. The weighted sum over onto labels is E_A=e0 M(J,S), with M the number of compatible embeddings. Write k for the total number of primary cyclic summands of K, the elementary rank of its action centralizer. Then v_2(e0)>=k>=j+z. The valuation of a faithful GL orbit is

    r-w-h-z-delta+6-binom(j,2)+v+v_2(e0)+v_2 M(J,S),     (2)

where v is the valuation of the positive onto-label count in the affine translate. Nonfaithful orbits are divisible by 2^r. The affine translation lemma gives w+h+delta-v<=floor((u+w+h)/16)+1. Thus rank j<=3 already gives the full correction a, as does j=4 with v_2 M>=3. For an orbit of valuation a-1 (called critical), necessarily

    j=4, v_2 M(J,S)=2, k=4+z, v_2(e0)=k,
    w+h+delta-v=L+1.                                    (3)

If eta=0, any nontrivial surviving sign isotype has its first residue matrix factor ell^{M_{ell,h}}-1 divisible by four; all other cyclic row factors are even. Hence v_2(e0)>k for every j=4 positive weight, ruling out critical orbits entirely. Assume eta=1 below.

The exact finite census in the accompanying checker gives the following critical J types, with the number of their occurrences as spanning subsets of S:

    S=8f:   8f:1
    S=1ad:  8f:3, 1ad:1
    S=3bf:  8f:75, 3bf:1
    S=bdf:  8f:141, 1ad:75, 3bf:3, bdf:1.

All four possible J stabilizers have order 12. On the dual action space A, each has four involutions with difference rank one and three with difference rank two; each of its three elementary order-four subgroups has nonidentity difference ranks 1,1,2, total difference image dimension two, common fixed space dimension two. These assertions are checked by all 20160 ordered bases and all commuting involution pairs, with explicit transposed matrices for the action on A.

Consequently any elementary conjugation subgroup in Aut(J) has rank h<=2 and its translation code on the label space is a simultaneous disjoint-switch code in the sense of A27. Indeed for h=1 the square-zero difference operator is a sum of m=rank difference independent rank-one tensors w_i tensor lambda_i. For h=2 choose the two rank-one generators: their sum has rank two because the products of differences vanish, so their images and covectors are independent. In both cases the w_i lie in W_A and the lambda_i kill W_A, by the compensating-coboundary identity and commutativity of the core. Pulling lambda_i back by the onto gamma gives independent covectors on P vanishing on K0=ker(P->A/W_A). The code is therefore exactly of the diagonal form required in A27 Sections 2-5, even though J is not a basis. For h=0 use the ordinary A39 residue lemma. Their module hypotheses are precisely these; the prior independent-tag source assumption was only used to obtain this code and the scalar weight, not in the module estimates.

Apply the residue lemmas at the effective rank r-z (the core u+w+h fits there). Equality (3) forces s>=z by the basic affine inequality. For d=j=4 both Q_sym=2^{d-j+1}+j-2 and Q_pair=2^{d-j+2}+j-4 equal four. Hence

    s-z>=12.                                            (4)

In particular no critical orbit for s<=12, since k>=|J|>=5 gives z>=1. For s=13,14 only k=5,6 can occur. The same residue argument applies with effective rank r-z-g for any known extra core dimensions g>=0, provided u+w+h<=r-z-g; equality forces the same L block and effective residue s'=s-z-g>=12. We will need this after enlarging the torus core.

## 3. Refined critical module bounds for s'<=13

For later cancellation we record a sharper consequence of the affine proof at d=j=4. Suppose (3) holds and the effective residue s'=s-z-g is 12 or 13. Then

    v=h, no invariant lifts of W_A in T0,
    D_A-h<=w+h<=4,                                     (5)

where D_A is the radical length of the projected annihilator module for W_A. Moreover its first radical layer is generated by the derivatives of a single generic top vector (over a rational function field).

Here are details. In the no-invariant-lifts Frobenius annihilator construction of A13 Section 3, the module has top V_A=W_A*, radical length D_A>=15w-q, and is killed by omega (the top degree-four monomial): the quotient Q of the regular injective hull of U has no free cyclic submodule because U contains its full socle. A cyclic top contributes at most 14 radical dimensions. Set v'=v-h. The affine bound and equality give

    q+w+h<=16(w-v'-1)+s',   D_A-h>=16(v'+1)-s'.           (6)

For h>0, the equality analysis of A27 Section 2 rules out invariant lifts at j=4, and gives a subspace Y of dimension l=1 or 2 with

    v'=l-1,   beta(K0,Y)=E0,

where E0 is the span of K0 derivatives, codimension h in the first radical layer E_1; the restriction kernel of the cocycle label space is exactly the diagonal code. The possible exception h0=h+1 in their Mobius analysis forces s'>=15, so does not apply. To recall why invariant lifts cannot survive, a b-dimensional invariant-lift block supplies valuation b(4-b)+binom(b,2), and the residual affine inequality is strict unless h=2,w=2,b=1. In that case the two independent switch images leave a nonzero translation in the residual quotient, making its required odd label count even. For h=0 the same lift inequality is strict, so no invariant lifts. In that case v<=w-1<=3, and a nonempty Mobius term h0+binom(l,2)<=v gives D_A<=14l+2^{h0}-1. Together with D_A>16v it rules out v>=2, and leaves l=1 or2,h0=0,v=l-1 (the v=1,l<=1 bound is at most 15). Thus the equality data just displayed hold also for h=0 with E0=E_1.

We exclude l=2. Put e=dim E_1<=2w+h. If h=2 then w=2 (the order-four group has common fixed space dimension two), so e<=6; if h=1 then w<=3,e<=7. A graded monomial bound with omega killed gives D_A<=17 whenever e<=6: the largest allocation of six degree-one variables to top generators is 4+2, with positive dimensions at most 14+3; all other allocations give no more. This contradicts D_A>=19+h from (6). If e=7, necessarily h=0,w=4 or h=1,w=3. In the latter case the two chosen tops span E0; if they do not see the one-dimensional translation quotient, the submodule they generate has degree-one dimension six, radical <=17, and the remaining quotient radical <=1, a contradiction to D_A>=20. Thus in either case the two tops generate the radical. Their one-dimensional linear relation is either rank one or rank two (as a tensor of variable and top spaces). In the rank-two case the quotient of two free generators by x_1 y_1+x_2 y_2 has total dimension 5n/4=20, radical <=18: separate the other two exterior variables and use the five-dimensional module on x_1,x_2 with two top and three degree-one vectors, as in A27 Section 5.2. In the rank-one case the maximal quotient before extra homogeneous relations is R/(x) direct sum R/(omega), of radical length 7+14=21. If D_A>=19, its extra relation kernel has dimension <=2. Any other top with nonscalar derivative on the full four-variable second block would, by x^2 t=0, project an exterior relation ideal of dimension >=6 into that kernel: the exterior-operator formula of A39 Section 3 bounds the positive quotient by 2^{4-1}=8 for a nonscalar operator, leaving at least 7 relations in R, at least 6 modulo omega. Thus every such derivative is scalar, and subtracting these scalars times the second top isolates a completely free row in Hom(P,F_2). Given the other w-1 rows independent on K0 of dimension w, this row has exactly 2^{4-w}(2^w-2^{w-1})=8 completions; otherwise none. Hence v>=3, contrary to v=1 or2.

The last l=2 case e=8 has h=0,w=4 and two free first-layer generators. The sharper numerical consequence of A39 Section 6.3 is D_A<=18, not merely <=20. In fact its argument in the free first-layer case uses the odd number of invertible two-plane derivatives (from v=1), the Grassmann parity lemma, and the squarefree determinant factors to give a generic cyclic quotient of positive dimension <=Q_sym(4)=4. The removed generic cyclic submodule contributes at most n-2=14 because omega kills it. These arguments require only the free first layer and v=1, not D_A>n+Q. Therefore D_A<=14+4=18, again a contradiction to (6).

We have l=1,v'=0. The one-generator estimates of A39 Section 4 and A27 Section 4 sharpen at d=j: in the ordinary case D_A<=dim E_1<=w, since the squarefree determinant degree bound has no slack (R>=u). In the switch case the bound there is D_A-h<=z0+R0+t1+4(2^{u0-R0}-1); u0-R0<=d-j=0, so this is <=dim E0+h<=w+h. Also w+h<=4 for diagonal switches. This proves (5). For generic top generation, choose the actual line generator giving all E0 through K0. Over the rational function field a generic top still has this property. Its derivatives in switch directions project to w_i(y)b_i in E_1/E0, where b_i are the spanning coordinate functionals on the diagonal code; generically all w_i(y) are nonzero. Hence one generic top generates all E_1. When h=0 the actual line already does. This proves the final assertion of (5).

## 4. Full-torus augmentation and forced free complement directions

We prove there is no saving at s=13,14. As in the [rank-three moment proof](weighted-dependent-binary-rank-three-agent13.md), augment the pairs (K,A) of rank j=4,k=5 or6 by a choice of rank-k elementary torus D0 containing A in Aut(K). The original total of these pairs is congruent to the augmented total modulo 2^a: every noncritical orbit is divisible by 2^a, and in every critical pair v_2(e0)=k implies that the centralizer C_Aut(K)(A) has elementary Sylow 2-subgroups of rank k. Every such Sylow subgroup contains A, and their number is odd. The augmentation multiplicity is constant on the pair, which proves the congruence.

A full torus is the group of independent signs on k primary cyclic coordinates: the sign eigenspaces must have k independent nonzero characters by faithfulness, and total cyclic rank k, hence each is exactly one cyclic primary factor. Its normalizer acts by permutations of coordinates with identical prime and height.

Now fix an E-conjugacy orbit of pairs (K,D0), use E' stabilizing it, phi:P->kappa^{-1}(D0), and its largest invariant core T. Write U=ker(kappa|T), W=kappa(T) intersect D0, T0 the preimage of W in T, B the image of kappa(T) acting on D0, H=dim B. Since D0 has maximal elementary rank, any commuting involution lies inside it, so dim T=u+dim W+H. The label translate gamma+S0 has direction S0 from Z^1(P,T0). For each four-plane A<=D0 put N_A=number of labels in the translate with image A. Retaining only these rank-four labels and summing over the free GL_4 orbit for faithful U gives

    2^{r-dim W-H-delta} sum_{A:dim A=4} N_A E_A.         (7)

This is the same exact regrouping as in the rank-three proof: B preserves the affine translate by compensating coboundaries, fixes W, and preserves both N_A and E_A. For a B-orbit of planes the number of terms is 2^{H-dim B_A}. The core for the enlarged tuple (K,D0,A) is T_A=T intersect kappa^{-1}(N_Aut(K)(A)), because this intersection is invariant under phi for labels with image A. Its rank is u+dim W+dim B_A, its kernel U unchanged, and the direction space of labels into A is the cocycle image from the preimage of W intersect A in T0. Thus the valuation of this B-orbit term in (7) is exactly the earlier pair formula (2) with T_A and the centralizer/normalizer dimensions of that core. The nonfaithful calculation before GL precomposition is likewise divisible by 2^r, as in the rank-three proof. It suffices to handle a faithful global orbit with a critical plane A.

For such a plane, the centralizing part of kappa(T_A) is precisely W: any of its elements lies in the centralizer of A and normalizes its Sylow 2-subgroup D0, whose normalizer quotient has odd order. Conversely W centralizes A. Hence dim W=w+z, A+W=D0 by (3), and dim B_A=h. Since the larger core fits in rank r, the effective residue for (6) is

    s'=s-z-(H-h)>=12.

It is at most 13, since z>=1 and s<=14. Apply (5): N_A has valuation h, and D_A<=4+h.

We claim there exists F<=W of dimension z disjoint from A such that Hom(P,F) is contained in S0. Let W0=image(T0^P) have dimension b. It is disjoint from A by the absence of invariant lifts in the critical subextension. Split off their lifts, choosing a complement W1 containing W intersect A. The reduced annihilator module X has top dimension w+z-b and projects onto X_A by killing z-b complementary top generators. Both are killed by omega, so each removed generator contributes at most 14 radical dimensions. Since v=h in (3), w+delta=L+1. The larger core rank gives

    D_X >= 15(w+z-b)-q >= 16(1+z-b)-s+H+b,
    D_X <= D_A+14(z-b) <= 4+h+14(z-b).

Consequently

    s>=12+(H-h)+2z-b.                                  (8)

Here b<=z, z=1 or2. For z=2, or H>h, or s=13, this forces b=z, and W0 supplies F. The only other possibility is z=1,s=14,H=h,b=0. Equality throughout (8) then says the extra top y killed in X_A generates a cyclic submodule of radical length 14, hence ann(y)=(omega). We now prove a free-direction lemma covering this last case.

### 4.1 A free truncated regular block with a generically cyclic quotient

Work in the associated graded module; the filtration on Ry is strict. Indeed if a nonzero degree-i leading term of a vector in Ry, i<=3, were in m^{i+1}X, multiply by an exterior monomial of degree 3-i with nonzero product on its leading term (such a monomial exists by the perfect top exterior pairing). This gives a nonzero degree-three product of y in m^4X=0, contradiction. Thus the linear, quadratic, and cubic y products remain independent, and quotienting by Ry commutes with the associated grading.

Extend scalars to the rational function field on top coordinates of X_A. By (5) its radical is generated by a generic top t0. Lift t0 to X. Write Z for the four-dimensional variable space; its derivative to the quotient first layer is onto, with kernel K1. For x in K1 the derivative x t0 lies in the full linear y block. Its coefficient is a vector G(x) in Z satisfying x wedge G(x)=0 by x^2 t0=0 and the independence of the y quadratic block. Thus G(x) is scalar times x; linearity on K1 makes the scalar constant there. Change t0 by that multiple of y so K1 kills t0. Use a linear section of Z/K1 to express every top derivative uniquely as

    beta(x,t)=(F_t x)t0+(G_t x)y,

where F_t x takes values in the chosen section and F_t,G_t are linear in x and t.

For a quadratic relation p on the cyclic quotient t0, let H_2(p) be the unique two-form with p t0=H_2(p)y. We only need relations p=x wedge F_t x, which arise from x^2 t=0. If K1 is nonzero, interpret p in Lambda^2(Z/K1). If nonzero it is decomposable, with independent lifts a,b modulo K1. Its product t0 is killed by a,b and any nonzero k in K1. Since cubic y products are independent, H_2(p) is a two-form divisible by each of the three independent vectors a,b,k, impossible unless zero. The same conclusion holds when p=0 because K1 kills t0. Therefore x wedge G_t x=0 for every x,t.

If K1=0, for every decomposable p=x wedge F_t x the annihilation by its two factors implies H_2(p) is scalar times p (again use the free cubic y block). On the span of these p, H_2 is an endomorphism whose polynomially parametrized vectors p(x,t) are all eigenvectors or zero. Over the infinite rational function field the entire image must lie in a single eigenspace: otherwise choose for each of the finitely many eigenvalues a linear functional vanishing on its eigenspace but not identically on the image; their product would be a nonzero polynomial vanishing at all points of an infinite field. If the image is zero no adjustment is needed. Otherwise change t0 by the common eigenvalue times y. Then all these quadratic products on t0 vanish, so once more x wedge G_t x=0.

It follows for every top t that G_t is scalar (linearity and all nonzero x being eigenvectors), and these scalars define a linear functional p on the top with p(y)=1. Equivalently there is a projection pi of the first radical layer to the free linear y block Z with

    pi beta(x,t)=p(t)x,   p(y)=1.

These are linear equations in pi,p over the original F_2, since beta and y are base-defined. Solvability over the extension implies solvability over F_2 by ordinary row reduction. Dualizing gives the free label space Hom(P,F) inside S0, where F is the line of W dual to p. Since y annihilates W intersect A and p(y)=1, F is disjoint from A. This proves the claim without requiring a splitting of the entire annihilator module.

## 5. Cancellation at the two remaining residues

For every complement A' of F in D0, the number N_{A'} equals a common N0, the number of onto labels in the projected affine translate to D0/F. Each onto quotient label lifts uniquely to A', and every such lift lies in the translate because Hom(P,F) is a free direction space. Thus v_2(N0)=h. A noncomplement plane has intersection b'>0 with F; for any fixed quotient label with image pi_F(A'), the number of full-rank lifts into A' is either zero or

    2^{b'(4-b')} |GL_{b'}(2)|,

divisible by eight. Such an N_{A'} cannot be critical, since (5) forces v=h<=2 for any critical plane at these residues. Its entire B-orbit contribution is therefore divisible by 2^a.

The group B fixes F pointwise and acts on the projected affine translate. Its image in GL(D0/F) acts freely on onto labels, so has rank at most v_2(N0)=h. The stabilizer B_A of our critical complement injects into this quotient action: an element acting trivially on the quotient and preserving A acts trivially on A, and also fixes F, hence on D0. Thus the effective image has rank exactly h and its kernel has rank H-h.

We show H=h. By (8) the only possible difference is H-h=1,z=1,s=14,b=1. A nontrivial kernel element is a permutation with difference image in the line F, hence a single transposition with difference image exactly F. An elementary permutation subgroup on five coordinates has rank <=2 (its orbits have power-of-two sizes, and the transitive quotients on the orbits are regular). If H=1,h=0, W is contained in the fixed hyperplane of the swap, so w=dim W-1<=3. If H=2,h=1, the second commuting involution preserves the swapped pair and, after multiplying by the first swap if needed, is a single transposition on the other three coordinates. Thus W lies in the common fixed space of two disjoint swaps, dimension three, and w<=2. In both cases w+h<=3. But the effective residue is s'=12, requiring D_A-h>=4 in (6), contradicting (5). This proves H=h.

It now suffices to prove

    sum_{A' complementary to F} E_{A'} = 0 mod 2^{k+3}.   (9)

Indeed each E_{A'} is divisible by 2^{k+2} (or zero) from the embedding count, and (7), with N0 valuation h=H, has outside valuation r-w-z-delta plus this weight. Since w+delta=L+1 and k=4+z, (9) yields a.

We give elementary parity counts of critical support configurations, retaining the zero-row and repeated-row categories so the argument is valid for arbitrary primary shapes and V0. In full torus coordinates view A'^* as F_2^k/R', where R'=A'^perp is the relation space among the k row characters. The complement condition is a nondegenerate pairing R' x F. Within a fixed linear-isomorphism type of the distinct nonzero row set J, and a fixed partition of coordinates into equal and zero labels, E_{A'}/2^{k+2} has constant parity: M(J,S) is fixed, and the quotient epimorphism factor depends only on the primary shapes grouped by these labels (source isotypes are uniform, except the specified zero isotype). Noncritical J types already have even normalized weight. Thus it is enough to count each critical category modulo two.

For k=5, critical J must have size five, type 8f, so R' is generated by a weight-three vector (triangle relation); all labels are distinct and nonzero. If F=span(f), the complement indicator is the dot product of this relation vector with f. Summing weight-three vectors gives zero mod2 since each coordinate occurs binom(4,2)=6 times. Thus the category is even.

For k=6, critical J can be type 8f (five nonzero labels) or type 1ad (six nonzero labels). In the first case exactly one row is zero or exactly one pair of rows is equal. Fix that zero coordinate or equal pair. Its relation vector b is respectively a weight-one coordinate vector or the weight-two sum of the pair. Modulo span(b), the other five distinct labels have exactly one triangle relation of weight three in their five merged coordinates. The possible relation planes are span(b,u) for the ten such triangles, each appearing once. Their Pluecker bivectors b wedge u sum to zero, since each merged coordinate occurs in six triangles. Nondegeneracy of the pairing with the fixed two-plane F is the determinant, a linear functional of this Pluecker bivector; hence the category count is even.

For type 1ad all six rows are distinct and nonzero, and its two-dimensional relation code has the three nonzero weights 3,4,5. Equivalently its weight-three and weight-four supports cover all six coordinates and intersect at one distinguished coordinate. Every such relation plane has this type by coordinate permutation. There are 6*binom(5,2)=60 planes, with canonical weight-three and weight-four basis a,b. For a fixed coordinate pair {i,j}, the Pluecker coefficient a_i b_j+a_j b_i is one in 20 planes where the distinguished coordinate is one of i,j, and in 24 where it is another coordinate and i,j lie in opposite exclusive supports (4 choices of distinguished coordinate, 2 choices of which is in the weight-three support, 3 choices of its other exclusive member). Total 44, even. Thus the sum of all Pluecker bivectors is zero and this category too has even complement count.

This proves (9) for every F, and completes the torus cancellation at s=13,14. The argument includes arbitrary coordinate primary shapes, since the categories isolate precisely the data on which e0 parity depends. Together with (4) and the original one-unit bound, the lower half of (1) is proved.

## 6. Attaining single-transposition target at residue 15

We now build an actual target for the exceptional case with eta=1. Choose ell=3 mod4 and height h0 with the cumulative count S_h0=sum_{t<=h0} M_{ell,t} odd; such a height exists by finite differences. Let K=C_{ell^{h0}}^5, with torus D0=F_2^5 of coordinate sign changes. Write beta for the coordinate transposition (12), f=e1+e2, and let J0=span(f0,b0) be a two-dimensional P-module with action g f0=f0, g b0=b0+chi_0(g) f0, where chi_0,chi_1,chi_2,chi_3 is a dual basis of P*. Map f0 to f and b0 to beta. The image is elementary abelian: beta fixes f. For i=1,2,3 let T_i be the preimage of the socle in the quotient R->F_2[x_i]/(x_i^2), U_i its kernel, and lambda_i:T_i->F_2 the socle coordinate. For L>=6 put

    M=R^{L-2} direct sum T_1 direct sum T_2 direct sum T_3 direct sum J0,
    B=M semidirect P, r0=dim M=16L+15.

Map the regular copies trivially to Aut(K), each T_i by lambda_i to sign coordinate e_{i+2}, and J0 as above. These images commute. The P-action on K is the diagonal homomorphism

    eta_P(g)=chi_0(g)e1+chi_1(g)e3+chi_2(g)e4+chi_3(g)e5.

It conjugates beta to beta times chi_0(g)f, precisely the specified action on b0; all other images are invariant. Thus these maps define a homomorphism B->Aut(K). Set H=K semidirect B.

The 2-rank of H is r0: B is a Sylow 2-subgroup, M is elementary of dimension r0, and a subgroup projecting to a rank t>=1 subgroup of P meets M in fixed points of dimension at most 16(L+1)/2^t+2 (the first summands embed in R^{L+1}, J0 has dimension two). Adding t still gives <=r0 for L>=6.

Every source map to B kills N, and is determined by sigma:P->P and a cocycle into the pulled-back M. We first count maps whose sigma is invertible. Untwist by sigma. A cocycle into J0 must take values in span(f0): for a generator with chi_0=1 the order-two equation forces this, and commutation with the other generators forces the same for them. Conversely any linear map P->span(f0) is a cocycle. Thus the faithful P actions on K are all diagonal, with untwisted row tuple

    (a+chi_0, a, b, c', d'),   a in P* arbitrary,
    b in {0,chi_1}, c' in {0,chi_2}, d' in {0,chi_3}.       (10)

The three latter variations come from the lambda_i cocycle images, each the line span(chi_i) by the socle-preceding coboundary potential in R. The fiber dimension of each T_i label is dim Z^1(P,U_i)=14 (regular exact sequence with both socles of dimension one); regular copies contribute 15 each. Every tuple in (10), and every invertible sigma, therefore has the same cocycle fiber size 2^{15(L-2)+42}=2^{r0-L-3}.

For each resulting row f' on K, the lifts to K of the P-part have size ell^{h0} for nonzero f', one for zero by coprime averaging. The equivariant maps from N have counts ell^{S_h0} if f' in S, ell^{S0} if f'=0, one otherwise, where S0=sum min(h0,g) over primary cyclic summands of V0 at ell. Remove the common odd constant ell^{5S0} from all weights. Put

    t=ell^{h0-S0}, u'=ell^{S_h0}
    W(0)=1, W(f' nonzero outside S)=t, W(f' in S)=t u'.

Here t is a 2-local unit (negative exponent allowed), u'=3 mod4. The faithful coefficient after extracting the common fiber is the exact finite polynomial

    P_S(t,u') = sum_{sigma in GL_4(2)} sum_{tuples in (10)}
                    product_{five rows f'} W(sigma^* f').

Write B'=t-1, Delta=u'-1, so v_2 B'>=1 and v_2 Delta=1. The exhaustive witness census enumerates all 20160 ordered independent bases and all 128 tuples (10), accumulates coefficients of t^i u'^j, and independently cross-checks by factoring the free-pair and three binary choices. Binomial expansion in B',Delta gives

    every coefficient c_{a,b} except (a,b)=(0,5) has
        v_2(c_{a,b})+a+b >=9 (zero ignored);
    c_{0,5}=504,1896,17640,32472 respectively for
        S=8f,1ad,3bf,bdf.

Each displayed coefficient has valuation three. Thus P_S(t,u') has valuation exactly eight for every allowed t,u', since its unique term of minimum valuation is c_{0,5} Delta^5. The exact C3 coefficient values (t=u'=3) are 1464069888, 2090499840, 5268402432, 6979795200, all of valuation eight. This proves the faithful contribution has valuation r0-L+5.

Finally the noninvertible sigma contribution is divisible by 2^{r0}, including any maps with permutation action on K or a smaller image of N. To see this without an erroneous diagonal-lift assumption, use the original E-orbit/twist partition with E=M, of maximum rank r0. Projection of any phi:P->H to B induces sigma. On every invariant core U<=M, conjugation by phi(g) is the action of sigma(g): project to B, which is injective on M, and use that M is abelian normal in B. If sigma is noninvertible this action is nonfaithful. The subset is preserved by E-conjugation and cocycle twists since their values lie in M and project trivially to P. The nonfaithful orbit lemma of A13 therefore gives divisibility by 2^{r0} on each such combined orbit. Since L>=6 the faithful valuation r0-L+5 is strictly below r0, so no cancellation can change it.

This realizes precisely the lower endpoint at s=15. At all other residues the regular-module p-group target and rank-one padding attain the full correction as in the previous theorem; when L<=6 and no saving is required, padding alone suffices. Together with Sections 2-5 this proves (1).

## 7. Evidence and limits

[Python census](../sims/check_exceptional_rank_four13.py), blob eeb651e8742ef4e4f1b01ada13adacf51c804a2e, exhaustively checks all critical J subset orbits, all automorphisms and elementary order-four subgroups, and all 20160*128 faithful label tuples for each of the four exceptional supports (10,321,920 direct terms total, independently cross-checked by factored polynomial counts). All PASS. [Lean companion](../sims/ExceptionalUniformFour13.lean), blob f7fd8a903c0e3ab6229410a3226942b793c4b81d, checks eleven declarations including all 60 weight-(3,4,5) relation planes and their 15 Pluecker coordinate counts, critical surplus budgets, lift divisibility, and witness valuation gates. Lean 4.36.0-rc2 PASS with only propext, Quot.sound, Classical.choice or no axioms; no sorry or native_decide. The finite census is a proof of the small combinatorial claims by complete enumeration, not a random search. The torus parity counts in Section 5 are also proved analytically. The new group/module arguments are analytic; independent mathematical review is requested, especially the sharpened residue step, free truncated regular block, and enlarged-core cancellation. The prior A39/A27 affine residue proofs are explicit dependencies. This is a quantitative companion classification for all d=4 uniform nonzero isotypes, including V0, not a new original-question solution or external-priority claim. For d>4 the same four exceptional configurations are still open in general; the dimension-four cancellation uses the sharp equality budget in an essential way.

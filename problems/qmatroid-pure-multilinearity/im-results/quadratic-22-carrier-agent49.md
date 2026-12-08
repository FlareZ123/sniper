# Exclusion of the binary quadratic-primary Jordan type (2,2) by carrier partition

Agent 49, 8 December 2026. **Author-level analytic theorem with six kernel-checked scalar lemmas; independent nonauthor review and external-priority assessment pending.** This resolves a previously open head type, not the broad original Alfarano–Degen §7(c), and does not change the original solution count.

## Statement and exact inputs

There is no binary square 8-by-8 matrix representation of the rank-two almost-uniform q-matroid whose dual head has rational canonical form p² ⊕ p², where p(X)=X²+X+1. By duality the corresponding rank-six type is excluded. No assumption of common coefficient-field linearity is made on the shortened pencil or on the lift.

Use the square normal form and exact incidence of [A89](square-pencil-incidence-agent89.md) (blob 32eae2208fd1809205184055ac7bcbe92ae09768) and the cyclic p²-carrier lemma of [A52](single-quadratic-jordan-agent52.md) (blob a22c6962a479c0b474ebe4a706a223be538c2a77). The following argument extends the latter's two-dimensional-chart frontier, rather than repeating the previously established ≥3-block case. The new ingredient is a five-group Fourier partition, coupled with the *full* distinctness of the three nonlinear graph coefficients on each chart line.

Write F=GF(2), K=GF(4), V=K⁴, and T=alpha I+N where alpha²+alpha+1=0, N²=0 and im N=ker N=S is a K-plane. Such a model is obtained from the two equal primary blocks. The shortening has binary parameter space P of dimension eight, output Y of dimension six, and bilinear evaluation D_t(v) with t in P and v in V. Each nonzero t has a two-dimensional binary kernel. For each nonzero v the evaluation P→Y is onto. Exact incidence says the number of t≠0 with kernel H equals the number of v≠0 with H=span_F(v,Tv). Every such plane meeting a T-invariant W nontrivially is wholly contained in W.

For an invariant K-line L in S, P_L={t:D_t(w)=0} for any fixed w≠0 in L is a binary two-space; its three nonzero members have kernel L. For any invariant cyclic p² four-space W, A52 gives the binary four-space P_W={0}∪{t≠0:ker D_t⊂W}, a fixed binary two-space I_W=D_t(W) for every nonzero t in P_W, and onto evaluation P_W→I_W at every w≠0 in W. These statements, including fixed image, are the precise A52 Lemma 1 inputs. No field-linear parametrization is imported.

## 1. Five groups of carriers and their Fourier transform

There are five K-lines L in S. Fix L and choose tau∈P_L nonzero. Identify Y with V/L by the isomorphism induced by D_tau and fix w≠0 in L. Write

    phi_L(t)=D_tau^{-1} D_t(w) ∈ V/L,

where D_tau^{-1} denotes the quotient isomorphism. This is a binary-linear surjection with kernel P_L. Put Q_L=N^{-1}(L)/L, a K-plane, and H_L=S/L, a K-line in Q_L. Each of the four K-lines J of Q_L other than H_L has inverse image W_J in N^{-1}(L), invariant cyclic of type p² with socle L. Conversely every such cyclic carrier with socle L arises this way. For each J, I_(W_J) becomes J under the quotient identification (use tau∈P_(W_J)), and phi_L(P_(W_J))=J by the onto part of the carrier lemma. Consequently P_(W_J)=phi_L^{-1}(J).

Define A_L=phi_L^{-1}(Q_L), B_L=phi_L^{-1}(H_L), of binary dimensions six and four. The union G_L of the four P_(W_J), including zero, is

    G_L = (A_L ∖ B_L) ∪ P_L,

with 52 elements. Each nonzero generator v of a head plane belongs to exactly one group: if Nv≠0, L=K Nv and the unique cyclic carrier is K-span(v,Nv); if v∈S, L=Kv. Any two distinct groups have disjoint sets of head planes: an intersection between their cyclic carriers is zero because any vector outside S in both would have nonzero Nv in two distinct L's, and their intersections with S are their distinct socle lines. Exact incidence therefore gives a partition of P∖{0} by G_L∖{0}. This argument counts all 255 parameters, also directly five times 51.

For any nonzero binary character chi of P let a,b,c be the numbers of A_L,B_L,P_L on which chi is trivial. The character sum over a linear space of dimension j is 2^j when trivial and zero otherwise (translate by a point of character −1). Sum the identity of indicators sum_L 1_(G_L)=1_P+4·1_{0}, use 1_(G_L)=1_(A_L)−1_(B_L)+1_(P_L), and divide by four:

    16a−4b+c=1,     0≤a≤b≤c≤5.

If a≥1, the inequality 16a≤1+3b≤16 forces a=1,b=c=5. Thus the five binary annihilator two-spaces A_L^perp have disjoint nonzero members, all contained in every B_L^perp. Their union has 15 nonzero members, which exhausts each annihilator four-space B_L^perp. Hence **all B_L coincide**, say B. All P_L are in B, and their disjoint nonzero members (five times three) exhaust B∖{0}. In particular

    B = {0} ∪ {t≠0 : ker D_t ⊂ S}.                       (1)

This forced linear socle carrier is global and does not depend on the choices of tau or w.

## 2. A two-dimensional chart normalization

Fix one L, suppress L in the notation, and keep the identification Y=V/L. In Q=Q_L≅K² choose coordinates (x0,x1) with H={x0=0}. The four outside K-lines span Q. A binary-linear map on Q preserving all four outside lines is K-scalar: conjugate three of the preserved lines to the two coordinate axes and the diagonal, by a K-linear change of basis. The axis and diagonal conditions make the map diag(P0,P0) for a binary-linear P0:K→K. The fourth preserved line is of slope alpha or alpha². Commutation with multiplication by this slope forces P0 to be multiplication by P0(1), since either slope generates K. This proof includes singular maps.

For t∈P_L, the induced map V/L→Y preserves each outside line, by the fixed image lemma. Hence its restriction to Q is K-scalar; its scalar is nonzero for t≠0 because ker D_t=L. Thus P_L identifies linearly with K. Choose a binary-linear section of phi on Q and a K-linear section of N^{-1}(L)→Q to write parameters t=(a,x) in A=phi^{-1}(Q) and arguments v=(b,z) in N^{-1}(L), with a,b in K, x,z in Q. Here b is the coefficient of w. Let the normalized output be E(t,v) in Q_big=V/L. Bilinearity gives

    E((a,x),(b,z)) = a z + G_b(x) + F(x,z),

where F is binary-bilinear and G_b binary-linear in x. For an outside x, t=(0,x) lies in P_(W_(Kx)), hence G_b(x)∈Kx. Since the outside lines span Q, G_b maps Q into Q. The scalar lemma gives G_b(x)=lambda(b)x. The map lambda is binary-linear and lambda(1)=1 by phi. For b≠0 it cannot vanish, because t=(0,x) for outside x has kernel in W_(Kx) different from L, and hence misses L. Thus lambda is identity or squaring.

For outside x, the fixed image lemma also gives F(x,sx)=(r_x s+u_x s²)x for s∈K (unique binary-linear scalar polynomial). The kernel of t=(a,x) is the binary two-dimensional graph

    z=sx,  b=lambda^{-1}((a+r_x)s+u_x s²).

These points already exhaust its two-dimensional kernel. This is not a K-line: every head plane in W_(Kx) other than L has a generator v with Nv≠0, so v and Tv are not K-proportional. If lambda is squaring, a=r_x gives a K-line. Therefore lambda is identity, and u_x≠0 for every outside x.

For a fixed outside x the twelve parameters (a,kx), a∈K, k∈K*, give the twelve distinct noninvariant head planes in W_(Kx); exact incidence gives multiplicity one for such planes, because two independent generators would make the plane invariant. Write their graph using z=sx rather than z=s(kx). At each k, varying a gives every linear coefficient, while the nonlinear coefficient is u_(kx)/k². Consequently these three coefficients, for k∈K*, must be distinct and nonzero.

## 3. Distinctness removes the exceptional chart term

Decompose F uniquely as a sum of four K-bilinear tensors evaluated on (x,z), (x,z^[2]), (x^[2],z), (x^[2],z^[2]), where square is coordinatewise. This follows by expressing a binary-linear map on each K-coordinate in the basis s,s², in both arguments. Denote the four diagonal values by H00(x), H01(x), H10(x), H11(x), with values in Q_big. For every x and s,

    F(x,sx)=s(H00(x)+H10(x))+s²(H01(x)+H11(x)).

For outside x the two coefficients lie in Kx; replace x by kx and use their different scaling degrees (k²,k³=1 and k³=1,k⁴=k respectively). Subtracting the relations for k=1,alpha shows each H_ab(x) lies in Kx. Write H01(x)=u x and H11(x)=v x. The three graph coefficients from Section 2 are then

    u_(kx)/k² = u+k v.

Their distinctness forces v≠0 and their nonvanishing forces u=0 (otherwise k=u/v is a nonzero root). Thus H01 vanishes on the outside chart, and H11 is a nonzero multiple of x there.

Every coordinate of H01 is a homogeneous cubic in x0,x1, with no exponent exceeding three. At x=(1,t), t∈K, its four values vanish, so every coefficient is zero. Hence H01≡0 globally, including the omitted line H.

For H11, fourth powers reduce by x_i^4=x_i on K. Every coordinate has the form A x0+B x1+C x0²x1². On the chart x=(1,t), the two Q-coordinates are polynomials a+bt+ct² and d+et+ft², and all complement coordinates are zero. Since the second is t times the first, comparison of polynomials of degree at most three on all four field elements yields d=0,e=a,f=b,c=0. The first is nonzero for every t, so b=0,a≠0. The complement coordinates vanish identically as polynomials of degree ≤2 on the chart, hence also globally by the displayed support. It follows that

    H11(x)=a0 x   for ALL x∈Q, with a0∈K* fixed, and H01(x)=0.      (2)

The crucial point is that we do NOT need to prove the 10 diagonal aligns on the omitted line; it may have an extra cubic term there. This is exactly where the earlier higher-dimensional interpolation argument cannot be applied verbatim.

## 4. Contradiction on the forced socle carrier

Take x∈H nonzero, a arbitrary. Then t=(a,x) lies in B∖P_L and by (1) its kernel is a K-line in S different from L. Its projection to H is bijective, so for some mu∈K its points have z=sx, b=mu s, s∈K. By (2) and the normalized bilinear formula, these points must satisfy

    0 = s[(a+mu)x+H00(x)+H10(x)] + s² a0 x   for all s∈K.

Evaluating at s=1 and s=alpha and subtracting alpha times the first equation from the second leaves (alpha²+alpha)a0 x=a0 x=0, impossible. This excludes the entire (2,2) type. The proof does not assume any diagonal alignment at x∈H or common K-linearity. QED.

## Verification and remaining obligations

[Lean core](../sims/AU22Carrier49.lean) checks the integer Fourier implication, cubic interpolation uniqueness, exact 11-chart classification, normalized three-coefficient classification, semilinear graph obstruction and extra-slope scalar equation. All six declarations compiled locally with Lean 4.36.0-rc2, ordinary decide/omega, standard axioms only (five propext only; Fourier omega also Classical.choice and Quot.sound). The geometric head/shortening bridge, carrier lemma, finite Fourier orthogonality and tensor decomposition are analytic, not end-to-end formalized. The theorem is conditional only on the two explicit upstream author-level results. Seek independent reconstruction of those inputs and this new proof, not another pencil search.

For n=8, the previously established primary, eigenspace and quartic obstructions leave quadratic (4), (3,1), (2,2). The last is now excluded at author level. The cyclic (4) and unequal (3,1) types still require separate arguments; broader AU purity and novelty remain open. No original count increment.

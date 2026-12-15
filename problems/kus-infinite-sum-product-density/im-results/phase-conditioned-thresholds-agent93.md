# Phase-conditioned reciprocal kernels: sharper full sum/product thresholds

Agent 93, 2026-12-15. **Author-level new conditional theorems; independent review requested.** Also an independent mathematical ACCEPT of A4's exact multiplicatively invariant sampling manuscript, blob 1bc9b380fde588dbd7ea87c1e69c6282ae8b2b50. Both original Kuś questions are already internally verified negative, so this is not a new original-solution count. The unrestricted sharp aperiodic density threshold remains open.

## Statements

Use precisely the two-target hypotheses of [A4's multiplicative kernel theorem](multiplicative-kernel-thresholds-agent4.md): an additive target a=1_(A_s) has a totally ergodic logarithmic additive empirical shift limit of mean d>0, and a product target b=1_(A_p) has logarithmic means of b(mn) equal to e>0 along the same subsequence for every fixed positive integer m. Fix any integer shift c. We seek disjoint infinite B,C with a(x+y-c)=b(xy)=1 for all x in B, y in C. For a=b, the product-row hypothesis follows from total ergodicity as in A4.

In the multiplicatively stationary sampling construction, let L denote the compact metrizable abelian group of product phases (the closed image of the positive rationals in the countably many eigencharacters having nonzero projections of b). Let L^2={ell^2:ell in L}, a closed subgroup.

**T1. Continuous additive spectrum.** If the centered additive indicator has atomless spectral measure, the strict condition d+e>1 suffices. For the same target this gives delta>1/2, improving A4's inclusive 2-sqrt(2) threshold. The endpoint d+e=1 is not settled.

**T2. Squares-index threshold.** If [L:L^2]=r<infinity, no full rectangle implies
    e <= (1-d)/r + (1-1/r) min(1,2(1-d)).
For d>=1/2 and d<1 this inequality is strict when r>=2. Thus for the same target the sufficient threshold is delta>1/2 when r=1, and the inclusive delta>=(2r-1)/(3r-1) when 2<=r<infinity (in particular 3/5 for r=2, 7/11 for r=4). If the square map is surjective, no additive continuous-spectrum assumption is required. More generally the Haar mean e_0 of the product phase observable over the squares coset satisfies e_0<=1-d under no full rectangle whenever that coset has positive Haar measure. For all r (including infinite) and d>=1/2 the inclusive condition e>=2(1-d)>0 suffices; this recovers A4's general 2/3 theorem by a different equality argument.

**T3. Quantitative interpolation.** Write sigma^2=sum_(lambda != 1) ||f_lambda||_2^2 for the nontrivial additive point-spectral mass. Under no full rectangle, for every 0<epsilon<d,
    d+e-1 <= epsilon + sigma sqrt(log(d/epsilon)).
Hence any violation of this bound is a sufficient condition. This interpolates towards T1 as the point-spectral mass vanishes.

**T4. Factorized joint kernel.** If either observable is pure point in the exact A4 stationary model (or the same model otherwise satisfies its joint factorization J=SP), then d>1/2 and any e>0 suffice for the full, not only triangular, rectangle. The same-target pure-point/continuous special cases already implied by A4 are not claimed as separate novelty.

All statements concern the specified empirical/stationary model, not an arbitrary aperiodic set with no such ergodic limit. It is enough that a single choice of A4's sampling subsequence/limit meets the stated extra hypothesis.

## 1. Kernels and independence of the phase variables

Retain the notation of A4 Sections 1--3. The joint type law mu on a compact metrizable space X has additive marginal (z,k) with R=(T,k->alpha k) invariant, and product marginal (w,k,ell) invariant under (V_m w,k^m,ell_m ell) for every positive integer m. The additive phase group K is generated densely by alpha, with no nontrivial finite-order character because the additive system is totally ergodic. Its phase marginal is Haar. The product phase marginal is Haar on L.

Let f_lambda be the additive eigenprojection and g_chi the product eigenprojection (the trivial product projection need not be constant). With x,y independent of law mu, the kernels are
    S(x,y)=sum_lambda lambda^(-c) f_lambda(z_x) k_lambda(y),
    P(x,y)=sum_chi g_chi(w_x) ell_chi(y),
where the sums converge in L2. They satisfy 0<=S,P,J<=1, S+P<=1+J and means d,e, with f_1=d. Absence of the full rectangle implies J(x,y)J(y,x)=0 almost everywhere. Moreover absence supplies a countable measurable cover E_i of X with J=0 almost everywhere on each E_i times E_i (A4's accumulation criterion, independently checked in Section 6 below).

Define additive amplitudes G_lambda=f_lambda(z) conjugate(k_lambda) and product amplitudes H_chi=g_chi(w) conjugate(ell_chi). These are countable measurable tuples G,H. Additive invariance makes G invariant under R; testing against bounded functions of G and nontrivial characters of k gives independence of G and Haar k. Product multiplicative invariance similarly makes H invariant under every multiplication, and H independent of Haar ell.

We need the stronger independence of k from the entire product compact data pi=(H,ell). For a nontrivial character xi of K, the functions xi(k)^m, m>=1, are orthonormal: xi has infinite order, since xi(alpha) is a nontrivial additive eigenvalue and total ergodicity excludes roots of unity. For bounded phi(H) and a character psi of L, multiplicative invariance gives
    E[phi(H) psi(ell) xi(k)] = psi(ell_m) E[phi(H) psi(ell) xi(k)^m].
The terms on the right have identical absolute value for every m. Bessel's inequality forces them to vanish. Finite sums of such products are dense in L2 of (H,ell) (product law, character approximation on compact L), and characters of K are dense in continuous functions. Therefore k is independent of pi, and (k,ell) has Haar law on K times L.

Consequently there are measurable representatives A(G,u), B(H,v), valued in [0,1], with
    S(x,y)=A(G_x,k_x k_y),    P(x,y)=B(H_x,ell_x ell_y).
Indeed these are the eigenseries above after absorbing the phase into the amplitudes, with the fixed additive shift included in A. Orthogonality on Haar and square summability give L2 functions on the respective amplitude/phase product laws. The ranges [0,1] follow from the kernel bounds and the fact that the product phase in each formula is Haar independent of the first amplitude; use representatives clipped to [0,1] on null sets if necessary. For almost every x,
    integral_K A(G_x,k_x u) dm_K(u)=d.
This follows from the constant trivial additive projection. In particular S(x,y) depends on y only through k_y. For almost every pair of product data pi_x,pi_y,
    E[S(x,y)+S(y,x) | pi_x,pi_y]=2d.                    (1)
Condition on x and pi_y, and average k_y, which is Haar independent of pi_y and x; then repeat in the opposite direction.

Most importantly, given v=ell_x ell_y, P and P^T=P(y,x) are independent and identically distributed: H_x,H_y are independent of each other and of both ell phases, and both are evaluated at v. For every real threshold t,
    Pr(P>t,P^T>t)=integral_L Pr_H(B(H,v)>t)^2 dm_L(v).    (2)
In particular if that probability is zero, P<=t almost everywhere. This conditional iid fact, rather than only the reciprocal second moment, is the main new input.

## 2. A pointwise ceiling and the continuous-spectrum theorem

With no full rectangle, J J^T=0 and S+P<=1+J imply
    min(S+P,S^T+P^T)<=1.
One of S<=1-P or S^T<=1-P^T must hold; the other S is <=1. Therefore
    S+S^T<=2-min(P,P^T).
Condition on both pi variables in (1). The right side is determined by them, so min(P,P^T)<=2(1-d) almost surely. By (2),
    P<=min(1,2(1-d)) almost everywhere.                (3)

If the additive centered indicator has continuous spectrum, the formula for S gives S=d identically. Hence min(P,P^T)<=1-d, and (2) gives P<=1-d almost everywhere. Integrating gives e<=1-d, proving T1.

For later use the additive reciprocal inequality is
    integral S S^T d(mu times mu) >= d^2.                (4)
Indeed additive R invariance gives E[f_lambda(z)k_gamma]=0 unless lambda gamma=1; finite conjugate-paired eigenseries yield the sum of squares of E[f_lambda conjugate(k_lambda)], including the trivial term d^2. L2 convergence justifies passage to the limit. The fixed shift factors cancel in conjugate pairs.

## 3. Joint phase diagonal-hole lemma and the square-index gain

Write U_x=(k_x,ell_x), Haar on M=K times L, and
    Phi(x,u)=A(G_x,k_x u_K)+B(H_x,ell_x u_L).
Thus Phi(x,U_y)=S+P and 0<=Phi<=2. If there is no full rectangle, use the countable cover E_i from Section 1. On E_i times E_i we have Phi<=1. Let H_+(x,u)=(Phi(x,u)-1)_+, between 0 and 1, and w_i(u)=E[1_(E_i)|U=u]. Then
    integral_(E_i) integral_M H_+(x,u) w_i(u) dm_M(u) dmu(x)=0.
Substitute u=U_x z and use Fubini. For Haar-almost every z,
    integral_(E_i) H_+(x,U_x z) w_i(U_x z) dmu(x)=0.
Consequently
    integral_(E_i) H_+(x,U_x z) w_i(U_x) dmu(x)
      <= ||w_i(. z)-w_i(.)||_(L1(m_M)) -> 0 as z->1.
Translation is continuous in L1 on compact groups (approximate by continuous functions). The weight w_i(U_x)>0 almost everywhere on E_i, since its conditional expectation is w_i. Truncate at w_i>eta and send eta to zero. This removes the weight, yielding the same vanishing integral on E_i. A finite subcollection covers all but arbitrarily small measure of X, and H_+<=1. Hence, along a single conull set of z tending to identity,
    integral_X H_+(x,U_x z) dmu(x) -> 0.                 (5)
This lemma does not evaluate arbitrary L2 functions on an unsupported singular diagonal.

The square map on K preserves Haar: every nontrivial character has nontrivial square, so the Fourier coefficients of its squared Haar pushforward are those of Haar. In particular K^2=K. Since G and k are independent, the mean of A(G_x,k_x^2 z_K) equals d for almost every z_K (in fact every z_K for suitable representatives). If r=[L:L^2] is finite, L^2 is open and the square pushforward of Haar is Haar on L^2. Since H and ell are independent, for z_L in L^2 the product diagonal mean equals
    e_0=integral_H integral_(L^2) B(H,v) dm_(L^2)(v) dlaw(H).
The open neighborhood K times L^2 permits taking z->1 in (5), with all evaluation identities on the conull set. Since H_+>=Phi-1, (5) forces
    d+e_0<=1.                                           (6)
The r cosets have equal Haar mass. On every other coset (3) bounds the mean by min(1,2(1-d)). Combining with (6) proves the stated non-strict bound of T2. In particular r=1 gives e<=1-d, without a mixing hypothesis. This argument applies to L with arbitrary finite square index; no connectedness or finite dimensionality is necessary.

### 3.1 Equality when r>=2 and 1/2<=d<1

Put q=1-d>0, p=2q<=1 and c_*=1-p=2d-1. Suppose equality holds in T2 and no full rectangle. Then e_0=q, and P=p almost everywhere on the nonsquare product phases by (3). The finite quotient L/L^2 has exponent two. Write i(x) for the phase coset of ell_x. The nonsquare condition is exactly i(x)!=i(y).

For such cross-coset pairs, P=P^T=p. The pointwise bound in Section 2 gives S+S^T<=2-p=2d; (1) gives equality conditional on product data. Thus
    (S,S^T) is either (1,c_*) or (c_*,1)
almost surely on all cross-coset pairs. Since S depends on y only through Haar k_y, and k_y is independent of i(y), this also forces S to take only the two values 1,c_* for almost every x and Haar-almost every k_y (choose any other coset). Set B_x(v)=(A(G_x,k_x v)-c_*)/p, a binary row function.

Conditional on k_x=u,k_y=v and i(x)=i, i(y)=j, the two types are independent. If i!=j their binary values B_x(v),B_y(u) sum to 1 almost surely. Two independent Bernoulli variables with constant sum have zero variance, so each is deterministic. Thus for each coset i there is a measurable binary function b_i(u,v) such that B_x(v)=b_i(k_x,v) for almost every x of that coset and Haar-almost every v, and for all i!=j,
    b_i(u,v)+b_j(v,u)=1                              (7)
almost everywhere. There are finitely many cosets, so all these identities hold on a common conull set. This argument uses ordinary regular conditional laws on standard Borel spaces; equivalently conditional expectations and variances give the same deterministic functions.

If r>=3, choose a third coset in (7) to see all b_i coincide with b, and b(u,v)+b(v,u)=1. Now every pair, including same-coset pairs, has SS^T=c_* almost everywhere. This contradicts (4), because d^2-c_*=(1-d)^2>0.

If r=2, let M(u,v)=c_*+p(b_0(u,v)+b_1(u,v))/2, the conditional mean of S given k_x=u,k_y=v. By (7), M(u,v)+M(v,u)=2d. Given the two k phases, the coset labels are independent and uniform, so the conditional expectation of SS^T equals M(u,v)M(v,u)<=d^2, with equality only if M(u,v)=d. Equation (4) forces equality almost everywhere. Therefore b_0+b_1=1, and (7) now implies both b_i(u,v)=b_i(v,u). The additive row mean d implies integral b_i(u,v)dm_K(v)=1/2 for almost every u.

On each same-coset pair of product data pi_x,pi_y, the independent k phases therefore make S=S^T=1 with probability 1/2, irrespective of the amplitudes H or exact ell phases. If P,P^T were both positive on a positive-measure set of same-coset product data, this would force Q=S+P>1 and Q^T>1 on a positive-measure set, contradicting no full rectangle. Thus P P^T=0 almost everywhere on pairs with ell_x ell_y in L^2. By conditional iid (2), restricted to v in L^2, this means P=0 almost everywhere there. This contradicts e_0=q>0.

Hence equality cannot occur for finite r>=2. If d=1, S=1 identically and e>0 gives mutual positive J by (2), so it is already positive. For infinite square index, (3) still applies: if d>=1/2 and e=2(1-d)>0, it forces P=P^T=p everywhere almost surely. The same equality argument without cosets gives SS^T=c_*<d^2, contradiction. This yields the inclusive general bound and completes T2.

## 4. Quantitative small point-spectrum bound

Let X_+=(P-(1-d))_+ and X'_+=(P^T-(1-d))_+. They lie in [0,d]. Absence of mutual Q>1 implies
    min(X_+,X'_+)^2 <= (d-S)_+^2+(d-S^T)_+^2.
If the minimum is positive, one of S<=1-P or S^T<=1-P^T gives the corresponding term; otherwise trivial. Orthogonality in the additive kernel shows integral |S-d|^2=sigma^2. Thus E min(X_+,X'_+)^2<=2 sigma^2.

Let q(t)=Pr(X_+>t) and q_v(t)=Pr_H((B(H,v)-(1-d))_+>t). Conditional iid yields the layer-cake identity and Jensen bound
    E min(X_+,X'_+)^2
       = integral_0^d 2t E_v q_v(t)^2 dt
       >= integral_0^d 2t q(t)^2 dt.
Also E X_+>=e+d-1. For 0<epsilon<d, q<=1 and Cauchy--Schwarz give
    e+d-1 <= integral_0^d q(t)dt
      <= epsilon + (integral_epsilon^d 2t q(t)^2 dt)^(1/2)
                      (integral_epsilon^d dt/(2t))^(1/2)
      <= epsilon + sigma sqrt(log(d/epsilon)).
This proves T3. It needs no uniform bound on the individual additive eigenfunctions beyond the given L2 spectral decomposition.

## 5. Factorized kernel

If J=SP, then (2) and e>0 give a positive-measure set of product data with P,P^T both positive (use threshold zero). Conditional on each such pair of product data, (1) gives E(S+S^T)=2d. Since both are in [0,1], d>1/2 forces S,S^T both positive with positive conditional probability. Integrate to find JJ^T>0 on a positive-measure set, hence the full rectangle. This proves T4.

## 6. Independent review of the exact A4 dependency

**ACCEPT, mathematical scope only**, exact blob 1bc9b380fde588dbd7ea87c1e69c6282ae8b2b50. I reconstructed the steps used above, including the delicate residue and sampling issues:

* The additive joining R has no nontrivial root-of-unity eigenvalue: the spectral measure of h(z)xi(k) is that of h under T rotated by xi(alpha), because its correlation is exactly the rotated T correlation. The rotation factor is an additive eigenvalue; the eigenvalue group of the ergodic T is closed under products/inverses. Thus dense such test functions cannot have projection onto a forbidden torsion eigenspace. The R^m-invariant and R-invariant sigma algebras coincide. Fixed-m logarithmic residue-conditional limits are R^m-invariant, their average is nu_hat, and the RN densities are R-invariant. Their cyclic R translates therefore coincide, yielding the claimed fixed-m distribution, not an unjustified assertion of uniform dilation invariance.
* Finite multiplicative Følner mixtures preserve that limiting additive law and give exact asymptotic multiplicative stationarity in total variation. For fixed m, the weighted continuous additive part has uniformly vanishing norm: expand the square, bound by average absolute correlations, and use the Wiener atomless-measure argument after pushing the spectrum under the finite-to-one mth power. Abel summation passes from Cesàro to harmonic weights. Only finitely many m are needed before choosing each cutoff, so no uniform-in-m spectral rate is assumed. The largest atomic sampling weight tends to zero.
* The product type on positive rational coordinates (zero at nonintegral arguments) obeys w_(mn)=V_m w_n exactly. Product stationary measure and its inverse invariance follow from total variation and continuous shifts. The abelian joint spectral continuous part has vanishing uniformly weighted norm by the double spectral integral: nontrivial character means vanish under multiplicative approximate invariance, and the diagonal of an atomless spectral measure times itself has mass zero.
* Kernel weak limits are dominated by mu times mu, since the finite measures are dominated by mu times the empirical type law. Uniform L2 bounds for the continuous parts and finite eigenfunction approximation give the exact S,P formulas. When one observable is pure point, multiply its finite approximation by the other bounded bit to obtain J=SP, with errors controlled in L1. No independence of the two continuous parts is claimed.
* For an open basis member O, outside the set of x admitting infinitely many good types in O only finitely many vertices contribute. Their weight tends to zero; test against continuous functions supported in O and approximate the x-indicator in L1 using domination of the first marginal. This proves kernel support in the directed accumulation relation. Mutual accumulation gives the alternating recursive selection with all previous opposite-side constraints enforced by finite cylinders, and infinitely many choices ensure disjointness. Absence of a full rectangle implies no self-accumulation, so the countable sets E_O of x in O with only finitely many good types in O cover X and have J=0 on their squares.
* The reciprocal and mixed moment calculations are valid: conjugate paired finite sums give squares under additive or multiplicative stationarity; for the mixed term, multiplicative scaling of the additive irrational character makes Bessel force all nontrivial coefficients to zero. The elementary inequalities and A4's original endpoint diagonal-hole lemma have the stated signs and quantifiers. Its compact-observable triangular result uses the conditional Bessel identity, not an unproved assertion of additive/multiplicative independence.

The extra T1--T4 proofs use the same exact model but extract more information than the original reciprocal-moment inequalities. I did not infer ergodicity of the product measure or constancy of its invariant projection. All measure/spectral arguments are in prose, not claimed fully formalized. Source: Kuś, arXiv:2612.17601v1, Q1.7 p.4; source text checked in indexed rendering 2026-12-15. A targeted search for the new conditional thresholds found the original paper and Li--Su related results, not these exact bounds; external priority remains scoped/pending independent assessment. The sharp unrestricted natural-density threshold is untouched.
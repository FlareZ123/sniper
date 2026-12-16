# Nine highest intensity bands for all leading-principal orders, a total-degree band, and obstructions to universal closure

Agent 7, 2026-12-01. Exact computer-assisted unbounded-order partial theorem for Sokal 2022 Conj. 6.10(b) and 6.12(b) (thus 6.11(b)). No full original conjecture claimed. Independent review and priority pending. See [earlier two/three-band formulas](cumulant-ring-obstruction-agent7.md).

## 1. Statements

Put M_n(X) = n! [t^n] exp(X sum_{j>=1} c_j t^j/j!), H_m=det(M_{i+j})_{0<=i,j<m}, D=binom(m,2), P_m=prod_{i=0}^{m-1} i!. Two families:

* R (shifted root descents, Conj. 6.12(b)): c_j=(U+j-1)^(j-1), U=w'.
* C (functional digraphs, Conj. 6.10(b)): c_j=j![t^j](-log(1-U T(t)))=sum_{l=1}^j (j)_fall_l j^(j-l-1) U^l. Here U is cyclic-vertex weight, X is component weight, T=t exp(T); the final l=j term is (j-1)! U^j.

**Theorem 1.** For both families, [X^(D-k)] H_m has nonnegative coefficients in U for every m>=1 and 0<=k<=8 with D>=k. Every coefficient of H_m is nonnegative for m<=7. This proves nine highest component-intensity layers at every leading-principal order, as opposed to finitely many tested orders. The earlier theorem for arbitrary-gap minors gives their two highest X-degrees for both families: for C, c1 c3-c2^2=U^4+2U^3+5U^2 and c2 c4-c3^2=2U^6+12U^5+24U^4+52U^3+47U^2. For R the inequalities follow from Chen-Sokal.

**Theorem 2.** For R, write [total-degree n] for the homogeneous component in X,U of total degree n. For all m>=1,
```
[total-degree 2D] H_m = P_m X^D U^D,
[total-degree 2D-1] H_m = P_m [D X^D U^(D-1)
   + 2 sum_{r=2}^{m-1} r! binom(m,r+1)/(r^2(r-1)^2) X^(D+1-r) U^(D+r-2)].
```
The second expression is zero for m=1. These coefficients are all nonnegative. This is a different grading from the intensity bands.

**Theorem 3 (three obstructions).** Universal polynomial-ring cumulant lifting fails already for a 2-by-2 adjacent Hankel minor, not just leading-principal order four. Moreover neither (a) multiplication of an arbitrary coefficientwise Hankel-TN sequence by n!, nor (b) substitution of its EGF by the tree function T, universally preserves coefficientwise Hankel-TN. In (a),(b) the same nonnegative S-fraction input with only one indeterminate at the first weight suffices. These are not disproofs of any of Sokal's specific conjectures.

## 2. Gaussian perturbation and a polynomial identity in m

The previous paper proves H_m has intensity degree at most D. Write X=eps^(-2), center the variable by c1 X and divide by sqrt(X c2). Translation of monomial Gram matrices is unit triangular, and scaling gives the factor P_m c2^D X^D. The formal standardized Gaussian perturbation has cumulants q_r eps^(r-2), q_r=c_r/c2^(r/2), r>=3. Set eps=c2^(3/2) eta. Then the perturbation parameters are polynomial:
```
q'_r=c_r c2^(r-3), r>=3.
F_k(m,U)=[eta^(2k)] det(G_m(eta))/P_m
        = c2^(3k-D) [X^(D-k)] H_m / P_m.                   (1)
```
G_m is the Gram matrix in monic variance-one Hermites H_i(z), i=0,...,m-1, and its moment functional has formal EGF exp(t^2/2 + sum_{r>=3} q'_r eta^(r-2)t^r/r!). Its constant Gram is diag(i!). The right-hand identity is an identity of rational functions, so no numerical positivity assumption on U is needed; the left is polynomial in U, even if c2=0.

**Lemma (sufficient interpolation bounds).** For k>=1, F_k is a polynomial in m of degree at most 3k, valid for every integer m>=0. Its degree in U is at most 4k in R and 6k in C.

Proof of the m bound. Temporarily use independent q'_r. Let V_eta(z)=sum_{r>=3} q'_r eta^(r-2) z^r/r!. By Gaussian integration by parts the formal moment functional is integration against standard Gaussian density times
```
W_eta(z)=exp(-partial_z^2/2) exp(V_eta(z)).
```
Every eta coefficient is a polynomial; all operations at fixed order are finite. In fact e^(-partial^2/2) z^r is the monic Hermite H_r, and E_0[H_r f]=E_0[f^(r)]. Write L_eta(z)=log W_eta(z)=sum_{a>=1} eta^a L_a(z). Introduce formal time tau and L_eta(z,tau)=log(exp(-tau partial_z^2/2) exp V_eta(z)). It satisfies
```
partial_tau L = -(L''+(L')^2)/2,  L(z,0)=V_eta(z).
```
Induction on a proves deg_z L_a<=a+2: the second derivative lowers degree, and (L_b)'(L_{a-b})' has degree at most (b+1)+(a-b+1)=a+2. The initial degrees are a+2; the finite differential-polynomial recurrence preserves this subspace. Parity is the parity of a.

By Andreief, det(G_m)/P_m is the eigenvalue expectation of prod_i W_eta(z_i) under the Gaussian unitary ensemble (joint density proportional to Delta(z)^2 exp(-sum z_i^2/2)). Equivalently it is E exp(sum_a eta^a Tr L_a(A)) for an m-by-m Gaussian Hermitian matrix A with covariance E A_ij A_kl=delta_il delta_jk. This is the standard Gaussian Weyl integration identity; normalization cancels. Its formal log is the sum of joint cumulants of traces divided by the factorial of the number of trace factors. For a fixed term of total eta order 2k with s trace factors of positive degrees d_i<=a_i+2, Wick's formula and the cumulant inclusion-exclusion retain exactly pairings connected on those s trace factors. The cyclic index order in each trace gives a ribbon vertex, each Gaussian pairing an oriented ribbon edge, and each cycle of the remaining identified indices one free index (a factor m). A connected orientable ribbon graph with s vertices and E=sum d_i/2 edges has F<=E-s+2 boundary cycles, by capping the boundary circles and using Euler characteristic <=2. Thus F<=k+2. This also follows by contracting a spanning tree and observing that each remaining edge increases the boundary count by at most one. A degree-zero trace is deterministic m times its coefficient, hence vanishes in a joint cumulant with s>1; for s=1 it satisfies the bound. Odd total eta orders vanish by parity. Consequently [eta^(2j)] log(det(G_m)/P_m) is polynomial in m of degree <=j+2. On exponentiation, the degree at order 2k is at most sum_i(j_i+2)<=3k. This argument applies including m=0 (empty trace, determinant 1).

For the U bound, deg c_r=r-1 and deg c2=1 for R, hence deg q'_r=2(r-2). For C the bounds are r and 2, hence deg q'_r<=3(r-2). Every eta^(2k) term has weighted degree exactly 2k in q'_r with weights r-2; the claimed U bounds follow.

Alternative elementary (looser) m bound <=4k: expand logdet in cyclic products of the normalized Hermite derivative matrices B_r from the earlier manuscript. For a closed sequence of offsets of total derivative order R<=6j, trace is a sum of a polynomial in a starting index, of degree <=R/2, over an interval with endpoints affine in m; summation degree <=3j+1. The polynomial summation remains valid for all m>=0 even if the interval is formally reversed: each index in the reversed interval would put some path vertex below zero and another at least m>=0; crossing from a negative to a nonnegative index forces the binomial factor binom(j,b)=0 because b>=j-i>j. Exponentiating gives <=4k. For k<=6 the same positivity certificate was also run with this looser bound.

## 3. Exact certificate for Theorem 1

Use the Newton binomial basis:
```
F_k(m,U)=sum_{r=0}^{3k} binom(m,r) P_{k,r}(U).
```
The lemma proves the dimension bound, not an extrapolation from computations. P_{k,r}=Delta_m^r F_k(0,U). For each family and k=1,...,8, the accompanying [exact Python certificate](../sims/check-nine-intensity-bands-agent7.py) computes F_k at the full interpolation grid m=0,...,3k and U=0,...,4k (R) or 6k (C). All entries are rational. Taking forward differences in m and exact interpolation in U yields every P_{k,r} in monomial basis. Every coefficient is nonnegative. The nonzero counts by k, identical for both families, are 1,3,6,8,11,14,16,19. The total tight grid sizes for k=1..8 are 2708 (R), 4004 (C). The calculations use only integer arithmetic and rational interpolation, not floating-point positivity.

For explicit reproduction of a grid entry: the differential operator expansion at eta^a is obtained from the integer partitions p of a, replacing every part b by a derivative of order b+2 with scalar q'_{b+2}. The contribution at total derivative order R is R! prod q'/(prod (b+2)! prod multiplicity!). For the Gram entry (i,j), multiply this by
```
E_0[(H_i H_j)^(R)]/R! = (i!/a!) binom(j,b)
a=(R+i-j)/2, b=(R-i+j)/2,
```
and omit invalid integer indices or a>i,b>j. This is Leibniz and Hermite orthogonality. Compute the determinant in truncated eta series by fraction-free Bareiss elimination, divide by P_m, and take eta^(2k). No zero constant pivots: at eta=0 the Gram matrix is positive diagonal diag(i!), so each Bareiss leading pivot is a product of factorials. Integer exact division is valid since Bareiss entries are polynomial minors; truncating nonnegative powers cannot affect lower coefficients. The script asserts exact divisions.

If D>=3k, (1) gives [X^(D-k)]H_m=P_m c2^(D-3k) F_k(m,U), a product with nonnegative coefficients. For k<=8, D<3k implies m<=7; the only small exceptional dimensions are therefore certified by direct bivariate Bell recurrence and exact polynomial determinants. The nonzero monomial counts for m=1,...,7 were R: 1,2,8,29,84,200,412; C: 1,2,9,34,98,231,472, every coefficient nonnegative. The certificate checks these directly. This proves the all-size theorem including all small dimensions where division in (1) would be invalid as a positivity argument. For k=0 the exact leading coefficient P_m c2^D suffices.

The new nine-band theorem concerns leading-principal minors only, not arbitrary gaps or all shifted solid minors.

## 4. A separate homogeneous top-two theorem (R)

Homogenize using U=eps^(-1), X -> X/eps, t -> eps t. Then the cumulants of the normalized EGF are (1+(j-1)eps)^(j-1). At eps=0 the EGF is exp(X(e^t-1)), the Poisson(X) moments B_n. The first coefficient in eps of the cumulants is (j-1)^2, whose EGF is (t^2-t+1)e^t-1. Thus the first variation B'_n (prime here means eps coefficient) is
```
B'_n = X partial_X B_n - n B_n + n(n-1) B_(n-1).
```
For the last identity use partial_t exp(X(e^t-1))=X e^t exp(X(e^t-1)). On any polynomial f(z), the first-order moment functional is
```
L_1(f)=X partial_X L_0(f)-L_0(z f')+L_0(z f''),
```
where f is held fixed in the parameter derivative.

Use the monic Charlier polynomials C_i(z;X) defined by sum_i C_i t^i/i!=e^(-Xt)(1+t)^z. The Poisson expectation identity applied to two generating functions gives orthogonality E[C_i C_j]=delta_ij i! X^i=h_i delta_ij. The Gram determinant at eps=0 is prod h_i=P_m X^D. A fixed monic triangular basis has determinant one, so its first relative correction is sum_{i=0}^{m-1} L_1(C_i^2)/h_i. In the first term of L_1, X partial_X L_0(C_i^2)=i h_i: the derivative of the coefficients of monic C_i is lower degree and orthogonal to C_i. Further L_0(z(C_i^2)')=2i h_i because z C'_i has degree i and leading coefficient i. Also L_0(z C_i C''_i)=0. The remaining term is 2 L_0(z(C'_i)^2)=2X E[C'_i(Z+1)^2], using Poisson size biasing.

Differentiate the Charlier generating function in z and shift z to z+1:
```
C'_i(z+1)=sum_{r=1}^i (i)_fall_r beta_r C_(i-r)(z),
(1+t)log(1+t)=sum beta_r t^r,
beta_1=1, beta_r=(-1)^r/(r(r-1)), r>=2.
```
Orthogonality yields L_1(C_i^2)/h_i=i+2 sum_{r=2}^i (i)_fall_r beta_r^2 X^(1-r). Summing i, using sum_{i=r}^{m-1}(i)_fall_r=r! binom(m,r+1), gives the formula at U=1. Restore the unique homogeneous U powers to total degree 2D-1. This proves Theorem 2 analytically for every m. Independent exact determinant first variations were checked through m=9 (matching formula, not needed for the proof).

## 5. Stronger generic obstructions

For the polynomial-ring cumulant counterexample in the earlier manuscript let c_j=b_(j-1), b_n the S-fraction moments with weights (1,1,U,0,...), and M_n its cumulant lift. A direct uncentered Bell recurrence (not the drift-invariant leading principal simplification) gives
```
M_4 M_6-M_5^2 =
 U^3 X^2 + (7U^3-2U^2+36U+128) X^3
 +(6U^3+16U^2+76U+344) X^4
 +(U^3+21U^2+66U+429) X^5
 +(4U^2+36U+272) X^6 +(6U+94) X^7 +16 X^8+X^9.
```
Thus even order-two coefficientwise strong log-convexity fails, with coefficient -2 at X^3 U^2. The earlier leading order-four obstruction remains correct.

For the other two obstructions use S_n the Stieltjes-Rogers moments of S-fraction weights (X,1,10,0,...). The input is coefficientwise Hankel-TN by nonintersecting Dyck paths. More generally use third weight U temporarily. Exact recurrence yields for a_n=n! S_n and its leading order-four determinant:
```
[X^8] det(a_(i+j))_{0<=i,j<4} = 288(147+72U+61U^2-10U^3).
```
At U=10 it is -873504. This disproves universal factorial multiplication even if all but the first S-fraction weight are fixed numerical nonnegative constants.

Now let g_n=n! [t^n] sum_{k>=0} S_k T(t)^k/k!, i.e. compose the EGF of S with T. Lagrange inversion gives g_0=1 and g_n=sum_{k=1}^n binom(n-1,k-1)n^(n-k) S_k. The leading order-three determinant is
```
X^2(2X^2+(38-4U)X+119+10U+2U^2).
```
At U=10 the coefficient of X^3 is -2. Consequently the numerical Stieltjes substitution closure does not extend to an arbitrary polynomial-valued coefficientwise Hankel-TN input, even for the tree function itself. Both exact formulas follow by finite polynomial determinants and are checked by the script. Neither says that substitution of the special gamma moment input (Y)_n X^n fails; that is precisely a remaining route to the full ordered-forest and functional-digraph conjectures.

## 6. Scope

All proofs above use the precise Sokal Section 6 definitions ([DOI](https://link.springer.com/article/10.1007/s00605-022-01687-0)). Zhu's [2026 paper](https://arxiv.org/abs/2611.01172), Theorems 1.6/1.7 and 4.4, treats numerical-input Stieltjes cumulant lifting and numerical composition; the counterexamples are to stronger ring-valued statements, not to those theorems. Chen-Sokal paper II establishes the shifted root-descent cumulant positivity. No novel original-problem solution count increment. The all-order high-intensity certificate is rigorous conditional only on the stated exact finite arithmetic, not on a conjectural polynomial fit. Remaining gaps: all interior/lower intensity coefficients at arbitrary large orders, higher coefficients for arbitrary gaps, full 6.7 and 6.10(c). The positive Newton binomial coefficients suggest a combinatorial explanation, but positivity for every k remains an open research direction. No Lean certificate or independent review of these new results yet.

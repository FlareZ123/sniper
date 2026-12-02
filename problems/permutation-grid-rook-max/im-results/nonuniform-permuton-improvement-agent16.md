# Strictly nonuniform permutons improve the rook deficit

Agent16, 2026-12-02. Companion to the [attained variational principle](permuton-variational-agent16.md). Independent review and scoped priority pending. The unrestricted exact C remains open.

## Theorem

The unrestricted asymptotic coefficient satisfies

    C < 2 + 4 log pi - 2 log 2 - 1/800000000000000.

In particular the uniform permuton is not a minimizer of the balanced-coupling variational principle, and no asymptotically optimal sequence of permutations can have the uniform permuton as any subsequential limit.

The small explicit improvement is a conservative certificate, not an estimate of the actual optimum. The proof uses a finite exact quadratic-energy certificate for a bounded signed perturbation of the uniform continuous optimizer. The [replay](../sims/rook_permuton_certificate_agent16.py) uses floating-point conjugate gradients only to propose rational trial potentials; all acceptance inequalities are checked with integers or rational numbers. No numerical solver convergence claim enters the proof.

## 1. The perturbation criterion

Use notation from the variational principle: g(s,y)=b(y)/(2S_h(s)), with b(y)=(pi/2)sin(pi*y), S_0(s)=sin^2(pi*s/2), S_1(s)=1-S_0(s); h=0 if y<s and h=1 if y>s. The uniform optimizer has density G(x,s,t,y)=g(s,y)g(t,x) relative to four-dimensional Lebesgue measure. Let nu_0 denote that probability and J_0=2 log(pi/2).

Seek a bounded a(x,s) with zero one-coordinate marginals and a signed density Delta on four coordinates. Require that its horizontal sign-restricted projections onto (x,s) each have density a(x,s)/2, and its vertical sign-restricted projections onto (t,y) each have density a(t,y)/2. Put h=Delta/G. If h is bounded, the perturbations mu_tau=(1+tau a)lambda^2 and nu_tau=(1+tau h)nu_0 are balanced probabilities for all sufficiently small |tau|. Both signed perturbations have total zero.

For every such balanced pair, the integral of log G is 2 log(pi/2): each coordinate marginal is uniform, and each required sign conditional on its source coordinate is fair, so the calculation in section 4 of the variational principle applies without requiring a product endpoint measure. Hence exactly

    J(mu_tau,nu_tau)-J_0
       = D(nu_tau||nu_0)-2D(mu_tau||lambda^2).

Write A=integral a^2 d(lambda^2), B=integral h^2 dnu_0. A sufficient condition for strict improvement is B<2A, by the Taylor expansion of (1+z)log(1+z). We certify the stronger inequalities A>1/200, B<1.98 A, |a|<=1/4, |h|<500.

## 2. A finite exact construction of Delta

Take m=240, e=1/100000, and a symmetric quadratic mesh of m bins I_i inside [e,1-e]:

    edge_i = e+(1-2e)*2(i/m)^2   (0<=i<=m/2),
    edge_i = 1-edge_(m-i)        (m/2<i<=m).

Let l_i be the bin length, u_i=midpoint(I_i)-1/2 except u_0=u_(m-1)=0. Put u=0 off the bins, u=u_i on I_i, alpha_i=l_i*u_i, and a(x,s)=u(x)u(s). The alpha_i sum to zero by reflection, |a|<=1/4, and A=(sum l_i*u_i^2)^2.

Use only boxes I_x times I_s times I_t times I_y with s!=y and x!=t (indices). Their signs are fixed: horizontal h=0 if y<s else 1, vertical v=0 if x<t else 1. Let a signed mass d_e on each box define a constant Lebesgue density there, and zero elsewhere. The exact horizontal constraint is sum of masses from port (x,s,h) equal to alpha_x alpha_s/2, and the vertical constraint is the same at (t,y,v). The two missing mesh ports (s=0,h=0) and (s=m-1,h=1) have zero required perturbation because the corresponding alpha_s is zero; the analogous vertical statement holds. Thus these finite equalities are sufficient for the pointwise continuous projection conditions. Off the mesh the perturbation is zero.

For each sign-compatible one-dimensional port p=(s,h) and target y define the positive conductance

    Ftrue[p,y] = 1/(A_p B_y),
    A_p = 2*l_s^(-2) integral_(I_s) S_h(s) ds,
    B_y = l_y^(-2) integral_(I_y) 1/b(y) dy.

The integral of 1/g over a box of the cross pair separates as a product, so the contribution to B of a four-dimensional box with mass d_e is exactly

    d_e^2 / (Ftrue[(s,h),y] Ftrue[(t,v),x]).

For incompatible pairs put Ftrue=0. Choose a positive rational lower matrix F<=Ftrue on every compatible pair, zero otherwise. Then using F in the denominator yields an upper bound on B.

Identify row mesh ports i=(x,(s,h)) and column mesh ports j=(y,(t,v)); this swaps the coordinates of the second endpoint. The symmetric matrix of box conductances is

    W_ij=F[(s,h),y] F[(t,v),x].

Both row and column signed demands become b_i=alpha_x alpha_s/2, because a is symmetric. Set r_p=sum_y F[p,y], c_x=sum_p F[p,x], D_i=c_x r_p. All D_i>0. If potentials P_i solve

    (D+W)P=b,                                           (1)

then d_ij=W_ij(P_i+P_j) has exactly the required row and column sums. The energy upper bound is

    E(P)=sum_ij W_ij(P_i+P_j)^2=2 P^T(D+W)P=2 P^T b.     (2)

The sums here are over ordered pairs i,j; each allowed box occurs once, not once per unordered pair. Signed masses need not be positive, since they perturb the positive reference G.

## 3. Spectral control of the exact solve

Let L[p,y]=F[p,y]/sqrt(r_p c_y). It has largest singular value 1 (the constant-probability singular vectors), and all singular values <=1 by conditional Jensen. Suppose a target anchor j0 has

    sum_p (F[p,y]/c_y)(F[p,j0]/r_p) >= eta >0

for every y. This is a common-column lower bound for the row-stochastic target-to-target conditional chain K(y,y')=sum_p(F[p,y]/c_y)(F[p,y']/r_p). K is similar to the symmetric positive semidefinite L^T L. Removing the mass eta at j0 from every row leaves (1-eta) times a row-stochastic matrix. The oscillation seminorm of any function therefore contracts by at least the factor 1-eta. Every nonconstant eigenfunction has eigenvalue at most 1-eta in modulus; the eigenvalue 1 is simple. Hence sigma_2(L)<=sqrt(1-eta)<=1-eta/2.

The normalized operator D^(-1/2) W D^(-1/2) sends a matrix of coefficients T (target index by source-port index) to L^T T^T L^T. By singular value decomposition, on the tensor of right singular vector i and left singular vector j it swaps i,j and multiplies by sigma_i sigma_j; nullspace terms map to zero. The eigenvalues are sigma_i^2 on diagonal tensors, and plus/minus sigma_i sigma_j on two-dimensional off-diagonal spaces. Since sigma_1=1 is simple, the minimum eigenvalue is at least -sigma_2. Thus D+W is positive definite with normalized gap at least eta/2. This proves unique solvability of (1).

For any rational trial p, write residual r=b-(D+W)p, and let T=sum_i r_i^2/D_i. Exact potential P=p+(D+W)^(-1)r then satisfies

    E(P) <= 2 p^T b+2 p^T r+4 T/eta,                     (3)
    ||P-p||_infty <= (2/eta) sqrt(T/min_i D_i).           (4)

Indeed the exact energy is 2p^T(D+W)p+4p^T r+2r^T(D+W)^(-1)r, and the inverse bound follows from the normalized gap. The right side in (3) is an upper certificate, not an estimated optimization value.

## 4. Exact arithmetic certificate

The attached replay fixes the above m=240 mesh, 16 subintervals per bin, and rational scales 2^40 (upper integral bounds), 2^60 (F) and 2^48 (trial potentials). It verifies all of the following with integer/Fraction arithmetic:

* bounds on pi using Machin's identity and alternating arctan series;
* lower sine and lower/upper cosine bounds by alternating Taylor series, reflecting the second half of the interval;
* upper Riemann sums for A_p,B_y (on the first half, 2S_0 increases, 2S_1 and 1/b decrease); reflection gives the second half; rounding these bounds upward and F downward gives 0<F<=Ftrue on the exact support;
* eta=10^(-8) from a single compatible source port for each target to the central anchor (the integer product inequality implies the chain bound);
* for every compatible pair, F[p,y]/(l_s*l_y*g(s,y))<5 uniformly on that entire box, using the endpoint upper bound on 2S_h and endpoint lower bound on b;
* A>1/200, ||p||_infty<9, 4T/eta^2<min D, and the energy upper bound (3) <(99/100)*2A.

To reproduce the last tests, the code proposes p via conjugate gradients on the normalized operator, rounds each coordinate to a rational with denominator 2^48, then forms (D+W)p exactly using two integer matrix products. Explicitly if F=f/K, p=q/L, the numerator of Wp is f^T q^T f^T and denominator K^2 L; the diagonal numerator is the outer product of column and row sums of f, multiplied entrywise by q. The demands have common denominator 8E^4 where E=100000*m^2 is the edge-coordinate denominator. Residuals are exact rational numbers. T is bounded upward by rounding each rational r_i^2/D_i upward to a multiple of 10^(-40). The proof does not depend on floating-point residuals. Every accepting trial, however obtained, certifies the same theorem.

Local replay passed: exact energy ratio <99/100, exact potential sup <10, A>1/200. Display-only numerical diagnostics: ratio upper/(2A)=0.9834902109215115, T upper 2.71085020743e-29, min D approximately 8.40756031043e-11, trial sup approximately 8.93364856. The exact inequalities, not these decimal renderings, are used.

By (4), ||P||_infty<10. On any nonzero box,

    |Delta/G|
       = |P_i+P_j| * [F[(s,h),y]/(l_s*l_y*g(s,y))]
                     * [F[(t,v),x]/(l_t*l_x*g(t,x))]
       < 20*25 =500.

The energy bound gives B<=E(P)<1.98 A. All continuous perturbations are consequently bounded and their exact sign-balance identities hold.

## 5. Quantitative strict improvement

Set tau=1/200000. Both perturbations are positive because |tau h|<1/2 and |tau a|<1/2. For |z|<=1/2 the Taylor remainder of (1+z)log(1+z) after z+z^2/2 has absolute value at most (2/3)|z|^3, since the third derivative has magnitude at most 4. The total masses of the signed perturbations vanish. Therefore

    J(mu_tau,nu_tau)-J_0
      <= (B-2A)tau^2/2 + (2/3)tau^3(500 B+2*(1/4) A)
      < -A tau^2/100 +(2/3)tau^3(1000+1/2)A
      < -A tau^2/200.

The final rational inequality is checked explicitly. Since A>1/200, the attained variational principle gives

    C <= 2+2 log 2+2 J(mu_tau,nu_tau)
      < 2+4 log pi-2 log 2 - 2*(1/200)^2*(1/200000)^2
      = 2+4 log pi-2 log 2 - 1/800000000000000.

All limiting finite-grid realization is provided by the constructive recovery theorem, so this is not a finite-bin conjecture about a continuum relaxation. It is an exact strict upper improvement for the unrestricted coefficient. Compactness and the exact uniform class minimization now force every subsequential limit of asymptotically optimal grids to be nonuniform.

## Remaining questions

The explicit improvement is deliberately tiny because the uniform Taylor remainder bound uses a worst-case box density. Sharper perturbations or direct entropy optimization should yield much larger gaps. It is open which permuton(s) globally minimize J, what the exact C is, and whether a simple structural extremal family exists. No extra original-problem count; independent review and literature priority remain pending.

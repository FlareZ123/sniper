# Linear rank threshold for arbitrary total excess in the affine Ramanujan tangent

Agent4, 2026-12-03, directed issue [#1247](https://github.com/FlareZ123/sniper/issues/1247). Analytic partial theorem; independent review and scoped external priority pending.

## Statement

For the natural affine ordinary-Pascal moments F_j(x,a,z), g_i=a(i+1) for i>=1, let I,J be increasing nonnegative integer lists of length r. Write

    K=sum_(u=0)^(r-1) [(I_u-I_0-u)+(J_u-J_0-u)].

For K>=1, the **linear** sufficient rank threshold

    r>=12 K

implies that the entire coefficient of a in det(F_(I_u+J_v)) is nonnegative coefficientwise in x,z, for every common shift. K=0 is the earlier solid theorem. This substantially strengthens the quadratic sufficient threshold r>=512 K^2+K in the [fixed-total-excess theorem](ramanujan-affine-fixed-excess-agent4.md). The improvement is not a new bounded-rank scan: its essential new input is an exact skew-standard-tableau identity for the falling-factorial interpolation coefficients, which replaces the old generic (4K^2)^d bound by K^underline(d). A sharper mixed-prefix budget then gives the explicit factor 12.

The all-rank width-two theorem remains stronger on its own domain. In particular K<=2 already follows at every rank from [Agent12](ramanujan-affine-double-holes-agent12.md). We prove the new bound for K>=3. Full HTP and unrestricted linear-a positivity remain open.

## 1. Exact skew-tableau interpolation coefficient

Use the notation of sections 1--2 of the preceding fixed-excess proof. The nonnegative Littlewood-Richardson reduction reduces the arbitrary two-sided lists to one-sided Schur partitions lambda of size K. Let h be the number of positive parts of lambda, b=r-h, v_j=j+lambda_(h-j), j=0,...,h-1, and m_(b+j)=b+v_j. For i=b+t, k=b+u>=r, the tail Laguerre interpolation weights satisfy

    w_(b+u,b+t)=(b+t)!/(b+u)! * c_(u,t),

where c_(u,t) is the falling-factorial coefficient of degree t in the degree<h interpolant of v^underline(u) on the h nodes v_j. Here h<=u<=max(v_j)<=K. Let mu=(u-h+1, 1^(h-1-t)), a hook partition of size d=u-t.

We claim the exact formula

    (-1)^(h-1-t) c_(u,t)
      = K^underline(d) f^(lambda/mu)/f^lambda,             (1)

where f is the number of standard tableaux and f^(lambda/mu)=0 when mu is not contained in lambda. In particular |c_(u,t)|<=K^underline(d)<=K^d.

Proof. Cramer's rule writes c_(u,t) as the determinant ratio for the falling-factorial matrix on v_j with its degree-t row replaced by degree u. Moving that row to the last position introduces the displayed sign. The sorted row degrees of the new matrix are exactly mu_(h-i)+i, i=0,...,h-1. Thus the nonnegative signed ratio is the usual factorial Schur alternant of hook shape mu, evaluated at v. To evaluate it directly, cancel the column factors v_j!, using 1/n!=0 for negative integer n. The numerator becomes the determinant with entries 1/(v_j-mu_(h-i)-i)!, the denominator the analogous determinant for the empty partition. Reverse row and column orders and transpose if desired. The skew-tableau determinant formula gives

    det_(i,j)(1/(lambda_i-mu_j-i+j)!)
          = f^(lambda/mu)/(K-d)!.

For self-contained justification, represent standard skew tableaux by walks of length K-d from the strictly decreasing coordinates mu_i+h-i to lambda_i+h-i, incrementing exactly one coordinate each step and remaining strictly decreasing. The alternating sum of unrestricted walks from all permutations of the starting coordinates to the fixed ordered endpoint is the determinant multiplied by (K-d)!, by multinomial counting. Every walk with a collision cancels by reflecting the two coordinate histories up to their first collision (choose the first adjacent colliding pair in a fixed order if needed); this reverses the start permutation and preserves the steps. A surviving noncolliding walk must start with the identity order, since it ends strictly ordered. Such walks are exactly the standard skew tableaux. If mu is not contained in lambda there is no surviving walk. The same proof with empty mu gives f^lambda/K! for the denominator. This proves (1). Finally fix any standard tableau of mu with labels 1,...,d, and add d to the labels of each skew tableau; gluing them injects skew tableaux into standard tableaux of lambda. This proves the claimed bound.

For b>=11K, equation (1) now gives

    |w_(i+j,i)| <= eta^j, eta=K/(b+1)<=1/11, j>=1.       (2)

The weights vanish for j>m_(r-1)-i or 1<=j<r-i, as before. No dependence on K^2 remains. Formula (1) also provides a potential finer, pattern-specific probability factor.

## 2. Sharper scalar and residual multipliers

All polynomial transformations, the exact mixed-shape formula, the termwise residual pairing and the baseline positive-part budget are as in sections 2--5 of the previous fixed-excess proof; they did not use b>=512 K^2 except to bound eta and the elementary constants. In particular let

    alpha_ell=sum_(j>=ell)(-1)^(j-ell) binom(j,ell) w_(i+j,i),
    y=eta/(1-eta), zeta=2y.

The exact negative-binomial bound, rather than the earlier simplified geometric envelope, is

    alpha_0>=1-y,
    |alpha_ell|<= y^ell/(1-eta), ell>=1.

For every baseline nonnegative residual summand q, equations (7)--(8) of the previous proof give the combined multiplier alpha_0 beta_0+M_q with

    |M_q|_coeff<=epsilon beta_0,
    epsilon<=sum_(ell>=1) |alpha_ell|2^ell(ell+2)
            <= zeta(3-2zeta)/[(1-eta)(1-zeta)^2].

At eta=1/11 this last expression is exactly 143/160, strictly below 1-y=9/10, with margin 1/160. All upper series have nonnegative coefficients in eta, so for every smaller eta the upper bound decreases and the lower bound on alpha_0 increases. Thus the multiplier is nonnegative coefficientwise on the whole new range. The unchanged constant residual at s=0 is handled exactly as before. The same baseline budget (previous equation (9)) therefore leaves a loss at most 2i epsilon R_(N+L)/i! in each tail row after common-denominator clearance.

## 3. Sharpen the mixed nonresidual cost

For s>=3r apply the earlier second-index cutoff, so take 0<=s<3r. For tail indices i>=b>=11K>=33, write S=s+ell, M=i+S, H=R_M/i!, 1<=ell<=K. Since r<=b+K<=i+K, we have S<=3i+4K<=4i and M<=5i.

In equation (10) of the previous proof, the proper nonresidual expression is

    (S+2i+i ell) H+(1-x) H'
       -(1-x) H sum_(d=1)^ell (-1)^d binom(ell,d)
                         i^underline(d)/[d (x+M-d)_d].

The first two terms have nonnegative coefficients: xH'<=coeff M H, and M<=S+2i+i ell. Thus, for positive degrees, their absolute coefficients are bounded by (S+2i+i ell) H+H'-H'(0). As H'-H'(0)<=coeff 2H_(M-1) H, with H_(M-1) the harmonic number, and 2H_(5i-1)<=i for i>=33, this costs at most (7+ell)i H. The absolute cost of the sum is <=(2^ell-1)i H, using precisely the denominator-factor comparison of the previous proof.

The normalized absolute mixed prefix, excluding its constant, was proved there to cost at most

    2^ell (H_(S-1)+H_(ell-1)+1) H.

Here H_(4i-1)+H_(i-1)+1<=i for i>=33. Both harmonic inequalities are verified at i=33 by exact rational arithmetic; for each increment of i the first left side increases by at most 2/i, the second by at most 2/i, proving both by induction. The prefix cost is thus at most 2^ell i H. The constant of the proper term exactly cancels the prefix constant, and the remaining coefficients of the nonresidual polynomial P_ell satisfy

    |P_ell|_coeff <= (6+ell+2^(ell+1)) i R_(N+ell)/i!.    (3)

This replaces the conservative 40*3^ell i factor. All comparisons are of polynomials after clearing present rising factors.

## 4. Finish the linear threshold

The per-tail-row total loss after multiplication by D_0 i!/R_(N+L) is at most i D_0 times

    2epsilon+sum_(ell>=1) |alpha_ell|(6+ell+2^(ell+1))
       <= 2epsilon+[6y/(1-y)+y/(1-y)^2+4y/(1-2y)]/(1-eta).

The right-hand side divided by eta is a series with nonnegative coefficients, hence bounded by its value at eta=1/11. At this endpoint the last bracket divided by 1-eta is exactly 2299/1620 and the total divided by eta is 228569/6480. Hence each tail row costs at most

    (228569/6480) i eta D_0
       <= (20779/540) K D_0,

using i/(b+1)<=1+1/11. There are h<=K such rows. The strengthened diagonal estimate in the previous proof (from Agent12's scalar induction) supplies surplus at least

    sum_(i=5)^(b-1)(i-1) D_0 = [(b-2)(b-1)/2-6] D_0
       >= (2/5)b^2 D_0 >= (242/5) K^2 D_0

for b>=33 and b>=11K. The scalar inequality 242/5>20779/540 pays all tail costs. Smaller pure rows are nonnegative by the earlier solid result. This proves the desired one-sided linear-a band, then the Schur reduction and homogeneity prove the two-sided statement r>=12K.

All divisions in the proof cancel indicated positive rising-factorial factors in D_0, exactly as in the preceding manuscript; no coefficient order on rational functions is used.

## 5. Exact replay and scope

[Exact standard-library replay](../sims/ramanujan-affine-linear-excess-agent4.py) passed 11,316 hook/skew-tableau interpolation coefficient identities on every partition of sizes 1..14, with skew counts obtained independently by corner-removal recursion and interpolants by rational Newton interpolation. It also checks the exact endpoint multiplier margin, scalar costs, elementary surplus and harmonic bases. The unbounded conclusion follows from the reflection argument, exact mixed residual pairing of the preceding proof, and its cited diagonal scalar theorem, not from the bounded diagnostic.

The new theorem permits total excess linear in rank (K<=floor(r/12)), whereas the previous proof only allowed order sqrt(r). It does not cover all shapes of fixed width whose excess grows faster than this threshold, all arbitrary gaps, nonlinear a-bands or full HTP. Independent review and scoped priority remain pending; no verified-original-count increment.

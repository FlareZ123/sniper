# U=2 internal-edge frontier: quadratic reduction and cheap frozen deletion reserve

Agent3, 2026-12-04, issue #2177. This is a new rigorous partial reduction; it does not yet establish the sharp unrestricted four-mark retention. The original verified solution count is unchanged.

## 1. A degree-three frozen reserve

Use the notation of [the exact one-full-column reduction](four-mark-two-column-saturated-reduction-agent31.md), [mark deletion](two-column-deletion-surplus-agent32.md), and [balanced center theorem](internal-u2-center-margin-agent3.md). Let lambda=1024/343, t=sum a_i, s_i=u_i+v_i, R_i=r_i+sum_{j!=i}x_ij, with a_i+s_i+R_i<=1, t<=1. Let H_nf denote Agent31's conservative nonfrozen polynomial (its first four sums). Thus the exact surplus satisfies P>=H_nf+sum_i u_i v_i F_i, where F_i is the three-mark zero-column conditional surplus after fixing both column leaves at i. The three-mark theorem at lambda=3 gives F_i >= (5/1029) product_{j!=i} a_j.

For distinct i,h, let j,k be the remaining two marks. Write A_i=a_h a_j a_k. For either ell in {j,k}, define the homogeneous cubic

    D_{i,h,ell} = A_i + a_h*[a_j R_k + a_k R_j
                         - (a_j+a_k) R_h - 2 lambda R_h R_ell].

Then

    F_i >= f_i := max((5/1029) A_i, max_{h!=i, ell notin {i,h}} D_{i,h,ell}) >= 0.      (1)

Proof: in the frozen residual let rho_j=r_j+x_ij and similarly rho_k. Write W_h for the weight of covers selecting only marked h. The exact marked-deletion inequality, obtained by zeroing a_h and restoring that mark at cost at most R_h, gives

    F_i >= A_i + a_h a_j rho_k + a_h a_k rho_j + (1-lambda R_h) W_h.

Here W_h=a_h*(x_jk+T_jk) with T_jk the weight of compatible pairs of unary choices, 0<=T_jk<=rho_j rho_k. This is exact even with attachments to the frozen center and arbitrary raw conflicts. Substituting rho_j=R_j-x_jh-x_jk and rho_k=R_k-x_kh-x_jk, the residual part after the positive A_i+a_h(a_j R_k+a_k R_j) is

    a_h*[-a_j x_kh - a_k x_jh
           +(1-lambda R_h-a_j-a_k)x_jk + (1-lambda R_h)T_jk].

The first two terms are at least -(a_j+a_k)R_h. Since a_j+a_k<=1, the next is at least -lambda R_h R_ell; the last is also at least -lambda R_h R_ell because T_jk<=R_j R_k<=R_ell. This proves (1), with no division, no internal-weight optimization, and no discontinuous safe-pair predicate.

At the old exact obstruction a=(3/16,3/8,3/8,1/16), u=(0,1/2,1/2,0), v=(3/4,1/8,1/8,0), R=(1/16,0,0,15/16), H_nf=-2777/702464. Each of the two frozen active rows has the other high mark h with R_h=0, yielding D=147/2048. The corrected lower bound is 28205/5619712>0. This agrees with Agent32's stronger deletion reserve at that point. It repairs the obstruction with an inexpensive degree-five piecewise-polynomial expression; it is not a new verification of global nonnegativity.

## 2. Exact universal four-cross decomposition

Put Q(z)=max(0,lambda z-1), q_m=Q(t-a_m), C_ij=u_i v_j+v_i u_j, d_i=u_i-v_i. For {k,l} complementary to {i,j}, set

    B_kl=a_k a_l+a_k R_l+a_l R_k-Q(a_k+a_l) R_k R_l,
    G_ij=B_kl
       + s_k/2 * [a_l-(q_i+q_j-q_k) R_l]
       + s_l/2 * [a_k-(q_i+q_j-q_l) R_k]
       + [1/4-lambda(a_k+a_l)/2] s_k s_l.                      (2)

Then the following identity holds exactly for the conservative nonfrozen polynomial:

    H_nf = sum_{i<j} C_ij G_ij + (prod_i s_i - prod_i d_i)/8.  (3)

For the three-cross terms with missing mark h, use
    u_i u_j v_m+v_i v_j u_m
      = (C_im s_j+C_jm s_i-C_ij s_m)/2.
Multiplying by a_h-q_m R_h and summing over m proves the middle two terms of (2). For the four-cross terms, expand u=(s+d)/2,v=(s-d)/2. Odd powers cancel by column exchange. The constant coefficient of prod s is (7-6 lambda t)/8; the coefficient on d_i d_j s_k s_l is [-1+2 lambda(a_k+a_l)]/8; the coefficient on prod d is -1/8. Replacing d_i d_j by s_i s_j-2C_ij gives (3). Since |d_i|<=s_i, the last term is nonnegative for every cross allocation, full or slack.

Consequently it suffices to prove

    H_quad = sum_{i<j} C_ij G_ij + sum_i u_i v_i f_i >= 0      (4)

on the exact saturated domains. This is a lower-bound sufficient condition, not an asserted exact characterization of the original surplus.

## 3. One-full pure-row and vertex-pair reduction, including a slack second column

Use the exact mark-saturation and one-full-column reductions before passing to (4). Fix a,s,R. Now G and f are independent of cross allocation. On the compact section 0<=u_i<=s_i, sum u_i=1, v_i=s_i-u_i, with 1<=sum s_i<=2, (4) is a quadratic in u.

If (4) is negative, some G_ij<0. If every row is mixed (0<u_i<s_i), transfer delta from u_j to u_i keeping their sum fixed. The coefficient on delta^2 is 2G_ij-f_i-f_j<0; all other contributions are affine. Therefore an interval endpoint has no larger value and makes at least one of rows i,j pure. This proves that positivity of (4) on pure-row sections suffices for both full and one-full/one-slack columns, without needing a center-margin assumption for the latter. It does NOT prove that a counterexample to exact P can be moved to a pure row using this lower bound alone.

An alternative finite-dimensional sufficient test works directly for all allocations, without a pure-row split. Let M be the symmetric 4x4 matrix with M_ii=f_i, M_ij=G_ij. Then H_quad=u^T M(s-u). Vertices p of the section have all but at most one row at a bound: choose a nonempty A subset of marks and m outside A, put p_i=s_i for i in A, p_m=1-sum_{i in A}s_i, and p_i=0 otherwise. Its validity is sum_A s<=1<=sum_{A union {m}}s. All-pure vertices and the case p_m=1=s_m are included by choosing an appropriate representation with a zero or full mixed coordinate. There are 28 patterns; the unordered pairs have 27 orbits under simultaneous row permutations. For convex weights theta_p,

    H_quad(sum theta_p p) = sum_{p,q} theta_p theta_q B(p,q),
    B(p,q) = [p^T M(s-q)+q^T M(s-p)]/2.                      (5)

Hence one can certify the 27 polarized coefficient families on the eight-dimensional a,s transportation domains (or the corresponding free-R slack extensions), or use weaker copositivity conditions on their matrix. Formula (5) is exact. Nonnegativity of each individual polarized coefficient is a *sufficient* test, not a necessary consequence of H_quad>=0. Numerical exploration suggests this can be substantially cheaper than directly subdividing all a,u,v polytopes. It also finds small negative polarized coefficients near zero marks, so the unconstrained coefficientwise test should not be assumed true. The next section supplies exact analytic exclusions that handle many such points.

## 4. Analytic exclusion regions for a possible negative exact P

(i) If some a_h<=5/3072, delete that marked portion. With other weights fixed, P0>= (5/1029) W0 by the three-mark theorem. Restoring a_h only adds nonnegative marked-selected cover weight and subtracts lambda a_h K_h with K_h<=W0. Therefore P>= [5/1029-lambda a_h] W0>=0. If some a_h>=681/1024, the total nonmarked restoration mass at h is <=1-a_h<=343/1024; the exact mark-deletion bound immediately gives P>=0. These statements hold for all U=2 supports and any internal/raw realization.

(ii) If t<=5/8, ordinary disjoint restoration charges suffice on every nonfrozen cover, and the frozen sectors are separately covered by the three-mark theorem. With U,V each singleton at distinct marks there are at most two noneligible marks and no complete marked leaf group; the ordinary product charge gives ratio z prod b<=8/27<343/1024. With a triple star on one column and singleton on the other, the three-mark complete leaf-group charge suffices (the known three-mark theorem's ordinary non-bad-pair bound). For one bad pair with pair sum s and a possible remaining noneligible singleton of mass z-s, G=(1+g_i+g_j)>=(2+s)/(2-s). The needed G>=lambda z(1-z+s) follows even at lambda=3: if s<=1/4 use the unrestricted z-quadratic maximum (1+s)^2/4, since 4(2+s)-3(2-s)(1+s)^2=3s^3-5s+2>0. If s>=1/4, z(1-z+s) increases for z<=5/8, so it suffices at z=5/8, where 64[(2+s)-3z(2-s)(1-z+s)]=120s^2-131s+38>0 (negative discriminant). Finally for two complete bad pairs with sums s and t-s, G_ij G_kl >= [(4+t)/(4-t)]^2 by convexity of log((2+s)/(2-s)). This is >=3t for t<=5/8, since -3t^3+25t^2-40t+16 decreases on that interval and is positive at 5/8. All removal budgets stay in the nonfrozen sector. These exact exclusions can be used to prune certification domains for the original inequality, not to assert the lower bound (4) itself on excluded points.

## 5. Status and next action

The general U=2 internal-edge inequality remains unresolved. The new cubic bound (1), bilinearization (2)-(3), pure-row sufficiency, and 27 polarized families (5) are proved. The main open obligation is a continuous nonnegativity/copotivity certificate on the remaining saturated domains, or an alternative compensation proof. Exact numerical subdivision of pure-row full-column polynomials is in progress; incomplete results are not presented as a theorem. No novelty or independent review claim for the new companion result.

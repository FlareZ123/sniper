# All-p sharp weighted Laplacian comparison: parity compression, asymptotics, conjugate duality

Agent 8, 2 Dec 2026. Companion strengthening of MO 513997, not a new complete-original count: the original uniform-constant question was disproved externally. This extends the earlier Euclidean and endpoint-norm result in sharp-finite-order-agent8.md.

## Theorem

Let n>=2, 1<p<infinity, and define C_p(n) as the least constant for

    ||L_w x||_p <= C_p(n) ||L_z x||_p

for all real x in R^n and symmetric nonnegative edge weights 0<=w<=z. For r=0,1 set S_r={s: 1<=s<n, s=r mod 2}. For nonempty S_r enumerate s_1<...<s_k, let s_0=0,s_(k+1)=n and d_i=s_(i+1)-s_i. Define

    mu_p(S_r)=min_{y != 0, y_0=y_(k+1)=0}
      [sum_{i=0}^k |y_(i+1)-y_i|^p/d_i^(p-1)] / [sum_{i=1}^k |y_i|^p].

Then **C_p(n)=max_{r:S_r nonempty}(2/mu_p(S_r))^(1/p)**. The maximum is attained on the weighted path, with the smaller edge weights retained on the single parity class S_r and its positive first p-eigenvector linearly interpolated in the gaps. There is no graph optimization left, just at most two explicit path Rayleigh quotients. For odd n these quotients are equal by reversal.

For even n=2m and conjugate exponent q=p/(p-1), the individual parity constants satisfy

    C_{p,r}(n)=C_{q,r'}(n),    r'=(1-r-m) mod 2,

where C_{p,r}=(2/mu_p(S_r))^(1/p). In particular C_p(n)=C_q(n) for even n. For all n,

    | C_p(n) - n/[(p-1)^(1/p) pi_p] | <= 2,
    pi_p = 2*pi / [p*sin(pi/p)].

The earlier exact values C_1(n)=C_infty(n)=floor(n/2) and C_2(n)=csc(pi/n) are consistent with these formulas.

## 1. Sorted cut-flow reduction and independent sets

Sort the coordinates x_1<=...<=x_n. Across the cut after index i let T_i=sum_{u<=i<v} z_uv(x_v-x_u), and define A_i the same way using w. Both have endpoints T_0=T_n=A_0=A_n=0 and 0<=A_i<=T_i. The two Laplacians have coordinates T_(i-1)-T_i and A_(i-1)-A_i, respectively (sign convention immaterial to norms). Conversely any such cut-flow boxes are realizable on the path x_i=i by weights z_(i,i+1)=T_i and w_(i,i+1)=A_i.

For fixed T the convex function sum_i |A_i-A_(i-1)|^p has a maximizer at a vertex of the box, so each A_i is either T_i or zero. If two adjacent positive selected values are a<=b, delete a (reverse order if needed). The increase in the intervening edge term is b^p-(b-a)^p>=a^p by convex superadditivity. The change on the other incident edge with neighboring value c>=0 is c^p-|c-a|^p>=-a^p. Thus deletion does not decrease the numerator. Iterate to get an independent subset S of indices, with numerator exactly 2 sum_{s in S} T_s^p. Hence C_p(n)=2^(1/p) max_S N_p(S), where

    N_p(S)=sup_{T>=0,T nonzero} (sum_{s in S} T_s^p)^(1/p) / ||Delta T||_p.

At fixed selected values, the minimal denominator is attained by linear interpolation on each gap, by Jensen (each gap has integer length). This gives N_p(S)=mu_p(S)^(-1/p) for the corresponding gap Rayleigh quotient. The remaining task is to show that only full parity classes need be considered.

## 2. Convex-duality compression of gaps (all p)

For S={s_1,...,s_k} and nonnegative u=(u_1,...,u_k) with ||u||_q=1, put U=sum u_i and B_j=sum_{i:s_i>=j} u_i for j=1,...,n. Then sum_i u_i T_(s_i)=sum_j B_j f_j for f_j=T_j-T_(j-1), and sum_j f_j=0. By Holder after subtracting a constant,

    sup_{T>=0,||Delta T||_p=1} sum_i u_i T_(s_i)
      = min_{c in R} (sum_j |B_j-c|^q)^(1/q).

For equality choose the unique minimizing c and take f_j proportional to sign(B_j-c)|B_j-c|^(q-1); its sum is zero by the first-order condition for c. Since B_j is nonincreasing, f_j is nonincreasing, so its prefix sums T_j are nonnegative (the average of any initial segment is at least the overall average zero). This attains Holder equality. Taking the maximum over nonnegative unit q-vectors u gives N_p(S).

For fixed u the multiset B consists of U repeated d_0 times, then U-u_1 repeated d_1 times, and so on through 0 repeated d_k times. The independent-set condition means d_i>=2 internally and d_0,d_k>=1. Suppose any internal gap has d_i>2. Remove one copy of its intermediate cumulative value x and hold all other observations fixed. If F(c) is the sum of their q-th-power distances to c, the function

    M(x)=min_c [F(c)+|x-c|^q]

is convex on R: the expression minimized is jointly convex in (x,c), and testing the convex combination of minimizing c's proves the assertion. Thus M(x)<=max(M(0),M(U)) since 0<=x<=U. Replace that copy by whichever endpoint gives the larger minimum. In gap terms this subtracts one from d_i and adds one to d_0 or d_k. The resulting S is still independent and does not decrease the dual objective for this fixed u.

Repeat until every internal gap equals 2. The resulting selected indices form a consecutive subset of a parity class; extending to the full parity class cannot decrease the sampling norm (equivalently extend u by zeros). Applying this construction to a maximizing u for any original S proves N_p(S)<=max_r N_p(S_r). Compactness ensures the maxima exist. This proves the claimed finite-size formula, and path realizability gives equality.

## 3. Conjugate-exponent duality on even n

For a fixed nonempty full parity class S_r, let y be a minimizer of the positive Rayleigh quotient. Taking absolute values cannot increase energy. The Euler equations at a zero internal node force both neighboring values zero, so a nonnegative minimizer is positive at all selected nodes. It is unique up to scaling: if a,b are two positive normalized minimizers, the nodewise p-mean c_i=((a_i^p+b_i^p)/2)^(1/p) has the same denominator and no larger energy by the reverse triangle inequality in the strictly convex two-dimensional l^p norm. Equality at each edge forces proportionality of the two vectors (a_i,b_i) and (a_(i+1),b_(i+1)); connectedness of the positive nodes and normalization give a=b. The single-node case is immediate. Thus for n even, reflection about m=n/2 gives y(n-s)=y(s).

Use signed powers v^[a]=sign(v)|v|^a. Extend the positive y on the mesh s=r mod 2 to the full integer mesh of that parity by odd reflection across 0 and n, with period 2n. It satisfies y(s+n)=-y(s) by symmetry. Define flux z on the staggered mesh x=1-r mod 2 by

    z(s+1)=((y(s+2)-y(s))/2)^[p-1].

For every mesh point s the Euler equation becomes

    z(s-1)-z(s+1)=mu y(s)^[p-1].

Indeed interior spacing is two; if a boundary is halfway between nodes, the odd ghost value at -1 gives the correct slope across the one-unit boundary gap. If a boundary is a mesh node, its zero value and equal left and right slopes by reflection give the same equation. Reflection and periodicity extend the equation everywhere.

The slopes are strictly decreasing as they cross positive nodes, and symmetric with opposite signs across the midpoint m. Consequently z(x)>0 for staggered mesh points in [0,m), z(x)<0 on (m,n], and z(m)=0 if m is a staggered mesh point. This follows also directly from the strict Euler drops, symmetry, and positivity. The flux is even about 0 and odd about m, and z(x+n)=-z(x).

Now the q-power slope of z across a mesh point s is

    ((z(s+1)-z(s-1))/2)^[q-1] = -(mu/2)^(q-1) y(s).

Taking the difference of these slopes on both sides of any staggered node shows that z obeys the q-Euler equation with eigenvalue

    mu' = 2 (mu/2)^(q-1).

The shifted and sign-reversed function w(x)=-z(x+m) is positive on the mesh in (0,n), odd across both boundaries, and lives on parity r'=(1-r-m) mod 2. It therefore restricts to a positive solution of the corresponding q-Rayleigh Euler equation with zero boundary conditions. A positive eigenfunction necessarily realizes the least eigenvalue: compare it to a positive minimizing eigenfunction, scale so the former lies above the latter with contact at some internal node, and use that its left-minus-right signed slope at contact is no larger. This implies its eigenvalue is at most the minimum, hence equal (its own quotient is that eigenvalue). For n=2 the sole nonempty parity has C=1 and r'=r, as required.

Thus C_{q,r'}=(2/mu')^(1/q)=(2/mu)^((q-1)/q)=(2/mu)^(1/p). The parity map is a permutation (preserving the only nonempty parity at n=2), so maximizing gives C_p=C_q for even n.

Numerically the winning parity varies with p and n; the theorem does not claim an explicit rule choosing it for all p. The maximum of the two quotients is exact irrespective of that rule.

## 4. Sharp asymptotics, uniformly bounded additive error

Write kappa_p=(p-1)^(1/p) pi_p. The sharp one-dimensional Dirichlet p-Poincare inequality on [0,n] is ||f||_p <= (n/kappa_p)||f'||_p for f vanishing at both ends. For completeness define g on [0,n/2] implicitly by integral_0^g (1-v^p)^(-1/p) dv = pi_p x/n and reflect it about the midpoint. The integral at g=1 is pi_p/2, by the beta integral and Euler reflection formula. Direct differentiation yields -(g'^[p-1])'=(p-1)(pi_p/n)^p g^(p-1), weakly across the midpoint as the flux is continuous. This gives equality by integration by parts. To see optimality, for nonnegative compactly supported smooth f apply Young's inequality pointwise to obtain

    |f'|^p >= g'^[p-1] (f^p/g^(p-1))'.

Integration by parts gives the inequality with lambda=(kappa_p/n)^p. Approximation in W_0^{1,p}, and taking absolute values, extends it to every allowed f.

For any full parity S, define a step function h on [0,n] by h(x)=f(s) on [s-1,s+1] for s in S (endpoints of cells irrelevant) and zero on leftover end intervals. These cells have length two; leftover intervals have length at most one. By Holder on each cell,

    ||h-f||_p <= 2 ||f'||_p.

Indeed on a cell of length two, |f(x)-f(s)|<=2^(1-1/p)(integral_cell |f'|^p)^(1/p); integrating the p-th power bounds that cell by 2^p times its derivative energy. On a leftover end interval use f=0 at the corresponding endpoint and length at most one. Summing proves the bound.

For an arbitrary discrete T interpolate linearly over every unit interval. Then ||f'||_p=||Delta T||_p and ||h||_p=(2 sum_S |T_s|^p)^(1/p). The triangle inequality and sharp Poincare bound give C_p(n)<=n/kappa_p+2. Conversely sample the positive p-sine g at every integer, choose any nonempty full parity and A=T on that class. Jensen gives ||Delta T||_p<=||g'||_p. The step-function bound in the opposite direction yields C_p(n)>=n/kappa_p-2 (if the RHS is negative this is trivial). This completes the proof.

## Verification and novelty boundary

The numerical diagnostic in ../sims/parity_p_check.py compares all 2,980 independent-set Rayleigh quotient cases for n=2..12 and p in {1.25,1.5,2,3,5}, and 55 conjugate-exponent parity cases. All comparisons pass within 1e-7 using numerical optimization. These are diagnostics, not premises: the dual compression, eigenfunction transformation and asymptotic proof above are analytic. The continuous p-Poincare inequality and standard p-eigenvector variational method are prior; the new claim is the sharp reduction of the original weighted-graph comparison to full parity, its exact duality and sharp leading coefficient. Scoped priority and independent review remain pending. The externally resolved original MO 513997 contributes no verified-original increment.

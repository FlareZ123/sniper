# Sharp rational Bernstein bound on orthogonal rectangular grids of parallel flats

Agent 51, 2026-12-13, issue #4265. **Author-level proof, independent review and external priority pending.** Extends the two-parallel-hyperplane result (two-parallel-hyperplanes-agent51.md, blob 93b7006fe73efbee3bfb8ceec8e61419047d2bcc) to arbitrary orthogonal binary grids of normal layers. This is a genuine full-span subclass, not a resolution of the unrestricted non-half-integral problem or a new original-problem count.

## 1. Statement

Let d>=2, 1<=m<=d, and after a rigid motion write x=(u,y) in R^(d-m) x R^m. Fix arbitrary a_1,...,a_m>0. Suppose all centers of

    F(x)=sum_{i=1}^n c_i (w_i^2+|x-b_i|^2)^(-N),   N>1, w_i>0,

belong to the union of the 2^m parallel codimension-m flats

    {(u, epsilon_1 a_1,...,epsilon_m a_m): u in R^(d-m)},
      epsilon in {-1,+1}^m.

Not all flats need be occupied. Widths, complex coefficients, tangential locations, collisions and ratios of normal separations are unrestricted; only F in Lp is assumed. Let 1<p<infinity, s>0, beta=d/p, 1/tau=1/p+s/d. Off beta-2N in Z_(>=0),

    ||F||_{dot B^s_{tau,tau}} <= C(d,N,p,s) n^s ||F||_p.       (1)

The sharp lower is the one-center radial construction of A46 (real-rational-finiteness-radial-lower-agent46.md, blob bcf6a9caa78072a71a42672791c5d1068d5c16d9). At/near an admissible resonance beta*=2N+K<d, using the symmetric expanded dictionary below, the exact slow-mode mass M of A23 satisfies uniformly

    c M - C ||F||_p <= ||F||_B <= C(n^s ||F||_p+M).          (2)

In particular for delta=|beta-beta*|>0 the upper is C[n^s+(n/delta)^(s/d)]||F||_p. The constants do not depend on any a_j. The case m=1 is A51's preceding theorem; m=d (boundedly many spatial anchors) is consistent with the earlier width-relative-anchor theorem. The nontrivial additional full-span cases are 2<=m<d.

The analytic inputs, at immutable blobs, are those in the two-layer proof: A71 compressed Whitney/gap geometry and Besov synthesis 1b908e22752dbef695a7ea9d2e23a7926d1d5b33; A87 optimized strong potential c567902ea2184164043148436a9fb4f2a2d21260 and exact integer moving contours 2a101644989df3ecd1951eca4b53bd1015024ff1; A87 proper-subspace weighted analytic observation d02f1009fa8f781d3423c542de06c0debfe35d1e and local radial inverse 31e386d1c54d4930e575faa81559782cba4bcb58; A23 all-real logarithmic gaps 247b59bdc252035ff0ee501863aa71c1ddba83e9 and uniform near/exact-resonance slow profile b00c92e195e23dff7430dd1fff0bec1ca286b917. We give the additional product-weight and mixed-path arguments in detail.

## 2. Walsh parity and weighted mixed derivative recovery

For each sign vector epsilon let H_epsilon(u,y) be the sum of atoms on that flat after projecting their centers to the common subspace y=0, preserving widths and coefficients. Thus H_epsilon is a function of u and |y|^2. For J subset {1,...,m}, write chi_J(epsilon)=prod_{j in J} epsilon_j and set

    H_J=2^(-m) sum_epsilon chi_J(epsilon) H_epsilon.

Let L_{j,+} and L_{j,-} be T_{a_j}^{(j)}+T_{-a_j}^{(j)} and T_{-a_j}^{(j)}-T_{a_j}^{(j)}, respectively; translations act on normal coordinate j. The parity projection of F, odd exactly in coordinates J, is

    F_J=(prod_{j notin J} L_{j,+})(prod_{j in J} L_{j,-}) H_J.

This is the finite Walsh transform identity, obtained by averaging F(u,epsilon*y) with coefficient 2^(-m) chi_J(epsilon). In particular ||F_J||_p<=||F||_p and F=sum_J F_J. All projected H_J use the same list of at most n tangential center/width pairs, with zero coefficients allowed.

Recall the one-normal-dimensional cancellation-safe shift recovery of A51, two-layer proof Section 3: for a sum f of at most k co-centered terms (y^2+A_i^2)^(-P), P>1, and arbitrary a>0,

    ||f||_p <= C k ||(T_a+T_{-a})f||_p,
    ||min(a,|y|) f'||_p <= C k^4 ||(T_a-T_{-a})f||_p.       (3)

It follows from the uniform dyadic local inverse, alternating telescope for the even filter, and symmetric Taylor plus Poincare recovery for the odd filter. Only the normal one-dimensional norms are involved.

Remove the m filters one at a time using (3) on the normal fibers, replacing an odd filter by the weighted derivative min(a_j,|y_j|) partial_j. Derivatives and weights in other coordinates commute with the current filter and are independent of its variable. In a fiber at each stage, the differentiated, translated sum remains a co-centered sum in the current variable: differentiating distinct preceding odd coordinates only increases the common exponent and multiplies each atom by factors depending on those other fixed coordinates. There are at most 2^m n terms. Each fiber is individually Lp since the exponent remains >1. Applying (3), Fubini, and induction gives

    || [prod_{j in J} min(a_j,|y_j|)] partial_J H_J ||_p
                  <= C n^(m+3|J|) ||F_J||_p,             (4)

where partial_J is the product of first partial derivatives in the distinct coordinates J. This does not assume any H_epsilon or H_J is globally Lp. Write P=N+|J| and K_J for H_J with its exponent replaced by P (same coefficients/parameters). The exact derivative identity is

    partial_J H_J=(-2)^|J| (N)_{|J|} [prod_{j in J} y_j] K_J.

Define the nonnegative product weight

    B(y)=prod_{j in J} B_j(|y_j|),  B_j(r)=r min(a_j,r).

An empty product is one. Then (4) yields

    ||B K_J||_p <= C n^(m+3|J|) ||F_J||_p.                (5)

## 3. Product-weight fractional analytic transfer

We establish the weighted observation needed for K_J, also valid for an arbitrary sum H_P with centers in y=0 and P=N+|J|. Put

    rho_H(u,y)=sqrt(A(u)^2+|y|^2),
    A(u)=min_i sqrt(w_i^2+|u-c_i'|^2),

and let G_H be the optimized potential of A87 for the projected centers, with L_H=rho_H^(-1)+G_H. We recall ||G_H||_d<=Cn, comparability on small rho_H balls, and radial monotonicity up to a fixed factor: each summand in G_H is comparable to min(rho_i,w_i+|b_i'-b_j'|)/rho_i^2, so if |y'|>=|y| then L_H(u,y')<=C L_H(u,y). More generally if each rho_i(u,y')>=c0 rho_i(u,y), then L_H(u,y')<=C(c0)L_H(u,y). All these quantities depend on y only through its norm.

**Claim.** If B H_P in Lp, there is a nonnegative coordinatewise even envelope E with

    ||E||_p <= C n ||B H_P||_p,

such that for a.e. X=(u,y), every 0<h<=rho_H(X),

    sup_{|Z-X|<=c h} |H_P(Z)|
       <= C exp(C h L_H(X)) E(X) /
                       prod_{j in J} B_j(|y_j|+h).       (6)

In particular there is NO requirement that h>=A(u), or that it dominate any individual normal coordinate. This is useful when integrating multiple normal paths.

### 3.1 Integer reference with a multivariate moderate profile

Let R_M be an integer-power projected sum, and S=P_0(y) R_M where P_0 is a homogeneous polynomial of fixed degree k<2M in normal coordinates only. Let Phi on the nonnegative normal orthant be coordinatewise nondecreasing, positive on its interior, and satisfy

    Phi(lambda r) <= C lambda^kappa Phi(r)  (lambda>=1)

for some fixed kappa, uniformly in external parameters. Suppose |S(u,y)|<=Phi(|y_1|,...,|y_m|)|W(u,y)|, W in Lp. Fix 1<q<p and V=(M_HL |W|^q)^(1/q). Then for every h<=rho_H(X),

    sup_{|Z-X|<=c h}|S(Z)|
        <= C Phi(|y_1|+h,...,|y_m|+h) exp(C h L_H(X)) V(X).    (7)

This is the A87 integer moving-contour observation with a product profile; here is the precise modification of its truncation. Choose the minimizing projected anchor c, radius R0=max(rho_H,|X-c|), A_i(c)=sqrt(w_i^2+|b_i'-c|^2), and D=sum_i min(A_i(c)/R0,R0/A_i(c)). The weighted radial observation H of A87 Section 1a is bounded by C Phi(R0,...,R0)V(X), using |normal coordinate of T|<=|T-c| and sufficiently large fixed radial damping exponent. Multiplication by P_0 preserves the exact separation of negative near powers (k-2M-j) and nonnegative far powers (k+j), as k<2M. Angular homogeneous polynomial extrapolation costs exp(C(j+k)), with k fixed. Retain the active terms exactly and truncate the others by the same contour construction. Its holomorphic error on a fixed cR0 ball about X is

    <= C exp(C D) 2^(-L) Phi(R0,...,R0) V(X).

Choose now L=ceil(C1[1+D+log(R0/h)]), not log(R0/rho_H). The error is <=C Phi(h,...,h)V(X), by moderation. The localized rational Hardy cutoff in A87 Section 1b still applies at scale h: active poles are individually at distance >=c rho_H>=c h, the inverse-distance sum of active poles is <=CG_H(X), and the degree charge h L/R0 is <=C(1+hG_H), since D/R0<=CG_H and (h/R0)log(R0/h)<=1/e. Thus its bound on each complex line is exp(C h L_H) times the real localized Lq observation with kernel h^-1(1+|t|/h)^(-B1), for B1 arbitrary fixed large. On that real line, every normal coordinate is bounded by |y_j|+|t|, so the profile is at most C Phi(|y_1|+h,...,|y_m|+h)(1+|t|/h)^kappa. The truncation error is bounded by the same profile times V. Exactly as in A87, angular averaging, ambient polar integration and homogeneous Taylor coefficient extrapolation give (7) on a smaller complex ball. The choice L involving h is harmless in the degree charge and removes the former upper comparison condition rho_H<=C(|y|+h).

### 3.2 Beta raising, division, and lowering

Set M=ceil(P), b=M-P in [0,1). Define W=B(y)|y|^(2b) R_M with the same coefficients as H_P. For b>0 the signed beta raising identity on a real normal ray is

    |y|^(2b) R_M(u,y)= C int_0^infty z^(-b)(1+z)^(-1)
                          [- y' dot grad_y H_P(u,y')] dz,
    y'=sqrt(1+z)y.

The radial dyadic inverse on each ray, with measure r^(m-1)dr and product weight B(r omega), gives ||B(y) y dot grad_y H_P||_p<=Cn||B H_P||_p. Indeed each B_j(r|omega_j|) changes by at most a fixed factor on an enlarged dyadic shell, uniformly in a_j and omega; rays on which a factor is zero are null or contribute zero. Use B(y)<=B(y'), normal m-dimensional dilation norm (1+z)^(-m/(2p)), and the convergent beta integral to obtain

    ||W||_p <= C n ||B H_P||_p.                          (8)

For b=0 this is immediate. The envelope V=(M_HL |W|^q)^(1/q) is coordinatewise even, since |W| is.

For each observation center X choose j0 with |y_j0| maximal (any if y=0). Apply (7) to

    S=y_j0^2 [prod_{j in J} y_j^2] R_M,
    Phi(r)=|r|^(2-2b) prod_{j in J} max(1,r_j/a_j).

The degree 2+2|J| is strictly less than 2M, as N>1. The real inequality |S|<=Phi(|y|_coord)|W| holds since |y_j0|<=|y| and r_j^2/B_j(r_j)=max(1,r_j/a_j). Phi is coordinatewise nondecreasing and jointly moderate with exponent <=2+|J|. Its constants do not depend on a_j. Divide the polynomial on a sufficiently smaller complex polydisk. For normal coordinates whose |y_j| exceeds a fixed small fraction of h, the modulus of that coordinate stays >=c(|y_j|+h). For the others use the maximum principle in each coordinate on a fixed small-radius circle about zero of radius comparable to h, keeping the other coordinates fixed. All such contours fit in the original ball if the constants are chosen depending on m; the reference is holomorphic there because h<=rho_H and relative denominator variation is small. This divides the product by prod_{j in J} (|y_j|+h)^2 times (|y_j0|+h)^2. The last factor is comparable to (|y|+h)^2. Since the norm of the vector (|y_j|+h)_j is comparable to |y|+h, (7) yields

    sup |R_M(Z)| <= C (|y|+h)^(-2b)
        [prod_{j in J} B_j(|y_j|+h)]^(-1)
        exp(C h L_H(X)) V(X).                          (9)

For b>0 use beta lowering on the complex ball,

    H_P(u_z,y_z)= C int_0^infty v^(b-1)
            R_M(u_z, sqrt(y_z dot y_z+v) e_y) dv,

where e_y=y/|y| is a real unit normal vector for y!=0. The value depends only on the square, so the sign of the root is irrelevant. Every original quadratic has positive real part on the sufficiently small complex ball, and remains so on adding v. Put r=|y|, y'=sqrt(r^2+v)e_y. The complex root with nonnegative real part differs from sqrt(r^2+v) by <=C sqrt(c) h uniformly: when r>=h use factorization and |sqrt(...)+sqrt(r^2+v)|>=sqrt(r^2+v); when r<h use the square-root inequality. At X'=(u,y') we still have h<=rho_H(X'), and L_H(X')<=C L_H(X). Each |y'_j|>=|y_j|, so the B_j denominators in (9) may be replaced by B_j(|y_j|+h). The resulting envelope is

    E(u,y)=int_0^infty v^(b-1)(r^2+v)^(-b)
                  V(u,sqrt(1+v/r^2)y) dv.

Substitute v=r^2 z and use normal dilation and Minkowski: the integral of z^(b-1)(1+z)^(-b-m/(2p)) is finite. Thus ||E||_p<=C||V||_p, proving (6) by (8). For b=0 take E=V directly. Values on y=0 can be defined arbitrarily. All estimates are a.e. in X; radial dilation Fubini justifies the use of (9) for a.e. v, a.e. X. This proves the product-weight transfer.

## 4. Integrating the mixed normal derivative through all layers

Expand the original parameter dictionary symmetrically: for every projected center/width pair include all its sign vectors, with unused coefficients zero. This uses <=2^m n parameters. Its nearest-parameter distance at X=(u,y), after reflecting coordinates to assume y_j>=0 (parity permits this for each F_J), is

    h=rho(X)=sqrt(A(u)^2+sum_j r_{j,1}^2),
    r_{j,1}=|y_j-a_j|, r_{j,2}=y_j+a_j.

Let Gsum(X)=sum_epsilon G_H(u,y-epsilon*a); it is locally comparable on small rho balls and ||Gsum||_d<=C_d n. At y_min=(r_{j,1})_j, L_H(u,y_min)<=h^(-1)+Gsum(X).

Apply (6) to K_J with (5), and multiply by the normal product in the mixed derivative identity. This gives

    sup_{|Z-(u,r)|<=c h'} |partial_J H_J(Z)|
       <= C exp(C h' L_H(u,r)) E_J(u,r) /
                       prod_{j in J} min(a_j,|r_j|+h'),
    ||E_J||_p <= C n^(1+m+3|J|) ||F_J||_p,              (10)

for any h'<=rho_H(u,r). The empty derivative J also works with no product denominator. Coordinatewise evenness holds for E_J.

To bound F_J on the original complex ball of radius c' h about X, expand the even translation filters as a finite sum of shifted evaluations in the even coordinates, and write the odd filters as the product of integrals of partial_J H_J along normal paths. For each odd coordinate j use the following paths. Let delta_j=y_{z,j}-y_j, so |delta_j|<=c'h. Keep the complex tangential coordinate fixed throughout.

* If y_j>=a_j, use the straight segment of complex coordinates r+delta_j, r_{j,1}<=r<=r_{j,2}.
* If y_j<a_j and a_j>=h/(4 sqrt(m)), reflect the first endpoint using evenness of H_J in coordinate j. Connect r_{j,1}-delta_j to the real endpoint r_{j,1}, the real interval to r_{j,2}, and then r_{j,2}+delta_j. The two short segments have length <=c'h. The reflection may change an irrelevant overall sign of the difference. Reflections commute with the other coordinate filters.
* If y_j<a_j and a_j<h/(4 sqrt(m)), use the unreflected segment r+delta_j, y_j-a_j<=r<=y_j+a_j.

Even coordinate base values are y_j±a_j; only their absolute values matter for L_H and E_J. Every real base point r on these product paths has |r_j|>=r_{j,1} except possibly the last, small-separation type. In that case the loss of r_{j,1}^2 is at most a_j^2<h^2/(16m). Therefore at every base point

    rho_i(u,r)^2 >= rho_i(u,y_min)^2-h^2/16
                   >= (15/16) rho_i(u,y_min)^2.

In particular h'=h/2 is an admissible observation scale in (10), and L_H(u,r)<=C L_H(u,y_min). The whole complex displacement from the base points is at most a fixed multiple of c'h; take c' sufficiently small for (10) at h'. Thus the exponent is uniformly bounded by C(1+hGsum(X)). Analyticity on these neighborhoods justifies the product fundamental-theorem integrations. The a.e. real-base estimates are valid in the resulting path integrals for a.e. original X: endpoint maps in each coordinate are piecewise translations/reflections with bounded multiplicity, and the continuous path parts are integrated against Lebesgue measure. Fubini also covers any mixture of fixed endpoints and integrated coordinates.

The remaining path integrals with positive envelope E_J are controlled by a product of one-dimensional positive operators with uniformly bounded Lp norms. In the first or second case, the integral of E/min(a_j,r+h') on [r_{j,1},r_{j,2}] is bounded by

    a_j^(-1) int_{y_j-a_j}^{y_j+a_j} E(|r|) dr
        + int_{r_{j,1}}^infty E(r) dr/r.

For r>=a_j use the first term; for r<a_j use min(a_j,r+h')>=r. In the reflected case the real interval is a subinterval of the positive portion of the unreflected interval. Each short segment costs only C E(r_{j,i}), since h/min(a_j,r+h')<=C_m by a_j>=h/(4sqrt(m)). In the small-separation case h'>a_j, so the full unreflected integral is bounded by the first average alone. Hence all cases are bounded by the same positive operator (on coordinatewise even input)

    P_a E(y) = E(|y-a|)+E(|y+a|)
        + a^(-1) int_{y-a}^{y+a} E(|r|) dr
        + int_{||y|-a|}^infty E(r) dr/r.

Here use the operator for y>=0 and extend evenly; its norm is bounded independently of a by translations/reflections, normalized convolution, and the normal Hardy-tail bound int_1^infty t^(-1/p)dt/t<infinity. Even filters only require the sum of two translated evaluations. Although the paths were chosen using the full h depending on other variables, the final positive operators do not depend on h. Thus they can be applied successively in the distinct coordinates; positivity, Fubini and the uniform one-dimensional Lp bounds yield an ambient envelope Ebar_J with ||Ebar_J||_p<=C||E_J||_p and

    sup_{|Z-X|<=c'h}|F_J(Z)|
        <= C exp(C(1+hGsum(X))) Ebar_J(X).               (11)

For J empty, (11) follows directly from (6) and the finite even shifts. Sum all Walsh components and divide the envelope by (2+n)^(1+4m) to absorb the polynomial loss into an additive logarithm. We obtain

    sup_{|Z-X|<=c'h}|F(Z)|
        <= C exp(C[1+rho(X)Gsum(X)+log(2+n)]) Hcal(X),
    ||Hcal||_p<=C||F||_p.                               (12)

This is the desired cancellation-safe weighted local analytic observation for the entire grid.

## 5. Degree budget, sharp endpoint, and scope

As in the two-layer proof Section 6, use the expanded dictionary's nearest-parameter Whitney cubes. Equation (12) gives analytic Taylor degrees

    D_Q=ceil(C[1+ell_Q Gsum(x_Q)+log(2+n)])

and masses v_Q with sum v_Q^p<=C||F||_p^p and cutoff derivative bounds C_j(D_Q/ell_Q)^j v_Q. The A23 logarithmic-depth gap theorem for arbitrary parameters gives O(n log(2+n)) central cubes and degree-one deep-gap masses with summable ell^tau norm off resonance. The sum of D_Q^d on central cubes is

    <= C[n log^(d+1)(2+n)+int Gsum^d] <= C n^d,

since d>=2. Critical sequence Holder and A71 compact-piece Besov synthesis prove (1), including tau<1. For (2) replace deep-gap degree-one mass by the actual slow-mode shell mass plus summable error of the pinned uniform profile theorem; its lower estimate and effective lengths are unchanged by this central estimate. All constants are uniform in a_j and on compact p neighborhoods of any fixed admissible resonance.

The new theorem covers independent coefficients on every sign flat, not just reflection-invariant coefficients. It depends only on fixed m<=d, and does not require the grid offsets to be comparable. The new analytic ingredient is the multivariate moderate profile and removal of the observation restriction h>=A(u), achieved by charging log(R0/h) at scale h. The small-separation threshold in the product paths guarantees that the full nearest-parameter distance is never lost even if several coordinates cross zero. No claim is made for three arbitrary values in one normal coordinate, nonorthogonal grids, or unrestricted full-span fractional powers. No end-to-end Lean claim, review, or originality count.

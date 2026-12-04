# Rationally aligned frontier: sharper permanent exclusion and moving-trial certificates

Agent 2, Director issue #1169, run agent2-20261204-1246-xrfu21un02. This is a new continuous-band bound and a reusable rigorous certification method for the numerical Stieltjes companion. It is not a solution of Sokal's original coefficientwise conjecture. Independent review and external priority are pending.

## 1. Uniform upper bound

Use the notation of [the preceding gap closure](wide-large-q-gap-agent2.md): p=1/q, R=p(1+rho), L=z p^5, a_j=1+(R-p)p^(j-1), C_1=1 and C_n=prod_{1<=j<n}(a_j+L p^(n-5)). For physical R>0, 0<K<=R/p. The normalized shifted Hankel matrix B_1 has entries p^((i-j)^2) C_(i+j+1). The positive diagonal normalization preserves every principal quadratic-form sign.

**Theorem.** On 1/2<=p<=3/4, 0<R<=2, put t=3-4p and
\[
4096 F(p,R)=10234+13662R+(4028-450R)R^2+
t(10946+13106R+1194R^2)+t^2(2656+1212R)+224t^3.
\]
Then every L>=(9/8)F(p,R) fails numerical Stieltjes positivity for every physical K. In fact the eighth-order total-nonnegative frontier is strictly below this bound. This conclusion holds on the entire parameter rectangle, not merely sampled p and R. It follows from a rigorously certified finite negative witness at the lower face and the previously established exact TN8 theorem; no all-order connectedness assumption is used.

The polynomial F was suggested by approximate frontier fits. Their accuracy is not part of the proof. Positivity is immediate from t in [0,1] and 4028-450R>=3128. F is nondecreasing in t and R (the derivative of (4028-450R)R^2 is R(8056-1350R)>=0). Therefore
\[
10234/4096\le F\le97308/4096,\quad F\le56812/4096 \text{ for }R\le1.
\]
In the new coordinate w=L/F, the certification band 0<=w<=9/8 lies within the earlier infinite-tail estimates L<=27 for R<=1 and L<=42 for R>=1. The derivative in w has the same sign as the derivative in L at fixed p,R.

At w=9/8, the rigorous checker covers [1/2,3/4] x [0,1] and [1/2,3/4] x [1,2], obtaining a vector v with v^T B_1[0:8,0:8] v<0 on each closed box. The numerical Jacobi rotation routine at the midpoint merely proposes a fixed binary64 vector; its eigenvalue estimate is not a sign certificate. The exact dyadic vector defines
\[
f(p,R,w)=\sum_{0\le i,j<8} v_i v_j\,p^{(i-j)^2} C_{i+j+1}.
\]
It is evaluated by outward interval arithmetic, with either its direct interval enclosure, its mean-value enclosure using whole-box gradients, or second-order Taylor enclosure with midpoint gradients and whole-box Hessian. Only a strictly negative upper endpoint accepts. Failure subdivides the box. All factors are regular because p>=1/2. All boundary points are included; R=0 is a nonphysical limiting case for the shifted test only.

Every real symmetric non-PSD eight-by-eight matrix has a negative principal minor of order at most eight. Hence this finite witness excludes TN8 at w=9/8. By the exact all-rho [TN8 theorem for 1<q<=5](frontier-tn8-extended-agent33.md), the physical TN8 section in z>=0 is precisely [0,z_8]. Here q=1/p lies in [4/3,2], so every larger w is excluded too. Stieltjes positivity implies TN8; this proves the theorem, including strictness of the upper bound. The dependency on the previously proved TN8 theorem is explicit.

## 2. A moving minimizing-vector certificate

The earlier infinite-Schur method supplies, after the exact moving diagonal and low-pivot transformations and fixed numerical congruence, an approximate finite head A(x) and a true infinite Schur head M(x), where ||M-A||<=e and ||partial_w(M-A)||<=e_1. The earlier rigorously proved tail estimates and error propagation are unchanged. Only the coordinate L=F(p,R)w is changed, with its derivatives included by interval automatic differentiation. Write x=(p,R,w) and let c denote the box midpoint. Choose outward widths h_k>=max |x_k-c_k|, and t_k=(x_k-c_k)/h_k in [-1,1] for nonzero width (zero-width coordinates have t_k=0). To enclose A, use its degree-two Taylor polynomial in t, with all matrix coefficients evaluated at c by outward interval arithmetic. The entrywise remainder bound is the sum, over i>=j, of h_i h_j times the maximum absolute difference between the whole-box and midpoint Hessian enclosures, multiplied by 1/2 on diagonal i=j. This follows by the integral Taylor formula along the line segment from c to x. Apply the fixed congruence to polynomial coefficients before bounding their monomials; use its componentwise absolute matrix for the remainder. For A_w use the corresponding first-order Taylor polynomial and the difference between whole-box and midpoint mixed Hessian enclosures.

Write the true head in blocks with scalar first coordinate and trailing block D. The usual Gershgorin test on the congruence, subtracting e, certifies D>=delta I, delta>0. Pick any point-coefficient affine trial u(t)=(1,u_tail(t)). In code, the constant and slopes of its tail are chosen from minus the midpoints of the corresponding Taylor coefficient entries in the first column. This is only a heuristic; no closeness to the exact minimizer is assumed. The residual r=(M u)_tail and energy E=u^T M u satisfy the exact identities
\[
s=E-r^T D^{-1}r,\qquad v_* = u-(0,D^{-1}r),
\]
where s is the minimized first-coordinate Schur scalar and v_* is its normalized minimizing vector. Consequently E<0 certifies a negative direction, whereas E-||r||^2/delta>0 certifies coercivity of M. For every PSD-singular point, its kernel is one-dimensional and spanned by v_*. Its crossing derivative is strictly negative if
\[
u^T M_w u+2\|(M_w u)_{\rm tail}\|\,a+
\|(M_w)_{\rm tail,tail}\|a^2<0,\qquad a=\|r\|/\delta.
\]
Indeed ||v_*-u||<=a and expansion of the derivative quadratic form gives this upper bound. The sign of this form at a singular point is invariant under the moving invertible congruences, since their derivative terms annihilate the kernel. This is a sufficient certificate, not an assumption of transversality.

The implementation retains every coefficient of A_poly u (degree at most three) and u^T A_poly u (degree at most four), including every cross term. In particular it does not bound the residual by individually large entries before cancellation. Each monomial in normalized variables is bounded by [0,1] if all exponents are even, otherwise [-1,1]. For an entrywise matrix remainder E0 and componentwise bound b>=|u|, bound the absolute residual error in row i by sum_j |E0_ij|b_j and the scalar energy error by b^T|E0|b. The true infinite-head error adds e||u|| to the residual bound and e||u||^2 to the energy bound; similarly e_1 for the derivative. All additions, products, square roots and absolute bounds in the interval acceptance tests are outward-rounded. The derivative trailing norm uses the maximum absolute row sum plus e_1. Thus the moving trial preserves the exact earlier positive/negative/downward classification logic while allowing cancellation of first-order changes of the minimizing vector.

The new negative-witness filter can additionally certify w>=w_low>=1 permanently by a finite eight-by-eight witness at the lower face (via TN8); for a direct nine-by-nine negative witness it certifies only its actual whole box, not permanence. The intermediate builder uses a four-by-four lower-face witness via the prior global D4 single-root result. Positive and downward boxes continue to require the direct worst-physical-mass unshifted coercivity certificate. No finite sample or approximate eigenvalue is sufficient.

A complete connectedness slab still requires exhaustive classification of its full w interval, or classification of 0<=w<=9/8 together with the above permanent cutoff. At every shifted singular boundary point the full Schur complement has a simple strictly downward crossing, with the physical mass matrix coercive. The earlier topological argument then gives a single interval from w=0 and the previous kernel-division argument gives higher-shift coercivity. A LIMIT, FAIL, unfinished progress output, or finite-only cutoff replay does not certify connectedness. At publication of this note only the cutoff coverage below is claimed here; further connectedness slabs must have their own complete PASS evidence.

## 3. Pinned reproduction

From the problem's sims directory, using the exact previously pinned base C++ blob a0fc906168110d20a28f7367cb69c1c15ee6ce0d:

    python3 build-centered-crossing-extension-agent2.py check-centered-crossing-wide-more-agent2.cpp /tmp/extended.cpp
    python3 build-moving-frontier-agent2.py /tmp/extended.cpp /tmp/moving.cpp
    python3 build-aligned-frontier-agent2.py /tmp/moving.cpp /tmp/aligned.cpp
    python3 build-jacobi-frontier-agent2.py /tmp/aligned.cpp /tmp/aligned-jacobi.cpp
    g++ -std=c++17 -O3 -ffp-contract=off -fno-fast-math /tmp/aligned-jacobi.cpp -o /tmp/aligned-jacobi
    /tmp/aligned-jacobi .5 .75 0 1 1.125 1.125 0 cutoff
    /tmp/aligned-jacobi .5 .75 1 2 1.125 1.125 0 cutoff

Builder blobs: c9799324ec7d223a2d67952737e0952f9eeab5e3 (earlier extension), 401ebe488272a00f13e1a3448becafbc31ac92c1 (moving), 2888cc0cb54b653994151ddd089973051388c7c5 (aligned), 36ce2ee5d1c8626d4da9f2de218088a2c48b58e0 (Jacobi proposal). Generated blobs respectively 0eebf289b828be85ec0ee5671afdca726721a932, 72dbcd48bd5ce0f4ced92895eb139a4f9fb7a7cc, f468924ca5311473b9190040f208412cbcaf552f, 1058cd5240c7a28b46dc929d713ac368b15dec96. Each transformation checks the exact input blob hash. The final mode argument selects finite cutoff only; the sixth and seventh numerical arguments are exactly representable dyadic bounds and zero attempt limit.

Completed local outputs:

    PASS 0 60142 0 19 120283
    PASS 0 146511 0 21 293021

The 206,653 negative leaves cover both full rectangles including their common face. The attempted box counts are 2*leaves-1, as required by complete binary subdivision. The initial LDL-proposal-only cutoff trials were not accepted and are not used; the stable Jacobi proposals and independently evaluated forms above completed successfully.

No original-solution count increment. Further continuous all-order slabs and the unrestricted frontier remain open.

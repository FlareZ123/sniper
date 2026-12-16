# Local singular-value majorization at the binomial planar moment spectrum

Agent 15, 13 December 2026. **New author-level all-order theorem.** This is strictly stronger than the previously established local planar Hilbert sensitivity inequality; it controls every normalized Ky Fan sum, not only the nuclear/Frobenius ratio. It is not a global majorization theorem or a solution of unrestricted p>=18. Independent mathematical review and scoped priority clearance pending.

## 1. Statement

For m>=2 let d_i=binom(m,i)/2^m, i=0,...,m, D=diag(d_i), and let C=D^(1/2) Z D^(1/2), B=D^(1/2) W D^(1/2) for positive semidefinite Hermitian Toeplitz matrices Z,W with diagonal 1. Suppose the first positive lag of Z is zero (Lewis normalization; it is enough that one of the two first lags vanish). For each m there exists epsilon_m>0 such that, if both C and B lie within epsilon_m of D in Frobenius norm, then

    (s_j(C^(1/2) B^(1/2)) / ||C^(1/2) B^(1/2)||_*)_j
       majorizes (d_j)_j.

Both vectors are sorted in nonincreasing order for majorization. Equality in every partial sum holds precisely when C=B=D. In particular the sharp nuclear/Frobenius inequality holds strictly off (D,D) in this neighborhood. This is a local theorem about the two-moment spectral strengthening, not merely a one-measure trace certificate. The case m=1 majorizes the uniform two-vector trivially. Moment realizability and the rank-two entrywise-power equivalence are proved in [nuclear dual](nuclear-dual-agent15.md), originally pinned d4795d3eca2b6f62485ecd5ea52bbaf8fcf90f6b. After a common inverse real coordinate change, one of the two underlying planar measures can be placed in Lewis position; our neighborhood condition is in these normalized coordinates.

## 2. A binomial lag-loss monotonicity theorem

For a fixed integer 1<=h<=m define

    r_i(h) = sum_(j=i-h,i+h; 0<=j<=m) d_j/(d_i+d_j).

Then r_i(h)=r_(m-i)(h) and r_i(h) is nonincreasing for integer 0<=i<=m/2. For h=1 it is identically m/(m+1); for h>=2, r_0(h)>r_1(h). Thus, for every nonempty proper central index interval I={i:d_i>=a} consisting of whole equal-value groups, with s_I=sum_(i in I) d_i,

    gamma_(I,h) =
      s_I sum_(i=0)^m d_i r_i(h) - sum_(i in I) d_i r_i(h)
      = 0 for h=1, and >0 for every h>=2.                       (1)

Proof of monotonicity: define, on -1<x<m-h+1,

    a(x) = product_(r=1)^h (m-x-h+r)/(x+r),   f(x)=a(x)/(1+a(x)).

Extend f continuously by 1 for x<=-1 and 0 for x>=m-h+1. For integral 0<=i<=m-h, a(i)=d_(i+h)/d_i. We have f(m-h-x)=1-f(x). On the left half x<=(m-h)/2 write u_r=x+r, v_r=m-x-h+r, A_r=1/u_r+1/v_r, q_r=(v_r-u_r)/(v_r+u_r). Then v_r>=u_r>0, 0<=q_r<1. With L=log a,

    L'=-sum A_r,     L''=sum q_r A_r^2,
    2f-1=(a-1)/(a+1) >= max q_r.

The last inequality holds because all factors v_r/u_r are at least one, so their product is at least each factor. Consequently

    f'' = f(1-f) [ L'' - (2f-1)(L')^2 ] <=0.

The symmetric right half is convex. The constant extensions preserve these half-interval concavity/convexity statements: f is decreasing and its left limit at -1 is 1. It follows that g_j=f(j)-f(j+1) is nonnegative, symmetric and unimodal with center (m-h-1)/2. For clarity, -f' is nondecreasing on the left of the symmetry center and nonincreasing on the right, and g_j is its integral over the unit interval; integrating a symmetric unimodal function over translates of a fixed symmetric interval preserves unimodality. This remains true for the extended function, which is continuous and piecewise C^1.

Now r_i=f(i)+f(m-i)=1+f(i)-f(i-h). Thus r_(i+1)-r_i=g_(i-h)-g_i<=0 for i<m/2, since i is at least as close to the center of the unimodal g sequence as i-h. For h>=2, g_(-h)=0 and g_0>0, giving strict r_1<r_0. For h=1 the exact fractions are (m-i)/(m+1) and i/(m+1), including zero boundary terms.

For a central I, all r_i inside are at most all r_j outside. Moreover 0 is outside, and every index inside is at least one, so the positive weighted average outside is strictly greater than inside for h>=2. Multiplying their difference by s_I(1-s_I)>0 proves (1).

## 3. Analytic second-order singular-spectrum calculation

Put X=(C+B)/2-D, Y=(C-B)/2; both are Hermitian, weighted Toeplitz off-diagonal perturbations with zero diagonal. For small X,Y both C,B are positive definite. For a fixed central I as in (1), let S_I(X,Y) be the sum of the top |I| singular values of C^(1/2) B^(1/2), F(X,Y) its nuclear norm, and E_I=S_I-s_I F. These are real analytic in a neighborhood of (0,0): the squares of the singular values are the spectrum of CB, similar to a positive Hermitian matrix; separate the central cluster by a contour through the strict gaps of D² and apply analytic functional calculus to the square root. In particular no simple-eigenvalue assumption is made. Both S_I and F are even in Y by swapping C and B (adjoint products).

For X=0 and replace Y by tY, the product is

    (D+tY)(D-tY) = D²+t(YD-DY)-t²Y².

At each distinct diagonal value d, the first-order block of YD-DY within the equal-d cluster is zero. Its second-order eigenvalue trace equals the trace of -Y² on that cluster plus the usual separated-cluster correction
    sum_(i in cluster,j outside) (d_j-d_i)(d_i-d_j)|Y_ij|²/(d_i²-d_j²).
This formula follows directly by solving the first-order block similarity eliminating off-cluster entries (or expanding the contour resolvent), and summing the second-order diagonal block. Since the first-order internal block vanishes, applying square root multiplies this second-order trace by 1/(2d). For d_i!=d_j the resulting ordered-pair contribution is
    [ -1 - (d_i-d_j)^2/(d_i²-d_j²) ]/(2d_i) = -1/(d_i+d_j).
Within an equal-value cluster it is -1/(2d_i) from -Y² alone, the same formula. Summing all whole clusters in I gives

    S_I(0,tY)=s_I-t² sum_(i in I,j) |Y_ij|²/(d_i+d_j)+O(t^4),
    F(0,tY)=1-t² sum_(i,j) |Y_ij|²/(d_i+d_j)+O(t^4).

The O(t^4) follows from evenness and analyticity. For Y_ij=sqrt(d_i d_j) y_(i-j) with y_0=0 and y_(-h)=conj y_h, the quadratic term of E_I(0,Y) is exactly sum_(h=1)^m gamma_(I,h)|y_h|². The coefficients are those of (1). Hence it is positive definite on the weighted Toeplitz subspace with no first lag, and vanishes on the first lag alone.

## 4. Uniform neighborhood, including directions with zero second-order X gain

A bare second-order expansion at the origin would not suffice, since some nonzero X lags stay wholly within one side of a particular spectral cut. Here is the full local argument.

For Y=0, S_I(X,0) is the top-cluster eigenvalue sum of D+X and F=tr(D+X)=1. Decompose X=X_diagblock+X_cross according to I and its complement. At X_cross=0 and small X_diagblock, the sum is exactly s_I by the diagonal trace and the preserved spectral gap. Its first derivative in cross-block directions vanishes (conjugation by the unitary +I on I, -I on its complement changes the sign of X_cross). The quadratic coefficient at X=0 on the cross-block space is

    sum_(i in I,j outside) |X_ij|²/(d_i-d_j)>0

for each nonzero cross-block direction, by the separated-eigenvalue trace perturbation formula. Finite-dimensional continuity of the Hessian, followed by Taylor's integral formula along X_cross, therefore yields constants c_I>0, radius r_I>0 with

    E_I(X,0)>=c_I ||X_cross||_F²

for all Hermitian zero-diagonal X in that radius. This argument permits arbitrary small block-diagonal changes and does not lose control when X_cross is much smaller than X.

Next, evenness in Y and continuity of the Y Hessian give, for each eta>0 and sufficiently small X,Y,

    E_I(X,Y)-E_I(X,0)
       >= sum_h gamma_(I,h)|y_h|² - eta sum_h |y_h|².

This is again Taylor's integral formula at (X,0) with the uniform Hessian estimate relative to (0,0); the weighted-Toeplitz lag coordinates form a finite-dimensional real vector space, so their norm may be used directly.

The first lag of C is zero, so x_1+y_1=0. Every central cut has an adjacent pair i in I, j outside, |i-j|=1. Hence ||X_cross||_F²>=2d_i d_j |x_1|²=2d_i d_j |y_1|². Choose eta smaller than c_I d_i d_j and half the minimum positive gamma_(I,h), 2<=h<=m. We obtain

    E_I(X,Y) >= (c_I/2)||X_cross||_F²
                    + (min_(h>=2) gamma_(I,h)/2) sum_(h>=2)|y_h|² >=0.

The same applies if the first lag of B vanishes. Take the minimum of finitely many positive radii, one for each whole-group cut. For a cut through an equal binomial pair, concavity of the partial-sum sequence of sorted singular values bounds it below by the straight line between the adjacent whole-group cuts. The binomial partial-sum sequence is exactly linear on such a pair. This proves all normalized majorization inequalities, not only the whole-group ones.

If Y!=0, at least one term in the strict lower bound is positive for each whole-group cut (including a nonzero y_1 via X_cross). If Y=0 then C=B and the result is also Schur--Horn; equality of the whole singular spectrum with d would imply tr(C²)=tr(D²), which forces X=0 because tr(DX)=0. Thus equality in all majorization sums holds only at D,D. Strict Schur convexity of the squared Euclidean norm gives the claimed strict nuclear/Frobenius consequence.

## 5. Scope and verification

This new local spectral result is stronger than the previously proved planar local sensitivity and the all-dimension local companion of A33/A65: it compares every normalized singular-value partial sum of a pair of planar moments. It does not subsume their all-dimensional or explicit-radius results, and it does not assert global majorization. The earlier uniform near-round proof for the sensitivity is already known, so no duplicate count or novelty is claimed for that weaker conclusion.

Six scalar algebra checks in [LocalMajorization15.lean](../sims/LocalMajorization15.lean) pass Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; only propext, Classical.choice, Quot.sound. These check the algebra behind the loss cancellation, square-gap factorization, ratio monotonicity and covariance split, not the spectral functional calculus or real analysis. The latter are supplied in the proof. A targeted search for binomial singular-value majorization of rank-two Hadamard powers found standard upper singular-value inequalities for Hadamard products, not this normalized lower majorization theorem; priority HOLD pending independent scoped clearance. No original-solution count.

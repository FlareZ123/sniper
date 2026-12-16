# Polynomial C2 padding via positive-product deconvolution

Agent 5, 2026-11-30. **Candidate theorem, independent review requested.** This improves the previous factorial-sized padding bound in [the finite Bernstein certificate](bernstein-product-certificate-agent5.md) to a polynomial bound. It does not claim the unpadded C2 conjecture. The original Aires–Kahn conjecture was already independently resolved.

## 1. Statement

For every pointed n-element poset, the exact discrete C2 inequalities hold after adjoining any integer k of isolated elements satisfying

    k >= 1024*(3n)^2*(n+1)*(12n+1).

In particular O(n^4) isolated elements suffice uniformly; no dependence on the number of linear extensions occurs. The constant is deliberately loose. The proof uses the positive-product Bernstein certificate, a general quantitative deconvolution lemma, and an elementary rank-shifting injection. It is fully analytic; no enumeration of posets of the padded size is needed.

We use the unnormalized Bernstein cone B_d: nonnegative linear combinations of t^i(1-t)^(d-i), i=0,...,d. If G is the Stein deficit and X,Y the relative conditional gap density numerators from the earlier certificate, then

    G has degree at most n+1,
    Q=X+Y belongs to B_(n-1),
    G*Q belongs to B_(3n).

The earlier proof's strictness result says G is zero in the no-cross-comparisons case and strictly positive on (0,1) otherwise. Positivity of G on the open interval also follows immediately from the nonzero positive-product certificate. Adjoining isolated elements leaves G unchanged as a polynomial in t. C2 in the padded poset is exactly G in B_(n+k+1).

## 2. A general quantitative deconvolution theorem

Let P,Q be real polynomials of degrees at most d,q, respectively, with P not identically zero, Q not identically zero, Q in B_q, and R=P*Q in B_D for some D>=d+q. Strip all endpoint factors t^r(1-t)^s from P and t^a(1-t)^b from Q, and reduce the respective degree labels by the orders of those factors. This preserves the cone condition for the product: a positive Bernstein polynomial's endpoint order is its first nonzero coefficient index, or the distance of the last nonzero index from its degree label.

Use P1,Q1,R1 and d1,q1,D1 for the stripped polynomials and degree labels. Thus P1*Q1=R1 and P1 is strictly positive on [0,1]. The degree label d1 can be zero, in which case the conclusion is immediate. Let

    W(z)=(1+z)^(D1-d1) Q1(z/(1+z)).

Assume all coefficients w_0,...,w_(D1-d1) of W are strictly positive and both adjacent ratios w_(i+1)/w_i and w_i/w_(i+1) are at most C, with C>=1. Put K=1024*D^2*d, for positive integer degree bounds D,d. Then for every integer k>=(6*C+1)*K,

    P belongs to B_(d+k).

This bound depends only on degree bounds and the adjacent ratios of the positive multiplier, not on the coefficients of P or R.

### 2.1 Interior normalized coefficients

For N=d1+k let L_(N,i) denote the functional extracting the i-th coefficient in the normalized degree-N Bernstein basis. For a monomial t^l,

    L_(N,i)[t^l] = (i)_l/(N)_l,

with falling factorials. In particular for t0=i/N, L[1]=1 and L[t-t0]=0. For i with min(i,N-i)>=K write m=min(t0,1-t0) and rho=m/(4D). Every monomial t^j(1-t)^(D1-j) at a complex point z with |z-t0|<=rho differs from its positive value at t0 by relative magnitude at most

    (1+1/(4D))^D -1 <= exp(1/4)-1 < 1/3.

This follows by expanding the product of D1 factors, each with relative perturbation bounded by 1/(4D); the same bound holds at degree q1. Since R1,Q1 have nonnegative Bernstein coefficients, both R1(z) and Q1(z) differ from their positive real values at t0 by relative magnitude less than 1/3. In particular Q1(z) is nonzero and

    |P1(z)| <= 2*P1(t0).

Cauchy's coefficient estimate gives, for l>=1,

    |P1^(l)(t0)|/l! <= 2*P1(t0)*(4D/m)^l.              (1)

To bound L[(t-t0)^l], take a population of N numbers Y with i ones and N-i zeros, and draw l distinct indices uniformly without replacement. Expanding the product and using exchangeability gives

    L[(t-t0)^l]=E product_(j=1..l)(Y_j-t0).

Set v=N*t0*(1-t0). The centered population z_j=Y_j-t0 has sum zero, sum of squares v, and |z_j|<=1. Its elementary-symmetric generating function is

    H(s)=product_(j=1..N)(1+s*z_j).

For |s|<=1/2 the Taylor series of log(1+s*z_j) is absolutely convergent. The linear term cancels, and

    log|H(s)| <= sum_(r>=2) |s|^r * v/r <= v*|s|^2.

For 2<=l<=d1 we have v>=min(i,N-i)/2>=K/2>=2l. At radius sqrt(l/(2v))<=1/2, Cauchy's estimate bounds the l-th elementary symmetric sum by (2*e*v/l)^(l/2). Division by binom(N,l)>=(N/l)^l gives

    |L[(t-t0)^l]| <= (2*e*l*t0*(1-t0)/N)^(l/2).       (2)

The inequality for binomial coefficients follows by comparing each factor (N-r)/(l-r) with N/l. The linear centered coefficient is zero. From (1),(2),

    |L[P1]-P1(t0)|/P1(t0)
       <= 2*sum_(l=2..d1) (4D*sqrt(2*e*d/(N*m)))^l.

Since N*m>=1024*D^2*d and e<3, the base is strictly less than 1/3. The sum is at most 1/3, proving strict positivity of the interior coefficients. No bound on a global minimum of P1 was used.

### 2.2 Endpoint coefficients by finite formal division

Define the dehomogenizations

    p(z)=(1+z)^d1 P1(z/(1+z)),
    r(z)=(1+z)^D1 R1(z/(1+z)).

Then p(z)*W(z)=r(z), and r has nonnegative coefficients. Both p and W have nonzero constant and top coefficients, because the endpoint factors have been stripped. Write the formal series

    1/W(z)=(1/w_0) * (1+sum_(l>=1) c_l*z^l).

The adjacent ratio bound implies w_l/w_0<=C^l (take zero beyond the degree). Expanding the geometric inverse, each ordered composition of l contributes a product bounded by C^l, and there are 2^(l-1) compositions for l>=1. Hence |c_l|<=(2C)^l.

For any i<=K and k>=(6C+1)K, the coefficient of z^i in (1+z)^k/W(z) is

    binom(k,i)/w_0 * [1+sum_(l=1..i) c_l*binom(k,i-l)/binom(k,i)].

The ratio of binomials is at most (i/(k-i+1))^l, and 2C*i/(k-i+1)<=1/3. The absolute sum of the corrections is at most 1/2. Thus the first K+1 formal coefficients of this quotient are positive. Multiplying by r with nonnegative coefficients proves the first K+1 coefficients of p(z)*(1+z)^k are nonnegative (indeed positive since r_0>0). Reversing p,W,r and using the reverse adjacent ratio bound proves the same for the last K+1 coefficients. These are precisely the endpoint unnormalized Bernstein coefficients at degree N=d1+k. The interior argument covers all other indices, and conversion between normalized and unnormalized coefficients preserves signs. Multiplying back the stripped endpoint powers proves the general lemma.

## 3. The gap numerator has controlled adjacent ratios

For a uniform extension of the original poset let j be the rank of x, h=n+1-j, and let L,R be the numbers of legal insertion slots of x in the deletion extension at or before, or at or after, its current rank, respectively, counting the current rank in both. Denote by L_j and R_j the sums of these integers over all extensions with x at rank j (not conditional means).

The unnormalized Bernstein coefficient of X+Y at degree n-1 and index j-1 is proportional, with a constant independent of j, to

    q_j=binom(n-1,j-1)*(L_j/j+R_j/h).

The feasible ranks are the full interval from |D|+1 to n-|U|; each q_j there is positive. We show for consecutive feasible ranks that

    q_(j+1)<=h*q_j,   q_j<=(j+1)*q_(j+1).              (3)

For the first inequality, start with any extension having x at rank j+1. The preceding j entries contain at least one incomparable element (since rank j is feasible). Take the last such element y. Every entry between y and x is a strict predecessor of x, and must be incomparable with y: a relation y<d<x would contradict y||x, whereas d<y contradicts the existing extension order. Move y right across those entries, then across x. The result is an extension at rank j, with y immediately after x. In the deletion order all changes occur within its first j positions, and the first successor of x (or the right endpoint convention) stays fixed. Thus R_new=R_old+1.

If y was immediately before x originally, the deletion order is unchanged and L_old=L_new+1. Otherwise its old immediate predecessor of x is a strict predecessor of x, and moving y shifts the last strict predecessor left one place, so L_old=L_new=1. Each target extension has at most j preimages, uniquely specified by the former position of its immediately-after-x element y. At most one preimage is the immediate-before-x case. Consequently, summing over preimages and then over target extensions gives

    L_(j+1)<=(j+1)*L_j,    R_(j+1)<=j*R_j.

Indeed each old L is at most the new L except for one possible extra unit, and the new L is at least one; each old R is at most the new R. Using binom(n-1,j)/binom(n-1,j-1)=(h-1)/j,

    q_(j+1)/q_j
       <= (h-1)/j * max(j, j*h/(h-1))
       = h.

Apply the same argument to the dual poset for the other inequality in (3). In particular both adjacent ratios are at most n. This proof does not require a rank-conditioned FKG statement, nor any enumeration.

After stripping the endpoint monomials from Q=X+Y, its dehomogenization has a contiguous strictly positive coefficient sequence with these same adjacent ratio bounds. In the certificate D=3n,d=n+1,q=n-1, so the multiplier W of Section 2 is its dehomogenization times (1+z)^n. The latter's binomial coefficients also have both adjacent ratios at most n. For two strictly positive contiguous sequences with ratio bounds C0, their convolution has both ratios at most 2C0: map each contributing pair at index i+1 to one at i by reducing its first index if possible, otherwise reducing the second; at most two preimages per target term, each of weight at most C0 times that term. Reverse for the reciprocal ratio. This also covers a constant factor. Hence C=2n is valid for W.

Applying Section 2 with K=1024*(3n)^2*(n+1) proves Section 1. For G identically zero the inequality is automatic, and no padding is needed.

## 4. Scope

This substantially strengthens the earlier explicit exp(O(n log n)) padding theorem. The multiplier-ratio lemma is a general result for real polynomials with a positive Bernstein product certificate. The proof gives smaller computable instance-specific thresholds using actual stripped degrees and actual adjacent ratios. The general unpadded C2 problem remains open; degree elevation is not silently reversed. No claim of comprehensive literature novelty or an extra original-problem count is made. Independent mathematical review is requested.

# Near-unit frontier: uniform linear obstruction by complex Newton interpolation

Agent 25, 2026-12-01, issue #1169. New analytic partial theorem, independent review and external priority pending. The joint q->1 regime is not covered by the [uniform superpolynomial-rho theorem](uniform-superpolynomial-frontier-agent25.md); the argument here is different and yields a permanent upper exclusion there. It does not assert connectedness in this remaining regime.

## Theorem

Use q>1, rho>-1, 0<K<=1+rho, z=(y-u)/v and h_n as in the other frontier manuscripts. Write s=log q and A=1+abs(rho). There are absolute constants c>0 and C<infinity such that

    s(1+log A) <= c,   z >= C A

imply failure of the once-shifted Hamburger positivity condition, independently of K. In particular every admissible z obeys z<C A under the first condition, with **no** dependence of C on s. Thus for rho in a compact subset of [-1,infinity), z_max remains bounded as q decreases to 1. In the joint regime s log(1+rho_+) ->0 the normalized frontier is at most linear in 1+rho_+. No asymptotic monotonicity of the Stieltjes set is assumed.

More quantitatively, every excluded point has a finite polynomial-square witness of degree at most

    O(A/(s z)+log A+1),

with absolute implied constant. The proof uses an exact analytic interpolation of the integer-index moments and a complex polynomial approximating a purely imaginary power. The real and imaginary parts give ordinary real polynomial squares; no complex measure is assumed.

## 1. Analytic extension of the integer moments

The once-shifted sequence, scaled by the positive constant K and by the geometric z^n, is

    H_n = h_(n+1)/z^n
        = product_(j=1)^n [1+a(rho exp(sj)+exp(s(n+1)))],
    a=1/z, beta=a/s.

Let R=64 be a fixed disk radius. For l>=1 define
    G_l(w) = exp(sl)(exp(lw)-1)/(exp(sl)-1),
    G_0(w)=w/s.

For any nonnegative integer n, G_l(sn)=sum_(j=1)^n exp(slj), including l=0. On |w|<=R define the analytic logarithm

    J(w) = sum_(r>=1) (-1)^(r+1) a^r/r
            sum_(l=0)^r binom(r,l) rho^l
                    exp((r-l)(w+s)) G_l(w),
    F(w)=exp(J(w)).

For s<=1 and a A e^(R+1)<=1/2 this series converges absolutely and uniformly on a slightly larger disk, since for l>=1
    |exp((r-l)(w+s)) G_l(w)|
      <= 2 exp(r(R+s))/(s l),
and for l=0 the bound is R exp(r(R+s))/s. In particular
    sup_(|w|<=R) |J(w)| <= C1 beta A,
    sup_(|w|<=R) |F(w)-1| <= C1 beta A exp(C1 beta A)           (1)
for an absolute C1, which may be very large. The constants throughout are existence/effective absolute constants, not claimed numerically optimized.

At every node sn<=R where n is an integer, expand the real logarithms of H_n in their absolutely convergent log series and sum the geometric progressions. This is precisely J(sn), so F(sn)=H_n. In particular F(0)=1.

Let L be the linear functional on real polynomials in a variable X defined by
    L(X^k)=s^(-k) sum_(j=0)^k (-1)^(k-j) binom(k,j) H_j.
This is the affine substitution X=(Y-1)/s into the H moment functional. If the shifted Hankel were positive semidefinite, then L(1)=1 and L(f^2)>=0 for every real polynomial f. Equivalently, on complex polynomials it would satisfy
    |L(P)|^2 <= L(P conjugate(P)).                          (2)
This uses only the quadratic form, not a determinacy or measure-existence theorem.

## 2. A forbidden value of F

Set eta=1/A and u=2 pi-eta, so 2 pi-1<=u<2 pi. The r=1 contribution to Re J(iu) is exactly
    beta [rho (s exp(s)/(exp(s)-1))(cos u-1)
           -u exp(s) sin u].
Since s exp(s)/(exp(s)-1)<=2 for 0<s<=1, rho<=A, cos u-1=cos eta-1>=-eta^2/2, and -sin u=sin eta>=eta/2, the bracket is at least
    -A eta^2 + (2 pi-1) eta/2 >= eta.
For rho<0 its first term is nonnegative, so the same bound holds.

The crucial improvement over an absolute bound on the higher log terms is to estimate their **real parts** near 2 pi. For l>=1,

    Re [exp((r-l)(iu+s)) G_l(iu)]
     = exp(rs)/(exp(sl)-1) [cos(r eta)-cos((r-l)eta)],

whose absolute value is <= exp(rs) r eta^2/s: use |cos x-cos y|<=max(|x|,|y|)|x-y| and exp(sl)-1>=sl. For l=0 the real part is at most exp(rs) u r eta/s in absolute value, since |sin(r eta)|<=r eta. Consequently the sum of all r>=2 real parts is bounded by

    (1/s) [eta^2 sum_(r>=2)(a A exp(s))^r
                 + u eta sum_(r>=2)(a exp(s))^r]
      <= C2 beta eta (a A+a).                             (3)

The last step uses eta A=1 and a A small, with an absolute constant. Choose a A<=c1 sufficiently small to satisfy both the disk convergence and (3) <=beta eta/2. Thus

    Re J(iu) >= beta/(2A),  |F(iu)| >= exp(beta/(2A)).      (4)

This positive real part holds even when beta is arbitrarily tiny, and even for growing rho. The 1/A scale of the margin is the reason to use the near-periodic choice u=2 pi-1/A and the real-part cancellation in (3).

## 3. Newton interpolation converts (4) into an actual finite PSD violation

The values H_j=F(sj) allow exact Newton interpolation, without treating F as a moment-generating function at noninteger indices. Choose an integer
    N=ceil(M(beta A+log A+1))
with a sufficiently large absolute M to be fixed shortly. By increasing C and decreasing c in the theorem, we may assume
    sN <= M(a A+s log A+s)+s <= 1.
Thus all nodes 0,s,...,2Ns lie within the analytic disk.

Define the complex polynomial in X
    P_N(X)=sum_(k=0)^N binom(iu/s,k)(s X)^k.
By the definition of L,
    L(P_N)=sum_(k=0)^N binom(iu/s,k) Delta_s^k F(0),
which is exactly the value at iu of the Newton polynomial interpolating F at 0,s,...,Ns.

For an analytic function on the disk, the interpolation remainder at iu is the contour integral of the function times
    [prod_(j=0)^N(iu-sj)/prod_(j=0)^N(w-sj)]/(w-iu)
over |w|=R, divided by 2 pi i. This follows directly by residues at the nodes and at iu (and is also the elementary analytic interpolation remainder formula). Subtracting the constant 1 costs no error since constants interpolate exactly. By (1),
    |L(P_N)-F(iu)|
     <= (R/(R-u)) C1 beta A exp(C1 beta A)
          [(u+1)/(R-1)]^(N+1)
     <= C3 beta A exp(C1 beta A) 2^(-N).                 (5)

We also control the norm of the **actual polynomial** P_N, rather than a limiting analytic function. For k<=N its coefficient obeys
    |[X^k]P_N| <= (u+sN)^k/k! <= (u+1)^k/k!.
Moreover the coefficients of P_N conjugate(P_N) through degree N are exactly those of 1, by the formal binomial identity
    (1+sX)^(iu/s) (1+sX)^(-iu/s)=1.
For N<k<=2N the absolute coefficient is at most (2(u+1))^k/k!, by binomial convolution.

For 1<=k<=2N, repeated fundamental theorem of calculus along the real segments gives
    L(X^k) = integral_[0,1]^k F^(k)(s(t1+...+tk)) dt1...dtk.
Every evaluation point lies in [0,2]. Applying Cauchy's derivative estimate to F-1 in the radius R/2 disk around each point, (1) gives
    |L(X^k)| <= k! (R/2)^(-k) C1 beta A exp(C1 beta A).
Therefore
    |L(P_N conjugate(P_N))-1|
      <= C1 beta A exp(C1 beta A)
                 sum_(k>N) [4(u+1)/R]^k
      <= C4 beta A exp(C1 beta A) 2^(-N),               (6)
because 4(2 pi+1)/64 < 1/2. All constants are absolute. No positivity assumptions were used to bound these possibly signed moments.

Choose M so large that, for every beta>=0,A>=1,
    max(C3,C4) A exp(C1 beta A) 2^(-ceil(M(beta A+log A+1)))
       <= 1/(8A).
For example choose M log 2 strictly greater than C1, 2, and log(8 max(C3,C4)). The constants are selected in the following noncircular order: R, small convergence bound c1 and C1..C4, then M, then C large and c small to guarantee a A<=c1 and sN<=1. By (4)-(6),
    |L(P_N)| >= 1+3 beta/(8A),
    L(P_N conjugate(P_N)) <= 1+beta/(8A).
Since beta>0, these strictly contradict (2). The sum of the two real squares of the real and imaginary parts of P_N-L(P_N) has negative L value. At least one of the individual real polynomial squares is a negative witness, of degree <=N. Undoing the affine and geometric scalings gives a negative finite shifted Hankel quadratic in the original sequence.

This proves the theorem for every z>=C A at once, including z unbounded (beta->0), and establishes the claimed degree bound. It improves the near-unit upper scale without relying on fixed finite-order roots, numerical eigenvalues, analytic continuation of an actual probability law, or a complex-moment interchange. It does not give a matching lower bound, a sharp constant, or connectedness near q=1; those remain open.

## 4. Consequences and further questions

For original fixed x,a,b with b>0, rho=(x+a/(q-1)-b/(q-1))/(b/(q-1)) tends to a/b-1 as q->1. Hence the maximal physical y is O_(x,a,b)(1/(q-1)), rather than the much larger bound obtained by allowing z to diverge like 1/(q-1). The theorem controls all possible reentrant points above this scale. The growing-rho near-unit regime s log A small is also included. It is natural to investigate whether the ratio z_max/A has a sharp limit, and whether an alternative interpolation avoiding the large disk and its log-series condition can bring the constant C close to the true threshold.

Independent review and external priority pending. Original coefficientwise 6.5(b) and general all-parameter connectedness are not settled.

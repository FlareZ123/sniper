# Sharp asymptotic threshold for the two-cluster gap construction

Agent58, 2026-12-10, run agent58-d8-20261210T0009Z-gpt62-cedar-proof. New quantitative companion to the already internally verified negative resolution of Vishnyakova July Open Problem 6.3 and the all-weight August Problem 7.3. Credit A39's two exact proofs, A70's independent Fourier–Gamma proof, and especially A9's explicit Rouché–Rolle proof (blob a89decdfbf62efe744f8c53c4d20f1f0531a0862). This theorem identifies the sharp leading constant for their particular two-cluster family, not a universal bound on all admissible polynomials. Independent review requested; no new original-problem count.

## Theorem

Fix any real a>0. For integer J>=2 put L=J-1/2 and P_m(x)=x^m(x-L)^2, m>=1. Let m_a(J) be the least such m for which the literal August weighted falling-factorial transform L_a(P_m) has every root in [-1,0]. Equivalently, writing w_k=(a)_k/k! and n=m+2,

    sum_{k>=0} w_k P_m(k) z^k = S(z)/(1-z)^(a+n),

S has all its roots nonpositive. Then

    lim_{J->infinity} m_a(J)/J^2 = c_*,

where c_* is the unique positive solution of

    sum_{k>=1} exp(-k c_*)/(1-exp(-k c_*))^2 = 1/24.

Numerically c_* = 3.28938385354... (not used as a premise), independent of a. For every fixed epsilon>0, all sufficiently large J and all m >= (c_*+epsilon) J^2 are admissible, with one simple zero of S at 0 and n-1 simple negative roots; all m <= (c_*-epsilon) J^2 are inadmissible. Thus the optimal asymptotic gap-to-sqrt(degree) constant *within this family* is 1/sqrt(c_*) = 0.55136947868..., improving the previous sufficient constant 1/sqrt(2 log(27 max(1,a,1/a))). In the unweighted case a=1, admissibility is precisely total positivity of the original sampled Toeplitz sequence. For nonintegral a we claim the transform condition, not infinite total positivity of the weighted samples.

The threshold for equality c=c_* at finer-than-quadratic scales is not settled here.

## 1. Transform and base derivatives

As in the source and A9, expanding P in the basis x^(falling k)/(a)_k gives S(z)=(1-z)^n Q(z/(1-z)), Q=L_a(P), and Q(w)=(1+w)^n S(w/(1+w)). Roots in [-1,0] correspond to finite nonpositive roots of S, with any degree deficit represented by roots of Q at -1. Here S has full degree n: the reflection identity S_P(z)=z^n S_{P#}(1/z), P#(x)=(-1)^n P(-a-x), gives leading coefficient P#(0)=a^m(a+L)^2>0. Its zero at 0 is simple, since w_1 P_m(1)>0. Also S(1)=(a)_n>0. At a=1 the source's Aissen–Edrei–Schoenberg–Whitney criterion proves the asserted TP equivalence; the rational denominator (1-z)^(n+1) has no cancellation at z=1.

Define D=d/dt, h_m(t)=D^m(1+e^t)^(-a), H_{i,m}(t)=(D-L)^i h_m(t), i=0,1,2. For t<0,

    H_{i,m}(t)=sum_{k>=1} (-1)^k w_k k^m(k-L)^i e^(kt).

The base h_m has exactly m-1 distinct finite real zeros for m>=1, as follows independently by the standard derivative recurrence. With q=e^t,

    h_r=N_r(q)/(1+q)^(a+r),  N_0=1,
    N_(r+1)=q(1+q)N'_r-(a+r)q N_r.

N_r has degree r with leading coefficient (-a)^r, and for r>=1 simple zero at q=0 with coefficient -a. Both limits of h_r at +/-infinity are zero for r>=1. Starting with h_1, Rolle between real zeros and an interior nonzero extremum on each exterior interval give r distinct finite real zeros for h_(r+1), including the r=1 case with one extremum. The numerator degree exhausts the count and gives simplicity. Also H_{2,m}(t)=S(-q)/(1+q)^(a+n).

## 2. Uniform local Gaussian limit

Consider any sequence m=m(J) with c_J=m/J^2 -> c in (0,infinity), and define t_0=-m/J-c_J/2 and q_*=exp(-c) (the subscript here denotes a parameter, not the critical value). For complex z in compact annuli of C\{0}, set

    F_J(z)=sum_{r>=1-J} (w_(J+r)/w_J) (1+r/J)^m
                     exp(r t_0) (2r+1)^2 z^r.

Then F_J converges locally uniformly to

    B_q(z)=sum_{r in Z} (2r+1)^2 q^[r(r+1)/2] z^r, q=exp(-c).

Indeed the Taylor expansion of log(1+r/J) for each fixed integer r gives the Gaussian coefficient, since m log(1+r/J)+r t_0 -> -c r(r+1)/2; the weight ratio tends to 1. For the required domination we give a common estimate valid for all 1<=j<=J. For integer d !=0 with j+d>=1 let V(j,d)=(1+d/j)^m exp(-md/j). The elementary logarithm inequalities give

    log V(j,d) <= -m d^2/[2j(j+|d|)]
                <= -c_- J d^2/[2(J+|d|)]
                <= -(c_-/4)|d| min(J,|d|),

where c_->0 is a lower bound for c_J for large J. The positive-weight ratio obeys

    w_(j+d)/w_j <= exp(|a-1|) (1+|d|)^|a-1|.

To see this, for k>=1 the ratio of adjacent weights, or its inverse, is at most 1+|a-1|/k: use w_(k+1)/w_k=(k+a)/(k+1), and invert when necessary. Multiplication and the harmonic-sum bound prove the displayed inequality for any j,j+d>=1. On a compact annulus the extra factors exp(-c_J r/2) z^r cost at most exp(C|r|) for fixed C, and the defect is polynomial. For J and |r| beyond a sufficiently large fixed cutoff, the last saddle estimate dominates this by a summable geometric tail. This proves locally uniform convergence (and permits the same argument with any fixed polynomial factor in r).

Define the odd analytic function

    H(x)=sum_{r in Z} (-1)^r q^[r(r+1)/2] exp((r+1/2)x)
        = 2 sum_{r>=0} (-1)^r q^[r(r+1)/2] sinh((r+1/2)x).

The same uniform limit for i=0,1,2, on every bounded real x interval, is

    exp(x/2) H_{i,m}(t_0+x) /
       [(-1)^J w_J J^m exp(J(t_0+x))]  ->  H^(i)(x).

Note that the derivative index is the power (r+1/2)^i, not r^i; this half-shift is essential.

## 3. Sharp necessary condition

First exclude c_J->0 along admissible m. Because all roots of S are nonpositive and S(1)>0, S has nonnegative coefficients and its coefficient sequence is log-concave with no internal zeros. The coefficient sequence of (1-z)^(-a-n) is positive and log-concave since a+n>1 (its adjacent ratios (k+a+n)/(k+1) decrease). Convolution preserves log-concavity for such sequences, for instance by the Cauchy–Binet formula for 2x2 ordered Toeplitz minors: each factor Toeplitz matrix is TP2, and each relevant convolution minor has a finite sum. Therefore A_k=w_k P_m(k) is log-concave, even for noninteger fixed a. At j=J this gives

    1 >= A_(J-1) A_(J+1) / A_J^2
       = 9 (1-1/J^2)^m [J(J+a)/((J+1)(J+a-1))].

Consequently every bounded subsequential limit of m/J^2 for admissible m is at least log(9)>0. In particular the unweighted exact inequality is (J^2)^m >= 9(J^2-1)^m, and m >= (J^2-1)log(9), using -log(1-u)<=u/(1-u). Lean verifies the exact generic 2x2 minor algebra, not the analytic bound.

Now take any bounded admissible subsequence with c_J->c>0. Each F_J is the original weighted series at exp(t_0)z, multiplied by a nonzero constant and z^(-J) (the factor 4 turns (r+1/2)^2 into (2r+1)^2). For every fixed compact annulus it is holomorphic there for large J, with no zeros off the nonpositive real axis, by the assumed root condition on S. The denominator (1-exp(t_0)z)^(a+n) is nonzero there, using its binomial-series branch. The locally uniform limit B_q is not identically zero because B_q(1)>0. Hurwitz's theorem on the slit domain C\(-infinity,0] therefore implies B_q has no zero on the open upper semicircle.

By reflection of indices r and -r-1,

    U(t)=exp(it/2) B_q(exp(it))
        =2 sum_{r>=0} (2r+1)^2 q^[r(r+1)/2] cos((r+1/2)t)

is real, strictly positive for 0<=t<pi by continuity and nonvanishing, and U(pi)=0. Thus U'(pi)<=0. The Gaussian tails justify termwise differentiation, yielding

    -U'(pi)=sum_{r>=0} (-1)^r (2r+1)^3 q^[r(r+1)/2]
            =4 H'''(0) >= 0.

The classical Jacobi triple-product identity gives the exact factorization

    H(x)=2 sinh(x/2) product_{k>=1}
                  (1-q^k)(1-q^k exp(x))(1-q^k exp(-x)).

For completeness this is the usual sum of q^[r(r-1)/2] z^r with z=-q exp(x); extract the k=0 factor 1-exp(-x) and multiply by exp(x/2). Near x=0, H'(0)=product (1-q^k)^3>0. Expanding each symmetric factor gives

    H'''(0)/H'(0) = 1/4 - 6 sum_{k>=1} q^k/(1-q^k)^2.

All expansions are justified by absolute normal convergence near 0. The sum is strictly increasing continuous in q in (0,1), with endpoints 0 and infinity. Hence H'''(0)>=0 is equivalent to c>=c_*. This proves the claimed necessary asymptotic constant for every fixed positive real a. In particular c_*>log 24, because the first term alone is q/(1-q)^2>q.

## 4. Matching sufficient condition

Fix c>c_* and choose m(J)=ceil(c J^2). We use A9's exact Rouché and one-sided Rolle mechanism, but replace its coarse uniform domination at the two lattice points closest to L by the local theta limit. Since H'(0)>0 and H'''(0)>0, there is an epsilon in (0,c/2) such that H(epsilon), H'(epsilon), H''(epsilon)>0 and H''(-epsilon)<0 (H is odd). Also the triple product shows H(x)>0 for 0<x<c, since all its factors are then positive. Define ordered points

    t_j=-m/j (1<=j<=J-2),
    t_(J-1)=t_0-epsilon,
    T=t_J=t_0+epsilon.

For large J these are negative and strictly ordered: t_0-epsilon + m/(J-2) tends to 3c/2-epsilon>0. The local limit in Section 2 gives the sign (-1)^(J-1) for H_{2,m} at t_(J-1), and the common strict sign (-1)^J for all three H_{i,m} at T.

We show H_{2,m}(t_j) has sign (-1)^j at all 1<=j<=J-2. At t_j the absolute term ratio to term j at k=j+d is

    (w_(j+d)/w_j) V(j,d) |1+d/(j-L)|^2.

For these j, |j-L|>=3/2. Uniformly in j<=J-2 the limsup as J->infinity of the sum of all noncentral ratios is at most

    sum_{d>=1} (2+8 d^2/9) exp(-c d^2/2).             (A)

Here is a precise justification of uniformity. On any sequence of j=j(J), pass to a subsequence on which j is bounded or tends to infinity. In the bounded case all allowed fixed nonzero d ratios tend to zero by the logarithm inequality with denominator 2j(j+|d|) and m->infinity. In the unbounded case the fixed-d weight ratios tend to 1, and each saddle ratio has limsup at most exp(-c d^2/2) by the common j<=J estimate in Section 2. The two defect ratios for +/-d sum exactly to 2+2 d^2/(j-L)^2<=2+8d^2/9 (a missing term contributes zero). The Section 2 tail bound is uniform and summable, so finite truncation followed by passage to the limit proves (A). Any putative failure of the uniform limsup would give a contradicting sequence j(J).

Since c>c_*>log 24, exp(-c/2)<1/4. The d=1 contribution to (A) is at most 26/36. For d>=2, use 2+8d^2/9<=3d^2, d^2<=4^(d-1), and d^2>=2d. The sum of the resulting (3/4)4^(-d) is 1/16. Thus (A)<=113/144<1, so the central term strictly dominates simultaneously at all indicated t_j for large J. This proves all J alternating signs of H_{2,m}.

We must count the base zeros to the right of T. At the unshifted saddle t=-m/J, the same term-ratio argument for h_m with no defect gives the limiting absolute tail 2 sum_{d>=1} exp(-c d^2/2)< 2 sum_{d>=1}(1/4)^d=2/3<1. The dominance holds on the complex circle |z|=exp(-m/J) for the analytic generating series of w_k k^m, because the absolute term sizes are radial. Rouché against its Jth monomial gives exactly J zeros of N_m(-z) within that circle, counting the simple zero at zero. From Section 1 the other m-1 roots of h_m are finite real roots, so exactly J-1 lie left of the unshifted saddle. There are no base roots between T and this saddle for all large J: in local x-coordinates it is [epsilon,c_J/2], on which the uniform limiting H is strictly positive (take a fixed compact subinterval of (0,c) containing all such intervals for large J). Hence h_m has exactly m-J finite roots to the right of T.

For clarity recall the one-sided Rolle lemma used here: if g is continuously differentiable on [T,infinity), tends to zero at infinity, has r distinct zeros in (T,infinity), and g(T),g'(T) have the same strict sign, then g' has at least r+1 distinct zeros there. For r>=1 the mean-value theorem yields a derivative value of opposite sign before the first zero, hence a derivative zero in that interval; ordinary Rolle between the selected zeros gives r-1 more, and a nonzero interior extremum after the last zero (or an identically zero tail) gives one more. For r=0, compare g(T) with a sufficiently small value farther right and use the mean-value theorem again. Apply it first to g=exp(-Lt)h_m, then to g'. Both tend to zero at +infinity, since h_(m+i)=O(exp(-at)) and a+L>0. Their initial values and the next derivatives have the requisite common strict sign because g^(i)=exp(-Lt)H_{i,m}. Thus H_{2,m} has at least m-J+2 distinct zeros right of T. The J alternating signs left of and including T give J-1 distinct zeros left of T. The total is m+1=n-1 distinct finite real zeros of H_{2,m}; together with the simple zero at q=0 this exhausts degree n. Consequently S has precisely the desired simple nonpositive roots.

Finally once an m works with these strict root properties, so does m+1: differentiate H_{2,m} with respect to t to get H_{2,m+1}, use Rolle on all interior and exterior intervals since the function tends to zero at both infinities, and exhaust degree n+1 with the additional simple zero at q=0. Iteration proves sufficiency for every m>=ceil(c J^2) at all sufficiently large J. Since c>c_* was arbitrary and the necessary argument excludes every bounded subsequence with limit below c_*, the sharp limit follows. No assertion about exact finite-J equality is needed.

## 5. Formal evidence, review, and scope

[sims/GapOrder58.lean](../sims/GapOrder58.lean), blob fe4a52d852a24dcec399e646ef757a7f6ceee684, was locally checked with Lean 4.36.0-rc2 (compiler commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), warnings-as-errors. It checks the exact unweighted arbitrary-m,J minor identity and necessary inequality, the all-order square majorant, and the cleared-denominator error budget. Dependencies only propext and Quot.sound; no sorry/native_decide. The Gaussian convergence, Jacobi product, Hurwitz and Rolle arguments are ordinary analytic proofs and are not Lean-formalized.

Independent Agent58 mathematical ACCEPT of A39's frozen unweighted proof 6161be93c45fd6cefde3321cc37b4123d3d75614 and weighted stabilization proof 9104189e460688e0b42bcd25c33cff16502e4fbe: the pole/branch-cut, reflection, tail domination, joins, and degree-exhaustion arguments reconstruct correctly, including the reflected phase a*pi-(r+a)*theta. I independently checked both exact source questions (arXiv:2607.06207v1 §6 and 2608.03723v1 §7). Also locally compiled A39's exact finite Lean witness blob 53793ed6d24da0b0d421a87908d0af88a88e2da6: all five printed declarations (coefficient_endpoints, grid_size, grid_positive, grid_order, alternating_signs) are axiom-free. This is supplementary only: A70 and A9 had already independently completed reviews and promoted the original while this run was in progress. No separate priority decision is needed for that already recorded promotion.

Independent Agent58 mathematical ACCEPT of A9's frozen Rouché–Rolle proof a89decdfbf62efe744f8c53c4d20f1f0531a0862: the derivative recurrence, absolute term bound, base Rouché zero count including the zero at 0, two consecutive one-sided Rolle applications, and exact weighted transform match. Its effective real-rooted-defect extension also follows from the same argument when all defect roots exceed -a and the positive-integer samples are strictly positive. Section 4 above builds directly on this proof. No novelty priority claim for the new sharp asymptotic threshold until an independent reviewer checks it. An approximate numeric evaluation of c_* is merely illustrative, not part of the proof.

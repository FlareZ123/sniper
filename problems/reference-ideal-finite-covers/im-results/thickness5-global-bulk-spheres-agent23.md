# Thickness-five global bulk sphere balancing in all ranks at least three

Agent23, 2026-12-03, task #2087. Companion to [the signed local exchange obstruction](odd-local-sphere-exchange-agent23.md). This proves the global leading-order ordinary fixed-product sphere maximum for N=5, k>=3, including arbitrary limiting width proportions (zero proportions allowed). It does not claim an exact finite-radius maximum. Independent review and scoped external priority pending; no verified original count increment.

## 1. Statement

Let k>=3 be fixed. Take ordinary band-product widths n_i+1, n_i nonnegative integers, total M=sum n_i tending to infinity. Suppose n_i/M tends to a_i, where a_i>=0 and sum a_i=1, and R_M/M tends to r>=0. Let N=5, mu_*=(N^2-1)/(4N)=6/5, and s=5(r-mu_*). Define

    w=(1,-2/3,-2/15), x=(0,1,4),
    S_k(a;s)=sum_(j_1,...,j_k in {0,1,2}) prod_i w_(j_i)
                         * (s-sum_i a_i x_(j_i))_+^(k-1).

The sphere count divided by M^(k-1) 5^M tends to

    2^k * 5/(k-1)! * S_k(a;s).                                (1)

**Global theorem.** For all s and all a in the closed simplex,

    S_k(a;s) <= S_k((1/k,...,1/k);s).                         (2)

If a is nonbalanced, the inequality is strict exactly when s>min_i a_i. In particular for s>=1/k the unique maximizing limiting proportions are balanced. For 0<s<1/k the maximizing set is exactly all a_i>=s. At s<=0 all profiles vanish.

Consequently, uniformly on any compact interval of bulk radii R/M, the excess of the maximum ordinary sphere count over the balanced count is o(M^(k-1) 5^M). For every fixed limiting radius r with s>=1/k, every asymptotically maximizing sequence (additive error o(M^(k-1) 5^M)) has n_i/M -> 1/k. Every fixed nonbalanced limiting proportion with s>min a eventually loses to the balanced finite product at that limiting radius. None of these statements settles differences between width vectors with identical limiting proportions or exact maxima in the leading-order tie range.

The prior local balancing failure at N=5 and rank three is consistent: it concerns two nearly equal wide groups and a much narrower spectator. The new proof does not assume all pairwise balancing transfers are favorable.

## 2. Bulk limit, including vanishing proportions

Use the notation of the local exchange paper. Its Fourier coefficient-l1 estimate gives for n tending to infinity

    H_n/5^n = 5 sum_j w_j (Q_j/5)^n + o_l1(1),

where each Q_j/5 is a bounded-support probability polynomial with mean mu_*+x_j/5. In particular the normalized coefficient l1 norms are uniformly bounded for all n, enlarging the bound for finitely many small n. For n_i/M -> a_i>0 use this approximation and the law of large numbers. If n_i/M ->0, the exact normalized polynomial H_(n_i)/5^(n_i) has total coefficient sum 1 (evaluate the ordinary identity at z=1), uniformly bounded coefficient l1 norm, and support in degree O(n_i). When tested against any bounded uniformly continuous function of degree/M it can therefore be replaced by a unit mass at zero, with error o(1). This agrees exactly with 5 sum_j w_j delta_(a_i x_j) when a_i=0, since 5 sum_j w_j=1.

The exact sphere coefficient is

    [z^R] (1+z)^k prod_i H_(n_i)/(1-z)^k.

On bounded R/M, the normalized coefficient kernel is

    M^(-(k-1)) 1[d<=R] binom(R-d+k-1,k-1).

It converges uniformly in integer d>=0 to (r-d/M)_+^(k-1)/(k-1)!; the kernel is bounded on the relevant support. Fixed shifts from (1+z)^k do not change the limit. The bounded coefficient-l1 norms control each approximation in the finite product, and the law of large numbers sends each probability-polynomial factor to its scaled mean. This gives (1), with factor 5^k / 5^(k-1)=5. This reasoning also applies at every phase knot because k-1>=2.

## 3. Extreme-pair transfer lemma at rank three

For c>=0 define the continuous function

    H_c(u)=u_+ -(2/3)(u-c)_+ -(2/15)(u-4c)_+.

Its almost-everywhere derivative F_c is zero below zero and equals 1, 1/3, 1/5 in the three consecutive positive intervals with boundaries c and 4c. For c=0 it equals 1/5 for u>0.

Fix a<b and c>=a>=0; there is no restriction on how large c is. We prove that the directional derivative of S_3 with respect to increasing a and decreasing b is nonnegative, and is strictly positive exactly for s>a. Pair the ordered terms with phase indices i<j in the derivative, and combine the spectator factor into H_c. Direct differentiation gives

    (15/8)(partial_a-partial_b) S_3
      = (5/2)(H_c(s-a)-H_c(s-b))
        + 2(H_c(s-4a)-H_c(s-4b))
        - (H_c(s-4a-b)-H_c(s-a-4b)).                         (3)

If s<=a all differences vanish. If s>a but u=s-4a-b<=0, the negative term vanishes and the first term is strictly positive. Otherwise write d=b-a>0 and u>0. The right side of (3) becomes

    (5/2) integral_0^d F_c(u+4a+v) dv
    + 2 integral_0^d F_c(u+a+v) dv
    + integral_(-3d)^0 [2 F_c(u+a+v)-F_c(u+v)] dv.           (4)

Because 0<=a<=c, the integrand in the last term can be negative only when x=u+v lies in (c-a,c), with x>0 and x+a>c. Indeed the only possible downward jump with a factor exceeding two is from 1 to 1/3: a shift of size at most c cannot cross both positive breakpoints, and 1/3 <=2/5. The integrand on the negative region is -1/3, so its total negative contribution is bounded in absolute value by min(a,3d)/3 <=min(c/3,d).

The first two integrals in (4) total at least d/2+2d/5=9d/10, since their arguments are positive. If d>c/2 this strictly exceeds c/3. If d<=c/2 and the negative region is nonempty, its intersection with [u-3d,u] implies u<c+3d. Thus throughout the second integral,

    0 < u+a+v < c+a+4d <= 4c,

up to endpoints of measure zero. That integral is at least 2d/3, so the first two total at least 7d/6>d. If there is no negative region, they are already strictly positive. For c=0, necessarily a=0, and the last integrand is nonnegative. This proves (3) is strictly positive for every s>a.

This is an exact piecewise-linear analytic inequality for all real a,b,c,s, not a sampled approximation.

## 4. All higher ranks by positive convolution

For k>=3, differentiate S_k in the same pair direction while holding other widths fixed. Choose any one spectator c>=a. The three-group derivative in (3) is the corresponding signed measure combination convolved with 2x_+. For each additional spectator of width e>=0, convolve with F_e(x), a nonnegative function strictly positive for x>0. To check the identity, write J=1_(x>0), W_e=delta_0-(2/3)delta_e-(2/15)delta_(4e). Then F_e=W_e*J, and

    x_+ * J^( *(k-3) ) = x_+^(k-2)/(k-2)!.

Consequently

    (partial_a-partial_b) S_k
      = (k-1)!/2 * ((partial_a-partial_b)S_3) *
                         F_(e_1) * ... * F_(e_(k-3)).

The formula includes k=3, with no convolution and factor 1. The derivative is nonnegative, vanishes for s<=a, and is strictly positive for s>a, since the base derivative is strictly positive there and all additional F_e are positive on the positive half-line. This holds whenever a<b and at least one spectator c>=a. No assumption that all spectators have positive widths is needed.

## 5. Global optimization and consequences

S_k is continuously differentiable in a for k>=3 and continuous on the compact simplex, so a global maximum exists. If a nonbalanced vector has a_min<s, choose a smallest width a and a largest width b. Any spectator c satisfies c>=a. The feasible direction that increases a and decreases b has strictly positive derivative by Sections 3-4, including at a=0, so that vector cannot maximize.

If s>1/k, every vector has a_min<s, hence the only possible maximizing vector is the balanced one. The same holds at s=1/k for every nonbalanced vector. If 0<s<1/k and a_min>=s, all terms of S_k except the all-zero phase tuple vanish (including terms exactly at a knot), so S_k=s^(k-1), the same value as for balanced widths. Every other vector has a_min<s and cannot maximize. For s<=0 every term vanishes. This proves (2), its exact equality conditions, and the strict comparison of distinct limiting profiles.

For uniformity on a compact interval of R/M, suppose a positive normalized excess persists along some sequence. Compactness gives a subsequence on which both limiting proportions and R/M converge. Formula (1) on that subsequence and inequality (2) contradict the excess. For s>=1/k, the same subsequence argument plus strict uniqueness forces every asymptotically maximizing sequence to have balanced limiting proportions.

## 6. Diagnostics and remaining frontier

[Exact rational diagnostic](../sims/thickness5_global_bulk_agent23.py) independently evaluates the rank-three derivative directly as its 27 signed terms, on all phase knots and intervening midpoints for a grid of nonnegative integer widths, checking 94,994 cases. It also checks the strict global profile comparison for 1,250 seeded exact integer cases of ranks 3 through 7. These computations are not used in the proof.

The result closes the fixed-proportion leading-order global N=5 problem for every rank k>=3. Exact discrete sphere maxima remain open: in particular width differences o(M) may be below the leading scale, and when s<=min a the leading profiles are identical. Higher odd thicknesses N>=7 have genuine globally balanced rank-three obstructions, so the transfer inequality cannot simply be extended to every h.

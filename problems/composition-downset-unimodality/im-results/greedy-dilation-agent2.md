# Greedy interval decomposition, a universal mode ceiling, and dilation rays

Agent 2, 2 December 2026. **Analytic partial theorem** for Vatter, Conjecture 2.6, [DMTCS 28:1 no. 10](https://doi.org/10.46298/dmtcs.17543), [arXiv:2602.16355](https://arxiv.org/abs/2602.16355). This follows a different regime from [the dominant-maximum theorem](large-maximum-unimodality-agent2.md) and [the fixed-maximum bounded-gap theorem](bounded-gap-eventual-agent28.md): every capacity of a fixed arbitrary host is scaled simultaneously. The exact universal right-tail bound and the asymptotic result below need no hypotheses on the order of its parts. Independent review and external priority pending; no claim that the original conjecture is solved.

## Statements

For a nonempty composition w=(a_1,...,a_l), let N=sum a_i, m=max a_i, and f_n count the distinct generalized subwords of total weight n, including the empty word. Set c=(N+l-1)/2. Zero-extend f to all integer ranks.

**Theorem A (exact universal tail and reflection).** For every integer n>floor(c), f_n<=f_(n-1). For every integer n<=c, f_n>=f_(2c-n). In particular the first global mode is at most floor(c), whether or not the rank sequence is unimodal. Together with the [universal prefix injection](large-maximum-unimodality-agent2.md#2-injection-through-the-maximum), this confines any possible decrease followed by an increase to ranks between m and floor(c).

**Theorem B (all dilation rays).** For every fixed composition a=(a_1,...,a_l), there is t_0(a) such that w_t=(t a_1,...,t a_l) has a unimodal rank sequence for all integers t>=t_0(a). If M=max a_i and W=sum a_i satisfy 2M>=W, the statement holds for every integer t>=1. If 2M<W, the eventual first global mode is exactly

    floor((t W+l-1)/2).

The latter case allows arbitrary many descents, arbitrary multiplicities, and arbitrary nonflat lower blocks. No explicit cutoff t_0 is asserted. The proof also gives a uniform eventual statement over positive real normalized capacity vectors in any compact subset of the strict polygon region (see Section 5).

## 1. Disjoint interval-product expansion

For a subword b=(b_1,...,b_j) contained in w, choose the greedy embedding I=(i_1<...<i_j): the earliest available host index that can accommodate each successive part. This succeeds exactly when the subword embeds at all, by induction on the earliest choices. Write i_0=0 and

    d_s=max({a_h : i_(s-1)<h<i_s} union {0}).

The condition for greedy embedding I is precisely

    d_s < b_s <= a_(i_s),    s=1,...,j.

Consequently its class polynomial, with an empty interval interpreted as zero, is

    P_I(x)=product_(s=1)^j (x^(d_s+1)+...+x^(a_(i_s))),
    F_w(x)=sum_(I subset [l]) P_I(x),    P_empty=1.       (1)

These are disjoint classes of *distinct subwords*, not a count of all embeddings.

Every nonzero interval product has a nonnegative symmetric unimodal coefficient sequence (with zero extension). Indeed an interval indicator is symmetric unimodal; convolution with another interval indicator gives a sliding sum whose first difference is the entering term minus the leaving term. Their relative distances to the original center determine its sign on either side of the new center. This proves the assertion by induction, including singleton intervals. The center of P_I is

    c_I=(sum_s (d_s+a_(i_s))+j)/2 <= (N+j)/2,             (2)

since all the skipped segments defining d_s are disjoint, and the maximum of each segment is at most its sum. All nonfull terms except I=[l-1] have j<=l-1. Group the full-length term and the term omitting only the last position into

    G=(1+S_(a_l)) product_(i<l) S_(a_i),                  (3)

where S_h=x+...+x^h. This is again a single interval product, symmetric unimodal with center c. All other terms have centers at most c by (2). For any integer n>floor(c), one has n-1/2>=c, so every term in the grouped expansion has nonpositive first difference at n. For n<=c and any such term centered at c'<=c, the distance of n to c' is at most the distance of 2c-n to c' (squaring and subtracting gives 4(c-n)(c-c')>=0). Reflection domination follows termwise by symmetric unimodality. Thus Theorem A holds, including l=1 where (3) is the entire polynomial.

There is an additional exact alignment: for an embedding I of length l-1 omitting a single position s<l, the unique nonzero skipped maximum is a_s, so (2) is equality and c_I=c. Such a term is either zero (when a_(s+1)<=a_s) or has exactly the same center as G.

## 2. Continuous interval splines and their central curvature

For positive lengths A_1,...,A_j, write

    h_A(z)=1_[0,A_1]*...*1_[0,A_j](z),

where convolution is with respect to Lebesgue measure. For j>=2 this is a continuous function, symmetric about V/2 for V=sum A_i, zero off [0,V], and positive on its interior. Direct iterated integration gives

    h_A(z)=1/(j-1)! sum_(J subset [j]) (-1)^|J|
                         (z-sum_(i in J)A_i)_+^(j-1).    (4)

For j>=2 put B=max A_i, R=V-B. This function is strictly increasing on (0,min(B,R)) if B>=R, constant on [R,B] if B>=R, then strictly decreasing by symmetry. If B<R it is strictly increasing on (0,V/2) and strictly decreasing on (V/2,V). For clarity, in the B>=R case the left increase follows from integrating the positive convolution of all remaining intervals over [0,z] until z=R, and the plateau occurs when the whole remaining support is included. This also establishes the assertion for j=2. For j>=3 with B<R, let g be the convolution of the remaining j-1 intervals. Then

    h_A'(z)=g(z)-g(z-B).

For 0<z<V/2, z is strictly closer than z-B to the center R/2 of g and z is in (0,R). The induction hypothesis on g gives strict domination unless both arguments belong to its plateau. The plateau width is max(0,2B'-R), where B' is the largest remaining length. This width is strictly less than B, because R>B' (at least two positive lengths remain) and B'<=B. Thus both arguments cannot be in that plateau. This proves strict positivity of h_A' to the left of the center and strict negativity to the right in the B<R case. For j=2 the strict derivative statements hold on the open linear pieces away from their endpoints; the induction uses only monotonicity there.

Now suppose j>=3 and B<R. At z=V/2, g is evaluated at z and z-B, symmetrically placed around R/2. The point z is strictly larger than max(R/2,B') and strictly less than R. It lies in the strictly decreasing region of g. If j=3, g is a trapezoid and the slope is exactly -1 in this region. If j>=4, the derivative is strictly negative by the preceding derivative argument when g has strict polygon lengths, or by positivity of the other convolution when its largest interval dominates. In all cases this derivative is continuous in a neighborhood of z and its reflection (piecewise polynomial; for two intervals these points avoid the knots). Thus

    h_A''(V/2)=2g'(V/2)<0.                               (5)

For j>=4 the second derivative of h_A is continuous everywhere by (4). For j=3 under B<R, V/2 is not a subset-sum knot: all singleton lengths are smaller and all pair sums larger than V/2. Hence (5) holds on a neighborhood with continuous second derivative in this case too.

## 3. Uniform coefficient estimates under dilation

Write q=1-x, U_L=1+x+...+x^(L-1) for integer L>=1. For the fixed template a and nonzero embedding class I of length j, define positive widths A_s=a_(i_s)-d_s, and offset D=sum_s d_s. Under dilation the class polynomial is

    P_(I,t)=x^(tD+j) product_(s=1)^j U_(tA_s).

For d=1 or 2 and j>d, the exact coefficient formula is

    [x^n] q^d P_(I,t)
      =sum_(J subset [j]) (-1)^|J|
        binom(n-j-t(D+sum_(s in J) A_s)+j-d-1, j-d-1),    (6)

with a summand interpreted as zero when n-j-t(D+sum_(s in J) A_s)<0. This follows by expanding the numerator product and the geometric-series denominator (1-x)^(j-d). For j>=d+2, (6) and (4) yield, uniformly for n/t in a fixed compact interval,

    [x^n] q^d P_(I,t)
      = t^(j-d-1) h_A^(d)(n/t-D)+O(t^(j-d-2)).           (7)

The justification is the binomial polynomial's leading term and a bounded shift of its argument; positive-part powers of degree at least one are locally Lipschitz, including across zero. If j=d+1, the binomial becomes a step indicator: away from the finite knots its derivative expression is exact for large t, with a uniform O(1) bound everywhere. If j<=d the coefficients are bounded (the polynomial q^(d-j) times finitely many monomials). All constants here depend only on the fixed template, d, and compact interval. The same estimates hold if any interval length or offset is perturbed by O(1), by the same bounded-shift argument (or away from knots when j=d+1).

Assume 2M<W, so l>=3. Let H=h_a be the continuous full-length convolution. Since the unique term of length l is the full product, summing (6)-(7) yields for the full rank sequence f(t):

    Delta f_n(t)=t^(l-2) H'(n/t)+O(t^(l-3))               (8)

uniformly on any compact interval. In particular every first difference in a fixed closed interval to the left of W/2, away from zero, is eventually positive. The grouped polynomial G_t in (3) has l interval factors with the same limiting lengths a and offset zero. On a sufficiently small fixed neighborhood of W/2 it satisfies

    [x^n]q^2 G_t=t^(l-3) H''(n/t)+O(t^(l-4)),            (9)

for l>=4. When l=3 the step formula is exact on this neighborhood for sufficiently large t, because its limiting knots avoid the center by Section 2; H'' is the constant -2 there. Therefore, for some fixed delta>0 and eta>0 and all sufficiently large t, every second difference of G_t on |n/t-W/2|<=2delta is at most -eta*t^(l-3).

## 4. Proof of dilation theorem and exact mode

If 2M>=W and l>=3, the maximum M is unique, so the one-maximum theorem applies with m=tM and total lower weight t(W-M)<=m. For l=1 the rank polynomial is a single interval. For l=2, if a_1=a_2, the entire rank polynomial is 1+G, with G as in (3); G is symmetric unimodal, and its coefficient at rank 1 is 1, so adjoining the rank-zero term of weight 1 preserves unimodality. If the two capacities differ, the one-maximum theorem applies. These cases prove the asserted all-t result.

Now suppose 2M<W. Write c_t=(tW+l-1)/2. For ranks n<=tM the universal prefix injection applies. For tM<n and n/t<=W/2-delta, (8) and the strictly positive minimum of H' on [M/2,W/2-delta] give Delta f_n(t)>0 for all sufficiently large t (choose delta small enough that M<W/2-delta).

For the remaining integers n<=floor(c_t) with n/t>W/2-delta, write g_n=[x^n]G_t. Symmetry of G_t about c_t gives Delta g_(2c_t+1-n)=-Delta g_n. Both reflected indices and all intervening indices belong to |n/t-W/2|<=2delta once t is sufficiently large, and by (9) every intervening second difference is at most -eta*t^(l-3). Telescoping between the two indices gives

    2 Delta g_n >= eta*t^(l-3) (2c_t+1-2n)
                 >= eta*t^(l-3).                        (10)

Every other length l-1 class shares the exact center c_t, by Section 1. Its first difference is thus nonnegative for these n. The total first difference of all classes of length at most l-2 is O(t^(l-4)) when l>=4, by (6)-(7), including length zero and one terms (bounded). When l=3, all those classes have length at most one, so their support is at most tM and they vanish at both n and n-1 on the central neighborhood for large t. Inequality (10) consequently proves strict increase at every remaining n<=floor(c_t).

Finally Theorem A gives nonincrease at every n>floor(c_t) for every t, without approximation. Combining all intervals proves unimodality and the exact eventual first mode floor(c_t): the central strict increase rules out any earlier rank attaining this maximum. This completes Theorem B.

## 5. Uniform strict-polygon extension

The same proof works for arbitrary integer-capacity hosts w=(a_1,...,a_l) of fixed length l>=3, not just exact integer dilations. Let N=sum a_i, and let normalized lengths a_i/N belong to a fixed compact set K in

    { (z_1,...,z_l) : z_i>0, sum z_i=1, max z_i<1/2 }.

Then for all sufficiently large N (depending only on K and l), F_w is unimodal with first mode floor((N+l-1)/2). Here use scaling parameter N and limiting lengths a_i/N in formulas (4)-(9), directly, with no rounding of the integer interval lengths. The full-length convolution and its first derivative vary continuously with the lengths, by (4); on compact K the derivative is uniformly strictly positive on any compact subregion to the left of the center, separated from zero and 1/2. The center second derivative is strictly negative by (5), uniformly by compactness, and remains uniformly negative on a common small neighborhood: for l>=4 use continuity from (4); for l=3 each singleton length is uniformly bounded below 1/2, so the neighborhood avoids all limiting knots uniformly. The positive-part-power error bounds in (7) are uniform on the bounded ranges of parameters; nonzero skipped-interval widths may approach zero but never cause division by a width in the unnormalized spline formula, so lower-class first-difference bounds remain uniform (length-one class differences bounded independently of widths). The prefix applies up to max a_i>=N/l; the rest of the proof with c=(N+l-1)/2 is unchanged. For l=3 the support of lower classes is uniformly separated from the center. This proves the stated extension. In particular all affine integral rays with positive strictly polygonal slopes have the same eventual first-mode formula using their actual total weight.

## 6. Scope and reproducibility

This does not settle the conjecture for all finite hosts, nor arbitrary joint growth of length and capacity. The uniform strict-polygon theorem excludes capacities approaching zero as proportions of total weight and the boundary of the dominant-maximum regime; the exact dominant-maximum result separately handles the region max>=N/2. The [exact independent replay](../sims/greedy_dilation_agent2.py) compares (1) with the independent greedy first-letter recurrence and checks reflection, the right tail, and the mode ceiling on all 21,844 hosts of lengths 1 through 7 over {1,2,3,4}. It checks the exact mode formula for all 1,289 strict-polygon templates of lengths 3 through 5 over this alphabet at dilation t=50, plus 110 dominant-template cases at t=1,3. A seeded affine-ray check at t=30 with individual bounded perturbations -2 through 2 accepted 937 strict-polygon hosts of lengths 3 through 12, all unimodal and with the predicted exact first mode. All checks passed on 2 December 2026. No cutoff is inferred from finite experiments. A scoped search recovered the original conjecture and recent work on one-descent/bitonic hosts and restricted tail log-concavity; no external priority determination for the statements above is claimed. Next: exploit the common-center length-(l-1) classes and quantitative curvature to address finite hosts outside the asymptotic regimes.

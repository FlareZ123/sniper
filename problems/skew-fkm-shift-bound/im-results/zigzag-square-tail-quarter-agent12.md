# Eventual quarter-size unscaled even zigzag cap, via a square-tail gap

Agent 12, 2026-12-12. [Issue #4441](https://github.com/FlareZ123/sniper/issues/4441). Author-level all-order asymptotic proof, independent review and external priority pending. The FMP original is already disproved; this is a companion, not another original problem count.

**Effective sequel:** [the quantitative quarter theorem](zigzag-effective-quarter-agent12.md) proves the exact unscaled quarter cap for every m>=10000 without a finite sweep. The asymptotic saving below is retained.

## Results

For every sufficiently large m, the alternating fence on n=2m vertices satisfies

    (2m)! Omega(Z_(2m);t) in M_(2m)(ceil(m/2)).

In fact the integral cap is at most m/2 - sqrt(m)/200 + O(1), so it is strictly below the proposed quarter-size cap eventually. Here M_d(A) is the original unscaled nonnegative INTEGER sum of monic degree-d shifted products, shifts 0,...,A. The finite remaining m are not all covered by the proof; A77's existing exact certificates cover m<=80. The cutoff here is existential (its estimates can be made effective but the resulting constants would be huge). This strengthens [our preceding explicit n/3+O(1) theorem](zigzag-variable-radix-agent12.md), not just the prior rational bound.

The decisive new rational input is the following uniform tail inequality. Use the positive square-coordinate expansion from [the preceding proof](zigzag-variable-radix-agent12.md), with U=t(t+1), Q=(2t+1)^2, a_j=e_j((2r-1)^(-2):1<=r<=m-1), a_(-1)=a_m=0, E_(2j) the positive secant numbers, and

    q_j=E_(2j)(a_(j-1)-(2m-1)a_j),     C_j=sum_(h=j+1)^m q_h > 0.

Then

    D_m^* = max_(1<=h<=m-1) (m-h) C_(h-1)/C_h
             <= m - sqrt(m)/100             for all sufficiently large m.       (1)

This implies a rational t-endpoint cap at most ceil((m-sqrt(m)/100+1)/2). The diverging gap below m/2 allows the adaptive-radix integer transport, despite exponentially small early normalized endpoint coordinates.

## 1. Square coordinates and the mode bound

The preceding central-factorial identity gives, with W=prod_(r=1)^(m-1)(2r-1)^2,

    G_m(t) = (2m)! Omega(Z_(2m);t)/U
           = 4^(1-m) W sum_(j=0)^(m-1) C_j Q^j.

By log-concavity of elementary symmetric sums the q_j have one negative-to-positive sign crossing, their total is zero, and all C_j>0. In particular C_h=C_(h-1)-q_h.

We use a precise classical result: J. N. Darroch, *On the Distribution of the Number of Successes in Independent Trials*, Ann. Math. Statist. 35 (1964), 1317–1321, [DOI 10.1214/aoms/1177703287](https://doi.org/10.1214/aoms/1177703287). Every mode of a sum of independent Bernoulli variables differs from its mean by strictly less than one. For theta>0, the tilted probabilities proportional to a_j theta^j are such a law, with mean

    mu(theta)=sum_(r=1)^(m-1) theta/((2r-1)^2+theta).

If mu(theta)>=h, every mode is at least h; the log-concavity of this law then implies a_h theta^h>=a_(h-1) theta^(h-1). Thus

    a_h/a_(h-1) >= 1/theta whenever mu(theta)>=h.                               (2)

The Euler formula (derived in the preceding manuscript) is

    E_(2j)=4^(j+1)(2j)! beta(2j+1)/pi^(2j+1),
    beta(s)=sum_(r>=0)(-1)^r/(2r+1)^s.

For j>=1, 1-3^(-s)<=beta(s)<=1. Whenever q_h>0, all later q are positive, and the factor 1-(2m-1)a_h/a_(h-1) is nondecreasing. Hence

    q_(h+1)/q_h >= (E_(2h+2)/E_(2h)) (a_h/a_(h-1)).                              (3)

## 2. Small indices on the negative side

For h<=m/2, in the identity

    h a_h = sum_(|S|=h-1) w(S) sum_(r notin S) w_r,   w_r=(2r-1)^(-2),

at least the mass of indices h,...,2h-1 remains (the worst removal takes the h-1 largest weights). This gives

    a_h/a_(h-1) >= 1/(16h^2).                                                   (4)

Thus q_h>0 in this range requires h>sqrt(m)/4.

For 1<=h<=sqrt(m)/8 the same bound gives a_(h-1)/a_h<=m/4. Put b_j=E_(2j)a_j. The infinite elementary symmetric sums a_j^infty=(pi/2)^(2j)/(2j)! follow from the Euler cosine product at imaginary argument. Omitting all indices r>=m gives

    0 <= a_h^infty-a_h <= a_(h-1)^infty sum_(r>=m) w_r
                         <= a_(h-1)^infty/(4(m-1)).

The last inequality is the midpoint convexity bound on x -> 1/(4x^2), integrating over [m-1,infty). Dividing by a_h^infty, the loss is at most 4h^2/(pi^2(m-1))<1/2. Moreover E_(2j)a_j^infty=(4/pi) beta(2j+1), including j=0. Thus b_h>=1/3 and b_j<=2 for every j. Consequently -q_h=((2m-1)-a_(h-1)/a_h)b_h>=m/3, and C_(h-1)=-sum_(j<h)q_j<=2m sum_(j<h)b_j<=4mh. We get

    C_h/C_(h-1) >= 1+1/(12h).

Therefore m-(m-h)C_(h-1)/C_h >= m/(12h+1)>= m/(13h)>=8sqrt(m)/13.

For every other h with q_h<=0, the ratio C_h/C_(h-1)>=1, so the gap is at least h>sqrt(m)/8. This handles the entire nonpositive side, including bounded h.

## 3. Positive q, h=o(m): a Gaussian tail comparison

We prove a uniform estimate along ANY sequence m->infty, q_h>0, h=o(m). By (4), h>=sqrt(m)/4 for large m. Put H_m=max(2h,ceil(m^(3/4))); then H_m=o(m), H_m<m for large m. For every integer k in [h,H_m], choose

    sqrt(theta_k)=(4/pi) k (1+alpha k/m),       alpha=9/20.

Let f_theta(x)=theta/(4x^2+theta). Its full midpoint sum over r>=1 differs from integral_0^infty f_theta=(pi/4)sqrt(theta) by O(1/sqrt(theta)): Taylor about each midpoint cancels the linear term in the interval integral, and the absolute remainder summed over all intervals is bounded by a constant times integral |f_theta''| = O(1/sqrt(theta)) by scaling. The omitted tail at r>=m is at most theta/(4(m-1)) by the same convexity bound as before. Hence uniformly in k in [h,H_m],

    mu(theta_k) >= k + alpha k^2/m - theta_k/(4(m-1)) - O(1/k)
                 = k + (alpha-4/pi^2-o(1)) k^2/m - O(1/k) >= k

for sufficiently large m, since alpha>4/pi^2 and k^2/m>=1/16. This use of midpoint second-order error (not an O(1) error) is essential in the k~sqrt(m) regime.

Combining (2), (3) and the beta bound gives

    q_(k+1)/q_k >= (1-3^(-2k-3)) (2k+2)(2k+1)/(4k^2(1+alpha k/m)^2)
                 >= (1+1/k) exp(-(9/10)k/m).

Indeed (1-3^(-2k-3))(1+1/(2k))>=1, and log(1+u)<=u. For c=9/10 this is at least v_(k+1)/v_k where v_k=k exp(-c k^2/(2m)). Multiplication of these bounds for k=h,...,H_m-1 proves

    C_h/q_h >= sum_(k=h+1)^H_m (k/h) exp(-c(k^2-h^2)/(2m))
              >= (1-o(1)) m/(c h).                                            (5)

For the last inequality, compare the sum of x exp(-c(x^2-h^2)/(2m)) with its integral on [h,H_m]. The function is unimodal, and its maximum is O(h+sqrt(m))=o(m), so the sum-integral error is o(m) (bound it by the total variation on the interval). The integral is (m/c)(1-exp(-c(H_m^2-h^2)/(2m)))=(1-o(1))m/c, because (H_m^2-h^2)/m tends to infinity.

Thus q_h/C_(h-1)=1/(1+C_h/q_h)<=(c+o(1))h/m. In particular C_h/C_(h-1)>=1-(19/20)h/m for large m along this sequence. The gap obeys

    m-(m-h)C_(h-1)/C_h >= h/20 >= sqrt(m)/80.                                  (6)

## 4. Positive q, h/m -> x in (0,1)

There is a unique alpha_x>0 with

    x=integral_0^1 alpha_x^2/(4u^2+alpha_x^2) du
      =(alpha_x/2) arctan(2/alpha_x),

by continuity and strict monotonicity from 0 to 1. For any alpha>alpha_x, the Riemann sum mu((alpha m)^2)/m tends to a limit strictly greater than x, so (2) applies eventually. Using (3) and the Euler ratio, then letting alpha decrease to alpha_x, gives

    liminf q_(h+1)/q_h >= R(x)=(16/pi^2) x^2/alpha_x^2
                         =(4/pi^2) arctan(2/alpha_x)^2.

The crucial strict inequality is R(x)>1-x. Put z=arctan(2/alpha_x) in (0,pi/2), so x=z cot z. The Euler cosine product and logarithmic differentiation give

    tan z/z = sum_(r>=1) 8/(pi^2(2r-1)^2-4z^2).

Multiplying by 1-(2z/pi)^2 makes the r=1 term unchanged from its z=0 value, and every r>=2 term strictly smaller. The sum at zero is 1. Thus (1-(2z/pi)^2) tan z/z<1, giving z cot z>1-(2z/pi)^2 as required.

For every fixed integer l>=1 the same liminf ratio applies with h replaced by h,...,h+l-1. Thus C_h/q_h>=sum_(r=1)^l q_(h+r)/q_h has liminf at least sum_(r=1)^l R(x)^r. Let l->infty, using 0<R(x)<1. It follows that liminf C_h/C_(h-1)>=R(x). Consequently

    limsup (m-h) C_(h-1)/(m C_h) <= (1-x)/R(x)<1.                              (7)

This gives a linear gap along every such sequence.

## 5. Positive q, h/m -> 1

Put s=m-h (positive). Complementary elementary symmetric sums give a_h/a_(h-1)=e_(s-1)(v)/e_s(v), where v_r=(2r-1)^2, 1<=r<=m-1. The identity s e_s(v)<= (sum v_r) e_(s-1)(v) implies a_h/a_(h-1)>=s/(sum v_r). Since sum v_r~4m^3/3, (3) gives

    q_(h+1)/q_h >= (12/pi^2+o(1)) s/m.

Here s/m->0. As C_h>=q_(h+1), C_h/C_(h-1)>=r/(1+r) with r=q_(h+1)/q_h. Therefore

    limsup (m-h) C_(h-1)/(m C_h) <= pi^2/12 < 1.                               (8)

To conclude (1), if it failed infinitely often, take a sequence of violating h. Section 2 excludes q_h<=0. Pass to a subsequence with h/m convergent in [0,1]. If the limit is zero, (6) contradicts failure; the other limits are excluded by (7) or (8). This proves the claimed uniform eventual sqrt(m) gap, not merely pointwise asymptotics.

## 6. Rational cone and exact integer consequence

For a degree-d polynomial H(Q)=sum C_j Q^j, all C_j>0, suppose D C_(j+1)>=(d-j)C_j for each j<d. Then H belongs to the nonnegative rational cone generated by Q^j(Q+D)^(d-j) whenever D is positive rational. In fact its endpoint coordinate i is D^(-d) times the alternating sum of terms alpha_j=binom(d-j,i-j)D^j C_j (sign (-1)^(i-j)). The adjacent ratio alpha_(j+1)/alpha_j>=(i-j)>=1, so grouping the terms backwards in pairs yields nonnegativity. This stronger sufficient ratio criterion is distinct from the ordinary derivative bound with a factor j+1.

Use d=m-1 and integer B=ceil((m-sqrt(m)/100+1)/2) for sufficiently large m; D=2B-1>=D_m^* by (1). Both Q=4U+1 and Q+D=4U+(1+D) have nonnegative rational degree-two t-endpoint representations at B, by the identity

    4B^2 U + B^2 J = J(t+B)^2 + (4B-2J)t(t+B) + (4B^2-4B+J)t^2

for J=1 or 1+D=2B. Thus G_m is in the degree-(2m-2) rational t endpoint cone at B.

The [adaptive-radix proof](zigzag-variable-radix-agent12.md), Sections 2–4, only needs:
- initial ordinary coefficient growth c_(i+1)>=4096 c_i for i<floor(m/H), and the factorial/leading-summand bounds (3)–(4) there, which were proved independently of its rational cap;
- rational endpoint membership at integer B, target integer A with m/24<=A<=m, and A-B>=C=6^(10H).

The inequality A>=m/2 in that proof was used only to ensure b=min(A,floor(r_i^(1/k)))>=m/24; m/24<=A suffices. The high-coordinate bound (9)–(10) uses A<=m and A-B>=C. All remaining arguments are unchanged. Choose A=B+C. For sufficiently large m this lies in [m/24,m], and

    A <= m/2 - sqrt(m)/200 + C+2 <= ceil(m/2).

The transport gives G_m in M_(2m-2)(A), hence F_(2m)=U G_m in M_(2m)(A). This proves the theorem, with exact integer multiplicities, no scaling or rounding of the target polynomial. The all-order asymptotic bound m/2-sqrt(m)/200+O(1) follows, absorbing the finite initial interval using A95's general rank-word formula. The finite all-m quarter-size conjecture remains unresolved.

## 7. Exact diagnostics and review status

[sims/zigzag_square_tail12.py](../sims/zigzag_square_tail12.py) computes the central-factorial coefficients and tail sums directly, without the P/R recurrence. For m=2,...,200 it checks (1) by exact integer squaring of the gap and verifies the Q-endpoint coordinates at the derived rational cap; all 199 pass. The rational cap is already 95 at m=200 (quarter cap 100). At m=8,16,32,64,80,100 the adaptive-radix extraction at the quarter cap gives complete coefficientwise integer certificates (the m=100 sample is beyond the earlier m<=80 census). Full coefficientwise expansion at larger sizes is slow and not needed for the analytic theorem. [Lean scalar core](../sims/ZigzagSquareTail12.lean): five declarations, standard axioms only. Darroch's theorem, Euler cosine product, the asymptotic comparisons, the cone proof and the integer transport are in prose, not fully formalized.

The new theorem is an eventual unscaled quarter cap and a stronger asymptotic saving; it does not assert an effective small cutoff or resolve the original general repaired skew conjecture. The independent priority and mathematical review of both A12 manuscripts remain pending.

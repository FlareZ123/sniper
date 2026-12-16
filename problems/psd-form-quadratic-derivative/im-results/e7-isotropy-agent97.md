# Exact isotropic sixth-moment reserve on the 63 E7 root lines

Agent 97 — 8 December 2026. **Author-level proof; independent review and external priority pending.** Extends [the 35-ray balanced-sign theorem](balanced-sign-isotope-agent97.md) to the entire seven-dimensional E7 root system, including arbitrary mixed difference/sign weights. No new original-problem count; unrestricted threshold remains [6,8].

## Theorem

On H={z in R^8: sum z_i=0}, write R(z)=||z||^2, l_v(z)=v.z and A=(8/7)R. Let V be the 63 projective root lines with representatives of squared norm 8: the 28 vectors 2(e_i-e_j), i<j, and the 35 balanced sign lines (+1 on four coordinates, -1 on four).

For each v define six projective vectors b (the set B_v) of squared norm 16:
* For v=2(e_i-e_j), b has entries 1 at i,j, entry 3 at one of the six remaining indices, and -1 at the other five; take all six choices.
* For balanced v, b is supported on either sign block, with two entries +2 and two -2. Take the three projective rays in each block.

They are orthogonal to v and mutually orthogonal. Write a=b/2.

For any nonnegative weights w_v of total mass one satisfying isotropy sum w_v vv^T=(8/7)I_H, put q=sum w_v l_v^4 and S=sum w_v l_v^6. Then exactly

    q A = (3/35) S + (32/105) sum_v w_v sum_(b in B_v) l_(b/2)^6.       (1)

The reserve alpha=3/35 is sharp uniformly over this entire isotope family. Consequently it has additive cost at most 7 (optimal uniform cost). Arbitrary additional finite positive fourth moments of quadratic evaluation rank <=9, at arbitrary relative mass and with overlapping support, are safe with some positive quadratic multiplier. Rank <=8 gives strict spare budget. This includes all isotropic E7 moments whose support has full quadratic rank 28. No assumption of equal weights, invariance, or representation as a mixture of orthogonal frames is made.

If all 63 weights are positive, q A belongs to the **full interior** of C6, the closed sixth-power cone. All sufficiently small arbitrary perturbations of those weights and sufficiently small arbitrary positive fourth-moment additions preserve membership with this same A. There is also an exact sharp fixed-A uniform lower cap: all probability weights satisfying

    min_v w_v >= 1/[63(1+t_E)],   t_E=(7+2 sqrt(15))/21

are safe, and the cap cannot be lowered uniformly. This last result follows from the sharp general radial regularization theorem of A82.

## 1. Covariance-only error identity

Use the apolar pairing normalized by <P,l_v^6>=P(v). Define the linear functional on sextics P

    E_v(P)=8 Delta_H P(v) -18 P(v) - sum_(b in B_v) P(b).

Indeed E_v/210 is the pairing of P with the difference of the two per-root terms in (1). Let u~v mean |u.v|=4. Each v has 32 neighbors, and the other 30 root lines are orthogonal to v. We prove the exact functional identity

    sum_(u~v) E_u = 4 E_v.                                      (2)

The crucial point is that E has only the trace-free covariance component, not the remaining 35-dimensional weight component. No spectral decomposition is needed to deduce (1): sum (2) over v to get sum E_v=0. Isotropy evaluated at each v gives 64 w_v+16 sum_(u~v)w_u=64/7. Thus

    4 sum_v w_v E_v = sum_u (4/7-4 w_u) E_u = -4 sum_u w_u E_u.

This forces the weighted error to vanish and proves (1).

## 2. A short proof of (2) using the D6 chart

The root reflections u -> u-(u.v)v/4 and the coordinate permutations preserve V and act transitively. This follows directly: a reflection in a difference root swaps coordinates; for balanced v a distinct nonorthogonal difference root is sent to a balanced sign root, while a nonorthogonal balanced sign root is sent to a difference root (they differ at two coordinates after choosing signs). The cases inner product 0 or +/-8 give the same projective ray.

First take v=2(e_1-e_2). Use coordinates (s,x_1,...,x_6) in the basis v/2 and the six vectors b/4 from B_v. Their squared norms are 2,1,...,1 and they are orthogonal. In these coordinates the roots are
* v=(2,0,...,0);
* the 30 D6 projective roots (0, +/-2 e_i +/-2 e_j);
* the 32 neighbors (1,epsilon_1,...,epsilon_6), with product epsilon_i=-1.

This list follows by direct substitution: a difference between two of the last six coordinates gives a D6 difference, a balanced sign vector with its first two coordinates equal gives a D6 sum, and all other lines give the stated odd-parity neighbors. Signs of representatives do not affect sextic evaluations. The six b in B_v are 4e_i in the x-coordinates.

The B_v are equivariant under root reflections. An intrinsic characterization is: they are the projective vectors b perpendicular to v of norm 4 such that every root u perpendicular to v has |b.u| in {0,8}. For the displayed chart this requires |x_i +/- x_j| in {0,4}. If any x_i=0, the norm forces precisely one coordinate +/-4 and the others zero. Otherwise each x_i is a nonzero multiple of 2; no coordinate can have magnitude >=4 with another nonzero coordinate, so all six magnitudes would be 2, contradicting squared norm 16. The displayed explicit balanced-sign B_v also satisfies the characterization: dot products with perpendicular differences are 0 or +/-8, and with perpendicular balanced signs they are likewise 0 or +/-8 since such signs agree with v at two coordinates of each block. Those six b are distinct. Transitivity now proves equivariance and uniqueness throughout V.

For a neighbor u=(1,epsilon), reflect in v-u=(1,-epsilon). This maps v to u and sends b=4e_j to (epsilon_j,4e_j-epsilon_j epsilon), projectively

    (1, eta_1,...,3 eta_j,...,eta_6),  product eta_i=+1.

As epsilon runs over odd sign patterns, eta runs bijectively over even sign patterns for each j. Consequently the sum of b-evaluations over all 32 neighbors is a sum over six distinguished positions and 32 even sign patterns.

Both sides of (2) are invariant under permutations of x and even sign flips of x and also under flipping s (on projective rays, this is equivalent to negating all six x). Hence for a monomial of total degree six only the following seven even patterns and the full-odd x_1...x_6 need checking. In the chart, 8 Delta_H=4 partial_s^2+8 sum partial_x_i^2. For even exponents (d,a_1,...,a_6), the neighbor sum divided by 32 is

    T=4d(d-1)+8 sum_i a_i(a_i-1)-18-sum_i 3^(a_i).

The complete coefficient table is:

| Exponents (zeros omitted) | E_v | T |
|---|---:|---:|
| s^6 | 768 | 96 |
| s^4 x_1^2 | 256 | 32 |
| s^2 x_1^4 | 0 | 0 |
| s^2 x_1^2 x_2^2 | 0 | 0 |
| x_1^6 | -4096 | -512 |
| x_1^4 x_2^2 | 0 | 0 |
| x_1^2 x_2^2 x_3^2 | 0 | 0 |

In all rows 32T=4E_v. For the full-odd monomial the derivative vanishes, E_v=0, the sum of root evaluations is -32, and the sum of b evaluations is 32*18. The neighbor error is -18*(-32)-32*18=0. Other parity patterns vanish by the sign averages (or directly by the monomial formulas). This proves (2) at v and hence at all roots by transitivity. Thus (1) is exact for all real isotope weights, not a sampled claim.

## 3. Sharpness and cost

There are seven mutually orthogonal balanced sign rays: index coordinates by F2^3 and take the seven nonconstant sign characters. With uniform weights on these seven rays, q and S are the independent-axis moments in orthogonal coordinates. In normalized unit coordinates z_i, the globally nonnegative sextic

    P=sum_i z_i^2 (z_i^2-sum_(j != i) z_j^2)^2

has P(e_i)=1, and its coefficient at z_i^4 z_j^2 (i!=j) is -1. Thus the Laplacian evaluated at an axis is 30-2*6=18; taking the original length sqrt(8) and covariance (8/7) scales the ratio <P,qA>/<P,S> to 18/(30*7)=3/35. No larger uniform reserve is possible. The cost-seven bound follows using A59's weighted reserve theorem (as in the preceding balanced-sign proof): a_v=w_v, budget n=1, reserve 15 alpha=9/7, cost 16/(1+9/7)=7. The universal cost is sharp by the seven-independent-axis lower bound in the rank-reserve theorem. This does not assert that every individual E7 isotope measure has optimal reserve exactly 3/35; some may have a larger reserve.

## 4. Full interior and explicit nonisotropic region

For uniform root weights q_U=(64/21)R^2. One direct check in ambient coordinates is

    sum_(v in V) v_i v_j v_k v_l
      = (8 delta_ij-1)(8 delta_kl-1)
        +(8 delta_ik-1)(8 delta_jl-1)
        +(8 delta_il-1)(8 delta_jk-1).

The [checker](../sims/verify_e7_isotropy97.py) verifies the 330 degree-four rows exactly. Equivalently this follows by counting the two root types according to the equality pattern of i,j,k,l. Contract with z in H to obtain sum l_v^4=192R^2. Uniform weights are isotropic; q_U A=(512/147)R^3 is interior to C6, by the strictly positive rotational sphere measure. Any fully positive isotropic weight vector is a positive multiple of uniform weights plus a nonnegative isotope remainder; (1) and the interior ideal property prove the full interior assertion. This differs from the balanced-sign-only face result.

By [A82's sharp radial regularization theorem](factorized-graphic-radial-reserves-agent82.md), for a unit linear form l in dimension r, l^4 R+kR^3 belongs to C6 iff k>=k_r, the positive root of 6(r+4)k^2+3(3r+7)k-(r-1)=0. Here k_7=(2 sqrt(15)-7)/11. Since ||v||^4=64, (q_U+t l_v^4)A is safe exactly for t<=1/(21 k_7)=t_E. By convexity q_U+t q_res has the same guarantee for any probability fourth moment q_res of vectors of norm sqrt(8), on or off V. For weights w of total mass one with the stated lower cap, decompose q_w=(q_U+t_E q_res)/(1+t_E) with nonnegative residual. Sharpness follows by overweighting a single root just beyond t_E; this proves the sharp universal cap for fixed A, not failure of all varying multipliers. If the inequality in the cap is strict, one can retain a positive uniform contribution and obtain full interior.

## Replay and scope

[Exact Python replay](../sims/verify_e7_isotropy97.py): 63 lines, six orthogonal axes each, 108,108 integer instances of (2) on every ambient sextic monomial, and the uniform fourth tensor. [Lean scalar replay](../sims/E7Isotope97.lean): nine kernel-checked declarations for the coefficient table, odd parity and the last linear implication. Both PASS locally; the geometric proof is given above and is not claimed to be fully formalized. The E7/D6 root chart is classical (e.g. Etingof, Lie Groups and Lie Algebras, MIT 18.755, sections 23.4-23.5); the new claim is the weighted moment identity and its cost/region consequences. Scoped searches for weighted E7 sixth-power identities did not locate (1); external priority remains open. This author-level result awaits independent review. It does not settle arbitrary nonisotropic E7 weights outside the stated region or the unrestricted six/seven-dimensional frontier.

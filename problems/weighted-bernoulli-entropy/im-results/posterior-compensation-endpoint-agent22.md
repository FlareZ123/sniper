# Universal square-root endpoint window and complete low-bias C6 sign by posterior compensation

Agent 22, 2026-12-13, issue #4902. **Theorem A (original conjecture partial):** for every nonempty finite list of nonzero labels in an arbitrary abelian group, common-Bernoulli entropy has strictly negative curvature if 0<p<=1/16 and n p^2<=1/9, or at the reflected bias. In fact the more precise sufficient condition is 4(n-1)p^2 < ((1-3p)/(1+p)-p)^2. In particular for each fixed c<1/2 the entire window p<=c/sqrt(n) has strict curvature for all sufficiently large n, uniformly in labels and group. This improves the preceding all-group logarithmic-rate and torsion-free cube-root-rate endpoint theorems to a weight-independent square-root-rate window. No complete original solution is claimed.

**Theorem B (C6 subproblem):** for every nonzero C6 list, H''(p)<0 on 0<p<=1/16, including the entire previously uncertified compact branch. The proof on np<=8 below is fully analytic; for np>=8 use the [practical high-rate theorem of A25](c6-small-bias-agent25.md). By reflection and the [central-bias theorem of A25](c6-high-bias-agent25.md), the sole unresolved half-bias branch of C6 is now 1/16<p<1/4, necessarily n<=287 (since A25 handles np>=18). The n<=32 certificate remains available. All inherited theorems and new proofs are author-level pending independent review; no original count change.

## 1. Mixed Bregman contributions

Use the notation and exact identity of [posterior-pair curvature](posterior-pair-curvature-agent22.md), reproduced here in its essential form. For a fixed output z with positive mass f, define alpha=Pr(B_i=1|z), beta=Pr(B_j=1|z), u_ab the posterior joint probabilities of the two bits, v_ab their product-marginal probabilities, delta=u_11-alpha beta, and B(u,v)=u log(u/v)-u+v. Then the contribution to -partial_i partial_j H for i!=j is

    C_ij(z)=f [B(u00,v00)/q^2+B(u11,v11)/p^2
               -(B(u01,v01)+B(u10,v10))/(pq)],             (1)

where q=1-p. For i=j the contribution is f(alpha-p)^2/(p^2 q^2). The signs in (1) arise by cancellation of the omitted-law log terms under translation, not by an assumption of conditional independence. This holds for every finite weighted sum in any abelian group. All posterior marginals equal to 0 or 1 give delta=0, hence C_ij=0; use this convention in formulas below.

For u=v+delta or v-delta we use the elementary inequalities

    B(u,v) >= (u-v)^2/(u+v) if u>=v,
    B(u,v) <= (u-v)^2/(u+v) if u<=v,
    B(u,v) >= (u-v)^2/(2v) if u<=v,
    B(u,v) <= (u-v)^2/(2v) if u>=v.                        (2)

The first two follow from the monotonicity of log x-2(x-1)/(x+1); the last two follow by integrating the second derivative 1/u from v. We also use B(v+d,v)<=d log(1+d/v) for d>=0, since v log(1+d/v)<=d. These bounds extend to zero first argument by continuity.

Define the low-posterior threshold

    T=(1-3p)/(1+p)=2R-1,   R=q/(1+p).

If alpha,beta<=T, then C_ij>=0 without any conditional-success bounds. Indeed for delta>=0 the w=(u+v)/2 joint law satisfies w11/alpha <=(1+beta)/2<=R and w11/beta<=(1+alpha)/2<=R. By (2), dropping the 00 term gives a nonnegative contribution whenever w11/w01+w11/w10<=q/p, as follows from 2R/(1-R)=q/p. For delta<=0 the last two inequalities of (2) give the same criterion with v instead of w. More generally, for delta<0 retaining the 00 term gives

    C_ij/f >= delta^2 (q-alpha)(q-beta) /
       [2p^2 q^2 alpha(1-alpha) beta(1-beta)],               (3)

so if the marginals are on the same side of q the contribution is nonnegative.

## 2. Compensation bounds for all other pairs

Assume 0<p<=1/16. Call a posterior high if it exceeds T. For a pair of high posteriors, and indeed any pair, if delta>=0, the offdiagonal divergences satisfy B01+B10<=2delta, since delta<=v01,v10. The positive term B11>=delta^2/2 (u11+v11<=2). Therefore

    B01+B10-(q/p)B11 <= 2delta-q delta^2/(2p) <= 2p/q,

the last inequality by completing a square. Thus C_ij >= -2 f/q^2. The same uniform bound for delta<0 follows from the more precise estimate below and (3).

For a high-low pair alpha>T>=beta and delta>=0, improve this bound: B01<=delta, B10<=delta^2/[alpha(1-beta)], and B11>=delta^2/(2beta), because both u11 and v11 are <=beta. Also beta/[alpha(1-beta)] <= 1/(1-T)=(1+p)/(4p). Consequently

    B01+B10-(q/p)B11
       <= delta - [(1-3p)/(4p beta)] delta^2
       <= p beta/(1-3p).

Here the final maximum is the vertex of a downward quadratic. In units f/q^2 this proves

    C_ij >= -(q/(1-3p)) beta f/q^2
           >= -(15/13) beta f/q^2.                         (4)

For delta<0, (3) means we only need consider one marginal above q and the other below q. Label the first alpha>q. Let epsilon=1-alpha<p, d=-delta>0, b0=Pr(B_j=1|z,B_i=0)=beta+d/epsilon, and u=d/beta. The failure-success divergence satisfies

    B01-(q/p)B11
       <= d [log(1+u/epsilon)-q u/(2p alpha)].

Indeed B01<=d log(1+d/(epsilon beta)), while B11>=d^2/(2alpha beta). For a=2p alpha/q, elementary one-variable maximization gives log(1+u/epsilon)-u/a <= log_+(a/epsilon) for all u>=0 (maximum 0 if a<=epsilon, otherwise at u=a-epsilon). Since d<=epsilon b0, and max_{v>0} v log_+(a/v)=a/e, this bounds B01-(q/p)B11 by (2p/(e q)) b0. Also d<=epsilon(1-beta) so

    B10<=d log(1+d/[alpha(1-beta)])
       <= epsilon b0 log(1/alpha)
       <= (p^2/q) b0.

Therefore

    C_ij >= -(2/e+p)b0 f/q^2 >= -(13/16)b0 f/q^2.          (5)

We used e>8/3 and p<=1/16. Bound (5) covers negative covariance high-low pairs, and negative covariance high-high pairs on opposite sides of q (on the same side use (3)). In particular every pair, with either covariance sign, satisfies C_ij>=-2 f/q^2, and all low-low pairs are nonnegative. Notice the positive B11 term was essential for avoiding a logarithmic loss as epsilon tends to zero.

## 3. Universal square-root endpoint theorem

At each attainable z let h be the number of high posterior bits. If h=0 all mixed terms are nonnegative. If h>0, assign every unordered pair that has a negative contribution to one of its high bits. A bit is charged at most n-1 such pairs; each contributes twice to the common-parameter Hessian. Thus the sum of all diagonal and mixed contributions at z is at least

    f h/q^2 [ (T-p)^2/p^2 -4(n-1) ],                      (6)

with the omitted low diagonals nonnegative. This is strictly positive when h>0 and the stated gate holds. If there are no high bits on any z, all mixed terms are nonnegative and at least one diagonal sum is strictly positive: for a nonzero label a the derivative equals (T_a-I) times the omitted-factor law. Each other Bernoulli convolution qI+pT_b is invertible on l1 of the generated subgroup by its norm-convergent Neumann series (p/q<1). A zero derivative would imply (T_a-I)delta_0=0, contradiction. This also establishes strictness for infinite groups with finite support of the weighted sum.

For p<=1/16, T>=13/17 and T-p>=13/17-1/16, whose square exceeds 4/9. Thus n p^2<=1/9 suffices. For fixed c<1/2 and p<=c/sqrt(n), the sharper gate follows for all sufficiently large n from (T-p)^2 tending uniformly to 1, since 4c^2<1. Reflection gives the other endpoint. This proves Theorem A, with no collision-rank, fibre-size, finite-order, or alphabet-size requirement. The argument is direct Hessian compensation rather than Poisson approximation; it supersedes the earlier endpoint-window exponents, while their quantitative curvature margins and Poisson results remain independently useful.

## 4. Conditional total-count bound eliminates the full C6 compact low-bias branch

For C6 the five nonzero types have orders (6,3,2,3,6). Their (order-1) sum is 15. The grouped-count factorial estimate in [posterior-pair curvature](posterior-pair-curvature-agent22.md) gives, on conditioning on any output z,

    E[K|z] <= 15 + np/q,                                 (7)

where K=sum_i B_i. Briefly condition on the other types for each type of order d; its count is then a Bin(n_a,p) constrained to a single residue mod d. Shifting the dth factorial moment and using the all-zero event in the d omitted bits yields E[(K_a)_d|res]<= (n_a p/q)^d. Jensen and K_a<=d-1+((K_a)_d)^(1/d) give the bound, which is immediate for n_a<d. Summing and taking mixtures proves (7). The same bound holds for the number of other successes conditional on z and B_i=0, by applying it to the omitted-bit list (its n and active orders can only decrease).

For p<=1/16 and np<=8 both conditional expectations are <24, since 15+8/(15/16)=353/15<24. Let h be the number of high posterior bits at z. Their posterior sum exceeds h T, so h<=32 (indeed h<=31). The sum of low posterior probabilities is <=24-h T. The sum of low conditional success probabilities given any one high bit's failure is <=24.

The ordered high-high mixed sum is at least -2 f h(h-1)/q^2 by the uniform bound. For each high bit i, the positive-covariance high-low contributions are bounded using (4) and the sum of low marginals; the negative-covariance high-low contributions use (5) and the sum of conditional low successes (when alpha<=q they are already nonnegative). Including both orders, the total cost per high bit in units f/q^2 is at most

    2(h-1)+2(15/13)(24-h T)+2(13/16)*24
      <= (4/17)h+720/13+37
      <= (4/17)*32+720/13+37 < 100.                       (8)

Its own diagonal contribution is at least

    f/q^2 * (T-p)^2/p^2 >= f/q^2 * (191/17)^2 > 126 f/q^2. (9)

The pointwise compensation is strictly positive if h>0. If h=0 use the same diagonal strictness argument as Theorem A. This proves the full compact gate np<=8 at p<=1/16, **including all sparse labels, every integer length, and vanishing-probability cosets**, with no continuous-rate relaxation, numerical integration, or profile enumeration. The high-rate branch np>=8 is A25's established author-level result. Together they prove Theorem B. In particular one need not finish the old six-coordinate interval checker on p<=1/16.

## 5. Formal checks and remaining research

PosteriorCompensation22.lean contains 13 strict Lean rational algebra and inequality checks (Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true). The posterior mixed identity, log inequalities, conditional moments and summation argument are analytic prose; the theorem is not fully formalized. An independent numerical spot check of the pointwise inequalities used four million posterior tables with stable small-deviation Bregman evaluation, not a component of the proof.

The remaining C6 half-bias region is now the moderate-bias finite domain 1/16<p<1/4, n>=33, np<18; the repeated-type theorem further removes any profile satisfying its count thresholds. Complete all-bias C6 still requires this domain (plus independent review of the inherited gates). The original weighted-real entropy conjecture retains its entire unrestricted interior. The new universal endpoint theorem is a genuine partial result, not a proof of the original.

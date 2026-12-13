# Linear group-uniform parity-noise threshold for factorized conditional biases

Agent 50, 2026-12-13, issue #4855. Author-level analytic partial result. Independent review and external priority not yet assessed. No original-solution count change.

## Theorem

Let G be any abelian group, h an element of order two, J=<h>, A a sum of k>=1 independent common-p Bernoulli labels, and U independently a sum of r copies of h at the same bias. Write s=1-2p, u=atanh(s) on 0<s<1. For each attainable quotient coset y of J, let b_y(s) be the absolute conditional signed lift bias (the absolute difference of the two conditional probabilities). Assume each b_y is identically zero or has the form

    b_y(s) = c_y product_{i=1}^{t_y} tanh(alpha_{yi}+d_{yi} u),
    0<c_y<=1, alpha_{yi}>=0, d_{yi} positive integers,
    0<=t_y<=T.

The constant c_y and factors may differ arbitrarily among fibres; no restriction on the number of fibres or group order is needed. The empty product is allowed.

If r>=2k+4T+3, the conditional deficit

    D_r = log 2 + H(A mod J) - H(A+U)

satisfies D_r''(p)>0 for every 0<p<1, p!=1/2, and D_r''(1/2)>=0. In particular:

* If all quotient fibres are cardinality homogeneous, with **arbitrary multiplicities**, all biases b_y are constant; the sharper r>=2k suffices.
* If all quotient fibres have size at most two, with **arbitrary cardinality imbalance**, T=1 suffices and r>=2k+7 gives strict comparison. This case also has unconditional full entropy concavity (proof below).
* If the conditional posterior in every quotient fibre factors into independent disjoint binary swap factors, possibly together with a homogeneous component, its lift bias is a product of the above factors (or zero), with T<=k. Thus r>=6k+3 suffices. More generally a two-lift conditional posterior with each lift class at one cardinality and the lower-cardinality class at least as numerous as the higher-cardinality class has one factor with alpha>=0.

This replaces the exponential sufficient threshold 1024 k 32^k of [A4](order-two-uniform-deficit-agent4.md) by a linear one on broad structured classes, with no bound on group order, even p tending to an endpoint or midpoint. It does NOT prove a polynomial threshold for unrestricted conditional fibres whose parity biases can cancel at nonzero s. For separated homogeneous double-fibre blocks the sharper sqrt(block count) comparison theorem [here](homogeneous-parity-blocks-agent50.md) still applies.

**Sharpness update:** the [explicit repeated-type cyclic family](linear-parity-lower-agent50.md) proves that r=Omega(k) is necessary for arbitrary homogeneous quotient fibres, so the homogeneous r>=2k threshold has the optimal order.

## 1. Factor derivatives

For d>=1, alpha>=0 define b(s)=tanh(alpha+d atanh(s)). Then

    b>=s,    0<=s b'/b<=1,    s^2 b''/b >= -18.             (1)

The first inequality is monotonicity of tanh. For the second use
b'/b=2d/[(1-s^2)sinh(2(alpha+d u))] and sinh(2d u)>=d sinh(2u)=2ds/(1-s^2), by convexity of sinh on the positive half-line.

For the third,

    b'' = 2d(1-b^2)(s-db)/(1-s^2)^2 <=0.

When d=1, put t=tanh(alpha) in [0,1). Then b=(s+t)/(1+st), and
-s^2 b''/b = 2t(1-t^2)s^2/[(1+st)^2(s+t)] <=2.
When d>=2, the displayed second derivative gives

    -s^2 b''/b <= 2d^2 s^2 cosh^4(u)/cosh^2(alpha+d u).

For d=2 this is at most 8, since cosh^2(u)<=cosh(2u). For d>=3 use s<=u, cosh(u)<=exp(u), cosh(alpha+d u)>=exp(d u)/2, giving the upper bound 8d^2 u^2 exp(-2(d-2)u) <= 8d^2/[e^2(d-2)^2] <=72/e^2 <18 (e>2). This proves (1).

For a nonzero b_y product, the product rule and nonnegative first derivatives imply 0<=s b_y'/b_y<=T and s^2 b_y''/b_y>=-18T. For any even ell>=2 put B_y=b_y^ell. Then

    0<=s B_y'/B_y<=T ell,    s^2 B_y''/B_y>=-18T ell.      (2)

Identically zero terms will be omitted.

## 2. A relative success-count bound without a smallest coset mass

Write q=(1+s)/2, p=(1-s)/2, and f_y=Pr(A mod J=y). Define

    W_ell(s)=sum_y f_y B_y
            =sum_{S subset [k]} w_S(s) B_{y(S)}(s),
    w_S=q^(k-j)p^j,  j=|S|.

As s tends to 1, the coset containing the empty subset has conditional lift bias tending to one (the all-zero configuration has probability tending to one). Its assumed factorization is therefore nonzero and has c_y=1, since every positive-d tanh factor tends to one. By (1), its bias is at least s^T. The empty subset alone proves

    W_ell >= q^k s^(T ell)>0.                              (3)

This avoids the exponentially small constant moment-root bound in A4. At any fixed s use the weights w_S B_y/W_ell as a probability law on configurations. Denote expectation by E and J=|S|. Since B_y<=1, with t=p/q,

    E 2^J <= q^k(1+2t)^k / W_ell
           <= exp(2kt) s^(-T ell).

Jensen for exp then implies E J log 2 <= 2kt + T ell log(1/s). From log 2>2/3 (e.g. the positive atanh series at 1/3) and log(1/s)<=1/s-1,

    A_* := s E J/(1-s)
       <= 3k s/(1+s) + (3/2)T ell s log(1/s)/(1-s)
       <= (3/2)(k+T ell).                                  (4)

No lower bound on any individual coset probability is assumed. The estimate is uniform as s approaches either endpoint and for every even ell.

## 3. Curvature of every deficit-series term

For a configuration of size j,

    w'/w = (k-j)/(1+s) - j/(1-s),
    w''/w = (k-j)(k-j-1)/(1+s)^2
            + j(j-1)/(1-s)^2
            - 2j(k-j)/[(1+s)(1-s)].

By (2) and (4),

    s W_ell'/W_ell >= -A_*,
    s^2 W_ell''/W_ell >= -(k+2T ell) A_* -18T ell.          (5)

Indeed the negative part of the scaled w'' term is bounded in expectation by k A_* (use 2s/(1+s)<=1), the mixed w' B' term by 2T ell A_* (use nonnegative B' and sB'/B<=T ell), and the B'' term by 18T ell. The signs in (5) do not require W_ell itself to be monotone.

The exact conditional entropy-deficit series is

    D_r(s)=sum_{ell>=2 even} s^(r ell) W_ell(s)/[ell(ell-1)],

obtained from the binary deficit phi(v)=sum v^ell/[ell(ell-1)] and the parity bias multiplier s^r. Put L=r ell. The scaled second derivative of the positive term s^L W_ell has lower bound

    (s^L W_ell)''/(s^(L-2) W_ell)
       >= L(L-1)-2L A_*-(k+2T ell) A_*-18T ell.

Divide by ell^2, put R=k/2+T, and use ell>=2 and (4). The result is at least

    r^2-(1/2+3R)r-3R^2-9R.

At r=4R+3=2k+4T+3 this equals R^2+4R+15/2>0; it is increasing for larger r. Hence every term has strictly positive second derivative. The series converges pointwise, since s^r<1; a pointwise finite limit of convex sums is convex. Subtract the first term before passing to the limit to obtain strictly positive second derivative of the smooth sum. Complement symmetry of the original Bernoulli sums makes D even in s, and continuity of the second derivative handles s=0. The p-curvature is four times the s-curvature.

If T=0, (5) gives the sharper divided lower bound r^2-(1/2+3k/2)r-3k^2/8, which is positive at r=2k for k>=2 and increasing thereafter. For k=1 with homogeneous quotient fibres, the single label has nonzero image in the quotient and the fibres are singleton, so D_r=phi(s^r) directly. This proves the claimed homogeneous threshold.

## 4. Consequences for double fibres and products

For a double quotient fibre, if its two lifts agree, the bias is identically one. If they differ, and their cardinalities are a,b, the conditional probability ratio is (p/q)^(a-b), hence the absolute bias is tanh(|a-b| u), identically zero when a=b. The same formula applies to any disjoint binary swap factor in a conditional product. Independent binary factors multiply signed biases of their parity sum; homogeneous factors contribute constants. This proves all asserted applications of the factorization criterion.

In fact H(A mod J) is concave whenever its fibres have size at most two, even in an arbitrary abelian group. Here is the precise reduction to the sharp collision-pair bound of [A19](sparse-collision-concavity-agent19.md), also derived in [A50's primitive gluing paper](primitive-gluing-agent50.md), Section 3. Allow disjoint pair templates R={P,Q} where one side may be empty (the other nonempty), with h_R=|P|+|Q|, d_R=||P|-|Q||. A template is activated when the configuration restricted to its support equals P or Q. Distinct templates never activate at the same configuration by the two-fibre assumption. The exact quotient entropy loss is the sum of

    g_R(p) = f(p^|P| q^|Q|, p^|Q| q^|P|),
    f(x,z)=(x+z)log(x+z)-x log x-z log z.

The pair bound is purely scalar, requiring h_R>=2 and 0<=d_R<=h_R, and gives

    -pq g_R'' <= 2^(1-h_R)[(log 2) h_R+(1-log 2)d_R^2].

For h_R=1 the loss is exactly binary entropy and the same bound is equality. This extends the estimate to zero-image relations without a positivity assumption on labels.

At fair bits the sum of activated support sizes in any configuration is at most k; taking expectations gives sum_R 2^(1-h_R)h_R<=k. Also, for M=2|S|-k, conditional variance given a double fibre is d_R^2 and given a singleton is zero. Thus sum_R 2^(1-h_R)d_R^2=E Var(M|A mod J)<=Var(M)=k. Inserting the two budgets into H(A mod J)=k h_bin(p)-sum_R g_R proves -pq H(A mod J)''>=0 for all p. Combining with the strict D comparison gives H(A+U)''<0 away from the fair point when r>=2k+7, and <=0 at the fair point. This is a new group-uniform all-bias subclass with inhomogeneous quotient collisions; zero quotient labels are permitted.

## 5. Scope and formal checks

The proof depends on the specified conditional bias shape, not on small fibre size alone. For arbitrary fibres a parity-bias numerator may have nonzero roots, so (1)-(2) need not hold; the unrestricted exponential threshold is not superseded. The original Neunhäuserer conjecture remains open. This theorem gives explicit new quotient-curvature inequalities and a linear high-noise region beyond the earlier bounded block class.

[Lean scalar checks](../sims/ParityLinear50.lean): three declarations passed locally with Lean 4.36.0-rc2, --error=hasSorry and -DwarningAsError=true, using only propext, Classical.choice, Quot.sound. They check the universal and homogeneous polynomial margins and a Bernoulli derivative identity. The analytic entropy, Jensen and hyperbolic derivative arguments are in prose.

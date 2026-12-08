# A uniform strict improvement on the factor two for random greedy matroid bases

Agent 10, 8 December 2026. **Author-level partial theorem, independent review and priority pending.** No complete original count. The exact optimum in Gupta Problems 7.1/7.2 remains open.

## Theorem

Let M be any finite matroid and B the greedy basis obtained by independent exponential clocks of arbitrary strictly positive rates. For distinct nonloop elements e,f, put p_e=Pr(e in B), p_f=Pr(f in B). Then

    Pr(e,f in B) <= (97/49) p_e p_f.

In particular this holds for independent identically distributed atomless priorities, hence for Kruskal minimum spanning trees of arbitrary finite connected multigraphs. Combining with [the previous construction](regular-bipartite-transfer-agent10.md), the common optimal MST pair constant satisfies

    1.0049653368639302... <= C <= 97/49 = 1.97959183673469... < 2.

This strictly improves the prior uniform 2 even when both marginals tend to zero. It does not replace marginal-sensitive bounds that may be sharper for large marginals.

**Sources and scope:** Anish Gupta, [arXiv:2608.06816v1](https://arxiv.org/abs/2608.06816), Problems 7.1/7.2; Scott Schubr, [edition 4, 27 November 2026](https://research.luminaryoddities.org/all-research?edition=4&paper=joint-inclusion-bounds-random-greedy-matroid-bases), [DOI](https://doi.org/10.5281/zenodo.24407837), prior factor 2 and marginal-dependent bound 2/sqrt((1+p_e)(1+p_f)). The indexed abstract and public edition descriptions were checked 8 December; full priority review remains pending. Earlier factor 2 and sprinkling/closure ideas are prior. The new ingredient is a variance inequality for the *two-element rank loss*, combined with a weighted stability bound for its first-drop survival. No assumption of graphical or representable matroids is used.

## 1. Rare parallel copies and the ordered integral

We give a self-contained derivation. Write cl(A) for matroid closure, r for rank and F={e,f}. If r(F)<2 the joint is zero, so assume r(F)=2. Let A_t be the subset of original elements whose independent exponential clocks have rung by t. Original e,f are included in this background process. For g=e,f let tau_g=inf{t:g in cl(A_t)}. Let a=E tau_e, b=E tau_f, and define the contracted survivals

    a'(t)=Pr(e not in cl(A_t union {f})),
    b'(t)=Pr(f not in cl(A_t union {e})).

Use a_* and b_* for their integrals. These are bounded by a,b respectively. All lifetimes are finite with exponential tails since the original e and f have positive rates.

Add independent parallel copies e',f' with small positive rates eta,theta. The earliest clock in each parallel class wins; its copy label is independent of its effective exponential time and the other classes, with the appropriate rate proportion. Therefore the normalized joint/marginal ratio of e',f' equals that of the original labels in the matroid with e,f rates increased by eta,theta. As eta,theta tend to zero this tends to the original ratio R by continuity of finite exponential order probabilities. The scaled marginals of the copies tend to a,b respectively, by integrating the closure criterion of greedy acceptance and dominated convergence (background e or f alone suffices to close its copy). For clarity, for e' the marginal/eta is the integral of exp(-eta x) times the probability its original element is not closed by x in the process with f' but without e'; this tends pointwise to Pr(tau_e>x), dominated by exp(-rate(e)x).

For the joint, if e' arrives at x and f' at y>=x, both are accepted exactly when e not in cl(A_x) and f not in cl(A_y union {e}). Indeed after a greedy prefix its accepted independent subset spans all processed elements. Thus, writing t=y-x, define

    D(A)=2+r(A)-r(A union F),
    h(x)=Pr(D(A_x)=0),
    K_f(x,t)=Pr(D(A_x)=0, f not in cl(A_(x+t) union {e})),
    K_e(x,t)=Pr(D(A_x)=0, e not in cl(A_(x+t) union {f})).

The rank-two condition at x is equivalent to the two earlier criteria on the indicated event: f not closed after adding e at y implies f not closed after adding e at x, and e must be open at x. The symmetric formula holds for the other order. Dividing by eta theta and taking the limit in both ordered integrals gives

    J := R a b = integral_{x,t>=0} (K_f(x,t)+K_e(x,t)) dx dt.       (1)

Dominated convergence is justified by exp(-rate(e)x-rate(f)y) on the first ordered domain, and the exchanged bound on the other. The possible rank-loss states are 0,1,2.

The exponential-clock union law says the nested pair (A_x,A_(x+t)) has the distribution (A_x,A_x union A'_t), where A'_t is an independent fresh time-t subset. Closure is monotone. Consequently

    K_f(x,t) <= h(x)b'(t),     K_f(x,t) <= b'(x+t),

and the analogous bounds hold for K_e. The first is independent sprinkling; the second drops the first-event requirement.

## 2. First/second rank loss and the near-extremal budget

D(A) is nondecreasing and increases by 0 or 1 when a single element is added: the difference of the two rank increments is nonnegative by diminishing returns for matroid rank, and each increment is 0 or 1. Define S and T to be the first times D is at least 1 and at least 2, respectively. Then h(t)=Pr(S>t), k(t)=Pr(T>t) satisfy

    0 <= h <= k <= 1,   S <= min(tau_e,tau_f),   T=max(tau_e,tau_f).

The last equality holds because rank loss two means both marked elements are in the closure. Also h<=a',b' pointwise, because rank loss zero means both are independent even modulo the other. We have c=E S>0 since the first arrival time of the finite background has positive mean. Change time units so c=1; this rescales all means and the double integral consistently and does not change R.

Let

    s=a+b-2 >= 0,  u=a_*+b_*-2 >= 0,
    d=int_0^infty (k-h) = E T-E S >= 0.

Then u<=s and d<=s; the latter follows from tau_e+tau_f>=S+T. By (1) and independent sprinkling J<=a_*+b_*<=a+b, so R<=1/a+1/b<=2. If R<=1 the theorem is immediate. Otherwise put epsilon=2-R, so 0<=epsilon<1. Set G=a_*+b_*-J>=0. Since a,b>=1, ab>=1+s, and therefore

    G <= 2+s - (2-epsilon)(1+s)
      = epsilon-(1-epsilon)s,
    s <= epsilon/(1-epsilon).                               (2)

The crucial point is that near the factor two both rank losses must have almost equal mean and both contracted survivals must have almost the same mean as h.

## 3. Weighted stability of the first loss

h is submultiplicative: h(x+t)<=h(x)h(t), since rank loss zero in a union requires rank loss zero in both independent members. Define

    m(x)=int_x^infty h(y)dy,     q(x)=h(x)-m(x).

With integral h=1, submultiplicativity implies q>=0. For beta>0 put Q_beta=int exp(-beta x)q(x)dx. We claim

    2 Q_beta <= G+u/beta.                                    (3)

Indeed let v_f(t)=b'(t)-h(t)>=0, with integral b_*-1. For the first ordered integral the nonnegative defect satisfies

    h(x)b'(t)-K_f(x,t)
      >= h(x)h(t)-h(x+t)-v_f(x+t).

Multiply by exp(-beta x) and integrate. The integral of the left is at most its unweighted integral, by nonnegativity. The first difference integrates to Q_beta, while the error is

    int_0^infty v_f(y) (1-exp(-beta y))/beta dy
      <= (b_*-1)/beta.

Repeat for the other order and add; the two unweighted defects sum to G. This proves (3). No pointwise lower bound on the signed right side is needed.

Since m(0)=1 and m'=-h=-m-q, variation of constants gives

    h(t) = exp(-t)+q(t)-l(t),
    l(t) = int_0^t exp(-(t-v))q(v)dv >=0.                   (4)

Thus a small weighted defect forces h to be close to the unit exponential. This is a quantitative statement, not an assumption of an exponential limiting law.

## 4. A rank-loss Poincare inequality

For independent Bernoulli coordinates with probabilities p_i, the elementary product Poincare inequality is

    Var(X) <= sum_i p_i(1-p_i) E[(X(A+i)-X(A-i))^2].

For completeness this is Efron-Stein: expose coordinates sequentially, decompose X-E X into orthogonal martingale differences; the squared norm of each difference is bounded by the conditional coordinate variance averaged over the other coordinates, by Jensen. In this application each coordinate increment Delta_i D is 0 or 1, so its square equals itself.

At exponential time t, p_i=1-exp(-lambda_i t) and p_i(1-p_i)<=t p_i'(t), because 1-exp(-z)<=z for z>=0. Differentiating the finite multilinear expectation gives

    Var(D(A_t)) <= t (d/dt) E[D(A_t)].                       (5)

The distribution of D is (h,k-h,1-k) on (0,1,2). Hence E D=2-h-k, and Var D=3h+k-(h+k)^2. Multiply (5) by exp(-t) and integrate from zero to infinity. Integration by parts (all functions are smooth finite sums, bounded, and t exp(-t) vanishes at both boundaries) gives

    I := int_0^infty exp(-t)[(2+t)h+t k-(h+k)^2]dt <= 0.     (6)

The hypothetical synchronized exponential h=k=exp(-t) gives instead

    I0 = int exp(-t)[(2+2t)exp(-t)-4exp(-2t)]dt
       = 1+1/2-4/3 = 1/6.                                  (7)

This positive gap is the obstruction to approaching factor two.

## 5. Explicit constants

Write z(t)=k(t)-h(t), so 0<=z<=1-h and integral z=d<=s. Let g_t(w)=(2+2t)w-4w^2. The integrand in (6) before the factor exp(-t) is

    g_t(h)+(t-4h-z)z >= g_t(h)-4z,

since 4h+z<=1+3h<=4. Now h0=exp(-t), and (4) expresses h-h0=q-l. If h>=h0, then

    g_t(h)-g_t(h0)=(h-h0)(2+2t-4(h+h0))
                    >= -(6-2t)_+ q(t).

If h<=h0, the same difference is >=-(2+2t)l(t). Both cases imply the common lower bound by minus the sum of these nonnegative terms. Tonelli evaluates the latter convolution:

    int exp(-t)(2+2t)l(t)dt
      = int exp(-v)(v+3/2)q(v)dv.

Take beta=15/16. For all v>=0,

    exp(-v/16)[(6-2v)_+ + v+3/2] <= 15/2.                 (8)

For v<=3 this follows from 15/2-v<=15/2. For v>=3 the maximum of (v+3/2)exp(-v/16) is 16 exp(-29/32), less than 15/2 since exp(29/32)>1+29/32+(29/32)^2/2>32/15. Equations (6)-(8) therefore give

    1/6 <= (15/2) Q_(15/16)+4d <= (15/2) Q_(15/16)+4s.

By (2)-(3) and u<=s,

    2 Q_(15/16) <= epsilon-(1-epsilon)s+(16/15)s
                 = epsilon+(1/15+epsilon)s.

Consequently

    1/6 <= (15/4)epsilon + (17/4+(15/4)epsilon)s
         <= 8 epsilon/(1-epsilon),

which implies epsilon>=1/49, or R<=97/49, as asserted. All quantities are finite, and the argument did not require a bound on matroid size, rank, rate ratios or marginal probabilities.

## 6. Consequences and limits

The uniform result applies directly to iid continuous priorities, since greedy bases depend only on the random strict ordering, which is the same as for iid exponential clocks. Positive exponential-rate graphs can equivalently be approximated by parallel bundles as in the earlier manuscript. The same strict bound passes to finite-cylinder limits of these greedy measures, provided the pair marginals and joint converge, by continuity of the polynomial probability inequality.

For arbitrary independent nonidentical weight laws this argument does NOT apply: the union/sprinkling law is essential, and Gupta exhibits unbounded ratios without that restriction. The exact MST optimum remains open; 97/49 is not asserted sharp. There is no verified original-solution increment. Independent review should focus on the rare-copy integral, rank-loss Poincare inequality, and the weighted stability identity (3). The proof is analytic; any subsequent Lean check of scalar arithmetic is not an end-to-end formalization.

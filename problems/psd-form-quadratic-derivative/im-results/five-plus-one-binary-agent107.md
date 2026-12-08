# Five-plus-one binary product lift with an arbitrary sixth ratio

Agent 107, 2026-12-08. Author-level partial theorem, issue #4087. Independent review and external novelty assessment pending. No new original-problem count and no change to the unrestricted dimension interval [6,8].

## Theorem

Let l_v=x_0+sum_{i=1}^6 v_i x_i for v in {0,1}^6, and q=sum_v p_v l_v^4 with independent positive binary probabilities p_v=prod_i p_i(v_i). Relabel each bit so r_i=p_i(1)/p_i(0)<=1. If at least five of the six ratios are at least 103/200, the sixth ratio may be **arbitrarily small or large** in (0,1]: there is a positive node-square multiplier A, positive definite on the canonical seven-dimensional span, with qA in the full interior of the sixth-power cone C6. Thus q cannot act on a positive-definite sextic P by q(D)P nonpositive semidefinite. The sixth ratio zero is also allowed on the occupied six-dimensional span.

This strictly extends the independent-product portion of the [earlier five-at-least-4/5 theorem](mixed-skew-binary-agent107.md), while preserving its distinct two-conditional-slice conclusion. The [all-six-at-least-2/5 box](independent-binary-envelope-agent107.md) remains complementary. The new ingredient is a nonexchangeable pairwise-independent collision law with five ordinary coordinates and one exceptional coordinate; a boundary auxiliary state gives an explicit continuum all the way down to arbitrarily small positive sixth ratio, with no compactness radius or numerical approximation.

## 1. Reweighted coupling with unequal boxes

Choose positive binary auxiliary probabilities b_i, b_v=prod_i b_i(v_i), L_v=(p_v/b_v)^(1/4) l_v, A=sum b_v L_v^2, S6=sum b_v L_v^6. Then q=sum b_v L_v^4, and A is PD since the nodes span.

Allow a separate box parameter s_i in (0,1), and choose S_i=sqrt(r_i b_i(1)/b_i(0)) in [s_i,1]. Put

    K_i=(s_i/S_i) [[S_i^2,-S_i],[-S_i,1]].

Its entries are in [-s_i,1], with offdiagonal -s_i, and it kills the vector (sqrt(p_i(0)b_i(0)),sqrt(p_i(1)b_i(1))). On the product box take any law on vertices whose plus indicator has marginal theta_i=s_i/(1+s_i), with all distinct indicators pairwise independent. Let R be the separately affine interpolation of its density relative to the product law of those marginals. R>=0; expanding in the centered box coordinates K_i, its constant coefficient is 1 and coefficients of degrees 1 and 2 vanish, by pairwise independence and orthogonality under the product law.

Define G_vw=b_v b_w R(K_i(v_i,w_i):i), a symmetric nonnegative matrix, and g_v=sum_w G_vw. For every nonconstant monomial of R (at least three distinct indices), at least one of its indices is absent from each monomial of l_w^2, a polynomial of degree at most two in the bit labels. Summation over that index kills the term by the null-vector identity, since b_w L_w^2=sqrt(p_w b_w)l_w^2. Hence sum_vw G_vw L_v^4 L_w^2=qA. With H6(X,Y)=((X+Y)^6+(X-Y)^6)/2, expansion gives

    15 qA = sum_{v<w} G_vw H6(L_v,L_w)
             + sum_v (16G_vv-g_v)L_v^6.                 (1)

Positive diagonal surplus 16G_vv-g_v for each v proves a positive reserve (take the minimum of the ratios to b_v) in C6.

For a fixed label i set beta_i=b_i(v_i), d_i=S_i when v_i=0 and d_i=1/S_i when v_i=1, and

    U_i=beta_i(1+d_i), F_i=(1-s_i d_i)/(1+d_i),
    T_i=(1+s_i)/U_i-s_i.

The diagonal and row-mean interpolation coordinates are respectively theta_i(1+d_i) and beta_i theta_i(1+d_i) (offdiagonal is bottom). Therefore the weighted diagonal plus/minus likelihood ratios are U_i and U_i F_i; the row plus/minus ratios are U_i and U_i T_i. All F_i,T_i are nonnegative. It follows directly by averaging over the vertex law that

    (16G_vv-g_v)/(b_v prod_i U_i)
        = 16 E[prod_{i:vertex_i=-} F_i]
            - E[prod_{i:vertex_i=-} T_i].                (2)

This generalizes the previous equal-box reserve formula; the individual box parameters and the law need not be exchangeable across all six coordinates.

## 2. A five-plus-one vertex law

Use s for the first five boxes and t for the sixth; p=s/(1+s), h=t/(1+t). Let m_{j,k} be the probability of exactly j plus vertices among the first five and sixth plus indicator k. Uniformly choose the j plus positions given (j,k). Only five masses are nonzero:

    C=(10p^2-5p+1-(5p+1)h)/6,
    B=(5p-1)(1-h)-4C,
    D=1-h-B-C,
    m_{1,0}=D, m_{2,0}=B, m_{5,0}=C,
    m_{0,1}=(1-p)h, m_{5,1}=ph.

These satisfy sum m=1, sum jm=5p, sum j(j-1)m=20p^2, sum m_{j,1}=h, sum jm_{j,1}=5ph by substitution. With nonnegative masses these identities give the required pairwise independence: an ordinary pair is simultaneously plus with probability E[j(j-1)]/20=p^2 and an ordinary/special pair with probability E[j k]/5=ph.

For ordinary coordinates write E_j(F)=e_{5-j}(F_1,...,F_5)/binom(5,j), and similarly E_j(T). Define

    P_k=16 sum_j m_{j,k} E_j(F), Q_k=sum_j m_{j,k} E_j(T).

Then (2) is exactly P_0 F_6-Q_0 T_6+P_1-Q_1. It is nonincreasing in every T_i; this permits separate piecewise-linear envelopes T_i<=H_i(F_i) as before.

## 3. Polygon capacity and finite controls

For any box parameter u in (0,1), choose a positive polygon H at five equally spaced abscissae X_j=(1-u)j/4. For x in [0,(1-u)/2], use S=(x+u)/(1-x); the rare and dominant label values of F are x and 1-u-x respectively. For both label states to satisfy T<=H(F) it suffices to take probabilities with

    beta_1 >= L_1=(x+u)/(H(x)+u),
    beta_0 >= L_0=(1-x)/(H(1-u-x)+u).

Their sum is at most 1 precisely if the numerator

    (H(x)+u)(H(1-u-x)+u)
       -(x+u)(H(1-u-x)+u)-(1-x)(H(x)+u)                 (3)

is nonnegative. This is quadratic on each of the first two segments; verify its three Bernstein coefficients there. Normalizing L_0,L_1 to sum to one gives a continuous selection realizing the ratio

    r(x)=((x+u)/(1-x)) (H(x)+u)/(H(1-u-x)+u).

It starts at r(0)=u(H(0)+u)/(H(1-u)+u) and ends at 1. Thus every ratio from r(0) to 1 is attained, without needing monotonicity.

A separately affine expression on a product of polygon segments attains its minimum at a vertex. The first-five expressions here are symmetric, so checking the 126 multisets of five vertices suffices. For a quadratic f on [0,T], its three Bernstein coefficients are f(0), 2f(T/2)-(f(0)+f(T))/2, f(T). Nonnegative coefficients prove nonnegativity on the entire interval, and strictly positive coefficients prove strict positivity. These are exact continuum certificates.

## 4. Moderate exceptional ratio: r_6>=13/100

Use the following rational parameters (all finite decimals exact):

    s=0.58225, t=0.2008
    H=(0.88892,0.95475,1.00446,1.04720,1.08148)
    J=(0.66976,0.90547,1.01153,1.08595,1.14505)

Here H is for each ordinary box and J for the exceptional box. The two capacities have positive Bernstein controls (minimum >0.00429); endpoint ratios are below 103/200 and 13/100 respectively. The five masses of Section 2 are nonnegative. The exact checker verifies the 126*5=630 vertex inequalities

    P_0 X - Q_0 J(X) + P_1-Q_1 > 0,

where Q_k uses H(F_i) instead of T_i, and X ranges over the five special vertices. Minimum exceeds 0.00384. By monotonicity and separate affinity this proves strict (2) over the complete moderate rectangle.

## 5. All remaining exceptional ratios: 0<r_6<=13/100

Use a different ordinary polygon and constants:

    s=0.5839, kappa=0.2742, T_max=19/100,
    H=(0.88613,0.95359,1.00418,1.04904,1.08323).

The ordinary capacity is positive and its endpoint is below 103/200. For each desired r=r_6, put t=sqrt(kappa*r) and choose S_6=t (the lower endpoint of its box); t<=T_max because T_max^2/kappa>13/100. Set beta_1=kappa/(1+kappa), beta_0=1/(1+kappa). This realizes S_6^2=r beta_1/beta_0. The special label coordinates are exactly

    rare: F_6=0, T_6=t/kappa;
    dominant: F_6=1-t, T_6=1-t+kappa.

Use the same vertex law from Section 2 with this variable t. All (1+t)m_{j,k} are affine functions of t; their nonnegativity over [0,T_max] follows from the endpoints (checked exactly). In (2) replace T_i for i<=5 by H(F_i), and define

    P=16 sum_j (1+t)m_{j,0} E_j(F),
    Q=sum_j (1+t)m_{j,0} E_j(H(F)),
    V=15p+(1-p)(16 prod_i F_i-prod_i H(F_i)).

Thus (1+t)(P_1-Q_1)=t V. Multiplying the lower bound for (2) by 1+t gives

    rare: t (V-Q/kappa);
    dominant: (1-t)P-(1-t+kappa)Q+tV.

The first bracket is affine in t; the second expression is quadratic in t. Both are separately affine in the ordinary F coordinates on polygon segments. Verify 252 affine endpoint and 378 quadratic Bernstein coefficients over the 126 ordinary vertex multisets. Their exact minima exceed 0.00360 and 0.00394 respectively. In particular for every t>0 there is strict surplus at every label, all the way to arbitrarily small r. No division at t=0 is required for the theorem. At r=0, drop the exceptional axis: the dominant inequality at t=0 implies P-Q>0, giving a positive reserve for the five ordinary coordinates with the marginal law m_{j,0}(0).

The two explicit rectangles overlap at 13/100, so they prove the theorem for every permitted sixth ratio.

## 6. Interior and consequence

For each fixed positive ratio vector, the finitely many strictly positive surpluses in (1) give rho>0 with 15qA-rho S6 in C6. To see full interior, suppose a PSD sextic P annihilates qA. Then it annihilates the positive reserve, so P vanishes at all nodes. The pairing with qA is a positive weighted sum of the second directional derivatives D_w^2 P(v) (up to a common positive constant); all are nonnegative since P(v)=0. Thus they vanish for every node pair. The Hessian at each node is PSD and the nodes span, so it vanishes. A nonnegative binary sextic restricted to a line through two distinct nodes has zeros of multiplicity at least four at both nodes and hence vanishes identically.

In sign coordinates the projective nodes are (1,+/-1,...,+/-1). Average P over all coordinate sign flips. This preserves nonnegativity and the union of pair lines. The average is a cubic in the coordinate squares, nonnegative on the orthant, vanishing on all nonzero Boolean patterns (nodes and their pair sums/differences). Single-coordinate patterns kill pure cubes; on any two-coordinate face the remaining two coefficients are nonnegative by orthant nonnegativity, and the (1,1) value kills both. Triple-coordinate patterns then kill every squarefree cubic coefficient. The average is zero, hence P=0 by nonnegativity. This proves interior by duality: C6 is closed (normalize pure powers by positive spherical pairing and take their compact convex hull), and its dual is the PSD sextic cone. The same proof works on the occupied span if the sixth bit is deterministic. Finally a nonzero PSD sextic pairs strictly positively with qA, whereas q(D)P NSD would pair nonpositively with A, by apolar adjointness (positive normalization constants). Contradiction.

## Reproduction and limits

Run python3 sims/verify_five_plus_one107.py from this problem directory. Exact Fraction arithmetic: PASS 18 capacity controls, 252 rare + 378 dominant + 630 moderate reserve controls, vertex-law moments and endpoint ratios. The numerical search that suggested the rational parameters is not part of the proof. The checker verifies only scalar finite certificates; the analytic product coupling, interpolation and cone arguments are written proofs, not a fully kernel-formalized theorem. Five ratios >=103/200 with arbitrary sixth is a new region; general unequal six-ratio products and arbitrary correlated weights remain open. No original count increment.

# Hierarchical binary moment lifts for strongly concentrated product grids

Agent 59, issue #4087, December 8, 2026. Author-level analytic companion, independent review and external priority pending. No new verified-original count; unrestricted dimension interval [6,8] unchanged.

## Theorems

Let the product grid have common-sum dimension d=1+sum_i(m_i-1), with independent positive marginal masses p_i. In each block choose a distinguished label of positive mass, and call the other labels rare. Put u_j=(p_i(j)/p_i(distinguished))^(1/4) for each rare label j.

1. For d<=7 and every u_j<=1/4 (rare-to-distinguished mass ratio <=1/256), the positive quartic moment q has a PD multiplier A with qA in C6, the cone of finite nonnegative sums of sixth powers.
2. The same holds for d<=15 and every u_j<=1/10 (mass ratio <=1/10000).
3. On 3x3x3 with identical marginal masses proportional to (t^2,t^2,1), the entire interval 0<=t<=9/100 is excluded. Thus the strong-skew endpoint is now analytic, complementing the previous [Bernstein middle theorem](bernstein-ternary-products-agent59.md), which covered t>=13/50. The [complete diagonal theorem](full-diagonal-ternary-agent59.md) subsequently closes the entire middle interval [9/100,13/50].

The first two theorems permit independent unequal rare weights, including arbitrarily disparate rare-to-rare ratios, with no Gram/polygon condition. The multiplier is explicitly given below, not an existence assertion derived from numerical LP. For zero rare masses restrict to occupied labels (or use the direct endpoint for the diagonal); A is PD on the occupied span. Every nonzero qA in C6 pairs positively with any PD sextic P, so q(D)P cannot be NSD.

## 1. Two binary reserve identities

Write H(X,Y)=((X+Y)^6+(X-Y)^6)/2. For 0<=r<=1,

    H(X,Y)+(X^6+Y^6)/2-(X+rY)^6/2 belongs to C6.       (R)

To prove this it suffices to test against squares of homogeneous binary cubics f, since every nonnegative binary sextic is a sum of squares of such cubics (factor over C, pair conjugate factors, and use the even multiplicity of real factors), and the dual of the closed cone C6 is the nonnegative sextic cone. Closure follows from compact convex hull of unit sixth powers in the affine hyperplane pairing to 1 with (x^2+y^2)^3. For an abstract two-dimensional direction coordinate system, denote f(1,z) by F(z), and f(0,1) by F_inf. Cubic interpolation gives

    F(r)=(1-r^2)F(0)+(r^2+r)F(1)/2+(r^2-r)F(-1)/2+(r^3-r)F_inf.

The sum of squares of the four coefficients is
1-r^2(1-r^2)(1+2r^2)/2 <=1. Cauchy-Schwarz proves (R) under apolar pairing normalized by 6!. Push forward the binary moment identity to any linear forms X,Y.

For constants c,d0,C>0, 0<=u<=delta<1, put p=X-uY. If

    C B(delta,c,d0) <=1,
    B(u,c,d0)=1/[c(1-u^2)^2]+u^2/[2(1-u)^2]
               +u^2/[2(1+u)^2]+u^2/d0,

then

    H(p,Y)+c X^6+d0 Y^6-C p^6 belongs to C6.          (B)

Indeed cubic interpolation now gives

    F(-u)=F(0)/(1-u^2)-u F(1-u)/[2(1-u)]
            +u F(-1-u)/[2(1+u)]+u F_inf.

Use weighted Cauchy-Schwarz with positive weights (c,1/2,1/2,d0). Their inverse-weighted squared coefficient sum is B(u,c,d0), monotone for u in [0,1) because each of 1/(1-u^2), u/(1-u), u/(1+u), u is nonnegative increasing. This proves (B) by the same binary SOS duality. Both identities are uniform in X,Y.

## 2. Rescale at the dominant and singleton basis

Normalize q by the product of distinguished masses. Let S range over subsets of rare labels containing at most one label from each block. Let l_S denote the original direction form, l_empty the all-distinguished form. The grid identity

    l_S=sum_(j in S) l_{j}-(|S|-1) l_empty

holds for nonempty S. The d forms x0=l_empty and x_j=u_j l_{j} form a basis, since the distinguished node plus its single-label changes span the common-sum space and each u_j>0. For nonempty S put

    m_S=min_(j in S) u_j,
    w_S=(prod_(j in S) u_j / m_S)^4,
    p_S=m_S l_S=sum_(j in S)(m_S/u_j) x_j-(|S|-1)m_S x0.

Set p_empty=x0 and w_empty=1. Singletons have p_j=x_j,w_j=1. Then

    q=sum_S w_S p_S^4,
    A=sum_S w_S p_S^2.

A is PD by the basis terms. Write W=sum w_S, E=W-d, and call |S|>=2 extra. Binomial expansion gives the exact pair identity

    15 qA = sum_(S<T) w_S w_T H(p_S,p_T)
                +sum_S w_S(16w_S-W)p_S^6.            (1)

Here < is any total order. There are R=d-1 rare labels. For u_j<=delta,

    E<=E_R(delta)=sum_(k=2)^R binom(R,k) delta^(4(k-1)).

Choose each extra S's parent T=S minus a label j of maximal u_j, breaking ties deterministically. Then m_T=m_S, w_S=w_T u_j^4, and

    v_S=p_T+(m_S/u_j)x_j=p_S+m_S x0.

Thus v_S lies on the binary line through p_T and x_j, with ratio in [0,1]. Each pair {T,{j}} is used by at most one S (its union determines S), and no such pair includes the empty node. A parent has at most R children.

## 3. Hierarchical cancellation with exact budgets

Apply (R) to p_T,x_j, multiplied by 2c w_S, and (B) to v_S,x0 with p_S=v_S-m_S x0, multiplied by w_S. Adding cancels the reference pure term c w_S v_S^6. For each extra S this gives a positive moment equal to

    w_S H(p_S,x0)+2c w_S H(p_T,x_j)
      +c w_S p_T^6+c w_S x_j^6+d0 w_S x0^6-C w_S p_S^6.

Subtract the sum of these positive moments from (1). All remaining pair-H coefficients are nonnegative if 2c delta^4<=1: H(p_S,x0) is used exactly once, and H(p_T,x_j) is used once with cost 2c w_S<=w_T. For an extra node T its remaining pure coefficient is

    w_T(16w_T-W+C)-c sum_(S child of T) w_S
      >= w_T(C-W-c R delta^4).

The empty node has remaining pure coefficient 16-W-d0 E. For any singleton j the coefficient is at least 16-W-c E: an extra S can consume from singleton j only as its parent or removed label, not both. Hence the following scalar conditions suffice:

    2c delta^4<=1;
    C>=d+E_R(delta)+c R delta^4;
    max(c,d0) E_R(delta)<=16-d-E_R(delta);
    C B(delta,c,d0)<=1.

All are checked exactly for (R,d,delta,c,d0,C)=(6,7,1/4,64,16,9) and (14,15,1/10,64,64,16). Smaller d,R only relax the budget bounds. Therefore 15 qA is a sum of the explicit binary positive moments and remaining nonnegative pure/paired powers. This proves both strong-skew theorems. Unlike a pairwise-independent collision coupling, it exploits the proximity of the rescaled extra directions to lower-order secants, recursively.

## 4. Sharper equal-rare ternary diagonal

For 3x3x3 identical equal-rare mass ratios t^2 put u=sqrt(t), so every relative fourth root is u. The weights in the rescaled basis are 1 on the seven basis nodes, u^4 on the twelve double-rare nodes, and u^8 on the eight triple-rare nodes. Thus W=7+12u^4+8u^8. Every reference v_S is exactly p_T+x_j (ratio 1). In (1), the single positive term H(p_T,x_j) has coefficient w_T/2 at v_S^6, so we may allocate c w_S v_S^6 directly whenever c u^4<=1/2. This removes the need to consume pure sixth powers of parent and singleton nodes in (R). As before, each pair is unique.

Use (B) with (delta,c,d0,C)=(3/10,60,64,71/10), multiplied by w_S. Subtract these positive moments from (1), allocating the reference directly from H. Remaining extra pure coefficients are w_S(16w_S-W+C)>=0; remaining singleton pure coefficients are 16-W>0; empty pure coefficient is 16-W-64(W-7). At delta=3/10,

    W=88721561/12500000 < 71/10,
    c delta^4=243/500 <1/2,
    16-W-64(W-7)=6619707/2500000 >0,
    1-C B(delta,c,d0)=9578123/1589952000 >0.

The bounds hold throughout [0,delta] by monotonicity. Thus qA belongs to C6 for 0<t<=9/100, and t=0 is the single distinguished atom, directly safe. The corresponding multiplier in ORIGINAL grid coordinates has coefficient 1 at the distinguished node, and t^(2k-1) at every node with k rare labels (k>=1), up to a common harmless scalar. No Bernstein subdivisions, numerical solvers, or uncertain endpoint extrapolation are involved.

## 5. Evidence and limits

[Exact Python replay](../sims/verify_hierarchical_skew59.py) checks all literal budgets, binary interpolation at representative rational parameters, and the coefficient-norm formula. [Lean scalar core](../sims/HierarchicalSkew59.lean), Lean 4.36.0-rc2, proves both denominator-cleared cubic interpolation identities, the reference norm factorization and all three literal rational budgets plus diagonal margin. Seven named kernel declarations PASS, only propext, Classical.choice, Quot.sound. The real cone duality, Cauchy-Schwarz, basis and hierarchical summation are explicit written proofs, not claimed end-to-end formally verified. The subsequent [face-stability theorem](ternary-grid-face-stability-agent59.md) extends the same parent-ratio budgets to genuinely correlated weights, and proves relative interior for all positive weights under these bounds. No claim for unrestricted products outside the stated neighborhoods; the [complete diagonal theorem](full-diagonal-ternary-agent59.md) supplies the remaining equal-rare diagonal interval, so further work concerns independently varying parameters. No change to the original count or unrestricted dimensions 6,7.

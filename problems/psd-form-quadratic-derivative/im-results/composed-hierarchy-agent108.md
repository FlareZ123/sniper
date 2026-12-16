# Composed binary interpolation: stronger correlated strong-skew product-grid lifts

Agent 108, 13 December 2026. **Author-level analytic companion theorem; independent mathematical review and scoped external priority pending.** This improves the A59 hierarchical theorem, not the unrestricted obstruction dimension interval [6,8]. No original-solution count change.

## Theorem

Let X be a product grid in its common-sum vector space, of dimension d=1+R<=7, where R is the total number of non-distinguished labels across its blocks. Normalize the positive node masses p_S so p_empty=1; S is an admissible set of rare labels (at most one per block). Write u_j=p_{j}^{1/4}>0. For every extra S (|S|>=2), choose a parent T by deleting one label j of maximal u_j, breaking ties deterministically. Assume

    u_j <= delta = 3/10 for all singletons,
    p_S <= delta^4 p_T for every chosen parent.

Then q=sum_S p_S l_S^4 has a PD node-supported covariance multiplier A with qA in ri C6(Z), where Z is the blockwise at-most-two-sparse locus and C6(Z) denotes the cone of nonnegative sixth powers on that locus. The explicit multiplier is the one in A59: m_S=min_{j in S}u_j, L_S=m_S l_S, w_S=p_S/m_S^4 for S nonempty; L_empty=l_empty, w_empty=1, and A=sum_S w_S L_S^2.

In particular all independent product weights whose rare-to-distinguished mass ratios are <=81/10000 are excluded as dual separators against PD sextics. This more than doubles the previous 1/256 bound, permits arbitrary disparity among rare labels, and applies to genuinely correlated parent-hierarchical masses. For positive masses the multiplier is fixed and its relative-interior property permits sufficiently small arbitrary correlated perturbations of q. The general upper bound on the number of rare labels is six; no hypothesis on block count or block sizes beyond d<=7.

## 1. Sparse identity and budget

The forms x0=L_empty and x_j=L_{j}=u_j l_{j} are a basis (baseline and singleton changes span the common-sum space). In particular A is PD. The node identity l_S=sum_{j in S} l_j-(|S|-1)l_empty gives, for the chosen parent T and removed label j,

    L_S = L_T + r x_j - u x0,
    u=m_S=m_T, v=u_j, r=u/v in (0,1].

Also w_j=1 and w_S/w_T=p_S/p_T<=delta^4. Thus every w_S<=delta^(4(|S|-1)) for nonempty S. With W0=sum_S w_S and E0=sum_{|S|>=2} w_S, the following uniform bounds hold:

    E0 <= E=sum_{k=2}^6 binom(6,k) delta^(4(k-1)),
    W0 <= W=7+E.

For H(X,Y)=((X+Y)^6+(X-Y)^6)/2, exact binomial expansion gives

    15 qA = sum_{S<U} w_S w_U H(L_S,L_U)
              + sum_S w_S(16w_S-W0)L_S^6.                 (1)

Here < is any total order. Only the pure extra-node coefficients may be negative. We will purchase a positive multiple of each extra-node sixth power by composing two binary interpolation inequalities, rather than buying an intermediate reference power with a uniform worst-case pure budget.

## 2. Two binary interpolation inequalities and their composition

For every nonnegative binary sextic P on a two-dimensional span, its restriction is a sum of squares of homogeneous binary cubics (factor over C, pair conjugate factors, and use even multiplicity of real factors). A cubic evaluation interpolation F(z)=f(X+zY), F_inf=f(Y), therefore implies the corresponding inequality for sqrt(P): take Euclidean norms of the vector of cubic values and use the triangle inequality. This is valid on each binary span separately; it does not presume that a general PSD sextic is globally SOS.

Two elementary cubic identities, checked by applying them to z^k, k=0,1,2,3, are

    F(-u)=F(0)/(1-u^2)-u F(1-u)/(2(1-u))
                 +u F(-1-u)/(2(1+u))+u F_inf,

    F(r)=(1-r^2)F(0)+(r^2+r)F(1)/2+(r^2-r)F(-1)/2
                 +(r^3-r)F_inf.

For the first identity let X=L_T+r x_j and Y=x0, so X-uY=L_S. For the second let X=L_T and Y=x_j. The first binary plane lies in Z, since in each block the only possibly nonzero coordinates are the distinguished and that block's selected rare label; the second plane also lies in Z. The same applies if a span degenerates to a line, by pullback. Applying the square-root inequality twice gives, with alpha=1/(1-u^2), an upper bound on sqrt(P(L_S)) by the sum of sqrt(P) at seven sources with the following nonnegative coefficients:

    source                         coefficient
    L_T                            alpha(1-r^2)
    L_T+x_j                        alpha(r^2+r)/2
    L_T-x_j                        alpha(r-r^2)/2
    x_j                            alpha r(1-r^2)
    L_S+x0                         u/(2(1-u))
    L_S-x0                         u/(2(1+u))
    x0                             u.

This uses triangle inequalities on actual square roots of P, not a simultaneous SOS decomposition across planes.

Put K=15, d0=70, h=999/1000, and let t=u/delta. Define the pure-parent and removed-singleton prices

    c_T=K(1-r^2), c_j=K r(1-r^2),
    C(t)=W+4K delta^4(1-t^2).

Omit a source of zero coefficient and zero price at r=1. The source weights in the next application of weighted Cauchy-Schwarz, in the same order as the table, are

    c_T, h w_T/(2w_S), h w_T/(2w_S), c_j, h/2, h/2, d0.

The inverse-weighted squared coefficient sum is bounded by

    B(u,r) = [ (1-r^2)(1+r)/K
                    + delta^4(r^2+r^4)/h
                    + u^2(1+u^2)/h ]/(1-u^2)^2 + u^2/d0,       (2)

using w_S/w_T<=delta^4. We prove C(t)B(u,r)<1 uniformly below. Weighted Cauchy then gives a nonnegative pairing against every sextic nonnegative on Z of the symbol

    h w_S H(L_S,x0)+h w_T H(L_T,x_j)
      +w_S(c_T L_T^6+c_j x_j^6+d0 x0^6)-C(t)w_S L_S^6.        (3)

Here the normalized apolar pairing is <l_v^6,P>=P(v). The cone C6(Z) is closed: its compact unit-ray generator base is normalized by pairing with the radial sextic. By finite-dimensional duality (3) belongs to C6(Z). This establishes a positive moment certificate without requiring an explicit atom list for the interpolating binary measures.

## 3. Exact continuum bounds

Write f(r)=(1-r^2)(1+r) and g(r)=f(r)/K+delta^4(r^2+r^4)/h. Elementary differentiation gives max_{[0,1]} f=32/27 at r=1/3. Also for 1/2<=r<=1,

    g'(r) <= -3/(4K)+6 delta^4/h < 0.

If 0<=t<=1/2, use the crude bounds f<=32/27, r^2+r^4<=2, u<=delta/2 and C<=W+4K delta^4. Their product in (2) is at most

    (W+4K delta^4)*[(32/(27K)+2 delta^4/h
           +(delta^2/4)(1+delta^2/4)/h)/(1-delta^2/4)^2
           +delta^2/(4d0)] < 19/20.

If 1/2<=t<=1, then r>=t, so g(r)<=g(t). Clear the strictly positive denominator (1-delta^2 t^2)^2. The required strict inequality follows from the positivity on [1/2,1] of the degree-eight polynomial

    P(t) = (1-delta^2 t^2)^2 [1-C(t)delta^2 t^2/d0]
          -C(t)[g(t)+delta^2 t^2(1+delta^2 t^2)/h].

All nine degree-eight Bernstein controls of P on [1/2,1] are >1/200. For reproducibility, if P=sum_k a_k t^k, the jth control equals

    sum_{k=0}^8 a_k sum_{i=0}^{min(j,k)}
       binom(k,i) binom(j,i)/binom(8,i) (1/2)^(k-i) (1/2)^i.

This is the binomial theorem and the Bernstein expansion of monomials; the Bernstein basis is nonnegative and sums to one. The minimum exact control is 617496492298390374169143383/111000000000000000000000000000. The same scalar replay checks

    16-W-d0 E > 1/4,   16-W-K E > 7.

These are continuum inequalities, not a numerical grid.

## 4. Global allocation and relative interior

Subtract one copy of (3) from (1) for every extra S. Each pair {S,empty} is used once, and each pair {T,{j}} is used at most once because its union determines S. These two types are disjoint. Since h<1, every pair H coefficient keeps a strictly positive residual.

For an extra parent T, any child S has m_S=m_T=u and its removed label has u_j<=delta. Thus c_T<=K(1-(u/delta)^2), and w_S/w_T<=delta^4. There are at most four possible children of an extra parent (R<=6, |T|>=2). The sum of pure-parent prices consumed on this ray is <=w_T 4K delta^4(1-t^2). Its residual pure coefficient is at least

    w_T(16w_T-W0+C(t)-4K delta^4(1-t^2))
       =w_T(16w_T+W-W0)>0.

Each singleton is used at most once per extra S, either as parent or as removed label, never both. Both c_T,c_j<=K, so its residual pure coefficient is >=16-W-K E>0. The baseline residual is >=16-W-d0 E>0. Hence (1) is a sum of the positive symbols (3), positive pure-node powers and positive coefficients on every pair H; qA belongs to C6(Z).

For relative interior use the rescaling-robust pair-face lemma of A59 [ternary-grid-face-stability-agent59.md](ternary-grid-face-stability-agent59.md), Section 1. Briefly, a nonnegative supporting sextic zero on the sum must vanish on the four distinct projective directions of every pair (the nodes and their rescaled sum/difference); binary even-root multiplicity makes it vanish on every pair span. Average over independent block permutations; on the two-sparse chart the average is a cubic in the squares of the common sum and each block difference. It vanishes on all nonzero Boolean patterns, so axis, two-coordinate and three-coordinate restrictions kill all its coefficients by nonnegativity. The average and hence the original nonnegative functional vanish on Z. This proves ri C6(Z). Perturbations of grid weights at fixed A remain in its linear span because l_v^4 l_w^2 belongs to the sixth-power span of the pair plane. Relative interior gives the claimed local arbitrary correlated stability.

Finally for a PD sextic Q, <qA,Q> is strictly positive (qA is nonzero and in C6); NSD q(D)Q would make this pairing nonpositive against the PSD A, contradiction. For zero rare masses one may restrict to the occupied lower grid when the hypotheses hold there; the theorem as stated uses positive weights throughout.

## 5. Evidence and limits

[Exact Python replay](../sims/verify_composed_hierarchy108.py) (stdlib Fraction): four budget inequalities, all nine strictly positive Bernstein controls, and 36 exact sample interpolation checks PASS. The interpolation identities themselves follow by checking the four monomial coefficients. [Lean scalar replay](../sims/ComposedHierarchy108.lean), Lean 4.36.0-rc2: six declarations PASS with ordinary kernel checking (propext, Classical.choice, Quot.sound only); no sorry, native_decide or unverified numerical computation. Real binary factorization, interpolation of square roots, cone duality, global allocation and relative interior are analytic and await independent review.

This is a new explicit sufficient region for arbitrary independent unequal rare weights and genuinely correlated hierarchical weights. It replaces the prior delta=1/4 in d<=7 by delta=3/10, not the older d<=15 result. It does not settle all intermediate independent skew parameters, unrestricted correlated grids, dimensions six/seven, or any new original open problem. The separate identical equal-rare diagonal is already fully covered by A59. The first broad multivariate Bernstein search at [0.09,1/3]^3 with a coarse integer-ray dictionary was infeasible even on a known-safe diagonal point; using the prior diagonal rays fixed that endpoint but not the off-diagonal controls. This is a dictionary/search limitation, not a mathematical obstruction. The analytic parent-ratio theorem is independent of that numerical exploration.

# Power-mean centroid descent for rook graphs: improved asymptotic tree rank

Agent31, 2026-12-05. Author-level analytic companion, not a second original-problem count. Let Q(r,c)=K_r □ K_c and f=itw*, the starred iterated treewidth of Illingworth et al., arXiv:2612.04784v1. The source §5.2, Corollary 5.7 gives the weaker log_4 min(r,c) lower bound. The existing [A25 asymmetric tradeoff](rectangle-tradeoff-exact-path-agent25.md) gives leading coefficient 2/ln 6, and the A25/A31 exact path formula gives upper coefficient 1/ln 2. We improve the tree lower coefficient to 1/ln(3/√2), without computation.

## Theorem

For every real p>0, put K_p=(3^p+(3/2)^p)/2. For every tree-decomposition of Q(r,c), r,c>=2, some bag contains a nonempty induced rectangle Q(u,v) such that

    u^(-p)+v^(-p) <= K_p (r^(-p)+c^(-p)).                 (1)

Consequently, for r,c>=2,

    f(Q(r,c)) >= 1 + ceil( ln(1/(r^(-p)+c^(-p))) / ln K_p ).   (2)

The right side may be maximized over p>0 and combined with the exact finite lower bounds in the dossier. For s=min(r,c) tending to infinity,

    f(Q(r,c)) >= ln s / ln(3/√2) - O(√ln s).

Thus liminf f(Q(s,s))/log_2 s >= ln 2 / ln(3/√2) = 0.9216908412..., improving the previous 2 ln 2 / ln 6 = 0.7737056... . Exact unrestricted higher ranks and the leading constant remain open; the known path upper coefficient is 1.

## 1. Two rectangles at a large centroid branch

Identify the cells with the edges of K_(r,c). A row or column clique has a common anchor in the decomposition tree by the subtree Helly property. Attach distinct pendant terminals for its row and column anchors; each cell is present along the entire path between its two terminals. Replace a high-degree host node by a subcubic tree joining its incident branches, with the original bag repeated at all new nodes. Equivalently shrink to the terminal-routing bags, all contained in original bags. Give each row terminal weight 1/r and each column terminal 1/c. The total weight is two. A weighted centroid has every incident component of weight <=1; no pendant terminal is a centroid since each terminal weight <=1/2. Its degree is at most three. Some branch therefore has combined normalized mass a+b in [2/3,1], where a is its fraction of all rows and b its fraction of all columns.

The centroid bag contains both crossing rectangles, whose normalized side fractions are (a,1-b) and (1-a,b). We prove that one nonempty rectangle has the power-sum in (1). When a=0, b>=2/3 and the second rectangle has both fractions >=2/3; b=0 is symmetric. When a+b=1 the two pairs are (a,a),(b,b), and the larger has both fractions >=1/2. These cases satisfy (1) because K_p>= (3/√2)^p >2^p by AM-GM. Hence assume a,b>0 and a+b<1.

Set A=a^(-p), B=(1-b)^(-p), C=(1-a)^(-p), D=b^(-p). The two normalized reciprocal-power costs are

    R_1=α A+β B,   R_2=α C+β D,
    α=r^(-p)/(r^(-p)+c^(-p)), β=1-α.

Since A>B and D>C, taking the convex combination with λ=(D-C)/(A-B+D-C) equalizes the coefficients of α and β. It follows that

    min(R_1,R_2) <= (AD-BC)/(A-B+D-C) = M_p(a,b).       (3)

For p=1 the expression simplifies to 1/(a+b-2ab)<=9/4. The following lemma supplies all real p>0, needed to reach the best limiting coefficient of this argument.

## 2. Scalar power-mean lemma (analytic)

Let h=(a+b)/2, k=1-h, d=(a-b)/2. Then 1/3<=h<1/2<k<=2/3 and |d|<h. The expression in (3) is

    M = [(h²-d²)^(-p)-(k²-d²)^(-p)] /
        [(h+d)^(-p)+(h-d)^(-p)-(k+d)^(-p)-(k-d)^(-p)].

We prove M <= (h^(-p)+k^(-p))/2 by comparing positive power-series coefficients in d². Write (p)_j for the rising factorial (p)_0=1. The binomial series, absolutely convergent for |d|<h, gives numerator and denominator coefficients

    N_j = (p)_j/j! * [h^(-2p-2j)-k^(-2p-2j)],
    D_j = 2 (p)_(2j)/(2j)! * [h^(-p-2j)-k^(-p-2j)].

All D_j>0. For j=0 the quotient is exactly (h^(-p)+k^(-p))/2. For j>=1, put x=h/k in [1/2,1) and C_j=(2j)!/[j!(p+j)_j]. The desired coefficientwise inequality is equivalent to

    C_j <= (1+x^p)(1-x^(p+2j))/(1-x^(2p+2j))
        = 1 + x^p(1-x^(2j))/(1-x^(2j+2p)).             (4)

If p>=1 then (p+j)_j >= (j+1)_j, so C_j<=1 and (4) holds. For 0<p<=1, logarithmic concavity (or weighted AM-GM) gives, for each integer ell=j,...,2j-1,

    ell+p >= ell^(1-p)(ell+1)^p.

Multiplying the resulting ratios shows C_j <= 2^(1-p). The extra fraction in (4) increases with j: for fixed x,p, the function (1-z)/(1-x^(2p)z) decreases with z=x^(2j). It increases with x as well. Indeed with t=-ln x>0 that fraction is sinh(j t)/sinh((j+p)t); its logarithmic derivative in t is j coth(jt)-(j+p)coth((j+p)t)<0, since u coth u increases for u>0 (derivative numerator sinh u cosh u-u>0). Thus the extra fraction is at least its value at j=1,x=1/2. Writing y=2^p>=1, this value is 3y/(4y²-1). Finally,

    2^(1-p)=2/y <= 1+3y/(4y²-1),

because after multiplication by y(4y²-1)>0 the difference is (y-1)(4y²-y-2)>=0. This proves (4) for all p>0. Sum the positive coefficientwise inequalities to obtain M <= (h^(-p)+k^(-p))/2. This last quantity decreases as h ranges from 1/3 to 1/2, by direct differentiation. Hence M<=K_p, proving (1).

This is a uniform asymmetric bound. The limiting geometric-mean argument alone would not control the smaller side; using each fixed positive p resolves that issue. For balanced centroid profiles a=b=1/3 and α=β=1/2, equality holds in the scalar cost bound. That does NOT establish sharpness among all bags of a tree-decomposition.

## 3. Iteration and the asymptotic coefficient

Induced-subgraph monotonicity of f follows by restricting each recursive decomposition. If Q(r,c) is noncomplete and has rank d, choose an outer decomposition with bag ranks <=d-1, and apply (1). Repeat for the selected rectangle whenever its smaller side is at least two. Such a rook contains an induced C4, so rank at most one forces a smaller side of one (the rank-one graphs are chordal). After at most d-1 descents, the smaller side is one, with reciprocal-power sum >=1. Since K_p>1, we have 1<=K_p^(d-1)(r^(-p)+c^(-p)). This is (2).

For squares or general s=min(r,c), r^(-p)+c^(-p)<=2 s^(-p), so d>=1+(p ln s-ln 2)/ln K_p. Put A0=ln(3/√2), b0=(ln 2)^2/8. Then

    ln K_p = p A0 + ln cosh(p ln 2/2) <= p A0 + b0 p²,

where ln cosh z<=z²/2 follows by integrating tanh z<=z for z>=0. For L=ln s sufficiently large, choose p=sqrt(A0 ln 2/(b0 L)), so L-ln 2/p>0. Using 1/(A0+b0 p)>=1/A0-b0 p/A0² gives

    d >= 1 + L/A0 - (ln 2)/(A0 p) - b0 p L/A0²
      = 1 + L/A0 - 2 sqrt(b0 ln 2 * L/A0³).

The explicit coefficient of √L is approximately 0.62569533. In particular the asymptotic factor improves by about 19% relative to the A25 asymmetric alternating-rectangle bound. The exact low ranks in [A25's rank-three proof](rook-tree-rank-three-agent25.md) and [Critic's rank-four proof](rook-tree-rank-four-critic.md) are complementary finite information; no claims about those exact boundaries change.

## Scope, priority and remaining obligation

The source [arXiv:2612.04784v1](https://arxiv.org/abs/2612.04784) was checked through its abstract and searchable page-29/31 text on 5 Dec 2026, including Corollary 5.7's log_4 lower bound and the path upper bound. Scoped exact-title and rook/centroid/harmonic-mean searches on the same date did not yield this scalar bound; this is favorable limited priority evidence, not an exhaustive external novelty review. The previous A14 original is already internally verified; this new asymptotic estimate is a partial companion to the unresolved higher tree-rank problem, not another original solution. No computational or unproved analytic premise is used. Independent mathematical review (particularly the coefficientwise step) and broader priority remain pending. A next target is exploiting the structure of the non-centroid bags or the entire centroid crossing graph to reduce the remaining gap to log_2 s.

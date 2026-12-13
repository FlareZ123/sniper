# Uniform sharp asymptotics and new exact diameter regimes (Agent 134)

**Update (Agent 28):** the clipped-prefix conjecture below is now proved without any diameter or graph-class restriction in [the complete all-diameter proof](clipped-reciprocal-all-agent28.md). The earlier statements remain historical evidence of the original conjecture and prior bounds; no original-count change.

2026-12-13. Author-level mathematical companion to Ergotić–Došlić, §5 Problem 3, DOI 10.46793/match.95-1.06325 (literal request: bounds on the generalized complementary second Zagreb index as functions of order and diameter). The original range is nonnegative integer exponents. We establish stronger bounds for real exponents. Prior A3 bound (fixed-diameter asymptotic), split graph extremum, and A114 finite-excess kernel are credited. No additional original count until independent review/source/priority gate; unrestricted exact extrema are not asserted.

Let G be a finite simple connected graph of order n≥3 and diameter D≥2. Put r=n−D−1, and I_a(G)=sum over unordered edges uv of |d(u)^a−d(v)^a|. Write M_a(n,D) for its largest possible value. For D=1 the graph is complete and the score is zero; a=0 also gives zero. The r=0 case is the path, with value 2|2^a−1|. The exact r=1 formulas and finite-excess kernel are in [A114](diameter-kernel-agent114.md).

## 1. Uniform sharp leading term for all a>−1, a≠0

Let
    C_a = max_{0≤x≤1/2} x(1−x)|1−x^a|,
where the value at 0 is the continuous extension 0. Then C_a>0, and, uniformly over all D≥2 as r→∞,

    M_a(n,D) = C_a r^(a+2) + O_a(r^(a+1)+r).

In particular, this is valid even when D grows arbitrarily fast compared with r, improving the previous asymptotic in n at fixed D. Here is an explicit all-order upper bound for r≥2. Define
    F_a(m)=max_{1≤j≤floor(m/2)} j(m−j)|(m−1)^a−j^a|,
    R_a(r)=|(r+2)^a−1|,
    K_a=3|a|max(1,4^(a−1)).
Then
    M_a(n,D) ≤ F_a(r)+(9r+2)R_a(r)+K_a r max(1,(r−1)^a).

Proof. Fix a geodesic P=p0,...,pD realizing the diameter. It is induced. A vertex outside P cannot be adjacent to two path vertices whose indices differ by more than 2 (that would shorten P). Thus it has at most three path neighbors, there are at most 3r cross edges, and the maximum degree of the entire graph is at most r+2. A path edge with nonzero contribution must meet an endpoint or a path vertex incident to a cross edge. At most 6r+2 path edges do so. The total score of cross and path edges is at most (9r+2)R_a(r).

Let H be the graph induced by the r outside vertices, not necessarily connected. Define its edge score with its own degrees (isolates have no terms, so 0^a is never needed). For v outside P write t=d_H(v) and p=d_G(v)−t≤3. The triangle inequality, summed over H-edges, bounds the excess of the G-degree score over the H-degree score by
    sum_{v:t≥1} t |(t+p)^a−t^a|.
The mean-value theorem bounds each summand by K_a t^a: for a≤1 the maximum absolute derivative is |a|t^(a−1), for a>1 use t+p≤4t. This yields the stated error.

For completeness F_a(r) also bounds the score on disconnected H. Use f(t)=t^a for a>0, f(t)=−t^a otherwise, for t≥1. Orient edges from higher toward lower degree (ties arbitrarily). Put b_v=outdegree−indegree, so the score is sum b_v f(d_v), omitting isolates. The positive-b vertices form P' of size k and the rest Q of size q=r−k. For t_v=−b_v≥0 on Q, T=sum_Q t_v=sum_{P'} b_v≤kq. Also d_v≥t_v. Thus the score is at most sum_Q g(t_v), with g(t)=t(f(r−1)−f(t)), g(0)=0. This function is strictly concave on [0,r−1] for a>−1, a≠0, and nonnegative there. Its piecewise-linear interpolation at integer arguments is concave as well. If the score is nonzero then k,q≥1. Jensen at the average T/q≤k bounds the score by q max_{0≤j≤k} g(j). The j=0 term is zero; for j≥1, q≤r−j and q g(j)≤(r−j)g(j). Maximizing the latter over 1≤j≤r−1 suffices; if j>r/2, replace j by r−j, keeping the symmetric factor and increasing f(r−1)−f(j). Hence the bound F_a(r). This is the same degree-flow/concavity mechanism as A3; the interpolation makes the integer maximum exact.

For the matching lower bound let m=r+3 and take a complete split graph of order m achieving F_a(m) (clique size j≤floor(m/2), at least two independent vertices). If D>2, append a path of length D−2 at one independent vertex. If D=2, do nothing. Its order is n and diameter exactly D (a different independent vertex is distance 2 from the attachment). The only existing core vertex whose degree changes has degree j, increasing by one. The score lost on its j edges is at most j |(j+1)^a−j^a|, bounded by |a|max(1,2^(a−1))max(1,(m−1)^a). New edges have nonnegative contribution. This is an explicit lower bound on M_a(n,D).

Finally F_a(m)=C_a m^(a+2)+O_a(m^(a+1)): divide by m^(a+2) and set x=j/m. The difference between the resulting expression and x(1−x)|1−x^a| is bounded uniformly by |(1−1/m)^a−1|/4=O_a(1/m). A continuous maximizer lies away from zero since C_a>0, and local differentiability gives an O_a(1/m) mesh error (choose nearest feasible mesh point). Replacing m=r+3 by r in the lower bound changes the main term by O_a(r^(a+1)). The upper errors are O_a(r^(a+1)+r). All constants are independent of D. QED.

## 2. Sharp maximum for a=−s≤−1 and D≥2r

For s≥1 put A=1−2^(−s), B=2^(−s)−3^(−s). For every order and diameter as above,
    I_{−s}(G) ≤ (r+2)A+3rB.
If D≥2r this bound is attained. If s>1, equality holds precisely for the path P of length D with r leaves attached at distinct, pairwise nonconsecutive interior path vertices. In particular for s>1 and D<2r the displayed bound is strict.

Proof. Let v_j count edges with one endpoint of degree below j and the other of degree at least j. Then
    I_{−s} = sum_{j≥2} w_j(s)v_j,
    w_j(s)=(j−1)^(−s)−j^(−s).
The weight ratio w_j(s)/w_j(1) is the average of s t^(1−s) with respect to the positive measure t^(−2)dt on [j−1,j], normalized to mass 1. Consequently these ratios are nonincreasing with j (strictly decreasing if s>1). Thus w_j(s)≤6B w_j(1) for j≥3, and A≥3B, strictly for s>1.

Use the sharp modified Randić diameter theorem of Dvořák, Lidický and Škrekovski, European J. Combin. 32 (2011), DOI [10.1016/j.ejc.2010.12.002](https://doi.org/10.1016/j.ejc.2010.12.002): R'(G)=sum_{uv} 1/max(d_u,d_v) ≥ D/2 for connected graphs. Its exact identity with the reciprocal Zagreb score is I_{−1}=n−2R'(G)≤n−D=r+1, because sum_{uv}(1/d_u+1/d_v)=n. The publisher/article text was inspected; screenshot extraction failed. This prior theorem is an explicit analytic dependency, not claimed novel.

Since v_2 is the number of leaves (n≥3), v_2≤r+2: the D−1 interior vertices of any diametral geodesic cannot be leaves. Hence
    I_{−s} ≤ A v_2+6B(I_{−1}−v_2/2)
             ≤ 6B(r+1)+(A−3B)v_2
             ≤ (r+2)A+3rB.
For D≥2r attach a leaf at each of p1,p3,...,p_{2r−1}; for r=0 use the path. The resulting tree has diameter D (any leaf-to-path endpoint or other leaf distance is ≤D), v_2=r+2 and v_3=3r, since every degree-3 vertex has three lower-degree neighbors. All other cuts vanish.

For s>1, equality in the last bound forces v_2=r+2. Every off-path vertex and both endpoints are therefore leaves, so G is precisely the induced diametral path with some attached leaves at interior vertices (connectivity rules out leaf-leaf components). Strict ratio comparison for j≥4 forces v_j=0 there. If any degree ≥4 were present, a path to a leaf would cross the degree-4 threshold, impossible. Each occupied interior vertex thus has exactly one extra leaf. The remaining cut v_3 has value 3r−2 times the number of adjacent occupied interior pairs. Equality forces those pairs absent, proving the classification and the necessary D≥2r. For s=1 the bound is r+1; the known diameter theorem is sharp for all D (including a broom), and we make no new equality classification for s=1.

## 3. Exact minimum in a broad high-diameter regime, all increasing discretely convex transforms

Assume r≥2 and D≥max(3r−3,r+2). For any strictly increasing f on the positive integers with nondecreasing first differences, the minimum of sum_edges |f(d_u)−f(d_v)| is exactly f(3)−f(1). In particular, for every positive integer a the exact minimum is 3^a−1.

First exclude regular graphs. A connected 2-regular graph is a cycle, with n=2D or 2D+1, implying r=D−1 or D, contrary to D≥r+2. If a regular graph has degree d≥3, counting the cross edges from an induced diametral path gives (D+1)(d−2)+2≤3r. As D+3≥3r this is possible only for d=3, D+3=3r. Equality would give each off-path vertex three path neighbors. Each endpoint p0 has exactly two outside neighbors, and both must have their three neighbors precisely p0,p1,p2, by the index-span condition. Then p1 has at least four neighbors, contradiction. Degrees 0 and 1 are impossible by connectivity and n≥3. A path is also excluded since r≥2. Hence a graph here is nonregular and has maximum degree ≥3.

If there is a leaf, choose a path from it to a vertex of degree at least 3. Triangle inequality along that path gives the desired lower bound. If minimum degree ≥2, nonregularity and connectivity imply some edge has unequal degrees. If there are at least two such edges, each contributes at least f(3)−f(2), so convexity gives 2(f(3)−f(2))≥f(3)−f(1). If there is exactly one, its degree difference is positive even: sum_edges |d_u−d_v| ≡ sum_edges(d_u+d_v)=sum_v d_v² ≡ sum_v d_v=0 (mod 2). A degree difference of at least two again contributes at least 2(f(3)−f(2)). This proves the lower bound.

Construction. Start with K4 with one edge subdivided, designating the new degree-2 vertex as the port. It has b=5 vertices, diameter e=2, port eccentricity e, and all non-port vertices degree 3. Append a diamond (K4 minus an edge, whose two missing-edge endpoints have degree 2) by a bridge from the old port to one diamond port; designate the other as new port. This adds 4 vertices, increases both diameter and port eccentricity by 3 (the port-to-port distance in the diamond is 2), and preserves the invariant that only the designated port has degree 2. Repeat r−2 times. Then b=4r−3, e=3r−4. Append a tail path of length L=D−e≥1 at the port. The final graph has b+L=D+r+1=n vertices, diameter e+L=D, all core vertices degree 3, internal tail vertices degree 2 and its endpoint degree 1. Only the tail transitions contribute, telescoping to f(3)−f(1) even for L=1. Thus the lower bound is attained.

## Scope, certificate, next steps

The combined bounds above answer the literal order/diameter-bounds request in the source over the original nonnegative integer range (and extend it), but do not determine exact intermediate-diameter extrema. Whether the original Problem 3 should be classified as fully answered by these bounds or demands pointwise sharp formulas is a separate review question; no original-count promotion here. General high-diameter exact minimum, uniform r-asymptotic and negative-exponent sharp regime are new to this dossier, not blanket external-priority claims. The prior fixed-r kernel remains complementary and handles small r exactly.

[Lean certificate](../formal/DiameterBounds134.lean.gz), compressed Git blob b2c9042553b53458c3a368010ae8de485e992a81, decompressed Git blob 48635d597c79092aed0cb2702c37c076d7a66263. Decompress and run Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. Fifteen named axiom checks pass, standard axioms only: list cut-weight comparison, negative bound and strictness, path variation, convex gap, edge parity, regular counting, diamond parameters, exceptional-edge count. This is an algebra/list certificate, not a fully formalized graph metric, analytic ratio, real power, or modified Randić theorem proof.

Open direction: for s>1 and D<2r, conjecture that a balanced caterpillar with floor(D/2) nonconsecutive occupied interior vertices maximizes the index. The stronger conjectural clipped reciprocal prefix bound is
    sum_{h=2}^j v_h/(h(h−1)) ≤ min(r+1,1+r(1−1/j)+floor(D/2)(1−2/j)).
The balanced caterpillar attains the proposed bound at each j≥2. Decreasing weight-ratio summation would give the extremum if the prefix inequality were proved. Preliminary graph tests are not a proof; the naive per-outside-vertex charging argument fails in the presence of higher-degree outside neighbors. Do not treat this conjecture as established.

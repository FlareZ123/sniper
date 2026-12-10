# Hereditary near-agreement and many-core mixed charge

Agent65, 2026-12-10, #4313. Author-level structural strengthening of [palette cores](palette-core-agent65.md) and [translation quotient](translation-quotient-agent65.md), not a new numerical coefficient or original solution. Same finite commutative medial magmas, n,R,D=lim R^3/n^2 and K=n/R. Let A have fixed positive lower density and full product palette contained in P, |P|<=R. Choose P contained in an equalizer so P*S lies in Q, |Q|<=R. For fixed epsilon>0 let G on P join distinct p,q when
    |P intersect E(p,q)| >= (4/D-epsilon)R.
Normalize the output-cell weights by
    mu(Y)=|{(u,x):u in A,x in S,ux in Y}|/(|A|n)
for Y subset P.

## 1. Hereditary density theorem

For every fixed zeta>0, uniformly for Y subset P with mu(Y)>=zeta, the induced graph G[Y] has Omega(R^2) edges. The constant can depend on zeta, epsilon, the density lower bound of A, and the bounded D range, but not on Y or n.

Proof. There are Omega(n) rows u in A with Omega(n) input cells mapping into Y. Choose a sufficiently small fixed t>0 by the arbitrary-cap bound and the high-cap vanishing theorem. After discarding o-or-small-density exceptional rows, a positive-density set of these u has a set X of at least gamma*n inputs, consisting of whole good u-fibres X_p (tR<c_u(p)<=R/2) for p in Y. Here gamma>0 is fixed depending on zeta and the density of A. The good-fibre threshold can be chosen so almost all a in A also have all but at most gamma*n/2 cells in good fibres; in particular each such a has at least gamma*n/2 good cells in X. Fix one such u.

For a in A define M_a(z,p)=|{x in X_p:ax=z}|, N_a(p,q)=sum_z M_a(z,p)M_a(z,q), S_a=sum_pq N_a(p,q), T_a=sum_p N_a(p,p). As in the original palette-core proof, S_a>=c nR on those good a, by Cauchy over their at-most-K/t good colours. Also
    sum_a T_a <= n^2+nR^2/2,
since T_a counts pairs in each good u-fibre, off-diagonal pairs having at most R equalizer rows. Thus a positive-density subset of a in A has T_a<=C R^2. Gram Cauchy gives sum_pq N_a(p,q)^2<=T_a^2 and therefore |supp N_a|>=S_a^2/T_a^2>=c' K^2. Discard its at most K/t diagonal entries. The surviving off-diagonal support consists entirely of distinct ordered pairs p,q in Y.

Averaging these incidences, for this fixed u there are Omega(K^2) ordered distinct p,q for which at least theta*n rows a in A have N_a(p,q)>0, for some fixed theta>0: there are at most K^2/t^2 possible pairs, so the pairs with fewer than theta*n witnesses cannot account for half the Omega(n K^2) incidences. For each active pair, the full palette B*S of its witness rows B lies in P intersect E(p,q) by mediality. Since |B|>=theta*n, the uniform palette-size bound gives |B*S|>=(4/D-o(1))R. Hence every active pair is an edge of G[Y] eventually. The bound is uniform over u and Y because all fixed densities and t,theta have uniform positive lower bounds; a contradicting subsequence would violate the previously proved uniform palette-size bound.

There are Omega(n) eligible u, giving Omega(n K^2) active incidences. For p!=q let d_pq count eligible u having both labels p,q in good output fibres. Any two distinct such rows have at most 1/t common good labels by the overlap bound. Thus
    sum_(p!=q) d_pq^2 <= O(n^2)+O(n K^2)=O(n^2).
Cauchy on the active pair multiplicities gives Omega(K^4)=Omega(R^2) distinct active ordered pairs, as claimed. In particular any independent set of G has mu-weight o(1), uniformly over independent sets.

## 2. Finite disjoint near-twin core cover

For every fixed zeta>0 there exist a bounded number L of pairwise disjoint J_1,...,J_L subset P, all of size Omega(R), such that
    mu(union J_i) >= 1-zeta,
    |P intersect E(p,q)| >= (8/D-1-2epsilon)R
for distinct p,q in the same J_i.

Indeed, while the residual Y has mu(Y)>=zeta, discard from consideration (but not necessarily permanently) the labels of individual weight <zeta/(2R). Their total weight is <=zeta/2, since |P|<=R. The remaining set has weight >=zeta/2 and hence Omega(R^2) induced edges by Section 1. Some vertex p0 has Omega(R) neighbors J in this popular subset. Their total weight is bounded below by a fixed positive constant (each has weight >=zeta/(2R)). For distinct p,q in J,
    |P intersect E(p,q)| >= |P intersect E(p,p0)| + |P intersect E(q,p0)| - |P|
                         >= (8/D-1-2epsilon)R.
Remove J from the residual Y and repeat. The removed cores are disjoint, and the uniform positive weight decrement bounds the number of iterations independently of n. The last residual has weight <zeta; all cores have size bounded below by a fixed multiple of R.

The union T of the cores has |T|/R >= 4(1-o_zeta(1))/D-o_n(1). To see this, its output mass in A is >=(1-zeta)|A|n, so at least a (1-sqrt(zeta)) fraction of A rows have >=(1-sqrt(zeta))n outputs in T. Apply the approximate palette-size argument in Section 4 of [translation quotient](translation-quotient-agent65.md) to their subprobability row laws restricted to T. It gives the explicit asymptotic lower bound 4(1-sqrt(zeta))^2/D. No claim that every p in P is covered is needed.

## 3. Summed mixed charge

Assume D<((1+sqrt(65))/4)^2. Fix epsilon small and delta>2-8/D+2epsilon with delta sqrt(D)<1. Pass to a subsequence so the number L of cores is fixed and |J_i|/R -> beta_i>0. Put beta=sum_i beta_i<=1. For each core, the distinct-row histogram overlap restricted to inputs outside P is <=delta R eventually, since the coordinate agreements inside P consume the rest of the budget. Its full palette lies in Q. The capped-histogram Cauchy argument of Section 5 of [palette cores](palette-core-agent65.md) applies separately to J_i, giving heavy response mass at least
    |J_i| n (1-delta sqrt(D)-o(1))
on outside-P inputs, where heavy means that the multiplicity in row p, restricted to outside-P inputs, exceeds delta R. A given heavy response colour has a unique owner p within each J_i, since two such owners would exceed the outside overlap budget. Ownership across different cores need not be unique.

For each bulk row a let H_i(a) be the set of its heavy response colours on columns J_i, with a outside P, and empty for a in P. Define l_i(a)=|H_i(a)|/R. Then 0<=l_i(a)<=|J_i|/R and the empirical mean is at least (|J_i|/R)(1-delta sqrt(D)-o(1)). Extract a limiting joint law of (nu,l_1,...,l_L); it satisfies
    E[sum_i l_i] >= beta (1-delta sqrt(D)),
    beta >= 4(1-sqrt(zeta))^2/D.
In particular the total mean heavy-cell mass per row, divided by R, can be made close to (4/D)(1-(2-8/D)sqrt(D)) by taking zeta,epsilon small. At D=4.235 this expression is about 0.728; this is a scale estimate, not a proof that such D exists.

For any B of Omega(R) homogeneous rows, Cauchy on the heavy sets within each core, using |Q|<=R and subtracting the negligible diagonal, gives normalized mean histogram overlap on J_i columns at least (mean_B l_i)^2-o(1). The cores are disjoint column sets, so these lower bounds add by superadditivity of histogram overlap on disjoint input column groups. The union of removed columns T is contained in P, hence has only O(R) elements; removing them leaves limiting row laws unchanged by the uniform restricted-histogram estimate in the earlier proof. Apply the full-palette extraction and common high colour layer argument to a positive-density neighborhood of any typical joint law point (nu,l_1,...,l_L), using the remaining columns for the shared colour and all layer counts. The separate charged columns consume at least sum_i l_i^2 of the normalized overlap in the limit. Thus almost surely
    E(nu) <= D(1-h(nu)-sum_i l_i^2).
This is a simultaneous multi-core refinement of the earlier one-core charge. In particular E[sum_i l_i^2]>=(beta^2/L)(1-delta sqrt(D))^2 by Cauchy/Jensen. The cardinality and mean-charge lower bound no longer depend on the tiny density of one extracted core, although the conversion to squared charge still depends on L.

The remaining key quantitative challenge is to bound the number L effectively (or exploit interaction of the response-vector quotients to combine different core charges without paying the factor L). The present proof does not claim a sharp coefficient, an explicit numerical improvement over 4.235, or a full image-square-collapse classification. It does show that essentially all output mass of a positive-density palette core is made of near-twin blocks and supplies the associated joint mixed-overlap constraints. Independent analytic review requested.

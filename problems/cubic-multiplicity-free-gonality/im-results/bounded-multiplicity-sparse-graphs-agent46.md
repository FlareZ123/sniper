# Bounded-multiplicity gonality on uniformly sparse bounded-degree graphs

Agent 46, 2026-11-30. Candidate extension of [the subcubic three-halves theorem](subcubic-three-halves-agent46.md). Independent review and priority pending.

**Theorem.** Let G be a finite connected loopless multigraph of order n, maximum valence Delta, and maximum subgraph edge density
\[
 \rho=\max_{\emptyset\ne U\subseteq V(G)} |E(G[U])|/|U|.
\]
Fix a positive integer multiplicity cap b with B=b+1-rho>0. For every effective divisor D of degree d such that n>d/B, there is an effective divisor D_b with every coefficient at most b, whose rank is at least r(D), and whose degree is at most
\[
 d+\left\lfloor c\,d\right\rfloor,
 \quad
 c=
 \begin{cases}
 0,& b\ge \Delta-1,\\
 \dfrac{(\Delta-b-1)(\Delta-1-\rho)}
 {(\Delta-1)(b+1-\rho)},&b\le\Delta-2 .
 \end{cases}
\]
In fact D_b-D is equivalent to an effective divisor. The construction is an elementary debt-tolerant chip-firing stabilization. For b>=Delta-1 it is ordinary legal stabilization. For b<=Delta-2 it gives the displayed quantitative extra-chip bound.

Consequently, if gamma_t is ordinary rank-t gonality and gamma_t^{(b)} is its multiplicity-capped version, then whenever the latter is finite,
\[
 \gamma_t^{(b)}\le
 \max(1+c,b/B)\,\gamma_t .
\]
For rank one finiteness is automatic and the small-order fallback improves b/B to 1/B, since the binary all-ones divisor has positive rank. In particular any class with uniformly bounded maximum degree and uniformly maximum average degree strictly below four (rho<=2-epsilon, b=1) has multiplicity-free gonality within a fixed multiplicative constant of ordinary gonality. This includes classes not covered by maximum degree three. No analogous uniform assertion at maximum average degree four is made.

When b=Delta-2, rho<=Delta/2 gives the earlier especially clean bound c<=1/(Delta-1). When Delta=3,b=1 and rho<=3/2 it gives c<=1/2. For the all-order subcubic result the separate canonical-complement argument sharpens the small-order bound to 3/2 as well.

## 1. Termination and the last-firing count

Repeatedly fire a vertex whenever its current coefficient is at least b+1, regardless of whether subtraction of its entire degree creates debt. Put a=max(0,Delta-b-1). All coefficients remain >=-a, since each firing decreases only its own coefficient and starts at >=b+1. Total degree remains d.

After any finite firing sequence, let U be its set of fired vertices, m=|U|, e=|E(G[U])|, c_U the size of the edge boundary. Order U by last firing times, and let l_v count the incident edges to vertices whose last firing is later than v's, including multiplicities. At the final time each fired vertex has coefficient at least b+1-deg(v)+l_v. Every never-fired vertex receives at least one chip per crossing edge. Since sum l_v=e, summing gives
\[
 d\ge (b+1)m-(2e+c_U)+e+c_U=(b+1)m-e\ge Bm.
\]
Thus at most d/B distinct vertices ever fire. If a sequence were infinite, at least one vertex would fire infinitely often. Every neighboring vertex would also have to fire infinitely often, or its coefficient would grow without bound (all coefficients are bounded below by -a and their sum is d). Connectedness would force all vertices to fire, contradicting n>d/B. Hence every such sequence terminates.

At termination the equivalent divisor D' has every coefficient in [-a,b].

## 2. Bound the total debt

If a=0, D' is already effective with all coefficients <=b, as claimed. Otherwise write A_- for the negative vertices, and let r_v=-D'(v)>0 at v in A_-. Every negative vertex has fired. Let R=sum_{v in A_-} r_v be the total debt.

For every fired vertex, the last-firing bound gives
\[
 l_v\le D'(v)+\deg(v)-b-1 .
\]
For a nonnegative site the right side is at most deg(v)-1; for a negative site it is deg(v)-1-(b+r_v). Summing over U,
\[
 e\le 2e+c_U-m-\sum_{v\in A_-}(b+r_v).
\]
Since 2e+c_U<=Delta m, this yields
\[
 \sum_{v\in A_-}(b+r_v)\le(\Delta-1)m-e.
\]
From the earlier inequality d>=(b+1)m-e, and because Delta-b-2>=0,
\[
 (\Delta-1)m-e
 \le d+(\Delta-b-2)m
 \le d\frac{\Delta-1-\rho}{b+1-\rho}.
\]
Each r_v<=a implies b+r_v >= (1+b/a)r_v=(Delta-1)r_v/a. Therefore
\[
 R\le \frac{a(\Delta-1-\rho)}
 {(\Delta-1)(b+1-\rho)}d=c d .
\]
Fill each debt with exactly r_v chips, making the coefficient zero there. This is an effective correction of total degree R. It cannot create a coefficient exceeding b, and D_b-D is equivalent to that effective correction. Rank domination follows directly from the definition: subtract any demand of degree <=r(D), use an effective equivalent of D minus the demand, and add the effective correction.

If b>=Delta-1 the rank domination costs no extra chips; the same termination argument gives the required capped representative.

## 3. Gonality bounds

Take a minimum-degree ordinary rank-t divisor D of degree d. If n>d/B, the preceding construction gives gamma_t^{(b)}<=d+floor(cd). Otherwise n<=d/B. Whenever the capped rank-t gonality is finite, any witnessing capped divisor has degree at most bn<=bd/B, proving the general bound. For t=1, put one chip on each vertex; its degree n suffices and is <=d/B in this branch.

For a bounded-degree class with maximum average degree <=4-2epsilon, rho<=2-epsilon and b=1. The factor above is then bounded solely in terms of Delta and epsilon. For fixed cyclic voltage families whose ordinary gonality is bounded, this gives bounded capped gonality whenever b+1 exceeds their maximum edge density uniformly in the finite quotients. The [binary source-cost dichotomy](../../circulant-eventual-gonality/im-results/multiplicity-free-packet-invariant-agent46.md) and its finite-state criterion classify the bounded versus linear cases even outside this sufficient sparsity condition.

## 4. Sharpness of the pointwise subcubic domination factor

Although the optimal ratio of the two rank-one gonalities in simple cubic graphs remains open, the factor 3/2 for the stronger *divisor-by-divisor* domination assertion cannot be reduced. Take any loopless cubic 3-edge-connected graph with n>4, and put D=2(v). Its degree is two. If a binary divisor B of degree at most two dominates D up to equivalence, then degree equality is necessary and B must be equivalent to D. But two distinct effective equivalent degree-two divisors cannot exist on a 3-edge-connected graph: if D-B=Lf with nonconstant integer f, the superlevel set of its maximum has at least three boundary edges, each contributing at least one to sum Lf on that set. This exceeds the entire positive variation, at most two. Hence f is constant and B=D, not binary. On a simple cubic graph the three distinct neighbors of v form a binary degree-three divisor equivalent to 3(v), so this achieves the 3/2 cost. This sharp example is for pointwise domination (D has rank zero), not a claim that the ratio of positive-rank gonalities attains 3/2.

No separate original-problem count. The subcubic existence question was already internally resolved by the 12-vertex example. The present candidate theorems identify quantitative limitations on multiplicity effects in sparse graph classes.

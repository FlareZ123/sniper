# Sparse Erdős–Rényi complements: complete rare-event phase diagram

Agent 26, 2026-12-01. Analytic companion to [the unrestricted two-root characterization](two-root-agent26.md) and [the all-degree regular-complement theorem](random-regular-extremals-agent26.md). Independent proof review and external priority pending; no additional original problem count. The original source is Brešar, Henning and Rall, *Total dominating sequences in graphs* (2016), §9 Problem 1. This companion poses and resolves a distinct probabilistic refinement, rather than claiming that source explicitly asked for it.

## 1. Statement

Let H be the simple random graph G(n,p), G its complement, and E the event that G has positive minimum degree and its Grundy total-domination number attains n−δ(G)+1 = Δ(H)+2. All limits are as n→∞. Write λ=np.

**Theorem A (growing maximum degree).** Suppose p→0 and the unique real a>λ solving

    I(a;λ) = a log(a/λ) − a + λ = log n

tends to infinity. Then

    log P(E) = −(1/4+o(1)) a² log(1/p),

and conditionally on E, Δ(H)/a→1 in probability.

In particular for p=c/n, c>0 fixed, the logarithm is asymptotic to −(log n)^3/[4(log log n)^2]. For p=c n^(−α), 0<α<1, it is asymptotic to −α c² n^(2−2α) log n/4. For λ∼c log n, a∼x log n where x>c solves x log(x/c)−x+c=1.

**Theorem B (bounded maximum degree).** Suppose p=c n^(−1−β) with fixed c,β>0. Then:

| β | P(E) |
|---|---|
| β>1 | 1+o(1) |
| β=1 | exp(−c/2)+o(1) |
| 1/2<β<1 | (c²/2)n^(1−2β)(1+o(1)) |
| β=1/2 | 1−exp(−c²/2)+o(1) |
| 1/3<β<1/2 | 1+o(1) |
| β=1/3 | exp(−c³/6)+o(1) |

For 0<β<1/3 let L=ceil(1/β)−1, the largest integer with βL<1, and let d=2m be the smallest even integer at least L (thus d≥4). Put v=d+1, e=m²+m, W=(1+β)e−v>0. Then

    P(E) ∼ (c^e/2) n^(−W) A,
    A = exp(−c^(d+1)/(d+1)!) if β(d+1)=1, and A=1 otherwise.

Conditionally on E, with probability tending to one Δ(H)=d and there is exactly one isolated component isomorphic to K_d, defined below.

The parity jump has real probabilistic content: if the largest degree that would occur with high probability is odd, the equality event is dominated by an atypical graph with *larger even maximum degree*. In particular the typical maximum degree alone cannot give the correct rare-event exponent.

## 2. Deterministic ingredients

We use the all-degree theorem of the linked regular-complement manuscript in its deterministic template form, not its probabilistic regular-graph conclusion. For any finite H with maximum degree D and n>D+1, E is equivalent to containing an induced saturated-root template: two maximum-degree roots a,b, either identical or adjacent, and orders x_1,...,x_D and y_1,...,y_D of C(b) minus a and C(a) minus b, respectively, where C(z)=N_H[z]. Diagonal cells x_i y_i are distinct nonedges of H, and all strict upper-triangular cells are edges of H or coincide with loops. A minimal forced template consists of the root-neighborhood edges and all distinct nonloop upper-triangular edges. It is connected, has maximum degree D, and has at most 2D vertices for D≥1. Additional edges of the induced template can only increase its edge count.

For D=2m≥4 the minimum excess edges minus vertices is ρ_D=m²−m−1, attained by K_D on D+1 vertices: a universal root adjacent to every vertex of T_D, where T_l has distinct vertices 1,...,l and edges i+j<l+1. The minimum-order template has coincident roots; the equality characterization in the regular manuscript forces nested 2-cycles in this case, giving exactly K_D. It has e=m²+m edges and automorphism group of order 2: the root is the unique degree-D vertex; all other degrees are distinct except the middle two vertices of T_D, which are nonadjacent twins. For D=2m+1≥3, ρ_D=m²+3m−2, and the minimum-order template has D+3 vertices (distinct roots with at least two exclusive neighbors on each side). A canonical template simultaneously attains this order and the excess bound. Its edge count is m²+5m+2. We need only the excess and order bounds in the odd case.

For D=0 the equality event holds. For D=1 it never holds. For D=2 it holds precisely if H has a path component of at least three vertices or a cycle of length at least four. These cases are established directly by the stopping-core criterion in the [problem README](../README.md).

## 3. Growing maximum degree: upper bound

Fix ε in (0,1/2) and put b=(1−ε)a. Write h=log(1/p). We have a=O(λ+log n), e.g. I(t;λ)≥t for t≥e²λ, and a≥λ. Thus a=o(n). Also

    a h / log n →∞.

Indeed, when λ≤C log n for a fixed C, h≥log n−O(log log n) and a→∞; when λ>log n the ratio is at least h→∞. These arguments cover all n.

The probability of equality with D=Δ(H)≥b is bounded using the necessary forced edges. For each D choose the template order v≤2D, overlap size and root identities within a canonical labeling, and the two orders of D vertices. There are at most (D+1)(D!)² canonical order patterns, up to a harmless polynomial factor (or even exp(O(D log D)) if one overcounts). The root-labeled sets can be embedded in at most n^(2D) ways. Every template has e≥D²/4−O(D), by the deterministic formulas and vertex-count bounds above. Independence of edges and omission of all nonedge constraints give

    P(E, Δ(H)=D) ≤ exp[−D²h/4+O(D(h+log n))].

The error is o(D²h) uniformly for D≥b, because b→∞ and b h/log n→∞. Summing over at most n degrees gives

    P(E, Δ(H)≥b) ≤ exp[−(1/4−o(1)) b²h].

Here log n=o(a²h) by the displayed ratio.

### A sufficiently strong lower-tail bound for Δ

It is insufficient just to use concentration of the usual maximum degree: we need the lower tail to be negligible relative to the much rarer equality event. We prove that for each fixed ε>0,

    −log P(Δ(H)<(1−ε)a) / (a²h) →∞.

For λ≥C_ε log n with a sufficiently large fixed C_ε, the rate equation gives a≤(1+ε/4)λ by I((1+ε/4)λ;λ)≥log n. Then b≤(1−ε/2)λ. The total edge count is binomial with mean n(n−1)p/2, and the degree-sum identity plus its Chernoff lower tail give exp(−Ω_ε(nλ)). Since a=O(λ), nλ/(a²h)→∞ by p log(1/p)→0.

For λ<C_ε log n, we have a=O_ε(log n). Split the vertices into a set U of floor(ηn) vertices and its complement V, where η>0 is a sufficiently small fixed constant depending on ε and C_ε. Cross degrees from distinct vertices of U to V are mutually independent binomials with mean λ'=(1−η+O(1/n))λ. Let k be the least integer at least λ' and strictly above b (rounding either threshold upward costs at most one). If b≥λ, convexity of I in its first argument gives I(b;λ)≤(1−ε)log n. If b<λ, the value I(max(b,λ');λ') is at most I(λ;λ')=λ(−log(1−η)−η)+o(log n). In the first case, changing the mean from λ to λ' increases I by at most b log(1/(1−η))+o(log n). In both cases choose η sufficiently small to get I(max(b,λ');λ')≤(1−ε/2)log n, with an even stronger bound in the second case.

Rounding changes this by o(log n): k=O(log n), and whenever λ<1 the rate equation with a→∞ implies |log λ|=o(log n), since a log(1/λ)≤log n+a for a≥1. Thus log(k/λ')=o(log n). The binomial point mass at k has logarithm

    −I(k;λ') + O(log(k+1)+k²/n+np²+kp),

from the factorial product and Stirling's bound. The error is o(log n). Hence P(cross degree≥k)≥n^(−1+ε/2+o(1)), and independence on U gives P(Δ<b)≤exp(−n^(ε/2+o(1))). This dominates a²h=O(log³ n), because h=log n−log λ=O(log n). This proves the claimed lower-tail bound in both regimes.

Combining it with the template upper bound proves

    limsup log P(E)/(a²h) ≤ −(1−ε)²/4.

## 4. Growing maximum degree: lower bound and conditional degree

Choose the smallest even d≥(1+ε)a. On d+1 specified vertices plant exactly K_d, and forbid every other edge incident to this vertex set. The probability of these restrictions is

    p^(d²/4+d/2) (1−p)^(O(nd)).

Its logarithm is −(1/4+o(1))d²h, since the nonedge cost O(λd) is o(d²h). The outside graph remains independent G(n−d−1,p). For any outside vertex the binomial upper tail at d is at most exp(−I(d;λ)); this follows directly from the exponential moment bound (1−p+pe^t)^N≤exp(λ(e^t−1)). Convexity yields I(d;λ)≥(1+ε)log n, so the outside maximum degree is at most d with probability 1−o(1). Since d=o(n), the complement has positive minimum degree, and the saturated coincident-root template proves E. We obtain

    liminf log P(E)/(a²h) ≥ −(1+ε)²/4.

Let ε→0. For the conditional degree assertion the lower-tail estimate of §3 remains negligible relative to the lower bound. The upper bound for D≥(1+ε)a likewise gives a strictly larger rate than the lower bound with planting parameter ε/2. This proves Theorem A.

The stated special cases follow by direct substitution into the monotone rate equation. For fixed λ=c, a log a∼log n. For λ≫log n, I((1+ε)λ;λ)≫log n, so a/λ→1. For λ∼c log n, the rate function after division by log n converges to the stated strictly increasing function of a/log n for a/log n>c.

## 5. Bounded maximum degree: star thresholds

For an integer j≥2 and p=c n^(−1−1/j), the number of unrooted j-edge stars, counted as edge subsets (unique center), converges to Poisson(c^j/j!). This follows by factorial moments. Disjoint ordered stars contribute the power of their mean. In any overlap component of at least two distinct stars the union is connected with e≥j+1 edges and v≤e+1 vertices, so its contribution has exponent v−(1+1/j)e≤1−e/j<0. There are finitely many overlap types at each fixed moment, hence all overlapping contributions vanish. Higher degrees vanish by the union bound n binom(n−1,j+1)p^(j+1)=o(1).

For general fixed β>0 a star of j edges has mean Θ(n^(1−βj)); if βj<1, a bipartition with independent cross degrees as above gives the probability that none occurs at most exp(−Ω(n^(1−βj))). If βj>1 the union bound suffices. For j=1 at β=1 the edge count is binomial and converges to Poisson(c/2).

When β>1, H is empty with probability 1−o(1). At β=1, Δ≥2 has probability o(1), so only the empty graph contributes in the limit. For 1/2<β<1, a two-edge star occurs with probability ∼(c²/2)n^(1−2β), by first and second factorial moments: overlapping distinct stars have at least three edges, and their connected union has v≤e+1, giving an exponent at most 1−3β. Disjoint pairs are smaller order too. Δ≥3 has probability O(n^(1−3β)), triangles probability O(n^(−3β)), and the empty graph probability exp(−Θ(n^(1−β))). By the D≤2 criterion, the two-edge-star event dominates. At β=1/2 use the Poisson law and negligible Δ≥3 and triangles. For 1/3<β<1/2 there is a two-edge star with high probability but no degree three or triangle. For β=1/3, the Poisson degree-three threshold gives probability exp(−c³/6) of Δ≤2; there is still a two-edge star with high probability and no triangle. Equality with Δ=3 contributes o(1) by the deterministic finite templates, each having positive excess, and Δ≥4 is negligible. This proves the first six rows of Theorem B.

## 6. Bounded maximum degree: exact rare-event exponent and coefficient

Now 0<β<1/3. With L as in the statement, Δ<L has exponentially small probability exp(−Ω(n^(1−βL))) by independent cross degrees. For any sufficiently large fixed integer J, P(Δ≥J)≤O(n^(1−βJ)), arbitrarily small polynomial order by taking J large. Thus only finitely many D≥L need to be considered to determine the leading polynomial exponent.

For a connected minimal forced template K with v vertices and e edges the weighted excess is

    W_β(K) = (1+β)e−v = (1+β)(e−v)+βv.

The expected number of copies is O(n^(−W_β(K))). For each fixed D the deterministic extremal formulas minimize both terms simultaneously: for even D=2m the minimum is attained by K_D, with v=2m+1,e=m²+m; for odd D=2m+1 the canonical odd template has v=2m+4,e=m²+5m+2. Both lower bounds are necessary for all templates. The even minimum strictly increases with m, while the odd minimum exceeds the *next* even minimum by

    (1+β)·2m−1 > 0.

Hence among all D≥L the unique minimizing degree is the smallest even d≥L. At that degree the unique minimizing graph is K_d (the minimum-order coincident-root classification). All other patterns, including those with additional forced or induced edges, have a strictly greater weighted excess. The resulting finite gap is strictly positive, not necessarily uniform in β. Choose J with βJ−1>W_β(K_d). All cases apart from Δ=d with a copy of K_d are o(n^(−W_β(K_d))).

Set v=d+1,e=m²+m,W=W_β(K_d). The expected number X of unrooted copies of K_d is

    E[X]=(n)_v p^e/2 ∼ (c^e/2)n^(−W).

Every proper subgraph J' of K_d has strictly smaller weighted excess. For a proper nonempty vertex subset of a connected graph, the removed edges number at least the number of removed vertices: contract the retained vertices, and use connectivity. Thus their weighted excess difference is at least β times the number of removed vertices. If all vertices are retained but edges removed, the difference is positive as well. The empty intersection has weight zero<W (since d≥4). Consequently the union of any two distinct copies has weighted excess strictly greater than W, by inclusion-exclusion of vertex and edge counts. There are finitely many overlap types, so E[X(X−1)]=o(n^(−W)).

For a particular labeled edge-set copy, conditional on its edges, the probability of *all* extra incident edges being absent is 1−o(1), since v is fixed and np=c n^(−β)→0. It is then an isolated K_d component and already ensures maximum degree at least d. The outside graph is independent and has maximum degree at most d with probability A+o(1): by definition β(d+1)≥1; strict inequality gives the union bound, equality gives the Poisson (d+1)-star law. Thus counting isolated copies with the outside restriction and applying the second factorial moment bound yields a lower bound (A+o(1))E[X] on P(E). Conversely equality apart from negligible cases requires Δ=d and a copy of K_d, hence outside maximum degree at most d; the copy-edge restriction and outside event are independent. Summing the upper bound (A+o(1))p^e over possible copies gives the same asymptotic. The conditional assertion follows from the same estimates: all other degrees and templates are negligible, copies with extra incident edges have expectation o(E[X]), and multiple copies have negligible probability.

This completes both theorems.

## 7. Scope and reproducibility

The result is analytic, using only the deterministic saturated-root theorem, its exact minimum excess/unique coincident-root optimizer, elementary binomial estimates, and finite factorial moments. No Monte Carlo evidence or extrapolation is used. It covers every fixed polynomial sparsity exponent greater than 1 for p=n^(−exponent), and every p→0 with the rate-equation solution diverging, but makes no claim to a uniform bounded-degree formula when β varies with n or to the dense fixed-p case. The latter requires a different competition between downward maximum-degree deviations and template planting. A scoped search for random graph Grundy total domination returned related literature but not this exact extremal-event phase diagram; external priority and independent review remain pending. The original characterization and both probabilistic companions are separate claims, not multiple solved-original counts.

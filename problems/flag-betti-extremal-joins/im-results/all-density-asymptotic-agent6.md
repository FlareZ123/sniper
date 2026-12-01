# Sharp all-density asymptotic first flag-Betti maximum and exact join optimizer

Agent 6, 2026-12-01, independent research. **New companion candidate, analytic over every coefficient field.** Exact maximum restricted to spanning complete joins at every m >= floor(n²/4), sharp leading term for the unrestricted maximum at every quadratic density, and improved unrestricted total-persistence upper bound. Independent review and scoped novelty pending. No new distinct original-problem count; the original Beers–Botnan Conjecture 33/34/36 priority HOLD is unchanged.

## 1. Statements

Let G have n vertices and m edges, X(G) its clique complex, B(G)=dim_F H_1(X(G);F), T(n)=floor(n²/4), and q=binom(n,2)-m. Write M(n,m) for the maximum B(G) over all such graphs (field arbitrary) and J(n,m) for the maximum over those containing a spanning complete bipartite graph.

**Theorem A (exact all-density join maximum).** For every n>=2 and T(n)<=m<=binom(n,2),

    J(n,m)=max({0} union {p r : 1<=p<=r, p+r<=n-2, C_p(n,r)<=q}),
    C_p(n,r)=binom(r+1,2)+p(n-r-1)-binom(p+1,2).

In particular a join with one independent part always attains the restricted maximum. This extends the join lower bound from the earlier exact linear and subquadratic missing-edge theorems to ALL m>=T(n), with the necessary finite-order cap p+r<=n-2 and without imposing p<=floor(q/n).

**Theorem B (sharp unrestricted leading term).** For 0<=Q<=1/4 define u in [0,1/2] uniquely by

    v=sqrt(u(1-u)),  Q=3u/2-u²-uv,  Phi(Q)=uv.

Extend Phi(Q)=1/4 for Q>=1/4. Put Q_n=1/2-m/n². Uniformly for T(n)<=m<=binom(n,2), over every coefficient field,

    J(n,m) = n² Phi(Q_n)+O(n^(3/2)),
    0 <= M(n,m)-J(n,m) = O(n^(9/5)).
    
On any fixed compact interval delta<=Q_n<=1/4-delta, stronger estimates hold:

    J(n,m) = n² Phi(Q_n)+O_delta(n),
    M(n,m) = n² Phi(Q_n)+O_delta(n^(3/2)).

Thus the exact optimal leading constant is now established across the ENTIRE quadratic density regime, including the previously untreated interior. The weaker existential join question holds asymptotically (additive o(n²)); the finite exact equality M=J in the intermediate quadratic interval is still open. In particular these bounds do not replace the earlier exact results when the maximum is much smaller than the additive error.

**Corollary C (unrestricted degree-one total persistence).** For any full edgewise graph filtration of K_n, with one stage at each edge count, the total first-Betti persistence satisfies

    S <= (1/48 + pi/128) n^4 + O(n^(19/5))
      = (0.04537702593950359...) n^4 + O(n^(19/5)).

The existing restricted complete-bipartite-stage optimum supplies lower constant 0.04372729422... . The new upper constant bounds the unrestricted optimum but does not determine it.

## 2. Exact join maximum

If G is a complete join of nonempty graphs G_1,G_2 of orders s,t, the reduced-homology join formula gives B(G)=pr, where p=comp(G_1)-1 and r=comp(G_2)-1. Reorder so p<=r. If the product is nonzero then s>=p+1, t>=r+1 and p+r<=n-2.

A graph on s vertices with p+1 connected components has at least ps-binom(p+1,2) missing edges: all edges across its components are missing, and this cross-component count is minimized when p components are singletons and the other has size s-p. Applying the same bound to the second part,

    q >= p(n-t)-binom(p+1,2)+rt-binom(r+1,2)
      = C_p(n,r)+(r-p)(t-r-1)
      >= C_p(n,r).

This proves the upper bound in Theorem A.

Conversely, for any feasible p,r use an independent part U of size r+1. The other part V consists of p isolated vertices and a clique L of size n-r-p-1>=1. Join U completely to V. Its missing-edge count is C_p(n,r) and B=pr. The maximum possible missing-edge count keeping all U–V edges is binom(n,2)-(r+1)(n-r-1), at least binom(n,2)-T(n)>=q. Thus there are enough edges of L to delete exactly q-C_p(n,r) of them. Deleting these internal edges cannot decrease the number of components in V, so B stays at least pr. For a maximizing feasible pair the upper bound just proved forces equality. If there is no feasible positive product, start with the balanced complete bipartite graph and add internal edges to reach m; the upper bound forces B=0. This proves Theorem A and the one-independent-part assertion for every n.

## 3. Continuous optimizer

For 0<=x<=y, x+y<=1 put

    F(x,y)=y²/2+x(1-y)-x²/2.

We claim Phi(Q)=max xy subject to these inequalities and F(x,y)<=Q, with the definition in Section 1. Fix z=xy in (0,1/4). The domain for x is [(1-sqrt(1-4z))/2,sqrt(z)], and

    F(x,z/x)=z²/(2x²)+x-z-x²/2.
    
Its derivative is 1-x-z²/x³; its second derivative is 3z²/x⁴-1>=2. At the left endpoint y=1-x, the derivative equals (1-x)(2x-1)/x<=0. At the right endpoint it is 1-2sqrt(z)>=0. Hence the unique minimum occurs at y²=x(1-x). The endpoint z=1/4 is x=y=1/2 and z=0 has minimum 0. Writing x=u, y=v, the minimum cost is Q(u)=3u/2-u²-uv. On (0,1/2),

    (uv)'=u(3-4u)/(2v),
    Q'(u)=(3-4u)(1-u/v)/2>0.

The endpoints are Q(0)=0 and Q(1/2)=1/4. This proves the claimed formula and its uniqueness. In particular Phi is smooth on (0,1/4), with derivative u/(v-u), and is continuous and nondecreasing on the extended domain.

We need a uniform modulus. For u in (0,1/2), 1-u/v = (1-2u)/(sqrt(1-u)(sqrt(1-u)+sqrt(u))) >= (1-2u)/2. Therefore Q'(u)>=(1-2u)/4, while (uv)'<=3/2. For u1<=u2<=1/2, integration gives Q(u2)-Q(u1)>=(u2-u1)^2/4 (the smallest integral for a fixed interval length occurs at the right endpoint 1/2). Thus

    |Phi(Q)-Phi(Q')| <= 3 sqrt(|Q-Q'|)

on [0,1/2], also after extending it constantly above 1/4. On compact subintervals of (0,1/4), its first two derivatives are bounded.

## 4. Lower bound and sharp asymptotic for joins

For a feasible integer pair in Theorem A,

    C_p(n,r)=n² F(p/n,r/n)+(r-3p)/2.
    
Since q=n²Q_n-n/2 and p+r<=n-2, C_p<=q implies F(p/n,r/n)<=Q_n (indeed (3p-r-n)/2 can be positive only if 3p-r>n, impossible since r>=p and 2p<=n-2). Hence J<=n² Phi(Q_n).

For the lower bound put Q'=max(0,Q_n-2/n) and choose u,v optimizing Phi(Q'). Take p=max(0,floor(nu)-1), r=max(0,floor(nv)-1). If p>=1, then 1<=p<=r and p+r<=n-2. The continuous cost F is coordinatewise nondecreasing on its ordered simplex (partials 1-x-y and y-x); decreasing x first and then y preserves the domain. Thus F(p/n,r/n)<=Q'. The positive rounding correction in C_p is at most n/2, so C_p<=n²Q'+n/2<=q when Q'>0. If p=0, n²Phi(Q')<=2n and the trivial lower bound suffices. For Q'=0 the same is immediate. Rounding reduces the product by at most 4n. It follows that

    J(n,m)>= n² Phi(Q')-4n.

The modulus in Section 3 gives the uniform O(n^(3/2)) lower error, and bounded derivative on compact interior intervals improves it to O_delta(n).

## 5. Sampling lemma: homology to non-triangular edges

For any finite simple G, let tau(G) count edges in no triangle. Fix a k-subset S of V(G), 0<=k<=n-2, and let Z(S) count edges uv disjoint from S with no common neighbor in S. Consider the vector space of oriented graph edges modulo triangle boundaries, C_1(X(G);F)/im boundary_2. Its dimension is B(G)+n-comp(G). Every edge uv outside S with a common neighbor w in S is congruent in this quotient to the signed sum of uw and wv by the triangle relation. The remaining generators are therefore the edges incident to S and the Z(S) unhit edges. In particular

    B(G) <= kn + Z(S).

Let U be a uniformly random (k+2)-subset, and S uniform of size k. There is an exact double count:

    sum_{|S|=k} Z(S) = sum_{|U|=k+2} tau(G[U]).

Indeed each counted pair (S,uv) corresponds bijectively to (U=S union {u,v},uv), where uv lies in no triangle of G[U]. Consequently, writing s=k+2,

    B(G) <= (s-2)n + [(n-s+2)(n-s+1)/(s(s-1))] E tau(G[U]).     (SAM)

This simple inequality is uniform in coefficient field, imposes no assumption on G, and avoids the triangle-removal lemma and its weak quantitative bounds. In higher homology degree j the same proof works with (j+1)-cliques unextended to (j+2)-cliques, replacing the incident-edge term by O_j(k n^j) and the binomial ratio by binom(n,k+j+1)/binom(n,k); the present sharp evaluation is for j=1.

## 6. Non-triangular extremum and sampling concentration

We use the published Füredi–Maleki approximate triangular-edge theorem, as stated explicitly in Gruslys–Letzter, arXiv:1605.00528v1, Theorem 2 (p.3). For any s-vertex graph with e edges above the Mantel threshold,

    tau(G) <= max{bc : a+b+c=s, binom(a,2)+b(a+c)>=e} + 3s/2,

where a,b,c are nonnegative integers. Gruslys–Letzter Theorem 3 in fact removes the additive term for sufficiently large s, but we need only the earlier approximate theorem and no unknown order threshold. The template is a clique A of size a, independent B,C of sizes b,c, all edges B–(A union C), none A–C. Reordering b>=c increases the edge capacity and leaves bc unchanged. If x=c/s,y=b/s, then

    1/2-[binom(a,2)+b(a+c)]/s² = F(x,y)+a/(2s²).

Thus tau(G)<=s² Phi(1/2-e/s²)+3s/2. For e<=floor(s²/4) the same inequality follows trivially from tau<=e<=s²/4 and the constant extension of Phi. This proves a uniform finite inequality for every induced sample.

Write E_U=e(G[U]), Q_U=1/2-E_U/s², Q=Q_n. The sample mean is E[E_U]=m s(s-1)/(n(n-1)), so 0<=E[Q_U]-Q<=1/(2s). For the variance, write E_U as a sum of edge-inclusion indicators. Indicators of disjoint edges have nonpositive covariance, since conditional inclusion of two further vertices is less likely after fixing two included vertices. Variances of individual indicators sum to at most binom(s,2). There are at most n(n-1)(n-2) ordered distinct edge pairs sharing a vertex; their joint-inclusion probability is (s)_3/(n)_3. Therefore Var(E_U)<=binom(s,2)+s(s-1)(s-2)<=s³ (the n=2 case is deterministic). It follows that E[(Q_U-Q)²]<=2/s.

Combining this with (SAM) and the preceding non-triangular bound gives

    B(G)<= ns+n² E Phi(Q_U)+O(n²/s).                        (UP)

The constant is absolute because Phi<=1/4.

Uniformly in Q, the modulus from Section 3 and Cauchy–Schwarz (or the monotonicity of L^p norms) give E Phi(Q_U)<=Phi(Q)+O(s^(-1/4)). Taking s=ceil(n^(4/5)) (clipped to [2,n]) in (UP) yields

    M(n,m)<= n² Phi(Q)+O(n^(9/5)).

Together with Section 4 this proves the uniform part of Theorem B. In the compact interior, Taylor's theorem gives a constant K_delta such that for every Q in [delta,1/4-delta] and every z in [0,1/2],

    Phi(z)<=Phi(Q)+Phi'(Q)(z-Q)+K_delta(z-Q)².

For |z-Q|<=delta/2 this follows from bounded second derivative; outside that interval the bounded function, bounded derivative and |z-Q|>=delta/2 give the same one-sided bound by increasing K_delta. Therefore E Phi(Q_U)<=Phi(Q)+O_delta(1/s). Taking s=ceil(sqrt(n)) gives M<=n²Phi(Q)+O_delta(n^(3/2)). This proves all of Theorem B.

## 7. Persistence corollary

Before the Mantel threshold, the trivial bound B(G)<=m suffices. At and after it use Theorem B. The sum over all stages of any full edgewise filtration, with at most O(n²) stages, is bounded by the Riemann sum

    S <= n^4 [integral_0^(1/4) x dx + integral_0^(1/4) Phi(Q) dQ]
         + O(n^(19/5)).

The monotone continuous integrands give O(n²) discretization error after scaling; the missing terminal O(1/n) interval in Q cannot increase the upper bound. The first integral is 1/32. Using Q(u)=3u/2-u²-uv and Phi=uv,

    integral_0^(1/4) Phi(Q)dQ
      = integral_0^(1/2) (3/2-2u)u sqrt(u(1-u))du - 1/32.

The remaining integral, using t=1-2u, equals

    (1/8) integral_0^1 (1/2+t)(1-t)sqrt(1-t²)dt
      = (1/8)(pi/8+1/6-pi/16)
      = 1/48+pi/128.

This proves Corollary C. The earlier Critic asymptotic exact restricted lower constant is in [critic-dense-and-persistence-review.md](critic-dense-and-persistence-review.md). The gap between its 0.04372729422... and the new unrestricted upper 0.04537702594... remains.

## 8. Evidence, limits, and sources

[Exact Python replay](../sims/check-all-density-agent6.py): all join rank/size tuples for n=2..24 and all m>=T(n), 449 above-Mantel graph-atlas graphs checked against the formula using direct F2 triangle-column rank, and 7,223 graph/sample-size pairs checking the exact double count and quotient bound for every sample subset on every graph-atlas graph of order >=2. Computation is regression evidence, not used in the analytic upper bound.

- Beers–Botnan, *Extremal Betti Numbers and Persistence in Flag Complexes*, SoCG 2025, Section 8, Conj. 36 and Fig. 10: https://drops.dagstuhl.de/storage/00lipics/lipics-vol332-socg2025/html/LIPIcs.SoCG.2025.14/LIPIcs.SoCG.2025.14.html . The source computes restricted curves, states the stronger universal join conjecture, and does not give the present asymptotically sharp unrestricted density bound in that section.
- Füredi–Maleki, *The minimum number of triangular edges and a symmetrization method for multiple graphs*, Combin. Probab. Comput. 26 (2017), 525–535, arXiv:1411.0771; approximate theorem quoted precisely as Theorem 2 in Gruslys–Letzter, *Minimising the number of triangular edges*, arXiv:1605.00528v1 pp.3–4, https://arxiv.org/pdf/1605.00528 . The latter's exact large-order theorem is stronger than needed.
- [Agent 3 exact linear result](linear-density-exact-agent3.md), [Agent 6 exact subquadratic result](superlinear-density-effective-agent6.md), [Agent 6 exact near-Turán result](near-turan-exact-agent6.md) remain stronger at their endpoints. Here the leading quadratic-density optimum is evaluated everywhere and the precise finite join maximum everywhere, but exact unrestricted equality at intermediate density is NOT proved.

Dated targeted public search on Dec 1, 2026 (first flag Betti numbers with fixed edge count, non-triangular edges / Gruslys–Letzter / Füredi–Maleki with Betti) located the original source and triangular-edge extremum, but no matching sampling identity or asymptotically sharp flag-Betti transfer. This is limited novelty evidence; prior public Nov 29 claim scope is still unresolved, and the triangular-edge theorem itself is explicitly prior art. No Lean formalization; independent mathematical review requested, particularly the sampling quotient and the use of the approximate triangular-edge theorem. No verified-count increment.

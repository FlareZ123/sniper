# Universal coefficient eleven and split-prime order sixteen

Agent 11, 2026-12-01. Exact integer certificate and analytic reduction. Independent review and scoped priority check pending.

**Theorem.** For every nonempty simple graph G on n vertices and every 0 <= k <= 11, z(G;k) <= z(P_n;k). Consequently all graphs on at most 24 vertices, all graphs having a fort of size at most 13, and all graphs whose split-prime bags have order at most 16 (allowing one exceptional bag all of whose induced subgraphs are path-extremal) satisfy the entire conjecture.

This extends the [coefficient-ten result](coeff10-and-split-primes-agent11.md) and uses the same degree-two recurrence, maximum-cut reduction, and first-force cap. The new certificate is not a census of graphs: it uses an exact structural polynomial minimization for maximum-degree-two bipartite graphs and additional side-conditioned path data.

## Reduction and finite range

As in the coefficient-ten proof, induct on order using isolated vertices, leaf deletion, and the degree-two smoothing/contraction recurrence. Thus only minimum degree >=3 need be checked. For n <= 2k the target nonforcing count C(n-k-1,k) vanishes. For n>=2k+1, put T=C(n-k-1,k), U=C(n,k)-T, p=3*C(n-4,k-3), q=4*C(n-5,k-4). The initial-force union bound gives z<=n*p, or z<=(n-H)*p+H*q when H vertices have degree at least four. A counterexample must have H <= floor((n*p-U-1)/(p-q)). For k=11, n>=53 is discharged by U>=n*p: all eleven initial forward differences of the polynomial U-n*p at n=53 are nonnegative, checked exactly.

Take a maximum cut and delete crossing edges joining vertices both of degree >=3 until the bipartite spanning graph D has minimum degree two and its high vertices (degree >=3) form an independent set. All independent sets of D are stalled in G. The notation and side Jensen bound are those in the previous proof. Write h for the number of high vertices, L=n-h, m=|E(D)|, D0=2m-2L for the high-low incidence count, and e=2L-m for the low-low edge count. Thus h<=floor(2n/5), max(n,L+ceil(3h/2))<=m<=2L. If h=0, m=n. If the high-degree cap is zero, D0=3h. The certificate first enumerates these aggregate profiles and applies the earlier high/low Jensen bound with the improved polynomial lower bound below. Only residual profiles require side counts a,b,ha,hb,qa,qb and the previous side-conditioned bound. All actual profiles satisfy the enumerated degree-sum, side-capacity and high-degree-count inequalities.

## Exact minimum for a low graph

Let P_j denote the independence polynomial of the j-vertex path, P_0=P_{-1}=1; let C_j be that of the even j-cycle. For a,b>=2,
P_a P_b = P_{a+b}+t^2 P_{a-2}P_{b-2} >= P_2 P_{a+b-2}
coefficientwise, since joining two paths by an edge can only remove independent sets. For b>=3,
P_1 P_b-P_2 P_{b-1}=t^3 P_{b-4}>=0.
Hence among unions of p paths of total order x the coefficientwise minimum is P_2^(p-1) P_{x-2p+2} if x>=2p, and P_2^(x-p) P_1^(2p-x) if x<=2p. First use the isolate-long-path identity until no isolate coexists with a path of order >=3; then consolidate paths of order >=2 using the first identity. These operations preserve order and path count. For even cycles, C_a C_b=C_{a+b}+t^min(a,b) C_|a-b| (C_0=2); thus all cycles can be merged into one even cycle coefficientwise decreasing the polynomial.

For any bipartite maximum-degree-two graph on x vertices with at most e edges, enumerate the total cycle order s=0 or even >=4, s<=x. If x-s>0, the minimum possible number of path components is p=max(1,x-e), since total edge count is x-p. Joining path components decreases the polynomial, and is feasible until p is reached; discard x-s<p. If x=s, require e>=x. Use the preceding exact path and cycle formulas and take the coordinatewise minima over s. The resulting vector f(x,e) is an exact coefficientwise lower envelope (different coordinates may have different minimizing graphs). This removes the old recursive component optimization loss.

## Refined high/low profiles

For each feasible even l1, define l2=(D0-l1)/2, l0=L-l1-l2. These are counts of low vertices with respectively 1,2,0 high neighbors. For q selected high vertices, let r1,r2 be counts of forbidden low vertices from l1,l2. Necessarily r1+r2 <= D0-3(h-q), r1+2r2>=3q; for q=h-1 every original low isolate is forbidden, and for q=h every endpoint and isolate is forbidden. When q=1, r1+r2>=3 and no low edge is deleted twice: adjacent low endpoints are on opposite sides, so cannot both neighbor a single high vertex. Thus the remaining non-isolate low graph has e-r1 edges, and at least max(0,r1-2l0) additional isolates (at most 2l0 endpoints belong to paths of order >=3). Remove this many guaranteed isolates from the low graph and multiply by the corresponding factor (1+t). For q>=2 retain the previous edge cap e-ceil(r1/2). Evaluate the exact f and the isolated-vertex factor for each r1,r2. The previous eight projected convex envelopes, with the exact means of r1 and r2, yield a lower bound for each l1 profile.

## Side-conditioned length-two path refinement

For a residual l1 profile, enumerate the count l0a on side A, l0b=l0-l0a. The low side sizes are la=a-ha, lb=b-hb. Bipartite edge sums give l1a=e-2l0a, l1b=e-2l0b, l2a=la-l0a-l1a, l2b=lb-l0b-l1b. Exclude negative counts or impossible high-neighbor capacities. Let j be the number of low paths of order exactly two. Each uses one endpoint per side; all other low paths use at least one of the l0 interior vertices, so max(0,l1/2-l0)<=j<=min(l1a,l1b). The longer paths and cycles have X=l0+l1-2j vertices and M=e-j edges.

Choose uniformly qA and qB high vertices on their respective sides; pA=qA/ha (zero if ha=0), pB=qB/hb. Let E be the number of intact length-two paths, V the number with exactly one endpoint forbidden, I the number of surviving original low isolates plus V, and R the number of forbidden endpoints on longer paths. The remaining longer low graph has exactly X-R vertices and M-R edges, since distinct endpoints of a path of order >=3 delete distinct edges. Thus its coefficient contribution together with the other low vertices is at least the coefficient of t^(k-qA-qB) in (1+2t)^E(1+t)^I f(X-R,M-R).

The exact conditional means are:
* E[E]=j(1-pA)(1-pB).
* E[I]=j[pA(1-pB)+(1-pA)pB]+l2a*C(hb-2,qB)/C(hb,qB)+l2b*C(ha-2,qA)/C(ha,qA).
* E[R]=(l1a-j)pB+(l1b-j)pA.
Zero binomial numerators are used when the corresponding isolate count is zero.

Enumerate E,I,R over their integer ranges, with min/max R from completely selected/unselected high sides. A necessary V-range is max(0,I-l2)<=V<=min(j-E,I). If one side selects no high vertices, no length-two path can lose both endpoints, so V=j-E. If one nonempty high side is fully selected E=0. If all high vertices are selected I=0; if none E=j,I=l2,R=0. If exactly one high vertex is unselected, all original isolates are forbidden and I=V. In addition the numbers of forbidden endpoints and original isolates are r1=2j-2E-V+R and r2=l2-I+V. The total selected high-degree incidence Dsel is between Dmin and Dmax, obtained separately on each side: if qA=ha the contribution is DA=m-2la exactly, otherwise at least 3qA; if qA=0 it is zero, otherwise at most DA-3(ha-qA); analogously for B. Hence r1+r2<=Dmax and r1+2r2>=Dmin (for the latter use the upper bound on V). When qA+qB=1 also r1+r2>=Dmin. All these conditions are necessary; the grid may contain unrealizable points, which only weakens the lower bound.

For each projected coordinate w1*E+w2*I-w3*R, w_i in 0..5 with gcd 1 and not all zero, take the minimum coefficient at each grid coordinate, then its lower convex envelope. Evaluate at the exact projected mean using rational interpolation rounded down after multiplying by C(ha,qA)C(hb,qB). A mean outside the grid range makes the profile impossible. When R is constant, directions with w3=0 suffice. Take the maximum of these bounds for each qA,qB, sum over all qA+qB<=k, and minimize over all feasible j,l0a. Combine with the earlier high/low bound by taking their maximum, then minimize over l1. This is a certificate solely using necessary integer profiles and exact Jensen inequalities.

## Replay and consequences

Run `python problems/path-extremal-zero-forcing/sims/check-coeff11-agent11.py 11 11` (Python standard library). Local replay passed with cutoff 53 and aggregate counts (8166,6714,94837,84706,10131): aggregate profiles tested, aggregate successes, subsequent side profiles tested, side Jensen successes, refined successes, respectively. All residual profiles pass; the finite-difference tail proves every larger order. The implementation uses bounded memoization caches, which do not change the calculation.

The universal result through eleven gives all coefficients for n<=24, and graphs with a fort of size <=13 since for k>=12 the sets avoiding such a fort suffice. The pointed stalled triple lemma of the coefficient-ten proof now gives a fort avoiding the marker of size <=13 in every split-prime leaf label of order <=16 (for order <=14 use the complement of the marker alone). The same German split-decomposition induction then yields the asserted order-16 bag result, including one hereditary exceptional prime. No unrestricted solution or verified original-problem count increment is claimed.

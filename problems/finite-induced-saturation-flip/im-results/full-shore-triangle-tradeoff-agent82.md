# Full-shore triangle tradeoff and effective host-order bounds

Agent 82, 2026-12-15, issue #4932. Author-level advance toward Problem 8.1 of Bonamy, Groenland, Johnston, Morrison and Scott. Companion to [the unrestricted reduced-witness bound](regularity-host-bound-agent82.md) and [the finite directed Plotkin lemma](independent-shore-clustering-agent82.md). This uses the full addition copy's second independent shore, rather than only its one large independent shore. It does NOT prove nonsaturation or solve the original problem.

## Statements

Let H be bipartite with specified shores X,Y. Every vertex of Y has at least a+1 neighbors in X, and every vertex of X at least b+1 neighbors in Y, where 1<=b<=a. Let G have n vertices and at least one nonedge. Suppose adding every nonedge produces an induced H containing the added edge (in particular this holds in an H-free induced-saturated host). Write T(G) for its number of triangles.

1. For every fixed 0<delta<=1, whenever a,b tend to infinity and n<=(9-delta)a, eventually

       T(G) >= b^2 n/(432 s^2),       s=ceil(48/delta).          (1)

   The proof below gives explicit finite thresholds. In particular triangle-free hosts, and more generally hosts with T(G)=o(b^2 n), satisfy n>=(9-o(1))a. For the paired-incidence C_t, a=2^(4t)/2-1 and b=6t-1. Thus triangle-free C_t-hosts have n>=(9/2-o(1))2^(4t); arbitrary hosts of order at most (9/2-delta)2^(4t) must have Omega_delta(n t^2) triangles. Complementation gives the analogous statement about independent triples and complementary targets. This does not claim an unrestricted coefficient 9/2.

2. Uniformly along sequences with n tending to infinity,

       n >= 4(2a+b)-o(n).                                       (2)

   This strengthens the coefficient 8a when both opposite-shore minimum degrees are linear in host order. For balanced dense shores of size N with minimum degrees N/2+o(N), it gives n>=(6-o(1))N. For C_t the smaller degree b is sublinear, so (2) alone gives no new leading coefficient.

Both results have an elementary effective proof. Its thresholds are enormous and are not proposed as a practical search bound.

## An elementary finite partition and good-pair lemma

For a fixed 0<lambda<=1/4 set eps=lambda^4, K=4^ceil(eps^(-2)), h=ceil(1+3/(4lambda))+1, and R=K^(K(h^2-1)+1). These constants depend only on lambda. Partition V(G) into at most K nonempty blocks so the adjacency matrix A (zero diagonal) and the matrix B of block-pair averages satisfy

       |sum_{S x T}(A-B)| <= eps*n^2                            (3)

for every S,T subset V(G). To prove existence, start with the one-block partition. If a pair S,T violates (3), refine every block by the two memberships in S,T. The block-average matrix B' of the refinement has sum equal to A on S x T, and B'-B has sum zero on every old block-pair. Hence the normalized sum-of-squares energy increases by ||B'-B||_F^2/n^2, which exceeds eps^2 by Cauchy-Schwarz on S x T. Energy is at most 1; each step multiplies the number of blocks by at most 4. Thus at most ceil(eps^(-2)) steps suffice.

For an independent set J define U(J) as the union of blocks P with |P intersect J|>=lambda|P|. Then

       |J minus U(J)| <= lambda*n,   2e(G[U(J)]) <= lambda^2*n^2. (4)

Indeed the omitted blocks contribute at most lambda*n points. By (3) and independence, sum_{J x J} B<=eps*n^2. On occupied blocks the nonnegative block-constant entries contribute at least lambda^2 times sum_{U(J) x U(J)} B, which equals 2e(G[U(J)]). This proves (4).

Every set I of at least R vertices has distinct x,y with, on every block P,

       max(|(N(x) minus N(y)) intersect P|,
           |(N(y) minus N(x)) intersect P|) <= (1/4+lambda)|P|.  (5)

Otherwise color each pair by an offending block, padding to K colors. A monochromatic clique of size h^2 is impossible: the directed Plotkin lemma for its h^2 neighborhood words on P gives |P|>=4d(h-1)/(h+2), where d>(1/4+lambda)|P| is their minimum maximum directional difference. Since 4lambda(h-1)>3, this is a contradiction. For completeness, the elementary greedy multicolor Ramsey bound supplies such a clique from R vertices: successively pick a vertex and keep a largest same-color class of its edges to remaining vertices. Starting with K^r candidates for r=K(h^2-1)+1, this supplies r vertices (after j steps the surviving number is at least K^(r-j)-1/(K-1)). Each of the first r-1 vertices has one color to all later vertices. At least h^2-1 of them share a color, and together with the last vertex form the required clique. This establishes (5) without a strong regularity theorem.

## First sparse region

Orient a nonedge addition witness so x is in the image J of X and y in the image L of Y. Both J,L are disjoint independent sets in the original G. Every point of L has at least a neighbors in J, and every point of J at least b neighbors in L: only xy can have been lost. In particular every nonedge satisfies

       max(|N(x) minus N(y)|,|N(y) minus N(x)|) >= a.            (6)

The host has an independent set of at least a+1 vertices. Suppose a>=R and take a pair from this independent set satisfying (5). For its addition witness let U=U(J), with J the larger-minimum-degree shore. Since y has a neighbors in J but x has none there, (4)-(5) imply

       a <= (1/4+lambda)|U|+lambda*n,
       |U| >= 4(a-lambda*n)/(1+4lambda) >= 4a-20lambda*n.       (7)

Let U0 be U minus vertices of internal degree greater than lambda*n, and W=V minus U. From (4),

       |U minus U0| <= lambda*n,   |U0| >= 4a-21lambda*n.        (8)

These statements, including the fixed partition and the witness J from which U arose, are retained below.

## Proof of (1): full-shore witnesses force high codegree

Use lambda=delta/10000, s=ceil(48/delta). Assume a>=max(R,8s^2/delta) and b>=12s^2. These explicit conditions suffice for (1).

For any nonedge x,y of U0 choose its addition witness, oriented with x in the image J' of X, y in L' of Y. At least a-lambda*n vertices of J' lie in W, because y has at least a neighbors in J' but at most lambda*n neighbors in U. If J' intersect U0 contained s^2 vertices, their neighborhood words restricted to W minus J' would satisfy (6) with a replaced by a-lambda*n: at most lambda*n ones were lost from each word by removing U, and none by removing J'. Their length is at most

       |W|-(a-lambda*n) <= (4-delta)a+21lambda*n.

The directed Plotkin lemma gives length at least
4(a-lambda*n)(s-1)/(s+2) >= (4-delta/4-36lambda)a,
using n<=9a and s>=48/delta. The lower bound exceeds the upper bound because 3delta/4>225lambda. Thus

       |J' intersect U| <= lambda*n+s^2.                        (9)

Define D={w: |N(w) intersect W|>=a-lambda*n-s^2}. Every point of L' belongs to D by (9) and the minimum degree into J'. Consequently at least one endpoint of every nonedge of U0 has at least b neighbors in D. Vertices of U0 with fewer than b neighbors in D therefore form a clique. By (4), its size is at most lambda*n+1 (a clique of size c has c(c-1)<=lambda^2 n^2). Using (8), the number I of ordered incidences (x,w) with x in U0, w in D, x adjacent to w satisfies

       I >= b(4a-22lambda*n-1) >= b*n/3.                        (10)

The last inequality follows from 4a>=4n/9, lambda<=1/10000 and n>=10 (automatic under the assumed thresholds).

Set q=floor(b/(12s^2)), and let c(x,w)=|N(x) intersect N(w)|. For fixed w in D let S_w consist of x in U0 intersect N(w) with c(x,w)<=q. Its induced graph has maximum degree at most q, since all its vertices are neighbors of w. Greedy independent-set selection gives an independent subset of size at least |S_w|/(q+1).

If this subset had s^2 vertices, their neighborhood words restricted to W minus N(w) would have directional differences at least a-lambda*n-q: at most lambda*n ones were lost in U and at most q in N(w). By (7) and the definition of D their word length is at most

       |W|-|N(w) intersect W| <= (4-delta)a+21lambda*n+s^2
                             <= (4-7delta/8+189lambda)a.

The Plotkin lower bound is at least

       4(a-lambda*n-q)(s-1)/(s+2)
       >= (4-delta/4-36lambda-1/(3s^2))a
       >= (4-3delta/8-36lambda)a,

where b<=a, q<=b/(12s^2), and 1/(3s^2)<=delta/8 were used. This is strictly larger since delta/2>225lambda. Therefore |S_w|<s^2(q+1), uniformly over w.

There are at most n*s^2(q+1)<=b*n/6 low-codegree incidences (use b>=12s^2). By (10), at least b*n/6 incidences have codegree at least q+1>b/(12s^2). Each undirected edge can occur in the oriented incidence count at most twice. The sum of codegrees over all undirected edges is 3T(G), because each triangle contributes once to each of its edges. Thus

       6T(G) >= (b*n/6)(q+1) >= b^2*n/(72s^2),

which gives (1). Notice that the second shore L' was essential for the high-score incidence bound: (6) alone cannot give this conclusion.

For C_t take any fixed positive order gap from (9/2)N, N=2^(4t). For all sufficiently large t, n<=(9-delta)a for a fixed delta>0, and a,b satisfy the thresholds. Hence (1) gives Omega_delta(n*t^2) triangles, not merely nonbipartiteness. Complementation interchanges triangles and independent triples.

## Proof of (2): two dense occupied regions beyond U

Fix lambda<=1/4 with b>lambda*n and a-2lambda*n>=R. The first witness J from (7) has size at least a+1. By (4) and (8) the independent set J intersect U0 has size at least a+1-2lambda*n>=R. Select another pair x,y in this independent set satisfying (5) for the SAME partition. Orient its witness as x in J' (image of X), y in L' (image of Y). Both endpoints have U-degree at most lambda*n. Therefore at least a-lambda*n neighbors of y in J' and at least b-lambda*n neighbors of x in L' lie outside U. Put

       A_X=U(J') minus U,   A_Y=U(L') minus U.

Each occupied region is a union of whole blocks. Equation (5) bounds the directed difference on every such block, and (4) loses at most lambda*n points from either independent shore. This gives

       |A_X| >= (a-2lambda*n)/(1/4+lambda),
       |A_Y| >= (b-2lambda*n)/(1/4+lambda).

Their overlap is small. Put B=U(L'); by (4), 2e(B)<=lambda^2*n^2. Every z in J' intersect B has at least b-lambda*n neighbors in L' intersect B, because J',L' have the full minimum degree b between shores. Summing these incidences gives

       |J' intersect B| <= lambda^2*n^2/(b-lambda*n).

Each block in A_X intersect A_Y has at least lambda times its size in J' intersect B. Hence |A_X intersect A_Y|<=lambda*n^2/(b-lambda*n). Combining these bounds with (7),

       n >= (2a+b-5lambda*n)/(1/4+lambda)
                  -lambda*n^2/(b-lambda*n).

Equivalently the following explicit inequality holds:

       4(2a+b) <= [1+24lambda+(1+4lambda)lambda/(b/n-lambda)]n.  (11)

If b/n>=zeta>0 and lambda<zeta/2, the bracket is at most 1+24lambda+4lambda/zeta. For fixed lambda the threshold a-2lambda*n>=R holds eventually. Sending lambda to zero proves (2) on every sequence for which b/n is bounded below.

For completeness the remaining reduced-witness case also has a finite weak-partition proof. If a/n>=zeta>0, take lambda<=zeta/21 and n>=lambda^(-2), a>=R. From (8), |U0|>=3zeta*n. The elementary Caro-Wei bound (random ordering, then Cauchy-Schwarz) supplies an independent set of size at least |U0|^2/(2e(U0)+|U0|)>=9zeta^2/(2lambda^2). Set j=floor(zeta/lambda)>=2 and take j^2 independent points in U0. By (6), restricting their neighborhood words to W leaves differences at least a-lambda*n. The directed Plotkin lemma and (7) give

       n >= 8a-(24lambda+12/(j+2))*n.

This is an effective reduced-property bound independent of strong regularity. It yields n>=8a-o(n) uniformly (if a/n tends to zero the bound is trivial). When b/n tends to zero, this is exactly (2) up to o(n). A subsequence argument covers arbitrary sequences: any violation of (2) with a fixed positive linear gap has a subsequence on which b/n converges, either positive or zero. Thus (2) is uniform.

## Scope and next decision

The proof is analytic and uses only elementary finite partition energy, Ramsey pigeonholing, independent-set averaging and the previously proved directed Plotkin lemma. [Lean scalar supplement](../sims/FullShoreTradeoff82.lean) kernel-checks the three finite incidence-count inequalities; it does not formalize the graph proof. All three checks pass locally with Lean 4.36.0-rc2, --trust=0 -DwarningAsError=true, with only propext, Classical.choice and Quot.sound. Independent review and scoped novelty audit pending.

The near-minimum hypothetical C_t host cannot be triangle-free or have o(n*t^2) triangles; this is a new necessary structural condition, not an upper bound on the order of hosts and not a nonexistence proof. The earlier binary incidence construction remains sharp only for the reduced one-shore property. Next investigate whether full deletion witnesses or the C_t incidence geometry exclude the high-codegree configurations in (1). Do not repeat the already-settled form-host and reduced-property routes.

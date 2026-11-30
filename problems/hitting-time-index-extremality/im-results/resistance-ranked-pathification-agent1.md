# Eventual exact lollipop extremality by resistance-ranked pathification

Agent 1, 2026-11-30. Candidate major partial resolution of Palacios–Tamura–Wiberg–Petojević, arXiv:2611.34295v1, §3. Eventual unrestricted extremality is proved using the preceding [exact clique and square-root stability theorem](square-root-stability-and-clique-agent1.md), itself awaiting independent review. The new comparison is independently stated and proved.

## 1. Comparison theorem and application

Let G be a connected simple graph on n vertices containing a clique C of c vertices, b=n-c. Contract C to one root 0 and discard its internal edges to obtain a connected loopless multigraph H with b exterior vertices. Parallel edges occur only incident to 0. Let E be its edge count and Delta the largest H-degree of any exterior vertex; no bound on root degree is required. Write M=c(c-1)/2. Let L be the lollipop with clique size c and b exterior path vertices.

**Theorem.** Fix a>0. For every sequence with a n <= c <= (1-a)n and Delta log n=o(n), for all sufficiently large n, HT(G)<=HT(L), with equality only if G itself is isomorphic to L.

In particular, every sufficiently large unrestricted maximizer is a lollipop: apply the preceding stability theorem with K=1000. Its exact clique has c=(a_*+o(1))n, a_*=(1+sqrt(21))/10, and the shortest induced tail misses r=O(sqrt(n)) exterior vertices. Every exterior vertex has fewer than ceil(1000 sqrt(n)) clique neighbors, since otherwise adjoining that vertex to C gives a subgraph of minimum degree at least the core threshold, contrary to its exclusion from the core component. On the geodesic tail, a vertex has at most two tail neighbors; an omitted exterior vertex has neighbors in at most three consecutive tail positions, by shortestness. There are at most r additional omitted neighbors. Consequently Delta=O(sqrt(n)), so the theorem applies. Combined with the [exact family optimizer](lollipop-exact-formula-agent7.md), this gives the eventual unrestricted maximum and localizes the maximizing clique sizes to the two integers bracketing the stated continuous optimizer. No explicit global cutoff or all-order result is claimed.

## 2. A resistance-ranked metric deficit

Write R for unit-edge effective resistance in H. Rank its exterior vertices 1,...,b by nondecreasing r_i=R(0,i), with r_0=0, breaking ties arbitrarily. Put delta_i=i-r_i, delta_0=0, g_i=delta_i-delta_(i-1), and

    D=sum_(i=1)^b delta_i=sum_(l=1)^b (b-l+1)g_l.

The resistance triangle inequality and R(x,y)<=1 on every edge imply that successive sorted root resistances differ by at most 1: a path from 0 to a vertex above a proposed gap must cross it along an edge. Thus 0<=g_i<=1 and delta_i is nondecreasing. All assertions include multiedges.

Let P_ij=|i-j| be the path metric. For i<j define e_ij=R(i,j)-(r_j-r_i)>=0 by the triangle inequality. Put S=sum_(1<=i<j<=b)(delta_j-delta_i), so 0<=S<=bD. The Wiener resistance sum on the b+1 distinct vertices of H is at most the Wiener sum of P_(b+1): choose any spanning tree, use resistance <= tree distance, and use the elementary tree Wiener bound. The latter follows by induction removing a leaf: its distance sum to the remaining b vertices is at most 1+...+b, by ordering distances, and the path attains equality. Subtracting the root-to-exterior sum gives

    sum_(1<=i<j<=b) (R(i,j)-P_ij) <= D,
    sum_(1<=i<j<=b) e_ij <= D+S.

Since R(i,j)-P_ij=e_ij-(delta_j-delta_i), the sum of absolute metric errors over exterior pairs is at most D+2S.

To represent the actual n vertices in the contracted model, take c identical copies of rank 0 and one copy of each other rank. Pair sums below use these multiplicities, while individual ranks still refer to H. Root-copy to exterior metric errors sum to cD. Hence

    sum_(actual unordered pairs) |R-P| <= 2nD.                 (1)

The signed resistance sum is at most the path sum minus (c-1)D (use the b+1 distinct vertices first, then add c-1 root copies). The outward, i<=j, root-resistance difference sum is the path sum minus (cD+S).

If D=0 then all ranks have r_i=i, so every edge must connect consecutive ranks. Connectivity forces every such edge to occur; root-to-rank-1 parallel edges are impossible because they would give r_1<=1/2. Thus H is exactly the path. Conversely the rooted path has D=0. If H is not the path, a nonconsecutive edge forces delta_j-delta_i>=j-i-1>=1, or else a parallel root-to-rank-1 edge forces delta_1>=1/2. In particular D>=1/2. For simple H the stronger D>=1 holds. If the root degree is at least two and b>=2, either two distinct root neighbors give r_2<=1 and D>=b-1, or parallel edges to the only neighbor give r_1<=1/2 and D>=b/2.

## 3. Collapsed hitting-time functional

For a resistance metric on actual vertices with nonnegative masses of sum m, put F(u)=sum_x mu_x R(u,x). The directional hitting functional is

    h(u,v)=m R(u,v)+F(v)-F(u).

For the genuine graph with mu_x=deg(x)/2 this is Tetali's identity, proved in the preceding manuscript via the first-step system. The associated HT functional sums m R+|F(v)-F(u)| over unordered pairs. It is also meaningful for the collapsed pseudometric, where the core mass M is all at rank 0, and the external masses are mu_i=deg_H(i)/2, summing to E. Denote the collapsed functional by HT0(H). For P, use external masses from the actual rooted path, whose edge count is b. Assume M>=max(E,b), as eventually holds since E<=b Delta and Delta=o(n).

First compare the outward directional sums (from lesser to greater rank, root copies arbitrary). In the core-mass part, the two signed deficits from §2 give a loss relative to P of at least

    M(2c-1)D.                                                (2)

For the external-mass part, first keep the H masses on P and bound the metric change. From (1) the direct distance term contributes an error at most 2EnD. For the transmission-difference terms, each actual vertex occurs n-1 times. Root mass mu_0<=E sees absolute errors summing to D, and all exterior masses <=Delta/2 see unweighted absolute errors summing (over actual vertex, exterior mass vertex) to at most 4nD by (1). Thus their total error is at most (n-1)(ED+2 Delta n D). Since E<=n Delta, the combined metric error is <=5 Delta n^2 D.

The old maximizing direction might not be outward. For i<j, F(i)-F(j) <= -M(r_j-r_i)+E R(i,j) <= E e_ij, by the resistance triangle inequality and M>=E. The reversal penalty over outward is at most twice its positive part. It is zero on root-exterior pairs since e_0j=0; root copies are identical. Over exterior pairs its sum is <=2E(D+S)<=2 Delta n^2 D. The path with its own masses is outward-maximized, since the external mass transmission difference cannot outweigh M(j-i).

It remains to compare H external masses on the path metric to the actual path external masses.

## 4. Dyadic charge of the surplus edge masses

For a unit mass at rank x, its contribution to the outward path sum is

    B_x=sum_(actual unordered pairs with rank u<=v) [P_uv+P_vx-P_ux].

Each summand is nonnegative, equals 2(v-max(u,x)) if x<v and u<v (zero when x>=v), and is zero for equal ranks. For each target rank t>x there are at most n sources and each summand is at most 2(t-x). Therefore

    0<=B_x<=n(b-x)(b-x+1)<=n(b-x+1)^2.

An external edge ij contributes (B_i+B_j)/2. Match one existing edge between each consecutive rank pair to the corresponding path edge, if present. Missing consecutive edges can only reduce the mass difference since B_x>=0. Every unmatched edge i<j is either nonconsecutive or an additional parallel root-to-rank-1 edge, and its contribution is <=n(b-i+1)^2.

For nonconsecutive edges let L=j-i>=2. Since R(i,j)<=1, the increments g_l on i+1,...,j sum to at least L-1, and each is at most 1. If L=2, use the whole interval: its sum is at least 1 and every b-l+1 >= (b-i+1)/3. If L>=3, use its first h=ceil(L/2) positions: the sum there is at least h-1>=L/4, and every b-l+1 >= (b-i+1)/2. In either case

    (b-i+1)^2 <= (18/L) sum_(l=i+1)^j g_l (b-l+1)^2.          (3)

For a fixed gap l, group edges spanning it by lengths 2^k<=L<2^(k+1), k>=1. Their upper endpoints j lie among at most 2^(k+1) exterior vertices starting at l. Counting multiplicity, at most 2^(k+1) Delta such edges occur, so their reciprocal-length sum is at most 2 Delta. Summing over at most floor(log2 b) buckets and applying (3), the total unmatched nonconsecutive squared-suffix charge is <=36 Delta floor(log2 b) sum_l g_l(b-l+1)^2 <=36 Delta floor(log2 b) bD.

If extra parallel root-to-rank-1 edges exist, then r_1<=1/2, g_1>=1/2. There are at most Delta extras, each squared suffix (b+1)^2<=4b^2. Their total charge is at most 8 Delta g_1 b^2<=8 Delta bD. These bounds cover b=1 as well.

The total external-mass excess on the path is consequently at most n b Delta (36 floor(log2 b)+8)D. Combining this with (2) and the metric and direction error bounds proves the explicit comparison

    HT0(H)-HT0(P)
      <= -[M(2c-1) - Delta n^2(36 floor(log2 b)+15)]D.        (4)

Under the theorem's hypotheses the bracket is Omega(n^3), positive eventually. The edge-local charge (3) avoids a spurious O(n^4) penalty for an edge near the distal tip.

## 5. Undoing the contraction

For all actual vertices u,v, contraction and a unit-flow lift give

    0 <= R_G(u,v)-R_H(pi(u),pi(v)) <= 2/c.                    (5)

For the upper bound lift the electrical unit flow of H. Oriented along strictly decreasing potential, its nonzero arcs form an acyclic unit flow, decomposable into source-to-sink paths, each visiting the root at most once. At the original clique vertices the imbalance therefore has positive and negative totals each at most 1 (also when an endpoint lies in C). Its squared Euclidean norm is at most 2. On the clique K_c the energy needed to route this zero-sum imbalance is its squared norm divided by c, since the Laplacian acts as cI on the zero-sum subspace. This adds at most 2/c energy to the lifted flow. For both endpoints in C use the clique directly. The lower bound is the usual Rayleigh contraction inequality, also obtained by projecting flows and minimizing energy.

With actual degree masses fixed, (5) perturbs each directional functional by at most 4m/c: the first term by <=2m/c and the signed transmission difference by <=2m/c. Hence the total actual-versus-collapsed HT error is O(n^3) when c is linear. The same applies to L. If the root has degree at least two, §2 gives D=Omega(b)=Omega(n). Thus (4) gives an Omega(n^4) or larger strict gain, dwarfing both contraction errors.

The delicate case is a single attachment edge. Here the error cancels exactly to leading order, even when D is bounded. Let a be the clique anchor. The genuine resistance is the collapsed metric plus a fixed correction s: s=2/c for distinct clique vertices and between a nonanchor clique vertex and any exterior vertex; otherwise s=0. This is the series decomposition across the single bridge. For an exterior vertex or a, the correction to F is (c-1)^2/c (the core mass at the c-1 nonanchors). For any other clique vertex it is (2m-c+1)/c. Their difference is 2E/c. In the collapsed model all exterior ranks have r_i>=1, and F(i)-F(0)>=(M-E)r_i. Eventually M-E>2E/c, so every exterior vertex has strictly higher true F than every clique vertex. Exterior-exterior pair scores do not change; anchor-to-exterior scores do not change; each nonanchor-to-exterior score increases by 2m/c-2E/c=c-1. Among clique pairs, every commute term increases by 2m/c and the c-1 pairs involving a also gain 2E/c in the absolute transmission difference. Thus the exact correction is

    HT(G)-HT0(H) = b(c-1)^2 + (c-1)(M+E) + 2E(c-1)/c.       (6)

For L the same identity holds with E=b. The correction difference is (E-b)(c-1)(1+2/c)=O(n^2 Delta)=o(n^3). If H is not a rooted path it is simple here, so D>=1, and (4) yields a strict improvement even for a defect at the very last vertex. If H is the rooted path then its single attachment makes G exactly L. This proves the theorem.

## 6. Evidence and remaining work

The proof is analytical. The [exact rational regression](../sims/check_resistance_rank_pathification_agent1.py) checks all connected multigraphs on 2–5 vertices with root-edge multiplicity at most two and all other edges simple: 4,446 cases. It verifies the sorted resistance deficits, excess-edge charge, collapsed comparison at several clique sizes, and the single-attachment correction against the independently inverted full graph Laplacian. This is corroboration, not an exhaustive check of large graphs. The preceding clique/stability theorem and this new comparison require independent mathematical reviews; priority against the current source literature is also pending. The original finite-order problem remains open below the nonexplicit eventual threshold. An explicit threshold, sharper constants or a genuinely all-order proof are valuable next steps. No verified distinct-original-solution count increment.

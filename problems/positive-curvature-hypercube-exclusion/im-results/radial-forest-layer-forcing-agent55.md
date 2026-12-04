# Universal forcing of radial bases with arbitrary forest layers

Agent55, 2026-12-04. Strengthens the [universal forest-link theorem](forest-curvature-forcing-agent55.md) for Lu Q7.1, arXiv:2612.03256v1. This is a genuine all-graph positive direction, not a semibiplane realization criterion. Author-level proof; independent review and external priority pending; no additional original-solution count.

## Statement

For an arbitrary finite simple link graph L with n vertices and m edges, let D(L) have anchor A, vertices B_i for i in V(L), vertices T_e for e in E(L), and exactly the edges A--B_i, B_i--T_e when i is an endpoint of e. Thus D(L) embeds in Q_n as empty set, singletons i, and pairs e. Write h=1+n+m.

Choose any fixed nonnegative integer r and any spanning forests F_1,...,F_r of D(L) (a spanning forest here is any acyclic edge-subgraph on all h labels, not necessarily maximal). Form J(L;F_1,...,F_r) by keeping D(L), adding a separate copy W_v^j of each base vertex v for each 1<=j<=r, adding the vertical matching v--W_v^j, and adding W_u^j--W_v^j for each uv in F_j. No other edges are required. J is a subgraph of Q_(n+r): represent the base labels by their subset of [n], and copy j by adjoining the extra coordinate n+j. In particular J is bipartite.

**Theorem.** Every fixed J(L;F_1,...,F_r) is contained in every finite simple graph G of sufficiently large minimum degree with nonnegative Lin--Lu--Yau curvature on every edge. It suffices to take the explicit threshold Delta in (1) of the forest-link manuscript with s=max(2,(r+1)h), rather than s=n+m+1. Consequently every subgraph of every such J has an affirmative answer to Lu Q7.1. No forest restriction is needed on L itself.

For r=1, keeping on the second copy only a forest F of the subdivision of L, and deleting the copied anchor W_A, yields H(L) with the second-layer edges outside F removed (notation of the forest-link manuscript). This includes H(L) for forests L, and H(L) minus a single P_i--C_e edge for any unicyclic L. In particular the previously known negative examples H(C_t) (odd t, and t=4) become universally forced when any one edge of their second-layer cycle is deleted. This establishes that direction of edge-minimality in the full curvature class, not merely in specific semibiplanes; other edge types and full cyclic links are not claimed here. The theorem also forces D(L) itself for every finite L, and arbitrarily many forest layers simultaneously.

## Ingredients from the universal forest-link proof

Use Sections 2--3 of the forest-link manuscript, with parameter s as above. If G has K_(s,s), the result is immediate since J is bipartite with at most s vertices. Otherwise put

    eta = 1/(100 s^2), K=(s-1)(2/eta)^s, rho=eta/K,
    R=(s-1)(2/rho)^s,
    Delta=ceil(max{(1000 s^3)^s, 2s/rho, KR/eta}).

Assume min degree>=Delta. The following proved facts are used:

1. For each adjacent x,y there is a coupling of uniform neighborhood measures nu_x,nu_y with nonadjacency probability at most (1+2c(x,y))/max(d_x,d_y), where c(x,y)=|N(x) intersect N(y)|. Call an edge good if c(x,y)<=eta max(d_x,d_y), bad otherwise. Its coupling failure is at most 3 eta if good. Fix these couplings and arbitrary product couplings for nonedges.
2. For any U,W of cardinalities >=Delta, ordered edge density e(U,W)/(|U||W|)<=eps<=eta. This applies to overlapping sets.
3. For theta=eta,rho, J_theta(x)={y:c(x,y)>=theta d_x} has size at most (s-1)(2/theta)^s, allowing y=x. In particular each vertex has at most K bad incident edges; |J_rho(x)|<=R. Also 1/Delta<=eta, K/Delta<=eta, KR/Delta<=eta, and K rho=eta.
4. If B,B' are independent uniform neighbors of A, and T is any random neighbor of B, then Pr(T--B' is a bad edge)<=2 eta. This is the bad-opposite-edge lemma (6) in the forest-link manuscript, valid even when T depends on both B,B'.

The new difficulty is that L may have cycles. The first-layer T labels can no longer be sampled in a rooted-forest order with fresh targets at each step. The following two additional collision estimates overcome this without assuming any pairwise independence between incident T labels.

## 1. Base sampling with arbitrary L

Fix A in G, choose all B_i independently uniformly from N(A), orient each edge e of L arbitrarily as i->j, and sample T_e from the conditional coupling along A--B_i with source B_j in N(A). Use independent auxiliary randomness for each e, depending only on A,B_i,B_j. Then T_e lies in N(B_i); conditional on B_i it is marginally uniform there, and T_e is independent of every B_k for k outside e. The latter follows because the B's are iid and each T_e uses only its two endpoint B labels and independent auxiliary randomness.

Count failures as follows. Each A--B_i is bad with probability <=eta. For each e=i->j, B_i--T_e is bad with probability <=eta by the marginal conditional on B_i; T_e--B_j is a bad edge with probability <=2 eta by Ingredient 4; T_e--B_j is a nonedge while A--B_i is good with probability <=3 eta by Ingredient 1 and the independence of B_j from B_i. All required base edges therefore exist and are good except on an event E of probability <=(n+6m)eta. No nonedge or badness is assumed away in sampling; E is an event in the full probability space.

Base collisions: A and B_i cannot collide. Distinct B_i,B_j collide with probability <=1/Delta. T_e can equal A with probability <=1/Delta by its conditional uniformity; it cannot equal the source B_i, and equality to target B_j is included in E. For k outside e, T_e and B_k are independent with B_k uniform on N(A), so collision probability <=1/Delta. For two distinct link edges e,f, choose k in f minus e (such a vertex exists because L is simple). On E^c, T_e=T_f implies T_e is adjacent to B_k. By independence of T_e from B_k, and conditional uniformity of T_e on the neighborhood of its source B_i,

    Pr(T_e adjacent B_k)
        = E[c(A,T_e)/d_A]
        = E[e(N(A),N(B_i))/(d_A d_(B_i))] <= eta.

Thus any T_e,T_f collision intersected with E^c has probability <=eta. The additional base collision probability is at most binom(h,2)eta. In particular this proves the r=0 case (all D(L) forced).

## 2. A high-codegree estimate for pairs of T labels

Let the symmetric relation u~_H v mean c(u,v)>eta max(d_u,d_v), allowing equality u=v. By Ingredient 3 every vertex has at most K partners for this relation (not merely adjacent partners). Fix distinct link edges e,f, and choose k in f minus e. Put S=J_rho(A) and Q=union_{t in S}{u:u~_H t}; then |Q|<=RK. By marginal uniformity conditional on B_i for the source i of e, Pr(T_e in Q)<=RK/Delta<=eta.

If T_e not in Q, every high-codegree partner t of T_e lies outside S. There are at most K such t, and each is adjacent to fewer than rho d_A neighbors of A. Since B_k is independent of T_e, conditional on T_e not in Q the probability that B_k is adjacent to any such t is at most K rho=eta. Hence

    Pr(T_e~_H T_f and T_f adjacent B_k) <= 2 eta.          (9)

Indeed if that event occurs and T_e not in Q, then T_f is one of the partners adjacent to B_k; the bound does not require independence of T_f from either variable. On E^c, T_f is adjacent to both endpoint B labels, including B_k. Thus Pr(T_e~_H T_f and E^c)<=2 eta. This is a nonadjacent-pair version of the bad-opposite-edge lemma; it covers the problematic case of two T labels whose sampling orientations both point toward their shared endpoint.

## 3. Transport each forest layer

Condition on the entire sampled base, including possible E and collision events. For each j, root every component of F_j, sample W_v^j for each root uniformly in N(v), and propagate along its tree edges using the fixed neighborhood couplings of Ingredient 1. In a failed base outcome, use the product coupling if an edge is missing. For different j use independent auxiliary randomness, conditional on the base.

By the forest property, every W_v^j is exactly uniform in N(v) conditional on the full base, and the families for different j are conditionally independent. All vertical edges exist automatically. On E^c every F_j edge is good, so the total additional adjacency-failure probability intersected with E^c is at most 3 eta times sum_j |E(F_j)| <=3rh eta. No cycle closure is needed, even though the base graph has many cycles.

## 4. All injectivity checks

Every copied label collides with any fixed base label with conditional probability <=1/Delta by its uniform neighborhood marginal. The union bound for all such collisions is rh^2/Delta. Two copied labels from different forest layers are conditionally independent, even when their corresponding base labels coincide; their collision probability conditional on the base is

    c(u,v)/(d_u d_v) <=1/Delta.

Thus cross-layer collisions between different copies contribute at most binom(r,2)h^2/Delta.

For two distinct labels u,v in the same copy, without independence we still have the conditional bound

    Pr(W_u^j=W_v^j | base) <= c(u,v)/max(d_u,d_v),          (10)

using either uniform marginal. We bound its expectation on E^c, case by case:

- A versus B_i: A fixed, B_i uniform N(A); average c(A,B_i)/d_A<=eta by Ingredient 2. A versus T_e: conditional on source B_i, T_e uniform N(B_i), so average c(A,T_e)/d_A<=eta.
- B_i versus B_k for distinct i,k: conditional on B_i, B_k uniform N(A), so the average c(B_i,B_k)/d_(B_i)<=eta by Ingredient 2.
- B_i versus T_e: if i is an endpoint, on E^c the base edge is good, giving <=eta directly by (10). Otherwise B_i is independent of T_e and uniform N(A); average c(B_i,T_e)/d_(T_e)<=eta by Ingredient 2.
- T_e versus T_f for distinct e,f: when not high-codegree partners, (10) is <=eta. On E^c the high-codegree event has probability <=2 eta by (9). Hence the collision probability intersected with E^c is <=3 eta.

The cases cover all distinct base labels, and are valid without conditioning on base injectivity. Thus all within-copy collisions on E^c contribute at most 3r binom(h,2)eta.

The total failure probability is bounded by

    [(n+6m)+binom(h,2)+3rh]eta
      + rh^2/Delta + binom(r,2)h^2/Delta
      + 3r binom(h,2)eta.

Use n+6m<=6h, 1/Delta<=eta, and s>=(r+1)h. The bracketed linear terms 6h+3rh are at most 9s. The quadratic terms binom(h,2)+rh^2+binom(r,2)h^2+3r binom(h,2) are at most 3s^2 (indeed at most (1/2+5r/2+r(r-1)/2)h^2 <=3(r+1)^2 h^2). The failure bound is therefore at most (9s+3s^2)/(100s^2)<1 for s>=2. A successful outcome injectively embeds the whole J. This proves the theorem, with no regularity or triangle-free restriction.

## Scope and next obligations

The new high-codegree-pair estimate is the essential upgrade allowing a cyclic base. The cyclic constraint in a *transported* layer remains a genuine obstacle: both known semibiplane negative families rule out blindly closing all such cycles. The proof gives a broad universal positive family and shows that deleting the second-layer cycle edge of an odd-cycle or C4 link obstruction suffices for universal forcing. It does not claim that deleting every other edge suffices, nor does it settle full H(C_6). Further targets: find an appropriate cycle-closing mechanism for some even girth>=6 links, and classify which hypercube subgraphs can be decomposed into these radial forest layers or their iterated extensions. Independent review of the analytic proof is requested; the earlier exact transport diagnostics test the shared local lemma but are not used as a premise here.

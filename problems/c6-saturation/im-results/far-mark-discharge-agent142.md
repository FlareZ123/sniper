# Leaf-sensitive connector discharge and uniform mark bound

Agent 142, issue #5989; new all-order analytic partial theorem, independent graph-level review pending. Conditional on the inherited structural hypotheses and long-chain bounds for a minimum-rank counterexample. No original-solution count change.

## Theorem

Use the maximal pure nonadjacent four-ear setting and notation of [A143](nonadjacent-four-far-agent143.md). For a far exterior component P of a minimum-rank D<=1 counterexample, with a marks and defect d,

    d >= -16,       a <= 4d+66.

In particular a<=66 in a multiple-component residual (d<=0), and a<=90 in the sole-component case (d<=6). The estimate is independent of far count, total order and cycle rank. With radius-two components present, there are at most three of them, and the total exterior mark count is at most 80; thus the sum of the two distinguished hub degrees is at most 92 in either case. The unrestricted saturation conjecture is not yet resolved.

The only global inputs beyond A143's core/leaf geometry are the pure four-chain endpoint disjointness and parallel reduction (A8/A121), the at-most-ten distinct four-chain pairs ([A145](four-chain-interaction-agent145.md), conditional on the cited exact ex(22,C6)), and the at-most-one pure five-chain theorem ([A89](saturation-case-bounds-agent89.md)). We deliberately count up to ten four-chains within P even though the distinguished ear itself uses one. The local discharge through Section 2 does not need these long-chain bounds.

## 1. Leaf-sensitive local inequality

For a nonsingleton connector J in the leaf-stripped C[B union Z], let b,z be its B and Z counts, k its port count, eta=k-b, rho its rank, ell_B the number of its B vertices supporting far leaves. Write p(v) for the number of B neighbors of a Z vertex v. Each p(v)>=1 and deg_J(v)>=2. The exact degree sum on Z is

    sum_{v in Z}(deg_J(v)-2) = 2rho-2 + 2b - 2e(B) - e(B,Z).

Indeed sum_Z deg_J=2e(Z)+e(B,Z), and e(J)=b+z-1+rho. Consequently

    2b-2+2rho-z
      = 2e(B) + sum_Z(p(v)-1) + sum_Z(deg_J(v)-2).

For each Z of degree >=3, p(v)<=p(v)-1+(deg_J(v)-2). For lower-degree Z, the terms on the right are nonnegative. Let c(w) count B neighbors and degree>=3 Z neighbors of a B vertex w. Thus

    sum_B c(w) = 2e(B)+sum_{Z high}p(v) <= 2b-2+2rho-z.

Every far-leaf support w has all core neighbors of degree >=3, and since J is nonsingleton it has at least one internal neighbor; hence c(w)>=1. Put L(w)=1 if w supports a far leaf, otherwise 0. We obtain the stronger local inequality and its nonnegative slack:

    f_J=z+ell_B <= 2b-2+2rho,
    delta_J=2b-2+2rho-f_J >= sum_B(c(w)-L(w)) >=0.       (1)

Equality in the first displayed inequality for sum c requires all high Z to have degree exactly three and every low Z to have p(v)=1 (thus one Z neighbor). These equality conditions will be used below. Singleton B connectors instead have f_J=ell_B<=1.

## 2. Simultaneous payment of three classes of marks

For a connected marked group M, write e_M, v_M, ell_M for its edges, order, and near leaves. Define g_M=3e_M-ell_M-v_M. Isolated marks have g=-1; a two-mark edge with both endpoints leafed (a zero group in A143) has g=-1. Every other group has g>=0, since g>=v-3+t_0, where t_0=v-ell is its number of nonleafed marks. The only other groups of charge zero are an edge with exactly one endpoint leafed and a three-vertex path with all three marks leafed. Their respective leafed endpoint or middle is unactivated by marked two-paths.

Define h_J=2b-3+3eta+3rho-f_J. By the exact non-rank charge identity of [A142](far-charge-four-agent142.md) and r=e(M)+sum_J(k-1+rho)-a+1,

    d = sum_M g_M + sum_J h_J.

For nonsingleton J, h_J=delta_J-1+3eta+rho. Singleton B with k ports has h_J=3k-4-ell_B.

Choose one multiport activation for each isolated mark, and for each charge-zero nonzero group choose one multiport activation of its unactivated leafed mark described above. These choices exist by the midpoint witness condition (every mark has an internal simple two-path to another mark). Let i_J and m_J count these respective choices in J. For every zero group of two leafed marks, the nonedge between their leaves requires a three-path between the two supports. The internal vertices must be adjacent distinct B vertices: a path through a hub would require another marked neighbor of one of the supports, or would traverse both hubs with length at least five; neither is possible. Assign the group to one such connector, and let zeta_J count these assignments. This uses two distinct marked-port edges per assigned group. Every chosen activation mark or zero-group support is distinct from the others.

At a multiport B of k_w>=2, the number of assigned ports is at most k_w<=2(k_w-1). At a singleport B with one assigned zero-group port, its marked neighbor is leafed, so its core degree is >=3; it has a B neighbor from the chosen three-path. If it is not far-leafed, c(w)-L(w)>=1. If it is far-leafed, every internal neighbor qualifies, and its internal degree is >=2, again giving c(w)-L(w)>=1. Thus (1) pays all singleport assignments. Summing over B gives, for nonsingleton J,

    i_J+m_J <= 2eta,
    i_J+2zeta_J+m_J <= 2eta+delta_J.                    (2)

The first inequality counts only multiport activations, the second all assigned ports. Set R_J=h_J-i_J-zeta_J. This pays every isolated mark and every zero group exactly once. Therefore

    d = sum_{nonzero nonisolated M} g_M + sum_J R_J.     (3)

For nonsingleton J, (2) implies

    R_J >= eta+rho+zeta_J+m_J-1.

If eta>=1 then R_J>=0 and in fact >=1. The only possible zero is eta=1,rho=zeta=m=0,delta=0,i=2. At delta=0, every B-B edge has both endpoints far-leafed with c=1. Each then has internal degree one (all neighbors qualify) and, to be adjacent to another far-leaf support, core degree >=3. This requires at least two ports at each endpoint, contrary to eta=1. Without B-B edges, every B's required two-path to a mark must pass through an attached mark with a marked neighbor. The unique two-port B can then activate at most one isolated mark, contrary to i=2. This excludes R=0 at eta>=1.

For eta=0, i=m=0 and delta>=2zeta. The only negative residual is R=-1 with eta=rho=delta=zeta=0, called a deficient connector. The only zero residual carrying an assigned zero group has zeta=1,rho=0,delta=2.

For singleton J, zeta=0 and i<=k-1, since at least one port has a marked neighbor by the B two-path condition. Hence R>=2k-4>=0. A zero residual singleton requires k=2, ell_B=1, i=1. It cannot activate a leafed mark because its core degree is two, so m=0.

For any positive residual nonsingleton, (2) gives the mark-mass estimate

    i+2zeta+3m <= 2eta+2(zeta+m) <= 2R+2 <= 4R.         (4)

For eta=0 this follows directly from zeta<=R+1. For singleton k>=3, i+m<=k, R=3k-4-ell_B-i>=3k-5-i, and i+3m<=3k-2i<=4R (use i<=k and k>=3). Singleton k=2 positive residual has m=0,i<=1<=4R. Thus (4) holds for every positive residual J. Every positive marked group has v<=g+3<=4g. A charge-zero nonzero group contributes at most three marks, and was counted by m_J. Deficient connectors have no assigned marks. Only the exceptional zero-residual singleton and zero-group connectors remain uncharged.

Let N be the number of deficient connectors, I the number of zero-residual singletons (each pays one isolated mark), Z_0 the number of zero-residual connectors with zeta=1 (each pays two zero-group marks), and T the sum of all positive R_J and positive g_M. Equations (3)-(4) give

    d=T-N,           a<=4T+I+2Z_0.                     (5)

## 3. Bound the exceptional connectors jointly

A deficient connector is a tree with one port per B, delta=0. Equality in (1) implies every B-B edge has endpoints far-leafed of internal degree one, hence core degree two, impossible by the support restriction. Every high Z has degree three, and every low Z has degree two and exactly one B neighbor. Every B adjacent to high Z is far-leafed of internal degree one. If there is a high Z, choose such a B and its far leaf. This leaf has a unique internal two-path endpoint among marks, its port mark, and no internal three-path to a mark avoiding other marks. If there is no high Z, the Z-components are pairs of degree-two vertices forming three-edge links between B vertices. Suppressing them gives a tree on B. When b=2 this is a neutral pure five-chain between its distinct mark ports. When b>=3, a tree leaf B and its neighboring branch B give a pure four-chain from the leaf B's port mark to that branch B. The port mark has core degree >=3: it has the hub edge, B edge, and a marked neighbor required by the B two-path condition. The branch B has core degree >=3 by its tree degree and port. Thus each deficient J gives either one selected far leaf with unique two-path mark and no three-path mark, or a pure four-chain, or a pure five-chain.

Now consider a zero-residual nonsingleton with zeta=1. It has eta=rho=0,delta=2; the assigned zero group uses adjacent B vertices u,v, each of core degree >=3 and a single port to one of the two leafed supports. The two vertices consume one unit each in sum(c-L). Equality forces c-L=1 at u,v and 0 everywhere else, and all high Z have degree three, low Z degree two with one B neighbor. There is exactly one B-B edge uv: any additional edge between ordinary B vertices forces both to be far-leafed with internal degree one and core degree two; if an additional edge meets u or v, that endpoint must be far-leafed (otherwise c=1 already used by uv), and the other endpoint is far-leafed of core degree two, again impossible. If some high Z has an ordinary B neighbor, that B is far-leafed of internal degree one; choose its far leaf with unique two-path mark and no three-path mark as above. If high Z exist but their B neighbors are all u,v, one of u,v is far-leafed (otherwise c=1 consumed by uv), has precisely two internal neighbors, the other of u,v and one high Z. Its far leaf has unique two-path mark a in the assigned zero group and unique three-path mark a' the other support of that same group. If no high Z, suppress the low Z pairs; together with the edge uv this is a tree on B, with u,v of degree >=2. A tree leaf outside u,v yields a pure four-chain exactly as for deficient J. Hence each such zero-residual connector belongs to one of three classes: ordinary selected far leaf, selected far leaf with two/three-path marks in its own zero group, or pure four-chain.

Finally a zero-residual singleton has one far leaf, whose two-path mark endpoints are one isolated and one nonisolated port, and no internal three-path mark. Select the nonisolated port as its representative mark.

For two selected ordinary far leaves in distinct connectors, any five-path must leave each through its unique two-path mark and use one marked edge: their internal three-path mark sets are empty, and a third connector cannot help (far-pair locality). The same holds for two selected singleton leaves or one singleton and one ordinary leaf, using their nonisolated ports because isolated marks have no marked edges. Thus all representative marks across these three kinds of exceptional connectors form a clique of distinct vertices, of size at most five in a C6-free graph. For selected own-zero-group leaves in different connectors, both their two- and three-path mark sets lie in their assigned disjoint zero groups, with no cross marked edge; no five-path is possible, so at most one such connector exists. Each distinct connector giving a pure four-chain supplies a different chain, and the inherited four-chain bound permits at most ten (A8/A121 make distinct endpoint pairs a matching and forbid parallel four-chains). The inherited A89 bound permits at most one pure five-chain. Summing the jointly counted classes gives

    N <= 5+10+1=16,
    N+I+Z_0 <= 5+10+1+1=17.                            (6)

The first inequality omits the own-zero-group subtype, which never comes from a deficient connector. The far-pair argument uses literal length budgets: a path between different connectors consists of internal lengths 2+3 to a common mark or 2+1+2 through a marked edge; all other routes require at least six edges. No probabilistic estimate is used.

## 4. Consequences

Since T>=0, (5)-(6) imply d>=-16 and

    a <= 4(d+N)+I+2Z_0
      <= 4d+4N+2(17-N)
      <= 4d+66.

Thus a<=66 for multiple far components and a<=90 in the sole case. There is only one far component by A143; all other components have radius two and defect >=6 by A25. If m of these coexist, sum d_i<=6-d, so m<=3. A143's radius-two budget gives total marks in them <=2 sum(d_i+1)<=2(6-d+m). Hence combined exterior mark count <=2d+78+2m<=80 for d<=0, using m<=(6-d)/6. Sole case has a<=90. The two hubs each have one ear edge, so their combined degrees are <=92. (We keep the weaker integer bound 92 for both cases.)

This converts the previously f-dependent mark budget into an absolute small constant and also bounds the total negative component defect. It does not yet bound the order of the connectors with many single-port B vertices or prove d>=1 at arbitrary Q. The remaining all-order obligation is to remove or pay the deficient trees using the full saturation constraints. The charge-five certificate in [the finite-charge note](far-charge-four-agent142.md) separately eliminates the next bounded-charge sector.

[Lean arithmetic](../sims/FarMarkDischarge142.lean) checks nine inequalities: local high-Z accounting step, simultaneous payment, positive connector mark mass, singleton mass, exceptional zero-port residual, positive group mass, uniform mark bound, multiple/sole bounds and charge-five consequence. Strict local Lean 4.36.0-rc2 compilation and bundled leanchecker passed. The graph incidence choices, equality classifications, and inherited long-chain premises are ordinary mathematical arguments, not an end-to-end formalization. Independent graph-level review requested.

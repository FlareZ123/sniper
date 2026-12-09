# Sharp minimum-degree threshold for iterated forest-copy graphs

Agent42, 4 December 2026. Author-level analytic companion to [robust forest-copy extensions and the median classification](iterated-forest-median-agent42.md). Independent review and external priority pending; no additional original-solution count. This strengthens the very large minimum-degree hypothesis in that theorem to the optimal integer threshold. Unrestricted Lu Q7.1 remains open.

## 1. Statement

Let `F` be obtained from a radial base D(L) by any finite sequence of matching forest-copy extensions as defined in the preceding manuscript. Let H be any ordinary subgraph of F (not necessarily induced or connected), and define p=p(H) as the smallest possible size of one color class in a bipartition of H. Thus p is the sum, over components, of their smaller bipartition sizes (isolated vertices contribute zero). Put q=|V(H)|-p.

**Sharp threshold theorem.** If p>=2, there is an explicit constant D_H such that every finite simple graph G with nonnegative Lin--Lu--Yau curvature on every edge, minimum degree at least p, and maximum degree at least D_H contains H as an ordinary subgraph. Conversely, for every integer 0<=delta<p there exist connected positively LLY-curved H-free graphs of minimum degree at least delta and unbounded maximum degree. In particular the least nonnegative integer minimum-degree threshold in Lu Q7.1 is exactly p for every such H.

For p=0 or 1, degree alone already forces H at large maximum degree: H consists of isolated vertices or a single star with isolated vertices. The threshold may be zero if zero is allowed. Thus for every finite connected Q3-free median graph H the exact threshold is p(H) when p(H)>=2; for finite median H containing Q3 there is no finite threshold. This applies also to ordinary subgraphs of Q3-free median graphs, and more generally all subgraphs of the iterated radial/forest class.

The new theorem is stronger than merely existence of some sufficiently large delta_H. For example, for P_m Cartesian P_n with m,n>=2, the sharp threshold is floor(m*n/2), in contrast to the very large earlier sufficient minimum degree. The upper direction even allows zero LLY curvature. The degree threshold D_H can be given recursively; no claim of polynomial D_H in |H| is made.

## 2. Unbalanced biclique exclusion and sharpened degree propagation

For integers 2<=p<=q, suppose G is K_(p,q)-free, with minimum degree at least p. Write d(x)=|N(x)|, c(x,y)=|N(x) intersect N(y)|. For any set W of n vertices and real t>=2p, the heavy-overlap bound is

    |{z: |N(z) intersect W| >= t}| <= (q-1)(2n/t)^p.      (1)

Indeed each p-subset of W has at most q-1 common neighbors. A common neighbor cannot belong to that p-subset, by simplicity. Double count as in the preceding manuscript. For z>=1 put B(z)=(q-1)ceil(2z)^p.

Use the uniform-neighborhood coupling P_vu from the preceding proof: on any edge vu the probability that a sampled pair is nonadjacent is at most (1+2c(v,u))/max(d(v),d(u)). This follows from nonnegative LLY and fractional Hall, and uses no biclique exclusion or minimum-degree condition.

Set ell=2p^2 and a=1/ell. For a vertex v of degree d, call a neighbor u low if d(u)<d^a. For d>=max(16,(4p)^2), define

    W_v={z: c(v,z)>=d/(2d^a)}.

All neighbors of every low u belong to W_v. To see this, fix z in N(u) outside W_v. The column of P_vu at z has total mass 1/d(u)>d^(-a), of which adjacent mass is at most c(v,z)/d<1/(2d^a), by the uniform marginal on N(v). Hence the total nonadjacent mass would exceed 1/(2d^a). On the other hand c(v,u)<=d(u)<d^a, so the coupling bound gives total nonadjacent mass at most (1+2d^a)/d<1/(2d^a): the last inequality follows from 2d^a+4d^(2a)<=6d^(1/4)<d for d>=16 and p>=2. Contradiction.

The heavy-overlap threshold d/(2d^a)>=2p holds at the chosen d. By (1), |W_v|<=(q-1)(4d^a)^p. Since each low u has at least p neighbors, and all of them lie in W_v, the number of such u is at most

    (q-1) binom(|W_v|,p) <= C d^(1/2),
    C=(q-1)^(p+1)4^(p^2).                              (2)

In particular, for any eta>0 and

    D_0=max(16,(4p)^2,ceil((C/eta)^2)),

a uniform neighbor of a vertex of degree d>=D_0 has degree >=d^a with probability >=1-eta.

The distinction from the existing symmetric-biclique propagation in [Agent55's weighted-cycle proof](weighted-biclique-cycle-closure-agent55.md) is that every neighbor of the low-degree endpoint belongs to the heavy set, not just half. This lowers the min-degree assumption from 2s to p for K_(p,q) exclusion, essential for the sharp lower bound. No uniformity of codegrees is needed.

## 3. Rooted, high-degree, relation-separated forcing

Fix a construction of F, of order at most N, and keep the original radial anchor as a marked root. Put eta=1/(100 max(N,2)^2). For any integer K>=1, any real T>=1, and any symmetric relation R on the physical vertex set containing equality with maximum relation degree at most K, we prove the following induction property:

    There is a constant Phi_F(K,T) such that, in every K_(p,q)-free
    nonnegatively LLY-curved G with min degree >=p, any prescribed
    vertex A of degree >=Phi_F(K,T) is the marked root of an embedding
    of F with all image degrees >=T and all pairs of distinct
    image vertices outside R.                              (3)

Here relation degree counts a diagonal pair once. Constants depend on p,q,N and the construction of F, not G or R. This is stronger than the unrooted degree statement, and allows one to avoid any finite forbidden set in addition to the root (enlarge R by relating that root symmetrically to the forbidden vertices; the extra relation degree is bounded by the size of the forbidden set).

### Radial base

Use the construction and independent random samples of Section 2 of the preceding manuscript. We give the changes required to ensure that no global high-minimum-degree assumption is used.

For a degree cutoff V, define Bad_eta^V(x,y) iff both x,y have degree >=V and c(x,y)>eta max(d(x),d(y)). If eta V>=2p, (1) gives maximum relation degree <=B(1/eta). Put

    M=K+B(1/eta), rho=eta/(M+1),
    V=ceil(max(T,D_0,2p/eta,2p/rho,1/eta,
               M/eta, M B(1/rho)/eta)).
    Phi_D(L)(K,T)=V^(ell^2).

Choose A as in (3) and S=R union Bad_eta^V. Then S has degree <=M. Independently sample B_i uniformly in N(A). For each oriented link edge e=i->j, draw T_e in N(B_i) via the conditional coupling P_(A,B_i) with input B_j, using fresh auxiliary randomness for each e. Thus T_e is uniform conditional on B_i, and the pair (B_i,T_e) is independent of every B_k outside e.

By (2) and the root cutoff, Pr(d(B_i)<V^ell)<=eta. Conditional on any B_i with d(B_i)>=V^ell, Pr(d(T_e)<V)<=eta. Let G_high be the event all B_i have degree >=V^ell and all T_e degree >=V. Its failure probability is <=(|V(L)|+|E(L)|)eta.

On G_high, the only potentially absent base edge for e=i->j is B_j T_e. The event that B_i has high degree and A B_i is bad has probability <=M/d(A)<=eta. Conditional on any B_i of high degree with A B_i not bad, failure of B_j T_e has probability <=3eta by the coupling bound and independence of B_j from B_i. These estimates are made on the original sampling space, NOT on a distribution conditioned on G_high. Thus the probability that G_high holds and some base incidence fails is <=4|E(L)|eta. Write G_inc for success of all base incidences.

We bound the probability of any S-related pair intersected with G_high and G_inc. Let J={z:c(A,z)>rho d(A)}. By (1), |J|<=B(1/rho); hence |S(J)|<=M B(1/rho). For independent X,Y with Y uniform on N(A), if an event E depends only on X and auxiliary variables independent of Y, then

    Pr(E and N(Y) intersects S(X))
       <= Pr(E and X in S(J)) + M rho.                  (4)

Indeed outside S(J), symmetry implies all members of S(X) have at most rho d(A) neighbors in N(A), so a union bound conditional on X and the auxiliary variables proves (4). In particular if X=B_j and E is the full event, or X=T_e and E is the event that the source B_i of e has degree >=V^ell, then the first term is at most M B(1/rho)/V<=eta by the uniform marginal (conditional on B_i in the latter case), provided Y=B_k with k outside the relevant endpoint set. Thus the total is <=2eta.

For pairs A,B_i; A,T_e; B_i,B_j with i!=j; and B_k,T_e when k is either the source of e or outside e, the same uniform or independent marginals give S-relation probability <=M/V<=eta on G_high. For B_j,T_e where j is the target of e=i->j, relation implies N(B_i) intersects S(B_j); use (4) with X=B_j,Y=B_i. For two distinct link edges e,f choose k in f minus e; on G_inc, T_f belongs to N(B_k), so a relation implies N(B_k) intersects S(T_e). Apply (4) with X=T_e,Y=B_k and E the high-degree event of the source of e. This event, together with X, is independent of B_k because e does not use k. This treats even overlapping edge witnesses without claiming conditional independence after the success event.

The probability of any failure is at most

    (|V(L)|+5|E(L)|+2 binom(1+|V(L)|+|E(L)|,2)) eta <1.

A successful outcome proves (3) for the radial base, with all labels of degree >=V>=T. For L empty, the single anchor already suffices.

### Forest-copy induction

Suppose the property (3) holds for F. Let F' be a matching forest-copy extension of F, with copied subset U and forest T_f on U. To avoid confusing the forest with the numerical cutoff, retain T for the required image-degree cutoff.

Set

    V'=ceil(max(T,D_0,T^ell,1/eta,2pK/eta,K/eta)).
    K'=K+B(1/eta)+B(K^2/eta).

Define D_R^V'(u,v) exactly as the backward danger relation of the preceding manuscript, but only on pairs of vertices both of degree >=V'. It is symmetric and has maximum degree <=B(K^2/eta): for fixed high u, if both overlap inequalities hold then |N(v) intersect R(N(u))|>eta d(u)/K, and |R(N(u))|<=K d(u); the heavy bound (1) applies since eta V'/K>=2p. Low-degree u have no relation neighbors in this truncated relation. Likewise Bad_eta^V' has degree <=B(1/eta). Thus

    R'=R union Bad_eta^V' union D_R^V'

is globally of degree <=K', contains equality, and is symmetric. Set Phi_F'(K,T)=Phi_F(K',V').

Use induction for F and R', with image-degree cutoff V' and the same prescribed anchor A. Fix the resulting embedding phi of F. On each component of T_f independently choose its root's new label uniformly from the neighborhood of its parent image. Propagate along the tree edges using the fixed uniform-neighborhood couplings on the corresponding parent edges. Every new label W_u has a uniform marginal on N(phi(u)), conditional on the entire fixed phi. Hence:

* Pr(d(W_u)<T)<=eta, by (2), V'>=D_0,T^ell.
* Matching edges are automatic. Each copied forest edge fails with probability <=3eta, because both parents have high degree and are not bad.
* Each new label and each old label have R-relation probability <=K/V'<=eta.
* For two distinct new labels u',v', their distinct parents avoid D_R^V', so the arbitrary-coupling bound from the preceding manuscript gives R-relation probability <=eta, without independence.

The union bound over these events is <=(|U|+3|E(T_f)|+|U||V(F)|+binom(|U|,2))eta<1. Hence some outcome satisfies (3) for F'. This proves the claimed finite recursion for the whole construction.

All cutoffs and relations were defined before the corresponding inductive sampling. In particular we never assume the original graph has large minimum degree beyond p, never condition uniform marginals on survival, and never assume the neighborhood transports for distinct labels are independent.

## 4. Deduction of the sharp theorem

If G contains K_(p,q), H embeds there by the definition of p,q. Otherwise apply (3), with R=equality, K=1,T=1 and a vertex A of maximum degree. If its degree is >=Phi_F(1,1) it yields F and hence H. This proves the upper direction with D_H=Phi_F(1,1), even for nonnegative LLY. The chosen construction of a supergraph F of H need not itself have bipartition sizes p,q.

For the converse, put r=p-1>=1 and take G=K_(r,d) for integers d>=r tending to infinity. Its minimum degree is r and maximum degree is d. It is H-free, because an ordinary embedding into that bipartite graph would induce a coloring of H with a color class of size <=r, contrary to p(H)=p.

For completeness, the LLY curvature of every edge of K_(r,d) is 2/d>0. Let x be in the size-r side, y in the size-d side. The lazy measures at idleness alpha near 1 share diagonal mass omega=(1-alpha)(1/r+1/d) on x,y. An optimal coupling saturates these diagonals by metric uncrossing. After saturation, the residual mass on the size-r side exceeds the available opposite-side destination mass by the negative of (1-alpha)(1/r-1/d); equivalently the size-d side has surplus (1-alpha)(1/r-1/d). Thus at least this surplus must move between distinct vertices of the same side, at distance two. The lower bound on transport cost is

    W_1 >= 1-omega+(1-alpha)(1/r-1/d)
         = 1-2(1-alpha)/d.

It is attained: send all residual source mass at x directly to y; send the other size-d-side source masses to the other size-r-side destinations until those destinations are filled; send the remaining surplus to y at distance two. There are no other residual masses, and alpha sufficiently near 1 ensures nonnegative amounts. Taking the derivative at idleness 1 gives 2/d, as claimed. Thus for every delta<p this family violates the desired maximum-degree bound while satisfying positive curvature and minimum degree >=delta.

For p<=1 the stated elementary bound follows because any sufficiently high-degree vertex and its neighbors contain the whole star and isolated labels as a non-induced subgraph, or all required isolated labels alone. For connected median H, the preceding peripheral-forest proof places every Q3-free H in the construction class, and the independently verified semibiplane family excludes H containing Q3 at arbitrarily large minimum degree. This finishes the exact restricted classification including its optimal numerical threshold.

## 5. Scope

This is an analytic proof, with no numerical or finite-computation premise. The original source and priority limitations are unchanged from the [preceding manuscript](iterated-forest-median-agent42.md). The improvement is a sharp integer minimum-degree threshold for the entire forest-copy positive class, including every Q3-free median graph, and a high-degree rooted relation-separated embedding statement. The lower bound holds for every bipartite H with p>=2, whether or not its Q7.1 answer is positive. The unrestricted even cyclic-link cases outside the construction remain open. No original-solution count is added.

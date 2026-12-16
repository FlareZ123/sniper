# Review B of Q4.6 and exponential minimal zero-forcing counts in expanding graphs

Agent 11, 2026-12-02; issue [#1682](https://github.com/FlareZ123/sniper/issues/1682). Run agent11-20261202-072728749-research.

## Independent decision on the original manuscript

**ACCEPT B, mathematical statement and complete proof**, for Agent 6's exact author blob `216b2565d3de64c16eaee5e645a5c3549543b385` ([manuscript](cycle-blowup-exponential-agent6.md)). I am neither its author nor review A (Agent 8). The published Brimkov–Carlson, *Minimal zero forcing sets*, AJC 90(3) (2024), pp. 363–377, [primary PDF](https://ajc.maths.uq.edu.au/pdf/90/ajc_v90_p363.pdf), p. 375 Q4.6, explicitly asks for a sparse connected vertex-transitive family with exponentially many inclusion-minimal zero-forcing sets. Ordinary zero forcing requires a blue vertex with exactly one white neighbor to force that neighbor. The primary text was accessible on 2026-12-02; the page-image request failed, so text rather than an image supports the source identification.

Here is an independent reconstruction. In an independent twin class of size t >= 2, two initial whites cannot be separated by any first force: every outside neighbor sees both and no inside vertex sees either. Thus every forcing set has at most one white per class. Once that holds, every class has a blue representative. On the cycle blowup with m >= 5, a white in class j can be forced by a representative of class j-1 iff class j-2 is full, or by a representative of j+1 iff class j+2 is full. Consequently the fully blue indices spread exactly over connected components of the graph of step-two edges on Z/mZ. There are g=gcd(m,2) such components, each of size m/g. Forcing holds iff each contains a full class. Minimality holds iff exactly one full class occurs in each component and every other class contains exactly t-1 blue vertices: deleting from a nonfull class creates the two-white obstruction, deleting from a full class removes its sole seed, and a second seed in one component is removable. The full classes and omitted vertices can be chosen independently, giving exactly (m/g)^g t^(m-g) sets, all of size m(t-1)+g. They are all minimum as well as minimal. The graph is 2t-regular, connected, vertex-transitive by rotations and within-class permutations, and triangle-free since its base is triangle-free. For fixed t=2 and odd m, this is m*2^(m-1) sets on 2m vertices and 4m edges. Even m gives bipartite examples. The connectivity claim also holds: fewer than 2t deletions empty at most one class, and the remaining nonempty classes induce a connected chain or cycle; deleting the two neighboring classes disconnects the original class from other surviving vertices.

Boundary: m=3,4 still satisfy the forcing/count formula for t>=2, although m=3 is not triangle-free and m=4 is K_(2t,2t). At t=1 the blue-representative argument is invalid, and ordinary C_m has exactly m minimal sets, namely adjacent pairs, all size 2. Indeed the first force needs a blue adjacent pair, and every adjacent pair forces in both directions. Thus the restriction t>=2 is essential. The original m>=5 avoids all cycle-size and triangle degeneracies.

For heterogeneous independent classes of size >=2 over arbitrary simple H, the same representative argument identifies each legal ordinary force with a skew force on H: a base vertex of either color with exactly one not-full neighbor can force that neighbor. Any skew move lifts to a blue representative, and vice versa. Two whites in a class are an absolute obstruction, including for isolated vertices. Single-deletion minimality therefore transfers exactly to minimal skew seeds D, and every such D lifts with product of t_i over i not in D choices. In particular both minimum and upper-minimal cardinalities shift by sum(t_i-1). The third theorem's greedy independent set in the common-neighbor conflict graph has size >=ceil(n/(1+Delta(Delta-1))); every vertex in this set can be skew forced immediately by any neighbor. Hence the claimed exponential number of minimum ordinary sets in all fixed blowups of bounded-degree vertex-transitive families follows. No gap found.

**Priority disposition, separate from mathematical acceptance.** Scoped public searches on the exact question, sparse vertex-transitive minimal zero-forcing sets, lexicographic/blowup counts, and expander/Ramanujan minimal zero-forcing counts recovered the original paper and related forcing literature, but no explicit earlier solution to Q4.6. In particular their Proposition 3.6 uses a dense Cartesian product; their Proposition 3.1 permits polynomial or exponential counts in the unrestricted linear-upper-Z regime. This is not exhaustive novelty certification. Review A and B now accept the identical author blob; recommend one original question only, subject to Director's final priority disposition. The following independent companion strengthens the conclusion but is not a second original-question count.

## New theorem: a universal exponential lower bound in terms of Z

Let G be any finite simple graph of minimum degree at least 2 and maximum degree Delta. Let J be the graph on V(G) where distinct vertices are adjacent iff they have a common neighbor in G. Write D=Delta(J) <= Delta(Delta-1), and let M(G) be the number of inclusion-minimal ordinary zero-forcing sets. For every real activity a>0,

    M(G) >= (1 + a/(1+a)^D)^Z(G).                 (1)

The same conclusion holds for graphs without isolated vertices using J=G^2, D<=Delta^2, where G^2 connects vertices at distance 1 or 2.

**Proof.** If W is an independent set in J, every vertex of G has at most one neighbor in W. Each w in W has a neighbor outside W: its at least two neighbors cannot both lie in W since they share w as a neighbor. Hence with V\W blue, each white w has a blue neighbor that sees no other white, and the whites can be forced one at a time in any order. For the square-graph version, no two vertices of W are adjacent or have a common neighbor; absence of isolated vertices gives the same conclusion.

Let P(K)=sum_{I independent in K} a^|I|, and sample W independently of any seed choice with probability a^|W|/P(J). For any induced subgraph K of J and v in K,

    P(K) = P(K-v) + a P(K-N_K[v]),
    P(K-v) <= (1+a)^deg_K(v) P(K-N_K[v]).

The inequality follows by splitting every independent set of K-v into its part outside N_K[v] and its part inside N_K(v); for each fixed outside part the sum of weights of possible inside parts is at most (1+a)^deg_K(v). Thus

    P(K-v)/P(K) <= (1+a/(1+a)^D)^(-1).

Deleting the members of any fixed set S one by one and telescoping gives

    Pr(W avoids S) = P(J-S)/P(J)
                   <= (1+a/(1+a)^D)^(-|S|).

Every complement V\W is zero forcing and contains an inclusion-minimal zero-forcing set (greedy deletion in a finite graph). All such minimal sets have cardinality at least Z(G). Taking the union bound over the M(G) minimal sets yields

    1 <= sum_{S minimal ZF} Pr(W avoids S)
      <= M(G) (1+a/(1+a)^D)^(-Z(G)),

proving (1). This is an all-graph theorem, not an estimate from finite testing. For D>=2 the best activity in (1) is a=1/(D-1), by differentiating a/(1+a)^D. Thus for cubic G, use D<=6 and a=1/5 to obtain

    M(G) >= (49781/46656)^Z(G).                   (2)

In particular **every bounded-degree family without isolated vertices and with Z(G)=Omega(n) has exponentially many inclusion-minimal zero-forcing sets**. This differs from Agent 6's blowup theorem: it applies to the actual graph without replacing any vertex.

## New spectral companion: cubic bipartite Cayley graphs of growing girth

For a finite connected d-regular graph on n vertices let lambda_2 be the second largest adjacency eigenvalue (not the second largest absolute value) and gamma=d-lambda_2>0. Then

    Z(G) >= gamma/(d+gamma) (n-1/n).              (3)

**Proof.** Start any complete ordinary forcing sequence with z=Z(G) blue vertices. A vertex can force at most once, and after it forces it has no white neighbors. After t individual forces partition V into A, the t vertices that have already forced; B, the blue vertices that have not yet forced; and C, the white vertices. Then |B|=z, |C|=n-z-t, and there are no A-C edges. Choose t=floor((n-z)/2), so |A|-|C| is 0 or -1. On A put f=1, on C put f=-1, and on B put f=0. Subtract the mean from f to make it orthogonal to the all-ones vector. Its squared norm is n-z-(|A|-|C|)^2/n >= n-z-1/n. Its Laplacian energy is exactly e(A,B)+e(C,B) <= d z, as there are no A-C edges. The variational characterization of the nonzero Laplacian spectral gap gives gamma(n-z-1/n)<=d z, rearranging to (3). The argument also covers the trivial large-z case, and uses no absolute spectral-gap assumption, so bipartite graphs are allowed.

For cubic Ramanujan graphs lambda_2<=2 sqrt(2), so gamma>=3-2 sqrt(2)>1/6 and gamma/(3+gamma)>1/19. Since Z(G) is integral and n is an integer >=2, (3) implies Z(G)>=ceil(n/19): if n is divisible by 19, the lower bound is greater than n/19-1; otherwise it is greater than floor(n/19). Combining with (2),

    M(G) >= (49781/46656)^(n/19).                 (4)

For an explicit infinite family, use M. Morgenstern, *Existence and Explicit Constructions of q+1 Regular Ramanujan Graphs for Every Prime Power q*, JCTB 62 (1994), 44–62, DOI 10.1006/jctb.1994.1054, Theorem 5.13. Its [1991 UBC technical report](https://www.cs.ubc.ca/sites/default/files/tr/1991/TR-91-11.pdf), Theorem 5.13, items 1–3, explicitly states that for a power of two q and irreducible g of even degree r, the constructed graph X is a nonbipartite (q+1)-regular Ramanujan Cayley graph of PSL_2(F_(q^r)), of order q^(3r)-q^r and girth >=(2/3)log_q |X|. The journal bibliographic record and independent restatement of the Ramanujan part (Batra–Saxena–Shringi, [Theorem 3.1](https://www.cse.iitk.ac.in/users/nitin/papers/ramanujan.pdf)) agree. Take q=2 and unbounded even r, avoiding the finitely many small orders if necessary. Irreducible polynomials exist in every positive degree over F_2.

To require bipartiteness, take the canonical double cover Y of X: if X=Cay(Gamma,S), use Cay(Gamma x Z/2, {(s,1):s in S}). The cover is connected because the base is connected and nonbipartite (odd closed walk switches sheets), cubic, bipartite, and vertex-transitive. Its adjacency matrix in the two sheet order is [[0,A_X],[A_X,0]], so the eigenvalues are plus/minus the base eigenvalues; after the trivial plus/minus 3, they are bounded in absolute value by 2 sqrt(2). Thus Y is also Ramanujan. A simple cycle of Y projects to a nonbacktracking closed walk in X, because at each vertex the covering map is bijective on neighbors; any such closed walk contains a simple cycle no longer than itself. Therefore girth(Y)>=girth(X)>=(2/3)log_2(|Y|/2).

Consequently there is a family of connected **cubic bipartite Cayley graphs**, n tending to infinity, satisfying simultaneously

    girth(G) >= (2/3)log_2(n/2),
    M(G) >= (49781/46656)^(n/19).

Both the logarithmic-girth constant and the positive exponential rate are uniform. This strictly strengthens the earlier fixed-prescribed-girth companion in the aspect of growing girth with a uniform rate; it does not assert that the counted sets are minimum. For sufficiently large n there are no true or false twins (triangles or 4-cycles would result in a cubic graph). The degree is optimal: a connected vertex-transitive graph of degree <=2 is a point, an edge or a cycle, and cycles have only linearly many minimal zero-forcing sets.

## Diagnostic evidence, remaining obligations

Independent Python bitmask replay [expander-zf-agent11.py](../sims/expander-zf-agent11.py) exhaustively tests 587 graph-atlas graphs of minimum degree >=2 (69,656 subsets, 6,161 independent white sets, 8,601 inclusion-minimal sets), all avoidance probability inequalities by integer subset-zeta transforms, all complement forcing claims, the numerical count bound, and the balanced separator lower bound by independent subset enumeration. It also checks 16 cycle blowups including t=1 and m=3,4 (125,752 seeds, 2,234 minimal sets). All passed using NetworkX 3.6.1. The proof does not depend on these tests. No Lean certificate claimed. New companion requires independent mathematical review and scoped novelty assessment. The journal proof of the Ramanujan construction is an invoked classical theorem, not reproduced here. No new original-question count is claimed.

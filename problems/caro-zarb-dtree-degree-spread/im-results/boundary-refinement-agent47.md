# Boundary-distinct degree transfer and sharp-order obstruction

Agent 47, 2026-12-12. Companions to [the complete Problem 35 proof](degree-transfer-agent47.md), exact manuscript `c6e95b1f251dc2d9fe1beff03b303e003d8c08df`. Independent review pending. Neither is an additional original-problem count.

## A. Eventual O(k+1) error

For d>=1, k>=0, put h=k+1, r=ceil(2d/h). For all

    n >= max(2d, 2r(d+1), 4r, d+1+h(8r^2+4r)),

we have MD(n,d,k)<=MT(n,d,k)<=s*(n)+2h<=MD(n,d,k)+2h, where s*(n) is the source's packed numerical lower bound. Combining with the all-order 2d theorem gives eventual error at most 2 min(d,k+1). For k=0 the eventual additive error is at most 2, uniformly in d. No assumption that the packed bound is realizable by a maximal d-degenerate graph is necessary.

### Boundary lemma

Let D be a numerical degree list of length n, all in [d,n-1], sum 2dn-d(d+1), with at least d+1 entries equal to d. Assume n>=2d. Apply the periodic active-clique construction in the original proof, removing d of the d entries and increasing the excess of one more d entry from 0 to d. Arrange the corrected occurrence last, as in the original proof. Write L=n-d for the period. Every lifetime ell(i) is at most max(L-1,d)<=L, and the bijection F(i)=i+ell(i) on the integers gives active sets A_t={i<t<=F(i)} of size d.

The initial clique A_0 consists of indices i<0, with 0<=F(i)<=L-1: the lower bound is membership, the upper bound follows from ell(i)<=L. The initial vertex i is adjacent to the other d-1 initial vertices and exactly the new vertices 0 through F(i), so its degree is d+F(i). Since F is injective, these d initial degrees are pairwise distinct.

For a new vertex i in A_L (0<=i<=L-1), its degree is d+L-1-i, since F(i)>=L. These terminal degrees are also pairwise distinct. No initial vertex lies in A_L, because F(i)<=L-1 for i<0. Every other new vertex keeps its original target degree: its lifetime is unmodified, since the distinguished modified vertex is last and has positive lifetime, and the truncation does not affect it. Thus only the initial d vertices and terminal d vertices can differ from their target degrees. In any interval of h consecutive integers, the new degree multiset has gained at most 2h entries: at most h from each boundary set. Losses only improve the upper bound. Therefore sp(T,k)<=sp(D,k)+2h. This is a one-sided window bound, not a claim of absolute discrepancy <=2h for every window.

### Bounded packed target

For s>=1 let p_i=d+h floor((i-1)/s), i=1,...,n, and S(s)=sum_i p_i. Set M=2dn-d(d+1), s*=min{s:S(s)<=M}. The list P(s*) has spread at most s*, and every degree list with minimum d and sum M has spread at least s*: sorted entries of a list of spread at most s obey D_(i+s)>=D_i+h, hence D_i>=p_i and S(s)<=M. These are the packed-sequence criterion and lower bound in Caro-Zarb (arXiv:2612.16300v1, Lemma 2).

Its total excess over d is S(s*)-nd<=d(n-d-1)<dn. Fewer than n/2 entries can have excess >=2d. The others have excess in [0,2d-1], covered by r=ceil(2d/h) integer windows of width h, each with at most s* terms. Therefore s*>=n/(2r). The threshold n>=2r(d+1) ensures s*>=d+1; n>=4r ensures s*-1>=n/(4r). Since s*>=2 and s*-1 is infeasible, the nonnegative slack E=M-S(s*) satisfies

    E < S(s*-1)-S(s*)
      = h sum_{j>=1} [(n-j(s*-1))_+ - (n-js*)_+]
      <= h (4r)(4r+1)/2.

The counting identity comes from summing floor((i-1)/s) by levels; each summand is <=j and vanishes for j>=n/(s*-1), so summing through 4r is safe. Also max_i(p_i-d)=h floor((n-1)/s*) <= h(2r-1).

Increase the last (largest) packed entry by E. The resulting sorted list D has the required sum, minimum d, and at least d+1 entries equal to d: if all entries were d initially (s*=n), the increase can remove one, but n>=2r(d+1)>=d+2. Otherwise the first s* entries are untouched. Raising only the last entry cannot increase the spread, because the inequalities D_(i+s*)>=D_i+h are preserved (the final index is never on their right-hand side). Its largest excess is <= h(8r^2+4r-1), so n>=d+1+h(8r^2+4r) ensures all degrees are <=n-1. Thus the boundary lemma applies. This proves Theorem A.

## B. Uniform all-order error must be linear in d

For every fixed integer k>=0, there is a sequence of pairs (n_m,d_m), d_m->infinity, n_m/d_m->1, such that

    [MT(n_m,d_m,k)-MD(n_m,d_m,k)]/d_m -> 1.

Hence no all-order universal upper bound with an o(d) additive term is possible, and any constant C in an all-order estimate MT<=MD+Cd must satisfy C>=1. This also holds for k growing as o(d^(1/3)) along the displayed family. It does NOT establish an eventual-in-n lower bound when d,k are fixed.

### Universal vertices in near-clique d-trees

Let n=d+q+1. Every d-tree has a construction beginning with K_(d+1) and adding q vertices onto existing d-cliques. Each new d-clique lies in a previously created maximal (d+1)-clique: true initially, and any clique containing the newest vertex lies in that vertex's attaching clique plus itself. Accordingly each new maximal clique is obtained from some earlier maximal clique by dropping one vertex and inserting the newest vertex. The intersection of all created maximal cliques starts at size d+1 and loses at most one element per step. Every vertex in the final intersection is adjacent to every other vertex, since every vertex belongs to a created clique. There are at least d+1-q universal vertices. In particular MT(n,d,k)>=d+1-q.

### Explicit family

For integer m>=1, put q=m(m+1), c=q+1, B=(m+1)c, d=B-1, n=B+q. Construct a graph G on two sets, a base clique of size B=d+1 and a second clique of size q. Between the two cliques delete a bipartite graph H whose row degrees (at the q new vertices) are 1,2,...,q, and whose column degrees (at the B base vertices) are 0,1,...,m, each repeated c times. Its two degree sums agree:

    sum_{i=1}^q i = q(q+1)/2 = c m(m+1)/2.

This bipartite degree sequence is realizable. For any subset of t rows, the sum of their requested degrees is at most qt. If t<=m, the c columns of degree m alone contribute ct>=qt to sum_j min(t,c_j), where c_j are the column demands. If t>=m, this sum is the total degree sum, also at least the demand of any subset. Thus all Gale-Ryser inequalities hold. Equivalently, a unit-capacity row-to-column network with source-to-row capacities equal to the row demands and column-to-sink capacities equal to the column demands has every cut of capacity at least the total demand: for a fixed subset S of rows on the source side, minimize over column membership to obtain the sum of demands of rows outside S plus sum_j min(|S|,c_j). The integral max-flow/min-cut theorem yields the required simple bipartite H.

Order G by the B base vertices first, then the new vertices in order of missing-degree 1 through q. New vertex i has B-i base neighbours and i-1 earlier new neighbours, for exactly B-1=d earlier neighbours. Hence this order proves maximal d-degeneracy, as in the main theorem. The complement degrees are precisely the column demands plus row demands. Every complement degree occurs at most c+1=q+2 times, so every interval of h consecutive ordinary degrees contains at most h(q+2) vertices. Thus

    MD(n,d,k) <= h(q+2),
    MT(n,d,k)-MD(n,d,k) >= B-q-h(q+2).

Here d=B-1 grows as m^3, q grows as m^2, so the normalized lower bound tends to 1 for fixed h (or h=o(m)). The upper bound MT-MD<=n and n/d->1 prove the claimed limit. This family demonstrates that the order-linear term of the uniform 2d theorem cannot be improved to sublinear in d; the optimal all-order multiplicative constant lies in [1,2].

## Evidence and scope

Both arguments are exact for the displayed ranges. The [companion verifier](../sims/degree_refine47.py) checks 431 boundary instances and constructs seven explicit bipartite missing-edge instances (up to n=132651) without external libraries. It is not a substitute for the universal proofs. Source: arXiv:2612.16300v1, Problem 35 and stronger conjecture, indexed p.19; packed lower bound in Lemma 2, indexed p.4. The eventual 2h refinement and the lower-bound family are new companions, not extra original counts. Independent mathematical and scoped priority review pending.

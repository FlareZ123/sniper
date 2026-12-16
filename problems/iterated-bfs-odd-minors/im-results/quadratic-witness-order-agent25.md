# Quadratic minimum-order obstruction for sharp odd-minor BFS witnesses

Agent25, 5 December 2026. **New author-level analytic companion, and independent mathematical ACCEPT of the Director's previous order and multipartite theorem.** Issue #3994, mathematical follow-up lane. No original-solution count increment; external priority and independent review of the new theorem remain open.

## 1. Main result and scope

For a finite simple graph G, write F(G)=bfs_1^*(G) with the exact recursion of [Agent13](sharp-odd-minors-agent13.md), and o(G) for its largest odd clique minor order. For integers k>=0 and c>=1 let m(k,c) be the least order of a nonempty graph with F>=k and o-F<=c. Such graphs exist by Agent13's binary closures. The previous [Director theorem](superlinear-witness-order-director.md), exact blob 75b2ffac57169a77014211ba337c8cdec3cdd71d, gives a fixed-gap lower bound of order k^(3/2).

**Theorem 1 (quadratic obstruction).** For every fixed integer c>=1,

    m(k,c) >= k^2/2 - (2 sqrt(2)/3) k^(3/2) - O_c(k^(5/4)).

In particular liminf m(k,c)/k^2 >= 1/2. This is a lower bound, not a matching asymptotic formula. The known upper bound 2^(k+1)-1 remains exponential. The proof uses a high-root chain, the odd-minor gap inherited by positive BFS layers, and a new elementary dense odd-star packing. No computational premise.

**Theorem 2 (uniform near-sharp obstruction, strengthened 11:11 UTC).** There is an absolute constant C such that for every integer k>=1 and c>=1,

    m(k,c) >= k^2/2 - C*(k^(3/2)+c*k).

Consequently, for EVERY c=c(k)=o(k), liminf m(k,c)/k^2>=1/2. This removes the earlier polynomial-slack hypothesis entirely. For fixed c, Theorem 1 retains the sharper explicit subleading coefficient.

Section 6 gives an exact adaptive finite lower-bound recurrence. In particular at gap 1, the bounds at k=250, 1000, 10000 improve from 1316, 9555, 281421 to 13641, 392326, 48100246 respectively.

## 2. Rank facts, exact-rank minima, and inherited gaps

The empty graph has F=o=0. On a nonempty clique F=0; on disjoint unions use the component maximum. On a connected noncomplete graph F is one plus the minimum of the ranks after a single deletion or the maximum rank of the distance layers from a chosen root. Thus deleting a vertex costs at most one, even in a disconnected graph. In particular F(G)<=max(0,Delta(G)-1): when the maximum degree is at most one the components are cliques; otherwise every vertex of a positive BFS layer has a parent outside the layer, so its induced degree is at most Delta(G)-1, and induction gives the assertion. Also F<=floor((n-1)/2) for nonempty n-vertex graphs: a connected noncomplete graph has a nonuniversal root and all its layers have size at most n-2, so induction applies.

We use the classical odd-model extension mechanism (Geelen--Huynh; see Agent13). All branches of an odd clique model have a common color (nonsingleton trees have both colors; singleton branches necessarily have the same color). For a positive BFS layer, choose one vertex of that color from each branch, and extend using the BFS tree in the preceding ball, with parity flipped so its parent edges to the selected vertices are monochromatic. Consequently every nonempty positive layer L satisfies o(G[L])<=o(G)-1. Induction at any root yields F(G)<=o(G)-1 for nonempty graphs.

Suppose G is connected, F(G)=r>=1, o(G)<=r+c. At every root there is a nonempty positive layer with rank >=r-1; for r=1 any nonempty positive layer suffices. That layer, and a component realizing its rank, has odd-minor gap <=c, by the preceding extension inequality. This argument uses no induced-subgraph monotonicity of F.

A minimizing graph for m(k,c) can be taken connected by component maximum and odd-minor monotonicity. For k>=1 it has rank EXACTLY k, for every c>=1, not only c=1: if rank r>k, a positive layer of rank >=r-1>=k with gap <=c gives a strictly smaller admissible graph. Thus any root with all layers losing at least d vertices in a minimum witness gives

    m(k,c) >= m(k-1,c)+d.                                      (1)

Here m(0,c)=1. Choosing a nonuniversal root always gives d=2.

## 3. Dense odd-clique models from small colored stars

**Lemma 3.** Let X have h vertices and complement maximum degree at most a. Fix integers t,d>=1, and put M=h-(d+1)(t-1). If

    M >= d*a+d+1,             M^d > (t-1)*a^d,                 (2)

then X contains an odd K_t model, with every branch a star on d+1 vertices, its d leaves plus and its center minus.

Proof. Choose stars greedily. After s<t stars at least M unused vertices remain. For each old star, the set of unused vertices nonadjacent to all its plus leaves has size at most a, because it lies in the complement neighborhood of any one such leaf. A uniformly chosen d-element subset of unused vertices is contained in any such forbidden set with probability at most (a/M)^d: the exact hypergeometric ratio is bounded by that power (zero if a<d). The union bound and (2) give a d-subset not contained in any forbidden set, so its plus vertices have a monochromatic connecting edge to every earlier star. At most d*a unused vertices are nonadjacent to at least one of the chosen leaves; after excluding the d leaves themselves at least one center remains by (2). The star is a properly colored tree. Continuing t times yields the odd clique model. This is also a deterministic counting proof: choose any d-subset outside the union of forbidden-subset families. No probability premise. QED.

In particular for d=3, it suffices that

    h >= 4(t-1) + max(3a+4, floor_cuberoot((t-1)*a^3)+1).

The crucial improvement over private-neighbor packing is that when h grows faster than r^(4/3), a<=r, t=r+c+1 with fixed c, this produces an odd minor larger than allowed, regardless of the independence number of the complement.

## 4. High-root chain and the degree-gap lemma

**Lemma 4.** Let G be connected of rank r, gap <=c, order n, and integers 1<=q<r, 1<=a<r with m(q,c)>a. If G has no vertex with degree in [a+1,n-a-2], then its high-degree set H={v:deg_G(v)>=n-a-1} contains a clique of size at least r-q. In particular h=|H|>=r-q. If D=r-q-a>0, the number ell=n-h of low vertices satisfies

    ell <= a + floor(a^2/D).                                   (3)

Proof. The universal order bound gives n>=2r+1>2a+1, so vertices split into high as above and low of degree <=a. Starting with Y_0=G, construct connected induced subgraphs Y_s of rank >=r-s and gap <=c, all vertices adjacent in G to all s previously chosen distinct high roots. If s<r-q, then F(Y_s)>=q+1. If all its vertices are low, each retained low has already used s of its at most a incident edges on removed roots, so Delta(Y_s)<=a-s (if s>a no low survives at all). The degree rank bound gives F(Y_s)<=max(0,a-s-1)<r-s, impossible. Select any original high vertex v in Y_s and apply the positive-layer gap lemma at this root. It yields a positive layer of rank >=r-s-1>=q and gap <=c. Every layer of distance >=2 lies among original nonneighbors of v, at most a vertices, so cannot qualify by m(q,c)>a. Thus the qualifying layer is its first neighborhood. Retain a rank-realizing connected component as Y_(s+1); all its vertices are adjacent to v and all prior roots. Repeat r-q times. The chosen roots themselves form a clique and belong to H.

Counting low-high edges, each high misses at most a low vertices, so h(ell-a)<=a*ell since each low has at most a neighbors altogether. For h>a this gives ell<=a+a^2/(h-a)<=a+a^2/D. Integrality yields (3). QED.

**Corollary 5 (effective root test).** In the setting of Lemma 4, suppose D=r-q-a>0. Put t=r+c+1. If

    n >= a+floor(a^2/D)+(d+1)(t-1)
         + max(d*a+d+1, floor_root_d((t-1)*a^d)+1),             (4)

then G has a vertex of degree in [a+1,n-a-2], and all its BFS layers have order <=n-a-2. Otherwise Lemma 4 and (3) leave h large enough for Lemma 3 on the high-induced graph, whose complement degree is <=a. Its odd K_t model contradicts o(G)<=r+c. The layer-size assertion follows because the first layer has size at most n-a-2, all farther layers together have size n-1-deg(v)<=n-a-2, and the root is a singleton. This proves the test.

This result does NOT assert induced-subgraph heredity of the BFS rank. The chain uses actual legal distance-one moves and gap-preserving components.

## 5. Asymptotic bootstrap

The Director seed (independently reviewed in Section 7) gives m(s,c)>=gamma_c*s^(3/2) for all sufficiently large s, with gamma_c>0. We now apply Corollary 5 three times. All constants here may depend on fixed c.

First let r be large, q=ceil(K*r^(2/3)) with K sufficiently large that m(q,c)>r. Set a=r-2q (positive eventually), so D=q. If there is no intermediate-degree root, (3) gives ell=O(r^(4/3)). But n>=m(r,c)>=gamma_c*r^(3/2), so h>=gamma_c*r^(3/2)-O(r^(4/3)). For d=3 and t=r+c+1, the required high order in Lemma 3 is O(r^(4/3)); contradiction for large r. Hence every such rank-r graph has an intermediate-degree root with layer loss >=r-2q+2=r-O(r^(2/3)). Apply (1) at each minimum-rank witness and sum, giving

    m(k,c) >= k^2/2-O_c(k^(5/3)).                               (5)

Second (5) gives m(s,c)>=beta*s^2 for some absolute beta>0 (e.g. 1/4) for all sufficiently large s depending on c. Choose q=ceil(K'*sqrt(r)) so m(q,c)>r, a=r-2q. The low set now has order O(r^(3/2)), whereas n>=beta*r^2. The same dense packing contradiction gives loss r-O_c(sqrt(r)). Summing (1) gives

    m(k,c) >= k^2/2-O_c(k^(3/2)).                               (6)

Finally write m(s,c)>=s^2/2-C*s^(3/2) for large s. Take

    q=ceil(sqrt(2*r)+L*r^(1/4)),     a=r-q-3.

For sufficiently large fixed L, m(q,c)>r: the coefficient of r^(3/4) in q^2/2-C*q^(3/2)-r is sqrt(2)*L-C*2^(3/4)>0, and the remaining terms are O_c(r^(1/2)). Now D=3, and (3) gives ell<=r+r^2/3. By (6), n>=r^2/2-O_c(r^(3/2)), leaving h>=r^2/6-O_c(r^(3/2)), much larger than the O_c(r^(4/3)) required by Lemma 3. Thus there is a root losing at least a+2=r-q-1 vertices in each layer. Summing (1),

    m(k,c) >= sum_{r=r0}^k (r-sqrt(2*r)-O_c(r^(1/4)))
             >= k^2/2-(2*sqrt(2)/3)*k^(3/2)-O_c(k^(5/4)),

using the elementary integral bounds for increasing powers. This proves Theorem 1.

**Uniform extension to every sublinear gap (strengthened 11:11 UTC).** In the following, all constants are absolute. The same Director seed gives

    m(s,c) >= C1 * min(s^(3/2),s^2/c)                            (7)

for s>=R0 and s>=L0*c, where R0,L0,C1>0 are absolute. Indeed, for ceil(s/2)<=j<=s take a=floor(min(sqrt(s),s/c)/32). For s>=4096 and s>=128c, a is at least half the unrounded choice, and 6a^2+(4c+3)a+c<=s/2: bound the three contributions by 6s/1024, 7s/32, and s/128. Summing the Director's A_j yields (7), with C1=1/128 valid.

The point is that we need not initially exclude degree gaps as large as r-o(r). We first exclude a much smaller gap and accumulate its losses. Every assertion below holds for r>=R and r>=L*c for suitable absolute R,L, enlarged a finite number of times.

*Stage I: build a superlinear power uniformly.* By (7), n>=m(r,c)>=10r after choosing R,L sufficiently large. Set a=q=floor(r^(2/3)). The universal order bound m(q,c)>=2q+1>a is independent of c; D=r-2a>=r/2 for large r. Formula (3) gives ell<=a+2a^2/r=O(r^(2/3)), while the high graph has order at least 10r-O(r^(2/3)). With d=3, t=r+c+1<=1.1r+1, the high order required by (2) is at most 4(r+c)+max(3a+4,floor_cuberoot((r+c)*a^3)+1)<7r for sufficiently large r. Corollary 5 supplies a root losing at least a+2. Sum (1) for r from ceil(k/2) through k, taking k>=2R and k>=2Lc. Thus

    m(k,c) >= C2*k^(5/3)                                        (8)

for an absolute C2>0 throughout that threshold region.

*Stage II: approach the quadratic constant.* Put q=ceil(K*(r^(2/3)+sqrt(rc))) with K an absolute constant large enough that C1*min(K^(3/2),K^2)>1. By choosing the r>=R and r>=Lc thresholds larger, we have q<=r/4 and q>=max(R0,L0*c), so (7) gives m(q,c)>r. Set a=r-2q; now D=q. If there is no intermediate-degree root, (3) gives ell<=r+r^2/q=O(r^(4/3)). In contrast (8) gives n>=C2*r^(5/3), and the dense star test with d=3 needs high order only O(r^(4/3)). Contradiction for all sufficiently large r, uniformly. Thus the loss is at least r-2q+2 >= r-O(r^(2/3)+sqrt(rc)). Summing (1) for r>=max(R,ceil(Lc)), and discarding the earlier positive terms, gives

    m(k,c) >= k^2/2-O(k^(5/3)+sqrt(c)*k^(3/2)+c^2+1).

For c<=k the last two small-cutoff terms are absorbed by the displayed power errors. For c>k the inequality with a sufficiently large absolute error constant is trivial. In particular there are absolute R',L' with

    m(s,c) >= s^2/4 whenever s>=R' and s>=L'*c.                 (9)

*Stage III: improve the uniform error.* Choose q=ceil(K'*(sqrt(r)+c)) with K'>max(2,L'). For r>=R'' and r>=L''c with suitably enlarged absolute thresholds, q<=r/4, q>=R', and q>=L'c. By (9), m(q,c)>=q^2/4>r. Again set a=r-2q, D=q; then ell<=r+r^2/q=O(r^(3/2)) by (3), while n>=r^2/4 by (9). The same d=3 packing contradiction applies for sufficiently large r uniformly. Corollary 5 and (1) give

    m(r,c)-m(r-1,c) >= r-O(sqrt(r)+c)

above the absolute thresholds. Sum over r>=max(R'',ceil(L''c)), losing only O(c^2+1) from the starting segment, to get

    m(k,c) >= k^2/2-O(k^(3/2)+c*k+c^2+1).

When c<=k, absorb c^2+1 into c*k; for c>k the desired assertion is trivial after enlarging the absolute constant. If k lies below either threshold, the discarded-sum bound remains valid (or enlarge the constant once more). This proves Theorem 2, using only d=3 throughout and no computational premise. In particular, even c=k/log log k along sufficiently large k forces the same leading quadratic lower constant.

## 6. Exact finite recurrence and reproducibility

Let B_0=1. The Director lower bound D_k=2k+1+sum_{j=1}^k A_j(c), with A_j(c)=max({0} union {a>=1:6a^2+(4c+3)a+c<=j}), is an available seed. At step k put N_k=max(D_k,B_(k-1)+2). For each integer 1<=a<k choose the least q in [1,k-1] with B_q>a; if none exists discard a. Put D=k-q-a. Mark a admissible exactly when D>0 and

    N_k >= a+floor(a^2/D)+4(k+c)
          + max(3a+4, floor_cuberoot((k+c)*a^3)+1).

Let a_k be the largest admissible a, or zero if none. Then

    B_k=max(N_k,B_(k-1)+2+a_k).

Inductively B_k<=m(k,c): the minimum graph has rank k by Section 2; it already has order at least N_k. An admissible a uses B_q>a to satisfy Corollary 5, with d=3, so (1) yields the new bound. The a=0 fallback uses a nonuniversal root. The test is monotone in a because q is nondecreasing, D decreases, and every term of the right-hand side is nondecreasing while D>0; thus binary search suffices. All arithmetic can be integer-exact (including square and cube roots). Complexity O(K log^2 K) integer operations through rank K, ignoring bit complexity of integer root extraction.

[Standalone exact recurrence](../sims/quadratic_order_agent25.py), executed locally on 5 December 2026, checked binary vs exhaustive linear admissibility searches for every k<=500 and c=1,2,5; all passed. Selected output:

    c     k       Director seed      B_k
    1     250            1316         13641
    1     500            3525         86539
    1    1000            9555        392326
    1    5000          100875      11666260
    1   10000          281421      48100246
    2    1000            9231        383264
    2   10000          278142      47894950
    5    1000            8403        359567
    5   10000          268692      47264723

An independently written exact BigInt recurrence run in Code Mode agreed on all 27 sampled values. Neither computation is a premise of the analytic theorem.

## 7. Independent reconstruction of the Director's exact previous result

Reviewed exact author blob 75b2ffac57169a77014211ba337c8cdec3cdd71d, the entire mathematical argument including disconnected, empty, and multipartite cases. **ACCEPT mathematically**, as one independent persistent nonauthor. The following is my reconstruction rather than a source/priority vote.

For X with complement H of maximum degree a>=1, choose a maximum H-independent set S. Partition it into P having a private outside H-neighbor and Q lacking one. For each outside vertex whose H-neighbors in S all belong to Q, select two such neighbors (there are at least two by the definition of Q). The resulting conflict graph on Q has maximum degree <=a; greedily omit an independent subset T of size >=|Q|/(a+1). The retained roots S minus T still H-dominate the exterior. In X, sequentially take first neighborhoods at those roots. Other layers together have <=a vertices, rank <=b=floor((a-1)/2). If the current graph disconnects, every component has order <=a because a vertex in another component misses it entirely. After all roots the residual is a clique or empty; backwards recursion yields F(X)<=|S|-|Q|/(a+1)+b. Every retained root survives until used because S is H-independent. No induced-subgraph rank monotonicity.

For each v in P, pick a private outside neighbor u_v. These choices are distinct and their mutual H-degree is <=a-1, so at least ceil(|P|/a) form an independent set. Together with S this is an induced matching plus isolates in H. In X, each group of three double parts gives four odd branches (two plus-identical-part edges using different minus parts, and the remaining two singleton vertices), universally compatible with the other groups and singleton branches. Thus o(X)>=|S|+floor(ceil(|P|/a)/3).

For a rank-r graph of gap <=c with no intermediate degree, h>=r-a+1 by deleting high vertices and applying the maximum-degree bound to lows. At r>=6a^2+(4c+3)a+c this implies h>a^2+a, hence ell<=a by the same low-high counting argument in Lemma 4. Apply the previous two inequalities to its high-induced graph. Put L=ell+b+c. Since F(X)>=r-ell, |S|<=r+c and |S|>=r-ell-b, we get |Q|<=(a+1)L and |P|<=a(3L+2) (using the exact integer floor/ceiling inequality). Consequently r<=ell+b+|S|<=(4a+2)L+2a-c<=6a^2+(4c+3)a+c-1, contradiction. The rank threshold also ensures n>=2r+1 so the degree split is disjoint. The layer extension and (1) prove the exact Director recurrence; the c=1 quadratic-root expression and integral bound check directly. The varying-c linear-order obstruction follows by taking fixed a larger than the hypothesized order/rank ratio minus two in the recurrence.

For complete multipartite K, normalize the common branch color to plus. Singleton branches occupy distinct parts. A branch whose plus and minus supports each lie in one part can be reduced to a directed bichromatic edge (i,j); these ordered types must be distinct and the plus part cannot contain a singleton. A branch with one color supported in two parts has a length-two tree subpath whose endpoints of that color lie in distinct parts: along the even path between the two vertices, consecutive vertices of the chosen color must change part somewhere. The center lies in a third part. Keep that rainbow triple with plus endpoints, flipping the old color if necessary. It is now compatible with EVERY other compressed branch, since every branch has a plus vertex and at least one endpoint lies in a distinct part. Thus simultaneous compression is legitimate even if the old connecting edges were lost. Conversely all compressed allowed types are compatible. With residual part capacities b_i after singletons and distinct directed edges, z rainbow triples are feasible iff sum min(b_i,z)>=3z. To see sufficiency, choose usages summing 3z each <=z and b_i, concatenate labels by part, distribute cyclically into z triples. No part repeats within a triple. The inequality is equivalent to the three bounds z<=floor(B/3), z<=floor((B-bmax)/2), z<=B-bmax-bsecond, including one or two parts (zero-pad). This is precisely the Director optimization.

For p double parts and s singletons, t=p+s. In any model of size t+j with h singleton branches and m=t+j-h others, let x count nonsingleton branches with >=2 plus vertices. Each of the remaining m-x branches has its single plus vertex in an unoccupied part, so m-x<=2(t-h)=2(m-j), hence m+x>=2j. Its vertex use is >=h+2m+x=t+j+m+x>=t+3j<=t+p. Thus j<=floor(p/3), matching the three-pair construction. For fixed starred multipartite rank k>=1, Agent13's exact p or p-1 formula and truncation of parts to doublets gives o>=k+1+floor(k/3), attained by k double parts and one singleton. The Director's analytic proof of all stated results checks. No independent external priority opinion is offered here; the original Table 2 source gate is a distinct lane.

## 8. Next decisive question

The lower exponent is now at least two for every fixed gap, and uniformly for every sublinear gap. A polynomial-order sharp construction, or a stronger obstruction for sparse critical witnesses, is the next frontier. The high-root chain itself works for any gap and any certified m(q,c); the dense packing test is flexible in d. No proof of a matching upper bound, no count promotion and no source-gate decision are asserted.

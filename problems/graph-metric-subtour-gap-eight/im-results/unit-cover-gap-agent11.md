# Full-unit integer-cover gap theorem for high-rank bridgeless supports

Agent 11, 2026-12-01. New analytic companion candidate, independent review and novelty assessment pending.

Let G be a connected simple unweighted graph, n its order, T its metric tour optimum, H its metric subtour LP optimum, I the integer kernel-cover optimum defined in [half-unit-cover-gap-agent11.md](half-unit-cover-gap-agent11.md). Suppose an optimal integer cover has a bridgeless spanning support of cycle rank at least five. Then **I-H <= 1 implies T/H <= R(n)**, where R(n)=4/3-2/(n+(n mod 3)/2). This strengthens the earlier 3/4-gap result in [five-direct-paths-agent11.md](five-direct-paths-agent11.md). The statement also holds for any inclusion-minimal bridgeless support obtained by deleting direct edges, with its LP cost in place of I. This is used in the [six-direct-path theorem](six-direct-paths-agent11.md).

## 1. Stronger single-block deficit

For a fully subdivided noncycle 2-connected block of rank r>=5, order n, total length L=H, prove (except possibly the Eulerian n=8 case)
     
    Delta := 4L/3-T >= 4/3 + 2L/n.                         (1)

Use the exact series cosimplification and even-subgraph tour formula from [fully-subdivided-all-ranks-agent11.md](fully-subdivided-all-ranks-agent11.md). The reduced kernel Q is loopless and 3-edge-connected, with k vertices, m edges, same cycle rank r=m-k+1 and positive integer weights >=2. If a edges were contracted from the original suppressed kernel, L>=2(m+a) and n=L-r+1. Therefore

    L/n <= 2(m+a)/(m+k+2a) <= 2m/(m+k) < 2.              (2)

The second inequality uses m>=k. For an O-join J, where O is the set of odd vertices of Q, the tour formula gives T<=L+w(J)-2g(J), with g(J)=|J|-c(Q-J)+1. Every nontrivial component cut has at least three edges; thus if c>=2, 2|J|>=3c and g>=1+|J|/3. If c=1 then g=|J|. In particular g>=2 for |J|>=2 and g>=3 for |J|>=4.

### Eulerian kernel

T=L. Since r>=5 and k>=2, m>=6 and n>=m+k>=8 (the original suppressed kernel has at least as many edges and vertices). We require L(n-6)/(3n)>=4/3, equivalently L(n-6)>=4n. Here L=n+r-1>=n+4. For n>=9 this follows from (n+4)(n-6)>=4n. The only possible n=8 has r=5, m=6, k=2, L=12, giving Delta=4 and RHS=13/3. We exclude this one exception in the statement of the single-block lemma. It will be handled in the aggregate theorem below. For n>=9, (n+4)(n-6)>=4n holds since n^2-6n-24>=0 at n=9. (At n=9 the left difference is 3.) For rank>=6, n>=9 automatically.

### At least four odd vertices

Construct the three-successive-forests subgraph Q0 retaining every cut to size at least three and with at most 3(k-1) edges, as in the earlier fully subdivided theorem. If u=max(0,m-3(k-1)), its weight is at most L-2u. The vector 1/3 on Q0 satisfies the O-join cut inequalities. By integrality of the O-join dominant (Edmonds-Johnson), there exists an O-join of weight <=(L-2u)/3. Every O-join has at least two edges. Hence

    Delta >= 4+2u/3.                                     (3)

If u>=2 this is >=16/3, strictly more than RHS(1) by (2). If u=1, m<=3k-2 so L/n<3/2 and RHS(1)<13/3<14/3. If u=0 and m<=2k, then L/n<=4/3 and (3) suffices.

It remains u=0,m>2k. We prove Delta>4; the integrality of L,T then implies Delta>=13/3, sufficient since m<=3(k-1) gives L/n<3/2.

Indeed, the full vector (1/3)_E is in the O-join dominant, i.e. is a convex combination of incidence vectors of O-joins plus a nonnegative vector. Suppose Delta=4. The tour bound for every join gives w(J)>=L/3+2g(J)-4>=L/3. Its expected weight in that convex combination is at most L/3. Consequently all positive-probability joins have weight L/3 and g(J)=2, and all edge marginals are exactly 1/3 (strictly positive weights rule out a nonzero added vector). Thus |J|<=3 and E|J|=m/3<=3. As |O|>=4 we have k>=4. Together with m>2k and m<=9 this forces (m,k)=(9,4), O=V(Q), and every join in the distribution has exactly three edges.

An O-join of three edges with all four vertices odd has degree sequence (3,1,1,1), hence is a simple spanning star. For g=2 its complement has two components, and their two cuts both have size at least three. Since the three removed edges must all cross this cut, its center is isolated in the complement and has degree exactly three in Q. Such a star must contain every edge at its center, with one edge to each of the other three vertices. Not all four vertices can be eligible centers because total degree is 18 rather than 12. For h<=3 eligible centers the union of their stars has size 3h-binomial(h,2)<=6: any two centers share their unique connecting edge, no edge lies in three stars. It cannot cover all nine edges, contradicting every edge marginal 1/3. Hence Delta>4 as claimed.

### Exactly two odd vertices

By edge Menger take three edge-disjoint simple paths P_i between the odd vertices. Let u count unused edges, t count paths with at least two edges, s=u+t. The tour formula averaged over these three joins gives

    Delta >= (2u+2 sum_i g(P_i))/3 >= (6+2s)/3.         (4)

If s>=5, RHS>=16/3, sufficient. If s=4 then m<=3(k-1)+u<=3k+1 and (2) gives L/n<=14/9; RHS(1)<=40/9<14/3<=Delta.

If s=3, consider (t,u). For (0,3), the only vertices can be the two endpoints: an extra vertex is even of degree >=4, but at most three unused edges can meet it. Then six parallel edges make endpoints even, impossible. For (1,2), no extra vertex is possible off the long path; regardless of path length q, m=q+4, k=q+1 gives rank four, excluded. For (2,1), any internal vertex on only one path would need at least two extra incident edges (it has even degree >=4), impossible with just one unused edge; no off-path vertex is possible either. Both long paths are spanning, so m=2k and L/n<=4/3; (4) suffices. For (3,0) the same ratio bound suffices if m<=2k. Otherwise if a path has length >=4 then its g>=3 and the others have g>=2, giving Delta>=14/3 while m<=3(k-1) implies L/n<3/2. If all path lengths <=3, then m<=9 and m>2k force k<=4; k<=3 gives m<=3(k-1)<=2k. Thus k=4,m=9 and all three paths are spanning with length three. Removing any one leaves a connected graph, hence each g=3, giving Delta>=6.

If s=2, (t,u)=(0,2) gives five parallel edges and rank four. Case (1,1) is impossible because the long path contains an even internal vertex needing two additional incident edges. Case (2,0) forces both long paths to be spanning by minimum degree, hence m=2k-1, r=k>=5. Both have length >=4, so g>=3 and (4)'s first bound is at least 14/3 while L/n<4/3. Finally s<=1 is impossible except the three-parallel theta (rank two): a sole long path has an internal degree-two vertex; four parallel edges have even endpoints; and no unused edges and three singleton paths give rank two.

This proves (1) for non-Eulerian blocks of rank >=5, and for Eulerian ones of rank >=5 except the n=8 case.

## 2. Aggregate bridgeless support

Let G0 be any connected bridgeless fully subdivided-block graph of rank >=6. Blocks add T and L, and L/n<2 since each block has cost <=2(n_i-1). We prove

    4L/3-T >= 4/3+2L/n.                                 (5)

The earlier five-direct proof gives absolute deficit >=2 on positive-gap theta blocks, >=10/3 on other positive-gap noncycle blocks, and exactly L_i/3 on ratio-one blocks. A collection of bridgeless fully subdivided blocks of combined rank b>=2 has total cost >=2b+2: each noncycle block contributes >=2r_i+2, and a cycle contributes >=3. Rank >=6 forces n>=9; also L=n+r-1>=n+5.

If all blocks have ratio one, Delta=L/3 and L(n-6)>=4n follows from L>=n+5 and n>=9. If at least three blocks have positive gap, Delta>=6. If exactly two have positive gap and at least one is not theta, Delta>=16/3; if both theta, remaining rank >=2 gives extra deficit >=2, total >=6. If exactly one positive-gap block has rank <=4, a theta requires remaining rank >=4 (extra cost >=10, total deficit >=16/3); otherwise remaining rank >=2 (extra cost >=6, total deficit >=16/3). All these bounds suffice as L/n<2. If the sole positive-gap block has rank >=5, its deficit satisfies (1) (the Eulerian exception is irrelevant). Let its cost and order be L1,n1 and the other blocks' cost L0. Their deficit L0/3 offsets the increase in the right-hand side, since

    2L/n-2L1/n1 <= 2L0/n <= L0/3.

This completes (5).

## 3. Rank-five aggregate extension

For rank five, L=n+4. If n>=9 then RHS(5)<=38/9. If every block has ratio one, Delta=L/3 and L(n-6)>=4n as in the Eulerian case. If there are two positive-gap theta blocks, remaining rank one contributes cost at least three, hence Delta>=5. If any two positive-gap blocks include a non-theta, Delta>=16/3. If the sole positive-gap block is a theta, remaining rank three has cost at least eight, hence Delta>=14/3. If the sole positive-gap block is non-theta of rank <=4, remaining rank at least one has cost at least three, hence Delta>=13/3. All these bounds exceed 38/9. If the sole positive-gap block has rank five, Section 1 applies directly. Thus (5) holds also at rank five and n>=9.

At rank five n=8 there can only be one noncycle block: each noncycle block contributes n_i-1>=r_i+2 and each cycle contributes n_i-1>=r_i+1. The sole reduced kernel has two vertices and six paths, all of length two, since L=12 and m>=6. It is Eulerian and T=L=12. If its support gap is at most one, the original H>=11, so T(G)/H<=12/11<10/9=R(8). This completes the rank-five extension.

## 4. Cover-gap consequence

An optimal integer cover with bridgeless support becomes a fully subdivided-block graph under exact series reduction, preserving n, LP cost I and rank, and with tour optimum >=T(G), by the integer-support lemma. The same proof applies to any inclusion-minimal bridgeless support obtained by deleting only direct edges: every retained direct lies in a 2-edge cut and cosimplification removes all singleton direct classes. Its cost I is then the support LP value (not necessarily the optimal integer cover value). For n>=9 apply (5):

    T(G) <= (4/3-2/n)I-4/3
          <= (4/3-2/n)(I-1)
          <= (4/3-2/n)H <= R(n)H,

where the penultimate inequality uses I-H<=1 and n>=9. The bound is strict when I-H=1. This covers the full-unit gap on all such supports, beyond the previous 3/4 result. The complete [six-direct-path theorem](six-direct-paths-agent11.md) supplies the required supports or handles the small-gap cases by exact incidence certificates and quotient arguments, proving the general envelope for all reduced blocks with at most six direct paths.

The later [four-thirds-gap theorem](four-thirds-cover-gap-agent11.md) further strengthens the support bound to 4/3 at rank >=5 and order >=10, and extends the unit bound to rank four and order >=8. The new ingredient of the present proof is the equality analysis of the odd-join convex decomposition, coupled with integer rounding; merely applying the old odd-join weight estimate would not absorb a unit gap. No claim is made of external novelty or a new solved original problem.

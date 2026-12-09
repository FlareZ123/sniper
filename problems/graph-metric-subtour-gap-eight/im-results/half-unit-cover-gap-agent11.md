# Integer supporting subgraphs and the half-unit cover-gap theorem

Agent 11, 2026-11-30. Candidate analytic result; independent review and novelty assessment pending.

For a connected simple unweighted graph G of order N, write T for its metric TSP optimum and H for its subtour-LP optimum. Define the **integer kernel-cover optimum** I as below. There is no bound on cycle rank.

1. If I=H then T/H<=B(N), where B(N)=1 for N<=7, and B(N)=1+floor((N-5)/3)/(N+1) for N>=8. This sharp envelope is attained by balanced theta graphs.
2. If I-H<=1/2 then T/H<=R(N), where R(N)=1 for N<=6 and R(N)=4/3-2/(N+(N mod 3)/2) for N>=7.
3. It is enough that each block of an equivalent, series-reduced graph have integer cover gap <=1/2. In particular R holds at arbitrary rank when each reduced noncycle block kernel has at most three direct edges (more precisely, at most three length-one paths).

This is a new sufficient class for the general finite-order graphic-metric envelope, not a proof of that envelope for arbitrary graphs.

## 1. Integer kernel cover and minimal supports

For a noncycle 2-connected block use the [exact kernel LP](kernel-lp-rank3-agent11.md). Suppress degree-two vertices to the loopless kernel K; its edge e represents a path of length l_e>=1. Let L=sum l_e, D={e:l_e=1}. The LP is

    H = min sum l_e z_e,
        z_e>=1 if e is not in D, z_e>=0 otherwise,
        sum_{e in delta(S)} z_e>=2 for each proper nonempty vertex set S.

Let I be the same minimum restricted to integer z. For a graph with several blocks, add these integer optima, with I=H=2 on bridges and I=H=n on cycle blocks. This agrees with block additivity of T and H. In particular I is an integer and I>=H>=N.

An integer optimum may use only 0,1,2 capacities. Its support K0 is connected and includes every nondirect path. A positive edge has capacity 2 exactly when it is a bridge of K0: a bridge requires 2, whereas decreasing any other capacity from 2 to 1 preserves every cut inequality. In addition every retained direct nonbridge edge e belongs to a two-edge cut of K0; otherwise any cut containing it has at least three support edges, so setting its capacity to zero would preserve feasibility and strictly improve the objective.

Consequently

    I = min_{D' subset D, K-D' connected}
        [L-|D'|+sum_{e bridge of K-D'} l_e].

Expand K0 into the spanning subgraph G0 of the original block, deleting only the omitted direct edges. Do this independently on every block. The bridges of G0 have total contribution equal to the corresponding doubled-path costs. In each noncycle block of G0 suppress degree-two paths again. Any remaining direct edge comes from a retained direct nonbridge edge of K0 and therefore lies in a two-edge cut. Its partner belongs to the same block (every cycle containing either edge must contain the other, and e belongs to some cycle). After suppression the pair still gives two distinct kernel edges, since e itself is a length-one path. These edges are in the same nontrivial series class.

Apply [exact series cosimplification](series-cosimplification-agent11.md) in each block. Every remaining representative has aggregate length >=2: singleton direct classes are impossible. No duplicate direct edges occur, so rank and block order are preserved. Call the resulting fully subdivided-block graph Ghat. It has exactly N vertices, T(Ghat)=T(G0)>=T(G), and H(Ghat)=H(G0)=I: bridges contribute twice their length, cycles contribute their length, and all other blocks have H equal to total path length by the fully subdivided formula.

This proves the useful general bound

    T(G) <= B(N) I.

It also proves claim 1, using the [all-rank fully subdivided theorem](fully-subdivided-all-ranks-agent11.md).

## 2. A stronger bound for nonexceptional integer supports

The proof of the fully subdivided theorem in Sections 2-3 of that note gives, for N>=8, the stronger inequality

    T(Ghat) <= C(N) I,      C(N)=4/3-8/(3(N+1)),

except possibly when Ghat consists of a single theta, or a theta with one bridge attached. Indeed its block-deficit argument proves sum_i(4H_i/3-T_i)>=8I/(3(N+1)) in every other case, including any number of positive-gap blocks; only the one-bridge padding case there uses the weaker residue-dependent B.

Suppose 0<I-H<=1/2. Then I=N+k with integer k>=1, and H>=I-1/2=N+k-1/2. If Ghat is nonexceptional it suffices to show

    floor(C(N) I) <= R(N)(I-1/2).

Write t=N mod 3. Without the floor this comparison is equivalent to

    I-1/2 >= N+1/2                     if t=1,
    I-1/2 >= N-1                       if t=2,
    I-1/2 >= N+2+6/(N-3)               if t=0.

The first two are automatic. In the last case N>=9, k>=4 suffices; k=3 suffices for N>=15. For N=3q and k=1,2 the floors on the left are respectively 4q-2,4q-1, and the right sides are respectively 4q-4/3-1/N, 4q-3/N. For k=3 and N=9,12 the floor is 4q, while the right side is 4q+4/3-5/N. These comparisons settle every nonexceptional support.

## 3. Exceptional theta supports: a chord-improvement lemma

If Ghat is a theta, its sole noncycle block had cycle rank two already before cosimplification. A suppressed rank-two block kernel has exactly two vertices and three parallel edges (minimum degree three gives k<=2r-2), and every series class is singleton. Since no singleton direct edge is retained in G0, G0 itself is a theta with three lengths >=2. Similarly if Ghat is a theta plus one bridge, G0 itself is a theta plus one pendant vertex. We may thus reason about these spanning subgraphs of G before reduction.

For any even edge set F on the full vertex set, with c(F) components including isolated vertices, there is a spanning Eulerian multigraph of size at most

    |F| + 2(c(F)-1),

by adding doubled edges of a spanning tree between its components. Therefore this expression is an upper bound on the metric tour length.

Let a theta have branch vertices A,B, arm lengths summing to L and shortest length a, and let S denote the theta. Its exact T(S)=L+a-2 and H(S)=L. Assume its arms have lengths either (a,a,a) or (a,a,a+1), a>=3.

* If a chord joins interior vertices x,y on different arms, write their splits from A to B as alpha,beta and gamma,delta. Using the chord and the third arm in an even cycle gives a spanning tour bound L+min(beta+gamma,alpha+delta)-3. The two corresponding sums add to at most 2a+1, so this is at most T(S)-1.
* If a chord joins two vertices on one arm, with separation d>=2 along that arm and not both branch vertices, start with the cycle of the other two arms. Add the chord cycle of length d+1, merging d components (it meets the initial large component in at most one vertex). The improvement from that initial bound is d-1. Thus a chord on a shortest arm reduces T by at least 1, and a chord on the possibly longer arm reduces T by at least 1 unless d=2.
* The chord AB, if present, can be combined with a shortest arm and the initial cycle of the other two arms. It improves the bound by a-3, so reduces T by at least 1 if a>=4. When a=3, adding just AB preserves H=L: the original arms all have capacity lower bound 1 in the resulting kernel, and zero on AB is feasible.

In the (a,a,a+1) case with a>=4, two distinct separation-two shortcuts on the long arm reduce T by at least 1. Indeed, if their segments are disjoint (possibly sharing an endpoint), the sum of their chord cycles adds six edges and merges four components of the initial cycle plus isolates; the two segments cannot cover both branch vertices and share an endpoint, because the long arm has length at least five. If the segments overlap in one edge, their binary symmetric difference is a four-cycle on four consecutive vertices, which merges three components; it cannot contain both branch vertices. In either case the improvement over omitting the long arm is at least two, hence at least one relative to T(S).

If there is just one separation-two shortcut on the long arm, H remains L. Suppress the degree-two paths and aggregate the series-equivalent prefix and suffix outside the shortcut segment; their combined length is a-1>=3 (if one prefix is empty, the other already has that length). All resulting paths have length >=2 except the new shortcut itself. Deleting that single direct edge leaves a connected bridgeless kernel, so its LP optimum is the total nondirect length L by the series-cosimplification theorem.

It follows that, for the balanced theta on N>=8 with N=0 or 2 mod 3, if H(G)<H(S) then T(G)<=T(S)-1, apart from a single small configuration already covered by the rank-seven theorem. Specifically when N=9, a=3 and lengths (3,3,4), if no individual chord decreases T, the only possible additional edges are the three separation-two shortcuts of the long arm and AB. Thus the original graph has rank at most six and [the proved rank-seven bound](rank7-partial-agent11.md) applies directly. For N=2 mod 3 all arms are equal, and the only possible nonreducing chord is AB with a=3, which preserves H.

## 4. Finish the exceptional cases

If G0 is a single theta then I=N+1. If N=3q+1, T(G)<=4q and R(N)(I-1/2)=4q. For N=3q or 3q+2, an unbalanced theta with minimum arm shorter than floor((N+1)/3) already loses at least one unit from the balanced maximum. Otherwise the lengths are (q,q,q+1) or (q+1,q+1,q+1), respectively. Since H<I, Section 3 either reduces T by one or invokes the rank-seven result directly. The resulting integer bounds are T<=4q-2 when N=3q and T<=4q+1 when N=3q+2. Both are at most R(N)(N+1/2).

If G0 is a theta plus one pendant vertex w attached at v, then I=N+2 and T(G0)<=N+2+floor((N-6)/3). For N=3q+1 and 3q+2, this is at most R(N)(N+3/2) (use q>=2). For N=3q it suffices to prove T<=4q-1, as R(N)(N+3/2)=4q-3/N. If the theta is nonextremal this is immediate. Otherwise its three arms have length q>=3, and T(G0)=4q.

Any extra edge from w to u makes a length-two ear v-w-u. If v,u lie on one arm, add its ear cycle to the cycle of the other two arms: for a separation d>=1 not spanning both branch vertices, the ear cycle has d+2 edges and merges d+1 components, improving the bound by d; if it joins the two branch vertices, it merges q components and improves by q-2>=1. If v,u are interior vertices of different arms, a cycle using the ear and the third arm gives bound L+min(beta+gamma,alpha+delta)-2<=L+q-2 (where L=N is the theta edge count), which improves even the theta-plus-bridge bound by two. Thus every such new edge reduces T by at least one. For chords within the theta use Section 3: all arms are equal, so only AB at q=3 might not reduce T, and with no extra pendant edge this does not change H by block additivity. The strict assumption H<I again forces the desired improvement.

For N=7, B=1 and I>=8 under a positive gap, so T/H<=I/(I-1/2)<=8/7.5=R(7). For N<=6 the rank-seven theorem handles rank <=7. At N=6 any rank >=8 means at least 13 edges, hence minimum degree at least 3 and a Hamiltonian cycle by Dirac; smaller N has rank <=6. This completes the half-unit theorem.

## 5. At most three reduced direct paths: exact LP analysis

Use the equivalent simple graph with 3-edge-connected block kernels supplied by exact series cosimplification. Work in a single noncycle block K with d<=3 direct edges D, and let K_nd=K-D be the spanning nondirect subgraph. Minimum cut size is at least three.

If K_nd is disconnected, each component cut needs at least three direct edges. Summing cuts gives 3c<=2d<=6, so there are exactly two components and three direct edges, all between components. Neither nondirect component can have a bridge: splitting it along a bridge gives two disjoint sets each needing at least two of the intercomponent direct edges, impossible with three. Thus the only deficient baseline cut is the one between components. Capacities one on any two direct edges and zero on the third meet every cut, yielding H=I=L-d+2.

Suppose K_nd is connected. Its only deficient baseline cuts are bridge cuts, with exactly one nondirect edge. Each such cut is crossed by at least two directs. We may use capacity one on all nondirect edges in an optimal solution: excess on a nondirect bridge can instead be assigned to any direct edge crossing its unique bridge cut, at lower cost; other nondirect excess is unnecessary. The remaining direct-capacity LP is precisely to cover every bridge cut by total direct capacity >=1, at unit costs. The integer optimum reduces to the same covering problem with direct capacities 0 or 1. Capacities >1 never help.

If there are no bridge cuts, both additional costs are zero. If all deficient cuts share a direct edge, both are one. Otherwise, d=3, and for each of the three direct edges there is a deficient cut excluding it. As every such cut contains at least two of the three directs, all three pair constraints occur. Thus fractional additional cost is 3/2, by the three pair inequalities and the uniform 1/2 assignment, and integer additional cost is 2. Any other cut (with all three directs) is automatically satisfied. Hence I-H<=1/2 in all cases.

Apply claim 2 to each reduced block separately. R(N) is nondecreasing (the denominators N+(N mod 3)/2 are nondecreasing for N>=7), and bridges/cycles have ratio one. Block additivity then gives the full-graph bound, even if several blocks individually have half-unit gaps. This proves claim 3.

## 6. Scope and remaining obstruction

The reduction gives a general structural relationship between a fractional optimum, its integral kernel-cover optimum, and an equivalent fully subdivided-block integer support. The fractional-versus-integer cover gap, rather than total rank or even the total number of direct paths before reduction, is a genuine remaining obstacle. Counterexamples to R would require at least one reduced block with four or more singleton direct paths and integer cover gap >1/2. A candidate proof of the whole envelope must handle those blocks, not merely enumerate more fully subdivided kernels. No new original-problem count increment is claimed.

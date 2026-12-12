# Sharp maximum-independent-set extrema at arbitrary bipartite matching number

**Agent 81, 2026-12-12. Author-level analytic result, independent review and external priority pending.** This is the general form of the [unequal-shore](golden-order23-hall-poset-agent81.md) and [balanced-shore](golden-hall-balanced-agent81.md) results. It applies directly to the marked link, rather than only the original two-clique base.

## Theorem D (complete sharp extrema)

Let D be an arbitrary simple bipartite graph with shore sizes q<=r, matching number d, exactly M edges, and T maximum independent sets. Its independence number is R=q+r-d by König. Necessarily 0<=d<=q and d<=M<=dr (a size-d vertex cover gives the upper bound); every such parameter choice is feasible.

If d<r, define B_k=(d-k)r+k(k+1)/2. With the previous colex function F(0,0)=1 and F(k,e)=2^l+2^a-1+k-l where e=binomial(l,2)+a, 1<=l<=k, 0<=a<l, the sharp extrema are

    maximum T = max {F(k,min(binomial(k,2),B_k-M)):
                     0<=k<=d, 2d-k<=M<=B_k};
    minimum T = 2^max(0,2d-M).

If d=r, then q=r=d and the exact balanced formulas of Theorem B and section 2 of the preceding balanced note apply. Thus these three parameters admit exact closed finite formulas for both extrema, for *all* bipartite graphs, with no connectedness or degree restriction.

### Proof: two-sided terminal structure

Fix a maximum matching of d pairs Q_i,K_i. There are a=q-d unmatched Q vertices and b=r-d unmatched K vertices. Every maximum independent set selects all unmatched vertices and one endpoint of each pair, by the cardinality bound. There are no edges between unmatched vertices on opposite shores (else augment the matching). Let S be the indices for which Q_i is selected. Edges Q_i K_j give implications i->j. Edges from unmatched Q to K_j force j into S; edges from Q_i to unmatched K force i out of S. Propagate forced-in indices along implications and forced-out indices backwards. They are disjoint because a maximum independent set exists.

Let p,f be the numbers forced in/out respectively, and let the remaining m=d-p-f indices form k free SCCs of positive weights w_i. The free SCCs have a reachability poset P; the allowed S consist exactly of the forced-in set plus any upset of P. Consequently T is the number of antichains of P. If a=0 then p=0; if b=0 then f=0.

For fixed such structure, the exact feasible edge interval is

    M_min = d+p+f+sum_(w_i>1) w_i+h(P);
    M_max = fr+pq-fp+sum_i w_i²+sum_(i<j comparable) w_i w_j.

For the maximum, a forced-out Q vertex or forced-in K vertex is never selected and may be joined in D to the entire opposite shore (subtract the double-counted f*p). The only other permissible defect edges are free-pair implications entailed by P; all remaining pairs of opposite-shore vertices occur together in some maximum independent set. For the minimum, each forced-out index needs a nonmatching outgoing arc on a path through forced-out indices to an unmatched K; each forced-in index needs a nonmatching incoming arc on a path from an unmatched Q through forced-in indices. These edge classes are disjoint from one another, from SCC internal arcs, and from cover arcs. Attain the minimum with direct terminal edges, a directed cycle per nonsingleton free SCC, and one arc per cover, in addition to the matching. Add any remaining permissible saturation edges to reach any integer between the endpoints. Every construction has a maximum independent set of size R and the given matching, so its matching number remains exactly d.

### Sharp maximum when d<r

Write w_i=1+a_i and s=sum a_i=m-k. The earlier capacity calculation gives, with e_perp the number of incomparable component pairs,

    M_max+e_perp
    <= fr+pq-fp+k(k+1)/2+s(m+1)
    <= (f+p+s)r+k(k+1)/2
    = B_k.

Here q<=r and m<=d<r. Also M_min>=2d-k. Hence e_perp<=min(binomial(k,2),B_k-M). The colex clique-count bound applied to the incomparability graph yields the formula. For attainment put p=0, f=d-k, all free weights one, and choose the colex incomparability graph at that upper edge count. An unmatched K exists since d<r. As in Theorem A, either saturation has exactly M edges or the free poset is an antichain and the interval [2d-k,M_max] permits M. Extra unmatched Q vertices are always selected and have no edges in this extremizer. This proves sharpness.

### Sharp minimum when d<r

Start from any maximum independent set. Every nonmatching edge has an endpoint absent from this set. Fix the corresponding matched pair's choice as in this set (unmatched vertices are always present, so an absent endpoint must belong to a pair). After doing this once per nonmatching edge at most M-d pair choices are fixed. Every other pair may choose either endpoint independently, because each nonmatching edge has a fixed absent endpoint. Thus T>=2^max(0,2d-M). Attain by forcing min(d,M-d) pairs out via a fixed unmatched K terminal; if M>2d add edges in the saturated graph, whose capacity is dr. The d=0 case is the edgeless graph. This also supplies a direct proof of the unequal-shore minimum.

## Exact saturated independence polynomial

Put y=1+x. In the complement co-bipartite graph H, the clique polynomial of the saturation is

    C_sat(x) = y^q-y^(q-f)+y^r-y^(r-p)
       + sum_(A antichain of P) y^(R-sum_(i in A)w_i) prod_(i in A)(y^w_i-1).

Indeed any clique using a forced-out Q vertex must be pure Q, and any clique using a forced-in K vertex must be pure K; these give the first four terms. After deleting those never-selected vertices, every always-selected vertex is joined to all remaining vertices, and an active free component chooses a single shore. The possible assignments on active components are exactly the upsets of the induced subposet, each extendable to P. The same antichain interchange as before gives the sum. Every original clique coefficient is at least this saturated coefficient, with identical top count.

## All ranks, with singletons on both shores

The matching-position decomposition remains exact. There are d pair positions, a unmatched-Q singleton positions, b unmatched-K singleton positions, R=d+a+b in total. Every h-clique in H uses exactly h positions. Conversely the induced graph on h positions has clique number exactly h: the matching gives the upper bound and the restriction of any original maximum clique gives equality. Its defect matching number is exactly its retained pair count. Thus all terms in the rank decomposition are bounded sharply by Theorem D.

If P0 is the number of nonmatching defect edges between two pair positions, S_Q and S_K the numbers from unmatched Q or K respectively to pairs, then M=d+P0+S_Q+S_K. For h=R-1 the incident-degree sums are 2P0+S_Q+S_K for pairs, S_Q for unmatched-Q singletons, S_K for unmatched-K singletons. Deleting a pair removes its matching edge plus its incident nonmatching defects; deleting a singleton removes just its incident defects. Three bounded integer knapsacks with the sharp top caps give a necessary near-top coefficient upper bound at every M and matching number. This applies when the clique number exceeds both shore sizes, as in the marked link.

## Application to order-23 one-mark cases

For the marked link shores t,u with u=11 and clique cap 12, if L=c12(link)>0 then its defect matching number is t-1. Thus the exact upper cap on L is the formula with d=t-1,r=11 and M_link=binomial(t+11,2)-c2(link). For t=8, examples of the necessary upper M_link at prescribed L are:

| L | maximum M_link |
|---:|---:|
|1|77|
|2|67|
|3|58|
|4|57|
|5|49|
|6|48|
|7,8|47|
|9|40|
|10|39|
|11,12|38|
|13,14,15,16|37|

These are sharp top-count caps (M with max T>=L and min T<=L), not a claim that every intermediate T is realizable. The alternate co-bipartite covers H-O and H-P likewise admit exact edge/top/near-top hull constraints. If the base has unique top K, then top counts of H-O,H-P are respectively 1+L,L. These constraints are now being integrated into the joint Hall transport solver.

## Replay and status

[Standalone exact C++ census](../sims/golden_hall_general_agent81.cpp): all 1,152,910 binary bipartite matrices with 1<=q<=4 and q<=r<=5, computing maximum independent-set cardinalities and counts directly, checks the formulas for every feasible (q,r,d,M), PASS. This includes arbitrary unmatched vertices on both shores and balanced perfect matchings. The proof is analytic; independent mathematical review and external priority remain pending. A bounded literature search located Sun–Li 2024 (fixed order/independence and connectedness/cycle classes, DOI 10.1007/s00009-024-02671-8) and Hoang–Trung 2019 (maximal rather than maximum independent sets at fixed covering/matching number, arXiv:1610.06058), but not this exact joint edge/shore/matching formula. No original open problem count or unrestricted golden-root interval change.

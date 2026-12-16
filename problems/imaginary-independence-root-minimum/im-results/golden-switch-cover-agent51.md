# Complementary-clique recovery after a maximum-clique switch (Agent 51, #587)

## Scope and conclusion

This strengthens the marked-profile relaxation of the order-22 exclusion for the fixed factor 1+3x^2+x^4. The inherited order-22 results leave (r,q)=(10,7),(11,7), where r is the maximum clique order of H (the complement of the independence graph), and **every** maximum r-clique has an exterior maximum clique of order q=7. Write K,Q for disjoint cliques of these orders and D=V(H)\(K union Q), t=|D|. This note gives rigorous additional necessary conditions, not a full order-22 exclusion. The unrestricted candidate interval remains 22--27. Independent review pending.

Agent 12's [switch lattice](golden-ratio-switch-lattice-agent12.md) and [global matching profiles](golden-ratio-global-matching-agent12.md) are the prerequisites; here the new ingredient is the necessity of recovering an exterior q-clique after **every** full switch.

## 1. Complementary matching obstruction and exact signature table

The missing-edge graph between K and Q has a matching saturating Q: by Konig's theorem a smaller maximum matching would give an independent set in the missing-edge graph of size >r, hence a clique of H larger than r. Label the matched pairs (k_i,q_i), i=1,...,q; W is the set of unmatched K vertices. Put an arc i->j (i!=j) when q_i and k_j are nonadjacent. Call i forbidden if q_i misses some vertex of W, and active if no directed path (including length zero) from i reaches a forbidden vertex. A full r-clique within K union Q contains W and exactly one endpoint from each matched pair, so it is uniquely K_S=W union {q_i:i in S} union {k_i:i not in S}, where S is a successor-closed subset of active vertices. Such subsets are exactly upper ideals of the condensation poset P of the active strongly connected components, with each component weighted by its order. Its rank s=|S| is the sum of the selected weights. Define g_s as the number of these full switches of rank s.

Let B_S=(K union Q)\K_S. Its q vertices include the opposite endpoint of each pair. The missing edges in B_S are precisely q_i k_j with i outside S and j inside S. Let m(S) and nu(S) denote their number and maximum matching number. In the block poset, let c(S) be the number of crossing cover relations from unselected to selected blocks, and d(S) the maximum matching size in that bipartite block-cover graph. Each cover relation must be realized by an actual directed edge (otherwise a longer condensation path would contradict its being a cover). Thus m(S)>=c(S) and nu(S)>=d(S), because disjoint block pairs have disjoint endpoints.

By the inherited assumption, H-K_S has a q-clique Q'. Write A=Q' intersect D and T=B_S\Q', with a=|A|=|T|. The set T is a vertex cover of the missing-edge graph on B_S, so a>=nu(S)>=d(S). In particular d(S)<=omega(D) for all S.

This restriction is sharp as a restriction on rank signatures induced by the two-clique cross graph alone. For any weighted poset of total weight <=q, realize each non-singleton block by a directed cycle, and each cover relation by an arc between chosen representative vertices of its endpoint blocks. Declare each unused node inactive by making its q_i miss one fixed unmatched vertex of W (r>q). Add no other non-diagonal missing edges. The closed active sets realize exactly the poset ideals; for each switch the leftover missing-edge graph consists exactly of crossing cover arcs between representatives, so m=c and nu=d. This does not claim that exterior clique recovery exists with an arbitrary D.

For q=7 the exact counts of distinct g signatures with max_S d(S)<=w are:

| w | signatures | naturally labelled weighted posets kept |
|---:|---:|---:|
| 0 | 45 | 128 |
| 1 | 529 | 4737 |
| 2 | 1412 | 50679 |
| 3 | 1833 | 139388 |

The generator enumerates naturally topologically labelled posets on 0,...,n-1 by all upper-triangular edge masks and transitivity tests, then all positive weights with sum<=7. This includes every possible weighted poset at least once; grouping by g makes duplicates harmless. Counts per block order n=0..7:
- posets: 1,1,2,7,40,357,4824,96428;
- weighted: 1,7,42,245,1400,7497,33768,96428;
- kept w=0: 1,7,21,35,35,21,7,1;
- kept w=1: 1,7,42,245,840,1554,1477,571;
- kept w=2: 1,7,42,245,1400,7497,20594,20893.

The table contains the componentwise minima over all admitted posets of each signature of D_{s,d,c}=#{S: rank s, d(S)>=d, c(S)>=c}, and T_s=sum over rank-s S of c(S)+d(S). For actual cross graphs these are valid lower bounds for the corresponding statistics with nu,m. Take w=min(omega(D),floor(q/2)). In particular, if D is triangle-free, 421 of the previously possible 1833 signatures are impossible even before considering the residue equations.

## 2. Marked recovery incidence

For any nonempty clique A in D of size a, let u,v be its common-neighbor counts in K,Q, and p the number of matched pairs both of whose endpoints are common neighbors. Let b be the number of matched K vertices among these common neighbors. Then
max(p,u-(r-q)) <= b <= min(u,q,q-v+p).
Among the q pairs there are b-p left-only common pairs, v-p right-only common pairs, and q-b-v+2p equal-status pairs.

For rank-s switch set S, let i,j count its left-only and right-only common pairs, respectively. The common-neighbor counts of A in K_S and B_S are u-i+j and v+i-j. Recovery with A requires v+i-j>=q-a; maximality of K_S also gives u-i+j<=r-a. Thus define E_s(u,v,p,a,c) as the maximum, over the displayed range of b, of
sum binom(b-p,i) binom(v-p,j) binom(q-b-v+2p,s-i-j),
where the sum is over i-j>=max(q-a-v,u-r+a). In this noncanonical version c is immaterial. Binomial coefficients outside their domain are zero. E is an upper bound because all switch subsets are counted, not just closed ones, and the maximum relaxes unknown b.

For every s,d,c with 1<=d<=min(w,s,q-s), d<=c<=s(q-s), the demand bound D_{s,d,c} of the actual signature is at most
sum_{A clique in D, |A|>=d} E_s(u_A,v_A,p_A,|A|,c).
Indeed choose one recovery for each qualifying S, whose mark clique must have order at least d; the right hand side counts at least these incidences. This is valid for every decomposition K,Q.

## 3. Stronger canonical max-cross version

Choose K,Q maximizing the number of edges between disjoint cliques of orders r,q. Let M=rq-e_H(K,Q). Then missing(K_S,B_S)=M-m(S), since all missing edges on K union Q occur between those sets or within B_S. Canonical maximality implies missing(K_S,Q')>=M. Consequently
missing(K_S,A)>=m(S)+missing(K_S,T)>=m(S)+a,
because each vertex of T has its designated opposite matched endpoint in K_S. At most a(r-u+i-j) edges can be missing between K_S and A, by counting the union of vertices in K_S that miss some mark of A. Hence recovery when m(S)>=c additionally requires
r-u+i-j>=ceil((c+a)/a).
Use the same E formula but replace a in its second threshold by max(a,ceil((c+a)/a)). The resulting stronger demand inequality is valid for max-cross decompositions only.

There is also a weighted necessary bound. For a singleton mark with parameters u,v,p let L_s be the maximum over b of the sum
binom(b-p,i) binom(v-p,j) binom(q-b-v+2p,s-i-j) (r-u+i-j)
over i,j satisfying v+i-j>=q-omega(D) and r-u+i-j>=1. Every mark of a recovery satisfies these thresholds (it sees all q-a retained vertices; it cannot extend K_S). Summing missing(K_S,A)>=m(S)+a>=m(S)+nu(S) over rank-s switches with nonempty missing graph gives
T_s <= sum_{marks x in D} L_s(u_x,v_x,p_x).
Counting extra candidate incidences on the right can only increase it.

**Quantifier caveat:** the noncanonical inequalities can prove global exclusions of mark codes. The stronger canonical inequalities can exclude a mark code only as an E-max decomposition type, unless an independent argument shows every graph of that mark code has such a decomposition. To exclude order 22 canonically one must cover every possible canonical type, including those not already globally excluded. Never count a canonical-only case as a global case.

## 4. Reproduction and integration

- C++17 generator: [golden_switch_cover_agent51.cpp](../sims/golden_switch_cover_agent51.cpp).
- Independent exact checker and capacity formulas: [check_golden_switch_cover_agent51.py](../sims/check_golden_switch_cover_agent51.py). Build with g++ -O3 -std=c++17 and run python3 check_golden_switch_cover_agent51.py ./switch 4. The exhaustive q<=4 cross-matrix test covers 66,066 matrices (fixed missing diagonal and one unmatched vertex); it independently enumerates switches and matchings, verifies each admitted signature set exactly and checks all lower bounds. Capacity tests exhaust 28,096 comparisons over membership masks, and 5,000 seeded random order-eight graphs yield 3,501 eligible canonical decompositions, 6,954 full switches and 1,051 nonzero cuts; all checks passed locally. These tests are regressions, not the proof.
- [Integer model](../sims/golden_order22_switch_cover_agent51.py) retains Agent12's global matching model and lattice inequalities. One binary signature selector is chosen; table minima become linear expressions in selectors. The orbit counts fixed-overlap(A,u,v,p) already count actual mark subsets with these data, so summing E or L over clique orbits gives exactly the necessary relaxed right hand side. No fractional selector can falsely exclude a real graph, and any solver-free exact Farkas contradiction remains valid. Set AGENT51_CANONICAL=1 only for max-cross case analysis; default 0 is noncanonical. Full order-22 certificates are separate work.

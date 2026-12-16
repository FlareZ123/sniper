# Independent-defect and clique-transfer lemmas for optimized layer slack

Agent 35, 2026-11-30. Analytic companion result; independent review and external novelty assessment pending.

## Definitions and recurrence

Let H be any finite simple graph, r=omega(H), and c_r(H) its minimum number of monochromatic edges over r-colorings. A greedy clique-layer sequence repeatedly deletes a maximum clique of the remaining graph. Its sizes s_1>=s_2>=... define E_0=sum_j (j-1)s_j. Define E_*(H)=min E_0 over such sequences, F_*(H)=binom(n,2)-E_*(H), and sigma(H)=F_*(H)-e(H). For empty H take sigma=0.

For a maximum clique Q define R=H-Q and D_Q=sum_(v in R)(|Q minus N(v)|-1). The summands are nonnegative by maximality. The exact recurrence is

    sigma(H)=max_(Q maximum clique) (D_Q + sigma(H-Q)).

Indeed E_0 with Q first is |R|+E_0(R), and the cross-edge difference is (r-1)|R|-e(Q,R)=D_Q. Induction gives sigma>=0 and, for EVERY maximum Q, sigma(H)>=D_Q+sigma(R).

## Theorem 1 (independent defects against arbitrary cliques)

Let T be ANY clique of H and B an independent set disjoint from T. If every b in B misses at least two vertices of T, then

    |B| <= sigma(H).

Proof by induction on |H|. Suppose |B|>sigma(H). Pick a maximum clique Q. If it avoids B, and each b has at least two missing neighbors in Q, then D_Q>=|B|, impossible. Otherwise some y in B is private to one q in Q: it misses exactly q. Replacing q by y gives another maximum clique. Thus in either case we can choose a maximum clique Q containing y in B. It contains no other B vertex.

Put R=H-Q and partition B minus {y} into B_bad, the vertices missing at least one member of T intersect Q, and B_good, the others. Each member of B_bad also misses y (since B independent), which is outside T, so contributes at least one to D_Q. Each member of B_good still misses at least two vertices of the clique T minus Q, so induction in R gives sigma(R)>=|B_good|. Finally y misses two distinct vertices t,t' in T. Both lie outside Q, both miss y, and they are adjacent to one another. They cannot both have y as their unique missing Q-neighbor, since then (Q minus {y}) union {t,t'} would be a larger clique. Hence at least one contributes an additional unit to D_Q, distinct from all B_bad charges. Consequently

    sigma(H)>=D_Q+sigma(R)>=1+|B_bad|+|B_good|=|B|,

contradiction. The empty graph and |B|=0 start the induction.

### Consequences

1. **Partial adjacency:** if A is independent and v outside A has some neighbor x in A, then |A minus N(v)|<=sigma(H). Apply Theorem 1 with T={v,x}, B=A minus N(v).
2. **Clique transfer:** for any clique C and disjoint independent set A, if at least one a in A is adjacent to all C, then at most sigma(H) vertices of A fail to be adjacent to all C. Apply Theorem 1 with T=C union {a} and B the failing vertices. In particular any subset of A of size greater than sigma(H) contains a common neighbor of C. Given independent groups and a transversal clique, one can successively replace its representatives by vertices in prescribed subsets of each group of size greater than sigma(H), preserving the transversal clique.
3. **Mixed independent sets:** let A and B be disjoint independent groups having at least one cross edge. If A' subset A and B' subset B have no cross edges, then min(|A'|,|B'|)<=sigma(H). Otherwise every a in A' must miss all B: a neighbor in B would contradict partial adjacency since it misses B'. But an endpoint in B of an existing cross edge now misses all A', another contradiction.

## Theorem 2 (all clique numbers, one-defect anchors)

Let S be a maximum clique of H, R=H-S, and D=D_S<=1. Then

    c_r(H) <= D + sigma(R) <= sigma(H).

This is a fixed-first-layer bound with no restriction on omega(R).

Assign distinct colors to S. Each residual vertex missing exactly one S vertex is private and is given that anchor's color. Two private vertices of the same label cannot be adjacent (else they and the other r-1 anchors form an (r+1)-clique). For D=0 this is a proper coloring.

For D=1 the unique exceptional vertex v has missing label set {i,j}. Let P_i,P_j be the private groups with those labels. If there are no edges between these groups, merge anchor colors i and j (cost one), place all of P_i union P_j in the freed color, and give v the merged color. It misses both merged anchors; there are no other monochromatic edges.

Otherwise let A'=N_R(v) intersect P_i, B'=N_R(v) intersect P_j. There can be no edge between A' and B': an edge xy with x,y both adjacent to v would give an (r+1)-clique {v,x,y} union (S minus {i,j}). The mixed-independent-set consequence applied IN R gives min(|A'|,|B'|)<=sigma(R), so assign v the better of its two allowed labels. This costs at most sigma(R), with no anchor conflict. Both cases give the claimed bound.

In the complement G, the conjugate clique union corresponding to the optimized greedy sequence satisfies every original (n,k,t) constraint satisfied by G, by the capped-sum argument. Therefore this also proves the coefficient-one actual-excess conclusion whenever G's complement admits such an anchor. This is separate from the triangle-free residual theorem and does not resolve the unrestricted conjecture.

## Limits of this method

Theorem 1 cannot be replaced by the weighted statement sum_(b in B)(|T minus N(b)|-1)<=sigma(H). On vertices 0,...,6 take edges 01,04,12,14,15,23,24,25,26,35,45,56. Then T={0,1,4}, B={3,6}, each b misses all three T vertices, but sigma(H)=3, less than the weighted sum 4.

Nor is sigma generally monotone under induced deletion: on vertices 0,...,6 take edges 01,03,04,06,12,14,45. Then sigma(H)=4 whereas sigma(H-0)=5. Thus the triangle-free matching-deficit monotonicity from the prior one-clique proof does not generalize. Theorem 1 instead uses the recurrence only for maximum-clique deletions.

## Finite check

The exact checker independent-defect-agent35.py computes sigma directly by the maximum-clique recurrence and c_r by exhaustive subset partition recursion. It checks all 1,252 nonempty NetworkX atlas graphs, all 34,279 qualifying ordered (T,B) configurations and all 900 maximum anchors with D<=1. All passed. These checks are corroboration only, not a proof or a novelty assessment.

Next: use clique transfer for arbitrary exceptional lists, and control several exceptional vertices without summing the same sigma budget several times. No extra original-problem count.

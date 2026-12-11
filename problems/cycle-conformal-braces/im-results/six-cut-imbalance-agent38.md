# Six-cut imbalance restriction for cycle-conformal braces

**Status:** Author-level partial theorem; independent mathematical review and external-priority assessment pending. This is not a solution of either Gorsky--Kuske conjecture.

**Source problem:** Maximilian Gorsky and Clemens Kuske, [On non-planar, cycle-conformal graphs, arXiv:2602.07331v1](https://arxiv.org/abs/2602.07331), Conjectures 1.4 and 1.5. The stronger conjecture asks whether every cycle-conformal brace is complete bipartite. The source proves the cubic and Pfaffian cases, but not this general statement.

## Theorem

Let G be a finite, simple, noncomplete, cycle-conformal brace with bipartition A,B, where |A|=|B|=n, and suppose kappa(G)=6. Among all components arising from all six-vertex cuts, choose one of minimum cardinality, call it F, and put S=N_G(F). Thus |S|=6. After exchanging the colors if necessary, let

a = |S intersect A| <= 3,

and define d(X)=|X intersect A|-|X intersect B|.

Then

| a | forced d(F) |
|---:|:---|
| 0 | 3 or 4 |
| 1 | 2 or 3 |
| 2 | 1 |
| 3 | 0 |

Consequently, the components of G-S have the following necessary imbalance patterns:

- a=0: there are exactly two components; their imbalances are (3,3) or (4,2), with F the first entry.
- a=1: there are at most three components. If d(F)=3, the other components have total imbalance 1; if d(F)=2, they have total imbalance 2 and are either one component of imbalance 2 or two components of imbalance 1 each.
- a=2: d(F)=1; the other components have total imbalance 1, so exactly one has imbalance 1 and all others have imbalance 0.
- a=3: d(F)=0; the other components have total imbalance 0, with the number of imbalance-1 components equal to the number of imbalance-(-1) components.

These are necessary conditions only; the six-cut cases are not eliminated here.

## Proof

We use the five-separator result already established in the dossier: every noncomplete cycle-conformal brace is at least six-connected, has minimum degree at least seven, and its vertex v satisfies deg(v) >= kappa(G-v)+2. We also use brace Hall expansion: for either color class, every nonempty subset X of size at most n-2 has at least |X|+2 neighbors.

### 1. Minimal-fragment path lemma

The four-terminal path lemma in Section 1 of the [five-separator manuscript](five-separator-obstruction-agent112.md) applies with k=6: for every four-set Q in S and every two distinct endpoints p,q in Q, there is a p-to-q path in G[F union Q] containing all four vertices of Q, with all other path vertices in F.

Its hypotheses hold here. Each component of G-S contains an internal edge: otherwise it would be an independent component and every vertex in it would have degree at most six. For an internal edge uv, the bipartite neighborhoods N(u) and N(v) are disjoint, each has size at least seven, and both lie in the component together with S; hence every component has at least 14-6=8 vertices. In particular |F|>2.

Minimality gives |N_G(U)|>=7 for every nonempty proper subset U of F; otherwise a component of G-N_G(U) contained in U would be a smaller component of a six-cut. It follows that every s in S has at least two neighbors in F, and no two vertices of S have the same two-element neighborhood in F: deleting the one neighbor, or the common pair, respectively, would give a proper nonempty subset of F with boundary at most six. These are precisely the local hypotheses used in the four-terminal lemma's Watkins--Mesner argument.

Every other component R of G-S has neighborhood exactly S: if some s were absent from N_G(R), then N_G(R) would be a separator of size at most five. Thus, for any p,q in S, there is also a p-to-q path whose internal vertices lie in R (take neighbors of p,q in the connected component R and join them inside R).

### 2. Hall bounds on component imbalances

Every component R of G-S contains both colors. Each color class in R has size at most n-2: if, for example, R contained at least n-1 vertices of A, then the other component F, which contains both colors, would force S to contain no A vertex; a B vertex of F would then have at most one neighbor, a contradiction. The same argument applies with the colors reversed.

Write b=6-a. Applying brace Hall expansion to R intersect A and R intersect B gives

|R intersect A| - |R intersect B| <= b-2 = 4-a,

|R intersect A| - |R intersect B| >= 2-a.

Therefore 2-a <= d(R) <= 4-a. Since G is balanced and S has color imbalance a-b=2a-6, summing over all components gives

sum_R d(R) = 6-2a.

### 3. Matching-capacity inequality for the minimal component

Fix a four-set Q in S, choose distinct endpoints p,q in Q, and let P_F be the path through Q supplied by the minimal-fragment lemma. Close it with a p-to-q path internally in any other component R. The two paths are internally disjoint and form an even cycle C.

Cycle-conformality says that G-V(C) has a perfect matching. Put F'=F-V(P_F). Every neighbor of F' outside F' lies in S-Q: edges from F to other components do not exist, and all vertices of Q lie on C. Thus the excess of either color in F' must be absorbed by the opposite-colored vertices of S-Q. Necessarily,

-| (S-Q) intersect A | <= d(F') <= | (S-Q) intersect B |.  (1)

Let x=|Q intersect A|, and let e be the number of A-colored endpoints among p,q. The internal vertices of any bipartite p-to-q path have imbalance -1, 0, +1 when the endpoint types are AA, AB, BB, respectively. Subtracting the imbalance of the two internal vertices of Q gives the imbalance alpha of P_F's internal vertices that lie in F:

- e=2 (AA endpoints): alpha=5-2x;
- e=1 (AB endpoints): alpha=4-2x;
- e=0 (BB endpoints): alpha=3-2x.

Consequently d(F')=d(F)-alpha, while the remaining boundary has a-x vertices of A and 2-a+x vertices of B. Apply (1) to the following valid choices:

- If a=0, take x=0,e=0. Then alpha=3, and (1) gives 0 <= d(F)-3; hence d(F)>=3. The Hall upper bound gives d(F)<=4.
- If a=1, take x=1,e=1. Then alpha=2, and (1) gives 0 <= d(F)-2; hence d(F)>=2. The Hall upper bound gives d(F)<=3.
- If a=2, take x=2,e=2 to get d(F)>=1. With the same Q, take x=2,e=0; now alpha=-1, and the upper side of (1) gives d(F)+1<=2, hence d(F)<=1.
- If a=3, take x=3,e=1; then alpha=-2, and the upper side of (1) gives d(F)+2<=2, hence d(F)<=0. Next take a four-set with x=2 and e=2; then alpha=1, and the lower side of (1), with one remaining A vertex, gives d(F)-1>=-1, hence d(F)>=0.

This proves the table. The component-pattern statements follow by combining the table with 2-a <= d(R) <= 4-a and sum_R d(R)=6-2a.

## Formal verification

[sims/SixCutArithmetic38.lean](sims/SixCutArithmetic38.lean) kernel-checks the finite arithmetic implication from the Hall interval and the matching-capacity inequalities for the selected four-terminal configurations to the four-row table. It uses only import Lean and omega, with no user-declared axioms or sorry. The command #print axioms reports only the standard Lean-core dependencies propext, Classical.choice, and Quot.sound. The formal file does not formalize the graph-theoretic path lemma, Hall expansion, or cycle-to-matching argument. Those remain explicit mathematical dependencies of the proof above.

## Next proof obligations

The strongest remaining cases are now concrete. For a=0, a hypothetical six-cut has exactly two components with imbalance pairs (3,3) or (4,2). For a=1, there are at most three components with the patterns listed above. The a=2 and a=3 cases have the stated zero-imbalance components and opposite-sign pairing constraints. A next attack should exploit the forced component counts together with the fact that every boundary vertex has at least two neighbors in the minimal component, and the degree lower bound delta(G)>=7, to force a conformal cycle whose residual minimal-component imbalance exceeds the two remaining boundary slots.

No complete conjecture, counterexample, or new internally verified solution is claimed.

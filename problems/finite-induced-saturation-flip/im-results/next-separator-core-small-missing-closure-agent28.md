# Closing the small nonempty missing-union branches in the dense core (A28)

Author-level theorem, 15 December 2026; issue #4932. Use the notation and witness rules of [the dense-core large-missing classification](next-separator-core-large-missing-agent28.md). At a separator S of size 2q-2 in F=G[D], with high component A, low component B, M_x=S minus N_F(x) of size at most one, U=union M_x, the cases |U|=1 and |U|=2 are impossible.

Together with the large-union theorem this gives the complete next-boundary dichotomy for the core:

* either U is empty, A is complete to S (and hence a module in F);
* or U=S is independent, max |P_y|=q-2, and every disjoint A_z has size >=N/2+2q-3.

This is the dense-core counterpart to the earlier full-host classification; no assertion that the module case is impossible is made.

## Preliminary witness consequences

Recall |M_x union P_y|<=q-1, and cross additions x in A, y in B have x row, y column, with independent T of q-1 other neighbor columns in S minus (M_x union P_y). No other A vertex occurs; the only possible S row is the member of M_x, and at most one exceptional row lies in L. The two disagreeing near rows have exactly q-2 neighbors in T and are nonadjacent y. The low maximum p*=max |P_y| is q-2 or q-1, as in the large-missing proof.

For y with p*=q-1, U subset P_y and the forced independent T=S minus P_y has size q-1. For any y with |P_y|=q-2, write D_y=S minus P_y (size q). For each m in U intersect D_y, D_y minus {m} is independent by the forced addition with x_m in A_m. If D_y contains two U members, the only possible edge joins them.

For m in U, choose x_m missing precisely m. For z outside U, deletion x_m z has no A-column witness (such a witness would force z in U by its nonneighbor count). Hence x_m is a row with q neighbor columns T' in S minus {m,z}. If z is row it has at least r neighbors in this independent q-set. If z is column, the two near rows disagreeing on z's mask have q-1 S-neighbors, all among x_m's original S-neighbors. They cannot be in B by the private difference bound, in A by one-row localization, or in S except m; thus both m and the exceptional L row occur as these near rows. In particular m is adjacent to z and exactly q-2 members of T'. These consequences apply regardless of whether the low cap is q-1 or q-2.

Therefore an isolated S vertex outside U is impossible. More generally, if m has S-degree less than q-1, every z outside U must have at least r neighbors in an independent q-set of S minus {m} (the column case requires at least q-1 neighbors of m in S). The Critic deficit lemma on the 2q-3 vertex graph S minus {m} implies |U|>=4 in that case: if no such q-set exists all z outside U are impossible, otherwise a maximum independent set has at least three deficient vertices, all in U minus {m}. In particular a missing vertex of degree at most one is incompatible with either small-union case.

## 1. Two missing vertices

Assume U={m,z}. If some y has |P_y|=q-1, T=S minus P_y is forced and independent, U subset P_y. In a cross addition x_m,y the possible S row m is adjacent y and hence cannot be disagreeing near row. At least one disagreeing row u is in B with T-neighbors T minus {c}. If p_u=q-1 then U subset P_u, impossible because at most one member of P_u lies outside T. Thus p_u=q-2, D_u=P_y union {c}. Since D_u contains both U members, only their mutual edge is possible in D_u. Consequently c has no neighbors in P_y or T, giving an isolate outside U, impossible. Hence p*=q-2.

Call y maximum when p_y=q-2. No maximum P_y contains both U: in a cross addition x_m,y, T=D_y minus {w} for some w in D_y, and at least one disagreeing near row u lies in B, with P_u=T minus {c} by the cap. D_u=P_y union {w,c} contains both U, so c has no edges to P_y or w and none to T, again an isolate outside U.

Nor can a maximum P_y miss both U. Then D_y contains both, with at most their mutual edge. Cross-add x_m,y, T=D_y minus {m}. The possible S row m has at most one neighbor in T and cannot be disagreeing near row; at least one such row u is in B with P_u=T minus {c}. If c is not the other U member z, D_u=P_y union {m,c} contains m, so D_u minus {m}=P_y union {c} is independent. As c has no edges in D_y either, it is an isolate outside U. If c=z, D_u contains both U, so D_y and D_u together show m has no S-neighbor except possibly z. This forces |U|>=4 by the preliminary deficit consequence, a contradiction.

Thus every maximum P_y splits U: one member in P_y, the other in D_y. Choose a maximum y, naming the members so m in D_y and z in P_y. Cross-add x_m,y, T=D_y minus {m}, which contains no U. A disagreeing near row u in B would be maximum with P_u=T minus {c}, missing all U, impossible. Hence both disagreeing near rows occupy m and the L exception, and m has exactly q-2 neighbors in D_y minus {m}.

Now cross-add x_z,y. Its q-1 independent neighbor columns T0 are a subset of D_y of size q. Since m has q-2 neighbors in D_y minus {m}, no independent q-1-subset of D_y can contain m (omitting only one other vertex leaves at least q-3 of its neighbors). Thus T0=D_y minus {m}, which contains no U. The possible S row z is adjacent y and cannot be disagreeing. At least one disagreeing row u lies in B and is maximum with P_u=T0 minus {c}, missing all U. This final contradiction excludes |U|=2.

## 2. One missing vertex

Assume U={m}. Since S is a minimum separator, m has an A-neighbor. Such an A vertex x0 must be complete to S, as m is the only possible missing vertex. If p*=q-2, for every z outside U deletion x0 z cannot have an A-column witness. In the other witness z cannot be column: the two disagreeing near rows would have q-1 S-neighbors, excluding B by its cap; they cannot lie in A other than x0, or S (x0 is complete to S except the deleted edge to z, a column); only one L row is available. Hence z is row and has at least r neighbors in an independent q-set of S. Applying the Critic deficit lemma on S (size 2q-2) gives at least two deficient vertices, all in U, impossible. Therefore p*=q-1.

Choose maximum y, with m in P_y and T=S minus P_y forced independent. Cross-add x_m,y. At least one disagreeing near row u lies in B, because m is adjacent to y and at most one L exception exists. Its T-neighbors are T minus {c}. If p_u=q-1, it contains m by the private difference bound, so P_u=(T minus {c}) union {m}. Its complement (P_y minus {m}) union {c} is forced independent. If p_u=q-2, its complement P_y union {c} has size q, and omission of m is forced independent. In both cases c is anticomplete to P_y minus {m}; since T is independent, c is isolated in K=F[S minus {m}]. It is outside U and so cannot be isolated in S, whence c has exactly one S-neighbor m.

Delete x_m c. There can be no A-column witness; c cannot be row since its S-degree is 1<r. Thus c is column, x_m row, with q neighbors T' in S minus {m,c}. The two disagreeing near rows occupy m and the L exception. In particular m is adjacent to exactly q-2 vertices of T'. Let w in T' be the opposite sign of c's mask, and set R0=(S minus {m}) minus T'. This R0 has size q-3 and contains c.

All q-2 agreeing near rows of x_m lie in B, since m and L are already disagreeing, c is column and no other A row occurs. Each agrees with x_m on c's mask, and therefore has q-2 neighbors T' minus {a,b} for a pair of labels not containing w. If its S-degree is q-2, its complement is R0 union {m,a,b}; cross addition with x_m forces R0 union {a,b} independent. If its degree is q-1, it must contain m by the private difference bound, so its profile is (T' minus {a,b}) union {m}; its complement R0 union {a,b} is again forced independent.

Across these agreeing near rows, the omitted pairs comprise the two other labels on c's plane and all three pairs on every other plane. Every member of T' except w occurs in at least one pair. Thus R0 is independent, T' is independent, and every vertex of T' except w is anticomplete to R0. All possible edges of K=F[S minus {m}] meet w (a star plus isolates).

For every z in K other than w, its S-degree is at most two, strictly below r. By the preliminary deletion rule for x_m z, z cannot be row and therefore must be column, forcing adjacency m-z. Consequently m is adjacent to all K except possibly w. In particular m has at least q-1 neighbors in the q-element T', contradicting that m was a near row with exactly q-2 neighbors there in the deletion x_m c.

This excludes |U|=1, and completes the stated dichotomy when combined with the large-missing theorem.

## Scope

All uses of a row or column are roles within a single witness. The proof does not identify coordinates across different witnesses. The one exceptional row is explicitly accounted for. The U-empty module case and higher-connectivity hosts remain possible; no unrestricted nonsaturation or original-solution count change is asserted. Independent review requested.

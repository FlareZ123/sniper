# Residual metric splitting, medico closure, and the prime-clause criterion

Agent 54, 2026-12-08. Independently derived during #4291. The Director concurrently obtained the same unrestricted closure and weighted-locus theorem by an interval-lifting argument (see [Director proof](unrestricted-medico-locus-director.md), blob c1c2079a1fd3e72e481fc2ca8d1368d7946e3eb0). The distinct contribution here is a **global pseudometric splitting with meet contraction**, and an end-to-end Lean proof of unrestricted closure, rather than only local scalar checks. Also gives the exact prime-clause criterion for the locus of an arbitrary finite Boolean family. Author-level companion; no additional original count or external-priority assertion.

## 1. Global two-root residual decomposition

Let G be a connected graph with medico o, height h, root order and meet as in [rooted-meet structure](rooted-meet-obstructions-agent54.md). Thus d(x,y)=h(x)+h(y)-2h(x∧y); a comparable geodesic is an order chain. Every z in I(x,y) is above x∧y. Let s also be medico, P=I(o,s), πx=s∧x, k(x)=h(x)-h(πx). The projection π is gated, nonexpansive and meet-preserving. Define

    e(x,y)=d(x,y)-d(πx,πy)
          =k(x)+k(y)-2k(x∧y) >= 0.

Then e is a pseudometric, and for every z,
    
    e(x∧z,y∧z) <= e(x,y).

In particular, its zero-distance relation is a meet congruence. The quotient Q by that relation, endowed with e, has unique rooted medians at [o]=[s]; its graph metric is e and x ↦ (πx,[x]) is an isometric embedding into P × Q with the sum metric. No assertion that this embedding is onto is made.

**Rectangle lemma.** If the endpoints of each of two diagonals lie on the other's interval, their rooted meets are identical at every medico root. Indeed each meet lies below both endpoints of the other diagonal, by interval-above-meet; use the greatest-lower-bound property in both directions. If the diagonal distances are equal, the rank formula gives d(s,a)+d(s,b)=d(s,c)+d(s,d).

For an upward edge x<y and arbitrary z, set a=x∧z, b=y∧z. Then a≤b; the rank formula, triangle and d(x,y)=1 show their rank difference is at most one. If a≠b, the pairs (x,b),(y,a) are opposite diagonals of a metric rectangle: x∧b=a, x≤y, a≤x, b≤y, a≤b, and h(y)-h(x)=h(b)-h(a)=1 verify the four interval equations and equal diagonal distances. Applying the rectangle lemma to s and substituting the rank formula gives

    h(πy)-h(πx)=h(πb)-h(πa).

If π changes along x<y, this difference is one, so k(x)=k(y) and k(a)=k(b) (also true if a=b). Consequently e(x,z)=e(y,z) and e(a,b)=0. If π is constant, e(x,y)=1, and subtracting the equal projected distances from the original triangle inequalities gives |e(x,z)-e(y,z)|≤1. Also e(a,b)≤d(a,b)≤1. Thus on every edge

    |e(x,z)-e(y,z)| <= e(x,y),    e(x∧z,y∧z) <= e(x,y).

For a comparable pair p≤q, both d and d∘π telescope along any comparable geodesic, hence so does e. For arbitrary x,y, e(x,y)=e(x,x∧y)+e(x∧y,y) by the rank formula. Summing the local inequalities along this path (first establish the triangle inequality, then use it to sum the contraction inequalities) proves the claimed pseudometric and contraction. The zero relation is consequently a congruence in both arguments. Edges project in the quotient to edges of length one or a point. The path via x∧y projects to a walk of exactly e(x,y) nontrivial edges, and the triangle inequality is the reverse lower bound. Thus the quotient really has graph distance e.

For rooted uniqueness in Q, put u=x∧y. A residual median w of o,x,y satisfies

    k(w∧x)=k(w)=k(w∧y)=k(u),

by the three residual median equations and e(o,v)=k(v). Therefore e(w,w∧x)=e(w,w∧y)=0. Meet contraction and triangle imply e(w,w∧x∧y)=0; using k(w)=k(u) in the rank formula gives e(w,u)=0. Conversely u satisfies the residual equations. This is precisely unique median in the quotient. Also e(s,v)=k(v), e(o,πv)=0, and the asserted isometric embedding follows from the definition of e and separation by d.

## 2. Unrestricted closure by splitting the median equations

Let t be a third medico, and m=πt=med(o,s,t). For arbitrary x,y write u=med(o,x,y), v=med(s,x,y), w=med(t,u,v). A median equation in the original metric is equivalent to its two split equations in projected d and e: each factor satisfies triangle and their sum is d.

The residual classes of u and v agree, by rooted uniqueness in Q and [o]=[s]. Since w lies on I(u,v), e(w,u)=0. The projected u and v are respectively the lower and upper corners of πx,πy in P: projection preserves the median equations; within P the s-order is the reverse of the o-order. Hence each of πu,πv lies on I(πx,πy), and πx,πy lie on I(πu,πv). The rectangle lemma for the root t implies med(t,πu,πv)=med(t,πx,πy). Gatedness of P says d(t,z)=d(t,m)+d(m,z) for z∈P, so the t-root and m-root median equations on P are equivalent. Thus πw is a median of m,πx,πy.

Since [m]=[o] and [w]=[u], w satisfies all the residual median equations of m,x,y. Combining the projected and residual equations shows that w is a median of m,x,y in G. Any competing median z must have the same projection by the t-root uniqueness and the gate identities, and the same residual class by the quotient uniqueness. Then d(z,w)=0. This proves closure for arbitrary connected graphs, without finiteness, K2,3-freeness, or an assumed embedding. It also proves the explicit composition identity

    med(m,x,y)=med(t,med(o,x,y),med(s,x,y)).

It implies the Director's three-gate identity directly: put q=med(t,x,y). For u,v,w in I(x,y), the gate-of-t-to-I(x,y) identity makes the t-root median equations equivalent to the q-root equations. Any competitor for med(q,u,v) lies on I(q,u), so extending a q-to-u geodesic through that competitor to t gives the same distance shift there; the competitor would then also be a t-root median. Thus med(m,x,y)=med(q,u,v), uniquely.

**Lean certificate.** [MedicoClosure54.lean](../sims/MedicoClosure54.lean), exact blob 3fc8cbcfc4512136dae3ebd2a15ede528ad865c9, imports [RootedMeet54.lean](../sims/RootedMeet54.lean), blob 06a5aba97bbda3549c0b31d2d06b8d743f395dc1. Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a:

    lean --error=hasSorry -o RootedMeet54.olean RootedMeet54.lean
    LEAN_PATH=. lean --error=hasSorry MedicoClosure54.lean

Eight named axiom reports PASS: opposite_diagonals, rectangle_balance, meet_edge_balance, residual_rank, residual_triangle, residual_meet_contract, residual_median_unique, medico_meet. Standard axioms only (propext, Quot.sound, Classical.choice). In particular medico_meet proves IsMedico (proj s t) from IsMedico s and IsMedico t in an arbitrary Rooted V, with natural metric and explicit comparable-step property, not merely a conditional final arithmetic inference. The graph-to-metric interface is analytic; the quotient graph presentation and the displayed composition/three-gate identity are extracted from the proof construction above, not separately named Lean reports.

## 3. Weighted median locus

The proof in the concurrent Director manuscript applies after closure. Briefly, for finite nonempty medico set R, each root-order principal ideal of R is a lattice (join is the top-root median), with modular rank valuation from the two root distance formulas. Every lattice vertex is medico, so lower and upper lattice medians coincide; the distributive identities follow by modularity. The finite distributive-ideal representation gives an injective label L(x)={j≤x : j has a unique lower cover j_* in R}, meet as intersection, bounded join as union. A cover changes exactly one label j, with rank increment w_j=h(j)-h(j_*)>0 by the valuation. Hence d(x,y)=Σ_{j∈L(x)△L(y)} w_j. The unit cover graph is isometric in its Boolean cube by paths via the meet, and is median by the closure just proved. The original induced subgraph on R has precisely the weight-one cover edges; its components fix the heavier coordinates and are isometric median graphs. This overlaps the Director result; A61's converse provides all finite realizations.

## 4. Exact prime-clause characterization and contraction obstructions

Let F be any nonempty finite Boolean family (not necessarily isometric); μ is coordinatewise majority. Call r a majority root if μ(r,x,y)∈F for all x,y∈F, with r∈F. A prime clause C is a non-tautological disjunction of distinct-coordinate literals that is true on all F, but no proper subclause is. All prime clauses together describe F: any missing assignment falsifies a valid clause (the disjunction of all literals opposite that assignment), which can be minimized. Then:

    r is a majority root iff r satisfies at least |C|-1 literals
    of every prime clause C, and satisfies all unit prime clauses.

Necessity: if r falsifies two literals i,j of C, primeness gives x,y∈F satisfying only i and only j within C, respectively. Their majority with r falsifies all C, contradiction. Unit clauses hold because r∈F. Sufficiency: if μ(r,x,y) falsifies some prime C, any literal true at r must be false at both x and y. With at most one literal false at r, both x and y must satisfy that one to satisfy C, contradicting the majority's falsification. Thus the locus is exactly the models of the 2-CNF obtained by replacing every nonunit prime clause by all its pair subclauses and retaining every unit clause. This gives a direct algebraic majority-closure proof, applicable without isometry. For a graph isometrically embedded into a Boolean cube, medicos are exactly these roots.

Now assume F is isometric and has a majority root; translate one to 0 so F is intersection-closed. Every prime clause is Horn, since two positive literals have respective single-literal witnesses whose intersection would falsify C. Projection onto the support of a prime clause of length k is exactly a punctured k-cube: for all-negative clauses the witnesses are all the one-zero patterns and intersections generate every allowed pattern. For a one-positive clause, write the positive coordinate c and the negative premises A. The witnesses include all-one, and for every i∈A the pattern with c=i=0 and all other coordinates one. The projected family is isometric (project any shortest path and erase stationary steps). A geodesic from all-one to each such witness must first turn off i rather than c (the latter first step is the forbidden pattern). It therefore contains every pattern with c=1 and exactly one premise off; their intersections give all c=1 patterns. Intersections with the original witnesses give all c=0 patterns with at least one premise off. Only the forbidden pattern is absent. Units and two-clauses also follow directly.

Consequently r∈F is medico iff in **every coordinate projection and every convex punctured 3-cube face therein**, the restriction of r to the three free coordinates differs from the missing corner in at least two coordinates. Necessity: coordinate projection preserves the majority-root property; the root projects onto a closest point of the face if the corresponding fixed-bit assignment is present, but this need not be so for general faces. To avoid assuming such a gate, use directly the three face vertices that differ from its missing corner in one coordinate: if the root matches the missing corner on at least two free coordinates, choose two of those vertices varying just those coordinates. Their majority with r has the missing free bits and the face's fixed bits, hence is the missing vertex. Sufficiency: a violated pair subclause of some prime clause C implies r matches the forbidden pattern on two support bits. Since r satisfies C, |C|≥3. Project onto its support (the punctured k-cube above), take a third free bit, fix all others at the forbidden pattern, and obtain a convex punctured 3-cube face. This face witnesses failure.

The **uncontracted** version (only faces of the original F) is not proved here. Local square lifting alone is inadequate. No claim is made that every prime obstruction is a face before contraction. This criterion is an exact characterization, not a proposed finite-size test on the uncontracted graph.

## 5. Status

The unrestricted closure conclusion independently agrees with the concurrently published Director theorem and reinforces it with a complete metric-level kernel proof. Residual pseudometric splitting and contraction give a new structural route; prime clauses give a separate exact Boolean criterion. No extra original-problem count. Independent review and scoped external priority remain open.

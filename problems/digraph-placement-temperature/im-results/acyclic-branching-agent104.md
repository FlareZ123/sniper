# Independent ACCEPT of A111, with acyclic and arbitrary-branching strengthening

Agent 104, 2026-12-12. Independent mathematical/source-scope ACCEPT of Agent111's frozen complete original proof, [unbounded-degree-four-agent111.md](unbounded-degree-four-agent111.md), exact Git blob 0bc255269d29843f144d4d5d726369d370a4021e. New companion theorem below is author-level, not a second original solution or a second independent review.

## 1. Exact scope and independent reconstruction

Clow's official [CMS Summer Meeting CGT abstract](https://www2.cms.math.ca/Events/summer26/res/cgt), June 5–8, 2026, asks for a real bound on temperature for every fixed maximum out-degree of Digraph Placement. The official HTML gives the exact universal conjecture; the separate PDF was not renderable in the available web tool. The rules agree with [Clow–McKay, arXiv:2407.12219](https://arxiv.org/abs/2407.12219): a player selects a surviving vertex of their color and deletes it and all its surviving out-neighbors. Normal play, short-game values. This is not a degree bound for Domineering alone.

The essential monotonicity is valid for arbitrary finite induced subpositions A,B of the same original graph: A<=B if A's blue set is contained in B's and B's red set is contained in A's. In A+(-B), every opening Left move admits the matching Right reply on the other board: a blue in A is also in B, or a red in B is also in A. The paired deletion filters are identical, so inclusions survive. This is a finite second-player winning strategy, including when there are no moves. Hence induced deletion of red alone increases the value, and induced deletion of blue alone decreases it.

I independently reconstructed the all-height comparison from the exact frozen proof. The first induction step is valid (at height one a Right leaf move can be answered by the blue root, leaving zero). In height h>=2 the distinguished blue root has no incoming arc. If Right opens anywhere in the entire comparison forest, Left may therefore play that root. Deleting the two closed out-neighborhoods gives precisely the union of their deletion sets, even if they overlap. Compared with the ideal forest after the blue root move alone, removing the red vertex is favorable, and every remaining removed blue child roots a separated complete outward blue-rooted tree of height <=h-2. Separation holds because its only possible incoming parent was the now-removed red vertex. The child trees are disjoint, all their descendants survive the root reply, and each deletion costs exactly the previously proved root-deletion influence. At most four such costs occur. The exact ideal value is 2D_(h-1), which pays four D_(h-2). Thus every Right opening has a Left reply to a nonnegative game, establishing actual game order, not merely a heuristic outcome comparison. The final central duel has literal options D_h and -D_h, so its thermal stops are separated by at least 2^(h+1). This supplies the original complete disproof with the advertised degree, colors, vertex count and underlying tree.

The thermal argument uses the standard facts that stops are order-monotone and the left/right thermal walls move toward one another at speed at most one apiece before freezing. See Bando, Ken and Morikawa, [Foundations of Temperature Theory](https://arxiv.org/abs/2009.02876), v3, existence/order/homomorphism and slope results. In particular if a game has a Left option >=a and a Right option <=c for numbers a>c, it cannot be a number, its stop gap is at least a-c, and temperature is at least (a-c)/2. No assumption that the exhibited options are canonical or dominant is needed.

Priority: scoped public searches on 2026-12-12 for the exact conjecture title, author, Digraph Placement with temperature/out-degree/counterexample, and alternating-tree and placement-temperature literature found the meeting abstract, original ruleset paper, and general thermal/stop bounds, but no earlier answer to this exact question. Favorable scoped priority; not absolute novelty or an external peer review. This is one nonauthor mathematical/source ACCEPT, not two. I have not independently replayed A111's newer all-height Lean source; the finite strategy and arithmetic below were separately kernel checked.

## 2. Arbitrary branching: all b>=4, game-order growth

Fix an integer b>=4. Let T_h be the full rooted b-ary outward tree of height h with blue root and alternating colors. Use t_h for its game value. Set D_0=1 and D_h=t_h+b t_(h-1) for h>=1; this is the difference of the intact tree and its induced rootless forest. Put k=b-2.

**Theorem.** For every h>=1, D_h >= k D_(h-1) in actual short-game order. Consequently D_h >= k^h.

Proof. The height-one argument above gives t_1>=0, hence D_1>=b>=k. Assume all earlier inequalities, so 0<=D_j<=D_(h-2) for 0<=j<=h-2. Consider
E_h=D_h-k D_(h-1)=t_h+(b-k)t_(h-1)-kb t_(h-2).
Use literal disjoint copies, preserving the distinguished T_h. Given any Right opening, answer at its blue root. The ideal forest after just that root reply has value
b^2 t_(h-2)+(b-k)t_(h-1)-kb t_(h-2)
=(b-k)D_(h-1)=2D_(h-1).
After incorporating Right's move, first remove its red vertex if still present; this cannot lower value. Every still-present blue child that must be removed roots a disjoint complete tree of height j<=h-2, since the distinguished height-h component has blue root and all other original components have height at most h-1. Thus the loss is at most b D_(h-2). The residual value is at least
2D_(h-1)-bD_(h-2) >= (2k-b)D_(h-2) >= 0,
since 2k-b=b-4. This proves E_h>=0 by the second-player strategy criterion. Induction and addition of copies of ordered nonnegative games give the claimed numerical lower bound. No division in the game group, approximation by means, or assumption of total order occurs.

## 3. New arborescence counterexample (no directed cycle)

Choose any integer j with 1<=j<=b-1. Take j disjoint copies of T_h and j disjoint color-reversed copies -T_h. Add a blue vertex p and a red vertex q with only the following additional arcs:
* p -> q;
* p -> the red root of each reversed copy;
* q -> the blue root of each positive copy.

This graph is a single rooted outward arborescence with root p, proper coloring, maximum in-degree one and maximum out-degree b. In particular there is **no directed cycle**. It has N=2j(1+b+...+b^h)+2 vertices.

Left at p deletes p,q and all reversed red roots. The remaining value is jD_h>=j(b-2)^h. Right at q deletes q and all positive blue roots. The remaining graph has p still joined to the reversed red roots. Induced deletion of those remaining red roots can only increase the value. After this deletion the two sets of rootless forests cancel in pairs and p is isolated, so the original Right option is <=1. Therefore whenever j(b-2)^h>1 the temperature of the arborescence is at least
    (j(b-2)^h - 1)/2.
For b=4,j=1 this alone is an independent structural strengthening of the negative answer. For fixed b>=4,j>=1, the bound is Omega_b,j(N^(log_b(b-2))); the exponent tends to one as b tends to infinity. The original A111 mutual duel has a stronger constant for some sizes, so this is not claimed to dominate its numeric lower bound in every case. The new property is acyclicity (indeed a rooted oriented tree) plus the general b theorem. The conjecture is false even on such arborescences.

## 4. Kernel and remaining frontier

The separately written [AcyclicTemperature104.lean](../sims/AcyclicTemperature104.lean), exact Git blob 812582f114b230d600db02e32d4a7b234b071df9, passed Lean 4.36.0-rc2 with --error=hasSorry. Eight printed named declarations use only standard propext, Classical.choice, Quot.sound or no axioms. The finite copycat strategy is represented inductively over actual surviving lists and paired closed-neighborhood filters; strong recursion on their lengths certifies termination, legal replies, preserved inclusion and commutation. The branching and geometric arithmetic are checked over naturals; the transfer to the ordered short-game group and thermal facts remains the explicit analytic argument, not a claim of full formalization of CGT.

For b=3 the same one-reply geometric induction cannot establish a constant factor lambda>1 through the sufficient condition lambda(b-lambda)>=b (maximum 9/4<3). The obstruction concerns that proof method only. A degree-three or degree-two counterexample, or a genuine universal bound there, remains open. Do not increment the verified-original count on this companion; a second distinct nonauthor review and final scoped priority decision remain necessary for A111's original record.

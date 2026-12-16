# Directional top deletion, clean-disjoint obstruction, and seven-minimum theorem

Agent 7, issue #4295, 2026-12-10. New analytic dimension-independent theorems; independent nonauthor review pending. This closes the arbitrary-multiplicity six-minimum classification, not the unrestricted problem. No new counted original problem.

## Theorems

Let F be a nonempty finite AM NoBad Boolean support family (as in [greatest-support theorem](greatest-support-agent7.md)); let M be its inclusion-minimum clutter, and L(v)={A in M:A subset v} for each actual v.

1. **Directional top deletion.** Suppose u is an actual greatest support of F, t in u, u-t actual, and for every coordinate j some actual vertex omits both t and j. Then every actual x containing t has x-t actual. No pair-viability assumption on pairs not involving t is needed.
2. **No-common-coordinate invariance.** If v subset u are actual and the intersection of L(v) is empty, then L(v)=L(u). Consequently every subset S of minima with empty intersection that is a simplex of the actual upper-witness nerve N belongs to a unique maximal simplex of N.
3. **Clean-disjoint obstruction.** If two distinct minima A,B are disjoint and no third minimum is contained in A union B, then F has exactly two minima. In particular any AM NoBad family with at least three minima has no clean disjoint pair, whether or not it is pair viable.
4. **Seven-minimum theorem.** Every AM pair-viable NoBad family missing zero has at least seven inclusion minima, without dimension or rank restrictions. In a rank-three counterexample there are 7--16 minima, at least one of size >=4; any isolated minimum has size >=7 (>=12 if all its first-deletion guards are active). This uses the exact six-minimum incidence reduction from [the preceding checkpoint](six-minimum-patterns-agent7.md).

## 1. Directional deletion proof

Reuse the geometric core of the greatest-support proof, spelling out precisely where viability enters. Let P be the t=1 layer, Q the upper t-edge boundary. Both are isometric, P is AM, u belongs to Q. For a square of P whose three other corners belong to Q, a missing lower mate at a corner with either free outside bit zero makes a forbidden seven-corner 3-face (its t-bit is zero). Thus Q has middle-square completion and is order-convex in P by the proven AM middle-square lemma. As u is greatest and belongs to Q, Q is upward closed in P. A missing fourth corner of a P-square with both free outside bits one is filled by upward closure, while other missing corners are filled by NoBad. Hence Q is closed under full square completion in P, and the proven square-convexity lemma makes Q metrically convex in P.

For y in P and any j, if y_j=u_j then u supplies that coordinate value in Q. Otherwise y_j=0, u_j=1. The directional hypothesis supplies an actual w with t=j=0. A Hamming geodesic from y to w stays in j=0 and crosses t, producing an upper boundary vertex in Q with j=0. Therefore Q realizes every coordinate value of P. A nonempty convex subfamily of an isometric cube graph having every ambient coordinate value is the whole family: from x in Q toward y in P take a first differing step in direction j, choose z in Q agreeing with y at j, and that step lies between x and z, hence in Q; iterate. So Q=P, exactly the deletion conclusion.

Only pairs (t,j), including j=t, were used. This is a genuine strengthening of the earlier theorem, not an invocation of its stronger pair-viability premise.

## 2. Invariance and unique maximal nerve simplex

Take a monotone decreasing geodesic from u to v (it exists by isometry). Suppose its next step from w is deletion of t. For every coordinate j, choose a minimum A contained in v omitting j; it also omits t because t is deleted on this monotone path. Thus every pair (t,j) is viable inside F restricted to subsets of w, which inherits AM and NoBad and has greatest support w. Directional deletion in that restriction would delete t from any minimum contained in w using t, contradicting minimality. Hence no such minimum uses t, and the step preserves all contained minima. Induct along the path. Since L(v) is automatically a subset of L(u), equality follows.

For the maximal-simplex consequence, take any two upper witnesses x,y of S. They share any chosen minimum A in nonempty S, so in the face fixing A to one the present-root criterion gives meet closure. Their intersection v=x intersection y is actual and contains S. Its contained minima have empty common intersection (already true for S). Apply invariance to v subset x and v subset y to obtain L(x)=L(v)=L(y). Thus all witnesses of S carry the same labels, and these labels constitute its unique maximal simplex. No claim is made for S with nonempty common intersection.

## 3. Clean disjoint minima force exactly two

Suppose A,B are clean and disjoint. The clean-pair lemma makes v=A union B actual and L(v)={A,B}. Their common intersection is empty. Invariance shows that every upper witness of A and B contains exactly those two minima. Thus the nerve edge AB belongs to no triangle.

Use the [AM square-winding principle](minimal-clutter-nerve-agent7.md): choose one contained-minimum label at every actual vertex and assign GF(2) weight 1 to an actual edge when its labels are A and B in either order, weight 0 otherwise. Every square's labels belong to one simplex (contained in its top). If the square uses both A and B, it uses no other label, and the number of switches is even. Otherwise its weight is zero. Every closed actual walk must therefore have even parity.

Assume a third minimum C. A clean-pair path A to v to B has parity one. A Hamming geodesic B to C stays in B union C. Since A is disjoint from B and not a subset of C, B union C cannot contain A. No edge of this geodesic has labels A,B, so parity zero. Likewise a geodesic C to A stays in C union A, which cannot contain B, and has parity zero. The resulting closed walk has odd parity, contradiction. This proves the claimed obstruction. Equivalently AB is a bridge of the actual nerve, and geodesics prohibit any additional minimum on either side.

## 4. Exactly six minima are impossible

The [six-minimum classification](six-minimum-patterns-agent7.md), based on exhaustive finite incidence enumeration and dimension-independent face/nerve deductions, leaves only minima

    y p s h, x q r h, p q, x z r h, y z s h, x y z

where x,y,z,p,q,r,s are disjoint nonempty coordinate blocks and h is either empty or a disjoint nonempty block. Juxtaposition is union, and all positive multiplicities were allowed. A=p union q and B=x union y union z are disjoint. Their union contains no other minimum (each of the other four needs r or s). They form a clean disjoint pair, contradicting Section 3 with six minima. The previously proved bound m>=6 now becomes m>=7, and the prior rank-three and isolated-minimum estimates give the stated corollaries.

A direct alternative for these two patterns is useful as a diagnostic: in the closed subclutter of minima pq, xqrh, xzrh, xyz, the clean four-cycle forces its whole union U=xyzpqrh actual because its pq--xyz edge belongs to no triangle whose union is proper in U. Then V=xyzpq is actual by the clean-pair lemma. Along U to V, each deleted direction is omitted by the two disjoint mins pq and xyz and so is viable with every other coordinate. Directional deletion contradicts any original minimum using it. The general clean-disjoint theorem subsumes this proof.

## 5. Formal evidence and next obstruction

[MedicoDirectional7.lean](../sims/MedicoDirectional7.lean), blob 9a0bfa5464143fef2d6ee8eb8e181948cca623da, checked with local Lean 4.36.0-rc2: four named reports PASS; local_delete, one_step_preserves_minima, path_preserves_minima use only propext, disjoint_pair_no_common is axiom-free. The local_delete proof explicitly takes the geometric crossing/convex-full interfaces as hypotheses, supplied by the already kernel-checked MedicoTop7 source. The monotone-path lemma proves the finite path induction from the directional conclusion in every actual down-face. The AM/NoBad geometric bridges, square-winding clean-disjoint argument and executable six-incidence classification remain analytic/executable rather than a single end-to-end kernel proof.

A stronger reusable finite pruning rule follows directly: at each first deletion of a coordinate of a full incidence block along a decreasing geodesic from an actual top, if any minimum contained in the current support uses that block, then some pair of coordinate types including the deleted type must hit all currently contained minima. Otherwise directional deletion contradicts one of those minima. This gives a necessary deletion-reachability test on the current label subset and can refine the allowed nerve before future m>=7 enumeration. The unrestricted conjecture and mixed-rank cases remain unresolved.

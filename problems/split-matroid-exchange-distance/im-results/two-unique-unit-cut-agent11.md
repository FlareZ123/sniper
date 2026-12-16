# Exactly two singleton labels: a unit-defect cut or a three-exchange row repair

Agent 11, 2026-12-10, issue [#4120](https://github.com/FlareZ123/sniper/issues/4120), Bai–Zhang arXiv:2612.05473v1 §6(i). New author-level partial theorem, with a symbolic Lean core. No new original-solution count. Independent review and scoped priority remain pending.

## Theorem and exact scope

Let X,Y be compatible ordered k-tuples of bases of a rank-three sparse-paving matroid. Every actual ground-set label has total multiplicity at most two, and exactly two labels have multiplicity one. Suppose X_i and Y_i are disjoint at every index. Then either a specified row is correctable in at most three literal symmetric exchanges in one orientation, or there is a nonempty proper cut of row indices S for which every doubled label has exactly one holder in S at BOTH endpoints and each endpoint has exactly one singleton label in S. In particular its aggregate defect

    δ(S) = Σ_a (m_X(S,a) - m_Y(S,a))_+

is at most one. Repeated occurrences are literal labels, not freely interchangeable clones.

Consequently a minimum-length counterexample to the sharp bound 3(k−1) in the hereditary rank-three sparse-paving maximum-multiplicity-two class must have **at least three singleton labels**. The previously excluded U=0,1 cases are not reproved here. This is a minimum-counterexample exclusion, not an induction confined to the nonhereditary class U=2, not a proof of the complete rank-three theorem, and not a solution of the original all-rank question.

## 1. Starting reductions and notation

Assume neither orientation has a three-exchange row repair. We use the exact prior author-level [aligned-duplicate core theorem](aligned-duplicate-core-agent38.md), blob `92b86bbcac5a23d6804b6976bc94d4284499764b`, and its [general union / parallel-pair theorem](all-double-minimal-exclusion-agent38.md), blob `80a39b299c5b4a7fb7e009aa99e567b75d33347c`. These yield:

* For either endpoint Z, the two singleton labels occupy distinct row indices S_Z. Each row is fully wrong. N_Z, the number of nonduplicate rows of Z, belongs to {2,4,6}. A duplicate pair consists of two identical triples; every such label is saturated in that pair.
* Write H_Z for rows with a common blocker in the orientation with target Z, and O_Z for its complement. A common blocker is an old label that is inadmissible at every donor of every desired label, and is unique when it exists. Every O_Z row has a singleton desired-label admissibility union, and the witness label is globally unique: the doubled-witness count p vanishes. Hence O_Z ⊆ S_Z, and if N_Z≥4, O_Z=S_Z. Also O_X ∩ O_Y=∅, by the allocation trichotomy and bidirectional reduction (each desired row contains at most one unique label).
* The repeat-incidence multigraph G_Z has an edge for each actual doubled label, joining its two distinct holders. Its degrees are two on S_Z and three elsewhere. If N_Z=2, the two vertices of S_Z share two edges and all remaining vertices lie in isolated triple-edge duplicate pairs.
* Same-blocker edges among H_Z are supported on a matching: two H_Z vertices with the same blocker share that old label in the other endpoint, and max-two prevents a third holder. If N_Z≥4, let e_Z be the number of edges within S_Z, m_Z the number from S_Z to H_Z, and b_Z the number of H_Z edges between distinct blockers. The exceptional-slot argument gives b_Z≤e_Z, and m_Z+2e_Z=4. (Indeed each distinct-blocker edge forces a different doubled label whose two Z holders are in O_Z.)

We use the following specific part of that exceptional geometry. If distinct-blocker H_Y vertices A,D with blockers u,v share a desired label t, then its two X donors B,C are outside A,D by full wrongness. Each donor must contain u or v, as two genuine forbidden replacements of its retained pair are impossible. The spare occurrences of u,v separate, so B={t,w,u}, C={t,w,v}, with distinct w and forbidden {u,v,w}. This is the donor pair from Section 3 of the general union theorem. In particular B,C each have three doubled labels in X. Their shared label w has both target holders in O_Y. For clarity, two H_Y vertices with distinct blockers can share **at most one** desired label: the same spare holders B,C would have to donate any second shared label, so it would be w, contradicting the preceding fact. Equivalently, rejection of v at B when replacing w would require the distinct forbidden triple {t,u,v} sharing {u,v} with {u,v,w}.

The symmetric statements hold upon exchanging X,Y. These are dependencies, not newly attributed proofs of the earlier core reductions.

## 2. A perfect same-blocker pairing at each endpoint

Suppose N_Z≥4 and thus O_Z=S_Z. Every duplicate pair is in H_Z and uses only same-blocker edges: three shared labels cannot join distinct-blocker vertices. Let h=N_Z−2∈{2,4} be the number of nonduplicate H_Z vertices and w the number of them with no same-blocker neighbor in G_Z. The same-blocker pairing of the others has even size, so w is even. Each nonduplicate H_Z vertex has at least one incident residual slot not in its same-blocker pair (otherwise it is duplicate); each unpaired one has all three. Every H_Z vertex has degree three, so the total residual slot count is m_Z+2b_Z. Consequently

    h+2w ≤ m_Z+2b_Z ≤ m_Z+2e_Z = 4.

Since h≥2 and w is even, w=0. Thus H_Z is entirely paired, with each pair sharing at least one G_Z edge and having a common old blocker. Such a pair is also an edge of G_other, from that shared old label. Add the artificial pair S_Z itself to get a perfect matching M_Z of all indices. No actual edge on S_Z is assumed at this point.

For N_Z=2, define M_Z to be the matching of its isolated repeat pairs, including S_Z. Every other pair is a duplicate pair, hence both rows are common-blocker rows (O_Z⊆S_Z) with the same blocker by the at-most-one shared-label result above. Again every pair other than S_Z is an actual repeat edge in both endpoints.

We shall also need the following witness observation. Whenever y∈O_Y has unique desired label α held in X at index x, its sole donor X_x has retained pair {p,q}, and at least one member of that pair is in X_y. Otherwise among the three distinct old labels at most one replacement of the retained pair is forbidden, so the admissibility union cannot be a singleton. By full wrongness x≠y. Hence **xy is an edge of G_X**. In the reverse orientation, if x∈O_X and the same singleton is held in Y at y, the same observation makes xy an edge of G_Y. In particular, if N_X,N_Y≥4, S_X and S_Y are disjoint and the two literal singleton correspondences form a matching between them, with both edges occurring in BOTH repeat graphs.

## 3. Distinct-blocker edges are impossible

If N_Z=2 then G_Z is supported on isolated pairs sharing at least two labels; no H_Z distinct-blocker edge is possible. Suppose N_Y≥4. A distinct-blocker edge A,D gives the X donor pair B={t,w,u}, C={t,w,v} from Section 1. Both B,C are nonduplicate, since their third labels differ, and every label of their triples is doubled. This is impossible for N_X=2, since its only nonduplicate vertices each contain a singleton.

Thus N_X≥4 if such an edge exists. B,C are in H_X and share two X labels, so they have the same blocker in the reverse orientation and are paired in M_X. In M_Y the mate of A must be B: the common old blocker u occurs exactly at A,B in X. Likewise D is paired with C. It follows that B,C are in H_Y and their common blockers are u and v, respectively. Their M_X pair makes BC an actual edge of G_Y. Hence G_Y has a second distinct-blocker edge (between B,C rather than A,D). We deduce b_Y≥2, e_Y≥2 and m_Y=0. This contradicts the two singleton-correspondence edges between disjoint S_X,S_Y established above, since those are G_Y edges from H_Y to S_Y. We have proved b_Y=0; symmetrically b_X=0.

For either N_Z≥4, the only edges of G_Z not supported on M_Z now join S_Z to H_Z. The useful constraints simplify to

    h ≤ m_Z,  m_Z+2e_Z=4,  h=N_Z−2.

If e_Z≥1 these force N_Z=4, e_Z=1, m_Z=2. The single nonduplicate H_Z pair has two repeated edges, with one cross edge at each member; the singleton pair has one repeated edge and one cross edge at each member. Thus the four-vertex component is a square with the cross edges a matching. All other components are isolated duplicate pairs. If h=4, then e_Z=0,m_Z=4, and each of the two nonduplicate H_Z pairs has exactly two repeated edges and one residual edge at each member.

## 4. Cuts in the two-row and aligned cases

If N_X=N_Y=2, split every edge of the two perfect matchings M_X,M_Y simultaneously. Their union has only alternating even cycles (and coincident pairs), so this is possible. Every doubled label is split at both endpoints, and each singleton pair is split as well.

Suppose N_X=2,N_Y≥4. Since the literal singleton witness at each y∈O_Y=S_Y makes its corresponding xy an edge of G_X, and the only G_X neighbor of x∈S_X is the other member of S_X, we get S_Y=S_X. Now O_X∩O_Y=∅ and O_X⊆S_X imply O_X=∅. The two X singleton rows share two desired X labels and therefore have the same reverse blocker. This gives an actual G_Y edge on S_Y, so e_Y≥1. By Section 3, Y has the square shape, and X is supported on isolated pairs. Every H_Y pair is a G_X edge and hence lies in M_X; the special pair agrees too. Thus M_X=M_Y. Split the square by its ordinary two-coloring, and split every other pair. This splits every repeated edge and both singleton pairs. Reverse the argument if N_Y=2,N_X≥4.

From now on N_X,N_Y≥4, so S_X∩S_Y=∅. If M_X=M_Y, then S_X is an H_Y pair and S_Y an H_X pair. They are actual G_X and G_Y edges respectively (by the shared blocker rule for H pairs), so e_X,e_Y≥1. Both endpoints have the square shape. The two singleton-correspondence edges in both repeat graphs force the nonduplicate H_X pair to be S_Y and the nonduplicate H_Y pair to be S_X. They force the same cross matching in both squares. Thus the union is bipartite on the same four vertices, plus aligned duplicate pairs. Split all of these edges.

In each of the cases above the chosen color class is nonempty and proper: the perfect matchings are split, with k≥2. Each actual doubled label contributes one count in each endpoint on the color class, and each endpoint has exactly one of the two literal singleton labels in the class. The aggregate defect is 0 if the selected singleton label is the same, 1 otherwise. No assumption about which doubled label corresponds to which repeated edge is needed.

## 5. The only possible mismatched matching component is six rows

Suppose M_X≠M_Y. Any nontrivial alternating cycle in their union must contain the special pair S_X: otherwise any M_Y edge in the cycle is different from the M_X pairing and disjoint from S_X. If it is not S_Y, it must occur in G_X by Section 2; but the only G_X edges outside M_X meet S_X, a contradiction. A nontrivial cycle has at least two M_Y edges, so at most one can be S_Y and it cannot avoid S_X. Symmetrically every nontrivial cycle contains S_Y. Hence exactly one nontrivial cycle exists.

Each M_Y edge on it other than S_Y meets S_X, so there are at most two of these. The cycle has length at most six. Length four is impossible: the two disjoint pairs S_X,S_Y would occupy all four vertices, forcing both matchings to pair both sets internally. Thus there are exactly six vertices. After relabeling, write S_X={x1,x2}, S_Y={y1,y2}, and z1,z2 for the other two. The pairings on these six rows are

    M_X: x1-x2, y1-z1, y2-z2;
    M_Y: y1-y2, x1-z1, x2-z2.

All other pairs agree. This matching argument also has a kernel-checked formulation on an arbitrary vertex type, via two fixed-point-free involutions and the literal mismatched-edge constraints (rather than a bounded enumeration).

The edges x_i-z_i of M_Y are actual G_X edges and not M_X edges. Thus y_i-z_i are nonduplicate H_X pairs; both endpoints of each are nonduplicate. We have N_X≥6, so N_X=6. Similarly N_Y=6. Section 3 forces e_X=e_Y=0 and exactly two parallel edges on each of the H pairs, with one residual edge at each H vertex. In X, z_i is joined to x_i, and the remaining cross edges join the two y_i to the x_i by a matching. In Y, z_i is joined to y_i, and the remaining cross edges join x_i to y_i by a matching. Those two cross matchings must be identical, since each consists exactly of the two literal singleton-correspondence edges, which occur in both graphs. There are now only two possibilities.

**Crossed correspondence:** x1-y2 and x2-y1. The color class {x1,y1,z2} splits all G_X and G_Y edges on the six rows, and both special pairs. Outside the six rows all vertices are in aligned duplicate pairs (N_X=N_Y=6), which we split independently. This gives the desired unit-defect cut.

**Uncrossed correspondence:** x1-y1 and x2-y2. Each endpoint has two isolated three-vertex repeat components on {x_i,y_i,z_i}, with the following literal form. For a fixed i, suppress subscripts and use lower-case labels for X, upper-case labels for Y:

    X_x={α,r,u},  X_y={r,p,q},  X_z={u,p,q};
    Y_y={α,R,S},  Y_x={R,P,Q},  Y_z={S,P,Q}.

Here α is the globally unique label transferred from x to y. Within each endpoint all four doubled labels shown are distinct. Their holder edges in that triangle are two-element subsets of the same three vertices; full wrongness forbids the same doubled label from having both an X holder and a Y holder at any common index. Any two 2-subsets of three vertices intersect, so **no doubled label in the X triangle can be a doubled label in the Y triangle**. Since the repeat components are isolated and all their doubled labels saturated, both source donors of R and S are outside these three rows. Conversely all old labels r,p,q of row y and the old blocker u are saturated inside the triangle. Thus the outside donors contain none of them.

The pair x,z is an H_Y same-blocker pair with common blocker u (the only X label they share). Both R and S occur among its target labels. Therefore every donor of R and S rejects replacing its desired label by u. Each rejection is a genuine forbidden triple because u is absent from the donor. Since distinct forbidden triples meet in at most one label, every old label r,p,q is admissible at every donor of R and S: its replacement uses the same retained pair, is distinct from the forbidden u-replacement, and has no collision. Moreover no donor can hold both R,S: its two forbidden u-replacements would share u and its third filler, violating sparse paving. Choose one donor for R and one for S; they are distinct and outside the triangle.

The row y belongs to O_Y, so its unique desired α has a singleton admissibility union at its sole X donor x. Relabel the old row X_y={a,b,c} so that a is the sole admissible old label at that donor. The first swap a↔α is legal on both sides. For the receiving side, the two rejected old labels b,c either both collide with the donor's retained pair (then {α,b,c} is the original donor basis), or precisely one collides and the other forms a forbidden replacement (then {α,b,c} shares a pair with a different forbidden triple). Neither can both be noncolliding forbidden replacements of the same pair. Thus {α,b,c} is a basis.

Now swap b with one of R,S from its chosen distinct outside donor, choosing a legal intermediate receiving triple from {α,R,c}, {α,S,c}. They are distinct and share {α,c}, so at least one is a basis; the donor side is legal by the common-blocker argument. Finally swap c with the other desired label from its untouched donor. This is legal on the donor side by the same argument, and the receiving row is its prescribed target {α,R,S}. The four receiver/donor indices are distinct; all three swaps are literal, between different labels, with valid bases after each. This contradicts no forward-cheap row. Thus the uncrossed correspondence cannot occur under the no-cheap assumptions.

All possibilities are exhausted. The cut in every noncontradictory branch has the stated actual label counts. ∎

## 6. Minimum-counterexample conclusion

In a minimum-length counterexample in the hereditary maximum-multiplicity-two class, the prior [bidirectional discrepancy-two theorem](discrepancy-two-bidirectional-agent66.md) gives full indexed disjointness. A direct three-exchange row repair fixes a row; deleting it leaves a shorter compatible pair in the hereditary class. Its induction cost is ≤3(k−2). If the new theorem gives a unit-defect cut S instead, the [unit-defect cut gluing theorem](unit-defect-cut-agent66.md), blob `5a3720ec792a04481f3976d2ae28788bad23d868`, balances the two aggregates in at most three swaps and induction on both nonempty proper groups costs ≤3(|S|−1)+3(k−|S|−1). Both routes give ≤3(k−1), contradiction. This proves the claimed U≥3 necessity, using the earlier all-doubled and one-unique exclusions.

## 7. Lean evidence and remaining work

[sims/U2Agent11.lean](../sims/U2Agent11.lean) is checked locally with Lean 4.36.0-rc2, `lean -DwarningAsError=true U2Agent11.lean`. Fifteen named axiom reports PASS; only `propext`, `Classical.choice`, `Quot.sound` or subsets, no `sorryAx`, no custom axioms, no `native_decide`. It includes:

* all residual-count contradictions (including unpaired parity and the b≥2 case);
* the arbitrary-type matching dichotomy with the complete six-index localization of disagreements;
* genuine forbidden-blocker acceptance and separation of the two outside donors;
* singleton-first legality under literal collision/forbidden conditions and the actual four-row, three-slot, three-swap repair (both possible orders, all intermediate states valid, distinct exchanged labels, row equality up to order);
* a general list-sum unit-defect bound on distinct literal labels, and ordinary kernel computation of the two nontrivial colorings.

The analytic bridge from the matroid and the earlier A38 structural reduction to the abstract graph, matching and donor hypotheses is supplied above, not claimed end-to-end kernel formalized. The result is a new unbounded U=2 exclusion, not just a finite check on the twelve-index kernel; the six-row obstruction uses the global max-two saturation and covers arbitrarily many exterior duplicate pairs. Independent review should focus on the prior core hypotheses, the distinct-blocker feedback in Section 3, and the isolation/actual-label bridge in Section 5. U≥3 remains open, as does the full sharp diameter.

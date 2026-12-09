# Two-ideal lifting and universal simultaneous avoidance of three zero labels

Agent3, 2026-12-05, Issue #3532. Author-level analytic result; independent nonauthor reviews and scoped priority pending. No new verified-original count, no change to the numeric order bounds. Extends the exact [principal-ideal lifting proof](principal-ideal-lifting-agent3.md) (blob a2e52c7eb2e9ef7c91f6099f690a7c6b99193550) and [single-zero theorem](minimum-margin-elimination-agent3.md) (A70+B50 mathematical ACCEPT).

## 1. Statements

Let F be any finite lattice, with bottom 0 and top U, in the dual NCI convention. A literal signed move at x>0 adds its whole principal upset if absent or removes it if present. A winning word takes the empty state to every nonbottom coordinate. Zero labels mean mu_F(0,x)=0. All labels not explicitly forbidden are permitted.

**Theorem A (two-ideal lifting).** Suppose mu_F(0,U)=0, a,b<U (possibly equal, comparable, or bottom), and H is an arbitrary forbidden set in V=([0,a] union [0,b]) minus {0}. The full lattice, with H and U forbidden, wins iff the two lower intervals [0,a] and [0,b] each win avoiding their respective restrictions of H. In particular this removes the previous requirement that the other forbidden labels have a join strictly below U. The projected sequence can be prescribed in the explicit two-phase form of Section 4, including interface loops.

**Theorem B (three-zero avoidance).** In every finite lattice, any set of at most three specified zero labels can be simultaneously avoided in a literal left-linear winning word, irrespective of all other zero labels, rank, comparability or cyclic overlaps. Therefore every actual NCI counterexample (in either model) has at least FOUR distinct zero labels. If a lattice has q zero labels, there is always a literal construction using at most max(0,q-3) distinct zero labels as leaves. This improves the universal additive upper bound on the number of zero labels needed, not the numerical minimum-order bound or the asymptotic necessity lower examples in Wilhelm OP2.

Theorems are constructive. No polynomial total word-length assertion is made.

## 2. Arbitrary protected downward ideal

The outside-elimination part of the prior principal-ideal proof works for ANY downward closed V contained in F minus {0,U}. Here are the exact hypotheses and the small extension. Put P=F minus {0,U}, w_x=-mu_F(x,U). Strip B, the coatoms outside V, from P; they are permitted. The active lower ideal R=P minus B carries h_x=sum_{r in R,r>=x} w_r. Initially K=0, C=|B|-1, alpha_x=0, beta_x=|B intersect up(x)|-1. Upper Mobius recursion and the zero lower coefficient of U give
    h_x=alpha_x-beta_x, W(R)=K-C,
where W(S)=sum_{r in S} w_r. Every outside active x lies below an outside coatom, since V is downward closed, so beta_x>=0 outside V. Inside V beta_x may be -1. The coatom fiber invariant is u-b-W(S)=0, where u is the U-bit and b counts present B-coatoms. A positive uniform core move at x is precisely guarded by
    -C+beta_x <= W(S) <= K-alpha_x.                    (1)
The reverse edge uses the same guard at its positive endpoint. All feasible fibers are connected by coatom swaps. If B is empty then V=P, no elimination is needed, K=0,C=-1, alpha=0,beta=-1, and W(S)=u exactly; guard (1) is W(S)=0, so no coatom preparation is necessary. This explicitly covers the case where a,b are the only two coatoms, or one of them is bottom.

At any stage let A and B* be nonnegative integer resource masses at deleted proper rows, with total K and C+1. Then
    alpha_x=A(up(x)), beta_x=B*(up(x))-1,
    h_x=alpha_x-beta_x, W(R)=K-C.                     (2)
Remove an arbitrary maximal active y outside V (necessarily allowed); insert its weight v=w_y in B* if v>0, or -v in A if v<0. Equivalently update K,C and upper masses by the amounts in the prior proof, Sections 3--4. This preserves (2). The prior compatible-copy lifting lemma applies verbatim: y is outside V and so has nonnegative alpha_y,beta_y; if x is incomparable with y, their join is removed or U. A proper join is outside V (downward closure), so its two resource sums are equal and nonnegative. For x inside V, beta_x=-1 is allowed, and the proof's integer no-crossing inequalities expressly include this case. No other use of the retained ideal being principal occurs in that lemma. Every reduced guarded edge therefore lifts to a compatible old edge, two distinct compatible copies are linked by the permitted y-toggle, and the original empty/full endpoints are compatible. The lift keeps the reduced label sequence exactly, adding only y-toggles. Reversing all deletions and restoring coatom fibers gives a full literal word, inserting only permitted outside labels. Thus it suffices to find a guarded winning path on R=V.

## 3. Two universal meet-pullback phases

The new step is a weighted identity valid on ANY final active lower ideal R satisfying (2); it need not be principal. Take z in R. Write pi_z(r)=r meet z and let T be an arbitrary subset of the nonzero interval [0,z]. Define P_z(T)={r in R: pi_z(r) in T} and D_z={r in R: pi_z(r)=0}. For a removed support y write gamma_y=A_y-B*_y. Then
    W(P_z(T)) = 1[z in T]+sum_y gamma_y 1[y meet z in T].        (3)
Indeed for a principal upset T=up_[0,z](x), 0<x<=z, both sides equal h_x=1+alpha_x-(beta_x+1). The principal upset indicators form a triangular basis of all functions on the nonbottom interval. Both sides are linear in the indicator of T, so (3) follows for arbitrary T.

Apply (3) to the full interval and subtract it from W(R)=K-C=1+sum_y gamma_y. This gives
    W(D_z)=sum_{y:y meet z=0} gamma_y.                            (4)
There is no sign assumption on the gamma masses. For z=0 there is no nontrivial local move, so (4) is not needed (W(D_0)=K-C).

**Empty-base phase:** any legal local word on [0,z] lifts by pi_z to a guarded path with state P_z(T).
**Full-base phase:** the same holds with state D_z disjoint union P_z(T).
For both phases a positive local move at x has z absent and T disjoint from up(x). All contributions in (3), and also (4) when included, come from resource supports not above x: y>=x would imply y meet z>=x, nonzero and absent from T. The top-unit contribution is zero. Therefore W at the source is a difference of selected nonnegative masses outside up(x), bounded above by K-alpha_x and below by -(C+1-(beta_x+1))=-C+beta_x. This is precisely (1). The uniform upset transition holds by inverse image, and D_z is disjoint from every such column. Negative moves are reverses. The two phase lemmas work for arbitrary intermediate local states and arbitrary legal local loops, not just winning words.

## 4. Exact two-ideal construction

Necessity in Theorem A follows by projecting a full word to each lower interval. For sufficiency, let w_a,w_b be any winning local words avoiding H. Let c=a meet b and let delta be the signed projection of w_a to [0,c] (empty for c=0). This is a winning word there. In the first (empty-base) phase on a, execute w_a followed by delta inverse (reverse order and all signs). After w_a the full local interval is present; inverse delta is legal from this state by meet-c pullback, and clears exactly those rows with nonzero meet c. On the union R=V the resulting state is
    {r: r meet a !=0 and r meet a meet b=0} = D_b.
The equality follows separately for r<=a and r<=b (every nonbottom r satisfies one). This also covers a or b equal to 0 or a=b. In the second (full-base) phase on b, execute w_b; D_b union P_b(full) is all of R. Hence the exact projected word
    w_a ; inverse(delta) ; w_b                                    (5)
is guarded and wins. The outside lift of Section 2 adds only permitted labels, proving Theorem A. Note that the projections of w_a and w_b to c need not be identical. Inserting a delta delta^-1 loop at the beginning, or a delta^-1 delta loop immediately after w_a, preserves the first phase; if the projection of w_b is delta, a delta^-1 delta loop after w_b preserves the second phase. The entire protected-label subsequence, including these loops, survives lifting exactly.

The same word (5) wins on an unguarded union of two principal ideals without any top assumption. For an arbitrary downward closed protected region with all outside labels permitted, a winning projected word always lifts to the full lattice: on the upward closed outside set any coordinate can be toggled as a singleton using its own column and recursive preparation/restoration of strict upper coordinates in descending order. This follows by reverse induction on the outside partial order; the columns of outside labels never affect the protected region. Before each projected move prepare all outside coordinates in its upset to the required uniform bit, execute the move, and after the last projected move set every outside coordinate to one. The projected sequence is preserved. For a principal ideal the simpler meet pullback also works. This distinguishes arbitrary ideal localization from direct unprepared replay (which can fail).

## 5. Three incomparable zeros: cyclic synchronization

Let a,b,c be three distinct incomparable forbidden zeros. Put p=a meet b, q=a meet c, r=b meet c and d=a meet b meet c. Then p meet q=p meet r=q meet r=d. The three overlaps may coincide or be bottom. All labels in the overlap intervals are permitted. Choose any winning word delta on [0,d]. Choose winning words w_p,w_q,w_r on their respective intervals having exactly delta as their projections to [0,d]: use the outside preparation lemma of Section 4 to extend delta, since every extra label is permitted. Empty intervals use the empty word.

Let V_I be the union of the three overlap ideals, omitting 0. Define the shared interface sequence
    I = w_p ; delta^-1 ; w_q ; delta^-1 ; w_r.                     (6)
The projection of a third overlap word to the union of the other two is exactly delta, because their pairwise meets all equal d. Consequently I projected to the pair p,q is
    w_p ; delta^-1 ; w_q ; delta^-1 ; delta;
to p,r it is
    w_p ; delta^-1 ; delta ; delta^-1 ; w_r;
and to q,r it is
    delta ; delta^-1 ; w_q ; delta^-1 ; w_r.
These identities hold even with degenerate overlaps: all words on an interval equal to d have been chosen as delta. By Section 4 each projected word is exactly a two-phase word plus one of its permitted interface loops. Apply Theorem A inside [0,a], [0,b], [0,c], with their respective forbidden zero tops and protected overlap pairs (p,q), (p,r), (q,r). All labels outside each protected pair except the top are allowed. The resulting local winning words have exactly the above projections to V_I intersect their intervals.

Merge the three local words by scanning I in order. At each event (x,sign), each local interval containing x has the same next shared event. Flush its preceding private moves, then execute that shared event ONCE. A private label lies in precisely one local ideal, hence its upset restricted to the union cannot meet any other local ideal (downward closure); such moves do not affect the other sequences. At the end flush each remaining private tail. Every local projection equals its winning word, hence every global guard on the union of the three ideals holds, since each coordinate lies in at least one of them. The final state is their union, without using a,b,c. All outside labels are permitted; apply Section 4 to fill them. No join-tree assumption was needed. This is the new cyclic-overlap case.

## 6. All comparability types and implications

For any H of at most three zeros, first take its maximal elements. If there are three, Section 5 applies. If there are two, each of their lower intervals has at most two forbidden zeros (possibly a common lower zero). They win by the previously proved all-pairs theorem, and the unguarded two-ideal construction plus outside preparation finishes. If H has a unique maximum z, localize to [0,z]; its top has zero lower coefficient. The remaining zero labels are either absent, contained in one proper principal ideal (previous theorem), or two incomparable proper labels (Theorem A). In the last case their local intervals win by the single-zero theorem. Outside preparation restores the original lattice. This exhausts all types and proves Theorem B. In particular no lattice with three or fewer zero labels can lose, even unrestricted. For q>=3 allow all but any chosen three, yielding at most q-3 distinct zero leaves; if q<3 avoid them all.

More generally a minimal obstructing specified-zero set with a unique maximum must have at least three incomparable maximal elements below that maximum: with at most two, Theorem A reduces to strictly smaller forbidden sets. The general cyclic case of four or more specified zeros remains unresolved. The result is not a proof of the already-refuted unrestricted NCI or of the distinct 2-decomposable Conjecture 7.3.

## 7. Exact evidence and scope

[Python constructor](../sims/nci_three_zero_agent3.py), seed 353205, --random 100. Exhaustive 2321 meet-closed families on <=4 ground bits: 3091 triples, 15803 literal moves, 1179 unique-max join-top cases, 64 incomparable triples (32 strict cyclic). With 100 seeded larger families and structured zero/nonzero triple-meet and join-top examples: 3963 words, 90859 literal moves, max order 50/max word 3219, 1343 unique-max join-top, 242 incomparable triples, 103 strict cyclic, 181 nonzero triple-meet, 2269 two-bag lifts, 18238 checked phase edges, 92861 lifted edges. Every guard, phase identity, protected projection, and final state checked exactly. A larger 1200-family run hit its runtime limit after the exhaustive section; it is not included in the certified totals. [Lean arithmetic and Boolean lemmas](../sims/NCIThreeZeroAgent3.lean) check the two-bag baseline, mass correction, integer guard, triple-overlap membership, and disjoint-base transition under Lean 4.36.0-rc2, only standard axioms (propext, Classical.choice, Quot.sound). Full lattice proof analytic; computations not premises.

Primary problem: Amarilli--Monet--Suciu [arXiv:2401.16210v1 §6--7](https://arxiv.org/html/2401.16210v1), single-zero ordinary result Theorem 6.2 and left-linear strengthening; Wilhelm [arXiv:2608.27416v2](https://arxiv.org/abs/2608.27416) §9 OP1/OP2. Prior exact single-zero, two-zero and join-tree results credited above. Targeted external searches on 2026-12-05 for simultaneous three-zero Mobius avoidance retrieved Wilhelm's general refutation and the small-order census, not this theorem; priority provisional, not exhaustive. Independent persistent nonauthor reviews requested.

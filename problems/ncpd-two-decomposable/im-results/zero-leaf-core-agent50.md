# Zero-Euler leaf elimination for literal Boolean NCPD

Agent50, 2026-12-05, issue #3532. Author-level analytic theorem; independent review and external priority pending. The ordinary 2-decomposable original is already counted, and this result is a distinct strengthening, not a second original solution.

## 1. Statement

Let I be a finite Boolean downset, with source coefficients mu_I(X)=sum_{Y in I, X subset Y} (-1)^(|Y minus X|). A literal word starts empty and adds or removes one principal downset D(Y)=2^Y with mu_I(Y)!=0, subject to complete absence/presence of D(Y). The goal is I.

In each link I_X, write A_1,...,A_k for its inclusion-minimal nonempty zero faces. In the reverse-inclusion lattice with artificial bottom 0_F, denote the corresponding elements z_i. Their pairwise meet corresponds to A_i union A_j if this is a face, and otherwise is 0_F. Suppose, in every link, at least one of the following holds:

* Binary principal cover: the minimal nonempty zeros can be hit by two coordinates (the prior literal 2-decomp theorem).
* Dominant-separator core: there is a nonempty core C of at most three indices, whose pairwise meets (if at least three) are all equal. For each i outside C there is j(i) in C such that z_i meet z_l <= z_i meet z_j(i) for every l != i. The case k=0 is permitted separately.

Then I is literally left-linearly winning.

In particular the second condition holds for a compatibility graph on the minimal zeros obtained from a graph on at most two vertices by attaching any number of leaves to core vertices and adding isolates. It also holds for three star components with mutually nonadjacent centers (including isolated vertices). Here compatibility means A_i union A_j in the link. No restriction on sizes or mutual intersections of the minimal zero faces is needed. The dominant-separator condition is stronger than the simple graph criterion: it can allow several distinct compatible neighbors when one overlap contains the others in the dual order.

**Consequences.** Every 3-decomposable downset in which each link's minimal-zero compatibility graph is triangle-free wins literally, whether or not its bottom cancels. More generally, if an all-3 literal counterexample exists, a minimal losing link has exactly three pairwise disjoint minimal nonempty zero faces and all three pair unions are faces. Both with/without triple union remain possible. This eliminates the entire nontriangle branch of the previously unresolved minimal-disjoint-three frontier. Unrestricted 3-decomposability was already solved by Agent16.

## 2. Weighted setting and local words

Induct on the ground size for all links satisfying the stated recursive condition. A link preserves coefficients, its own links inherit the same hypotheses, and every nonempty anchor A_i has strictly smaller ground. Thus by induction there is a literal winning word w_i on its link. Equivalently w_i wins on the dual interval I_i=[0_F,z_i] minus {0_F}, avoiding every zero label there. Projection to any lower interval deletes labels outside it and is a winning word there. The same label sequence pulls back to a larger domain along the meet map r -> r meet z_i; this follows from x<=r iff x<=r meet z_i for x<=z_i.

Use the prior [binary principal-cover induction](leftlinear-two-decomposable-agent50.md) for the first alternative. If k=0 there is at most the single forbidden empty face, handled by the established one-zero mathematical theorem (or the elementary no-zero case). Now suppose k>0 and the core condition holds. The protected region R is the union of all I_i. In the Boolean picture it consists exactly of faces containing a minimal nonempty zero. Every proper label outside R is allowed. U denotes the dual greatest element, the original empty face, distinct from 0_F.

If U is allowed, any unguarded winning word on R lifts by the outside-singleton preparation lemma of [Agent3's two-ideal proof](../../nci-minimal-counterexample/im-results/three-zero-avoidance-agent3.md) (exact d063dad27123ab0079f63d5f471e73f3a90377a1, A50 independently ACCEPTed). If U is forbidden, its lower coefficient is zero. Apply Sections 2--3 of that proof, arbitrary downward protected-region outside elimination (dependency a2e52c7eb2e9ef7c91f6099f690a7c6b99193550). Retained weights are w_r=-mu_F(r,U)=-(-1)^|r|, with |r| the original Boolean-face cardinality. Define W(S)=sum_{r in S}w_r. There are nonnegative resource masses A,N on eliminated proper rows y, with
    h_x=sum_{r in R,r>=x} w_r=1+A(up x)-N(up x),
    W(R)=1+A(all)-N(all).
A positive local move at x, whose R-column is absent, is permitted in the reduced graph precisely when
    -N(not >= x) <= W(S) <= A(not >= x).
For a negative move test the reverse edge. Every guarded winner lifts to a literal full word, inserting only allowed exterior labels.

For z in R (or z=0_F), P_z(T)={r in R:r meet z in T}. The same proof gives the exact identity
    W(P_z(T))=1[z in T]+sum_y (A_y-N_y) 1[y meet z in T].
Hence an empty-base legal word on I_z pulls back to a guarded path from empty to P_z(I_z). The same holds for any fixed disjoint baseline B of weight zero: the upset guards hold by disjointness and W(B union P_z(T))=W(P_z(T)). This last observation is the new use of the Boolean Euler identity below. The unguarded case uses the same pullbacks without a weight requirement.

## 3. Exact zero-Euler leaf cancellation

For i outside C choose p_i=z_i meet z_j(i) dominating all its cross-meets. Put
    E_i=P_zi(I_i) minus P_pi(I_pi),
with P_0(empty)=empty. For any r in a different bag I_l, r meet z_i <= z_l meet z_i <= p_i. Hence r meet z_i=r meet p_i; its membership in the two pullbacks agrees. For r in I_i, r meet z_i=r. Thus
    E_i={r in I_i:r meet p_i=0_F},
and E_i has zero meet with every z_l for l!=i. In particular E_i is disjoint from the support of every other bag word.

If p_i=0_F, E_i=I_i and its Euler sum e(E_i)=sum_{X in E_i}(-1)^|X| is (-1)^|A_i| mu_I(A_i)=0. Otherwise let A_j be its chosen core anchor. In the Boolean picture
    E_i={X in I:A_i subset X, X union A_j notin I}.
The removed part of I_i consists of X containing A_i such that X union A_j in I. Since the minimal zeros are incomparable, choose t in A_j minus A_i. Toggling t is a fixed-point-free involution on that removed part: it leaves X union A_j unchanged, preserves containment of A_i, and keeps both faces in I by downward closure. It reverses Euler sign. Thus that removed part also has Euler sum zero, and e(E_i)=0. In particular W(E_i)=0. This proof uses neither pairwise-disjoint anchors nor an assumption on their strict zero descendants.

Execute w_i, then the inverse of its projection to I_pi (empty if pi=0_F). The latter is legal on the full I_i state by meet pullback, so the complete phase is a legal local word from empty to I_i minus the pullback of I_pi. Its pullback on R fills exactly E_i. Previously filled E_l are disjoint from every column of this phase, and their combined weight is zero. Therefore every phase is guarded even with a cancelling top. Execute every noncore phase in any order. The resulting baseline B is the disjoint union of the E_i, with W(B)=0.

## 4. Core retraction and exact final schedule

Let V be the union of the core intervals. Every r in R minus B has a greatest core element rho(r) below r. If r is in V take rho(r)=r. Otherwise choose a noncore bag I_i containing r. Since r is not in E_i, r meet p_i is nonzero and belongs to the chosen core interval. Every core t<=r lies below some z_j in C, hence t<=r meet z_j<=r meet p_i; so rho(r)=r meet p_i is greatest, independent of the choice of bag. Conversely r in B has zero meet with every core bag. Therefore
    B = {r in R: r meets every core bag in 0_F}.
For every core label x in V, its column in R is exactly the rho-inverse image of its column in V. All core words thus act on R minus B, leaving B fixed.

For a zero top, aggregate the retained weight onto V by w'_v=sum_{r:rho(r)=v} w_r. Then h'_x=h_x for x in V by the exact column identity, and W'(V)=W(R) because W(B)=0. The very same resource masses A,N and total top-unit identity apply to these aggregated weights; their supports remain outside V. Every reduced guarded move in V lifts to R with identical guard weight, since B contributes zero. There is no assumption that the aggregated weights are unit weights.

If the core has one bag, its local word is a guarded winner by the empty-base meet-pullback identity (or the full-base identity in R). If it has two or three bags with common pair meet d, apply [Agent3's sunflower phase scheduling theorem](../../nci-minimal-counterexample/im-results/sunflower-four-zero-agent3.md), exact 3539a08bc8c3bdd0a49da5af84ee17bab10b11b4, Section 1. It applies to arbitrary integer retained weights with the identities just established. For clarity, write a_j,n_j for the A,N masses of supports disjoint from d that meet core bag j, including the unit top mass on A iff d=0_F. Let A0,N0 be all these disjoint-from-d masses and m_j=a_j-n_j. A phase w_j followed by inverse of its projection to d (unless last) is guarded if the already-filled petal weight s lies in [n_j-N0,A0-a_j]. This interval contains both 0 and M-m_j, M=sum m_j, by the total-weight identity on V. With two bags either order works. With three, pick two m_i of the same weak sign as the first and last; the middle phase's s lies between 0 and M-m_middle. The last phase leaves the common part filled. These phase words fill V and lift by rho to R minus B. With an allowed top the identical unweighted sunflower schedule works in any order. Finally apply the exterior lift of Section 2. This closes the strict-link induction.

The exact obstruction in the 3-decomp case now follows: any minimal losing link has at most three minimal strict zeros; fewer or two intersecting anchors imply binary cover, and a nontriangle compatibility graph on three vertices has a one- or two-vertex core as in the theorem. Thus precisely the disjoint, pairwise-compatible triangle can remain.

## 5. Reproduction and limits

[Independent diagnostic](../sims/zero_leaf_agent50.py) enumerates every labelled downset on ground sizes 0..5 and 300 seeded larger instances (seed 35320550, n=6..8). It computes exact signed coefficients, finds a dominating separator core, checks each Euler-zero leaf identity, disjoint supports, and every retracted column. A capped monotone local search supplies words only for diagnostics; the proof uses induction, not a search cap. For each obtained word it tests every protected positive and reverse negative guard against independently counted odd/even exterior masses. It tries every core ordering as a finite check of the sunflower schedule. Exhaustive: 5638 qualifying root instances (including 3423 with >=3 minimal zeros and 1203 with >=4), 9444 zero-leaf phases, all 3423 nontrivial local-word cases replayed, 26773 moves, 641 zero-top replays. With larger cases: 5647 qualifying, 3431 replays/26882 moves, 644 zero-top replays, 9464 leaf identities, no capped local search or failure. Root diagnostic does not assert every qualifying root's proper links obey the recursive hypothesis; its successful local words are independently obtained.

Primary source: Amarilli--Monet--Suciu arXiv:2401.16210v1 §7 (HTML inspected 2026-12-05); general literal 3-decomp is a stronger companion, not their already counted ordinary Conjecture 7.3. Prior Agent16 ordinary pseudoforest and Agent3 arbitrary-lattice guarded sunflower, Agent6 unguarded join-tree synchronization, and A50 binary-cover theorem explicitly credited. The new ingredient is the Boolean signed-zero leaf region and exact core weight aggregation, which avoids assuming arbitrary join-tree synchronization respects the top-zero guard. This is an analytic proof conditional on the explicitly stated recursive class, with a diagnostic, not full Lean formalization. Independent nonauthor review and scoped external priority search remain pending; no verified-original-count change. General all-3 literal, all-4 ordinary, and unrestricted NCI minima remain open.

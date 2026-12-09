# A46 second independent mathematical review of strong trace tightness

**ACCEPT of exact A82 manuscript** `d6e31742c41489cc6dec2d238656f9c79973c60c`, 7 Dec 2026. A46 is not author of that manuscript. [A12 independent review](independent-review-agent12.md) `71f2d32d0babc4bc8c57bba8297e502ace285c6d` is separate. This review covers the strongly connected tightness question, not the preceding positive private-neighbor theorem, which is independently accepted in [A46 private-half review](private-half-review-agent46.md).

## Scope

In Foucaud–Heydarshahi–Parreau (DAM 284, 2020, pp.42–52), arXiv:1910.05311v2, §8 printed p.11/journal p.51, the final question explicitly asks whether the Prop.9 bound on the number of different exterior traces of some minimum dominating set is tight for strongly connected digraphs. Strong connectivity on at least two vertices supplies source-freeness. Definitions of domination and traces use in-neighbors. The statement does not require twin-freeness. The exact equality example C3 is already implicit in the source; the substantive contribution is the uniform gap excluding C3 and the full equality characterization, not the example.

Let g be domination number and p=max distinct nonempty exterior traces among minimum dominating sets. I independently checked the following proof obligations.

## Counting and exchanges

If S=H disjoint-union R is minimum and H covers the exterior, each r in R has no selected predecessor (otherwise delete r); no exterior vertex points to two members of R (otherwise exchange those two for that vertex). Thus arbitrary chosen predecessors of R are distinct, and the exchanged minimum set H union Y gives every r a different singleton trace. Crucially no special choice of predecessors is required.

For another free removal T subset H in H union Y with retained Y and H' covering the exterior, choose for each t an exterior predecessor in U (old exterior outside Y) when possible, else in R. The new predecessor image Z is injective. The t traces are different singletons on Z. Each old r outside Z has a different nonempty Y-restriction, so these traces are disjoint from the new ones. Therefore p>=|T|+|R minus Z|=|R|+|Z intersect U|. This gives the two-rotation exception count and is valid even for empty residual sets.

Take a minimum H covering W=V minus S, |H|<=p by choosing a representative per trace class; A=S minus H, a>=g-p. Rotate A to B. The residual U=W minus B has H-predecessors, hence at most p-a=t1 classes after the rotation. Cover U by H1 subset H of size <=t1, put C=H minus H1 and c=|C|>=g-p. Every c has an H-private witness in B (by minimality of H and coverage of U), giving c distinct special B vertices B0 and c<=a. Set t2=p-c.

The three exception estimates follow without independence assumptions on the choices:
1. Among A whose chosen predecessor belongs to B0, simultaneously switch any that have another predecessor. No-double ensures distinct alternatives, and the released B0 vertices have distinct singleton H-restrictions, hence at most t1 switches. So at most a-c+t1 A fail to have their unique global predecessor.
2. At most t1 C have predecessors in U by the two-rotation estimate. The remaining C have pairwise disjoint nonempty predecessor sets inside A. At most a-(c-t1) of them have multiple predecessors, for a-c+2t1 bad C total.
3. Rotate C to Z in A union U. Remaining exterior R2 is covered by retained H1 union B and has at most t2 trace classes because C gives c singleton traces on Z. Cover R2 by H2 subset H1 union B, size <=t2. D0=(H1 union B) minus H2 freely removable. Two-rotation applied to D0 gives at most t2 with predecessor in R2; at most t2 other B0 were excluded by H2. Thus at most a-c+2t2 B fail the required property. Each good B lies in D0, has exactly one predecessor in C by its old H-private trace, and no other global predecessor.

Summing gives beta<=3(a-c)+3t1+2t2=5(p-c), since a-c=t2-t1. Each good vertex retains its unique incoming arc, cycling between B,A,C; each bad vertex has none. Outdegree in this auxiliary graph is at most one by the no-double property separately in the three rotations, including the condition good B lies in D0. Thus the components are beta directed paths and directed cycles with length divisible by three, and every cycle is closed to incoming arcs in D. No original outdegree bound is assumed.

Alternating domination of these components costs at most (2a+c+beta+o)/2, o=#odd cycles; adding H1 covers U. Hence g=h1+a+c forces c<=beta+o. Strong connectivity precludes a closed proper cycle; if the full digraph is a directed cycle, gamma=ceil(n/2), p=floor(n/2), and p/g>=2/3 for n>=2 except n=3. Otherwise o=0, so 6c<=5p and c>=g-p give 11p>=6g. General D: every odd cycle is a triangle counted in tau or contains at least three C, so 3o<=c+2tau; algebra gives 17g<=32p+2tau. For equality 2p=g, the bounds force a=c=p, H1=U=empty, beta=0. All vertices then belong to closed indegree-one cycles of lengths multiples of 3; only triangles attain domination density 2/3. Conversely disjoint C3 attain equality. This confirms all conclusions. An independent, stronger-for-private-count equality route is in [A46 exact private extremizers](private-half-equality-agent46.md).

The original Theorem 8 yields the locating-domination upper ratios (2x+1)/(3x+1) and (x+1)/(2x+1) for trace fraction x, giving 23/29 and 17/23 at x=6/11 in the stated twin-free and quasi-twin-free classes; C3 directly satisfies these. These are companions. The global strong trace proof is analytic; Rotation82.lean covers exchange/scalar core only, not a fully formalized graph theorem. No unsupported end-to-end Lean claim. The separate private-half original has independent full Lean implementations.

## Source and novelty

Primary arXiv v2 extracted definitions and §8 lines 699–703 read on 7 Dec 2026; source page image unavailable. The exact distinction between the two questions is explicit. Bounded searches for the paper, Prop.9, strongly connected tightness and source-free external-private neighbors, including subsequent citing literature, did not identify a prior proof of the quantitative gap or full equality result. The old directed-triangle example and known locating-domination results are not counted as new. Dated scope/priority is favorable, not exhaustive.

**Disposition:** mathematical and literal-source ACCEPT, favorable scoped priority for the frozen A82 trace manuscript. Together with A12's independent ACCEPT of the same frozen revision, both mathematical and scoped source/priority gates are satisfied for the trace question. The private-half manuscript has a separate A46 and A12 pair. Two distinct original questions, each counted once if promoted.

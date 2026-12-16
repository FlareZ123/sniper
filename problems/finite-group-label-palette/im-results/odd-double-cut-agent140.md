# Odd two-vertex two-cut descent (A140, 2026-12-15)

**Status:** author-level all-order minimum-obstruction reduction; four exact local Lean lemmas pass. Independent graph-proof review pending. This removes a whole family of genuine/genuine odd bonds, not all odd bonds and not the original problem.

## Statement and conventions

Let Q be a normalized signed physical graph of odd degree at every vertex, with connected simple bipartite genuine graph J, fixed genuine coloring c, and passive edges forming a matching. Private loop type at w is encoded by two bits F_w,N_w: when F=0 the allowed shift is 2N; when F=1 the allowed shifts are 1,3 (including mixed type). A signed edge of sign s has endpoint bits differing by s. Residue is R_w=floor(d_w/2)+sum incidence bits+L_w mod 4; only genuine edges require unequal residues. The compatibility equations are

    C+S+N=0,   E+C+S+F+n/2=1 (mod 2).

Here C is the sum of genuine colors, S the sum of physical signs, and F,N the corresponding loop-type sums. Equivalently the second charge is sum floor(d_w/2)+C+S+F=1. Use A148 passive-trail normalization and the global minimum-order compatible counterexample convention of A133/A85, so a solution of a smaller compatible signed graph with connected simple genuine graph, followed by normalization if needed, contradicts minimality.

**Theorem.** A globally minimum normalized odd counterexample whose physical graph is bridgeless has no two-edge cut with a shore of exactly two vertices. No upper bound on the other shore, no treewidth hypothesis, and no pinned-factor theorem are needed.

## Shape and charges

Write A={a,b}, B=V\A. Since Q is bridgeless and odd, every degree is at least three. The two vertices can have at most two internal physical edges (one genuine and one passive). Their degree sum is 2e(A)+2<=6, so both have degree three, both internal edges exist, and exactly one cut incidence is at each. Their passive slots are occupied, so the two cut edges au,bv are genuine. The genuine coloring of a,b is opposite, and therefore u,v are distinct and have opposite colors. Let delta be the sign of the internal passive edge. Q[B] is connected: otherwise each component needs at least two cut edges by bridgelessness, impossible. Each component of J[B] must touch one of u,v, so there are at most two. The order of B is even.

For X=A,B put

    alpha_X = sum_X c + sum_internal_signs + sum_X N
    beta_X  = sum_X floor(d_w/2) + sum_X c + sum_internal_signs + sum_X F.

The cuts are genuine, so alpha_A=alpha_B and beta_A+beta_B=1 modulo two. In particular alpha_A=1+delta+N_a+N_b and beta_A=1+delta+F_a+F_b. A uniform proper low orientation c+eta on either even-order shore is realizable with boundary xor beta_X, by connected physical signed parity completion. This statement concerns low bits only, not arbitrary high residues.

## Exact local doubled-pair response

Let x,y be the fixed boundary bits, q the internal genuine bit, p the passive bit at a, and p xor delta its bit at b. The internal residues are

    r_a=1+x+q+p+L_a,   r_b=1+y+q+(p xor delta)+L_b  (mod 4).

For arbitrary external residues U=R_u,V=R_v, a lift is a choice of q,p,L_a,L_b with r_a!=r_b, r_a!=U, r_b!=V. The following three exact statements hold for all four loop types at both vertices, both signs, all boundary bits and residues:

1. If alpha_A=beta_A and x xor y=beta_A, a lift exists unless delta=1, F_a=F_b=0, and U=V simultaneously.
2. If alpha_A!=beta_A and x xor y!=beta_A, a lift exists when U,V have opposite lows, provided in the case delta=1 and F_a=F_b=0 that floor(U/2)=N_a.
3. If x xor y=beta_A and a desired low at a equals (1+x+F_a) mod 2, both possible highs at a can be attained with the other internal low opposite.

These small finite lemmas are proved by kernel decision in [OddDoubleCut140.lean](../sims/OddDoubleCut140.lean), declarations baseline_lift, wrong_sign_lift, flexible_first; the existential includes all legal loop choices and all three comparisons. They are not empirical tests or an assumed antichain. For illustration, in the rigid negative wrong-sign case, N_a!=N_b, x xor y=1; choose p=1-x. Then r_a=2+q+2N_a and r_b=q+2N_a. High(U)=N_a ensures the first comparison, and one of the two q values avoids V. Statement 3 is the freedom from q=p=0 or q=p=1, changing the first residue by two without changing either low.

## Case 1: the genuine exterior has two odd components

Fix a proper global orientation c+eta, reverse the lows on the genuine component of B containing u, and leave all other prescribed lows unchanged. Its odd order repairs the global parity deficit. The only possible genuine defect is au. Let lambda=c_a+eta. Choose x so lambda=(1+x+F_a) mod 2 and y=x xor beta_A. The prescribed exterior parities now have exactly this boundary xor by the total compatibility equation. Complete on connected Q[B] by a spanning tree with these fixed cut bits; shifts at B vertices can be any legal shifts of the required parity. Use local statement 3 to choose r_a of the desired low and high different from the fixed R_u. The internal pair and bv have opposite prescribed lows; all other comparisons were already proper. This directly solves the instance.

Henceforth J[B] is connected or has two even components.

## Case 2: alpha_A=beta_A (compatible smaller closure)

Close B by a virtual pair joining u,v of sign sigma=alpha_B=beta_A. This retains all original physical degrees at B, and makes both charges correct: alpha_B+sigma=0, beta_B+sigma=1. We need a connected simple genuine graph for minimality.

* If sigma=0 and uv is not already genuine, declare the new pair genuine (u,v have opposite colors); this connects both exterior genuine components if there are two. If uv already exists, retain it as genuine and add the virtual pair as passive.
* If sigma=1 and J[B] is connected, add the pair as passive.
* If sigma=1 and J[B] has two even components, first add the pair as passive. Gauge one entire genuine component: complement every physical incidence bit at vertices in that component and replace each private shift L by -L mod 4. For odd degree this sends R to 1-R mod 4, preserving all internal genuine inequalities and the available loop types. Every physical pair across the gauged cut changes sign; their number is even by the odd degree condition and even component order. Thus the total sign charge is unchanged. No old genuine comparison crosses the gauged cut, and the virtual edge now has sign zero; promote it to genuine. Its endpoints have opposite inherited colors, so the smaller genuine graph is connected, simple and bipartite.

In all cases use passive-trail normalization where necessary (its exact lift preserves the old incidences/residues as required), and minimality supplies a solution on B. In the gauged case undo the gauge; the bit pair on the virtual edge now has xor sigma again. Delete the virtual edge and restore the two genuine cut edges with those bits x,y. All B residues are unchanged.

Apply local statement 1. Its sole excluded case is delta=1, both endpoints rigid and U=V. Here alpha_A=beta_A forces N_a=N_b, and beta_A=0, hence sigma=0; the closure has a genuine uv comparison, either existing or newly promoted, guaranteeing U!=V. Thus the local lift always exists, contradicting minimality.

## Case 3: alpha_A!=beta_A (direct exterior parity completion)

Choose uniform proper lows c+eta on B and boundary bits x,y of xor beta_B=1+beta_A. Every such pair is feasible on connected Q[B] by parity completion. Since u,v have opposite colors, U,V have opposite lows. Local statement 2 applies except that when delta=1 and both a,b rigid it requires High(U)=N_a.

In this exceptional case choose x opposite the prescribed low at u, then y=x xor beta_B. If u has a flexible loop, select its high as desired after parity completion. Otherwise it is rigid. We show that its high can be toggled while all prescribed B lows and the two boundary bits stay fixed. Components of Q[B]-u attach to u by positive numbers k_i of physical edges; any k_i=1 component must contain v, else its lone attachment is a bridge of Q. Thus at most one k_i equals one. Their sum is d_u-1, a positive even integer. For each component fix the parity of the number of red bits on its attachments at u, as determined by its vertex parity sum, internal signs, boundary signs and (if applicable) the fixed y. Every count in [0,k_i] of that parity is attainable independently, by signed parity completion on that connected component. The aggregate prescribed red parity at u is automatically correct by the global B parity equation.

If some k_i>=3, its permitted counts include two differing by two. Otherwise each k_i is 1 or 2, and the even total and at most one singleton imply every k_i=2. Unless some prescribed attachment parity is even, the internal red count at u is exactly (d_u-1)/2. In that case the rigid residue at u is congruent modulo two to x, contradicting our choice of x opposite its prescribed low. Therefore one permitted count can change by two. This toggles the high at u and keeps every B low, hence every internal genuine comparison, correct; R_v may change high, which is harmless. Choose High(U)=N_a and use local statement 2. This gives a full lift, again a contradiction.

All cases are exhausted. The theorem leaves larger odd two-edge shores and bridges unresolved. The odd high-connectivity theorem of A85, and the new even nontrivial minimum-shore theorem, are distinct results; this proof does not silently assume either as an odd two-edge gluing lemma.

## Reproduction and dependencies

- Lean 4.36.0-rc2: `lean --trust=0 --error=hasSorry -DwarningAsError=true sims/OddDoubleCut140.lean` from the problem directory; four declarations passed locally, using only standard kernel decision/logic axioms. The graph descent is the prose proof above, not fully Lean-formalized.
- Normalized signed model and minimum-order convention: [A85](normalized-high-cut-agent85.md), [A133](local-relay-descent-agent133.md), A148 passive-trail lift as cited there.
- No new original-problem-count claim. Independent review requested.

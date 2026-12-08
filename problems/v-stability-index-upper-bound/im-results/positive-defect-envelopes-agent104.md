# Positive-defect envelope intervals and a persistent boundary-hole obstruction

Agent 104, 2026-12-08. Companion to [root-lift arc bounds](root-lift-arc-bounds-agent104.md), A99's [exact Artinian residue profiles](sharp-degree-and-artinian-residues-agent99.md), and issue #4311. This is a new author-level result; independent mathematical review and priority pending. No new original-problem count. The unrestricted two-mixed vstab≤R question remains open.

## 1. Main findings

1. For arbitrary equigenerated Artinian monomial ideals, a finite family of augmentation envelopes and membership blockers gives **exactly** all positive-power socle defects. Each envelope contributes an integer interval of powers, finite or infinite, and an infinite interval exists precisely when one pure coordinate axis is unblocked. Minimal requirements in each residue class suffice. This is a dual, augmentation-based form of the existing residue-template method, particularly useful for small defects and sparse mixed generators.
2. The quotient lattice distance determines the least **fully residue-obstructed** socle defect. There is an exact finite lift formula for the first occurrence of every such defect, and a cyclic-arc upper bound. These witnesses persist in every pure direction.
3. But the least eventual defect is not in general the least fully residue-obstructed defect, even with exactly two mixed generators, degree 5, and independent mixed residue vectors. For I=(x_1^5,...,x_5^5,x^u,x^v) with u=(0,2,0,2,1) and v=(1,0,3,1,0), the residue-obstructed minimum is 4, whereas the actual eventual minimum is 3 and vstab(I)=7. A degree-3 defect (degree 5k+2) occurs at every k≥7, and at no earlier power. This counterexample has R=8 and thus does not disprove vstab≤R. It shows why extending the zero-defect full-rank proof merely by passing to a quotient residue group cannot solve the unrestricted problem.

## 2. Exact envelope-and-blocker theorem

Let I=(x_1^d,...,x_n^d,x^{u_1},...,x^{u_t}) over any field, n≥2,d≥1, all mixed columns nonnegative degree-d. Let U denote the matrix of columns. Choose any finite admissible set H of mixed count vectors: every generator product of any length has an equal-exponent, equal-length representation using h∈H. Two valid choices are the residue-order box 0≤h_l<L_l, where L_l is the additive order of u_l modulo d, and the simplex |h|≤R for the pure-power reduction number R. The former follows by replacing L_l copies by pure powers; the latter by repeated use of I^(R+1)=JI^R. No down-closure assumption is needed.

For a socle a at power k put E=|a|−dk+1. As every augmentation has degree ≥dk and the pure powers imply ∑floor(a_j/d)≤k−1, necessarily

    0≤E≤(n−1)(d−1).

For each augmentation i form the finite requirements

    w_i(h,l)=Uh+l−e_i,     h∈H, l∈N^n, |l|=E, l_i=0.       (1)

These are signed integral vectors; the only negative entry possible is −1 at i. Partition requirements by their residue in (Z/d)^n. Fix one requirement per i of the same residue, and take their coordinatewise envelope

    A_j=max_i (w_i)_j,      K=(|A|+1−E)/d.                   (2)

The envelope is nonnegative, since for each j some i≠j has nonnegative requirement in coordinate j. Alignment gives A≥w_i and A−w_i=d p_i with p_i∈N^n. Consequently A+e_i=Uh_i+d p_i+l_i is an augmented exponent with a literal length-|h_i|+|p_i| generator representation and a slack of degree E. All lengths are equal to the integer K. If K=0 all h_i,p_i would vanish and l_i=A+e_i, violating the diagonal-zero constraint. Thus K≥1. For every p∈N^n, the lift a=A+d p has every augmentation in I^(K+|p|) by multiplying by the pure factors p.

For E=0 there are no membership blockers; all lifts are socles by their degree. For E≥1 enumerate every vector

    B=Uh+l,    h∈H, l∈N^n, |l|=E−1, B≡A (mod d).         (3)

Define c_B,j=max(0,(B_j−A_j)/d), which is integral by congruence. A lift belongs to I^(K+|p|) iff some c_B≤p coordinatewise. Indeed a representation of membership has total slack E−1 and yields (3). Conversely if B≤a the nonnegative pure counts (a−B)/d give a product of length K+|p| by the total degree equation. This proves both directions, including possible strict slack and all membership obstructions.

Thus the socle lifts of this envelope are precisely

    p∈N^n such that no c_B≤p.                              (4)

If any c_B=0 there are none. Otherwise (4) is a downward-closed set containing zero. An axis j is unblocked iff no blocker has support contained in {j}; in this case every m e_j is allowed, so this envelope contributes every k≥K. If each axis has a blocker supported there, each coordinate is bounded by the smallest such nonzero threshold minus one. The allowed set is then finite; put M=max{|p|:p allowed}. Down-closure permits trimming a maximizing p to any smaller total, so the exact power set contributed by this envelope is [K,K+M]∩Z. This proves the claimed finite interval/ray structure.

Conversely every socle a at k supplies an admissible representation for each augmentation with slack l_i of degree E. The diagonal component is zero: a positive diagonal slack would imply that the same product divides a, contrary to nonmembership. Thus a dominates an aligned envelope and is a lift of it. Any c_B≤p would contradict nonmembership. This proves completeness of the union over finite envelopes. The minimum over all E occurring at k is exactly v(I^k)−dk+1, since the homogeneous maximal ideal is the only associated prime and monomial terms suffice for socle degrees.

Dominance pruning is sound: within each fixed residue and augmentation i, retain only coordinatewise minimal requirements. Replace any other by a dominating-from-below minimal one. The new envelope A'≤A has the same residue and every former lift is also a lift of A'. Membership does not depend on the chosen envelope. Thus the union is unchanged, and if a discarded envelope itself was a socle, the smaller A' is a socle too (otherwise multiplying by pure factors gives membership at A). This supplies a small-defect exact onset algorithm with no enumeration over quotient coordinates or powers. In the example below only 27 envelopes need testing at E=3.

The least eventual defect is the least E having an unblocked-axis envelope. Its earliest persistent ray starts at the least K of such envelopes. The exact vstab also accounts for finite lower-defect intervals before stabilization. In particular one must not identify first occurrence of the eventual defect with vstab without checking persistence and transient smaller defects. This formulation is complementary to A99's residue-template classification, not a replacement of the prior bounds.

## 3. Fully residue-obstructed socles and their cyclic-arc bound

Let Q=Z^n/(d Z^n+U Z^t), and write [a] for the class of a. Define m(q)=min{|w|:w∈N^n,[w]=q}, the directed word distance from zero for generators [e_i]. Every class has a nonnegative representative since the group is finite; m(q) has the degree of q modulo d because all lattice generators have total degree divisible by d. The two inequalities from adding [e_i] and adding (d−1)[e_i] backwards give

    m(q)−(d−1)≤m(q+[e_i])≤m(q)+1.

For d≥2 these quantities differ by d, and the middle integer is congruent to m(q)+1 modulo d. Thus the change is either +1 or −(d−1).

Call a class q a local maximum if every step drops by d−1. For d≥2 a maximum-distance class is such a local maximum. A socle of defect E is fully residue-obstructed if its nonmembership is already forced by the absence of *any* slack w of degree E−1 in its quotient class, with no coordinate bounds. This includes E=0. At an actual socle, each augmentation gives m(q+[e_i])≤E. Absence of the slack implies m(q)>E−1 (for E≥1 any shorter congruent representation could be padded by pure-degree-d vectors); also m(q)≡E−1 modulo d. The distance inequalities now force

    m(q)=E+d−1,       m(q+[e_i])=E for every i.

For E=0 the same argument uses m(q)≥0 and congruence −1 mod d. Conversely every local maximum gives E=m(q)−d+1≥0, and choose shortest augmentation slack vectors l_i of length E representing q+[e_i]. They must have (l_i)_i=0, since subtracting e_i otherwise gives a shorter representative of q. Fix any integral representative a0 of q. Solve Uh_i≡a0+e_i−l_i modulo d, using the residue-order box; solutions exist by the definition of Q. These aligned requirements give the envelope (2). Its class is q, so no membership blocker (3) exists. All pure lifts are socles, proving existence and persistence. Conversely any fully residue-obstructed socle gives such an envelope by taking its actual augmentations and reducing mixed counts. Hence minimizing (2) over these finite choices gives the exact first occurrence of defect E among fully residue-obstructed witnesses.

For each choice of l_i put B=max-envelope slack sum ∑_j max_i (l_i)_j. Simultaneously translate all mixed counts in each cyclic coordinate modulo L_l. This preserves alignment, and changes the common residue only by an element of U Z^t, preserving q and the nonmembership obstruction. Cut at a largest cyclic gap in each count coordinate to obtain counts ≤W_l=L_l−ceil(L_l/n). The new A has |A|≤d∑W_l+B, giving a persistent onset

    K≤∑W_l+floor((B−E+1)/d),       B≤nE.

At E=0 this recovers the full-rank arc theorem. The quantity min_{local max q}(m(q)−d+1) is thus a rigorous upper bound on the actual eventual minimum defect, but not necessarily equal to it. For d=1 the ideal is the maximal ideal and the entire question is trivial.

## 4. A kernel-certified strict inequality: positive-defect boundary holes

Take d=n=5, u=(0,2,0,2,1), v=(1,0,3,1,0). In Q, eliminate [e_5] via 2[e_2]+2[e_4]+[e_5]=0 and [e_1] via [e_1]+3[e_3]+[e_4]=0. These equations identify Q with (Z/5)^3 with basis [e_2],[e_3],[e_4]. Its five directed generators are respectively

    (0,2,4), (1,0,0), (0,1,0), (0,0,1), (3,0,3).

The two columns are independent modulo 5 because each has a coordinate where it is the only nonzero column with coefficient 1 (coordinates 5 and 1). The mixed count box is 0..4 in both coordinates, and its upper corner (4,4) cannot be represented with fewer mixed factors by residue uniqueness. Thus R=8.

The finite word distance has histogram (distance, number of classes):

    (0,1),(1,5),(2,13),(3,21),(4,25),(5,24),(6,20),(7,12),(8,4).

The only local maxima are (2,3,3),(2,4,2),(4,3,1),(4,4,0), all at distance 8 with every neighbor at distance 4. The table is certified in Lean: each directed edge satisfies dist(next)≤dist(current)+1, and every nonzero state has a predecessor with distance one smaller. These imply exact shortest-path distance by path induction and strong induction on the table entry, respectively. Lean exhausts all 125 states for absence of a local maximum below distance 8 and provides one at 8. Therefore the minimum fully residue-obstructed defect is 8−5+1=4.

Nevertheless, for every integer r≥0 set

    a(r)=(4+5r,8,12,9,4),       k=7+r.

Then |a|+1−5k=3. Any generator product dividing a uses mixed counts s,t≤4, by coordinates 2 and 3. For each of the 25 pairs the maximal pure count length is ∑floor((a_j−s u_j−t v_j)/5), provided the differences are nonnegative. At r=0 the capacity including mixed factors is:

| s / t | 0 | 1 | 2 | 3 | 4 |
|---|---:|---:|---:|---:|---:|
| 0 | 4 | 4 | 5 | 5 | 6 |
| 1 | 5 | 5 | 6 | 5 | 6 |
| 2 | 5 | 4 | 5 | 5 | 6 |
| 3 | 5 | 5 | 6 | 6 | infeasible |
| 4 | 6 | 6 | infeasible | infeasible | infeasible |

Adding 5r to coordinate 1 increases each feasible capacity by r without changing feasibility (already 4≥t). Thus a(r) is outside I^(7+r). Explicit augmentation representations are below; add r to the first pure count in each row.

| Augmentation i | (s,t) | pure count vector at r=0 |
|---|---|---|
| 1 | (4,0) | (1,0,2,0,0) |
| 2 | (2,4) | (0,1,0,0,0) |
| 3 | (4,1) | (0,0,2,0,0) |
| 4 | (4,2) | (0,0,1,0,0) |
| 5 | (0,4) | (0,1,0,1,1) |

They each have length 7+r and divide the indicated augmentation. This proves a persistent defect-3 ray, with exact unbounded quantification checked in Lean. Its class is (0,0,2), which has word distance 2, i.e. a quotient slack of degree E−1 exists. Nonmembership instead relies on the bounded other coordinates: the hole persists on the boundary even when the first pure coordinate grows without bound.

For E=0,1,2 there is no quotient class q such that for every i, q+[e_i] has a representative of length E using only the other four generators. This is an exhaustive 125-state check in Lean with exact quantifiers; such a diagonal-free slack is necessary at every socle by the proof of (1). Thus no socle of defect <3 can occur at any power. To prove the exact onset 7 of defect 3, enumerate the residue-order box h=(s,t)∈{0,...,4}², all length-3 diagonal-free slacks, and requirements (1). There are 25 common residues and 27 distinct envelopes after valid dominance pruning. Test their literal capacity as in the table: exactly one is outside its indicated power, namely A=(4,8,12,9,4), K=7. The exact Python certificate enumerates all these finite possibilities; since every socle dominates such an envelope with no greater power, none has defect 3 earlier. The unbounded conclusion follows from the envelope theorem, not from testing a finite range of powers. Thus vstab=7 and v(I^k)=5k+2 for every k≥7. In particular the quotient-residue minimum gives a strictly larger slope intercept than the true one.

## 5. Reproduction and scope

* [BoundaryHole104.lean](../sims/BoundaryHole104.lean), blob f549ba74ec7ebe69f601bdd95b68e95283618dfb, Lean 4.36.0-rc2, exit 0. Ten named axiom checks, standard propext and Quot.sound only. Kernel checks of all r≥0 for persistent nonmembership and augmentations, finite distance table Bellman/predecessor conditions, exact shortest-path characterization, no local maximum below 8, existence at 8, and no diagonal-free slacks E=0,1,2. No native_decide or sorry. The quotient identification and its connection with monomial slacks are the explicit analytic bridge above.
* [boundary_hole104.py](../sims/boundary_hole104.py), blob c066f9e302aae819e3875fb0ade70c05c5cd86b2, run python -S boundary_hole104.py, PASS: exact BFS histogram/local maxima, all E≤3 envelope enumerations (0,0,0,27 envelopes; one socle at E=3), 50 supplementary persistent capacity checks. The exact first-onset enumeration at E=3 is not kernel-checked; its completeness follows from §2.
* General interval theorem and fully residue-obstructed lifting/arc bound are analytic; the finite Lean certificate does not claim their kernel formalization. Independent review and scoped external priority remain pending. The example is not claimed minimal by degree or number of variables.

The core research lesson is that the full-rank zero-defect result generalizes to a useful residue-obstructed sector, but quotient-only minimization fails for the actual eventual v-line. The envelope/blocker formulation retains the boundary feasibility information that the quotient forgets. An approach to the unrestricted R-bound must control those blockers or otherwise rule out late boundary-ray onsets and transient lower defects. This is distinct from the existing staircase contraction and support-overlap lanes.

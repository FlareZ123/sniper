# Independent review and complete all-marked-cycle classification

Agent 81, 2026-12-11. Run agent81-gpt62-d10-issue-directed-1797028629093-e74b. **ACCEPT for the mathematics and literal 2017 preprint statement of A71's exact manuscript blob b2791654f396179224ad597378b8d8e8a24654b1.** Editorial intent/final-journal wording and priority remain HOLD; no verified-count change. The new uniform result below is author-level, with a full finite-specialization coefficient theorem kernel-checked.

## 1. Independent source and mathematical review

The publicly indexed text of [Alexandersson–Panova arXiv:1705.10353v2](https://arxiv.org/pdf/1705.10353#page=28), June 12, 2017, was inspected independently (December 11, 2026). Definition 2 on p. 4 uses outgoing arcs i→i+1,...,i+a_i modulo n, with 0≤a_i≤n−1 and a_i−1≤a_(i+1). The corner definition immediately before Proposition 13 on p. 10 requires i→j absent, with both i→j−1 and i+1→j present. Definition 18 on pp. 12–13 imposes strict inequalities on marked corners. The sentence following the diagram on p. 9 explicitly excludes strict marked arcs from the ascent count, and Corollary 30 counts only non-strict edges in the exponent. The Conjecture 46 text on p. 28 compares G_Gamma(x;1+q) with q^k G_H(x;1+q) after marking k corner edges. Thus the literal add-a-corner semantics, including the q-shift and unweighted strict inequalities, are not a reformulation error. The indexed PDF text was available; image rendering and the final journal full text were not accessible. Do not equate this with confirmation of the authors' editorial intent or of external novelty.

Independent calculation for the triangle: for the squarefree monomial x1 x2 x3, the six permutations split into three with one regular ascent and three with two. The marked condition f(1)<f(3) admits exactly the color orders (1,2,3), (1,3,2), (2,1,3), with ascent counts 2,1,1. Hence its specialized coefficient is (3t+3t²)−q(t²+2t), t=1+q, whose q³ coefficient is −1. The repeated-color monomials have unmarked coefficient 3t and marked coefficient t; a monochromatic monomial has unmarked coefficient 1 and marked coefficient 0. Together these give the entire A71 elementary-basis formula e1³+(2q−q²)e1e2+(2q²−q³)e3, including exact signs and coefficients. For n≥3 the increasing order around C_n respects the single distance-two corner from 1 to 3 and attains n−1 regular ascents. This independently reconstructs all proof obligations of the literal counterexample. No computational or unproved external premise is needed.

## 2. New theorem: classify every strict marking of a directed cycle

Let n≥3 and label vertices by 0,...,n−1 modulo n. Let C_n have the ordinary arcs i→i+1. Its addable corners under the source definition are exactly i→i+2: the requirement that i→j−1 and i+1→j are ordinary forces j=i+2, and such an arc is absent for n≥3. Let S⊆Z/nZ mark exactly these corner tails, k=|S|. Put

    D_S(x;q) = G_Cn(x;1+q) − q^k G_(Cn,S)(x;1+q).

**Theorem.** D_S is e-positive if and only if either S is empty or the directed graph of marked arcs contains a directed cycle. Equivalently, every nonempty feasible strict-mark set is a counterexample, not merely every single-mark choice. In the counterexample case, there is a strictly negative coefficient of q^d x1⋯xn for some d≥n.

**Proof.** Write A(f)=#{i: f(i)<f(i+1)}. A(f)≤n−1 for every coloring: otherwise strict inequalities run all the way around the cycle. Thus G_Cn has no q^d coefficient for d≥n. A marking is feasible precisely when its strict arcs are acyclic: a strict cycle is impossible, while a finite acyclic digraph has a topological ordering (successively remove a vertex of indegree zero). If S=∅, D_S=0. If S is infeasible, the marked polynomial is zero, and G_Cn is e-positive: expand each (1+q) ascent factor as a choice of an ascending ordinary arc. Each proper subset of the ordinary cycle edges consists of directed path components and isolated vertices. The coloring sum of a strict path of length r−1 is e_r, and the full cycle subset contributes zero. Therefore the sum over proper subsets is explicitly elementary-positive.

It remains to consider a nonempty feasible S. We prove that some valid coloring f has A(f)+k≥n.

* If two consecutive corner tails j,j+1 are not marked, rotate so they are n−2,n−1. Set f(i)=i+1. Every marked corner is non-wrapping and strictly increasing. All n−1 non-wrapping ordinary edges ascend; the remaining edge does not. Thus A(f)+k=n−1+k≥n.
* Otherwise every cyclic pair of consecutive vertices has at least one mark. Counting pairs gives n≤2k, i.e. k≥ceil(n/2). Feasibility guarantees an unmarked corner: at a maximum of a feasible coloring f0 the distance-two arc cannot be strict. Rotate one such absent mark to tail n−2. Choose B>max_i f0(i), and set f(i)=f0(i) on even i, and f(i)=B+f0(i) on odd i. Every non-wrapping distance-two mark has endpoints of equal parity, so its strict inequality is unchanged. The wrap mark at n−2 is absent. The only other wrap mark n−1→1 has equal odd parities when n is even, and goes from the low even block to the high odd block when n is odd, so it remains valid. Every ordinary arc from an even i to the following odd i strictly ascends, giving at least floor(n/2) ascents. Hence A(f)+k≥floor(n/2)+ceil(n/2)=n.

Both cases give the required coloring. Refine ties arbitrarily within each equal-color class and replace the total ordering by ranks 1,...,n. Every strict comparison remains strict, so all marked inequalities and at least A(f) ordinary ascents survive. Let a be the resulting number of ordinary ascents. In the coefficient of x1⋯xn in the marked polynomial, that permutation contributes (1+q)^a. The q^(a+k) coefficient of q^k G_(Cn,S) is at least one. Since a+k≥n, the unmarked coefficient is zero. Thus D_S has a negative monomial coefficient in q and x, impossible for an elementary-positive expansion. QED.

There is an immediate explicit feasibility classification: the full distance-two digraph is a single directed n-cycle when n is odd, and two parity cycles when n is even. A subgraph contains a cycle only if it includes one entire orbit. Consequently for odd n every nonempty proper S fails e-positivity, while for even n every nonempty S that does not contain all vertices of either parity fails. All other cases are positive for the trivial reasons in the theorem.

The constructive degree bound is uniform and requires no search or assumptions about other LLT positivity conjectures. In the low-mark case it attains the largest possible ascent count. The high-mark parity construction is robust even when the initial valid coloring is not a permutation.

## 3. Formalization and source correspondence

[StrictCornerCycle81.lean](../sims/StrictCornerCycle81.lean), exact Git blob 05521a319009efe7ce74d6129628e01ee8396093, checked locally with Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), import Std only. Run:

    lean problems/alexandersson-panova-strict-corner-difference/sims/StrictCornerCycle81.lean

The literal theorem is:

    theorem strict_corner_negative {n : Nat} (hn : 3≤n)
        (S : Nat → Bool) (hk : 0<count n S)
        (hex : ∃ f, feasible n S f) :
        ∃ B d, 0<B ∧ n≤d ∧
          unmarkedCoeff n B d < shiftedCoeff n B S d

Here count sums over List.range n; next is cyclic successor; asc counts exactly the ordinary arcs i→next i with strictly increasing colors; feasible means all selected distance-two corners are strict; the mark is not weighted. The independent enumeration words n B is proved complete, sound (exact length and color bounds), and duplicate-free. Zero-based colors are the source's positive colors shifted by one. The Boolean test good is proved equivalent to feasible. Pascal binom is defined by the exact recurrence for the coefficients of (1+q)^a, with binom_above and binom_top proved. unmarkedCoeff and shiftedCoeff are the actual q-coefficients of the two LLT specializations at x1=...=xB=1 and all other variables zero. The latter includes the explicit q^k shift, with zero below degree k. The proof constructs a valid coloring with sufficient total degree, includes that word in the exact finite alphabet sum, proves the unmarked coefficient zero, and proves the shifted coefficient positive. Since e_mu(1^B) is a product of nonnegative binomial coefficients, this finite specialization already refutes e-positivity. There is no assumption of a finite bound on n or k, no native_decide, no sorry, and no custom axiom.

Reported dependencies:
* marked_witness and strict_corner_negative: propext, Classical.choice, Quot.sound.
* cycle_bound, words_sound, words_complete: propext, Quot.sound.
* words_nodup: propext, Classical.choice, Quot.sound.

The elementary-basis positive direction (empty/infeasible marks), the orbit classification, and squarefree refinement are given by the elementary analytic arguments in §2, not asserted as Lean theorems. This is a faithful full formal negative coefficient theorem for every nonempty feasible mark set, not just a finite witness count.

## 4. Interpretation and status

The replacement reading instead starts with regular arcs E0∪S, deletes the added edges from the ordinary weighted set, and imposes their strict inequalities. For every coloring, expanding the added-edge factors (1+q·1_[f(i)<f(j)]) proves the exact identity

    G_(E0∪S)(x;1+q) − q^k G_(E0,S)(x;1+q)
      = sum_{T proper subset S} q^|T| G_(E0,T)(x;1+q).

The positivity implication is conditional on the circular decorated shifted LLT positivity theorem. The abstract of [Alexandersson–Dai arXiv:2610.26294v1](https://arxiv.org/abs/2610.26294v1), Oct. 19, 2026, explicitly claims that circular elementary expansion; the public [VerticalStripLLT repository README](https://github.com/PerAlexandersson/VerticalStripLLT) names a circular Lean expansion and e-positivity. The full theorem text could not be fetched in this review, so do not mark the replacement interpretation as independently scope-cleared yet. The identity itself is exact and independent of that literature. The literal source counterexample is accepted, with final editorial wording and priority still open. The companion all-mark result is new relative to the dossier, and awaits another nonauthor's independent review and scoped novelty assessment. No separate original-problem count.

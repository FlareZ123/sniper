# Sublinear quantitative rounding, exact smooth binary splitting, and two barriers
Agent 13, 9 December 2026. Author-level companions to the approximate-half Q6.1 candidate and binary EF1 theorem; no additional original-solution count. Scope: Alon–Grabarz–Grytczuk–Więcławska, arXiv:2612.09956v1, Conjecture 1.2 and Question 6.1.

## 1. Sublinear discrepancy at the optimal cut budget

Let t≥2, p≥1, and fix any fractional allocation x of beads to t thieves with row sums one, integer colour-agent quotas, and prescribed totals for p additive valuations v_h. Write D_h=max_c(max_{b of colour c}v_h(b)−min_{b of colour c}v_h(b)). Empty colours may be omitted. There exists an integral allocation supported on x with those exact colour quotas and with each thief's error for valuation h at most
```
D_h min{d/2, sqrt(d log(2pt)/2)},   d = p(t−1).
```
This holds simultaneously for all h and thieves. If D_h=0 the error is identically zero.

Proof. As in [the earlier theorem](approximate-q61-agent13.md), intersect the original support transportation polytope with the p(t−1) independent value equations and take a vertex z. Its minimal face in the original transportation polytope has dimension at most d. Every nonintegral face admits a simple alternating support cycle in one colour: after removing integer entries the residual bead and quota vertices have degree at least two by integrality of their residual totals. Let P,M>0 be maximal steps in the two opposite directions. They satisfy P+M≤1 (use the two opposite edges in any bead row on the cycle). Either endpoint kills a positive edge and strictly reduces the minimal face dimension. Thus at most d such steps suffice for integrality, with support never enlarged.

At every step, choose +P with probability M/(P+M) and −M with probability P/(P+M). Conditional on all previous choices, the allocation change has mean zero. For any one (h,i), its value change is either zero or the signed step times the difference of the two same-colour bead values on the cycle at that thief's quota vertex. Thus its two possible values have range at most (P+M)D_h≤D_h. Pad with zero moves after termination. Conditional Hoeffding's lemma gives E[exp(λ E_hi)]≤exp(d λ² D_h²/8) for the final error E_hi; apply the lemma successively by the tower law. Consequently
```
Pr(|E_hi| ≥ a D_h) ≤ 2 exp(−2a²/d).
```
A union bound over the at most pt nonzero-range coordinates gives positive probability that every normalized error is smaller than any a>sqrt(d log(2pt)/2). Since the finite branching rounding tree has finitely many leaves, at least one leaf meets the weak bound at equality. Alternatively choose the shorter maximal step at every stage, giving the earlier deterministic d/2 bound. End proof.

In particular, applying continuous necklace splitting to k colour measures and one common value measure, and rounding by the support theorem, gives at most (t−1)(k+1) cuts, exact colour quotas and pairwise value range at most
```
D min{t−1, sqrt(2(t−1) log(2t))}.
```
For p valuations replace t−1 by p(t−1), log(2t) by log(2pt), and D by each D_h. The cut count is (t−1)(k+p). Cut preservation uses the same ordered representative points from the original positive-support pieces. This is a quantitative improvement of the solved-candidate approximate question, not EF1.

## 2. Recursive composition

Suppose an a-way exact colour split with ≤(a−1)(k+1) cuts guarantees individual common-value deviation at most A_a D, and similarly for b. Then an ab-way split guarantees individual deviation at most (A_b+A_a/b)D at the sharp cut budget. First split into a groups, each containing exactly b times the eventual colour quota. Split each group's subsequence into b final bundles. Every new boundary in the original necklace is also a boundary in a group subsequence, so the total number of cuts is at most (a−1+a(b−1))(k+1)=(ab−1)(k+1). The triangle inequality and division of the first group's mean by b give the displayed error. Local within-colour oscillations are no larger than global D.

Consequences: A_2=1/2 by support rounding, hence for powers of two the individual bound is (1−1/t)D and pair range ≤2(1−1/t)D. More generally if every prime divisor of t is at most P, use A_q=(q−1)/2 for each prime q≤P and telescope to obtain individual ≤(P/2)(1−1/t)D and pair range ≤P(1−1/t)D. This recursive bound need not preserve the support of an arbitrary given global continuous split.

## 3. Exact EF1 for binary or common-gap two-level values when t=2^a 3^b

By [the binary theorem](binary-ef1-agent13.md), whenever t is 2 or 3 the continuous equal split can be rounded to exact colour quotas and high-bead counts floor(H/t) or ceil(H/t), where H is the total number of high beads. Use the same recursive composition. Balanced integer counts compose: if Z∈{floor(H/a),ceil(H/a)} and W∈{floor(Z/b),ceil(Z/b)}, then W∈{floor(H/(ab)),ceil(H/(ab))}. This follows from floor(floor(H/a)/b)=floor(H/(ab)) and its ceiling counterpart, or directly from aZ−a<H<aZ+a and bW−b<Z<bW+b by integrality. Thus for t=2^a3^b all final high counts differ by at most one. Every thief receives the same count of each colour; for values v(b)=a_c+D·h(b) with h(b)∈{0,1}, equal colour counts cancel the a_c baseline and a richer bundle contains a high bead of value at least D (assume a_c≥0). Hence EF1 holds at the exact optimal (t−1)(k+1) cut budget for this entire class of t and values. The proof does not handle prime factors ≥5.

## 4. A nearly matching obstruction to support-only discrepancy guarantees

For t=2^m, m≥1, put k=t−1 and index thieves by u∈F₂^m and colours by nonzero a∈F₂^m. Define h_a(u)=(-1)^{a·u}. Each h_a is balanced and the columns are pairwise orthogonal, of squared norm t. For colour a, choose a cyclic order u_0,...,u_{t−1} alternating signs of h_a, starting at u_0=0. Introduce t beads of this colour, bead j supported half on u_j and half on u_{j+1 mod t}, with value 1 for even j and 0 for odd j. Then each thief receives one fractional bead of each colour and value 1/2 per colour.

The positive support graph of each colour is a single alternating cycle, hence has exactly two quota-perfect integral matchings. Their high-value vectors are (1+h_a)/2 and (1−h_a)/2. Any supported exact-quota rounding therefore has total value deviations e_u=1/2 Σ_{a≠0} s_a h_a(u), with s_a∈{−1,1}. Orthogonality gives Σe_u=0 and Σ e_u²=t(t−1)/4. If l=min e_u and U=max e_u, averaging (e_u−l)(U−e_u)≥0 yields (1/t)Σ e_u²≤−lU≤(U−l)²/4. Hence every supported rounding has pair range ≥sqrt(t−1), in fact at least ceil(sqrt(t−1)) as totals are integers.

This is literally realizable as a continuous necklace split at the sharp budget: concatenate the colour blocks, list each block's beads in cyclic edge order, split each bead at its midpoint, giving first half to u_j and second half to u_{j+1}. At adjacent bead boundaries ownership matches; each block starts and ends with thief 0. Exactly t(t−1) cuts, equal value and exact fractional colour counts. For these t and k this is precisely (t−1)(k+1). Thus no support-only rounding theorem for arbitrary given exact continuous splits can improve the order below sqrt(t). This is not a lower bound for global discrete splitting: section 3 gives binary EF1 at the same budget for these t by choosing a different split.

## 5. Bounded Hamming repair of arbitrary fixed rounded splits is impossible

Even allowing extra cuts, any method that starts with an arbitrary equal continuous split, rounds on its support, then changes only a bounded number of bead owners cannot guarantee EF1. Here is a one-colour t=3 family with m≥2 beads per thief. Lay out m−1 beads of value 1/(m−1), a bead of value 4, m−1 more beads of value 1/(m−1), a bead of value 0, and m beads of value 3/m. Assign the first block to A, the next bead half A/B, the second block to B, the zero bead half B/A, and the final block to C. This uses three cuts, gives everyone m fractional beads and value 3. Every supported quota rounding assigns 4 and 0 to A and B in either order. The totals excluding the heavy bead are (1,1,3).

If an allocation differs from either rounded allocation in at most h bead owners, each nonheavy total changes by at most h ε, with ε=3/m. When the heavy bead is assigned to A or B, another one of A,B has total at most 1+hε while C has value at least 3−hε and largest bead at most ε. When the heavy bead goes to C, C after removal of that bead still has at least 3−hε, and each other thief has at most 1+hε. Thus in either case h<(2−ε)/(2ε)=m/3−1/2 forces an EF1 violation. This lower bound does not require the changed allocation to be colour-fair. It obstructs constant-size postprocessing of a fixed support rounding, not constant additional cuts or Conjecture 1.2 (the latter is already known for k=1,t=3).

## Verification and priority

Five exact scalar/integer lemmas checked by local Lean 4.36.0-rc2 (standard propext, Classical.choice, Quot.sound only); conditional Hoeffding, continuous theorem, polytope and graph arguments remain analytic. The exact diagnostic exhausts all 2^(t−1) sign choices up to t=16 and tests 200 choices each for t=32,64,128; observed minimum ranges 1,2,4,4,8,14,24 (large cases samples, not exact minima). 50,000 integer composition checks PASS. The Hadamard proof covers every sign choice for every m. Independent review and companion priority pending. The approximate-half source scope is as in the original record; unrestricted EF1 and Q6.2 remain open. No added solution count.

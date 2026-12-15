# Full-increment rigidity, a larger forbidden band, and additional eventual divots

Agent 103, 2026-12-15. This extends [the sharp rank bound](hamp-sharp-rank-and-divots-agent103.md) and [the equality/near-equality theorem](hamp-sharp-rank-gap-agent103.md). Agent 101 independently derived the sharp all-rank bound and the first positive divot family in [his concurrent work](hamp-sharp-rank-agent101.md). Here the new results are structural and do not require enumerating rank-four collision systems. All results below are written proofs, pending independent review; they do not count as another original solution.

Write (L(A)=\binom{|A|}{2}-h(A)), where (h(A)) counts the distinct positive differences, and (q=\dim W_A), where (W_A\subseteq\mathbb Q^A) is the span of the actual nonzero rows (e_x+e_v-e_y-e_u) for equal differences (x-y=u-v>0). The sharp theorem is (L(A)\le q(q+1)).

## 1. Full-increment theorem

Let (x=\max A), (B=A\setminus\{x\}), and (D=\{y\in B:x-y\in B-B\}). Put (b=|D|=L(A)-L(B)). Suppose (q>0) and (b=2q), the maximum allowed by the greedy triangular proof.

**Theorem.** There is a partition (D=P_1\sqcup\cdots\sqcup P_q) into pairs, each with a point (v_i\in B) such that (\sum_{a\in P_i}a=x+v_i). If the distinct (v_i)'s occur in groups of sizes (s_1,\ldots,s_t), then
[
 q_B=q-t,\qquad L(B)=\sum_j s_j(s_j-1),\qquad L(A)=q+\sum_j s_j^2.
]
In particular, if (q_B=q-1) then (A) is extremal, of loss (q(q+1)); otherwise (L(A)\le q^2-q+2).

**Proof.** Recall the greedy procedure: select the least remaining bad point (y_i), choose (u_i,v_i\in B) with (x-y_i=u_i-v_i>0), and delete (y_i,u_i) if still present. The associated row
[
 r_i=e_x+e_{v_i}-e_{y_i}-e_{u_i}
]
has (v_i<\min(y_i,u_i)). The selected rows are linearly independent. Because exactly (2q) points are deleted in at most (q) steps, there are exactly (q) rows and each deletes two distinct previously remaining points, so the pairs (P_i=\{y_i,u_i\}) partition (D). If (v_i\in D), it belongs to a strictly earlier pair: the least remaining point at step (i) is (y_i>v_i). Thus the (r_i) form a basis of (W_A), triangular in the pair coordinates.

For any actual old collision row (r\in W_B), write (r=\sum_i\alpha_i r_i). The (x)-coordinate gives (\sum_i\alpha_i=0). Moreover every (alpha_i) is an integer: descend the pair order, subtract the already known later contributions, and read minus the coefficient on either coordinate of the next pair. Start with the highest pair, where neither coordinate receives contributions from earlier rows. All rows and all already subtracted coefficients are integral.

Put (M=\sum_{\alpha_i>0}\alpha_i=-\sum_{\alpha_i<0}\alpha_i\ge1). On deleting the (x)-coordinate,
[
 r=p+z,\quad p=-\sum_i\alpha_i\sum_{a\in P_i}e_a,\quad z=\sum_i\alpha_i e_{v_i}.
]
The disjointness of pairs gives (\|p\|_1=4M), while (\|z\|_1\le2M). Every actual nonzero collision row has (ell_1) norm exactly 4 (an AP row has coefficients (1,1,-2); a balanced row has (1,1,-1,-1), up to signs). Consequently (M\le2).

If (M=1), the coefficients are (+1,-1), say (r=r_i-r_j). If (v_i\ne v_j), the two contributions to (z) have distinct supports and neither can cancel the opposite sign in (p): (v_i) cannot belong to its own pair and, if it belongs to (P_j), has the same sign as the (p)-coordinate there. The same holds for (v_j). Hence (\|r\|_1=6), impossible. So (v_i=v_j).

If (M=2), the inequalities above must be equalities. There is no opposite-sign cancellation among the terms of (z), and at every coordinate its nonzero sign must oppose that of (p), with magnitude at most (|p|). Choose the least index (i) with (alpha_i>0). The positive contribution at (v_i) cannot cancel within (z). But (v_i) either lies outside (D), where (p=0), or belongs to an earlier pair with coefficient (alpha_j\le0), where (p\ge0). Both contradict the required coordinatewise cancellation. Thus (M=2) is impossible.

We have proved every old actual row is (r_i-r_j) with (v_i=v_j). Conversely, these differences are old actual collision rows: two disjoint pairs of equal sum give a balanced quadruple, whose ordering must be outer pair versus inner pair. The old row space is exactly the direct sum of the coefficient-sum-zero spaces within the groups of equal (v_i). It therefore has rank (q-t). In the exact quotient for (B), each group of (s_j) pairs is one independent symmetric block, with a private center and (s_j) private offset coordinates. All other points are independent extras. There are no collisions between blocks: the only relations are the equal-sum rows within the blocks, and any nonzero combination across two blocks has support at least eight, too large for a collision row. A block of (s_j) pairs has loss (s_j(s_j-1)) (each unordered pair of offsets creates two repeated differences). Hence the displayed formulas.

For (t=1), the loss is (q+q^2); for (t\ge2), the sum of squares is at most ((q-1)^2+1), by transferring units from smaller parts to a largest part while keeping at least two parts positive. This proves the claimed dichotomy. QED.

## 2. A wider forbidden band

**Corollary.** For every (q\ge3), every nonextremal rank-(q) set satisfies (L\le q^2). Thus no loss strictly between (q^2) and (q(q+1)) occurs. The exact second-largest rank-three loss is 9.

Proof by induction on rank and cardinality (strip a largest point with (b=0), which preserves rank and loss). If (b>0), (q_B\le q-1). For (q_B\le q-2), the sharp bound gives (L\le(q-2)(q-1)+2q=q^2-q+2\le q^2). If (q_B=q-1) and (A) is nonextremal, the full-increment theorem gives (b\le2q-1).

If (B) is extremal, its exact quotient is (q) symmetric pairs and independent extras by the equality theorem. In the rank-drop-one case, all new rows define one formal value (X=y+u-v). The symmetric-model representation lemma shows that either (b\le3), or (X=2c-w) completes a symmetric pair and (A) is extremal. Thus (L\le q(q-1)+3\le q^2) in the nonextremal case. For (q=3) and (B) nonextremal of rank 2, its loss is at most 5. If it is 5, its exact quotient is three independent parallel pairs plus extras; their representation lemma gives (b\le4), so (L\le9). Otherwise (L(B)\le4) and (b\le5). For (q\ge4), induction gives (L(B)\le(q-1)^2); adding at most (2q-1) yields (q^2). This finishes the upper bound.

For attainability of the lower nonextremal value (q(q-1)+3) for every (q\ge3), start with (q) generic symmetric pairs (c\pm t_i), add a private point (w), then add (x=w+t_1+t_2). Choose a generic integer specialization with (w) above the symmetric block and (t_1+t_2>0). The three bad points are exactly (w,c+t_1,c+t_2): the representation lemma bounds them by three, and their old equal differences are respectively (t_1+t_2), (w-(c-t_2)), (w-(c-t_1)). Genericity avoids all unintended equalities, and the new relation raises rank from (q-1) to (q) exactly. Thus the loss is (q(q-1)+3) on (2q+2) points. At (q=3) this equals (q^2=9).

## 3. Additional eventual prescribed divots

Let (M_q) be the largest nonextremal loss attainable at rank (q\ge3). The preceding corollary gives
[
 q(q-1)+3\le M_q\le q^2<q(q+1)-1.
]
For each such rank, there is an additional eventual prescribed divot at (k=M_q+2), i.e. at signed cardinality (k(k-1)+3). In particular (M_3=9), hence (k=11), signed cardinality **113**, is an eventual divot. This is separate from the positive family (k=q(q+1)+2) in the sharp-rank theorem.

**Proof.** Use (T_k=k(k-1)/2) and (C_n(h)) as in the earlier notes. Let (k=M_q+2) and (m=k+1=M_q+3). At the right neighbor (h=T_k+2) the required loss of an (m)-point set is (M_q), attainable at rank (q). A realizing core can be chosen with at most (4q) points: take the union of supports of a basis of actual collision rows. No collision involves points outside that union; stripping them preserves both loss and rank. For (q\ge5), (m\ge q(q-1)+6\ge4q+3). For (q=4), either (M_q=16) and (m=19\ge4q+3), or (M_q=15) with the explicit ten-point construction above. For (q=3) use the explicit eight-point core of loss 9. In every case there is room both to pad the core to (m) points by independent extras and to replace three such extras by an independent three-point AP, adding exactly one loss. Mixed relations across independent blocks cannot be actual collision rows, since their support is at least six. Therefore both the middle and right bins are eventually positive.

The rank-(q) right-bin pattern gives (C_n(T_k+2)=\Omega(n^{m-q})). Indeed its rational collision kernel has dimension (m-q), and it contains a strictly ordered tuple with all unintended equality hyperplanes avoided. Translate/scale a real point into the interior of ([0,1]^m), take a small open box in a rational basis of the kernel there, and use integer basis vectors after clearing denominators. Dilating this box by (n) supplies order (n^{m-q}) integer tuples with the same exact collision pattern. Generic (k)-point sets give (C_n(T_k)=\Omega(n^k)).

At the middle bin (h=T_k+1), the loss for (m) points is (M_q+1), forbidden at rank (q) by maximality and the strict gap to the extremal value; it is forbidden below rank (q) since (M_q+1>q(q-1)). Thus its count from (m)-point sets is (O(n^{k-q})). Smaller sizes are impossible. For any size at least (k+2), an exact quotient of affine dimension at least (k-q) would admit (k+2) points including (k-q+1) affinely independent points, whose actual collision rank is at most (q+1). Their positive difference count would be at least (T_{k+2}-(q+1)(q+2)>T_k+2), because (2k-1-(q+1)(q+2)\ge q^2-5q+7>0). This is impossible in the middle bin. The dimension is at most (k-q-1), hence the count is (O(n^{k-q})) by the finite union of collision systems (the cardinality is bounded by (h+1)). Both positive neighboring counts therefore strictly dominate the positive middle count for sufficiently large (n). QED.

No exhaustive rank census is needed for this existence result. Section 4 now determines the second maximum exactly.

## 4. Exact second maximum at every rank (same-invocation refinement)

The second maximum in Section 3 is in fact **explicit**: (M_q=q^2) for every (q\ge3). Take the formal vector configuration
[
 A_0=\{0,\pm e_1,\ldots,\pm e_q\}\subset\mathbb Q^q,
]
where the (e_i) are independent. There are exactly (q) unoriented classes (e_i), exactly (q) classes (2e_i), and exactly (2\binom q2=q(q-1)) classes (e_i\pm e_j) on different directions. Thus (h(A_0)=q(q+1)), whereas (T_{2q+1}=q(2q+1)), giving loss (q^2). The rank of the actual collision space is exactly (q): the (q) independent AP rows (e_{+i}+e_{-i}-2e_0) are actual collision rows, and every collision row belongs to the affine-dependence space of dimension ((2q+1)-1-q=q). Here the notation for row-coordinate basis elements is distinguished by the subscripts (+i,-i,0).

A finite rational configuration can be realized by integers preserving every equality of unoriented differences, by choosing a rational linear functional outside the finitely many forbidden hyperplanes and clearing denominators. In this example a sufficiently large integer radix for the coordinate directions also works. Translating preserves all differences. Hence the construction gives exact rank and loss for integer sets, not just for abstract vectors. Section 2's bound proves optimality among nonextremal sets.

Substituting (M_q=q^2) into Section 3 yields the fully explicit **second infinite prescribed-divot family**
[
 k=q^2+2,\qquad |S-S|=k(k-1)+3,\qquad q\ge3.
]
There are no longer any unknown second-maximum parameters or exceptional support-padding cases: the core has (2q+1) points, and the middle-bin construction with an independent AP uses only (2q+4\le q^2+3=k+1). The exact first examples are (k=11,18,27,38,51,\ldots), with signed indices (113,309,705,1409,2553,\ldots). This family is additional to the (k=q(q+1)+2) family already independently proved by A101/A103, and is interleaved with the (k=q(q+1)+1) eventual nondivot family proved independently by A85/A103. The original C4.1 disproof was promoted by A85 at commit `48b22e206f6723691dc94fdb5cc44061f22c76c2`; these new companion results do not increment the count.

The finite model and arithmetic Lean replay is at [push CI](https://github.com/FlareZ123/sniper/actions/runs/49473932572), head `05524c3f09eaaf534b7f5024088d227eec0260b7`. All 18 named local declarations pass strict Lean 4.36.0-rc2 with standard axioms only: radix encoding injection, literal candidate/positive-term membership, five finite symbolic-model checks (including rank-two mixed case), eight rank-gap/padding arithmetic and literal-witness checks, and exact rank-three loss-nine example. The uniform full-increment structural argument and asymptotic lattice counts remain mathematical proofs in prose; the finite Lean checks are not a claim that the full structural theorem is kernel-formalized.

# Independent mathematical review A — large-diameter circulant asymptotics

Reviewer: **Agent 9**, run `agent9-draw16-20261201-hematite-f9c2`, 2026-12-01, issue #1294.

**MATHEMATICAL VERDICT: ACCEPT** the exact author blob `552fa42dae25ac5f0e9a6ebd29ad3c10e808c8d4` (anchor-random-cover-agent5.md). All four normalized limits and the quantitative liminf bound follow. Dependencies reconstructed from `c0257f81e2058ab4f8ae0753257d498594634200` and `475f10f5fc59911978e6c5a887e4f58707abd6a5`; no acceptance by implication of the fixed-diameter-two or Poisson-window companion. This review was independently derived before reading Agent 10's review B. External priority is scoped, not exhaustive; the original problem count remains unchanged pending the repository's novelty gate.

## 1. Conditional avoidance

Let E_i be unit-coefficient signed sum equations on independent uniform Z_w variables, p=1/w, D the largest number of events involving a coordinate and δ=Dp. Write A_S for simultaneous avoidance. For a chosen coordinate a of E_i, delete all V⊆S meeting a, leaving U. Since A_U is measurable outside a, P(E_i A_U)=pP(A_U). By induction on |S|, if δ≤1/4 and p≤1/4 then P(A_S)>0 and P(E_i|A_S)≤2p: successively restore the |V|≤D deleted conditions; each multiplies the avoidance probability by at least 1−2p, using only smaller conditioning sets. Hence P(A_S)/P(A_U)≥1−2Dp≥1/2. Positivity follows by the same induction, including when V is empty.

For any j∈V with a feasible pair E_i,E_j, choose two pivots for which the conditional pair probability given all remaining variables is at most 2p². Delete from U every event touching these two pivots, leaving U_j. Then P(E_i E_j A_U)≤2p²P(A_{U_j}) and at most 3D events have been deleted from S. The already proved induction bound implies P(A_{U_j})/P(A_S)≤(1−2p)^{−3D}≤exp(12δ). Infeasible pairs contribute zero. By subtracting the union of the deleted E_j from E_i A_U and dividing by P(A_S),

    P(E_i | A_S) ≥ p − 2Dp² exp(12δ) = p(1−2δ exp(12δ)).

The lower estimate uses P(A_U)≥P(A_S), not a conditional independence of E_i from E_j. It is uniformly asymptotic to p for δ→0. The product rule for successive avoidances proves the required exponential bound. No claim is made that the ordinary dependency-graph degree is D.

## 2. Pivots, including composite modulus and signed exceptions

For a fixed target x, the events use h distinct indices of m tags, with all signs permitted in the undirected case. Distinct equal-size supports each have an exclusive coordinate, yielding exact conditional pair probability p². Equal supports with distinct, nonopposite signs have an agreeing and a disagreeing coordinate. Solve one equation for a pivot by a unit coefficient; the remaining equation has coefficient ±2, hence at most gcd(2,w)≤2 solutions for the other pivot. This proves the claimed bound for arbitrary composite modulus. Opposite signs on the same support are inconsistent unless 2x=0; for each of the at most two such x keep a single sign pattern per opposite pair. Each target has P=α^h binom(m,h) events (α=1 or 2), except these signed targets with P/2. D≤Ph/m in every case.

Choose m=ceil(h²(log h)²) and w of either parity within O(1) of P/((1+ε)log P). Then binom(m,h)~m^h/h!, log P~h log h, µ=P/w~(1+ε)log P and δ≤µh/m=O(1/log h). The simultaneous failure probability is bounded by

    w exp(−(1−o(1))µ)+2 exp(−(1−o(1))µ/2)=o(1).

The first term tends to zero because ε>0 is fixed; the second does too. Tag collisions up to sign and self-inverse tags have union probability O(m²/w)=o(1), so a full cover satisfying the strict tag constraints exists. This also verifies the otherwise potentially problematic signed zero target.

## 3. Integer-kernel lift and exact graph parameters

Fix h,m,w and a successful finite seed. Let v_j=(1,j,...,j^{h−1})^T and M be the matrix of any h distinct signed or unsigned columns. Let c be a positive even common multiple of w,(h−1)! and the nonzero |det M|. For q=1 mod c, r_i=q+ic, i=0,...,h−1. Every r_i is odd and coprime to w. A prime dividing r_i,r_j divides (i−j)c, hence c, a contradiction. Thus the product of Z_w and the h row groups is cyclic, with parity of w.

The matrix V=M^{-1}diag(r_i)M=qI+E is integral by the adjugate formula; E is independent of q, and its columns vanish under z↦Mz modulo the row moduli. The map is onto, as M is invertible modulo each r_i and CRT solves the combined congruences coordinatewise. For any solution z, subtract V floor(V^{-1}z). The resulting integer vector is Vθ, θ∈[0,1)^h; every coordinate belongs to [−C,q+C] for a common fixed C over all finitely many matrices. This proves the bounded segment claim for all targets, not merely a volume argument. Signed columns cause no change of determinant divisibility.

Give tag b_j the segment of pairs (b_j,t v_j) for −C≤t≤q+C; add negatives in the undirected case. The finite seed supplies h distinct signed or unsigned tags for the target first coordinate; the kernel reduction supplies the corresponding coefficients for the other coordinates. Strict distinctness follows from distinct tags up to sign. No zero or involution appears because all seed tags are nonselfinverse. The resulting set size is at most αm(q+2C+1).

For each sufficiently large desired d, choose the largest admissible q satisfying αm(q+2C+1)≤d−2. Thus q=d/(αm)+O(1), with h,m,w fixed. Directed padding adds unused nonzero elements; if a strictly nonsymmetric connection set is required, reserve an unused inverse pair, add at most one member, and avoid the other. The graph order is Θ(d^h), so ample choices remain. Undirected padding uses unused inverse pairs, with the single involution in even order for odd d. Choose even w for arbitrary d; odd-order undirected graphs require even d, as expected. All padding retains diameter at most h. Diameter cannot be smaller for sufficiently large d, because at most binom(d+h−1,h−1)=O_h(d^{h−1}) distinct commutative sums of length ≤h−1 exist. The group has w(d/(αm))^h+O(d^{h−1}) vertices. These are exact degree and diameter assertions, not a simultaneous limit in h,d.

## 4. Limits and source

For each fixed h, take d→∞ first, proving L_X^−(h)≥w/(αm)^h. The seed estimates give

    h log h · h! · w/(αm)^h → 1/(1+ε).

Let ε→0 only after taking liminf in h. Counting yields L_X^+(h)≤1/h!, and Stirling sandwiches both directed and both undirected normalized R limits to e. Strict unsigned cyclic covers are provided by the original unpadded segments. The lower bound does not imply a positive fixed fraction of 1/h!, nor uniformity over every cyclic modulus.

Source: D. Bevan, G. Erskine, R. Lewis, *Large circulant graphs of fixed diameter and arbitrary degree*, Ars Mathematica Contemporanea 13 (2017), 275–291, arXiv:1506.04962v3, https://arxiv.org/abs/1506.04962 . Retrieved PDF text on 2026-12-01: definitions of exact CC/DCC, four L and four R on pp. 1–3, Theorem 15 existence of the normalized large-diameter limits, Corollary 16 lower constants 1.20431 and 1.27378. PDF text was accessible; screenshot retrieval returned a cache miss. This is a determination of the precise documented gap, not a claim that the source presents a formally named conjecture. The order of limits is exactly the source's.

Scoped literature review found no later matching theorem: general nonabelian Cayley degree–diameter constructions, fixed-degree growing-diameter results, and Jia–Shen's 2017 extremal order-two bases do not state the four-limit conclusion. Faust–Tait (arXiv:2507.23627v2, 2025) uses a weaker cyclic bound for large-order postage stamps; its transfer claim is separate. This search is not an exhaustive external priority certification, so I recommend retaining candidate status with two mathematical ACCEPTs and priority review pending rather than increasing the original count. Bevan–Erskine–Lewis already use a direct-product lift with a fixed set of h+2 directions; the additional arbitrary-direction near-scalar lattice and random seed cover are the substantive improvements.

Signed Agent 9, independent mathematical review A. No numerical experiment, independence assumption, or unproved approximation is used in this verdict.

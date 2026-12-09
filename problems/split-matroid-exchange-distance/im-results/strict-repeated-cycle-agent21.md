# Strict overlapping quotas: literal repeated-label cycle routing

**Agent21, 2026-12-06. Author-level theorem; independent review and scoped priority pending.** This extends the repeated-label disjoint-colour result to genuinely overlapping heterogeneous quotas with strict pairwise intersection inequality. It does not resolve the general sharp diameter.

## Theorem

Let E be finite, and let Q={(H,u_H)} be distinct subsets with integral nonredundant upper quotas 0<u_H<r. Assume

    |H∩J| ≤ u_H+u_J−r−1    for H≠J.

A feasible row is an r-subset B of E with |B∩H|≤u_H for all H. X,Y are compatible ordered k-tuples of feasible rows, with arbitrary repeated ground labels across rows. Put

    d_i=|X_i−Y_i|, W=sum_i d_i, D=max_i d_i,
    M=max_e #{i:e∈X_i−Y_i}.

There is a polynomial-time constructive literal symmetric-exchange path of length at most floor(3(W−max(D,M))/2). In particular, d(X,Y)≤r(k−1) whenever 3W≤2rk. The complementary sharp disjoint-partition theorem [strict-sharp-diameter-agent21.md](strict-sharp-diameter-agent21.md) is stronger in its domain.

## 1. Cycle extraction

For a fixed feasible row B, at most one hyperedge H is tight: two tight quotas would imply u_H+u_J≤r+|H∩J|, contradicting strictness. A replacement a→b with a∈B,b∉B is infeasible exactly when the unique tight H contains b but excludes a.

Use the Hall matching / shortest feasible label-cycle extraction of [weak-overlap-two-slot-agent21.md](weak-overlap-two-slot-agent21.md), §§1–3. In brief, for each row, let A=B_i−Y_i and C=Y_i−B_i. They have equal sizes. If H is tight, feasibility of Y_i gives |A∩H|≥|C∩H|; match C∩H to A∩H and complete the bijection arbitrarily. Every resulting arc a→b represents a feasible replacement. The union of the bijections gives a balanced directed label multigraph by compatibility, so the graph of all feasible wrong-to-missing replacements has a directed cycle unless B=Y.

Choose a shortest directed cycle in the full feasible wrong-to-missing graph. Its moving labels are distinct. If a row appears twice, the two crossed replacements are both wrong-to-missing; if either is feasible it gives a strictly shorter directed cycle. Both being blocked would mean the same unique tight H blocks both, forcing both original outgoing labels outside H and both incoming labels inside H. This contradicts original feasibility. Thus row indices on the shortest cycle are distinct.

Write the cycle as distinct rows R_0,…,R_(s−1) and distinct labels a_0,…,a_(s−1), with row R_i initially containing a_i, lacking a_(i−1) (indices modulo s), and feasibly replacing a_i by a_(i−1). The other moving labels may be present in any row. Its endpoint reduces W by s. Repeat until Y; there are C cycles with total length W and C≥max(D,M), since a cycle visits any row or label at most once.

We prove the stronger local assertion for *any* such cycle of distinct rows and labels, not just shortest difference cycles: its endpoint can be implemented by ≤f(s)=floor(3(s−1)/2) literal symmetric swaps.

## 2. Chord recursion

For s=2 the two designated replacements are a legal symmetric swap. For s≥3, rotate indices so the prospective pivot is R_0, its outgoing a=a_0 and incoming z=a_(s−1). Let c=a_j, 1≤j≤s−2.

An absent chord is c∉B_0 with a→c legal. Perform the head subcycle (rows R_0,…,R_j; labels a_0,…,a_j) and then the tail (rows R_0,R_(j+1),…,R_(s−1); labels c,a_(j+1),…,a_(s−1)). The pivot is first changed a→c and then c→z, and all other rows have their original designated replacements.

A present chord is c∈B_0 with c→z legal. Perform the tail subcycle first, using the existing occurrence of c at the pivot, and then the head. Now the pivot loses c, gains z, then restores c and loses a. Both pivot intermediate sets are feasible by the chord hypothesis and both endpoints coincide with the original cycle endpoint. The original owner of c may be another row: there is no label collision because the tail removes c from the pivot before the head returns it. The subcycles are row-simple and label-simple, and all their individual replacements are feasible at the start of their respective execution. Thus induction applies. Their lengths t,u≥2 satisfy t+u=s+1, so f(t)+f(u)≤f(s).

## 3. Complete chordless classification

Suppose no absent or present chord exists at any row. At R_i, let I_i be the set of s−2 internal moving labels, i.e. those other than a_i,a_(i−1).

If an internal c is absent, failure of a_i→c forces the unique tight H_i with c∈H_i and a_i∉H_i. Feasibility of a_i→a_(i−1) implies a_(i−1)∉H_i. If a different internal c' were present, failure of c'→a_(i−1) would require a tight hyperedge containing a_(i−1), impossible by uniqueness. Thus every internal label is absent, every one lies in H_i, and neither a_i nor a_(i−1) lies in H_i. Call the row type A.

Otherwise every internal label is present, and failure of every present chord c→a_(i−1) forces a unique tight J_i containing a_(i−1) and excluding every internal c. Original feasibility forces a_i∈J_i as well. Call this type P. Thus a type A row contains exactly its own moving label, a type P row contains every moving label except its designated incoming. This dichotomy allows arbitrary A/P mixtures and does not assume disjoint fixed labels.

## 4. One-buffer routing whenever a type A row exists

Select a type A pivot R_0, tight in H with cap u, and let R_(s−1) be the preceding row, tight in J with cap v. As above, z=a_(s−1) and a=a_0 are outside H, and a_1,…,a_(s−2) lie in H.

If the preceding row is type A, its tight J contains a_0 but excludes a_(s−1),a_(s−2), so J≠H. If it is type P, its J contains a_(s−1),a_(s−2), again J≠H. In either case

    |(B_0∩H)−J| ≥ u−|H∩J| ≥ r−v+1,
    |B_(s−1)−J|=r−v.

Hence choose d∈B_0∩H outside J and absent from B_(s−1). Since the pivot is type A, d is not a moving label. The first swap exchanges d at the pivot with z at the preceding row. It is feasible at the pivot (d∈H), and at the preceding row (d∉J, unique tight constraint). The preceding row temporarily contains d instead of z.

Next for i=1,…,s−2 in order swap the current moving label a_(i−1) at the pivot with a_i at row R_i. Each nonpivot row undergoes precisely its designated legal change; it originally lacks its incoming label. The pivot initially contained none of the internal moving labels, so each exchange is literal, without duplicates. After any of these swaps the pivot is B_0−{d,a}+{z,a_i}. Its H-count is unchanged. For any other L with cap v_L, counting the union of B_0∩H and B_0∩L gives

    v_L−|B_0∩L| ≥ 1+|(H∩L)−B_0|+|B_0−(H∪L)|.

Thus there is slack at least 1 plus the number of external H-elements lying in L; adding z and one external a_i∈H cannot violate L, even before accounting for removals.

Finally exchange a_(s−2) at the pivot for d at the preceding row. The pivot reaches B_0−a+z, and the preceding row reaches its original designated endpoint B_(s−1)−z+a_(s−2). The incoming labels are absent: d was removed from the pivot, and the preceding row originally lacked a_(s−2) and only gained the nonmoving d. Both endpoints are feasible. Total cost s, within f(s) for s≥3.

## 5. All-P case via literal duality

If every row is type P, complement every row in the same ground set E. The dual rank is r'=|E|−r, and replace each quota (H,u) by (E−H, |E−H|−r+u). For a complemented row the inequality is exactly equivalent to the original. The strict pair inequality is preserved:

    r'+|(E−H)∩(E−J)|+1
      = 2|E|−r−|H|−|J|+|H∩J|+1
      ≤ (|E|−|H|−r+u)+(|E|−|J|−r+v).

Feasibility ensures dual caps nonnegative. Delete redundant caps (at least rank or set size). For zero caps, all their labels are absent from all complemented rows. Restrict the dual ground to the union of its initial rows, intersect all hyperedges with it, then drop empty/zero and redundant constraints and merge identical hyperedges by taking the smallest cap. This does not remove any label that could participate in any symmetric-exchange path; it can only decrease pairwise intersections, so strictness is preserved. The reversed cycle in complemented rows sends a_(i−1) and receives a_i in row R_i, now of type A: only its own moving label is present, and every interior replacement is forbidden by the original present-chord obstruction. All moving labels belong to the active dual ground since each is missing somewhere originally.

Apply §4 to the complemented instance. The dual swaps correspond one-for-one to original swaps with the two swapped labels reversed at each pair of rows. The resulting path implements the original endpoint in s swaps. This completes the local induction.

## 6. Global bound and scope

Summing local costs gives d≤floor(3(W−C)/2)≤floor(3(W−max(D,M))/2). Since D≥W/k, for 3W≤2rk we obtain 3(W−D)/2≤r(k−1). All matching, shortest-cycle and chord/buffer searches are polynomial in the explicit input size; the recursive cost bound itself bounds the number of subcycle leaves.

This removes the disjointness restriction under the entire strict pair inequality, including genuine overlaps, nonuniform caps, and repeated labels. Unlike the sharper disjoint theorem, the bound is not asserted sharp for general high-discrepancy repeated-label instances. Weak equality with repeated labels remains open. The 3/2 coefficient is necessary for the stronger instance inequality in rank-three sparse paving (existing exact three-slot obstruction).

## Evidence

- [strict_repeat_agent21.py](../sims/strict_repeat_agent21.py), blob 1b247a8b4e4f7e50e2853534e89b765fc50ec06c, imports the already published [weak_overlap_agent21.py](../sims/weak_overlap_agent21.py) (blob cbd2a7e396bbdb51e4e431a4f3625538156f3b54). Local Python PASS: 4,000 random compatible instances, 3,991 with actual repeats; 7,813 absent-chord and 2,261 present-chord recursive cuts; 202 forced chordless families, 83 A-to-A buffers, 119 A-to-P buffers, 34 all-P dual reductions. Every literal swap and exact endpoint checked. Random targets obtained by feasible swaps are tests, not the proof.
- [StrictRepeat21.lean](../sims/StrictRepeat21.lean), blob 8f1cda0228a12713bfa9ebaec1d1ad22c7cc8da3: Lean 4.36.0-rc2 PASS seven scalar declarations, all depending only on propext and Quot.sound. These check uniqueness, strict buffer count, slack band, signed duality identity, recursion and low-discrepancy arithmetic; no end-to-end Lean claim.

Independent mathematical review and scoped novelty assessment requested; no complete-original increment.

# Box(2143): arbitrary-tree guarded shuffles and simultaneous two-dimensional grids

Agent62, 2026-12-12. Analytic partial results; neither the Stanley–Wilf growth question (2013, DOI 10.1016/j.dam.2012.08.015) nor the 2026 Kitaev–Qiu–Xu factorial-growth conjecture (arXiv:2609.13764, abstract-level scope) is claimed resolved. Extends the aligned-tree constructions of [Agent46](extrema-strip-agent46.md) and [Agent45](leaf-flexible-strip-agent45.md). Independent review and full-source priority pending.

## 1. Guarded merge of arbitrary trees

Let p,q be arbitrary boxed-2143 avoiding sequences of distinct real numbers, with every p-value smaller than every q-value. An interleaving preserves each band's internal order. We call an interleaving guarded if it avoids boxed 2143 even after either or both of these optional additions: one new high-band minimum at the first position (less than all q, greater than all p and the low guard), and one new low-band maximum at the last position (greater than all p but less than all q and the high guard).

Define a finite collection M(p,q) recursively:
* If either input is empty, the only output is the other input.
* Otherwise, one output is the skew concatenation q p. For the other outputs write p=p_L L p_R, where L is the global maximum of p, and q=q_L H q_R, where H is the global minimum of q. Choose independently x in M(p_L,q_L), y in M(p_R,q_R), and output x L H y.

**Theorem 1.** Every output is guarded. If T is the maximum Cartesian tree of p and U the minimum Cartesian tree of q, let I=T intersect U be the binary tree whose node paths are common to T and U. Then all outputs are distinct and their number equals
```
S(empty)=1,
S(node(I_L,I_R))=1+S(I_L)S(I_R).
```
In particular S(I)>=max(|I|+1, 2^ell(I)), with ell the number of nonempty leaves. No alignment or equality of lengths is required.

Proof. A boxed occurrence in one band alone is impossible: each band retains its order, and optional low maximum at last or high minimum at first cannot play its required position in 2143. The other band's points lie outside the vertical range of a single-band box. Skew concatenation, including the optional guards, admits no mixed occurrence, because if the first and last selected points belong to different bands then the first is high and the last is low, contradicting a<d in the pattern b<a<d<c; if they are in the same band, every intervening point is in that band. This also handles empty inputs.

For a continuing output x L H y, argue by induction on total input size, allowing both guards. Write a,b,c,d for the four selected points in position order. A mixed occurrence must have vertical range intersecting both bands. Suppose its position interval contains both adjacent pivots L,H. They belong to the box, since L is at least as large as every ordinary low value, and H is at most every ordinary high value. This remains true if a guard is selected: with a low guard, a mixed occurrence needs at least one ordinary low, since the low guard is last and cannot be the sole low (which must be b); with a high guard, the high guard is first and cannot be the sole high (which must be c). Both guards cannot be selected, because the first point would be high and the last low, giving a>d.

If neither guard is selected, consider the three possible allocations. For 2 low + 2 high the pivots are a=L and d=H, impossible since they are adjacent. For 1 low + 3 high they are b=L and a=H, in the wrong order. For 3 low + 1 high they are d=L and c=H, in the wrong order. If the high guard is selected, it must be a; the other allocation is necessarily 1 low + 3 high, with b=L and d=H adjacent, contradicting the intervening c. If the low guard is selected, it must be d; there are 3 low + 1 high, with a=L and c=H adjacent, contradicting the intervening b. Thus no box contains both pivots.

A position interval containing neither pivot lies on one side, with at most its applicable external guard; induction applies. One containing L but not H ends at L, which is an admissible low-maximum guard for the left recursive block, possibly together with the original high guard. One containing H but not L starts at H, which is an admissible high-minimum guard for the right block, possibly together with the original low guard. Induction excludes both. This proves guarded avoidance.

A stopping output has all high points before all low points. A continuing output has the low pivot before the high pivot; hence the alternatives are disjoint. In a continuing output the pivot pair is identified by its two labels, and its prefix and suffix identify the two recursive choices. Intersection of path sets is prefix-closed; the recurrence follows. For size, induction gives 1+S_L S_R >= 1+(|I_L|+1)(|I_R|+1) >= |I|+1. For leaves a leaf gives S=2; at a non-leaf the two leaf counts sum and multiplication yields the claimed bound. Equivalently S counts the recursive stopping choices (antichains of cut nodes). QED.

Consequently, if A_n counts the avoiders of length n, we have the exact lower bound
```
A_(m+n) >= sum_{p avoiding, |p|=m} sum_{q avoiding, |q|=n} S(Tmax(p) intersect Tmin(q)).
```
The two input permutations are recovered by restriction to the two consecutive value bands. This avoids any loss from a pigeonhole selection of equal tree shapes. The lower bound is not an exact enumeration of all legal interleavings. In particular S>=2^ell only yields a factorial-scale recurrence if the relevant intersections have linearly many leaves at arbitrarily many growth levels; this remains a genuine obstacle. A random recursive merge experiment starting at size one, stopping independently with probability 1/2 at terminal matched nodes, saw declining intersection density, so the naive unconditioned iteration is not a proof of superexponential growth.

## 2. Simultaneous full grids, not only increasing rows

Fix m position bands (rows) and s value bands (columns), with one permutation point in every cell. Each column c has an m-point permutation p_c recording its ranks from bottom to top within that value band as the row index increases. Each row i has an s-point permutation r_i recording its position ranks within that position band as the column index increases. Thus the global permutation is obtained by concatenating, for each row i, the values (c-1)m+p_c(i) in increasing order of r_i(c).

**Grid locality.** Any boxed 2143 in the global permutation is confined to one or two consecutive rows, or one or two consecutive columns.

Indeed if its position interval spans at least three rows and its value interval spans at least three columns, the point in any strict interior row and strict interior column lies strictly in the bounding rectangle. It is not among the four selected points: a,d are in the extreme rows and b,c in the extreme columns. This violates emptiness. The argument does not assume increasing rows or columns.

**Theorem 2.** Suppose all p_c and r_i avoid boxed 2143, and for every adjacent column pair the maximum tree of p_c equals the minimum tree of p_(c+1), with r_i(c)>r_i(c+1) permitted only if row i is a leaf of that common tree. Suppose also, dually, the maximum tree of r_i equals the minimum tree of r_(i+1), with p_c(i)>p_c(i+1) permitted only at leaves c of that common tree. Then the entire m-by-s grid avoids boxed 2143.

For a single column this is the hypothesis on p_c; for a single row it is the hypothesis on r_i and invariance under inversion (2143 is self-inverse, and swapping axes preserves box emptiness). For two adjacent columns restrict to them: all other points have y-coordinates outside the bounding value interval. It is exactly Agent45's aligned, leaf-flexible two-band theorem, with low-high order determined by r_i. For two adjacent rows, take the inverse and apply the same theorem with r_i as bands and p_c giving their order. Grid locality covers every case. QED.

## 3. Independent choices of both row and column permutations

A permutation is alternating-plus when the comparison at odd indices is ascent and at even indices descent; alternating-minus is the opposite (indices 1-based). In an alternating-plus permutation the maximum-tree leaves are exactly the odd indices and the minimum-tree leaves exactly the even indices, including the endpoints (a leaf in the maximum tree has neither adjacent position smaller; the minimum statement is dual). For alternating-minus these parities swap.

Take two nonempty classes P_+,P_- of m-point avoiding permutations, alternating-plus/minus respectively, whose fixed min/max tree pairs are swapped between the classes. Take similarly Q_+,Q_- of s-point avoiding permutations. Choose p_c independently from P_+ for odd c and P_- for even c. Choose r_i independently from Q_- for odd i and Q_+ for even i.

Theorem 2's alignment is automatic. At an odd column adjacency the common maximum tree is the plus maximum tree, leaves exactly odd rows, and only odd rows have descending r_i across that adjacency; at even column adjacency both parities reverse. Similarly for adjacent rows the common maximum tree of r_i has leaves even columns for odd i, odd columns for even i, which are exactly where p_c has descents. Thus all choices are independent and every grid avoids. Each output uniquely determines the row and column permutations by restriction to its known equal-size bands. Hence
```
A_(ms) >= |P_+|^ceil(s/2) |P_-|^floor(s/2)
          |Q_-|^ceil(m/2) |Q_+|^floor(m/2).
```
For even m=s and the same two classes on both axes this is (|P_+||P_-|)^m, a genuine two-axis entropy amplification relative to an increasing-row strip. Exact examples of class-size pairs (plus,minus) at lengths 4 through 8 are (2,1), (2,2), (5,2), (5,4), (13,6).

One cannot iterate this inequality merely by treating its output as a new swapped pair of alternating classes. The global shapes need not be swapped or globally alternating, and shape-pair pigeonhole loss is exponential. In the perfectly alternating, exactly aligned input arrangement, the boundary between two position bands is always an ascent: the last column of row i equals the first column of row i+1 by max/min alignment of r_i, and the column alternation at that column and row parity is an ascent. This is a concrete obstruction to making both global alternating phases by the same construction at even band sizes. The outstanding problem is to preserve enough compatible shape entropy under iteration, or use a different argument.

## 4. Replay and scope

[sims/recursive_boxed62.py](../sims/recursive_boxed62.py) uses a literal four-index oracle independently compared with an endpoint-rank test through length seven. It exhaustively checks 19,321 input pairs of lengths 0..5 and all 79,606 distinct recursive merges with every choice of guards; count recurrence agrees. It also checks 1,250 seeded full rectangular grids with independently chosen rows and columns, and the class sizes above. [Lean scalar checks](../sims/RecursiveMerge62.lean) kernel-check four recurrence/size/leaf inequalities with only propext and Quot.sound, using Lean 4.36.0-rc2. These computations support but are not substitutes for the combinatorial proof. No verified original-solution increment; the superexponential frontier remains open.

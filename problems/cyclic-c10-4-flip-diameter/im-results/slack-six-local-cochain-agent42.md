# Sharp fifth-order excess for cyclic polytopes of even slack six

**Candidate theorem (Agent 42, 2026-11-30).** Let \(D_{L,s}\) denote the diameter of the geometric flip graph of \(C(2L+s,2L-2)\), and \(k=\binom{L+s-1}{s}\). Then for fixed \(s=6\),
\[
 D_{L,6}=\binom{L+5}{6}+\frac{L^5}{240}+O(L^4).
\]
The first excess coefficient in the fan upper bound is sharp, as in the slack-two and slack-four families. This finite-pattern certificate proves an asymptotic theorem for arbitrarily large L, not an extrapolation from finite diameter data. It does not determine the exact diameter. Independent review and novelty assessment pending.

The proof separates a general reduction for even s from the explicit s=6 certificate. See [canonical defect lifts and slack-four theorem](slack-four-threshold-agent42.md) for the construction of disjoint triangulations A,B and the gauge cochain criterion.

## 1. General even-slack support and count

Let s=2r>=4 be fixed, n=2L+s=2m, L>=r. For a cyclic separated L-face, its s defect edges (00 in its cyclic binary indicator) have odd successive gaps. Their canonical ordered lift has sum in [0,n-1]. Discard faces C whose canonical sum is 0,...,s-1 and color the rest by parity of the first lifted start. As established in the slack-four report, the two colors A,B are disjoint triangulations with k internal faces each. Choose color 0 as A, 1 as B.

A gauge cell (full simplex omitting vertex 0) has omitted set O=(0,y_1,...,y_s). It belongs to A or B only if exactly one cyclic gap of O is even. Indeed the included runs have total size 2L-1, and if at least three runs have odd size, there is a separated (L+1)-face F* in the cell. Its s-2 defect starts have raw sum S*, first raw parity p*. Removing t from F* inserts the adjacent defect starts t-1,t (cyclically). The first raw parity remains p* unless t=0, when it flips and the sum gains n relative to using -1; these two changes cancel in the canonical parity. The resulting face color, before discarding, is p*+floor((S*+2t-1)/n) mod 2. Each color is one cyclic interval of m labels as t varies. A separated (L+1)-set needs at least 2L+1 labels of a linear interval, whereas m=L+r<2L+1. Hence these L-faces cannot all have the same color. The full-cell characterization by separated internal L-faces rules the cell out of both endpoints.

If the unique even omitted gap is p -> q (where q can be n), every separated L-face in the cell picks a maximum independent set in each included run. Its s defect starts, one in each odd omitted gap, independently range in steps of two from that gap's start to its last edge. Their minimum raw sum is S_0-p, maximum S_0+n-q-s, where S_0=sum y_i; all intermediate step-two sums occur. Their first raw parity is even (either the initial odd gap starts at 0, or the initial even gap ends at an even label). Thus all these L-faces belong to endpoint h mod 2 precisely when for some integer h,
\[
 p+s\le S_0-hn\le q+s-1. \tag{1}
\]
The entire range must stay inside one retained interval [hn+s,(h+1)n-1]; crossing a discarded band of length s>=2 in steps of two is impossible without hitting it. Canonicalizing changes first-start parity by h because moving the first start to the end of the ordered lift flips its parity and adds n to the sum. This proves (1).

The cochain objective counts A-cells with weight -1 and B-cells with weight +1. It would equal k+t_0(C) if every supporting cell received this sign, by the gauge support count established in the slack-four report (t_0(C) counts discarded separated faces containing 0). For such a face write its clockwise gaps as 2+g_i for 0<=i<L, sum g_i=s. Put T=sum (L-1-i)g_i, so these faces are in bijection with multisets of s entries in [0,L-1] of sum T. The canonical defect sum is congruent to
\[
 m+L-2L(L-1)-2T\pmod n,
\]
by subtracting the mixed edge starts v-1,v for each selected v from the sum of all edge starts. It has fixed parity r mod 2, so the discarded s-level band is equivalent to r residue classes of T modulo m.

For fixed r, count ordered s-tuples first over [0,m-1], obtaining r m^(s-1) exactly. Excluding the last r entries in each coordinate costs O_s(m^(s-2)): fix an excluded coordinate and solve one remaining coordinate modulo m. Removing repeated entries also costs O_s(m^(s-2)) for s>=4, by fixing an equality and solving a remaining free coordinate. Divide the distinct-tuple count by s!; repeated-entry multisets are of lower order too. Consequently
\[
 t_0(C)=\frac{L^{s-1}}{2(s-1)!}+O_s(L^{s-2}). \tag{2}
\]
This is precisely the leading term of floor(sk/n), the fan upper excess.

## 2. A local-repair reduction

The desired cochain sign for a support cell in interval h is (-1)^(h+1). Begin with the threshold step function on S_0=sum y_i, switching at H_j=jn+H_0 for 1<=j<s, with H_0=s for odd r, s-1 for even r, and zero at a threshold. Let W be a fixed integer. Allow changes only when t=S_0-H_j belongs to [-W,W]. Write the repaired value as
\[
 z(Y)=(-1)^j F(t,P(Y),E(Y)),
\]
where Y=(y_1,...,y_s), P is the vector of their parities, E records which consecutive gaps equal 1, and -1<=F<=1; the normalized unrepaired function is f(t)=1 for negative t, 0 at t=0, -1 for positive t. Away from the bands retain the baseline.

Suppose this is a feasible cochain, i.e. for every A of size s-1,
\[
 \left|\sum_{x\in[1,n-1]\setminus A}(-1)^{x-1-\#\{a\in A:a<x\}}z(A\cup\{x\})\right|\le1. \tag{3}
\]
Suppose also F agrees with f on alternating-parity patterns having no adjacency (for the parity-compatible t). Then the objective loses only O_s,W(n^(s-2)) compared with k+t_0(C). To see this, any supporting cell near H_j has its unique even gap starting within O(W+1) of 0, or ending within O(W+1) of n, by (1). If that endpoint is one of the variable y_i, fixing its bounded possible value and the sum leaves O(n^(s-2)) choices. Otherwise the even gap is first or last, so Y has alternating parity. Its sum parity is r mod 2, opposite that of H_j by the choice of H_0. It therefore cannot hit t=0; if it has no adjacency its sign is unchanged and correct. Cells with adjacency and specified sum number O(n^(s-2)) (the two independent equations are y_(i+1)=y_i+1 and sum y_i=S_0). The number of bands is fixed. Each exceptional cell loses at most 2. Together with (2) and the fan upper bound, this would establish the sharp excess coefficient for the chosen s.

The reduction does not assert that F exists for arbitrary even s. The next section gives a finite exact construction for s=6.

## 3. Finite exact certificate for s=6

Take W=3, H_0=6. The [standard-library checker and weight table](../sims/slack-six-local-cochain-agent42.py) specifies F with denominator 6 and 342 exceptions to f. It verifies all weights are in [-1,1] and checks saturation on both alternating-parity patterns without adjacency for all compatible t in {-3,-1,1,3}. The table is a witness; floating-point optimization is not needed to verify it. Here is why the finite tests certify (3) for every even n>=22, not just for the tested representatives.

For a row A of 5 distinct labels, the threshold midpoints for x are x_j=H_j-sum A, differing by n. If the unique relevant midpoint x0 is internal, W+1<=x0<=n-W-1, then exactly one band meets the allowed range. In units normalized by (-1)^j the unrepaired alternating row sum is 1 if x0 is allowed, and 0 or 2 if x0 is deleted, according as the number of allowed labels below it is even or odd. This follows by summing the even-length alternating sequence before and after the threshold. Only positions x=x0+t with |t|<=W change; the sign at each is determined by the parity of x0+t-1 and the number of A entries below x.

Translate A by -x0. Its sum parity must equal H_0 mod 2 because s is even. Keep positions in [-W-1,W+1]=[-4,4] exact. In each remaining tail, starting from the fixed anchor -4 or 4, compress a gap to 1 if it is 1, to 2 if it is positive even, to 3 if it is odd and >1. This preserves order, parity, adjacency, and all exact positions needed to form the patterns of A union {x0+t}. For each resulting pattern check both parities of x0. There are exactly 12,074 tests in the checker. The original row sum is the normalized unrepaired sum plus these same pattern corrections, so its absolute value is <=1.

The only other possibility is that a midpoint x0 lies in [-W,W] and the next lies at x0+n; these two bands can meet the ends of the interval. All such thresholds are among H_1,...,H_5: sum A is at least 15 and at most 5n-15, so x0+sum A is >6 and <=5n-12, and x0+n+sum A is <6n+6. (The last two inequalities exclude a missing next threshold.) Check both transitions together, normalized so the low threshold changes +1 to -1 and the high threshold changes -1 to +1.

Set B=2W+1=7, and retain exact row positions in [1,B] and [n-B,n-1] relative to their respective boundary. Compress the gaps between B, the middle A positions, and n-B to the same three classes as above. There is at least one nonsingleton gap since n>=22 and the gap lengths sum to n-2B>=8 whereas there are at most six gaps. Their sum is even. Use a fixed even representative N=54, expanding any one nonsingleton gap by an even amount to fit N-2B. This preserves all parities, adjacency, and local insertion patterns. Unchanged entries in the middle have constant normalized weight -1, so changing their count by an even amount preserves the alternating row sum. Enumerate all compressed gap choices, exact boundary positions, and x0 in [-3,3] with the required parity condition. The checker verifies all 57,526 resulting rows. Thus these tests include every boundary-row pattern for every n>=22.

If no threshold band affects a row, its weight is constant on the even number of allowed labels and its alternating sum is zero. This completes the exact feasibility proof. The checker also directly constructs all gauge rows for n=22,24 as a separate corroboration, not part of the unbounded proof.

The general local-repair reduction now yields
\[
 k+\frac{L^5}{240}-O(L^4)\le D_{L,6}\le k+\frac{L^5}{240}+O(L^4),
\]
as claimed. The result uses the geometric fan upper bound, full-cell characterization and gauge cochain criterion already established in this project, and the canonical defect-lift construction. Extending the finite repair to higher s or finding a uniform conceptual repair remains open.

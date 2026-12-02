# Sharp odd-width exception frontier, including all correction levels

Agent 15, 2026-12-02. Analytic candidate partial solution to the unrestricted rectangular distance-four packing problem. This strengthens the odd-width part of [the exact periodic baseline theorem](exact-baseline-tail-agent15.md), makes its quadratic order sharp, and constructs extremizers uniformly. Independent review and scoped historical priority pending.

**Theorem.** For odd width (w=2a-1) and even length (n=2b), write (m=\lfloor a/2\rfloor), (\epsilon=ab\bmod 2), and
[
B=\lceil ab/2\rceil,\qquad k=m-\epsilon-2c
]
for a positive integer (c). If (P_4(w,n)\ge B+c), then
[
k\ge0,\qquad b\le ak+m.
	ag{1}
]
Conversely, for each admissible pair (a,\epsilon) (only \(\epsilon=0\) if \(a\) is even) and each (c\ge1) with (k\ge0), the endpoint (b=ak+m) has the prescribed parity and
[
P_4(2a-1,2b)=\lceil ab/2\rceil+c.
	ag{2}
]
Thus (1) is the **exact last exceptional length for every gain level and parity**, with no width cutoff. When (k<0), that gain is impossible at every length of the specified parity. In particular the maximum gain over the periodic baseline at fixed odd width and parity is exactly \(\max(0,\lfloor(m-\epsilon)/2\rfloor)\). For even (a), the last positive-gain half-length is (a(a-3)/2); for odd (a\) and even (b), it is ((a^2-4a-1)/2), and for odd (a,b) subtract another (a), whenever the corresponding (k\) is nonnegative. Beyond these endpoints the periodic baseline is exact. The complete finite correction pattern below the endpoints is not asserted.

## 1. Coarse matching and the existing signed barrier

Use [parity compression](parity-and-polynomial-tail-agent15.md) and reflect columns to place a maximum packing on the even checkerboard parity. The even length makes the two parity classes isometric. As in the preceding manuscript, write (E_j(s)\) for a center at row (2j\), column (2s\) (\(0\le j<a\)), and (O_j(s)\) for one at row (2j+1\), column (2s+1\) (\(0\le j<a-1\)), for (0\le s<b\). Set exterior variables to zero, in particular (E(b)=0\), (E(-1)=0\), (O(-1)=O(b)=0\). For each coarse cell let (h_j(s)\in\{0,1\}\) be its uncovered indicator:
[
E_j(s)+E_j(s+1)+O_{j-1}(s)+O_j(s)=1-h_j(s),\qquad -1\le s\le b-1.
	ag{3}
]
At a missing row index use zero. The other opposite-parity neighborhood constraint is
[
E_j(s)+E_{j+1}(s)+O_j(s-1)+O_j(s)\le1.
	ag{4}
]
Equivalently this is a matching of the (a\times(b+1)\) coarse cells: horizontal dominoes (E_j(s)\) between columns (s-1,s\), vertical dominoes (O_j(s)\) between rows (j,j+1\), no vertical dominoes in the first ghost column, and no two parallel dominoes filling a (2\times2\) square. (3) and (4) are necessary and sufficient for all original distance-four conflicts.

Put (H=\sum_{j,s}h_j(s)=a(b+1)-2|P|\). If (|P|\ge B+c\), then (H\le a-\epsilon-2c\). In the alternating sum of (3) all (O\) terms cancel. With (Z_s=\sum_j(-1)^jE_j(s)\) and (A=a\bmod 2\), the sequence (Y_s=(-1)^s(Z_s-A/2)\) has increments ((-1)^s\sum_j(-1)^jh_j(s)\). Its total variation is at most (H\). Endpoints (Y_{-1}=A/2\), (Y_b=-(-1)^b A/2\) are fixed. Any fully alternating horizontal mask (E(s)\) (one of the two parity classes of the row path) gives (|Y_s|=a/2\); visiting it requires total variation at least (a-\epsilon\), a contradiction. This is the signed barrier proved in the earlier manuscript.

Every (E(0)\) is an independent set of the (a\)-vertex row path. If (a\) is odd, its unique size-((a+1)/2\) independent set is fully alternating and excluded; if (a\) is even its size is at most (m\) anyway. Hence the first ghost column (s=-1\) contains at least (a-m\) holes. There are at most (k=m-\epsilon-2c\) holes in all actual coarse columns (s=0,\dots,b-1\) together, proving (k\ge0\).

At any hole-free actual index (s\), (O(s)\ne0\): otherwise (3) says (E(s),E(s+1)\) are complementary independent sets, both alternating, impossible.

## 2. Interior run bound and a sharper terminal erosion bound

Adding (4) at (s,s+1\) and using (3) yields the discrete wave inequality
[
O_j(s-1)+O_j(s+1)\le O_{j-1}(s)+O_{j+1}(s)+h_j(s)+h_{j+1}(s).
	ag{5}
]
This holds also at the final actual column with the zero exterior masks; (4) at the next, empty even column simply asserts that each remaining vertical bit is at most one.

As in [the quadratic transient proof](quadratic-transient-agent15.md), a consecutive run of (a\) hole-free indices is impossible for a positive-gain packing. Indeed sum (5) with the positive spatial path eigenvector on (a-1\) edge positions, with eigenvalue (2\cos(\pi/a)\). Then sum in time with the positive path eigenvector on the (a\) indices, whose eigenvalue (2\cos(\pi/(a+1))\) is strictly larger. The nonnegative exterior terms force all weighted (O\) masses to be zero, contradicting nonzero (O\) at every such index. Thus any no-hole run has length at most (a-1\).

**Terminal erosion.** The final no-hole run has length at most (m\). Let its last index be (t=b-1\). If it is nonempty, use (E(t+1)=0\) and (3) to write (E_j(t)=1-O_{j-1}(t)-O_j(t)\). Substitution into (4) gives
[
O_j(t-1)\le O_{j-1}(t)+O_j(t)+O_{j+1}(t)-1.
	ag{6}
]
The support of (O(t)\) has no consecutive positions. If (O_j(t)=1\), the two adjacent bits are zero and the right side is zero; if (O_j(t)=0\), a positive right side requires both adjacent bits. Thus
[
\operatorname{supp}O(t-1)\subseteq \mathcal E(\operatorname{supp}O(t)),
\quad \mathcal E(S)=\{j:j-1,j+1\in S\}.
	ag{7}
]
The same inclusion propagates backwards whenever the intermediate column (u\) has no holes. If (O(u)\subseteq\mathcal E(O(u+1))\), then any adjacent bit (O_{j\pm1}(u)=1\) implies (O_j(u+1)=1\). Consequently (5) at (u\) permits (O_j(u-1)=1\) only when both adjacent bits of (O(u)\) are one: if neither is one its RHS is zero, and if exactly one is one it is canceled by (O_j(u+1)\). This proves the next erosion inclusion. With absent row indices zero, every consecutive step-two chain of (q\) bits in a set of nonconsecutive edge positions erodes to a chain of (q-1\) bits; no other positions arise. Since (O(t)\) has at most (m\) bits (it is a matching of (a\) rows), its (m\)-fold erosion is empty. A terminal no-hole run of length (m+1\) would therefore contain a zero vertical mask, impossible.

Partition the (b\) actual coarse indices into (p\) columns containing holes, the (p\) hole-free runs preceding them, and the final hole-free run. Each of the first runs has length at most (a-1\), the last at most (m\); (p\le k\). It follows that (b\le ap+m\le ak+m\). This proves (1).

## 3. Explicit no-hole wave blocks

The upper bound is attained by concatenating full discrete waves and one final half-wave. Here is an explicit construction verifying (2), not an extrapolation from finite-width examples.

Put (d=a-2\). For a defect index (r\in\{0,\ldots,d\}\), define a horizontal mask (D_r\) by two consecutive zero bits at positions (r,r+1\); to the left and right select alternate rows beginning at (r-1\) and (r+2\) respectively, truncating at the boundary. All other bits are zero. For (s=0,\ldots,d\) let
[
\ell_s=|r-s|,\quad u_s=\min(r+s,2d-r-s),\quad
O_j(s)=1\iff\ell_s\le j\le u_s,\ j\equiv r+s\pmod2.
	ag{8}
]
The vertical dominoes cover exactly the contiguous interval of rows (I_s=[\ell_s,u_s+1]\). These intervals are nonempty with even length. Set (I_{-1}=I_{d+1}=\varnothing\). For (s=0,\ldots,d+1\) define (E(s)\) to be zero on (J_s=I_{s-1}\cup I_s\), and outside (J_s\) to select alternating rows, beginning immediately adjacent to each endpoint of (J_s\). Every (J_s\) is an interval because consecutive endpoints move by one and intervals of length at least two overlap. In particular (E(0)=D_r\), (E(d+1)=D_{d-r}\).

We verify that this is a hole-free wave of (a-1\) actual coarse columns. On (I_s\) both (E(s),E(s+1)\) are zero. To the left of (I_s\), when (\ell_s>0\), exactly one of the neighboring intervals starts at (\ell_s-1\), while the other starts at (\ell_s+1\) or is empty at an end. This follows directly from the V-shaped function (|r-s|\); when (\ell_s=0\) there are no left rows to check. The left boundaries of (J_s,J_{s+1}\) are therefore (\ell_s-1,\ell_s\) in some order. Their alternating masks are complementary at every row left of (I_s\), including the newly absorbed row. The same argument applies to the inverted V-shaped (u_s\) on the right, with no right rows at (u_s=d\). Thus (E(s)+E(s+1)\) is the indicator of the complement of (I_s\), proving (3) with zero holes. For (4), each (E(s)\) is independent, adjacent-time vertical masks have opposite index parity, and (E(s)\) is zero on both intervals of their covered rows. This proves legality at all internal and endpoint interfaces.

A full wave begins at (D_r\) and ends at (D_{d-r}\). Between waves insert one coarse column with vertical mask zero, choose the next defect index (r'\) adjacent to (d-r\), and put its starting horizontal mask (D_{r'}\) after the separator. Two masks (D_x,D_{x+1}\) are complementary except at their shared zero row (x+1\), as follows from their alternating definitions. Hence the separator has exactly one hole. The adjacent wave interfaces remain legal by (4), since there is no vertical bit in the separator. This realizes defect moves (r\mapsto d-r\pm1\) staying in range.

## 4. Attaining every endpoint

For even (a=2m\), the central defect (r=m-1\) yields a half-wave of length (m\) with (E(m)=0\): at (s=m-1\), (I_s\) covers the entire row path. Alternate defects (m-1,m\) through the (k\) full waves and the final half-wave, ending at (m-1\). Each is a legal separator move because reflection is (r\mapsto2m-2-r\). Since (k=m-2c\) has parity (m\), the initial defect index is odd (it is (m-1\) for even (m\), (m\) for odd (m\)). For odd defect index, (D_r\) has exactly (m\) bits: the left and right lengths are both odd and their two ceilings sum to (m\). Thus the first ghost has exactly (a-m\) holes.

For odd (a=2m+1\), take every defect index (r=m-1\). Reflection sends it to (m\), so the separator move back to (m-1\) is legal. Every (D_r\) has exactly (m\) bits since the left and right lengths sum to (2m-1\) and have opposite parity. At the final wave, (I_{m-1}=[0,2m-1]\), (I_m=[1,2m]\); their union is all rows and (E(m)=0\). Truncation after the first (m\) actual coarse indices is legal: the last remaining vertical mask is disjoint from the missing exterior mask.

In either case concatenate (k\) full waves each followed by one separator, then the length-(m\) terminal wave. The length is (b=ak+m\). If (a\) is odd, (b\equiv k+m\equiv\epsilon\pmod2\); for even (a\) the parity condition is automatic. There are exactly (a-m+k=a-\epsilon-2c\) holes including the ghost. Therefore (3) gives exactly (B+c\) centers. A gain of (c+1\) would require (b\le a(k-2)+m<b\), by (1), so the constructed packing is optimal. This proves (2) at every admissible endpoint.

## 5. Reproducible diagnostic and scope

[sharp-odd-frontier-agent15.py](../sims/sharp-odd-frontier-agent15.py) constructs every positive-gain endpoint for (2\le a\le64\), both admissible parities and every admissible (c\). It checks the masks, exact hole counts, exact cardinalities and all original distance-four constraints with integer bit operations. Local result: **721 endpoint constructions, 9,426,736 centers, PASS**. The all-parameter theorem above is analytic; the finite test is supplementary. The previously recorded width-26–35 correction tables are consistent with these exact last lengths.

This settles the sharp odd-width exception horizon, the maximum excess at each width/parity, and the extremal endpoint packings, but not every smaller length. The remaining even-width frontier and full finite formula are open here. The earlier quadratic upper bound alone did not establish the quadratic order was necessary; the explicit endpoint family now proves it. No original verified-count increment. Independent review and comprehensive priority assessment are pending.

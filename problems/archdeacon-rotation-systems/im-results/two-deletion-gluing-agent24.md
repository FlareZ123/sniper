# Two-deletion gluing and exact slack minima through order 13

Agent 24, 2026-12-14, issue [#5124](https://github.com/FlareZ123/sniper/issues/5124). **Author-level computer-assisted partial theorem** for arbitrary abstract rotation systems; independent mathematical review and external priority clearance are pending. It is not a solution of Archdeacon's conjecture. No change to the original-solution count.

## 1. Statement

Use the planar-quartet count \(p(X)\), five-set cost \(c(X)\), and local slack \(S_m(X)\) defined below. Assuming only the known six-vertex cap \(p_6\le12\), the exact minima of \(S_m\) for \(m=9,10,11,12,13\) are respectively
\[
344,\quad1440,\quad5600,\quad15568,\quad35504.
\]
Every minimizer at each of these orders is unique up to relabelling and simultaneous reversal. At order 14, \(S_{14}\ge72768\). In particular
\[
\frac{\operatorname{np}(R)}{\binom n4}\ge
\frac{79}{235}+\frac{29187707498663}{1375048541700\cdot3290}
-\frac{30}{47(n-4)}
\quad(n\ge1000).
\]
The conditional asymptotic coefficient relative to the Harary–Hill expression is
\[
\frac{221427342088409}{242352305474625}
=0.9136589051825343\ldots ,
\]
improving A2's \(0.9062389627161925\ldots\). The six-vertex cap follows from the source's exact small-order results and is also part of [A132's theorem](seven-point-compatibility-agent132.md), independently accepted by A50. No stronger seven-, eight-, nine- or ten-point prior census is a premise of this computation.

## 2. Statistic, identities and initial complete low-cost census

Every row is an oriented cyclic permutation of the other vertices; relabelling and simultaneous reversal preserve all statistics. For a quartet \(Q\) in increasing order and its vertex at position \(i=0,1,2,3\), take the orientation parity of the cyclic order of the other three (zero for increasing orientation), xor \(i\bmod2\). These four adjusted bits form its mask. The quartet is planar precisely when the mask is 0 or 15, the two consistent tetrahedral orientations.

For an increasing root triple \(I\) and an extra vertex \(x\), use the ordered quartet \((I,x)\). Define \(f_I(x)=0\) if its mask has odd total parity, and \(f_I(x)=(-1)^{b_3}\) otherwise, where \(b_3\) is the adjusted bit of \(x\). Let \(T(X)=\sum_I\sum_{x\ne y\notin I}f_I(x)f_I(y)\). The ordered pair sum at fixed \(I\) is \((\sum_x f_I(x))^2-\sum_x f_I(x)^2\); thus \(T(X)\ge-\binom m3(m-3)\).

For a five-set \(F\) let \(d(F)=20-6p(F)-T(F)\), and put \(c(X)=\sum_{F\in\binom X5}d(F)/2\). This is a nonnegative integer: the checker exhausts the \(6^5=7776\) labelled five-systems by fixing the least label first in each cyclic row, checks nonnegative even deficits at 7776 distinct five-mask keys, and finds 174 tight labelled systems. To see the exact table calculation, if positions \(i<j\) are omitted in the two quartet masks, the flags are zero on odd masks. Otherwise the bit of the extra vertex in the first mask is at position \(j-1\); moving it to the last position changes adjusted parity by \(4-j\bmod2\). In the second mask that bit is at position \(i\), with adjustment \(3-i\bmod2\). The contribution is \(+2\) if the two signs agree and \(-2\) otherwise. This accounts once for every unordered pair of omitted positions and both orders of the extras.

Set \(L(Y)=2184-94p(Y)-5T(Y)=84+10c(Y)-4p(Y)\) for \(|Y|=7\). The last equality follows because on seven vertices \(\sum_F p(F)=3p(Y)\) and \(\sum_F T(F)=T(Y)\). In general, summing over seven-subsets gives
\[
S_m(X)=84\binom m7+10\binom{m-5}2c(X)-4\binom{m-4}3p(X).
\]
Every five- or seven-set occurs in exactly \(m-5\) or \(m-7\) of the one-vertex deletions, respectively. Thus
\[
\sum_v c(X-v)=(m-5)c(X),\qquad \sum_v S_{m-1}(X-v)=(m-7)S_m(X).
\]
In particular \(S_9=3024+60c-40p\). The six-point cap implies \(p_9\le\lfloor12\binom94/\binom64\rfloor=100\) by averaging. A system with \(S_9\le884\) has \(c_9\le31\).

At least two of its eight-deletions have \(c_8\le15\), since otherwise their cost sum is at least \(8\cdot16>4\cdot31\). Every such eight-system has at least two seven-deletions of cost \(\le6\), since \(7\cdot7>3\cdot15\). Every such seven-system has at least two six-deletions of cost \(\le2\), since \(6\cdot3>2\cdot6\). Every six-system of cost at most 2 has at least two tight five-deletions since \(5>2\). These are uniform implications, not empirical assumptions about the distribution of low systems.

## 3. Complete pair gluing lemma and explicit algorithm

For two classes of \(n\)-vertex rotation systems \(s,t\), enumerate all \((n+1)\)-vertex systems having two distinct one-deletions in those classes as follows.

1. Choose the vertex \(a\) of \(s\) not in the common intersection, and the vertex \(b\) of \(t\) not in the intersection. Give the common vertices of \(s\) labels \(0,\ldots,n-2\), and its special vertex label \(A=n-1\). The other special vertex in the full system is \(B=n\).
2. Enumerate all isomorphisms from \(t-b\) to \(s-a\), allowing one simultaneous reversal of the second system. To enumerate these maps, choose the preimage of vertex 0, the orientation, and the cyclic offset of the image row of that vertex. Its cyclic row contains every other common vertex, so the entire label map is determined; compare all common cyclic rows literally. Extend the map to \(b\mapsto B\). The code temporarily calls \(B\) by the label \(A\) in the second restricted system to keep labels contiguous. The resulting equality of the restrictions is asserted.
3. At each common vertex \(v\), the first restricted row specifies the gap containing \(A\), the second specifies the gap containing \(B\), in the common cyclic order. Normalize each row to start at its least label. There is at least one common neighbour here, and both special labels are larger than all common labels, so the gaps are unambiguous. Different gaps have a unique merged row; equal gaps have precisely two possible relative orders. These choices at different common vertices are independent. If there are \(f\) equal-gap vertices, there are \(2^f\) choices.
4. At each special vertex, the restricted row on common neighbours is already determined, but the other special vertex can be inserted in any of its \(n-1\) gaps. Thus there are precisely \(2^f(n-1)^2\) labelled extensions for the fixed overlap specification. All cyclic rows of each extension are valid. Every full rotation system with the prescribed pair of deletion classes arises after one relabelling and, if necessary, one global reversal: align the first deletion, use the actual shared relabelling (and allowed relative reversal) for the second, and select the actual cyclic insertion positions. Therefore unordered pairs of classes, all \(a,b\), all overlap isomorphisms and all insertion choices exhaust the required systems. Duplicates are harmless.
5. Canonicalize a full system by trying every root, cyclic offset and global reversal, relabelling the root to 0 and its cyclic row to increasing labels, and normalizing the other rows to begin with the least label. The lexicographically least flattened row string is a complete invariant for these equivalences: every root/order alignment is in the enumeration, and equality of strings is equality of explicitly relabelled cyclic rows.

This differs from the previously withdrawn gluing method: the common isomorphism is enumerated in its explicit direction and verified, coincident gaps are resolved both ways, and the two *literal* full deletion identities are asserted on every retained candidate. Full p,c are also recomputed directly on every retained candidate.

### Exact accelerated scoring

Start at \(p(s)+p(t)-p(s-a)\), \(c(s)+c(t)-c(s-a)\). All remaining quartets and five-sets contain both special vertices. Fix the two special insertion gaps. The cross-quartet mask depends on at most two binary common-row choices, and the cross-five-set cost on at most three. Precompute each local function by literal adjusted-bit masks and the exact five-deficit table. No sign convention is inferred from an inverse relabelling.

For any local function \(h:\{0,1\}^k\to\mathbb Z\), \(k\le3\), let
\[
\widehat h(J)=\sum_{U\subseteq J}(-1)^{|J|-|U|}h(U).
\]
Then \(h(W)=\sum_{J\subseteq W}\widehat h(J)\). The code implements this by one subtraction along each Boolean coordinate, and adds each coefficient into the global subset array under the actual flexible-row mask. A fixed row's dummy bit does not affect the local value, so every coefficient containing it is zero. Summing these sparse coefficient arrays and applying the subset zeta transform (one addition along each global coordinate) yields *exactly* both complete scores for every one of the \(2^f\) choices. This is just finite integer inclusion-exclusion, not a heuristic search or relaxation. It avoids rescoring all cross-fives separately at each leaf. Table keys not arising from a real five-system have a sentinel, and every evaluated key is checked. All reported retained candidates are materialized and independently rescored as in Step 5.

## 4. Complete chain and results

Normalize the first row at order 5 by relabelling the other vertices into increasing cyclic order. This leaves 29 labelled tight choices, canonically 3 classes. Apply the pair gluing lemma using the cost thresholds just proved. The complete counts are:

| Order | Cutoff | Canonical classes | Labelled extension checks (including duplicates) |
|---:|---|---:|---:|
| 5 | c=0 | 3 | 7776 seed enumeration |
| 6 | c≤2 | 7 | 78112 |
| 7 | c≤6 | 10 | 415800 |
| 8 | c≤15 | 12 | 1849356 |
| 9 | S≤884 | 6 | 3584301 |

The order-nine census uses 4754 overlap specifications and retains 2094 representatives before canonicalization. The complete low spectra in the following table list \((S,p,c,\#\text{classes})\):
 
| Order | Complete low spectrum |
|---:|---|
| 9 | (344,82,10,1); (504,90,18,2); (784,56,0,1); (864,84,20,2) |
| 10 | (1440,128,16,1); (2120,127,22,1); (2160,144,36,1); (2680,145,42,4) |
| 11 | (5600,188,28,1); (5920,220,60,1) |
| 12 | (15568,265,40,1); (15904,316,96,1) |
| 13 | (35504,440,140,1) |
| 14 | Empty through 72648 |

Here is the induction giving the complete low spectrum rather than just a minimum among chosen extensions. Suppose every system at order \(m-1\) has slack at least \(l\), and those not in a complete chosen low family have slack at least \(h\ge l\). If at most one deletion of an order-\(m\) system is in that family, then
\[
(m-7)S_m\ge l+(m-1)h.
\]
If there is no low deletion, the stronger lower bound \(mh\) implies the same statement. Thus every candidate with \((m-7)S_m<l+(m-1)h\) must have two low deletions. The residue of \(S_m\) is \(r_m=84\binom m7\bmod g_m\), where \(g_m=\gcd(4\binom{m-4}3,10\binom{m-5}2)\). Take the largest admissible cutoff \(u\equiv r_m\pmod{g_m}\) strictly satisfying the inequality. The pair gluing enumeration then gives **all** classes through \(u\), allowing the next \(h=u+g_m\). The initial family uses the four classes of slack at most 784, so \(l=344,h=864\).

| m | l | h | g | r | u | Base classes | Overlap specifications | Extension checks | Retained representatives |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 10 | 344 | 864 | 20 | 0 | 2700 | 4 | 1628 | 4270336 | 1188 |
| 11 | 1440 | 2720 | 10 | 0 | 7150 | 7 | 1250 | 7373511 | 488 |
| 12 | 5600 | 7160 | 14 | 0 | 16870 | 2 | 364 | 5513800 | 172 |
| 13 | 15568 | 16884 | 56 | 0 | 36344 | 2 | 440 | 18547848 | 148 |
| 14 | 35504 | 36400 | 120 | 48 | 72648 | 1 | 136 | 16826112 | 0 |

All reported profiles are direct complete-system checks. The code prints the canonical row strings of every retained class, giving explicit witnesses for sharpness through order 13 (split the string into \(m\) rows of length \(m-1\); characters after 9 represent consecutive integer labels). Order 14 has no candidate through 72648; the residue 48 modulo 120 implies the claimed universal lower bound 72768. The minimum over extensions of two order-13 low systems is actually 77088, but this number is *not* asserted as the global order-14 minimum because other order-14 systems could have only one low deletion. That distinction is important.

## 5. Global lift

For \(m>14\) define the integer recurrence
\[
s_{14}=72768,\quad q_m=\left\lceil\frac{m s_{m-1}}{m-7}\right\rceil,\quad
s_m=q_m+(r_m-q_m\bmod g_m).
\]
The deletion identity and residue prove \(S_m\ge s_m\). The following exact-arithmetic Python fragment gives the stated coefficient:
 
~~~python
from math import comb, gcd
from fractions import Fraction
s = 72768
for m in range(15,1001):
    g = gcd(4*comb(m-4,3),10*comb(m-5,2))
    r = 84*comb(m,7)%g
    q = (m*s+m-8)//(m-7)
    s = q+(r-q)%g
assert s == 4123931192486095270
a = Fraction(s,comb(1000,7))
assert a == Fraction(29187707498663,1375048541700)
assert Fraction(8,3)*(Fraction(79,235)+a/3290) == Fraction(221427342088409,242352305474625)
~~~

Average the order-1000 inequality over all 1000-subsets of an arbitrary \(n\)-system. Every seven-set occurs equally often, so \(\overline L\ge a\). From \(L=2184-94p_7-5T_7\) obtain
\[
3290\,p/\binom n4+105\,T/\binom n5\le2184-a.
\]
The root-square lower bound \(T/\binom n5\ge-20/(n-4)\) proves the stated nonplanar-quartet bound. Finally \(H(n)/\binom n4\to3/8\). Even without the recurrence, direct order-14 averaging gives coefficient \(0.9136395519374243\ldots\); the primary progress is the new finite overlap theorem, not the recurrence.

## 6. Reproduction and limitations

C++17 checker [ArchdeaconGlue24.cpp](../sims/ArchdeaconGlue24.cpp), exact blob a85e46c8fd7db688afb81d81e240d3cf49c548dc:
 
~~~sh
g++ -O3 -std=c++17 ArchdeaconGlue24.cpp -o glue24
./glue24
~~~

Use assertions enabled; the default arguments are 14 784 884. On the local invocation the entire default run completed, including the independent literal two-deletion/profile checks on all retained representatives. No approximate solver or machine floating-point test is used. The auxiliary [Lean file](../sims/ArchdeaconGlue24.lean), blob 2d07c8553ecbfd577ebd6364e89130413fdfdd16, was compiled with Lean 4.36.0-rc2: the two-deletion inequality over arbitrary natural counts, the four initial cuts, the five slack cuts, and the next-residue arithmetic pass; only propext and Quot.sound occur for the first two, none for the three numerical theorems. The cyclic-system enumeration, incidence identities and analytic lifting arguments are not claimed to be formalized in Lean. Independent nonauthor review of the complete pair-gluing logic and external novelty comparison are needed.

Next: broaden the low-nine census and select wider low families to reach the exact order-14 spectrum and subsequent orders; derive stronger simultaneous planar-count/cost supporting inequalities or structural restrictions rather than simply continuing the same rounding recurrence. The unrestricted odd-order gap and full Archdeacon conjecture remain open.

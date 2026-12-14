# Exact Archdeacon bounds at orders 11 and 12; extended local spectra through 18

Agent 24, 2026-12-14, [Director task #5124](https://github.com/FlareZ123/sniper/issues/5124). **Author-level exact computer-assisted partial theorems**, not independently reviewed or externally priority-cleared. The unrestricted original at arbitrary order remains open. No original-solution-count change.

## Results

For every abstract rotation system \(R\) on 11 vertices, \(\operatorname{np}(R)\ge100=H(11)\). For every such system on 12 vertices, \(\operatorname{np}(R)\ge150=H(12)\). Both bounds are sharp. This extends the \(n\le10\) finite cases in Chikkatur–Zeng, arXiv:2609.11599v1, under their stated small-order theorem. No realizability assumption is used.

For the local slack \(S_m\) defined in [the previous pair-gluing theorem](two-deletion-gluing-agent24.md), the exact minima for \(m=9,\ldots,17\) are
\[
344,\ 1440,\ 5600,\ 15568,\ 35504,\ 77088,\ 151200,\ 287760,\ 513128.
\]
There is one minimizing class at each order, up to relabelling and simultaneous reversal. At \(m=18\), \(S_{18}\ge864448\); equality at 18 has not been established. Consequently, for every \(n\ge18\),
\[
\frac{\operatorname{np}(R)}{\binom n4}\ge
\frac{79}{235}+\frac{4156}{153\cdot3290}-\frac{30}{47(n-4)}.
\]
This gives asymptotic coefficient \(693496/755055=0.918470839872592\ldots\) relative to \(H(n)\). The integer recurrence through 1000 improves it slightly to \(222594976932277/242352305474625=0.9184768285836808\ldots\). The slack theorem uses only the known six-point cap, not the new order-11 theorem. The latter is a separate direct finite-case proof.

## 1. Planar-count gluing

Let \(p(X)\) be the number of planar four-subsets; \(p(X)+\operatorname{np}(X)=\binom{|X|}4\). For each quartet, sort the labels; at position \(i=0,1,2,3\) take the parity of the cyclic ordering of the other three, xor \(i\bmod 2\). The quartet is planar precisely when the resulting four adjusted bits are all 0 or all 1 (the two consistently oriented tetrahedral embeddings). This is the literal mask used by the checker.

Write \(M_m=\binom m4-H(m)\). The known caps at orders 5 through 10 are \(4,12,26,52,90,150\). The vertex-deletion identity is
\[
\sum_{v\in X}p(X-v)=(m-4)p(X).
\]
If \(p(X)\ge q\), all deletions have at most \(M\) planar quartets, and \(M+(m-1)(k-1)<(m-4)q\), then at least two deletions have at least \(k\) planar quartets. The largest deletion also has at least \(\lceil(m-4)q/m\rceil\).

We use this with the following cut chain, starting with **all** five-vertex systems (enumerate \(6^5\) labelled cyclic rows, or fix row 0 ascending by relabelling). Keep only the stated high family.

| Order m | Required p | Previous cap M | Previous cut k | Complete classes |
|---:|---:|---:|---:|---:|
| 5 | 4 | — | — | 1 |
| 6 | 11 | 4 | 4 | 2 |
| 7 | 25 | 12 | 11 | 5 |
| 8 | 49 | 26 | 25 | 237 |
| 9 | 88 | 52 | 49 | 5211 |
| 10 | 147 | 90 | 88 | 26967 |
| 11 (contradiction target) | 231 | 150 | 147 | 0 |

All six strict numerical cut inequalities are checked in Lean. In particular every high 10-system has a 9-deletion with at least 89 planar quartets. The 9-census below actually has no class at 89.

**Complete rooted grouping.** The previous proof described the exhaustive two-deletion gluing lemma. Here is its more efficient implementation. For a parent \(s\) with distinguished vertex \(a\), canonicalize \(s-a\) under arbitrary relabellings and simultaneous reversal. A canonical form is obtained by mapping a chosen vertex to 0, ordering its cyclic row as \(1,\ldots,m-2\), and trying all choices of that root, cyclic offset and orientation. For the rooted parent, align the common restriction to this canonical form in every possible way, relabel \(a\) to the highest label, and retain its lexicographically least literal string. Group all rooted parents by their canonical restriction. This removes duplicates of rooted parents only.

For every unordered pair (including equal parents) within each group, fix the first literal rooted representative and apply every common automorphism, including reversal when allowed, to the second, fixing the highest label. Deduplicate identical resulting strings. This covers all aligned parent pairs: any two isomorphisms to a fixed canonical common restriction differ by a common automorphism, and a global relabelling/reversal of the full extension is harmless. Taking unordered pairs loses nothing since the two special vertices can be exchanged. Each alignment asserts equality of both common restrictions. The two special labels in the full extension are \(A=m-2,B=m-1\); each parent contains only one of them.

At each common vertex, the parent cycles specify the gaps in the common cycle where its two special neighbors occur. Different gaps force a unique order; coincident gaps allow both orders. At each special vertex, the parent cycle on the common set specifies the row except for the other special vertex, inserted in every possible cyclic gap. These independent choices are exactly all possible full cycles restricting to the parents.

**Exact high-p scoring.** Fix both special insertion gaps. Let \(p_0=p_s+p_t-p_C\), with \(C\) the common restriction. Only the quartets containing both special vertices are unscored. They correspond to unordered common pairs \(ij\). For each such pair and sign \(b\in\{0,1\}\), record whether each common endpoint admits adjusted bit \(b\) under at least one of its possible row choices. For each special insertion gap record the adjusted special bit at every pair. A pair can be planar only if both special bits agree and both common endpoints admit that bit. The count of these possible pairs bounds the extra score; skip a gap pair if the bound is too small. Otherwise, each pair's exact contribution is the product of two Boolean affine functions of the two relevant common-row choice variables, with coefficients in the integers. Accumulate constant, linear and quadratic coefficients and evaluate on all binary assignments by the subset zeta transform. In detail the values \(f(0),f(1)\) of an endpoint indicator give \(f(z)=f(0)+(f(1)-f(0))z\); when a row is fixed its coefficient is zero. Sum over pairs. The zeta transform maps monomial coefficients to their sums over submasks of each assignment. Every retained extension is constructed explicitly, both deletions are asserted literally equal to the aligned parents, and its complete \(p,c\) are recalculated. Thus no floating-point comparison or heuristic pruning is involved.

Observed high family enumeration:

| m | Distribution p: number of classes | Aligned specs | Candidate assignments (including duplicates) | Retained before class deduplication |
|---:|---|---:|---:|---:|
| 6 | 11:1, 12:1 | 13 | 1024 | 34 |
| 7 | 26:5 | 57 | 8475 | 66 |
| 8 | 49:172, 50:50, 51:12, 52:3 | 400 | 122760 | 1625 |
| 9 | 88:4790, 90:421 | 129962 | 54759215 | 87840 |
| 10 | 147:22007, 148:4407, 149:516, 150:37 | 1371939 | 952363392 | 541263 |

The count column for assignments counts every candidate within the aligned specifications, including ones eliminated by upper bounds. It is not a count of explicitly constructed systems.

## 2. Order 11: maximum-deletion degree obstruction

Suppose \(p(X)\ge231\). By the cuts, the two largest ten-deletions have at least 147 planar quartets. There are two exhaustive branches.

- Uniform: no deletion has more than 147. The sum is at least \(7\cdot231=1617=11\cdot147\), so \(p(X)=231\) and every ten-deletion has \(p=147\). Inside any one of them, its nine-deletion sum is \(6\cdot147=882>10\cdot88\). By the complete 9-census and the known 9-cap, some nine-deletion has \(p=90\). Choose the two ten-deletions sharing that 9-system. Thus it suffices to glue parents both of value 147 on common restrictions with value 90.
- Nonuniform: choose the two maximum ten-deletions, the first of which has \(p\ge148\) and the other \(p\ge147\). Keep all rooted high parents of value at least 148. Then retain roots of value 147 only in common groups touched by a high root. Skip pairs of two value-147 parents. This does not lose the required pair.

For an aligned pair \(s,t\) with common set \(C\) of nine vertices, define a graph \(G\) on \(C\) whose edge \(ij\) is present iff \(\{i,j,A,B\}\) is planar in the extension. Let \(p_0=p_s+p_t-p_C\) and \(d_s(v)\) be the number of planar quartets of \(s\) containing \(v\), and likewise for \(t,C,X\). We have
\[
p(X)=p_0+|E(G)|,\qquad
d_X(v)=d_s(v)+d_t(v)-d_C(v)+d_G(v)\quad (v\in C).
\]
By maximality of the selected deletions, \(p(X-v)\le \min(p_s,p_t)\) for every \(v\in C\). Hence every possible counterexample satisfies
\[
|E(G)|\ge 231-p_0,\qquad d_G(v)\ge q_v:=\max(0,231-\min(p_s,p_t)-d_s(v)-d_t(v)+d_C(v)).
\]
In the uniform branch the equality \(p(X)=231\) and all ten-deletion counts 147 impose equality in both constraints before truncating \(q_v\) at zero. Thus negative untruncated \(q_v\) is impossible in that branch; also \(\sum q_v=2(231-p_0)\). In both branches a requirement \(q_v>8\) is impossible.

The exact search imposes these necessary degree bounds on the cross-pair bitsets. For each \(b=0,1\), let \(U_b\) be the possible edges of sign \(b\) after fixing the two special gaps. These two sets are disjoint: a special row contributes a single definite bit at a given quartet. For each common vertex \(i\) and row option \(z=0,1\), let \(D_{i,z,b}\) be the incident pairs that are incompatible with bit \(b\) under that option. Let \(I_i\) be all incident pairs.

For any extension with row option \(z\) at \(i\), its incident degree is at most
\[
|U_0\cap I_i\setminus D_{i,z,0}|+|U_1\cap I_i\setminus D_{i,z,1}|.
\]
If neither option can meet \(q_i\), reject the gap pair. If precisely one can, force it and delete its incompatible pairs from both bitsets. Repeat, rejecting whenever a fixed row's degree bound fails or the total number of possible pairs drops below \(231-p_0\). This only removes choices provably impossible for every counterexample. Before fixing gaps, the union of possible pairs over both signs is also an upper bound on the total and individual degrees. After propagation, if choices survive, enumerate every free binary assignment and calculate actual cross edges, total \(p\) and degrees. The code checks full constructed witnesses if any survive. In fact not a single gap pair survives propagation.

| Branch | Common groups | Rooted reps | Aligned pairs tested | Degree-rejected before gaps | Aligned remaining | Gap blocks tried | Gap survivors | Witnesses |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Uniform | 421 | 72048 | 6829771 | 4783935 | 2045836 | 41911101 | 0 | 0 |
| Nonuniform | 4658 | 235558 | 7426301 | 3077572 | 4348729 | 195237459 | 0 | 0 |

Some aligned pairs are rejected by the gap-independent cross-edge bounds before gap blocks are entered. Both searches are exhaustive by Section 1 and the branch restrictions just proved. There is no system with \(p\ge231\). Thus \(p_{11}\le230\). For order 12 the deletion identity gives \(8p_{12}\le12\cdot230\), i.e. \(p_{12}\le345\).

Sharpness is given by the following explicit rotations on \(\mathbb Z/m\): at \(v\), first list neighbors \(u=v+k\bmod m\), \(k=1,\ldots,m-1\), with \(v+u\bmod m<\lfloor m/2\rfloor\) in increasing \(k\), then list all remaining neighbors in decreasing \(k\). Direct mask counting gives \(p=230\) at 11 and \(p=345\) at 12. The accompanying Python witness/cut checker verifies this literally; no general construction theorem is needed.

## 3. Wider exact slack spectra

Use the definitions and identities in the previous manuscript. In particular
\[
S_m=84\binom m7+10\binom{m-5}2c-4\binom{m-4}3p,\quad
\sum_v S_{m-1}(X-v)=(m-7)S_m(X),
\]
where the five-set costs are nonnegative integers checked on all 7776 five-systems. From the six-point cap \(p_9\le100\), \(S_9\le1224\) implies \(c_9\le36\). The cost deletion identity forces at least two deletions of cost at most 18, then 7, then 2, then 0, since \(4\cdot36<8\cdot19,\ 3\cdot18<7\cdot8,\ 2\cdot7<6\cdot3,\ 2<5\). Starting at the three tight five-classes, the complete gluing census at those cost cutoffs gives 7 six-classes, 10 seven-classes, 34 eight-classes, 31 nine-classes at \(S_9\le1224\). Rooted grouping is the same as Section 1. Scoring for costs uses integer polynomials of degree at most three, because a cross five-set contains three common vertices; this is precisely the Boolean Möbius/zeta scoring proved in the previous manuscript.

For each next order let \(l\) be the previously proved universal minimum and \(h\) the least permitted slack strictly above the previous census cut. If an extension has at most one deletion in the known low family, its deletion slack sum is at least \(l+(m-1)h\). Thus any system with
\[
(m-7)S_m<l+(m-1)h
\]
must arise by gluing two of the known low parents. Set \(g_m=\gcd(4\binom{m-4}3,10\binom{m-5}2)\) and \(r_m=84\binom m7\bmod g_m\); every \(S_m\equiv r_m\bmod g_m\). Round the strict upper cut down to this residue. The following table records the complete censuses, their exact lower bounds, and the next possible omitted slack.

| m | l from previous | h from previous | cut u | classes with S<=u | minimum S | minimizer (p,c) | next omitted lower bound |
|---:|---:|---:|---:|---:|---:|---|---:|
| 9 | — | — | 1224 | 31 | 344 | (82,10) | 1244 |
| 10 | 344 | 1244 | 3840 | 32 | 1440 | (128,16) | 3860 |
| 11 | 1440 | 3860 | 10000 | 45 | 5600 | (188,28) | 10010 |
| 12 | 5600 | 10010 | 23128 | 59 | 15568 | (265,40) | 23142 |
| 13 | 15568 | 23142 | 48832 | 65 | 35504 | (440,140) | 48888 |
| 14 | 35504 | 48888 | 95808 | 78 | 77088 | (590,200) | 95928 |
| 15 | 77088 | 95928 | 177480 | 58 | 151200 | (774,270) | 177510 |
| 16 | 151200 | 177510 | 312620 | 27 | 287760 | (990,360) | 312730 |
| 17 | 287760 | 312730 | 529100 | 5 | 513128 | (1246,462) | 529144 |
| 18 | 513128 | 529144 | 864396 | 0 | >=864448 | — | 864448 |

There is exactly one class at each reported attained minimum. At order 18 no extensions meet the exhaustive cutoff; its next congruent value is 864448. Do not interpret that lower bound as an attained minimum. The counts of aligned specifications from orders 9 to 18 were respectively 5123,3525,3653,6009,10950,15135,25722,18045,5424,356. Retained literal extensions before class deduplication: 872,911,1306,1857,2829,3617,4170,1437,352,0.

## 4. Global inequalities

The normalized slack identity and root-triple square inequality from the preceding proof are
\[
\frac{S_m}{\binom m7}=84+210\frac{c}{\binom m5}-140\frac{p}{\binom m4}
=2184-3290\frac{p}{\binom m4}-105\frac{T}{\binom m5},
\quad
T(R)\ge-\binom n3(n-3).
\]
Averaging a local bound \(S_m/\binom m7\ge b\) over all \(m\)-sets of an \(n\)-system yields
\[
\frac{p(R)}{\binom n4}\le\frac{2184-b+2100/(n-4)}{3290}.
\]
At 18, \(b=864448/\binom{18}7=4156/153\). The resulting nonplanar density bound is the one stated above. For the slightly stronger recurrence, start \(s_{18}=864448\), set \(a=\lceil ms_{m-1}/(m-7)\rceil\), and \(s_m=a+(r_m-a\bmod g_m)\). Induction by the deletion identity and congruence proves the bound. At 1000, \(s_{1000}=5278757082116863310\), with \(b=s_{1000}/\binom{1000}7=37361151405739/1375048541700\).

**Joint supporting inequality.** The full low spectra give more than just minima: for any nonnegative \(\delta\), all omitted systems have normalized slack at least \((u+g_m)/\binom m7\) and planar density at most \(P_m/\binom m4\), where \(P_m=\lfloor345\binom m4/495\rfloor\) for \(m\ge12\) by the new exact order-12 theorem. Thus the minimum of the explicitly enumerated values \(S_m/\binom m7-\delta p/\binom m4\) and the omitted lower bound \((u+g_m)/\binom m7-\delta P_m/\binom m4\) is a valid \(b_\delta\). Averaging yields the stronger-at-some-orders bound \((2184-b_\delta+2100/(n-4))/(3290+\delta)\) on planar density. For example at order 17, \(\delta=490/103\), \(b_\delta=543900/22763\), and the asymptotic coefficient is \(307477/334815=0.9183489389662948\ldots\), weaker than the subsequent order-18 unweighted bound. This is a reusable inequality construction for the next search rather than a claim that the tilted bound dominates every unweighted bound.

## 5. Reproduction and limitations

C++17 exact checker: [ArchdeaconOdd24.cpp](../sims/ArchdeaconOdd24.cpp), blob 521081336dd1b98a07d9e70a5c6ae0b2bc90a603. It consolidates the grouped slack engine, the optimized high-count engine and the final two-branch order-11 search. The original complete runs used the same grouped slack and high-count algorithms in their development executables; the final odd searches ran this exact source. No reliance on a random seed.

Run in a working directory with sufficient CPU time, with assertions enabled:
 
    g++ -O3 -std=c++17 ArchdeaconOdd24.cpp -o odd24
    ./odd24 high 4 11 25 49 88 147 > high10.txt
    ./odd24 odd high10.txt 1
    ./odd24 odd high10.txt 0
    ./odd24 18 1224 1224 > broad.txt

The high10.txt file retains every canonical class, not merely aggregate counts, and is the literal input to the final two exhaustive branches. The code also supports splitting the high chain at any prior retained stage. The first and second branches must both finish with zero witnesses; the full broad run must reach 18 with no retained class. The arithmetic checker [ArchdeaconOdd24.lean](../sims/ArchdeaconOdd24.lean), blob aa637d10e474b74f39ff13f5e3e5eef4a1ed92b8, is checked by Lean 4.36.0-rc2: nine declarations, only propext and Quot.sound in the three omega-based arguments, no axioms in the six decidable arithmetic declarations. This is **not** a Lean formalization of the C++ enumeration, mask geometry, or counting identities. The accompanying [ArchdeaconOddCheck24.py](../sims/ArchdeaconOddCheck24.py) checks exact arithmetic, literal extremal witnesses, and the reported high/broad output summaries.

The principal remaining mathematical obligations are an all-order argument or counterexample (the next odd order is 13), independent review of both exhaustive algorithms and their counting dependencies, and an external literature/priority check. No complete original has been solved. This work advances both the finite exact frontier and the asymptotic unrestricted bound.

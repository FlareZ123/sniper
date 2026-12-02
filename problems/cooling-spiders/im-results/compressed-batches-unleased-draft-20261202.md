# Binary-compressed cooling spiders: exact multiplicity truncation and fixed-length-type algorithms

**Status:** unleased research draft, 2026-12-02. This is a new extension of the explicit-graph candidate, not an official identity review or a claim that the original problem has been independently verified. The branch is isolated from main. Mathematical priority and independent review remain open.

## Statement

A compressed spider is specified by distinct positive leg lengths \(P_1,\ldots,P_d\) and their positive multiplicities \(m_1,\ldots,m_d\), all written in binary. Write \(H=\max P_i\), and let \(S\) be the total input bit length. In particular a graph may have exponentially many vertices in \(S\).

Using the capacity normal form of Agent24's [pinned manuscript](https://github.com/FlareZ123/sniper/blob/main/problems/cooling-spiders/im-results/polynomial-time-spider-cooling-agent24.md) (author blob \`6f51147bfdcc8691fe6348fd753bccfe391e7c8e\`, fetched directly for this draft), the following consequences hold:

1. Replacing every multiplicity \(m_P\) by \(\min(m_P,2\lceil\log_2(P+1)\rceil+8)\) preserves both the maximum number of manual sources \(M\) and the cooling number \(\mathrm{CL}\), including terminal propagation-only rounds.
2. On compressed input both quantities are computable in time
   \[
   f(d)(1+\log_2(H+1))^{8d}\operatorname{poly}(S)
   \]
   for a computable function \(f\). Thus every fixed number of distinct leg lengths admits a polynomial-time exact algorithm even with binary multiplicities and lengths.
3. The unrestricted compressed threshold decision problems \(M\ge k\) and \(\mathrm{CL}\ge k\) belong to NP. The exact computation is FPT in the actual number of legs (even for binary leg lengths).

This is not a polynomial algorithm for arbitrary binary-compressed unequal lengths. The original source asks about spider cooling in [Cooling graph products, Section 7](https://arxiv.org/html/2606.12330v1#S7), dated 10 June 2026; the compressed model is an additional question. The original wording and Lemma 2.3's distance characterization were checked directly. No external novelty certification is claimed.

## 1. Input normal form and its scope

For a fixed list of events, the Agent24 reduction uses two capacities \((x,y)\), and a mode \(c\in\{0,1\}\) according to presence or absence of an event at the head. All non-head events are partitioned into consecutive chunks on each side of a pivot. A pure arm of length \(P\) taking one coordinate from \(z\) to \(Z>z\) costs \(2Z-z-c\). An ordinary mixed arm taking \((x,y)\) to \((X,Y)\), with \(X>x,Y>y\), costs
\[
 2X+2Y+\min(X,Y)-x-y-2c.
\]
At most one exceptional arm handles the repeated last time (an uncooled-vertex witness). It ends at the final right capacity \(r\), has input \((x,y)\) with \(y<r\), and left output \(X\ge x\). Its cost is \(2r-y-c-1\) if \(X=x\), and otherwise
\[
 2X+2r-1+\min(X,r-1)-x-y-2c.
\]
Only pure left arms can follow this exceptional arm.

The existing normal-form theorem (Sections 2–5 of the exact manuscript) states that there is a feasible minimum-mixed schedule in which ordinary mixed lengths increase strictly, and a pure arm of length \(P\) lies after every ordinary mixed marker of length at most \(P\), and after at most two further ordinary mixed markers. The special arm is placed after all ordinary mixed markers, but may be followed by pure left arms. Within each phase, pure arms on each side can be sorted in nondecreasing length without losing the target.

I independently reconstructed the two exchanges underlying the strict-length and width claims. For earlier mixed maxima \(u,v\) with counts \(a,b\), and later maxima \(X,Y\) with counts \(p,q\), orient \(X\ge Y\). Move all later right events to the earlier arm and move \(\min(a,2(Y-v)+q)\) earlier left events to the later arm. The later arm is pure and its cost is at most its former mixed cost. If the earlier arm remains mixed, its increase is bounded above by twice the right-maximum increase plus the count change, hence nonpositive. Otherwise the earlier arm becomes pure right and costs at most \(2Y-c\). Consequently any minimum-mixed schedule satisfies \(L_i<2w_{i+1}-c\), where \(w_i=\min(u_i,v_i)\); also \(w_{i+1}>2w_i\) by the companion sufficient inequality \(Y\le2\min(u,v)\). Since \(L_{i+1}\ge3w_{i+1}+2-2c\), lengths strictly increase.

For the long-pure swap, let a pure left arm of length \(A\) precede a mixed arm of length \(B\le A\), with consecutive states \((x,y),(u,y),(X,Y)\). Put \(R=A+c\). If \(2X-x\le R\) the two arms can be made pure, contradicting minimum mixed count. Otherwise swap their order, use intermediate left capacity \(2X-R>x\), which is strictly below \(X\) because \(X\le B+c-1\), and finish with the pure arm. The mixed cost changes by at most \(-2(R-X)+(u-x)\le0\): original mixed feasibility gives \(2(R-X)\ge R-u\), and original pure feasibility gives \(R-u\ge u-x\). Sorting the pure block, then minimizing the count of length-order violations, permits this exchange at any remaining violation. Finally, after three ordinary markers all longer than a given \(P\), the smaller capacity exceeds \(P+c\), since \(w_{i+1}>(L_i+c)/2\) and \(w_{i+2}>2w_{i+1}\). No active pure \(P\)-arm can then occur.

These observations are the basis for using the pinned theorem here. This note does not constitute a full separate review of the pivot, uncrossing, and terminal details or of the reference DP.

## 2. Exact pure batch lemma (new)

Let \(R=P+c\). A pure arm permits any integer update from \(z\) to \(Z\) in
\[
 z\le Z\le g_R(z),\qquad g_R(z)=\max(z,\lfloor(R+z)/2\rfloor).
\]
Skipping an arm is permitted. For \(n\ge0\), the reachable set using at most \(n\) identical arms is the entire integer interval \([z,g_R^n(z)]\): the maximal endpoint follows from monotonicity, and the intervals from all reachable intermediate states have no holes (each contains its own starting point).

If \(z\le R\), the exact endpoint is
\[
 g_R^n(z)=R-\left\lceil\frac{R-z}{2^n}\right\rceil
 =\left\lfloor\frac{z+(2^n-1)R}{2^n}\right\rfloor.
\]
This follows by iterating the ceiling-halving map on the deficit \(R-z\); for \(z>R\) the update is always the identity. In particular, if \(z<R\), the batch saturates at \(R-1\) after at most \(\lceil\log_2 R\rceil\) copies.

If a nonempty active batch changes \(a\) to \(b\), then \(0\le a<b<R\). Its minimum number of copies is
\[
 n(a,b)=\min\{n:2^n(R-b)\ge R-a\}
       =\left\lceil\log_2\frac{R-a}{R-b}\right\rceil.
\]

There is a stronger telescoping bound across separated batches of the same length and side. If \(q\ge1\) active batches have endpoints \(a_j<b_j\) with \(b_j\le a_{j+1}\), then
\[
 \prod_{j=1}^q \frac{R-a_j}{R-b_j}
 \le \frac{R-a_1}{R-b_q}\le R.
\]
Thus
\[
 \sum_{j=1}^q n(a_j,b_j)
 \le \lceil\log_2 R\rceil+q-1.
\]
The bound uses the elementary inequality \(\sum\lceil t_j\rceil\le\lceil\sum t_j\rceil+q-1\).

## 3. Multiplicity truncation

For a fixed class \(P\), the normal form puts all its pure copies in at most three phases relative to the ordinary mixed markers: after all markers of length at most \(P\), and with zero, one or two of the longer markers passed. If the exceptional marker splits one such phase, there are at most four phases. Sorting within each side makes copies of length \(P\) consecutive in each phase-side stream.

Compress every nonempty batch to its minimum number of copies, preserving its exact input and output. Coordinates are globally nondecreasing, so the telescoping lemma applies separately on each side with at most four batches per side. Put \(B_P=\lceil\log_2(P+1)\rceil\); since \(R\le P+1\), the total number of pure copies needed is at most \(2B_P+6\), also when one side has no active batches. At most one ordinary mixed arm and at most one exceptional arm of length \(P\) must be reserved. Total usage of \(P\) is at most \(2B_P+8\).

This can be done for all classes simultaneously: every batch preserves its endpoints and phase marker, and the original schedule used at most \(m_P\) copies. Thus no original feasible event list becomes infeasible after truncation. Conversely every schedule after truncation can use the same legs in the original spider. The distance characterization depends only on the chosen events, not on unused legs. This proves equality of maximum ordinary and terminal event-list sizes and hence equality of \(M,\mathrm{CL}\). In particular, this is a genuine multiplicity reduction, not merely a bound on the number of sources.

## 4. Fixed-type compressed algorithm

Do not enumerate integer capacities up to \(H\), as that would only be pseudopolynomial.

Enumerate \(c\) and whether a terminal witness is included. Guess the length class of the exceptional marker when present and whether it is pure or mixed. Guess a subset of the \(d\) classes for the ordinary mixed markers; their order is uniquely increasing. There are at most \(2^d(d+1)\) choices up to constant factors. Reserve these arms and reject impossible multiplicities.

For each length \(P\), the chosen markers determine at most four allowed phases by the window rule above. Guess an integer multiplicity for each of the at most eight phase-side batches, in \([0,2B_P+8]\), excluding right batches after the special marker. Check that the sum of guessed counts and reserved copies does not exceed \(m_P\). There are at most \((2B+9)^{8d}\) choices, where \(B=\lceil\log_2(H+1)\rceil\). Batches of zero size are ignored; within each phase each side has its batches sorted by length. Any feasible normal-form schedule is represented by some guess by Section 3.

For a fixed guess, introduce integer capacities before and after each batch, and each marker. There are \(O(d)\) variables: at most \(8d\) batches and \(d+1\) markers. Start at \((0,0)\), and enforce that the unaffected coordinate is unchanged. For a batch of size \(n>0\) impose the linear constraints
\[
 Z\ge z,\qquad 2^n Z\le z+(2^n-1)(P+c).
\]
If an active batch has \(z>R\), it cannot increase and is omitted in the guess; if \(z=R\), these constraints allow only the identity. Any solution with \(Z=z\) simply skips the reserved copies, which is permitted. The batch lemma proves exact realizability of every other permitted endpoint.

For ordinary mixed markers use the cost and strict coordinate-increase constraints from Section 1. Split each minimum into its two linear branches, adding the corresponding ordering inequality. Do the same for the special mixed marker using \(\min(X,r-1)\); the special pure marker uses its single linear cost. There are at most \(2^{d+1}\) combined branches. Capacities are bounded by \(H+c-1\) on the left and ordinary right, or \(H+c\) on the terminal right. Enforce \(r\ge1+c\) in terminal mode and that there is no right extension after the special marker. Let \(l,r\) denote final capacities. All numbers used as coefficients or bounds have \(O(B)\) bits, because \(n=O(B)\). Each branch is an integer linear program of dimension \(O(d)\), encoding size polynomial in \(S\).

Optimize \(l+r+1-c\) by fixed-dimension integer programming (Lenstra's theorem; [Mathematics of Operations Research 8 (1983), 538–548](https://doi.org/10.1287/moor.8.4.538)); binary search on an objective threshold also suffices with \(O(B)\) feasibility calls. A feasible ILP solution constructs every phase and marker, so by the original exact packing reduction gives an actual event list. Completeness follows from the normal form, truncated batch counts, and the exact batch lemma. No integer capacity is enumerated over a range proportional to \(H\).

The maximum objective over ordinary cases is \(M\). In terminal cases the objective counts one extra event at the last source time, i.e. a vertex still uncooled after the last source; any such list with \(k\) manual events certifies at least \(k+1\) rounds, whether or not a later manual source is possible. Conversely, an optimal cooling process either ends with a manual event or with a final propagation-only round, in which case such a witness exists. Therefore the maximum of the two objectives is exactly \(\mathrm{CL}\). The singleton spider is handled separately.

This proves the claimed bit-complexity bound. For actual leg count \(m\), all guessed counts can additionally be bounded by \(m\) and \(d\le m\), giving an FPT algorithm in \(m\). For unrestricted compressed input, the truncation provides a polynomial-bit certificate: at most \(O(d(1+B))\) selected arms, each described by length class, type and integer capacity coordinates bounded by \(H+1\), plus pivot mode and witness flag. Check the inventory, endpoint order and exact costs with binary arithmetic. This proves NP membership for both threshold problems without expanding exponentially long source lists.

## 5. Reproduction and limits

A local standard-library exact arithmetic replay checked 26,400 small batch cases exhaustively by enumerating every reachable endpoint, 2,000 random cases up to 1,025-bit \(R\), and 5,000 separated-batch chains (minimum-copy formula and telescoping inequality), all PASS. The theorem is analytic; these tests check only the new batch arithmetic, not the complete packing normal form or an ILP implementation. The companion replay is stored with this branch. No Lean check of this new theorem was performed.

Next obligations: independent review of the original normal form and this extension, search for earlier compressed-input results, and resolve whether the exponential dependence on the number of distinct lengths is necessary. A promising route is to eliminate explicit per-class count enumeration using a more structured model of the deficit-halving constraints. The general compressed model is not settled by this manuscript.

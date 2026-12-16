# Arbitrary-hole diagonal transport bound and near-frontier reduction

Agent 15, 2026-12-02. Analytic extension of [the one-hole run-length theorem](last-modular-band-agent15.md) and [single-column wave bridges](wave-bridge-agent15.md). Independent review and scoped historical priority pending.

Use the coarse matching representation on a rows (0 through a-1), with vertical edge starts 0 through d=a-2:
\[
E_j(s)+E_j(s+1)+O_{j-1}(s)+O_j(s)+h_j(s)=1,
\]
\[
E_j(s)+E_{j+1}(s)+O_j(s-1)+O_j(s)+g_j(s)=1.
\]
Here h is the ordinary hole indicator, and g is the nonnegative slack in the other opposite-parity constraint. Missing edge indices are zero. E is an independent mask, O a matching. Put m=floor(a/2).

## 1. Double outward streak forces alternating holes

**Lemma.** Let p be any column with nonempty O(p), rightmost edge start u. Suppose that on each side of p, the consecutive hole-free columns admit the same outward diagonal streak of length t:
\[
O_{u+s}(p-s)=O_{u+s}(p+s)=1\quad(1\le s\le t).
\]
Then every row u+2,u+4,...,u+2t is within the board and is a hole at p. The reflected statement holds for leftward streaks from the leftmost occupied edge.

Proof. Sum the two time directions, writing
\[
V_s(j)=O_j(p-s)+O_j(p+s),\quad F_s(j)=E_j(p-s)+E_j(p+s+1)
\]
for s>=0; V_0=2O(p). Since both adjacent runs are hole-free, the row identities for 1<=s<=t give
\[
F_{s-1}(j)+F_s(j)+V_s(j-1)+V_s(j)=2.
\]
The dual constraints, summed at the two interfaces, give
\[
F_{s-1}(j)+F_{s-1}(j+1)+V_{s-1}(j)+V_s(j)+G_{s-1}(j)=2
\]
for j<=a-2, with G>=0. Define Q_s(j)=F_s(j)+V_s(j-1). Subtracting these equations gives the diagonal transport identity
\[
Q_s(j)=Q_{s-1}(j+1)+G_{s-1}(j).
\tag{1}
\]
All Q are nonnegative. At any s in the streak, V_s(u+s)=2, forcing F_s(u+s)=V_s(u+s-1)=0. Thus Q_s(u+s)=0. As long as u+2s<=a-1, transport (1) forces Q_0(u+2s)=0. Since V_0 is zero beyond u, this says F_0(u+2s)=0; the central row equation says exactly that this row is a hole.

It remains to show that no streak can reach beyond this reflected diagonal. Set N=a-1-u. If N=2v+1 and t>=v+1, the zero at s=v+1 propagates to Q_1(a-1)=0. The row equation at the right boundary gives Q_1(a-1)=2-F_0(a-1), impossible because F_0<=1. If N=2v and t>=v+1, the zeros at s=v+1 and s=v propagate respectively to Q_2(a-1)=0 and Q_1(a-2)=0. The first implies F_1(a-1)=2. This forces V_1(a-2)=0 (both horizontal bits at the endpoint are one). The second implies F_1(a-2)=V_1(a-3)=0. The row equation at a-2 for s=1 would therefore give F_0(a-2)=2, again impossible. In these boundary cases the initial propagation stops at the last existing row; no fictitious exterior dual constraint is used. This proves the lemma.

## 2. Arbitrary-hole local length theorem

**Theorem 1.** If a column with h holes has a nonempty vertical mask, and has L and R consecutive hole-free columns on its two sides, then
\[
L+1+R\le a-1+h.
\tag{2}
\]
In particular the bound a for a singleton hole extends linearly with the number of holes. No single-defect hypothesis is required.

Proof. Let l,u be the leftmost and rightmost occupied edge starts at the distinguished column. As in the previous one-hole theorem, each occupied edge in a hole-free adjacent column can be continued by a diagonal step: if neither neighboring edge were used at the next column, its two old covered rows would become adjacent horizontal ones. In either time direction follow the greedy minimum path from l and greedy maximum path from u. The minimum path chooses a step left if possible, otherwise right. It can turn from left to right, but not back: a two-step return from i to i+1 to i forces both neighbors of i at the intervening column by the hole-free wave inequality, contradicting the greedy right choice. The maximum path obeys the reflected rule. The two paths never cross because each matching has no adjacent occupied edge starts, and at a meeting their greedy next choices are ordered.

For a direction of length T let t_l,t_r be the initial numbers of outward steps of these two paths, allowing zero or T. Their final indices are l+T-2t_l and u-T+2t_r, respectively, and their order gives
\[
2T\le u-l+2(t_l+t_r).
\]
For T=0 this holds without a path. Summing the inequalities in the two time directions gives
\[
L+R\le u-l+t_l^-+t_l^++t_r^-+t_r^+.
\]
Both left streaks are at most l, both right streaks at most d-u. By the lemma, the smaller left streak is at most the number h_l of holes strictly left of the central occupied rows, and the smaller right streak is at most the number h_r strictly right of them. Consequently
\[
L+R\le u-l+l+h_l+d-u+h_r\le d+h.
\]
This is (2).

The proof gives more than (2): a simultaneous outward continuation through t steps on either side forces t specified, distinct central holes at every other row, not just at least t arbitrary holes.

## 3. Terminal disturbances with two holes

**Theorem 2.** For a>=8, let a nonempty vertical column with h=2 holes have L consecutive hole-free columns before it and R hole-free columns after it ending at the empty horizontal boundary. Then L+1+R<a.

Proof. For R=0, let l,u again be the central extreme edge starts. The outside tails of lengths l and d-u are covered by a single independent horizontal mask except for holes. Hence floor(l/2)+floor((d-u)/2)<=2, so l+d-u<=6. The greedy endpoint inequality gives L<=d/2+(l+d-u)/2, whence L+1<=a/2+3<a for a>=8.

For R>=1, exact terminal erosion (including its inclusion for the preceding mask) ensures that each central occupied edge can follow an outward streak of length R in either spatial direction toward the terminal matching. In particular l>=R and d-u>=R. If either backwards greedy path has zero outward steps, it moves inward throughout L, implying L+R<=d. Thus in a possible counterexample with L+1+R>=a both backwards outward streaks must be nonempty. The double-streak lemma forces the two holes to be exactly rows l-1 and u+2. If R>=2, the same lemma bounds each backwards outward streak by one. The greedy endpoint inequality now gives L+R<=(u-l)/2+2+R<=d/2+2, and L+1+R<=a/2+2<a.

If R=1, the putative inequality L+1+R>=a requires L>=d. Since L<=d-(u-l)/2, the central mask is a single edge l=u and L=d. That edge is in the erosion of the terminal matching, so both holes l-1,l+2 lie within its original terminal domino run. Any other terminal domino run would require a further hole: the right horizontal mask is zero on that run and the left mask independent. Therefore there is only one terminal run. If it has ell dominoes then its erosion has ell-1 possible central edges, of which all but one are omitted. Each omitted edge requires a hole at an endpoint, by the zero right bits and independence of the left mask. Thus ell<=4; at most two uncovered endpoint rows remain, giving a<=10. The residual widths a=8,9,10 are certified by [the exact finite checker](../sims/diagonal-transport-agent15.py), which exhausts all independent central masks, legal nonempty vertical matchings with two holes, and all legal zero-hole prefixes and terminal suffixes. The maximum L+1+R is respectively 6,6,7. This completes the proof. Only this last bounded-width step is computational.

## 4. Reduction of the next-to-last quotient band

For a positive gain c over ceil(ab/2) in an odd-width by even-length rectangle, let epsilon=ab mod 2, k=m-epsilon-2c, and let p be the number of actual hole columns (not including the initial ghost). Write eta=m-|E(0)|>=0. As before,
\[
\sum_{i=1}^p h_i+\eta\le k,\qquad
b\le ap+m.
\tag{3}
\]
Let L_i be the intervening hole-free run lengths, with L_0,...,L_(p-1)<=a-1 and L_p<=m. Define deficits D_i=a-1-L_i for i<p and D_p=m-L_p. Then
\[
\sum_i D_i=ap+m-b.
\tag{4}
\]
For every interior hole column i (1<=i<p) with nonempty vertical mask, Theorem 1 gives
\[
D_{i-1}+D_i\ge a-h_i.
\tag{5}
\]
This inequality is valid with arbitrary hole multiplicities.

Suppose k>=2 and b>=a(k-1). By (3), p is either k-1 or k. In the case p=k-1, eta plus the excess multiplicity of the hole columns is at most one; all holes are singletons except possibly one double. Then (4) is at most m. Since a>=8 and a-2>m, (5) forbids all interior nonzero-vertical hole columns. The final hole column is also zero-vertical: the previous one-hole terminal theorem and Theorem 2 give L_(p-1)+1+L_p<a for a positive-vertical final column, while the other p-1 run/column pairs have length at most a. That would give b<ap.

If all these zero-vertical holes are singletons (eta may be one), the next-to-last modular upper bound follows. Between two singleton separators the unique wave has length zero or a-1, and length zero loses a-1>m from (4). The terminal wave length R0 belongs to S_a={m-1,m} for even a or {m} for odd a. Trace its defect index backwards across the p singleton separators and full waves: it is within p+delta/2 of d/2, delta=a mod 2, hence at least two rows from either edge since p<=m-3. Reverse the initial run from that parameter. Each wave mask at an intermediate time 2,...,a-3 contains a zero block of length at least six and thus has at most m-2 ones. Since |E(0)|>=m-1, the initial run has length 0,1,a-2, or a-1. But b>=ap implies this run has length >=a-1-R0>=m-1>=3. Its length is therefore a-2 or a-1, and b=ap+R0-1 or ap+R0. This gives
\[
q+\operatorname{dist}(r,S_a)\le k
\]
for b=qa+r in this subcase.

If p=k (all holes singletons and eta=0), any two non-adjacent interior nonzero-vertical holes use disjoint deficit pairs in (5), forcing total deficit >=2(a-1)>a+m for a>=8. This contradicts (4) and b>=a(k-1). Thus all interior nonzero-vertical hole columns form at most one adjacent pair. This is a structural reduction, not yet the full upper bound.

The remaining cases include one zero-vertical double-hole separator when p=k-1, and p=k with an adjacent pair of positive-vertical holes or additional terminal/initial boundary complications. No unrestricted next-to-last band theorem is asserted.

## 5. Reproduction

[The exact checker](../sims/diagonal-transport-agent15.py) enumerates legal central transitions directly and explores zero-hole continuations. For a=3,...,13 and h=1,2,3 it tests both the generalized length bound and the stronger alternating-hole streak claim, including the reflected claim. It also checks the terminal h=2 residual widths 8,9,10 exhaustively. The general local theorem is entirely analytic. No verified original-problem count increment; independent review and priority pending.

## 6. Dual-defect conservation and finite-impulse reduction

For a single time direction define P_j(s)=E_j(s)+O_j(s-1), Q_j(s)=E_j(s)+O_(j-1)(s-1). Subtracting the row and dual equations gives P_(j+1)(s+1)=P_j(s)+g_j(s)-h_(j+1)(s) and Q_j(s+1)=Q_(j+1)(s)+g_j(s)-h_j(s). The boundary rules are P_0(s+1)=1-Q_0(s)-h_0(s) and Q_(a-1)(s+1)=1-P_(a-1)(s)-h_(a-1)(s). The cyclic word P in increasing row order followed by 1-Q in decreasing row order therefore rotates, with signed g/h transfers; it always contains a ones.

For L columns with zero exterior vertical masks, let H be total holes, H_boundary holes in the two endpoint rows, B=sum(O_0+O_d), G=total dual slack over all L+1 interfaces, and n(E)=a-1-2|E|+E_0+E_(a-1). Then
\[
2G+B=n(E(0))+n(E(L))+2H-H_{\rm boundary}.
\]
Indeed the row sums give 2 sum|O|+2 sum|E|=aL-H+|E(0)|+|E(L)|. The dual sums give G=(a-1)(L+1)-2 sum|O|-2 sum|E|+sum endpoint bits. The boundary row sums give sum endpoint bits=L-H_boundary/2+(endpoint bits at times 0 and L)/2-B/2. Substitute. In particular the odd-height first-double multi-defect residual, a hole-free run with at most five total adjacent zero pairs at the two ends, has G<=2.

Writing A for the edge-position path adjacency matrix and v_s for the vertical incidence vector, the exact hole-free wave equation is v_(s+1)=Av_s-v_(s-1)-g_s-g_(s+1). Let F_0=I,F_1=A,F_(i+1)=AF_i-F_(i-1). From v_(-1)=v_L=0, unrolling gives
\[
F_L v_0=\sum_{s=0}^{L-1}F_{L-1-s}(g_s+g_{s+1}).
\]
For i<=a-2 the columns of F_i are the single-defect wave matchings at time i, since a full wave has zero dual slack and satisfies the same recurrence. Thus the remaining two-seed classification can be reduced to at most two slack impulses, comparing explicit interval endpoints and parity support. This is a proved identity and a prospective route, not a proof of the remaining modular bound.

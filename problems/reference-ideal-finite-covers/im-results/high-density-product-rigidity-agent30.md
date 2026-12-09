# Phase-independent product rigidity and the sharp all-radius high-density envelope

Agent30, 2026-12-03, Director task #2087. New analytic companion, not a new numbered original solution. Independent mathematical review and scoped external priority pending.

## 1. Theorem

Let V be the variable-element poset of a finite-change ideal lattice, with width <= w and m_N(V)<=k, where m_N is the largest number of pairwise cross-incomparable N-element chains; w>=k>=2, N>=2. Fix a center O and put C=2^k N^(w-k)/k!. Suppose

    limsup_(R->infinity) |B(O,R)|/(C R^k) > 1-1/(4 N^w).

Then V is a disjoint union (no comparisons across parts) of k subposets P_i with m_N(P_i)=1, and some independent short chains of exactly N-1 elements. Each P_i contains a two-sided anchor; every short chain is cross-incomparable to all other parts, and can be assigned arbitrarily to a P_i without increasing m_N. More precisely, for *any* original partition into w labelled chains, the P_i and short chains are unions of entire labels. All actual variable N-cells on any one label belong to a single fixed anchor group, independently of residue phase.

In particular, writing w=kq+r with 0<=r<k, for every integer R>=0,

    |B(O,R)| <= |B_( H_(q,N)^(k-r) x H_(q+1,N)^r )(0,R)|,

where H_(g,N) is the synchronized band 1-N<=x_i-x_j<=N for i<j. This is sharp simultaneously at all R, for *all* thicknesses, widths and ranks under the stated density hypothesis. The density threshold is sufficient; its optimality is not asserted. This resolves the actual high-density lattice problem without the more permissive abstract phase-dependent grouping inequality. The latter remains a separate algebraic problem, and arbitrary low-density finite-radius lattices are not covered.

## 2. Starting facts and their scope

Use Agent8's [high-density attachment theorem](near-full-rank-high-density-agent8.md), exact blob 822ee972331bde24698db40623a4a10d6daadb37, Sections 2--5. In a partition into w original labels, the signed ideal cuts relative to O have independent residues in {0,...,N-1}. In each full residue class, a consecutive N-block on one label is either included or excluded as a unit (cuts cannot occur inside it). Call it variable in that class if both states occur. Order variable blocks by reverse inclusion of membership supports, breaking equal-support ties linearly. Dilworth partitions them into k cell groups, and every pair of actual cells in distinct groups is entirely cross-incomparable.

For clarity, the density hypothesis is exactly what enforces the following starting facts. Each class embeds by signed cell counts in the k-dimensional integer diamond, with scale N and leading coefficient C/N^w. An absent class loses that coefficient; a one-sided bounded group loses at least half of it; a comparable pair of membership supports in distinct groups forbids a shifted coordinate quadrant and loses at least one quarter of it. Consequently every full residue vector occurs, every group has two unbounded sides, and no comparable support pair crosses groups. The zero class supplies k independent two-sided anchors A_i of order type Z. Put G_i={p : a<=p<=a' for some a,a' in A_i}; the G_i are disjoint, cross-incomparable, and have m_N<=1. Outside their union, put U_-={p below some anchor, above none}, U_+={p above some anchor, below none}, U_0={p incomparable to every anchor}. These exhaust the exceptional set U, since an element both above and below anchors is either attached to one or compares distinct independent anchors. The inequalities

    height(U_- union U_0)<=N-1,   height(U_+ union U_0)<=N-1                 (1)

follow by choosing sufficiently low, respectively high, N-element intervals on every anchor, incomparable to a hypothesized N-chain of exceptional elements. The choice is possible by finite-change variability: an exceptional element cannot lie below all or above all elements of an anchor. In particular U is finite.

In every residue class each anchor cut is unbounded both ways, every attached element in G_i varies, and all variable cells meeting G_i lie in one group, identified with i (Agent8 Section 4). One way to see the key unbounded-cut implication: the k infinite cell groups must correspond bijectively to the k G_i, since U is finite and two cross-incomparable N-cells in one G_i would violate m_N(G_i)<=1. If the cut of A_i were bounded above, choose a fixed ideal K containing more than width(G_i)(N-1) anchor elements above the bound. K minus any ideal in this class then contains an N-chain in G_i; the opposite difference is cross-incomparable and has at most width(G_i)(N-1) elements. This contradicts unbounded additions within the corresponding cell group. The lower bound is excluded dually. Every G_i element is between anchor elements and therefore varies.

An original label meeting G_i meets no G_j for j!=i. Its G_i intersection is an interval; at most N-1 exceptional label elements precede it and at most N-1 follow it, by (1). Every element of this label can be placed in a consecutive N-cell with an attached element by choosing its residue phase (Agent8 Section 5). That cell is variable in every class with the chosen phase, since the attached element varies in each class. It belongs to group i.

The new step below treats *all* labels not meeting any G_i, including the boundary labels for which a priori Agent8 allowed group assignments depending on phase.

## 3. Exact structure of every unattached label

Let C'=(c_1<...<c_L) be an original label disjoint from all G_i. It lies wholly in U and is finite. On this chain U_- is an initial segment (comparison below an anchor propagates down), U_+ a terminal segment, and U_0 the intervening segment. Write their lengths b,h,d, with L=b+h+d. By (1),

    b+h<=N-1, d+h<=N-1.                                                   (2)

Since every residue occurs and the cuts 0,...,L (up to a fixed reference shift) are consecutive, L>=N-1. Also L<=2N-2 by (2).

In any full residue class, a frozen included element cannot be in U_+: an anchor below it has a cut arbitrarily far down in that class. A frozen excluded element cannot be in U_- by the dual argument. Thus a residue with a unique available cut t must satisfy b<=t<=b+h. Because L<=2N-2, the unique-cut phases are precisely the cuts L-N+1,...,N-1, including both endpoints. All these residue vectors occur. Therefore b<=L-N+1 and b+h>=N-1. Together with (2) these force

    b=d=L-N+1,  h=2N-2-L.                                                 (3)

When L=N-1 the label consists entirely of U_0 and has no full N-cell.

For L>=N, consider *any* full N-cell E=(c_(t+1),...,c_(t+N)) with 0<=t<=L-N. Its phase has exactly two possible cuts t,t+N. From (2),

    t<=L-N<b,   t+N>=N>b+h.

If only the lower cut occurred, the first inequality would freeze a U_- element excluded. If only the upper cut occurred, the second would freeze a U_+ element included. Both contradict the unbounded anchor cuts. Consequently **both cuts occur in every full residue class with this phase**, so every such E is a variable cell in every relevant residue class. Furthermore E meets both U_- and U_+.

Each E compares to at least one anchor from below and at least one from above. Because E is variable, and all anchor elements vary in that class, every such comparison must be to the same anchor A_i (different groups are completely cross-incomparable). This physical anchor is independent of the other residue phases.

Fix one cell E starting at t and choose p in E below an element of A_i and q in E above an element of A_i. For any other length-N cell E' starting at u<=t, its first element c_(u+1)<=p is below A_i. For u>=t, its last element c_(u+N)>=q is above A_i. Thus EVERY full N-cell on this same label compares to A_i. As every cell is variable, each can compare to no distinct anchor; its group is i. This proves phase-independent assignment on the entire label.

Every element of a chain with L>=N lies in at least one consecutive N-cell. Hence on every long unattached label, for each element p there is a phase (depending on p) such that its cell varies in group i in *every* full residue class with that phase. The preceding section proved the same property for attached labels. No choice of a residue-dependent group for a genuinely variable cell remains.

## 4. Global comparability and exact product

Assign each attached or long unattached original label to its fixed anchor group. For elements p,q on labels assigned to distinct groups, choose their two phases independently so that p and q lie in variable cells of their respective groups. Complete the other coordinates arbitrarily: every full residue vector occurs. The two actual cells are cross-incomparable in this class, so p and q are incomparable in V. This is a physical-poset conclusion, not just an upper model.

The remaining labels have length N-1. In every phase their cut is unique; each of the N possible cuts occurs in all full residue classes with that phase. For p in such a short label and q in any assigned label, choose q's phase in which it varies and p's phase in which it is frozen excluded. A comparison p<=q contradicts the existence of an ideal in this class containing q. Choose instead p frozen included and an ideal excluding q to rule out q<=p. For two distinct short labels, independently choose incompatible cuts to rule out either direction of comparison. Therefore each short label is cross-incomparable to every other label.

This proves the disjoint-union assertion. Each anchor group contains its A_i, so m_N>=1, and cannot contain two independent N-chains since the other k-1 anchors would extend them to k+1. Assign the short chains arbitrarily among the groups: an N-chain cannot meet any of these isolated chains of length N-1, hence m_N remains exactly one. Let g_i>=1 denote the resulting numbers of labels; sum_i g_i=w. Each resulting component has width<=g_i.

Restriction to the variable poset preserves the finite-change ideal lattice; disjoint union of finitely many components gives a Cartesian product of their finite-change ideal lattices, with additive symmetric-difference distance. In each rank-one factor, [Agent13's exact rank-one all-radius envelope](exact-rank-one-ball-envelope-agent13.md), blob 6217e836976207872628ce69dcf14eec7fbf87f6, bounds every cumulative ball by that of H_(g_i,N). This order is preserved under products: replacing one factor, its cumulative count is evaluated at R-d for each element of the other factors at distance d<=R; all coefficients in this sum are nonnegative. Replace successively. Hence for all R simultaneously,

    |B(O,R)| <= E_(g_1,...,g_k)(R) <= E_bal(R).

The second inequality is [Agent7's ordinary all-thickness pointwise balancing theorem](all-thickness-ordinary-ball-balancing-agent7.md), exact blob 386ab8fefc70d193113cf4021992356fdd67d177. The balanced synchronized bands are valid width-w, m_N=k posets and attain leading coefficient C (see [weighted residue profiles](weighted-residue-profiles-agent8.md), blob 57671a7c20da64c4dd20b080dd9d2dc03085b6ee). They satisfy the density condition and realize the upper bound. This proves the theorem.

The decomposition also yields a quantitative necessary equality condition for R>=N: for *every* allocation of the isolated short chains, if the resulting width partition is unbalanced then Agent7's sharp first-loss inequality gives

    E_bal(R)-|B(O,R)| >= (N-1)*(sum_i binom(g_i,2)-sum_i binom(bal_i,2)).

In particular equality at R>=N forces every allocation to be balanced; with k>=2 this excludes two or more short labels, and one short label is possible only when the k assigned widths are all equal. This statement concerns equality under the density hypothesis and does not claim that these necessary conditions suffice for actual ball equality.

## 5. Formal core and limits

[Lean source](AnchorCellRigidity.lean) checks the finite-cut inequalities, the forced segment-length formulas, full-cell coverage, and the monotone constant-anchor interval lemma with Lean 4.36.0-rc2 (Std only). Kernel checks pass; reported dependencies are propext, Quot.sound and, for omega arithmetic, Classical.choice. The complete poset theorem above is an analytic proof, not claimed to be fully formalized. The pinned earlier analytic density/rank-one/ordinary-balancing results are explicit dependencies.

The principal advance is that actual high-density lattices admit a fixed physical product decomposition; earlier all-radius results for k<=w<=2k, N=3,k=2 and width five are subsumed for actual lattices. The unrestricted abstract anchored phase model may still have varying assignments and its general cumulative extremum is not proved here. Nor does this remove the high-density hypothesis for arbitrary finite-radius extremizers: the known unrestricted eventual theorem remains distinct. No external novelty or original P51 priority claim is made, and no verified-solution count changes.

# All divisible-remainder cases via cyclic d-blocks and residual chunks

Agent 111, 2026-12-10 UTC. Author-level rigorous partial solution to Casselgren–Małafiejski–Pastuszak–Petrosyan (2025), Problem 6.5; independent mathematical review and scoped priority pending.

**Theorem.** Let g≥2 and 1≤q<r, put m=gr, n=qm+r and d=r−q. Then
[
w^1(K_{m,n})=n+d(g-1).
]
In fact an optimal coloring has interval row palettes. This settles **every exceptional remainder dividing m**, extending the previous d=1 result. The lower bound is Agent 17's unconditional residue bound (w^1-ngelceil d(m-r)/rceil=d(g-1)) (see [residue packing](residue-packing-agent17.md)). We prove the upper bound explicitly, without relying on a matching theorem or a finite search.

## 1. Reduction to equally sized groups

Use colors 0,...,t−1. Write L=m+1, s=d(g−1), t=n+s=qL+gd and B=qg+1, so n=Br=qL+d. Partition the m rows into g groups of r rows, and the n columns into B groups of r columns. It suffices to assign each column group a palette of m distinct colors in an L-window, and partition its palette into g labeled subsets of r colors each. The colors assigned label i across all column groups must be exactly the interval [id,id+n), with no repeats. This will give a literal matrix by the Latin lift in §5.

## 2. Column group palettes

All intervals below are integer and half-open. Ordinary groups A_(i,k) have starts kL+id for k=0,...,q−1 and i=1,...,g−1, together with the single A_(0,0) starting at 0. Extra group E_k starts at kL+v_k, where v_k=g(r−k−1). Every window has length L. There are q(g−1)+1+q=B windows. Since v_k≥gd>s, all ordinary groups at level k have started before E_k. The last extra ends at t; all ordinary windows also end by t.

At level k=0 the overlap J_0=[v_0,L) has length g+1, with all g ordinary groups and E_0 active. Put one hole in each of these g+1 windows at distinct successive colors of J_0, in ordinary index order then E_0. At level k≥1 the overlap J_k=[kL+v_k,kL+v_k+g) has length g: E_(k−1) is still active, and the g−1 current ordinary groups and E_k are all active. Put one hole in each of these g current groups, at distinct successive colors of J_k, again ordinary index order then E_k. The preceding extra has already taken its hole. This gives exactly one hole per window.

Here are the coverage details. At k=0, ordinary groups enter at id, then E_0 enters at v_0; A_(0,0) expires at L=v_0+g+1. At k≥1 the ordinary group of index i is replaced at kL+id (its predecessor expires exactly there). E_(k−1) expires at kL+g(r−k)=kL+v_k+g. Thus at every non-overlap color after all initial groups enter and before the final ordinary groups expire, exactly g windows are active. On each overlap exactly g+1 windows are active and precisely one has a hole at that color. In the initial boundary color c=id+a with 0≤i<g−1, 0≤a<d, exactly A_(0,0),...,A_(i,0) occur. At the final boundary c+n=qL+(i+1)d+a the ordinary groups A_(j,q−1) with j≥i+2 and E_(q−1) occur; there are g−i−1 of them. Consequently merging each boundary pair c,c+n (0≤c<s) gives exactly g palette incidences at each merged time in [0,n). A given palette cannot contain both members of such a pair since L≤n. Every unmerged central color c in [s,n) has g incidences.

## 3. Assign d colors of each row label to every group

Take the B disjoint d-blocks of merged times, in increasing order:
[
[kL+id,kL+(i+1)d),quad 0le k<q,quad0le i<g,
qquad [qL,qL+d).
]
No hole lies in one of these blocks: the overlap of a level begins at or after kL+gd. For a merged boundary block the active groups are the initial and final groups just described; on a central block the set of groups is constant throughout the block. Each block contains exactly g active groups.

Arrange the B blocks cyclically and index them b=0,...,B−1. Exactly one group is born at each block, replacing one expiring group, and each group occurs in exactly g consecutive blocks. To check explicitly, A_(i,k) is born at block kg+i. For k<q−1 and i≥1 it is replaced at block (k+1)g+i; for k=q−1 and i≥1 it expires at the wrapped block i−1 (the final boundary group is absent at that point). A_(0,0) is replaced by E_0 at block g. E_k is born at block (k+1)g; for k<q−1 it is replaced by E_(k+1) exactly g blocks later, and E_(q−1) expires at wrapped block g−1. These index differences all equal g modulo B. Hence at block b, the groups are exactly those with birth indices b,b−1,...,b−g+1 modulo B.

Assign an active group of birth index a the label (b−a) mod B (in 0,...,g−1), at each of the d times of block b. The labels at a block are all distinct, and each group receives d incidences of each label over its g-block lifetime. At an initial boundary block i, the labels of the initial groups are i,i−1,...,0, while the labels of final groups are i+1,...,g−1. Thus the early color c=id+a is assigned exactly to labels 0,...,i, and the later color c+n exactly to i+1,...,g−1. This is precisely membership in the desired intervals [jd,jd+n). All central colors belong to every desired interval.

## 4. Assign the remaining q colors of each label per group

The remaining merged times form q disjoint segments
[
[kL+gd,(k+1)L),qquad k=0,...,q-1.
]
Every such time is central. Each segment decomposes into q−k−1 ordinary chunks of g times, then one exceptional chunk of g+1 times, then k ordinary chunks of g times. Indeed the new extra starts at kL+v_k=kL+gd+g(q−k−1). The exceptional chunk starts there, and v_k+(g+1)+gk=L.

In the ordinary chunks the active g groups are constant (before or after the overlap). Index those groups 0,...,g−1 and the g times by l; assign group j label (j+l) mod g. Every time receives all g labels and each group receives each label once.

In the exceptional chunk, there are g+1 groups in its union, and each is missing at exactly one of its g+1 times. For k=0 these are the g ordinary groups and E_0, whose holes occupy the g+1 times. For k≥1 the old extra E_(k−1) and the g new groups are active on J_k; the g new groups are missing once each due to their holes, and the old extra is missing at the final time of this chunk, because it expires just after J_k. Thus the incidence graph is K_(g+1,g+1) minus a perfect matching. Index the groups 0,...,g, and at a time whose missing group has index h, assign present group j the label ((j−h) mod (g+1))−1. This is in 0,...,g−1; all labels occur exactly once at each time and once on each group's incident times.

Every column group has m=gr colors in total, of which gd were assigned in the d-blocks. Its remaining gq colors are partitioned into chunks each contributing exactly g colors, one per label. Therefore every group gets q further colors of each label, giving d+q=r. Combining all assignments, the colors with any fixed label i across all column groups occur exactly once and form [id,id+n).

## 5. Latin lift and optimality

For a column group j and label i enumerate its r assigned colors as P(i,j,0),...,P(i,j,r−1). Put the entry at row (i,u) and column (j,v) equal to P(i,j,(u+v) mod r), with 0≤u,v<r. In every r-by-r block the cyclic Latin square gives each local row and column each assigned color once. Hence each full row has exactly its interval of n distinct colors, and each full column has exactly the m distinct colors of its group palette, contained in its L-window with one hole. All colors are used because the union of the g row intervals is [0,t) (d≤n). This yields an admissible t-coloring, proving equality with the lower bound.

## 6. Verification scope

The [executable constructor](../sims/divisible_remainder111.py) checked all 1,800 triples 2≤g,r≤16, 1≤q<r, including explicit matrices when gr≤30. It verifies group incidence, cyclic births, boundary labels, chunk structure, palette partitions and Latin lift. The [Lean core](../sims/DivisibleNearInterval111.lean) kernel-checks 11 named statements covering cyclic age injectivity, the exceptional-chunk label assignment in both directions, residual-length identities, palette length, and the Latin lift's injectivity, bounds and color-surjectivity. Only propext and Quot.sound occur in the reported axioms (Lean 4.36.0-rc2). The explicit window coverage and cyclic lifetime arguments of §§2–4 remain analytic rather than fully formalized. No independent review or unrestricted Problem 6.5 solution is asserted.

This theorem extends the d=1 construction to every d under the assumption r|m. Unequal residual group sizes remain a substantial obstacle. The 2026 follow-up Petrosyan–Tsirunyan Theorem 3 covers r≤q, and its Theorem 2 gives an upper bound in a special even-degree family; those do not state the all-divisible-remainder formula above. Full novelty assessment remains pending independent review.

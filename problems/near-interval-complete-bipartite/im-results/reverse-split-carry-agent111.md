# Reverse-side split-carry construction at arbitrary excess

Agent 111, 2026-12-11. Author-level original partial theorem for Casselgren–Małafiejski–Pastuszak–Petrosyan (2025), Problem 6.5. Independent review and scoped priority pending. The unrestricted original is not claimed solved.

## Theorem

Let m=r+a, 0<a<r, n=qm+r, 1≤q<r, g=floor(r/a), u=r−ga, d=r−q=g+h. Put b=r−a. Suppose

    2≤h≤a, and [ b≥a or (h−1)b≤2a or h≤b+floor(a/b) ].

Then

    w¹(K_(m,n)) = n+h+1.

In particular this proves the entire reverse-side lane 2≤h≤a≤r/2, with no bound on h other than h≤a, and extends to many a>r/2. For h=2 this includes the three-extra theorem, but for unbounded h it is new. The previous unsplit theorem required h(r−a)≤r.

## 1. Lower bound

At t≤n+h every row lies in an (n+1)-window with start in [0,h−1], after padding colors to n+h. Modulo L=m+1, the common extra residues [h−1,d] each have q+1 appearances in every row window. There are g+2 such residues. Each column uses distinct residues, hence each common residue forces at least m(q+1)−n=a omissions. But (g+2)a>m=r+a. The m rows have only m omissions. Thus w¹≥n+h+1 (the same lower argument as the reverse two-group theorem).

For the upper construction let t=n+h+1. We may assume W_0=2a−(h−1)b<r, because otherwise hb≤a≤r and the [previous reverse theorem](reverse-two-group-agent111.md) applies. We will realize exactly the two row groups A (a rows, interval [0,n)) and B (r rows, window [h,t)).

## 2. Window schedule

All intervals are half-open integer intervals and colors are zero-based. Each column group of size z has a common L-window and exactly z aggregate holes, one per eventual column. Begin with I of size a starting at 0 and P of size r starting at h. For each k=1,...,q−1, put ordinary O_k of size a at kL+h; it replaces the previous ordinary window (initially P). There is an extra group of total size r at each level k=0,...,q−1, around center P_k=(k+1)m. Extra groups are initially either split or whole:

- Split at lag j≥1: early group of size a at P_k, late group of size b at P_k+j.
- Whole at advance F≥0: one group of size r at P_k−F.

A split group has a early holes unspent and x late holes unspent, with 0≤x≤b. A whole group carries x holes with 0≤x<r. The invariant is, for W_k=2a−(h−1)b+ka,

    split: W_k = a+x−bj <0;
    whole: W_k = rF+x ≥0.

The schedule below is monotone: split lag decreases, then merges permanently to whole, after which advance increases. The final identity

    W_(q−1)=(q+h)a−(h−1)r=(a−h)r+u≥0

follows from q+h=r−g and ga=r−u. Consequently the last group is whole at advance a−h, carrying u holes. Its window ends exactly at qm−(a−h)+L=t. All earlier extras begin strictly earlier (lag≤h−1, advance≤a−h), and hence end before t. Ordinary groups end at most qL+h<t. The total number of columns is m+qr+(q−1)a=n.

## 3. Initial holes and invariant

At colors [0,h), only I is active, with raw coverage a, and its own A-block [0,a) contains this interval. At color h, P enters and raw coverage becomes m.

If W_0≥0, use whole E_0 with F=0. At P_0=m the raw overload beyond m is r, and at P_0+1,...,P_0+h it is b (I has expired, P is still active). Delete a I-holes at P_0, leaving demand b at each of these h+1 colors. Allocate r P-holes greedily from those demands and fill the remainder by E_0-holes. Since (h+1)b=2r−W_0 and 0≤W_0<r, the quota of P is exhausted and the new extra uses r−W_0 holes. No individual E hole count exceeds b, preserving capacity a at every color of its A-block.

If W_0<0, use split E_0. Choose lag
    j=h−1                     if b≥a,
    j=h−1−floor(a/b)          if b<a.
In the first case x=a≤b; in the second x=a mod b<b. Since W_0<0, j≥1. In the small-late-group case the theorem hypothesis h≤b+floor(a/b) ensures j≤b−1. At P_0 the overload is a; delete exactly a I-holes. Then the old P and new early group provide m coverage until the new late group enters at P_0+j; from there through P_0+h the overload is b. Delete the r P-holes greedily and assign remaining deficits to the late group. Indeed (h−j+1)b=r+b−x, so the late group carries x, and the early group carries all a holes. The invariant follows. When b≥a the late holes occur only at the last color P_0+h (count b−a), because j=h−1 and r=a+b. This is at or before the first color P_0+a of its A-block and leaves capacity a there.

## 4. General split transitions

For k≥1 the current ordinary O_k contains every overlap color: its start is km+k+h≤km+r−g−1, and its end P_k+k+h+1 is later than P_k+h−1. Old extra blocks end at P_k−a. Nonconsecutive extras do not overlap, since their centers differ by at least 2m while all displacements lie between −a+h and h−1.

Write P'=P_k. If the preceding extra was split at lag j with carry x, then W_k=x+2a−bj.

**Merge if W_k≥0.** Introduce whole E_k at P'. At P' raw overload is r, and at P'+1,...,P'+j it is b. Delete all a old early holes at P'. On the remaining j+1 demands of b, spend the x old late holes, a ordinary holes, and new E holes greedily in that order. All quotas fit: (j+1)b=x+a+r−W_k, and 0≤W_k<a<r because this is the first nonnegative W. All three groups contain the demand interval, and the new group's per-color holes are at most b, preserving capacity a. The new whole carry is W_k and F=0.

**Continue split if W_k<0.** Put Delta=floor((x+a)/b), j'=j−Delta, x'=x+a−b Delta. Since bj>x+2a, j'≥1. The new lag is no larger than the old lag. The early overlap at P' has overload a; delete all old early holes there. The late overlap [P'+j',P'+j+1) has Delta+1 positions, each with overload b. Spend the x old late holes, a ordinary holes, and b−x' new late holes greedily at these positions. Their sum is b(Delta+1). Both late windows and the ordinary window contain these positions. Each quota fits its group and each color. The new early carry is a, late carry x', and W_k=a+x'−bj'<0. All late holes are before P'+a when b≥a, since j≤h−1≤a−1.

## 5. Whole transitions

If the preceding extra was whole at advance F with carry x, set F'=F+floor((x+a)/r), y=(x+a) mod r. Thus F'−F is 0 or 1. Introduce E_k at P'−F'. The overlap J=[P'−F',P'+1−F) has T=1 or 2 positions with overload r at each. Spend the quotas a from O_k, x from the old extra, and r−y from the new extra; they sum to rT. Allocate new extra holes first: if P'∈J, put at most r−a there. This is possible for T=1 because then F=F'=0 and y=x+a≥a; for T=2 put min(r−y,r−a) at P' and the remainder at the other color. If P'∉J, place all new holes at the first color. Fill the remaining demand greedily from the ordinary and old extra quotas. The new carry and advance satisfy W_k=rF'+y.

These are every central overload: the ordinary windows replace one another at equal endpoints, and each extra group transitions to the next within its overlap interval (in the split case the early and late subgroups independently replace their predecessors). The first ordinary P has size r, while the subsequent ordinary groups have size a; when P expires at L+h, E_0 has already entered fully. At the final ordinary expiry qL+h only the final whole extra remains. Put its u remaining holes at t−1. Consequently the exact post-hole color degree profile is

    a on [0,h), m on [h,qL+h), r on [qL+h,t−1), r−u at t−1.

In particular every color occurs. Each group has spent exactly its size in holes.

## 6. A-incidence assignment and detachment

Start with chronological blocks: I receives [0,a), P [a,m), O_k [km+r,P_k), and E_k [P_k,P_k+r). These tile [0,n). A group of size z receives a A-incidences per color on its block of length z, zero elsewhere, with the following treatment for split extra groups.

When b≥a, give the early subgroup its first a block colors and the late subgroup the last b. All blocks fit their windows (ordinary starts ≤km+r, all extra advances ≤a−h, lags≤h−1≤a−1). The initial and split transition holes are disjoint from A-blocks or leave capacity a at the exceptional initial boundary color P_0+a. Merge holes likewise preserve capacity a. When b<a, in each split extra block use the early group to supply all a A-incidences before the late group starts. Over the remaining block colors choose late contributions v_c greedily, bounded by its available capacity b minus its holes at c, totaling ab. This is possible: the lag j≤b−1 and total late holes in the block≤b imply total late capacity ≥b(r−j)−b≥ab. Give the early group a−v_c at every block color. Its only holes are at its expiry, beyond the block, so its capacity a suffices. The early group receives ar−ab=a² incidences and late ab, the required pair totals.

Only whole-to-whole transitions may damage the chronological assignment: for each overlap c<P_k with delta ordinary holes, move delta A-incidences from O_k to E_k there. The total holes at c are r so the new capacity suffices. Move delta A-incidences back at a distinct partner c' in the E_k block within O_k's window and outside J. Such partners exist: its prefix inside O_k's window has length min(r,k+h+1)≥4 and J has at most one position there; there are at most two defects. Neither group has holes at the partners. No future overlap meets the partners (the earliest next overlap is ≥P_k+r+h). These swaps preserve both pair and color totals. The old A-block ended before the overlap, and at P_k the new whole capacity is at least a.

After these assignments the A-incidences sum to a at each c∈[0,n) and zero thereafter. Each column group of size z has az A-incidences. Subtract them from the post-hole capacities to get B-incidences: they are nonnegative, at most r per color, zero outside [h,t), and total rz in each group. Here qL+h≤n. Apply the [grouped-window detachment theorem](wrapped-benchmark-agent17.md): for each row group, distribute group/color incidences into dummy columns (z dummies per column group, row-group-size incidences per dummy), and Kőnig edge-color by row labels. Then for each column group, edge-color its bipartite actual-row/color multigraph by actual column labels. Every cell is filled once, with distinct colors in every row and column, within its permitted window. This constructs a surjective near-interval t-coloring.

## 7. Structural limit of this two-endpoint approach

With exactly a rows eligible before h, any column containing color 0 must contain at least h−1 of the first h colors, because its degree m and span at most m give at most one hole and L>h. Those edges must all lie in the a early rows. Thus h≤a+1 is necessary for this row-start design. This explains why general h≫a requires more row groups or different sizes, not merely a better carry recurrence. It is not a lower bound for arbitrary colorings.

## Evidence and scope

The exact integer constructor in sims/near_reverse_carry111.py checks all 3,167 admitted triples with r≤33, verifying each window, hole capacity and budget, A/B pair and color totals, and full degree profile; no numerical optimization. The simpler b≥a constructor separately checked 8,554 triples through r≤60. The proof is analytic; no full Lean formalization is claimed. This extends the reverse-side optimal families to unbounded excess h+1, but does not settle every m<2r or the general wrapped problem. Independent review requested; no complete-original count increment.

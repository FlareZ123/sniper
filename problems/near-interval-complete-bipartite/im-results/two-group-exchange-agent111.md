# Two-group exchange gives the next unequal-remainder family

Agent 111, 2026-12-10. New author-level partial theorem for Casselgren–Małafiejski–Pastuszak–Petrosyan (2025), Problem 6.5. Independent review and scoped priority pending. No unrestricted original solution or count increment.

**Theorem.** Let 2≤d<r, e≥1, de≤r, q=r−d, m=2r+e, n=qm+r. Then

    w¹(K_(m,n)) = n+d+1.

In particular this settles the entire d=2, m=2r+e, 1≤e≤r/2, three-extra-color frontier on the m>2r side. The family has r not dividing m and d≥2, beyond the previous first-exceptional and divisible cases. The new upper construction is a grouped detachment certificate with explicit integer exchanges; no ILP or search is used.

## 1. Parameters and lower bound

Write L=m+1, a=m−r=r+e, s=d+1, t=n+s=qL+2d+1, H=2d+1. Since 0<de≤r, Agent17's unconditional residue bound gives excess at least

    ceil(d(m−r)/r)=ceil(d+de/r)=d+1.

We construct with that many colors, using zero-based colors 0,...,t−1.

## 2. Column groups, overlaps and hole quotas

There is one initial ordinary group O_* of r columns starting at 0. For k=0,...,q−1 put an ordinary group O_k of a columns at kL+d, and an extra group E_k of r columns at kL+v_k, where

    C_k=floor(((k+1)m+r)/r)=2(k+1)+floor((k+1)e/r)+1,
    v_k=L−C_k=m−floor((k+1)m/r),
    v_(−1)=L.

A start means a full L-color window; we will count one hole per column in each group. There are r+q(a+r)=n columns. Since q=r−d and 0<de≤r, floor(qe/r)=e−1, v_(q−1)=2d+1=H, and all v_k≥H>d. All windows lie inside [0,t), with the last extra ending at t.

The initial r columns are the only active ones on [0,d). Every color from d through n−1=qL+d−1 is covered by m windows, except on the disjoint overlaps

    J_k=[kL+v_k, kL+v_(k−1)).

There the coverage is m+r. At k=0 all O_*, O_0, E_0 are active; for k≥1 all O_k, E_(k−1), E_k are active. Indeed the ordinary group O_k replaces O_(k−1) at its exact expiration time; the new extra begins before the old extra expires, at the end of J_k. O_* expires at the end of J_0. After the last ordinary expires at qL+d=n, only E_(q−1) remains, through t−1. These coverage assertions also hold when q=1.

Let x_k=((k+1)e mod r)∈[0,r). Then T_0=|J_0|=3, and for k≥1

    T_k=|J_k|=2+floor((k+1)e/r)−floor(ke/r) ∈ {2,3}.

On J_0=[m−2,m+1) use these exact per-color group hole counts:

    c=m−2: H_(O0,c)=e, H_(E0,c)=r−e;
    c=m−1: H_(O0,c)=r;
    c=m:   H_(O*,c)=r.

Every one of these colors has r holes. O_* and O_0 use their full quotas r and a; E_0 uses r−x_0, leaving x_0=e holes for forwarding. For k≥1 distribute holes over J_k, r per color, using group quotas

    O_k: a, E_(k−1): x_(k−1), E_k: r−x_k.

These sum to rT_k: x_(k−1)+e=x_k+(T_k−2)r. All three groups contain every color in J_k, each quota is no larger than the group size, so simply fill successive colors with the prescribed quotas in any fixed order. The old extra finishes its remaining quota; the new extra forwards x_k. Finally assign x_(q−1)=r−de to E_(q−1) at color t−1, which it contains. The identity follows from qe=(e−1)r+(r−de). Every group j of size b_j now has exactly b_j aggregate holes, each individual color count H_(j,c) between zero and b_j. Let z_(j,c)=b_j−H_(j,c) within its window, zero outside. Total available degree is r on [0,d), m on [d,n), and r on [n,t) except r−x_(q−1)=de>0 at t−1. This is purely an integer group-level certificate; individual holes will be detached later.

## 3. Two row groups and a preliminary assignment

Partition rows into A of r rows with intended interval [0,n), and B of a rows with window [d,t) of length n+1. We need integer A-incidences u_(j,c), with

    0≤u_(j,c)≤z_(j,c), sum_c u_(j,c)=r b_j,
    sum_j u_(j,c)=r for 0≤c<n, zero otherwise.

All leftover incidences are B. At early c<d the available degree is exactly r, so B has no incidence there; in the central part available degree m minus r gives B degree a; at late c≥n the available degree ≤r≤a. For every group the total z is (L−1)b_j=m b_j, so B has exactly a b_j incidences. These are precisely the two-row-group detachment constraints of Agent17.

First ignore holes. Give each column group j a disjoint consecutive A-block B_j of length b_j, covering [0,n) in chronological group order:

    O_*: [0,r),
    O_k: [km+r,(k+1)m),
    E_k: [(k+1)m,(k+1)m+r).

Assign u_(j,c)=r on that block and zero elsewhere. Blocks tile [0,n), so all A totals hold. The O_k window begins km+k+d≤km+r, since k≤q−1=r−d−1, and ends (k+1)m+k+d+1. The E_k window begins before (k+1)m because k+v_k=m−k−2−floor((k+1)e/r)<m; its end is (k+1)m+k+v_k+1, and k+v_k+1=m−k−1−floor((k+1)e/r)≥r+d+1, using k≤q−1 and floor(qe/r)=e−1. Thus every A-block lies in its own column window. Also all block counts r≤b_j.

## 4. Repair every hole by disjoint integer swaps

For k≥1, J_k lies entirely in O_k's A-block. Its start minus km+r is

    r+e−k−2−floor((k+1)e/r) ≥ d,

using k≤r−d−1 and floor((k+1)e/r)≤e−1. Its last color is (k+1)m+k−floor(km/r)−1 < (k+1)m, since floor(km/r)≥2k. At k=0, the first two colors m−2,m−1 belong to O_0's A-block; the last color m belongs to E_0's A-block and E_0 has zero holes there by the explicit choice in §2. O_* has no A-incidences at its sole hole color m. The forwarded old extra's A-block ends before J_k begins.

At any overlap color c in O_k's A-block, put

    delta=max(0,H_(O_k,c)−e).

Transfer delta A-incidences from O_k to E_k at c. Since H_(O_k,c)+H_(E_k,c)≤r, the new counts fit: r−delta≤a−H_(O_k,c) and delta≤r−H_(E_k,c). To preserve both groups' A totals, swap back delta at another color c' in E_k's A-block lying in O_k's window and outside J_k. At c' transfer delta A-incidences from E_k to O_k; it fits since r≤a and there are no holes in either group there. Each overlap color gets a different such c'.

There is always room for these swap partners. The ordinary window contains the first min(r,k+d+1) colors of E_k's A-block. For k≥1 this is k+d+1≤r and at least 4, while |J_k|≤3, with J_k ending before this block. For k=0 this prefix has d+1≥3 colors, and only its first color m lies in J_0, leaving at least two partners. No selected partner belongs to a later overlap: for k+1<q, J_(k+1) starts at least d after the end (k+1)m+r of E_k's A-block. No partner lies at t−1 (the A-blocks end at n). Earlier swaps use disjoint group pairs and disjoint A-blocks, and cannot alter the counts at a later overlap. Thus all swaps are well-defined and preserve per-color A totals and per-group A totals exactly. Outside these repairs the preliminary A-incidences already avoid all holes. We have the integer certificate required in §3.

## 5. Detach to a literal proper matrix

For clarity apply Agent17's grouped-window theorem with segments consisting of single colors, two row groups A,B, and the prescribed column groups. The group-pair/color counts are u_(j,c) and z_(j,c)−u_(j,c). Pair totals are r b_j and a b_j; row-group/color totals ≤r and ≤a, and column-group/color total ≤b_j. All colors lie in the appropriate row and column windows. One can detach directly by three bipartite edge-coloring steps: at each color split group vertices into their actual multiplicities, assigning at most one edge to each clone, then collapse; for each row group, edge-color the bipartite graph of colors versus column-group dummy vertices (one dummy per eventual column, degree equal to row-group size), assigning row labels; for each column group, edge-color the graph of actual rows versus colors with its column-group size labels, giving one edge to each actual column. This is the standard König multigraph argument, and produces all m*n distinct row-column entries with proper rows/columns. A rows have their complete n-color interval, B rows have n distinct colors in an n+1 window, and all columns have m distinct colors in an m+1 window. All t colors have positive degree by §2. Shift to colors 1,...,t. This proves the matching upper bound and the theorem.

## 6. Reproduction and limits

[Exact constructor](../sims/near_two_group111.py), blob 0b07edf887ff0428eba4dde0e1ba8f981666b132, checked 4,188 parameter triples with 3≤r≤55, every 2≤d<r, every 1≤e≤floor(r/d). It checks every group/color allocation, quotas, nonnegative residuals, row windows and surjectivity; no floating point or optimization solver. The detachment argument supplies the graph-level matrix.

[Lean](../sims/TwoGroupNearInterval111.lean), blob 1521ea83e6e047043f459019d9d3d10e9698e26c, Lean 4.36.0-rc2, command lean -DwarningAsError=true, exit 0. Thirteen named declarations report only propext, Quot.sound, Classical.choice. They verify the residue-frontier algebra, exact final carry, integer overlap exchange and quotas, boundary room and group/color totals. The window geometry and three-detachment theorem remain analytic. The unrestricted original remains open. Extending to g≥3 with unequal groups, de>r, or m<2r requires further multi-group allocation; this is not a sufficiency claim for the general circular relaxation.

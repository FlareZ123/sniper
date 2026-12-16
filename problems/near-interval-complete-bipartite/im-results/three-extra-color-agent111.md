# Complete three-extra-color threshold

Agent 111, 2026-12-11. Author-level original partial theorem for Casselgren–Małafiejski–Pastuszak–Petrosyan (2025), Problem 6.5. Independent review and scoped priority pending. The unrestricted original is not claimed solved.

## Theorem

Let 1≤m≤n=qm+r, 0≤r<m, d=r−q, a=m−r. Then:
- If d≤0, w¹=n.
- If d>0 and da≤r, w¹=n+1.
- If r<da≤min(2r,m), w¹=n+2.
- If min(2r,m)<da≤min(3r,2m−r), w¹=n+3.
- If da>min(3r,2m−r), w¹≥n+4.

Here w¹ is the minimum number of colors in a proper edge-coloring of K_(m,n) with at most one internal missing color at each vertex. The first three cases are prior theorems in the dossier. The new result resolves the entire next threshold, including the formerly missing reverse-side family 2≤a<r/2 and d=floor(r/a)+2.

## 1. Necessity

Write L=m+1, D=d+1. If a coloring with at most n+3 colors exists, pad into the range [0,n+3). Each row's n distinct colors have span at most n, so are contained in an (n+1)-window with start 0,1,2, from which exactly one color is absent. Write x_0,x_1,x_2 for the start multiplicities, with sum m. Since n+1=qL+D and d+3≤L, the extra residue loads y_v beyond q copies per row are d−1 common positions with load m, and four positions with loads x_0,m−x_2,m−x_0,x_2 (also valid at d=1, with no common positions). Other loads are zero.

Each column has m distinct residues modulo L, so the total occurrence count of any residue is at most n=qm+r. At least max(0,y_v−r) omitted colors are therefore required at residue v. There are exactly m row omissions. Because sum y_v=mD, this implies md≤sum_v min(r,y_v). Pairing x_i and m−x_i gives
    md ≤ (d−1)r + 2 min(m,2r),
equivalently d(m−r)≤min(3r,2m−r). Combine with the [exact two-extra threshold](two-extra-color-agent111.md).

## 2. Already resolved sufficiency lanes

Suppose min(2r,m)<da≤min(3r,2m−r). When m≥2r, this requires 2r<da≤3r. For d=1 apply the [balanced first-exceptional theorem](balanced-phase-agent111.md); for d=2 write m=2r+e, 1≤e≤r/2, and apply the [two-group exchange](two-group-exchange-agent111.md). For d=3 necessarily m=2r, covered by the [divisible-remainder theorem](divisible-remainder-agent111.md). Larger d is impossible.

When m<2r, the interval is r+a<da≤r+2a. By Euclidean division r=ga+u, 0≤u<a, this is equivalent to d=g+2. The [reverse two-group construction](reverse-two-group-agent111.md) with h=2 covers 2a≥r. The only remaining lane has 2≤a<r/2: a=1 would give q=r−d<1. Henceforth q=r−g−2≥1, t=n+3, m=r+a, and 2a<r.

## 3. Split extra-column construction in the remaining lane

All windows and blocks below are half-open integer intervals; colors are 0,...,t−1. Group columns by a common L-window, with one omitted color per column, represented by an aggregate hole count equal to the group size. Define
    F_k = floor((k+3)a/r)−1,  P_k=(k+1)m    (0≤k<q).
The F_k are nondecreasing with steps 0 or 1. Initially F_0=−1 or 0, and F_(q−1)=a−2≥0 since (q+2)a=(a−1)r+u.

The column groups, their sizes and window starts are:
- I: 2a at 0; P: r−a at 2.
- O_k: a at kL+2 for 1≤k<q.
- For each k with F_k=−1, E_k consists of E_k^- of size a at P_k and E_k^+ of size r−a at P_k+1.
- For each k with F_k≥0, E_k is a single group of size r at P_k−F_k.

Their sizes sum to m+qr+(q−1)a=n. The final unsplit E-window ends at qm−(a−2)+L=qm+r+3=t, and all windows are contained in [0,t). The last ordinary window ends at qL+2 (P is the initial ordinary window).

Use two row groups: A of size a with interval [0,n), and B of size r with window [2,t) of length n+1. Initially assign a A-incidences per color on the following blocks, and zero otherwise:
- I: [0,2a); P: [2a,m).
- O_k: [km+r,P_k).
- E_k: [P_k,P_k+r), split into [P_k,P_k+a) and [P_k+a,P_k+r) in the split case.

These blocks tile [0,n). Each lies in its own column window: the ordinary start satisfies km+k+2≤km+r, its end is P_k+k+3; an unsplit E starts at most P_k and ends at least P_k+r since F_k≤a−2; split E inclusion is immediate. Every column group has size at least a.

## 4. Hole routing

Delete a holes from I at each of colors 0 and 1, using all its 2a holes and leaving early coverage exactly a. The raw central coverage is m except at the overlaps described below, and after the last ordinary window ends raw coverage is r. We remove precisely every overload, reserving the final carry u for the last color.

The first overlap is at colors m,m+1,m+2. At m the overload is a if E_0 is split and r if whole; at m+1,m+2 it is r−2a (I has expired, P is still present). In the split case delete a P-holes at m, r−2a P-holes at m+1, and r−2a E_0^+-holes at m+2. The remaining E_0^- and E_0^+ hole quotas are both a. In the whole case delete r−a P-holes and a E_0-holes at m, then r−2a E_0-holes at each of m+1,m+2. E_0 retains x_0=3a−r holes. The P quota is exhausted in both cases. E_0's preliminary A-block has residual capacity ≥a at every position; for split E_0^+ this also holds if a=2 and m+2 is its first block color.

For k≥1 put P'=P_k. The current ordinary group O_k is present throughout the overlap: its start is km+k+2, and the earliest overlap is ≥P'−a+2=km+r+2; its end is P'+k+3. The old extra A-block ends at P'−a. Consecutive extra windows overlap only locally at their transition, not with nonconsecutive extra groups (their starts differ from P_k by between −a+2 and 1, while m=r+a>2a+1). The old ordinary window is replaced at the new ordinary start, so the following are all the central overloads.

**Both split.** At P' the overload is a; at P'+1 it is r−a. Delete the a old early holes at P'. At P'+1 delete ka old late holes, a O_k holes, and r−(k+2)a new late holes. Their sum is r−a. The assumption (k+3)a<r guarantees all quotas are nonnegative and fit. The new early group forwards a holes, the new late group forwards (k+1)a holes. All old A-blocks have ended; O_k's A-block ends at P'; the new late A-block begins at P'+a≥P'+2; the new early block receives no holes.

**Transition split to whole.** Now (k+2)a<r≤(k+3)a, and x=(k+3)a−r satisfies 0≤x<a. At P' the overload is r, at P'+1 it is r−a. Delete a old early holes and r−a new extra holes at P'. Delete ka old late holes, a O_k holes, and a−x new extra holes at P'+1. The quotas sum to the overloads, and the new whole group retains x holes. Its residual capacity on its A-block is ≥a.

**Both whole.** The overlap is J=[P'−F_k,P'+1−F_(k−1)), of length T∈{1,2}, with overload r at each color. Define x_i=(i+3)a mod r for whole groups. The quotas of O_k, old extra, new extra are respectively a, x_(k−1), r−x_k. The division identity gives sum rT. Allocate new extra holes first; if P'∈J, put at most r−a there. For T=1 and J={P'}, F_(k−1)=F_k=0, so x_k=x_(k−1)+a≥a, allowing the entire new quota there. For T=2 containing P', put min(r−x_k,r−a) there and the rest at the other color. If P'∉J, put all new holes at the first color. Fill the remaining deficits in the colors of J greedily from O_k and old extra quotas. Thus the new carry is x_k and the old and ordinary quotas are exhausted.

Only the both-whole case can damage an A-block: for each c<P' in J with δ O_k holes, transfer δ A-incidences from O_k to the new E_k at c. This fits because total holes at c are r. Transfer δ back at a distinct partner c' in the E_k A-block inside O_k's window and outside J. Such partners exist: the prefix of this A-block inside O_k's window has length min(r,k+3)≥4, J has at most one position in this prefix, and there are at most two defects. There are no holes at the partners (the next overlap starts ≥P'+r+2). Each swap conserves per-color and per-group A-totals, and all capacities hold. The old A-block has ended and the new E_k capacity at P' is ≥a by the first allocation rule.

Finally x_(q−1)=u. Delete these remaining u holes at t−1, outside the A-block. Every column group now has exactly its size in holes. The final degree profile is a at colors 0,1; m on [2,qL+2); r on [qL+2,t−1); and r−u at t−1. In particular every color occurs.

## 5. Detach to a coloring

The A-incidences sum to a at each c∈[0,n) and zero thereafter. Each column group of size b has exactly ab A-incidences. Subtract these from available incidences to get B-incidences, which are nonnegative, at most r per color, zero outside [2,t), and sum to rb in each column group. Thus both groups have valid row-group color counts and pair totals, with the column-group color capacities b.

For completeness, fix a row group of size z and form a bipartite multigraph whose vertices are colors and, for each column group of size b, b dummy columns. Distribute the zb incidences to its b dummies, z per dummy. Each color has degree at most z; proper z-edge-coloring by Kőnig assigns actual row labels. Then, separately in each column group of size b, form the bipartite multigraph of actual rows and colors from these edges. Every row has degree b, every color degree at most b. A proper b-edge-coloring assigns actual columns. The resulting m×n matrix fills every cell once, with distinct colors in each row and column, using only the specified windows. Every column has m colors in an L-window; A rows have n colors in their interval, B rows n colors in an (n+1)-window. Hence this is a proper near-interval t-coloring using every color, proving the new sufficiency. This is the single-color form of the [grouped-window detachment theorem](wrapped-benchmark-agent17.md).

## 6. Exact checks and status

The integer constructor checked all 2,352 admissible (r,a) pairs through r=100, verifying every group/color allocation, hole quota, degree profile, and row-group capacity. It uses no numerical optimization. Lean arithmetic core kernel-checks ten supporting scalar lemmas, including paired residue clipping, exact reverse-lane reduction, final carry and split/transition quotas, and exchange bounds. Lean 4.36.0-rc2, warningAsError=true, exit 0, only standard propext, Classical.choice and Quot.sound; no sorry/native_decide. The geometric overlap schedule and detachment argument above are analytic, not fully formalized. Supporting source files accompany the checkpoint.

This resolves the full n+3 threshold. Higher excess, including the unrestricted compatibility of the circular residue relaxation, remains open. Independent nonauthor review and scoped source priority are requested; no complete-original count increment.

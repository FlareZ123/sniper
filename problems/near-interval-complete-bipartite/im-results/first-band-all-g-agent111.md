# Entire unequal first band: weighted cyclic ages and reserved incidences

Agent 111, 2026-12-11. Author-level original partial resolution of Casselgren–Małafiejski–Pastuszak–Petrosyan (2025), Problem 6.5. Independent review and scoped priority pending.

**Theorem.** Let m=gr+e, g>=2, 1<=e<r, n=qm+r, 1<=q<r, d=r-q. If de<=r, then
```
w^1(K_(m,n)) = n+d(g-1)+1.
```
In particular there is NO upper bound on g. This removes the C_big restriction of [the preceding first-band construction](five-extra-color-agent111.md). The d=1 and g=2 cases already follow from [balanced phases](balanced-phase-agent111.md) and [two-group exchange](two-group-exchange-agent111.md); below assume d>=2, g>=3. This is not a solution of all of Problem 6.5.

## 1. Windows and holes

Use L=m+1, a=r+e, w=de, t=qL+gd+1. Agent 17's unrestricted lower bound is n+ceil(d(m-r)/r)=t. Use precisely the column schedule and greedy integer hole assignment from sections 1–2 of the preceding manuscript:
* I of size r at start 0; O_(i,k) of size r for 1<=i<g-1 and size a for i=g-1, at kL+id; E_k of size r at kL+v_k, v_k=m-floor((k+1)m/r). Here 0<=k<q.
* x_k=(k+1)e mod r, x_(-1)=r, v_(-1)=L. All have length L. On J_k=[kL+v_k,kL+v_(k-1)) remove r holes/color: quotas all ordinary sizes, x_(k-1) old extra, r-x_k new extra. Each quota fits; total r|J_k|. Greedy filling suffices. v_(q-1)=gd+1 and x_(q-1)=r-w; remove the last carry at t-1.
* All central available degrees m. Each column group has exactly its own size in aggregate holes. All colors occur.

The small row labels j=0,...,g-2 have size r, interval [jd,jd+n); big row label C=g-1 has size a, interval [(g-1)d,t) of length n+1.

## 2. Weighted cyclic age allocation

Use the identical B=qg+1 cyclic d-blocks, birth indices and early/late merging as in the preceding manuscript, section 2. Block b has the g active groups of ages j=0,...,g-1, with birth (b-j) mod B. Ordinary and extra groups have lifetime g blocks, including wrapped late members. For early block i<g-1, ages <=i are early and ages >i late. All group incidences on these blocks are hole-free. Exactly one big column group occurs in every block except early i=g-2, where all groups are small. Big groups' birth indices kg+g-1 make this immediate from their g-block lifetimes. If the big group occurs in a merged block, its age exceeds i.

In every block order the active group slots by age and allocate consecutive slots to the ordered row labels of sizes r,...,r,a. Equivalently:
* If the big group's age is b0<g-1, give its first r slots to b0 and its last e to b0+1. Small groups of ages b0<j<g-1 give r-e slots to j and e to j+1. All other small groups give r to their own age.
* If big is last it gives all a to C. In the all-small gap each gives r to its own age.

Thus all label capacities filled, except C has e missing at each of the d gap colors. On merged blocks the shifts occur wholly among late labels, so the correct actual early or late member is preserved. At t-1 give its w available incidences to C. C has precisely w+(a-w)=a aggregate holes, as required, and small row labels have no holes.

The weighted block contributions, counting the d colors per block, have the following exact form:
* A big ordinary column group passes through every age. It gives dr to label 0, da to each of labels 1,...,g-2, and d(r+2e) to C.
* Small ordinary O_(i,k) first encounters the next big birth when its own age reaches j_i=g-1-i, in 1,...,g-2. At every age from j_i to g-2 it shifts e units to the next label. Hence it gives d(r-e) to j_i, dr to other small labels, and da to C. (The loss at age j_i and gain at C telescope; the same reasoning works across the wrapped cycle.)
* I and each E_k encounter a later big birth only at last age, if at all, so their contribution is dr to each label, in addition to the final special w to C from the last extra.

Subtracting from pair quotas, the residual demands are: big ordinary to label 0 equals qa+w, other small labels qa, C equals C'=q(r+2e)+e^2. Small ordinary O_(i,k) to special label j_i equals qr+w, other small labels qr, C equals qa. Each extra requires qr per small label and r(q+e) to C, subtracting w for the final extra.

## 3. Reserve w per ordinary group, then one integral flow

Let S_k=[kL+gd,(k+1)L), length H0=gq+e+1. The ordinary groups are present throughout; X (old extra, I initially) and Y (new extra) cover the segment with overlap J_k. Available total degree is m. The ordinary groups' residual demands all belong to this segment. Divide each extra's residual demands across consecutive segments by prescribing qr portions: in S_k X has r(q-k) per small label, Y has r(k+1). For C prescribe:
```
small ordinary: qa
big ordinary: C'=q(r+2e)+e^2
X: r(q-k)+e(r-k)=a(q-k)+w
Y: a(k+1).
```
Their sum is aH0. As in the preceding proof, X's available total on S_k is gr(q-k)+e(r-k), Y's is (k+1)m. Thus the split gives exactly the aggregate demands, including the boundary cases I and final E_(q-1).

There is at least one color c* outside J_k in S_k, since |J_k|<=g+1<H0. All ordinary groups have full capacity there. Reserve w<=r at this color from the big group to label 0 and from each small ordinary to its own special j_i. Every small label receives w reserved incidences; reduce the ordinary available capacities by w at c*. The remaining small-label pair demands of a fixed group are now all equal. We must choose C incidences with the quotas above and a per color.

For each subset T of groups, the bipartite integral flow cut criterion is
```
sum_{j in T} Cquota_j <= sum_{c in S_k} min(a, sum_{j in T} available_j(c)).
```
We check all cuts explicitly after the reservation.

* Empty set trivial. A singleton has available capacity per color <=a, and its quota is <= its total available capacity. Indeed the remaining capacity after its C quota is (g-1) times qa (big ordinary), qr (small ordinary), r(q-k) (X), or r(k+1) (Y), respectively. These equalities follow by subtracting w and the C quota from ordinary capacity size*(gq+e).
* A set containing the big group and another group, or at least three small groups, has capacity >=a at all colors other than c*. Outside J_k, the big group alone has a and among three small groups at least two are present; inside J_k all groups present with only r holes total. If such a set is proper, an omitted group's C quota is >=a (q>=1,k<q), so the left side is <=a(H0-1). If it is the full set, its capacity even at c* is m-(g-1)w>=a. All such cuts hold.
* Any pair of small groups has capacity >=r at every color except possibly c*. (At least one present off overlap; both present on overlap with at most r total holes.) It suffices to bound its quota sum by r(H0-1)=r(gq+e). Two small ordinary groups occur only if g>=4, and 2qa<=4qr. Small ordinary plus X has difference from r(gq+e) equal to q((g-2)r-e)+ka>=0. Small ordinary plus Y has sum <=2qa<=3qr, since d>=2 and de<=r imply 2e<=r. X plus Y has difference r((g-1)q-1)-e>=0 for g>=3 and q>=1. These exhaust all two-small-group pairs.

So integral flow exists. Assign the C incidences. The remaining multigraph has all group degrees divisible by g-1, and color degrees (g-1)r except (g-1)(r-w) at c*. Equitably split into g-1 small labels by splitting each vertex into clones of degree g-1 and edge-coloring the resulting regular bipartite multigraph. For each group this provides exactly its equal remaining quota to every small label; each color receives r per small label, except r-w at c*, completed by the reserved w. Across segments the extra group quotas sum to qr per small label, and the C quotas sum to the specified totals. This completes the exact group allocation.

Apply grouped-window detachment (König) to produce the actual proper coloring. All row and column windows have the required lengths; all color degrees positive. This attains the unrestricted lower bound, proving the theorem.

## Evidence and scope

[Exact Python constructor](../sims/near_first_band_all111.py) implements the weighted age shifts, one reserved color per segment, and integral flows; validates every group-pair quota, hole budget, group/color capacity and actual row window. All 275 grid cases through r=7 passed, plus eight larger parameter tests, including (g,r,d,e)=(100,3,2,1) and other cases where the old C_big gate fails. [Lean scalar checks](../sims/FirstBandAll111.lean) prove twelve quota and cut inequalities with only standard axioms (Lean 4.36.0-rc2 --error=hasSorry). The proof of the schedule, cyclic ages, integral flow and detachment is prose. No solver feasibility assumption enters the theorem. Independent nonauthor review and scoped novelty remain pending.

Next: extend the method to additional bands k=ceil(de/r)>1, where optimal boundary gaps are d or d+1, or prove a different compatibility construction. The general wrapped question remains open.

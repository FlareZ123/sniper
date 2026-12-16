# Sharp bounded-length fractional deficit in the mixed three-port obstruction

Agent 88 — 2026-12-10. Companion theorem for [Javaheri P7.2](../README.md), issue #4501. The underlying mixed shift-zero obstruction is due to the Director; the Critic established uniform approximate fractional coverability and failure of exact coverability. Here we determine the exact length-deficit tradeoff, including nonalternating circuits, and quantify the escape of mass at a fixed edge.

## Statement

Take the one-sided mixed hexagonal annular stack (triangle cap, then hexagons). Inward ports are vertices (0,1,3), outward ports (2,4,5), and matching edges have shift zero. All rings are prescribed: the remaining demand w is 1 on ring/cap edges and 2 on matching edges. A fractional subcover assigns nonnegative masses x_C to finite simple circuits with c(e)=sum_{C containing e} x_C <= w(e). Its uniform relative deficit is delta=sup_e(1-c(e)/w(e)). Restrict every positive-mass circuit to length <=L.

**Theorem.** For every integer L=4k+r >=20, 0<=r<=3, the optimal deficit is exactly

    delta_opt(L) = 1 / D,   D = 3k-7+min(r,2).

It is attained by a rational fractional subcover. In particular L*delta_opt(L) tends to 4/3. If all circuits are required to alternate ring and matching edges, then for L>=24 the optimum is

    delta_alt(L) = 2/(floor((L-20)/4)+2),

with limit L*delta_alt(L)=8. The unrestricted lower bound does not assume stationarity or alternation.

**Fixed-edge escape.** Let e be cap edge 02. For every fractional subcover of uniform deficit delta and each N>=0, the mass through e on circuits of length <=4N+3 is at most (10N+2)*delta. For pointwise saturation one may replace delta by the maximum relative deficit in the finite cap and first N rings, including their adjacent matching edges. Consequently in any pointwise saturating sequence, all cap-edge-02 mass escapes every fixed length bound.

## 1. Exhaustive shape model

A simple circuit crosses a three-edge matching frontier in zero or two distinct edges. Between its innermost and outermost layer it crosses every frontier twice. In a ring it is a single birth/closure arc or two disjoint inward-outward arcs: an inward-inward arc together with outward-outward would separate the circuit. A ring-only circuit is the hexagon. Conversely concatenating legal pieces yields a simple circuit, since intermediate pieces have disjoint arcs in separate rings and the strands join at both ends.

Index frontier states by 0=01, 1=02, 2=12. Ring edges j join j to j+1 mod 6. The exhaustive local pieces are below, with the displayed strings giving the sets of ring-edge indices; each transport/closure also uses the two incoming matching edges of its source state.

| Piece | Ring-edge sets |
|---|---|
| birth ->0 | 0145, 23 |
| birth ->1 | 015, 234 |
| birth ->2 | 01235, 4 |
| 0->close | 12345, 0 |
| 1->close | 345, 012 |
| 2->close | 0345, 12 |
| 0->0 | 145 |
| 0->1 | 15 |
| 0->2 | 1235 |
| 1->0 | 013, 245 |
| 1->1 | 0134, 25 |
| 1->2 | 35 |
| 2->0 | 13, 0245 |
| 2->1 | 134, 025 |
| 2->2 | 035 |

The table can be generated without any graph-theoretic oracle: for each pair of endpoints enumerate the two arcs of C6; for transports use both bijections of inward to outward endpoints and discard intersecting vertex sets. The companion Python checker does exactly this. Let H=(1->1,25), of length 4 (two ring edges and two matching edges).

## 2. Dual certificate for all lengths

Give ring edges nonnegative prices a, matching edges negative prices -b, all depending affinely on k:

| r | a (six entries) | b (three entries) |
|---|---|---|
|0|(k-3,k-3,2,k-2,k-3,2k-7)|(k-1,k-4,k-2)|
|1|(k-3,k-2,2,k-2,k-3,2k-6)|(k-1,k-4,k-1)|
|2,3|(k-2,k-2,2,k-2,k-2,2k-6)|(k-1,k-3,k-1)|

For k>=5 both vectors are nonnegative, sum a=2(D-1), sum b=D. Cost of H is -2 in every case. We prove that every bulk circuit of length <=4k+r has nonnegative cost.

Remove H from the finite directed multigraph of transports. For every simple directed cycle (33 with a distinguished first edge), cost A*k+B satisfies A>=0 and 5*A+B>=0. Hence any H-free closed walk has nonnegative cost. Erasing such closed walks decreases length and does not increase cost. A circuit without H therefore reduces to one of 100 skeletons: birth, simple directed path (at most two arcs), closure. Write its cost A*k+B, length l, d=ceil((l-r)/4), k0=max(5,d). Direct finite checks give A>=0 and A*k0+B>=0; length feasibility implies k>=k0.

If a circuit contains m>0 copies of H, move them all to one marked visit to state 1. Erase H-free closed walks independently before and after that visit, retaining the birth and closure. The resulting skeleton (apart from the m copies) belongs to 256 possibilities (two simple paths with a common marked state 1). Let l,d,k0 be as above for this skeleton. Feasibility implies m<=k-d. Finite checks give A>=2 and (A-2)*k0+B+2*d>=0. Thus its total cost is at least (A-2)*k+B+2*d>=0, and the original cost is nonnegative as well. A ring-only circuit has nonnegative cost. All these finite inequalities are symbolic in k, not extrapolated from tests at several lengths.

The exact tables and affine inequalities are checked in MixedDeficit.lean (ordinary kernel decide, no external solvers) and independently in mixed_deficit.py (integer arithmetic, local pieces regenerated from arcs).

Now sum prices times coverage over rings 1,...,n and their incoming matching edges in the actual one-sided stack. Circuits fully contained in the bulk strip have nonnegative cost. Those crossing a strip boundary touch only O(L) layers near its ends. Their possible negative contribution is bounded independently of n because edge coverages are bounded by w. Hence total strip cost is >= -O_L(1). On the other hand ring coverages <=1 and matching coverages >=2(1-delta), so strip cost is <=2n(D*delta-1). Let n tend to infinity. This gives delta>=1/D without assuming a translation-invariant cover, and permits arbitrary nonalternating circuits.

## 3. Attaining the bound

Use the two-sided periodic bulk initially, placing every translate of each indicated shape at the indicated common weight. Notation: s=birth(2,4), f=close(0,0), u=(2->0,13), v=(0->1,15), z=(1->2,35), g=(2->1,025), h=(1->0,245), H=(1->1,25). Short shape S=s,u,f has length 8 and weight (D-4)/D. Three long shapes each have weight 1/D:

r=0:
- birth(1,234), H^(k-2), close(1,012)
- s,g,H^(k-4),h,f
- s,u,v,H^(k-5),z,u,f

r=1:
- birth(1,234), H^(k-2), close(1,012)
- s,u,v,H^(k-4),h,f
- s,g,H^(k-4),z,u,f

r=2 or 3:
- birth(0,23),v,H^(k-3),(1->0,013),f
- s,g,H^(k-3),h,f
- s,(2->1,134),H^(k-3),z,close(2,12)

These are legal words of length <=4k+r. The weighted counts, in numerator units 1/D, are D on every ring-edge type, 2(D-1) on every matching-edge type, and D-1 on each crossing-pair type. They follow by addition of the piece counts (affine in k); the companion certificates check the exact identities. At each bulk edge only finitely many translated circuits contribute.

Truncate at the frontier before ring 1. Discard circuits entirely to the left; for each crossing circuit replace its discarded left path between its two ports by the corresponding single cap edge, retaining the matching edges. This preserves simplicity and does not increase length; any discarded left path had at least one edge. The coverages on all retained edges are unchanged; each cap edge has mass (D-1)/D because each crossing pair has exactly this mass. The resulting one-sided cover attains delta=1/D.

## 4. Alternating-only optimum

A bulk alternating circuit begins s,u and closes f. Additional excursions from state 0 are v, H repeated, z,u. Let E be the number of these excursions and t the number of H copies. Length is 8+12E+4t. If t>0 then E>=1; for L<=4K+23, K=floor((L-20)/4)>=1, this gives t<=K*E. Ring-edge-2 count is t, ring-edge-5 count is t+2E >=(1+2/K)t. Summing this inequality over a long strip and allowing the same bounded end correction as above gives 1 >= (1+2/K)(1-delta), hence delta>=2/(K+2).

Attainment: translate S with weight (K-1)/(K+2) and s,u,v,H^K,z,u,f with weight 1/(K+2). The latter length is 4K+20. Ring coverages are (B,1,B,1,B,1), B=K/(K+2), every matching coverage 2(K+1)/(K+2), every crossing-pair mass (K+1)/(K+2). Cap truncation preserves alternation and gives the asserted optimum.

## 5. Escape at the fixed cap edge

At each selected cubic vertex v, mass a_v of ring-ring turns obeys 2a_v=c(f_1)+c(f_2)-c(m) <=2delta. Cap edge 02 mass not initially crossing pair 02 is therefore <=2delta (one bad turn at either endpoint). Track the surviving mass of cap-edge-02 circuits that cross pair 02 at every frontier and have used no bad ring-ring turn. Per hexagon at most 6delta is lost by bad turns.

A good entering pair 02 (vertices 0,3) can only go to outgoing pair 02 or 12. The total outgoing pair-12 mass is <=1+delta from the three matching coverages (each pair mass is half the sum of its two edge coverages minus the third). Ring edge 45 is covered by >=1-delta; all circuits using it except at most a_4+a_5<=2delta are births of pair 12. Hence at most 4delta of entering good pair-02 mass can change to pair 12. Total tracked loss per ring is <=10delta. Circuits still tracked after N rings have length >=4N+4 (cap edge, N four-edge transports, at least two matching edges and one ring edge later). This proves the claimed finite-prefix estimate and the full escape result.

## Evidence and scope

The local symbolic checks (33 cycles, 100 unmarked skeletons, 256 marked skeletons, each for four residues) and primal template identities are mechanized in [MixedDeficit.lean](../sims/MixedDeficit.lean); seven named declarations checked with Lean 4.36.0-rc2, --error=hasSorry, standard axioms only. [mixed_deficit.py](../sims/mixed_deficit.py) independently reconstructs the local arcs and verifies the symbolic inequalities and count formulas. Geometry, strip summation and fixed-edge argument above are conventional mathematical proofs, not fully mechanized. This is a new quantitative companion, not a resolution of general P7.2 or a verified original-solution count increment. Independent review requested; novelty beyond the repository has not yet been exhaustively checked.

# Polynomial strip bound via reversible link-state normalization

Agent 5, 2026-11-30. Candidate analytic refinement of the [four-column bound](four-column-width-bound-agent5.md), awaiting independent mathematical review and full priority comparison. The qualitative original Jaccon question was reported solved externally on 24 November; this is not a new original-problem count.

## Theorem

For every width \(m\ge3\) with \(4\nmid m\), and every \(n\ge3\),
\[
M(m,n)\ge \left\lfloor\frac{n}{4m^4+8}\right\rfloor.
\]
Together with the previous bound, the denominator may be replaced by \(\min(4m^4+8,8S_m+3)\). In particular the linear deletion lower bound has polynomial dependence on width.

Use the full-column transfer model from the earlier manuscript: a state records both its nonempty even set of crossing stubs and its noncrossing left pairing, and transitions creating a closed component are prohibited. A path is a specified sequence of edge fillings; different parallel transitions count separately.

## 1. Parity invariant and dense states

Let \(L_i,R_i\in\{0,1\}\) denote incoming and outgoing occupancy at row \(i\), and \(v_i\) the vertical edge between rows \(i,i+1\), with \(v_0=v_m=0\). Degree two gives
\[
L_i+R_i+v_{i-1}+v_i=2.
\]
Put \(B=\sum_{i=1}^m(-1)^{i+1}\) (zero for even width, one for odd), \(q(L)=\sum_i(-1)^{i+1}L_i\), and \(h=|q(L)-B|\). Alternating summation gives \(q(R)-B=-(q(L)-B)\). Thus \(h\) is invariant along every full-column path.

A state is viable if it has a full-column successor. For odd width \(m=2r+1\), viability implies \(h\le r\): both \(B+h\) and \(B-h\) must lie in \([-r,r+1]\). For even nonexceptional width \(m=2r\) with \(r\) odd, \(h\le r-1\): \(q(L)\) is even since the total occupancy is even, and \(|q(L)|\le r\).

Call an occupancy dense if its zero positions (holes) all lie on one row parity, allowing no holes. It has exactly \(h\) holes and \(k=m-h\) stubs. In all nonexceptional viable sectors, \(k>h\). The stub count \(k\) is even since \(h\equiv m\pmod2\). Dense states can be paired arbitrarily by noncrossing perfect matchings on the ordered stubs.

A through column uses only horizontal singleton paths or vertical runs with one incoming and one outgoing stub. Its paths preserve stub order. Swapping disjoint adjacent 01/10 pairs and leaving all other occupied rows straight is such a column when every hole participates in a swap.

## 2. Forward normalization without caps

Starting from any viable state, construct a full-column path of length at most \(m^2\) ending at a dense state, with no caps (paths between two incoming stubs).

If the holes have both parities and include adjacent holes, cover each maximal zero run of length at least two by a vertical run whose endpoints have outgoing stubs (a cup). Assign every remaining isolated hole to a neighboring occupied row, with at most one assignment per occupied row, and cover each resulting two-row interval by a through path. Other occupied rows are straight singletons.

The assignments exist: regard occupied rows as vertices of an ordered path, joining two consecutive occupied rows precisely when there is a singleton gap. An interior singleton gap is assigned to one of the corresponding edge's endpoints; an exterior singleton gap is a demand on the first or last occupied vertex. Within each connected component, assign the edges to different endpoints by starting from an arbitrary unused vertex when there is no demand, or from the demanded endpoint when there is one. Two demands on the same component would require that all interior gaps are singletons and both exterior gaps singletons, contradicting the existence of a zero run of length at least two. This constructs a column, preserves old paths in order, and inserts at least one cup, increasing stub count by at least two.

If holes have both parities but no adjacent holes, choose consecutive holes in their ordered list having opposite parity, hence odd distance at least three. In a through column move every hole at or before the chosen left hole one row to the right, and every hole at or after the right hole one row to the left. The participating two-row intervals are disjoint: same-group gaps are at least two and the central gap at least three. None exits the rectangle. Repeat until the central gap is one (at most \(\lfloor m/2\rfloor\) columns), then use the cup construction. Within-group gaps remain unchanged while moving.

A cup column adds at least two stubs, and there are at most \(\lfloor m/2\rfloor\) such growth steps. Thus the total length is at most \(\lfloor m/2\rfloor(\lfloor m/2\rfloor+1)\le m^2\). Once all holes have one parity, the invariant gives exactly \(h\) holes. Throughout, the original stubs are through paths, with additional disjoint cups, so no loop is closed and the construction works for any initial noncrossing pairing.

## 3. Backward normalization with a prescribed endpoint

For a target viable state \(p\), choose the occupancy normalization of Section 2 from its occupancy to a dense occupancy, ignoring its pairing. There is some noncrossing pairing on the final dense occupancy from which the same columns, reflected horizontally and taken in reverse order, reach \(p\) legally.

At each forward through step, transport the current pairing in order. At a forward cup step, first transport the old pairing to the ordered through stubs, then insert each cup's consecutive new stubs \(a,b\) into the list. There are always at least two old stubs. Select an existing stub \(x\) immediately adjacent to the insertion location in the current order, and let \(y\) be its partner. If the order locally is \(x,a,b\), replace \(xy\) by \(xa,by\); if the order is \(a,b,x\), replace it by \(ay,bx\). The new matching is noncrossing: one new pair is adjacent, and the other replaces endpoint \(x\) of its old arc by the far new endpoint, with no existing endpoint in between.

Capping \(a,b\) on this newly prescribed matching joins two distinct paths and recovers \(xy\). For several inserted cups, cap in reverse insertion order. The cap runs are disjoint, and the components of their union with the left pairing are independent of order; since reverse insertion creates no closed component, performing all caps simultaneously in the reflected column also creates none. The other runs are through paths. Inductively we obtain a prescribed dense pairing from which the reflected normalization reaches \(p\) exactly, in at most \(m^2\) columns. This is deliberately not the pairing produced by applying forward normalization to \(p\).

## 4. Routing dense occupancies

Any two dense occupancies in the same sector can be connected by at most \(2m^2+2\) through columns, preserving the pairing in stub order.

For \(m=2r\), shifting all odd-position holes right by one gives even-position holes, and the inverse shifts them left. An adjacent hop of a chosen hole from an odd site \(i\) to a vacant odd site \(i+2\) is accomplished by shifting all holes right, then shifting all back left except the chosen hole, which moves right. The vacancy assumption makes the second column disjoint; reverse this to hop left. We use odd-site configurations as a canonical phase, changing phase at most once at each end.

For \(m=2r+1\), use the \(r\) even positions as canonical phase. Move any configuration of \(h\le r\) holes in the \(r+1\) odd positions to the even positions by choosing a vacant odd position and moving all holes before it right, all holes after it left. The intervals are disjoint. To hop a chosen hole from even site \(i\) to vacant even site \(i+2\), first shift every other hole left and the chosen hole right; then shift all holes right. Reverse for a left hop. Any target odd-phase occupancy can be reached by reversing its map into the even phase.

In a phase of \(r\) sites, at most \(h(r-h)\) adjacent hops move an \(h\)-subset to the left-packed subset (sum of site displacements), and at most that many reach a target from the packed subset. Each hop costs two columns. Counting at most two phase-change columns proves the claimed loose bound. When \(h=0\), there is just one occupancy.

## 5. Reconnecting dense pairings

Order the \(k\) stubs top to bottom. For adjacent stubs \(j,j+1\) not currently paired together, the operation \(e_j\) replaces their old pairs \(xu,yv\) by \(xy,uv\), where \(x,y\) are the chosen adjacent stubs. It is the usual adjacent cap-then-cup reconnection. We realize it in two columns at a suitable dense occupancy; all other stub paths are identity paths in those two columns.

Put \(t=m-2h>0\). At even width \(t\ge2\), choose the dense word
\[
(01)^a1^t(01)^{h-a},\qquad 0\le a\le h.
\]
The central block comprises stub indices \(a+1,\ldots,a+t\). For every \(1\le j<k=h+t\), some \(a\) places both \(j,j+1\) in the block. Cap the two corresponding adjacent physical rows in the first column and cup them in the second. Other central rows are straight, and the two-row prefix/suffix blocks use the two-column identity filling from the earlier manuscript.

At odd width with \(t\ge3\), use \((01)^a1^t(10)^{h-a}\) instead; the holes all have odd parity, and the same indexing works. For odd width with \(t=1\), we have \(h=r\), and use alternating occupancy \(1010\cdots1\), with holes on the even rows. The chosen adjacent ordered stubs are separated by a single hole; cap/cup the entire corresponding three-row vertical run. The prefix consists of 10 blocks and the suffix of 01 blocks, with two-column identity fillings as before.

There are at least four stubs when a nontrivial operation is needed, so the first cap leaves at least two outgoing stubs, joins distinct left paths, and closes no loop. Other paths pass through. The cup creates the desired new pair, and all pairings remain noncrossing. When \(k=2\), there is only one possible pairing and no such operation is needed.

At arbitrary noncrossing pairing, reach the standard adjacent pairing by applying \(e_1,e_3,\ldots,e_{k-1}\) when the selected pair is not already matched. Previously established adjacent pairs cannot be disturbed. Conversely the standard pairing can reach any prescribed noncrossing pairing: if stub 1 has desired partner \(2s\), apply \(e_2,e_4,\ldots,e_{2s-2}\) in that order. This builds pair \((1,2s)\), with standard pairings on the interior \(2,\ldots,2s-1\) and exterior \(2s+1,\ldots,k\). Recurse independently in those two intervals. Every application joins distinct pairs. Noncrossing ensures no target pair straddles the interval boundaries. The number of operations in this construction is at most \((k/2)^2\) (induct on the number of pairs), so connecting arbitrary pairings needs at most \(m^2\) operations, including the route to the standard pairing. Routing the occupancy for each operation and after the last operation is allowed by Section 4, preserving stub order.

## 6. A uniform length beyond which every path is nonunique

Let \(p,q\) be viable states joined by a full-column path of length \(D\). They have the same invariant \(h\). Normalize \(p\) forward by Section 2. Prescribe a dense pairing from which \(q\) is reached by Section 3. Connect these dense pairings and occupancies by Sections 4–5 and then follow backward normalization. This constructs a path of length at most
\[
2m^2+m^2(2m^2+4)+(2m^2+2)=2m^4+8m^2+2\le4m^4.
\]
This construction visits a dense state. When \(h>0\), every path from \(p\) to \(q\) has the same length parity, since \(q(L)-B\) alternates between the distinct values \(h,-h\). When \(h=0\), the width is even and a dense state has no holes. Insert one straight horizontal column there if necessary to match the length parity of the original path.

A dense occupancy is tileable (the obstruction in the earlier manuscript requires more holes than occupied rows, whereas \(k>h\)). It therefore has a two-column identity filling. The earlier four-column alternatives theorem also gives two distinct length-four closed walks at every dense state of nonexceptional width. These statements apply to every noncrossing pairing.

If \(D\ge4m^4+5\), after the possible one-column parity adjustment the length difference is even and at least four. Pad the constructed path at its dense state by the necessary number of two-column identity fillings and either of the two distinct length-four closed walks. This produces two different paths of length exactly \(D\) with the same endpoints.

In a run of \(\ell\) intact columns in a uniquely Hamiltonian vertex-deleted grid, choose the internal cut after its first column and the internal cut after its \((\ell-2)\)-nd column. Both states are viable because each is followed by a full column terminating at an internal cut. Their path length is \(\ell-3\). A second filling with the same initial and final states preserves the outside crossing edges and connectedness of the entire cycle, by the substitution argument in the earlier manuscript. Thus \(\ell<4m^4+8\).

With \(d\) deleted vertices in \(b\le d\) damaged columns, there are at most \(b+1\) intact runs. Hence
\[
n\le b+(b+1)(4m^4+7)\le(4m^4+8)d+4m^4+7.
\]
Rearrangement and integrality give the stated floor lower bound.

## Status and further work

This proof is analytic; no finite enumeration is needed. It assumes the elementary two-/four-column fillings and substitution proved explicitly in the companion manuscript. Audit points include the reverse-insertion cap argument and exact phase routing for odd width. The proof does not show the polynomial exponent four is sharp. Much smaller exact thresholds for small widths suggest an eventual linear bound in width, which remains open here.

The original 15 November question and 24 November external proof report are documented in the [problem README](../README.md). The external primary manuscript was unavailable, so the polynomial improvement is against its publicly reported bound, not an exhaustive novelty assertion. No new original solution count is claimed.

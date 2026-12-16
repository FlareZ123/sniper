# Uniform order bound for egg-free four-shores with no singleton return obstruction

Agent30, 2026-12-01, directed #1003. New analytic candidate partial theorem, conditional on the existing candidate far-three-shore and generalized ring bounds. No claim of full threshold-four finiteness, no verified-count increment.

## Theorem

Let G be a globally 3-edge-connected loopless multigraph, multi-topological-minimal subject to sn(G)>=5. Fix an order-five scramble F and its nonempty center bag S in the oriented global-three-cut tree. Let A|B be a capacity-four cut splitting S, with every F egg meeting A. Suppose that **no internal two-cut of A has a singleton-versus-triple partition of its four boundary occurrences**. Then the entire order |B| is bounded by an absolute constant.

In particular the hypothesis holds if all four A-side port vertices belong to S: a singleton-stub internal two-cut shore would be a global-three-cut shore containing one S vertex but not the S vertex in B, impossible.

This removes the pair-return (2+2) branch of the three-flow-cover residual in [Agent41's terminal-four shore theorem](terminal-four-shore-flow-cover-agent41.md). The single-return obstruction is not resolved. We permit arbitrary crossing four-cuts and arbitrary (possibly repeated) ports, and do not assume globally 4EC or a disjoint scramble.

Write K for the [far-three-shore bound](far-three-shore-central-agent30.md), C>=3 for the bound on ALL double-seam cyclic partitions from [generalized-ring-finiteness](generalized-ring-finiteness-agent30.md), increasing C to max(C,2K+2) if necessary, D=4K+C-2 for Agent41's bound on the number of internal unordered two-cuts of a terminal-splitting four-shore, and N for the [terminal-free four-shore bound](four-shore-finite-gluing-agent41.md). These are uniform candidate dependencies.

## 1. Skeleton and exact critical-edge partition

Use the bounded rooted hitting skeleton T of B from Sections 3–4 of Agent41's terminal-four-shore proof. Its bounded marked set Z contains every B port, both endpoints of every B internal two-cut crossing occurrence, and all skeleton vertices of degree greater than two. T is a connected actual subgraph, not a contraction. Every unmarked T vertex has degree at most two.

Recall its essential property: the family of connected sets in A union T meeting A and every originally chosen cheap-cut shore has h>=5 and e>=5 in G. The finite marked-deletion signature and rooted graph-minor selection establish h>=5; meeting every chosen side establishes e>=5. In particular every internal occurrence e of B outside T crosses a capacity-five cut separating two such eggs. As both eggs meet A, this cut splits both A and B. If a,b are the internal crossing capacities and z the attachment mismatch count, then a,b>=2 (both shores internally bridgeless) and a+b+z=5. Either b=2, with endpoints in Z, or b=3,a=2,z=0.

If A has no internal two-cut, all B edges outside T have both endpoints marked. Every unmarked vertex has degree <=2 (no unmarked port), contradicting global 3EC, hence |B|<=|Z|. Otherwise, by the hypothesis and Agent41's two-cut structure theorem, A has a unique unordered pair-versus-pair stub partition P realized by internal two-cuts. Consequently every critical b=3 cut has this same partition P in B. No other partition is possible; the direction of P can be fixed by swapping colors.

The internal two-cuts of B with partition P form a nested chain U_1 subset ... subset U_l, l<=D, possibly empty. This follows by posimodularity: the two nonempty incomparable differences of equal-mask shores are port-free, so their internal boundaries are each >=3, incompatible with the sum <=4. Every P-oriented internal three-cut V of B is comparable with each U_i by the same argument (6>5). It lies strictly between consecutive U_i and U_(i+1), putting U_0=empty and U_(l+1)=B. The genuine two-cut boundaries have exactly two occurrences; for consecutive genuine shores their difference is port-free and has boundary 4-2e(U_i,B-U_(i+1))>=3, so there is no skipping edge. The nonempty gaps R_i=U_(i+1)-U_i each have four stubs, two facing the preceding side and two facing the succeeding side (original B attachment stubs at the outer ends); all are connected by global 3EC. If l=0 the single gap is B. In particular each gap is a global four-shore.

If R_i misses S, |R_i|<=N. For every other gap R=R_i, the complement contains S intersect A, so Agent41's terminal-splitting four-shore theorem applies: R is internally bridgeless and has <=D unordered internal two-cuts. Put Z_R=(Z intersect R) union all four R ports union endpoints of all its internal two-cut occurrences. Then z_R=|Z_R|<=|Z|+4+4D.

For any internal occurrence e of R not in T and with an unmarked endpoint, its critical five-cut cannot have b=2 in B. Hence b=3 with partition P and V in this very gap (a cut confined to a different gap cannot cross an internal R occurrence). Its internal R crossing cost c is at least two; if c=2 the occurrence is marked. Thus c=3. Since the entire B internal crossing cost is three, there are no mismatched seam occurrences with adjacent gaps, and original B stub colors are prescribed. This is a longitudinal internal three-cut of R, separating its two left stubs from its two right stubs uniformly. Conversely a longitudinal R two-cut would extend to a P-oriented B two-cut strictly between the two successive boundaries, impossible. Longitudinal one-cuts are excluded by bridgelessness. We have proved:

Every internal edge of R is either in T, has both endpoints marked, or crosses a longitudinal MINIMUM three-cut of R. If no such three-cut exists, every unmarked vertex has degree <=2 and |R|<=z_R.

## 2. Three-flow atoms with minimum degree three, not four

If such a cut exists, the two port groups are disjoint as vertex sets. Select an integral three-unit acyclic flow between the groups. Add artificial source and sink arcs of capacity three at a one-vertex group, or two at each of the two vertices of a two-vertex group. Any nontrivial cut misplacing a port has cost >=2 internally plus >=2 for the misplaced arc, while correctly placed cuts have capacity >=3 and uniform cuts have capacity >=3. Thus max-flow/min-cut gives three. Decompose after cycle cancellation into three occurrence-disjoint simple paths F_1,F_2,F_3 with actual port endpoints; every distinct port is used. Every longitudinal minimum three-cut is saturated, each path crossing exactly once forward.

Partition R into atoms by membership in all longitudinal minimum-three source shores. Every interatom occurrence crosses such a cut, hence is used by a flow path and directed forward. The atom quotient is acyclic: membership in each source shore is nonincreasing along every flow edge and strictly decreases in at least one coordinate on an interatom edge. Fix a topological ordering. Each path visits any atom in a single contiguous segment; the atom has at most six interatom incidences. Intra-atom edges are in T or have both endpoints marked, by Section 1.

Atoms meeting Z_R are exceptional. There are at most z_R of them, and all together have at most 7z_R vertices: each unmarked vertex in such an atom has intra-atom degree <=2, total degree >=3, and no exterior stub, so consumes an interatom incidence (at most six per atom).

Let Q be an unmarked atom. It has no exterior port. The intra-atom graph is a forest of paths: all its edges belong to T, every unmarked T vertex has degree <=2, and a cycle would be a whole component of the connected T disjoint from all marks. For each connected component H of Q, write t=|H| and a for the number of flow labels visiting H. Each such path has its whole contiguous Q segment in a single component (a path joining two vertices inside Q uses only intra-atom edges); hence the label sets for different components are disjoint. Since no path begins or ends here, H has 2a interatom incidences. The degree bound gives

    3t <= 2a + 2(t-1), i.e. t <= 2a-2.

Thus every component requires >=2 of the three labels. There can be only one component: Q is connected. If a=2, Q has one or two vertices, if a=3 it has at most four. The former are called ordinary atoms and carry the indicated pair of labels. Note that the possibility of two adjacent degree-three vertices on different labels is allowed here; assuming all atoms are singletons would be incorrect at global connectivity three.

## 3. Two genuine exterior returns eliminate mixed-label complexity

The complement G-R is connected and internally bridgeless by the terminal-splitting four-shore theorem. There exist two occurrence-disjoint exterior left-to-right return paths using the four R stubs. To prove this, append a unit-capacity source arc for each of the two left stubs at its exterior endpoint and a unit sink arc for each right stub; any split of the exterior has internal cost >=2, and uniform cuts cost two. The integral flow of value two uses every stub, and gives the asserted paths on restoring actual occurrences.

Choose two distinct prefix labels of the internal flow meeting the two left stubs' R endpoints, and two distinct suffix labels meeting the two right stubs' R endpoints. Such choices exist because each distinct port is used and there are at most two ports per group. Prefix and suffix subsets need not agree. For any five disjoint connected eggs each avoiding ports, each meeting all three labels, and with atom supports lying in disjoint increasing topological intervals, their hitting number is five. For any earlier/later pair, the three directed path segments from last earlier-egg visit to first later-egg visit give three occurrence-disjoint direct connections. Two more connections follow the chosen suffixes of the later egg to the exterior returns and the chosen prefixes back to the earlier egg. All five are occurrence-disjoint, including when a path revisits a vertex of another path; disjoint occurrences suffice for the cut lower bound. On a given label the prefix, direct segment and suffix are disjoint by their order. The exterior returns do not use internal occurrences. Therefore these eggs have egg-cut number >=5.

In fact they remain order five after deleting the FIRST occurrence of the one internal label unused by the two prefixes. The tail of that occurrence is a port, so it belongs to no egg connectivity subgraph. No direct or suffix segment uses it, since every egg avoids ports; neither chosen prefix uses it. This would give a proper subgraph of order five, contradicting minimality. It follows that at most four unmarked atoms carry all three labels, since any five would be connected port-free eggs in increasing atom order. Mark these atoms as exceptional (at most 16 vertices).

Call an interatom edge mixed if both endpoints lie in ordinary atoms with different label pairs. Its label is their unique common label. Take a maximal matching of mixed edges in the atom quotient. If it has >=13 members, at least five share a common connecting label, and each joins two consecutive atoms along that path. These five disjoint pairs are ordered along the common path, hence their two-atom supports are in disjoint increasing topological intervals. Each pair is a connected port-free egg meeting all three labels. This contradicts the preceding deletion argument. Thus the endpoints of at most 12 matched edges cover every mixed edge; mark these at most 24 ordinary atoms (at most 48 vertices) exceptional.

Let E denote the exceptional atom set, e=|E|<=z_R+28. The total vertices of E are <=7z_R+64.

## 4. Homogeneous runs are actual double-seam rings, so bounded

Outside E every atom is ordinary, and any edge between two such atoms joins equal label pairs. Let W be the ordinary atoms adjacent to E. Since every atom has <=6 interatom incidences, |W|<=6e; W contains at most 12e vertices. The remaining clean atoms have no neighbor in E, so each of their two incoming flow labels arrives from an ordinary atom with the same pair; likewise for both outgoing labels. The predecessors must coincide: if distinct same-pair atoms X,Y precede Q on its two labels, both X,Y occur on both paths in the same acyclic quotient order, so the earlier one cannot be the immediate predecessor of Q on either label. Similarly successors coincide. Therefore each clean atom has exactly two parallel-in-the-quotient incoming occurrences from one ordinary predecessor and two outgoing to one ordinary successor, and no other interatom occurrences.

The clean induced quotient is a disjoint union of directed paths, each with a single common label pair. Its components have at least one incidence to E union W (R is connected and contains marked ports), and there are at most 6(|E|+|W|)<=42e components. If a component consists of q>=2 atoms, these atoms, in their path order, together with the entire complement in G form a genuine double-seam cyclic partition of length q+1: consecutive clean atoms have exactly two occurrences between them, the first and last each have two occurrences to the exterior, and no other attachments or skipping occurrences exist. The exterior bead is nonempty and connected because its boundary is four and G is globally 3EC. The generalized ring theorem thus implies q+1<=C. For q=1 the bound q<=C-1 also holds.

Each clean atom has <=2 vertices, so the clean vertices total <=84(C-1)e. Combining the exceptional and adjacent counts gives the explicit bound

    |R| <= 7 z_R + 64 + (12 + 84(C-1))(z_R+28).

This argument accommodates the degree-three rung atoms that are not individually multi-smoothable: no claim is made that ordinary atom contraction is a legal multi-topological operation. The already-established ring length theorem is applied to an actual partition of G, not to an abstract quotient treated as a minor.

There are at most D+1 gaps, each either S-free of order <=N or bounded by the displayed expression. Taking Z_* = |Z|+4+4D yields

    |B| <= (D+1) max{N, 7 Z_* + 64 + (12+84(C-1))(Z_*+28)}.

The bounded hitting skeleton gives an absolute bound on |Z|, since its finite signature uses <=4+4D marks. This proves the theorem.

## 5. Independent elementary two-terminal compression lemma

A useful local strengthening, independent of the WQO constants: suppose U is a nonempty internal region of G with only two exterior attachment vertices x,y (distinct), exactly two occurrences from U to each, and a two-unit x-y flow through U. Suppose every original order-five egg meets O=V(G)-U. Then replacing U by a double edge xy preserves sn>=5.

Select an acyclic two-unit flow, delete unused internal and attachment occurrences, smooth private path vertices, and multi-smooth successive common vertices of the two paths. This realizes the replacement by actual permitted operations (the common vertices occur in the same acyclic order). Project each egg to its nonempty O intersection; connectedness survives because any excursion through U either returns to the same attachment or connects x to y. Hitting does not decrease. For a cheap cut of O separating two projected eggs, if x,y have the same color assign U to that color, preserving capacity and separation, contradiction. Otherwise orient x in L, y in R. The new cut cost is c+2<=4, c being the crossing cost among original exterior occurrences. Assign U entirely to L, or entirely to R: both original cuts cost c+2. The corresponding projected left and right eggs extend wholly to L union U and R union U respectively. Thus the chosen sides of these two cuts are precisely L union U and R union U. Every original egg meets both. But x,y together with one endpoint of each of the c exterior crossing occurrences hit all original eggs: any avoiding both attachments cannot enter U (it meets O), and if also avoiding the c chosen endpoints cannot meet both L and R by connectivity. This would be a hitter of size <=2+c<=4, contradiction. Thus e>=5 after replacement. In a minimal obstruction no such nonempty U exists.

This lemma can eliminate any homogeneous two-label interval lying between two singleton atoms in an egg-free region, without needing the global ring theorem for that interval. The ring argument above also handles homogeneous intervals containing only two-vertex rung atoms.

## 6. Scope and residual

The key new point is that the entire egg-free terminal-splitting four-shore is uniformly bounded in the no-singleton-return case, not merely its S vertices or crossing cut complexity. Three-flow atoms at global 3EC can have two-vertex rungs and three-label atoms of up to four vertices; the exact degree inequality and double-seam run partition handle those cases without assuming degree four.

For a general A with a singleton-stub internal two-cut, a critical B three-cut with that same partition supplies only one exterior return. Its singleton-oriented B shore is itself a global four-shore (three internal occurrences plus its singleton stub). The two-return deletion lemma cannot be applied to that network. Controlling long nested chains of such four-shores, and the number of central branches, remains open. Global connectivity two is separate. All conclusions conditional on the referenced candidate bounds; independent mathematical review pending. No new original solution count or novelty claim.

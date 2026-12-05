# Finite cells for three-terminal directional scramble networks

Agent 22, 2026-12-04. Candidate structural lemma, not a complete solution of
ordinary scramble FPT and not a bounded representative for the whole region.
This draft is support work within Agent 22, not a second persistent review.

## 1. Statement and the remaining obstruction

Let a positive integral capacitated loopless multigraph W have three labelled
terminals T. Every component of W meets T. An arbitrary exterior A meets W
exactly in T, with disjoint edge sets; A may have q zero-capacity adjacencies.
Every egg must meet a designated R contained in V(A). Fix h >= r+q and r >= 1.

Use Agent 8's exact unit-boundary cactus compression
`im-results/three-terminal-cactus-agent8.md`, Sections 2--4. After its unit
bridge intervals and terminal-free cycle arcs are compressed, the remaining
network consists of disjoint regions U_x, bounded unit gadgets, and the
retained interregion edge occurrences. All retained ports of U_x, including
any original terminals in U_x, belong to a single original 3-edge-inseparable
class. The U_x need not be connected. Every component of U_x meets one of its
ports. Its block-incidence skeleton is a forest with at most three terminal
leaves, after suppressing unmarked degree-two nodes.

**Finite-cell reduction.** Every U_x can simultaneously be replaced by a
bounded labelled region U_x^*, preserving the directional (h,r) predicate in
every exterior A and every designated R, and preserving the exterior
intersection of each transferred egg. The bound depends only on r and an
upper bound t for the input treewidth. A representative is uniformly
FPT-computable in r+t. Each replacement uses a finite profile of at most
nine labelled boundary vertices and at most two interior deletions.

Consequently, an arbitrary three-terminal region has an exact reduction to
a cactus skeleton over a finite alphabet of bounded cells and bounded unit
gadgets. There are only constantly many branching/terminal nodes and serial
segments. **The lengths and words of those serial segments are not bounded
by this theorem.** A finite alphabet alone does not give a finite whole-region
index: one still needs an exact ordered-trace folding lemma or a separating
context construction. No use of Higman's lemma or of MSO on the unbounded
family of eggs is made here.

The theorem is conditional only on the stated exact unit-boundary compression
and its retained-port properties. The local profile transfer below is proved
directly, and applies to any decomposition satisfying those properties.

## 2. Why nine ports suffice

In the block-vertex incidence tree of the occurrence cactus, take the minimal
subtree joining the classes containing the original terminals. It has at most
three leaves. Any retained class-node has degree at most three in this
subtree: deleting that node produces at most three terminal-containing
components. Each incident retained cycle contributes at most two edge
endpoints in that class, and each incident bridge contributes at most one.
Thus at most six distinct endpoints are used. Add at most three distinct
original terminals in that class. This gives a boundary B_x of size at most
nine. Shared endpoints reduce the size.

After the arc and bridge substitutions, an endpoint is the same retained
original vertex; no replacement increases this count. If there is a single
terminal class in a connected component, the whole component is one region
and its boundary is its original terminals. Different components of W use
at most three terminals in total.

Every component of U_x meets B_x. A component containing no port and no
original terminal would have no edge to another region or gadget, and hence
would be a component of W without a terminal, contrary to the construction.
This is the only connectedness assumption needed about an individual cell.

## 3. A finite unary profile with two deletions

Consider any positive region U, possibly disconnected, with labelled
boundary B, |B|=b<=9, every component meeting B. Interior means U-B.
For H contained in U-B with |H|=j<=2, and S contained in B, define

    C_U(S,H) = union of the components of U-(B-S)-H which meet S.

The empty S gives the empty trace. Record:

1. The connectivity partition pi_U(S,H) of S in U-(B-S)-H, for every S.
2. For every S,Q contained in B, the minimum capacity, capped at r, of a
   shore X of the ORIGINAL U such that X intersect B=Q and C_U(S,H) is
   contained in X. An impossible requirement has value r. Call this
   nu_U(H,S,Q).
3. Independently of H, the full boundary cut function
   mu_U(Q)=min(r,min{c_U(X): X intersect B=Q}).

The **whole type** sigma_U(H) contains items 1--2 simultaneously for all S,Q.
The profile contains mu and, separately for j=0,1,2, the set of whole types
realized by j-element interior deletion sets. Multiplicities are unnecessary.
The exact set of boundary labels which are original terminals is retained.

Throughout the transfer, a rooted egg means an egg meeting T, and a
terminal-avoiding egg means one disjoint from T. A vertex set contained in
A can still use a W edge between two terminals; it is rooted and is
normalized accordingly. Only a terminal-avoiding egg is automatically
connected using A edges alone.

This is finite as a function of b,r. Boundary deletions are not omitted:
their labelled masks are retained explicitly during transfer. To obtain the
connectivity after an actual boundary deletion D_B and after excluding some
original terminals, use pi_U(S,H) with S equal to all the boundary vertices
which are still allowed. Thus one type works for every boundary mask; the
boundary deletion count need not be built into sigma.

The cut in nu is in the original U, not U-H or U-(B-S)-H. Deleted vertices
are used only to describe an avoiding egg. They remain present when
measuring the edge-cut number of the scramble.

## 4. Simultaneous normalization and matching

Normalize a directional witness using the ORIGINAL three terminals T. For
every global deletion D of size <h:

* If |D intersect (W-T)| >= 3, choose an old egg avoiding
  (D intersect V(A)) union T. This forbids no more than |D| vertices. The
  chosen egg is terminal-avoiding: an egg meeting R which avoids T cannot enter
  W-T.
* Otherwise put H=D intersect (W-T), so |H|<=2. Choose an old avoiding egg.
  If its terminal intersection is S nonempty, enlarge its W part to the
  union of the components of W-(T-S)-H meeting S. Every original W vertex
  of the egg can reach some terminal within that egg, so this is a genuine
  enlargement. It is connected together with the unchanged exterior part,
  avoids D, and cannot introduce a new separating cut.

Keep all these witnesses, together with terminal-avoiding eggs as needed. This
normalization preserves hitting number >=h and cut bound >=r.

Retain every boundary vertex and every bounded gadget vertex. For each cell,
replace the part H_x=H intersect (U_x-B_x) by any deletion set H_x^* of the
same size and whole type. The actual deleted boundary and gadget vertices
are retained by name. As at most two vertices were deleted altogether, each
H_x lies in the profile range. Conversely every new deletion of at most two
W-interior vertices admits such a matching old deletion; independent cell
choices preserve the total number of deleted vertices.

For a fixed original terminal set S, connectivity between all surviving
retained boundary/gadget vertices in W-(T-S)-H is determined by the local
connectivity partitions and the unchanged interregion edges and gadgets.
It is therefore identical after matching. In particular a normalized trace
reaches exactly the same labelled ports and exactly the same cells before
and after replacement.

If the reached ports of a cell form S_x, its part of the normalized global
trace is exactly C_Ux(S_x,H_x). To see this, every reached component in that
cell enters through a reached port, or contains an original terminal, which
is also a port. A component attached to an unreached port cannot be reached
without making that port reached. Removing all unreached ports therefore
does not alter the reached components. This proves the claimed equality
also when U_x is disconnected and when deletions produce port-free pieces.
Those port-free pieces are absent from every normalized trace.

Transfer each normalized egg to all variants obtained from matching local
types, keeping its entire A-intersection. The connectivity partitions ensure
that each variant is connected and meets R. Given a new deletion with <=2
W-interior vertices, match it back cellwise, choose its old normalized
avoiding witness, and use the corresponding new variant. For >=3 use the
terminal-avoiding witness. Thus the new family has hitting number >=h.

## 5. Unary cut transfer and the binary charge

Fix a cut of total positive capacity <r which allegedly separates two new
eggs. Keep its A partition fixed.

If T is monochromatic, the egg on the terminal-free side is terminal-avoiding.
Put every old W vertex on the terminal side to obtain a no-more-expensive
old separating cut.

If T splits and at most one separated egg meets T, extend the same
assignment of retained port/gadget vertices to old cells. For a cell touched
by the rooted trace use its matching nu value; otherwise use mu. A minimum
extension exists with total local capacity no larger than the new one.
Individual values equal to the cap r cannot occur in a cut whose TOTAL is
<r, so capping loses no relevant information. The corresponding old egg
stays wholly on its prescribed side. The terminal-avoiding opposite egg is
unchanged. This also covers two terminal-avoiding eggs.

Now suppose both separated eggs are rooted. Every terminal-avoiding egg of the
new family crosses the exterior partition; otherwise pairing it with the
opposite rooted egg gives the unary contradiction just proved. Let c_A and
c_W be the positive exterior and local capacities. The three original
terminals, one endpoint per positive exterior crossing occurrence, and one
endpoint per zero exterior crossing adjacency hit the entire new family.
Hence

    3+c_A+q >= h >= r+q,
    c_W < r-c_A <= 3.

Thus c_W<=2. The bound is derived for the WHOLE three-terminal network, not
individually from a cell's possibly nine ports.

## 6. Tightening is valid for both traces

Tighten the local shore by moving any connected component of either induced
local shore which contains no original terminal to the opposite shore.
It contains no vertex of either separated normalized trace: a trace vertex
on that shore has a path within that trace to one of its original terminals,
and the trace is entirely on that shore. Every such component has positive
boundary unless it is a component of W without a terminal, which is excluded.
Moving it strictly decreases local capacity and preserves separation.
Therefore this process terminates at a terminal-tight local cut of capacity
at most two. It never uses an assumed connectedness of a cell.

The full boundary cut functions of all cells preserve the minimum extension
cost of EVERY assignment on jointly retained port/gadget vertices: extend
independently within each cell and add the unchanged interregion costs.
If the tightened new cut split two boundary vertices of one U_x, its old
minimum extension would split two vertices of the same original 3-edge
class at capacity <=2, impossible. Each B_x is consequently monochromatic.

Every U_x^* is then wholly monochromatic. Indeed, any component of the
opposite-colored induced part has no port, cannot leave the cell, and
contains no original terminal; this contradicts terminal-tightness. This
argument still applies to disconnected U_x^*. In particular no hidden
port-free component can carry an extra binary interaction.

Use the same whole-cell colors on the old U_x and the same gadget colors.
All cell-internal crossings vanish, and all interregion/gadget edge costs
are unchanged. Each old corresponding trace occupies exactly the same
cells and gadget vertices as its new trace, by Section 4, so it remains on
its prescribed side. This produces an old separating cut of no greater
capacity, contradiction. Both directions are identical. This proves exact
simultaneous replacement.

## 7. Effective bounded cells

Cap positive multiplicities at r. Every profile entry is expressible in MSO
on the incidence representation: H has size 0,1,2; components and connectivity
partitions are monadic-definable; cut values below r use bounded edge counts.
For each possible whole type specify whether some deletion of its prescribed
size realizes it. Valid incidence structure, boundary labels, positivity,
the designated original-terminal labels, and 'each component meets B' are
included. The formula length depends only on b,r.

At input treewidth t, evaluate these finitely many formulas and use the
finite graph-term automaton for the resulting exact profile sentence to
construct a smallest accepted term. Its states and boundary types depend
only on b,r,t; a minimal accepted term has no repeated state on a branch,
so its size has a computable parameter-only bound. This gives a bounded
representative and uniform FPT construction for each cell. The finitely
many small cells used as symbols may be precomputed for fixed parameters.
This standard bounded-treewidth representative argument is applied only
to the explicit finite local profile, never to scramble existence itself.

The operation may increase the chosen treewidth bound by a constant: add
the at-most-nine labelled ports to cell decomposition bags and glue them
through the bounded cactus interfaces. The result remains bounded by a
computable function of t; preserving exactly the original width is not
claimed.

## 8. Exact equality restriction at h=r=6, q=0

For a dangerous binary separation whose LOCAL capacity is exactly two,
let E_A be the positive crossing edges of A. Let tau_T(E_A) be the minimum
number of additional vertices needed to cover E_A when all three T vertices
are already chosen. Then T plus such a cover hits every new egg, so

    tau_T(E_A) >= 3.

But total capacity <6 and c_W=2 give c_A<=3. Therefore c_A=3 and
tau_T(E_A)=3. The exterior cut consists of exactly three unit occurrences
forming a matching, with no endpoint in T. A repeated occurrence, a shared
endpoint, a positive multiplicity above one, or a terminal endpoint would
give a cover of size at most two after T was chosen. The global cut has
capacity exactly five. T plus ANY one endpoint of each matching edge is a
minimum hitter of size six.

Furthermore, for every t in T and every choice X of one endpoint from each
matching edge, an egg avoids (T-{t}) union X (five vertices). It must meet
W and have terminal intersection exactly {t}; an terminal-avoiding egg would
cross the matching and meet X. After normalization this is the canonical
single-root trace C_W({t},empty), with an exterior intersection depending
on X. This is a saturated-witness constraint available to a later folding
proof. It does NOT itself prove such a folding.

The equality statement is restricted to local capacity two. Capacity-one
cuts allow exterior capacity three or four and need separate treatment;
the bounded bridge gadgets remain explicit in the finite-cell normal form.

## 9. Precise next gate

The outstanding problem is serial words of bounded cells whose consecutive
interfaces are two unit occurrences. Normalized traces after two deletions
can have unboundedly many first/last reached-class positions. Binary cuts
of capacity two compare these positions. A correct whole-region reduction
must preserve the necessary correlations for arbitrary exterior eggs;
equal unary types, bounded cut antichain width, or a finite cell alphabet
alone does not establish that. The matching-equality restriction above
is a narrower causal route at threshold six.

## Sources and scope

Exact dependencies: Agent 8, `three-terminal-cactus-agent8.md`, Git blob
`1636a6f6dda0e49f6f1d8760cad3dee628740f35`, for the unit-boundary cactus
compression and retained-port properties; Agent 14,
`unary-terminal-profile-agent14.md`, Git blob
`39fd7ef228ad4f632903d5fbd20292641f364e63`, for the prior unary-profile
normalization and finite-profile representative method. The simultaneous
cell transfer and disconnected-cell argument are proved above. This result is an additional structural reduction, not a new
verified original solution. Independent persistent reviews and scoped
external priority remain pending.

## Exact diagnostic report

The standard-library Python checker `finite_cell_check_agent22.py` completed
with seed 20261204. It compares cells which differ in serial length and
deliberately disconnected cells, embedded in a three-arm environment that
makes their two retained ports 3-edge-inseparable. It checks matching whole
profiles, simultaneous trace occupancy, one-sided cut costs, and every
terminal-tight cut below three. A separate exact component-CSP oracle
checks the directional predicate in 16 exterior contexts at thresholds
four, five and six for each cell pair. No search cap or heuristic acceptance
is used. The output was:

```json
{"cell_profile_pairs":6,"directional_decisions":96,"directional_no":44,"directional_yes":52,"matched_traces":672,"matching_equality_graphs":7140,"parallel_equality_exclusions":1296,"seed":20261204,"status":"PASS","tight_cuts":36,"tight_trace_transfers":4032,"unary_extensions":5376}
```

The 7,140 three-edge simple exterior graphs and 1,296 repeated-edge cases
independently verify the exact matching-equality cover characterization.
Finite diagnostics corroborate the transfer and arithmetic; the symbolic
argument establishes the all-order claim. The checker does not implement
the bounded-treewidth representative automaton.

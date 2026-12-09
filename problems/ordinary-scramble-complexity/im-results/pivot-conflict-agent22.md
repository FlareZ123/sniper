# Fixed-witness pivot conflict at order six

Agent22 support result, 2026-12-05.  This is a separate continuation of the
finite-cell reduction, not a claim of finite whole-region representatives.

## Statement and scope

There is a positive-integral-capacity graph on 19 vertices with a three-terminal
region consisting of two serial cells, an exterior, and a directional scramble
of order six, such that two exterior cuts induce the same terminal bipartition
but force different pivot cells for that fixed scramble.  Both exterior cuts
are unit three-edge matchings, with no endpoint at a terminal.

The example refutes a rule that assigns one pivot per terminal bipartition
while preserving every existing witness.  It does **not** refute the existence
of a different witness with common pivots.  Indeed, this very graph has such
witnesses, as the exact checker also verifies.

The graph is a valid instance of the positive integral multigraph model used
in the finite-cell argument: replace a capacity-six edge by six parallel unit
edges if desired.  No assertion about a 19-vertex simple unweighted example
is made.

## Graph and witness

Let the five disjoint vertex bags be

\[
 L=\{0,1,2,3\},\quad M=\{4,5,6,7\},\quad
 R=\{8,9,10,11,12\},\quad U=\{13,14,15\},\quad
 V=\{16,17,18\}.
\]

Make every bag a clique with each edge of capacity six.  Add the following
unit edges, and no others:

| Location | Unit edges |
|---|---|
| Exterior between L and M | 1–5, 2–6, 3–7 |
| Exterior between M and R | 4–10, 5–11, 6–12 |
| Left end of the region | 0–13, 0–14 |
| Between its two cells | 14–17, 15–18 |
| Right end of the region | 16–8, 17–9 |

The exterior is induced by \(A=L\cup M\cup R\).  All its vertices are
designated roots.  The region has vertex set \(\{a,b,c\}\cup U\cup V\),
where \(T=\{a,b,c\}=\{0,8,9\}\), and contains the last three rows of unit
edges and the internal edges of U and V.  Thus it meets the exterior exactly
in T.  Its cell chain runs from a through U and V to b,c.

Define the egg family \(\mathcal E\) to consist of every connected vertex set
E that meets A and each of the following four vertex sets:

\[
 M\cup R\cup V,\qquad L\cup U\cup V,\qquad
 R\cup U\cup V,\qquad L\cup M\cup U.                 \tag{1}
\]

This is a finite, explicit definition of the witness; it does not depend on
the checker selecting an unknown subfamily.

## Order of the witness

Every cut of capacity less than six keeps each heavy clique bag monochrome.
The quotient is the five-cycle L–M–R–V–U–L, with consecutive capacities
3,3,2,2,2.  Up to complement it has exactly nine cuts of capacity less than
six: three pairs of region links, of capacity four, and six pairs consisting
of one exterior link and one region link, of capacity five.

For a cut using two region links, one shore is an interval of region cells
and has no vertex of A.  It therefore contains no egg.  For the six other
cuts, write

\[
 X_{i,j}=A_i\cup\bigcup_{s\le j}U_s,
 \quad A_1=L,\quad A_2=L\cup M,\quad (U_1,U_2)=(U,V),
 \quad j=0,1,2.
\]

Require each egg to meet X_{i,j} when j is at least t_i, and its complement
otherwise.  The thresholds \((t_1,t_2)=(2,1)\) give precisely the four
nonredundant requirements (1).  Every egg consequently meets the selected
shore of each cheap cut.  No cheap cut can separate two eggs, so the egg-cut
number is at least six.

The independent checker enumerates every one of the
\(\binom{19}{5}=11,628\) five-vertex sets D.  For each, it verifies that a
component of G−D meets A and the four sets (1).  Such a component is an egg
avoiding D.  Conversely, if an avoiding egg exists, the component containing
it has these same upward-closed intersection properties.  Thus this test is
an exact certificate that the hitting number is at least six.  Five-vertex
sets suffice: every smaller set extends to one of them.

The six vertices \(T\cup\{1,2,3\}\) hit all eggs.  An egg meeting the region
and avoiding T cannot connect to A.  An egg contained in A and avoiding T
must meet both L and R by (1), and hence crosses the first exterior matching
and meets \(\{1,2,3\}\).  Therefore the hitting number is exactly six, and
the scramble has order exactly six.

## Two incompatible pivots for this witness

Consider the two exterior bipartitions

\[
 C_1: L\mid M\cup R,\qquad C_2: L\cup M\mid R.
\]

Both split the original terminals as \(a\mid\{b,c\}\).  Say an egg is
one-sided for C_i when its intersection with A lies wholly in one shore.

For C_1, every one-sided egg meets V.  A left egg must meet V by the first
requirement in (1).  A right egg must meet U or V by the second requirement;
if it meets U, its connection to its exterior vertices must pass through V,
since a is excluded.  The egg \(M\cup R\cup V\) belongs to this family and
avoids U.  Hence V is the unique common occupied region cell of the
one-sided eggs for C_1.

For C_2, every one-sided egg meets U.  A right egg must meet U by the last
requirement in (1).  A left egg must meet U or V by the third requirement;
if it meets V, its connection to its exterior vertices must pass through U,
since b and c are excluded.  The egg \(L\cup M\cup U\) belongs to this family
and avoids V.  Hence U is the unique common occupied region cell of the
one-sided eggs for C_2.

Thus no single cell serves both exterior cuts for this fixed witness.
The checker verifies these implications over all connected vertex sets as
well as the two explicit witnesses excluding the other cell.

## A positive conditional common-pivot lemma

The obstruction identifies a specific missing resource.  For the following
lemma, consider a serial region with cells U_1,...,U_m, one terminal a at
the left end and b,c at the right end, and capacity-two links between
consecutive cells and at the ends.  One-sided rooted eggs occupy a prefix
or suffix of the cell chain: every component of their region intersection
must reach a terminal on that same end.  Suppose the scramble has order at
least six and, for each exterior unit three-edge matching cut under
consideration, every terminal-avoiding egg crosses that exterior cut.

For a fixed cut C with terminal split a | {b,c}, let l(E) be the last
occupied cell for a left one-sided egg, and r(F) the first occupied cell for
a right one-sided egg.  Assume both one-sided families are nonempty.
A left and a right egg cannot be separated by a region link of capacity
two together with the exterior cut of capacity three.  Consequently

\[
 I_C=\left[\max_{F\ \mathrm{right}}r(F),
             \min_{E\ \mathrm{left}}l(E)\right]
\]

is a nonempty interval of cells, and is exactly their common occupied-cell
interval.

**Lemma.** If the union of two such exterior matchings has a vertex cover
X of size at most three in A−T, their pivot intervals intersect.

**Proof.** Suppose I_1 lies strictly to the left of I_2, and choose a region
link between them.  Let Y consist of at most two endpoints covering this
link.  If an egg avoids X and Y, it cannot connect the left terminal group
to the right terminal group: exterior connections are blocked by X and the
region connection is blocked by Y.  A terminal-avoiding egg is impossible,
because it would have to cross an exterior matching covered by X.

An avoiding egg containing a consequently has all its exterior vertices
on the a shore of both cuts.  Indeed, each component of its exterior
intersection attaches to one of its terminals, and X blocks both exterior
cuts.  The analogous statement holds for an egg containing b or c.  Thus
the egg is left one-sided for both cuts, or right one-sided for both cuts.
In the first case its prefix must reach the left endpoint of I_2; in the
second its suffix must reach the right endpoint of I_1.  In either case it
crosses the chosen region link and meets Y, a contradiction.  Therefore
X∪Y is a hitting set of size at most five, also a contradiction. ∎

If the union of each pair of exterior matchings has such a three-vertex
cover, interval Helly gives one common pivot for all these cuts.  In the
19-vertex example, the union of the two matchings has vertex-cover number
four.  It consists of two length-two paths and two disjoint edges, whose
minimum covers have total size 1+1+1+1=4.  The example shows that the
three-cover condition cannot simply be dropped for fixed witnesses.

## Exact certificate and remaining limitation

Run `python problems/ordinary-scramble-complexity/sims/pivot_conflict_check_agent22.py` from the repository root; the recorded output is [pivot-conflict-check-agent22.json](pivot-conflict-check-agent22.json).  It separately specifies the
graph and checks all five-vertex deletions, all nine cheap cuts, the
six-vertex hitter, the pivot implications over every connected vertex set,
and the cover number four of the two-matchings union.

It also verifies the alternative threshold choices (1,1) and (2,2), each
giving an order-six witness with a common pivot.  Therefore the next
possible positive theorem must permit changing the witness.  The example
does not establish an infinite exterior-equivalence index and does not
rule out a uniform finite replacement theorem.

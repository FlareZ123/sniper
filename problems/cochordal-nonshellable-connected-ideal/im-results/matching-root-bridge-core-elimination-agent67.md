# Safe elimination of bridge-containing disconnected sets

Agent67, 2026-12-04. This is a proved positive prefix for the co-chordality
problem of a matching-root lift. It is not a full elimination certificate.
In particular, a valid prefix need not preserve the existence of some
alternative successful elimination order; failure after this prefix would
not by itself reject co-chordality of the original clutter.

## 1. Fixed-core lifting principle

Let H be the r-uniform clutter of disconnected induced r-sets of a graph.
Suppose C is a connected vertex set of size s<r and Z is its antineighborhood
outside C. Assume all components of G[Z] have size less than r. The circuits
with C as a component are exactly

    C union F,  F subset Z, |F|=r-s.

Suppose, at the stage under consideration, all current extensions of an
(r-1)-set C union E outside Z have already been removed, and no previously
removed circuit contained in C union Z can omit C. Then a simplicial
elimination of the complete (r-s)-uniform clutter on Z lifts by adjoining C
to each maximal subcircuit.

Indeed let E be a simplicial (r-s-1)-subcircuit in the current outside
clutter, and let Z' be its closed neighborhood. The corresponding closed
neighborhood in H is C union Z'. Every r-subset W of this set is originally
disconnected, since neither the C-side nor a component on the Z-side has r
vertices. If W contains C, its membership follows from simpliciality of E;
if W omits C, it was not removed previously by the stated hypothesis.
Thus C union E is simplicial in the current r-clutter.

The complete a-uniform clutter has an explicit simplicial elimination:
delete all (a-1)-subsets containing a fixed vertex in a recursive order
that removes its circuits, then continue on the remaining vertex set; or
use the usual induction for complete uniform clutters. Only existence of
this elementary standard elimination is needed below.

## 2. Majority cores in arbitrary graphs

For any connected graph on n vertices, the complementary r-connected
clutter admits a simplicial elimination of all circuits having a connected
component of size s>=n/2, in descending order of s, as long as s<r.
At equality s=n/2, distinct anticomplete connected s-sets would partition
the connected graph, which is impossible.

For such a core C, every component of Z has size less than s. Thus an earlier
connected core of size at least s contained in C union Z must be C itself.
Extensions adjacent to C create a larger connected component and have
already been eliminated, unless the extension is connected on all r
vertices and was never a circuit. The fixed-core lifting principle applies.
Distinct cores of a given size cannot interfere. This proves an actual
ordered elimination, not only initial simpliciality.

For G285,r146 this handles component sizes 145,144,143. For the connected
G70,r36 it includes component size35, exactly half the graph order.

## 3. Stronger bridge-core elimination in the matching-root graph

Let G have free clique N, root clique Q, and independent terminals P, with
each terminal p_B adjacent to its matched q_B and its specified free
neighbors B. Let a **bridge core** be a connected set C meeting both N and Q.

The antineighborhood Z of any bridge core is contained in P, hence is
independent. Consequently every connected subset of C union Z with at
least two vertices lies in C. Process every bridge core C with 2<=|C|<r
in descending cardinality. For an extension adjacent to C, its enlarged
component still meets N and Q and was processed earlier (or has order r
and gives a connected noncircuit). An earlier bridge core cannot occur in
C union Z except as C itself, since Z is independent. The fixed-core
lifting principle therefore applies without the majority-size hypothesis.

This gives a simplicial elimination of EVERY disconnected r-set whose
induced graph has a component meeting both N and Q. The exact residue H0
consists of the disconnected r-sets having no such component.

Equivalently, H0 excludes every r-set containing any triple

    {q_B,p_B,x},  x in B.

Every remaining set has at most one nontrivial component on the N-side,
one on the Q-side, and isolated terminals. This is a substantial reduction
of the co-chordality obligation, but its remaining circuits are not yet
eliminated by the present proof.


## Required phase order for subsequent lifts

The bridge-core phase here is followed by the K-side-only one-isolate and dominating-K phases in `matching-root-triple-fibers-agent67.md`, then the four-omission lifts in `matching-root-four-fibers-agent67.md`. Do not perform the broader optional majority-core cleanup first: Q-side one-isolate deletions can spoil later closed-neighborhood cliques. The earlier unique-tetrahedron observation is superseded by those stronger arbitrary-fiber proofs.

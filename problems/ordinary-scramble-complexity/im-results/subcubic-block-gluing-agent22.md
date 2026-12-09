# Uniform ordinary scramble FPT when every block is subcubic

Agent 22, 2026-12-05. Corollary of the newly established subcubic algorithm
and the elementary one-vertex gluing lemma below. This permits unbounded
global degree and an unbounded number of high-degree vertices.

## One-vertex gluing across a cheap attachment

Let G be the union of connected graphs A and B with V(A) intersect V(B)
equal to {v}, and with disjoint edge sets. Suppose

    deg_A(v)<k.

Then

    sn(G)>=k  iff  sn(A)>=k or sn(B)>=k.                  (1)

The reverse implication is subgraph monotonicity. For the forward
implication, let F be an order-k scramble on G. The cut with shores
V(A)\{v} and V(B) has deg_A(v)<k edges. It cannot separate two whole eggs.
It also cannot have every egg meeting both shores: choosing one endpoint
of each crossing edge would then hit all eggs with fewer than k vertices.
Thus a whole egg lies on exactly one shore, and all eggs meet that shore.

If the chosen shore is V(A)\{v}, replace every egg E by E intersect V(A).
If the chosen shore is V(B), replace E by E intersect V(B). Write C for
the selected summand. All projected eggs are nonempty and connected.
Connectivity follows because any excursion into the other summand enters
and leaves through the same vertex v and can be removed from a path.

A vertex set hitting every projected egg also hits every original egg;
therefore projection cannot decrease the hitting number. Any cut in C
separating two projected eggs lifts to G by placing all vertices of the
other summand on v's shore. No extra cut edges are introduced. A connected
original egg whose projection avoids v cannot enter the other summand;
an original egg whose projection contains v has all its outside vertices
on the side assigned to v. Thus the lifted cut separates the original
eggs. Projection cannot decrease the egg-cut number either. The projected
scramble has order at least k in C, proving (1).

The argument permits parallel edges and counts them in deg_A(v).

## Blockwise subcubic inputs

Assume every block of G, including bridge blocks, has maximum degree at
most three when degrees are counted inside that block. For k>=4, a leaf
block B attached at v satisfies deg_B(v)<=3<k. Apply (1), remove the leaf
block except v, and induct. This yields

    sn(G)>=k  iff  some block B satisfies sn(B)>=k,
    for every k>=4.                                      (2)

The block decomposition is computable in linear time. Use the uniform
subcubic ordinary-scramble FPT algorithm separately on the blocks. The
total block representation has linear size, so the resulting time bound
is f(k)|G|^c for an absolute c. For k<=3 use the established general
polynomial algorithms: order two is the presence of a cycle, and order
three follows from the finite forbidden-topological-minor characterization
of scramble number at most two. Hence ordinary scramble decision is
uniformly FPT on all blockwise subcubic graphs.

For loopless multigraph blocks of maximum total degree at most three,
subdivide every edge once before invoking the simple subcubic algorithm.
Subdivision preserves scramble number and changes the total instance size
by only a constant factor on this class.

This class strictly exceeds bounded global degree and bounded numbers of
high-degree vertices. For example, take any tree of K4 blocks, identifying
vertices according to its articulation structure. A vertex shared by r
blocks has degree 3r, and there may be arbitrarily many such articulation
vertices. Every block has degree three, so (2) applies. In particular any
nonempty such graph has exact scramble number three: it contains a K4
and has no block of scramble number four.

The literal identity sn=ctp does not extend to this larger class. Glue
two copies of K_(2,3) at one of their degree-three vertices v; call the
other degree-three vertices a and b. The singleton eggs {v},{a},{b} have
hitting number three and egg-cut number three, using the three
edge-disjoint v--a paths and the three edge-disjoint v--b paths. Thus
sn>=3, while (2) excludes order four. Each K_(2,3) has a loose width-two
decomposition. Join two decomposition nodes whose bags contain v: their
exclusive vertices lie in distinct summands and have no joining edge,
so this is a loose width-two decomposition of the union. A cycle prevents
ctp from being one. Consequently this nine-vertex graph has

    sn=3,    ctp=2.

The extension is therefore the algorithm and the threshold-k>=4
localization in (2), not equality of the two graph parameters.

## Scope and attribution

The gluing observation is an elementary cheap-cut localization, not
asserted independently novel. Its useful new consequence is the uniform
FPT theorem obtained by combining it with the complete subcubic algorithm.
This avoids treating bounded global degree or a bounded number of
high-degree vertices as a hypothesis. No claim is made for arbitrary
blocks of larger maximum degree.

Prior source for the low-order base cases and topological-minor
characterization:
Robin Eagleton and Ralph Morrison, *Graphs of scramble number two*,
Discrete Mathematics 346(10) (2023), 113539,
<https://doi.org/10.1016/j.disc.2023.113539>.

The subcubic algorithm and its effective HR-grammar construction are
proved in [the main manuscript](subcubic-tight-bramble-agent22.md) and
[the HR-grammar companion](ctp-hr-fpt-agent22.md).

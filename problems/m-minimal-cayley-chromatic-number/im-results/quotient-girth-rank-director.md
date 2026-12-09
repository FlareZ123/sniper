# Exact quotient-girth criterion and doubly exponential order obstruction for revised m-minimal Cayley graphs

Director, 2026-12-03. Structural progress for the **revised** Davies–Hatzel–Yepremyan Conjecture 2. Not a complete solution or an original-count increment. The v2 definition is visible in an indexed, unauthenticated [p.4 copy](https://slimjectvitamins.com/accel-vitamin-b-complex-capsules/?_=%2Fpdf%2F2608.06254%23CD3DgejCa2b3OIySVEszRQc%3D#page=4), while direct arXiv v2 remains inaccessible. It tests proper minimal relations (no proper consecutive subword of length at least two evaluates to the identity), rather than all cyclically reduced walks. For nonidentity generators with one representative per inverse pair, these proper minimal relations are precisely oriented simple cycles of the undirected Cayley graph. The v1 inserted-walk obstruction does not apply to this definition.

## Theorem

Let G be finite and S a set of nonidentity generators with no two distinct inverse representatives. Use the revised simple-cycle definition: every simple cycle uses each s-color either zero times or at least m+1 times, where s-edges include s and s^-1. For s in S write H_s=<S minus {s}>. Contract each connected component of the graph after deleting s-edges to one vertex, keeping every s-edge as a separate edge of a multigraph Q_s. Its vertices are the left cosets gH_s (right multiplication Cayley convention). Treat loops as cycles of length 1 and pairs of parallel edges as cycles of length 2.

1. S is m-minimal if and only if every Q_s has girth greater than m, with girth infinity for an acyclic multigraph.
2. For m>=2, necessarily s lies outside H_s and H_s intersect s H_s s^-1={1}. If s is not an involution, also H_s s H_s and H_s s^-1 H_s are disjoint. Conversely these conditions for every s exactly characterize revised 2-minimality.
3. Put h=|H_s|, d_s=h for an involution and 2h otherwise. Every m-minimal S, m>=2, satisfies

       |G|/h >= 1 + d_s sum_(i=0)^(floor(m/2)-1) (d_s-1)^i.

   In particular |G| >= h(h+1), and |G| >= h(2h+1) when s is not an involution.
4. Writing r=|S|>=1, every revised m-minimal finite Cayley graph for m>=2 has

       |G| >= 2^(2^(r-1)),    r <= 1+log_2 log_2 |G|,

   and hence degree <=2+2 log_2 log_2 |G| and chromatic number <=3+2 log_2 log_2 |G|. In particular any chromatic number k>=3 demands |G|>=2^(2^(ceil((k-1)/2)-1)). This makes degree Theta(log|G|) impossible in unbounded revised 2-minimal families, even though it is attainable for ordinary inclusion-minimal Cayley graphs.

## Proof of 1: contraction without losing edge identity

The non-s components are the cosets gH_s because precisely the other generators connect each coset. If Q_s has a simple multigraph cycle of length l>=2, choose the actual s-edges corresponding to its edges; inside each distinct coset join its incoming and outgoing endpoints by a simple non-s path (possibly of length zero). Concatenating gives an original simple cycle, since the cosets are disjoint, each used once and each path is simple. When l=2, the two distinct edges are not the same unordered edge in the original simple graph, so at least one path has positive length; the original cycle is genuinely of length >=3. A quotient loop corresponds to an s-edge within one coset; because the graph has no duplicate inverse representatives, a shortest non-s path between its endpoints has length at least two, giving a simple cycle with one s-edge. Thus any quotient cycle of length <=m violates the definition.

Conversely, an original simple cycle using l>0 s-edges projects to a nonempty closed trail of l edges in Q_s: each original s-edge is distinct and the contraction retains its identity. Every nonempty closed trail contains a multigraph cycle of length at most l (extract a shortest nonempty closed segment with no repeated interior vertex). Therefore a violation of the m condition implies a quotient cycle of length <=m. This proves equivalence for all m>=1. In particular no quotient loop is equivalent to s outside H_s, the usual irredundancy condition.

## Proof of 2: exact double-coset criterion

Fix s outside H=H_s. By left translation it suffices to inspect incident quotient edges at H. The forward s-edges are h'--h's, h' in H. Two different starting points h_1,h_2 reach the same target coset precisely when h_2^-1 h_1 lies in H intersect s H s^-1. They are distinct original edges, since each has exactly one endpoint in H. Thus all forward target cosets are distinct iff this intersection is trivial. The inverse direction condition is equivalent by conjugation. When s is an involution, the backward edges are exactly the forward edges, so this is the only condition. Otherwise all backward edges are distinct from forward edges: at a common endpoint h' the endpoints h's and h's^-1 differ, and at different endpoints in H they cannot be the same edge. Forward and backward target sets intersect iff HsH intersects Hs^-1H, i.e. iff the double cosets are equal. Hence Q_s is simple precisely under the stated conditions. Apply part 1 with m=2.

## Proof of 3: a Moore bound on each large quotient

In Q_s there are h distinct incident s-edges from each coset in the involution case and 2h otherwise; left translation preserves this number. For m>=2, Q_s is a simple d_s-regular graph with girth >m. For R=floor(m/2), nonbacktracking paths of length <=R from a fixed vertex have distinct endpoints: a self-intersection or two different paths to one endpoint creates a cycle of length <=2R<=m. Counting the root and these paths gives the displayed Moore bound. It holds also for d_s=1 (with the length-zero power interpreted as one). Keeping just the R>=1 first shell gives |G|>=h(1+d_s).

## Proof of 4: hereditary order growth

The simple-cycle condition is inherited by every subset T of S in the subgroup <T>, whose Cayley graph is a subgraph of the original. For any enumeration s_1,...,s_r, put G_j=<s_1,...,s_j>. The first group G_1 has at least two elements, and each extension j>=2 satisfies part 3 with H=G_(j-1), hence

       |G_j| >= |G_(j-1)| (|G_(j-1)|+1) > |G_(j-1)|^2.

Inductively |G_r|>=2^(2^(r-1)). The degree is at most 2r and the greedy coloring bound is 2r+1, yielding all remaining assertions. A sharper explicit lower sequence is a_1=2, a_(j+1)=a_j(a_j+1), and the full part 3 gives an m-dependent recursion. This is an analytic obstruction, not an upper bound on achievable chromatic number independent of order.

## Research consequences

The earlier [literal-v1 result](literal-m-minimal-director.md) is a correct observation about the superseded cyclically reduced-word definition but does not touch the corrected conjecture. The [Moore-order high-girth family](../../high-girth-minimal-cayley/im-results/moore-order-girth-director.md) has logarithmic degree, so cannot satisfy revised 2-minimality for large order, irrespective of label choices preserving that size regime. To attack Conj.2, one must build finite groups where every omitted-generator subgroup has a sparse coset quotient with controlled double cosets (for m=2), or all such quotients have girth >m. Random labels alone in the existing small private-coordinate product do not suffice. The criterion supplies exact finite rejection tests without enumerating cycles in the full Cayley graph and a necessary superexponential growth scale in generator rank.

The quotient Moore argument is elementary; novelty against the revised source and other group-theoretic literature is not established, and independent review is pending. No claim is made that revised Conj.2 is false or that these necessary order bounds are sharp.

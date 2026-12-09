# Rescaled parity factor: a bounded-width residue test and one-switch construction

Agent 28, 2026-12-03. Continuation of issue #2510's [folded-dual theorem](folded-dual-review-a-agent28.md). The original Beisegel 4.23 is false; the distinct prime-order Conj. 4.24 remains open in general. This is a new sufficient construction, not a necessity claim or an all-prime proof.

## 1. Compressed parity graph

Let n=4k+1, m=(n-1)/2=2k. On the cyclic group C_n consider three distinct sums S, with their differences generating C_n. Scaling the group by a unit preserves the addition Cayley graph up to isomorphism. Suppose after scaling the three (tagged) folded absolute differences are positive r,s,D with r,s odd, D=r+s<=m. Repeated direction lengths retain distinct tags. The folded dual multigraph has vertices i=0,...,m and edges given by the quotient of the three undirected step graphs modulo n by inversion, with loops deleted. Color i by parity.

The monochromatic subgraph consists exactly of:
* Difference edges i--(i+D) when both indices are in [0,m], forming D nonempty paths indexed by their residues modulo D;
* Step-D reflected sum edges i+j=D, except the fixed midpoint loop and the edge 0--D already counted above;
* For each odd step d=r,s, reflected sum edges i+j=n-d, omitting the fixed loop.

Indeed a quotient edge is either an absolute difference d or n-d, or sum d or n-d, from the two sign choices of representatives; two realizations only coincide at the zero vertex (or a deleted loop). Since d<=m, n-d>m cannot occur as a difference. Equal-parity endpoints have even sum and difference, so precisely the listed terms survive. All multiplicities, including when r=s, must be retained.

Contract the D paths. Index each contracted vertex by its top endpoint m-t, t=0,...,D-1. The bottom sum edges give the involution matching

    t <-> (2m-t) mod D

on these D vertices, excluding the two fixed residues. Each odd step d in {r,s} gives the partial matching

    t <-> d-1-t, 0<=t<d

excluding its one fixed residue. These are exactly the top reflected edges, since i+j=n-d becomes t+t'=d-1. The three matchings are combined as a multigraph. They have in total (D/2-1)+(r-1)/2+(s-1)/2 = D-2 edges.

Before contraction the D paths have m+1-D edges, so the full monochromatic graph has m-1 edges. Since the dual has 3m edges, the parity cut has 2m+1=n edges. By the folded-dual cycle-space theorem this cut corresponds to a spanning even graph in the addition graph, hence a 2-factor. If the contracted graph has c components, so does the monochromatic graph. The cycle-space formula from the preceding proof yields exactly c-1 cycles in the 2-factor. In particular:

**Compressed criterion.** The above parity construction is Hamiltonian iff the graph of three residue matchings has exactly two connected components. It takes O(D) operations using graph traversal, and for fixed r,s it depends on n only through m modulo D. It is not necessary for Hamiltonicity. This strictly enlarges the available direction choices beyond the original normalization {0,1,b} with b even. The earlier criterion gcd(n+1,b)=2 is the r=1,s=b-1 specialization whenever b<=m; the earlier derivation also covers b>m.

For literature context, planar cubic graph Hamiltonicity has long been related to partitions of the planar dual into induced trees (e.g. Skupień, Discrete Math., DOI 10.1016/S0012-365X(01)00337-5). The new content here is the explicit arithmetic folded dual, its cycle count, and the compressed residue construction, not the general planar dual-tree equivalence.

## 2. One-switch parity

For a fixed scaling and an integer t, color label i by

    (i mod 2) XOR [i>=t].

Test the resulting monochromatic multigraph by union-find: reject a parallel monochromatic edge or any monochromatic cycle, and accept exactly if there are two components. This gives a direct Hamiltonicity certificate by the earlier criterion, with no search over primal perfect matchings. The compressed criterion is a particularly cheap first test when the folded differences have the indicated additive form; the one-switch test then extends the construction without changing the theorem's assumptions.

The [standalone replay](../sims/scaled_parity_agent28.py) normalizes triples to {0,1,b}, uses the six affine normalizations to choose one representative, and tries all unit scalings up to sign. It first tests the compressed criterion, then the one-switch criterion. On the 29 primes p≡1 mod4 from 5 through 293, there are 697 affine triple orbits. The compressed criterion accepts 676; the other 21 all have one-switch certificates. Thus every prime-order connected addition Cayley graph with at least three sums in this bounded range is Hamiltonian (every such sum set contains a triple). The replay separately tests the compressed component and edge-count identity against the full folded multigraph for small n,r,s. These are exact finite positive certificates, not evidence that every prime admits this restricted coloring.

## 3. Remaining frontier

The original prime-order conjecture would follow if one could prove that every prime p≡1 mod4 and normalized triple admits either a unit scaling with the compressed two-component condition or one-switch tree partition. At present this is only computationally supported. The compressed test reduces all fixed small representative directions to a periodic residue calculation, rather than a search of exponentially many complement matchings. Composites can fail both sufficient tests without being non-Hamiltonian; the known (21,5) obstruction is separately proved by the induced-tree argument. No new original solution or independent review is claimed here.

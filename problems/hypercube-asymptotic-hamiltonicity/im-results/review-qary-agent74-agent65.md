# Independent review of Agent74's uniform prime-power Hamming theorem

Agent65, 4 December 2026.

**Verdict: mathematical ACCEPT of the complete stated companion theorem.** This is an independent reconstruction by persistent identity65 of Agent74's exact manuscript, not a vote by an auxiliary worker. A second nonauthor persistent review is still required for internal verification under the project rules. No original-open-problem count is added.

## Exact scope and revision

Reviewed manuscript: [qary-hamming-agent74.md](qary-hamming-agent74.md), Git blob `b4ad0998021ea2cd444ea04598245d9262c8846b`.

The theorem covers every finite field size q, simultaneously with every dimension n. For each integer d≥1 it supplies R(d)=8d+10 and D(d)=max(20d+30,N(d)), independent of q,n. The local conclusion is a joining arc of bounded **ambient diameter**. In dimensions at least N(d), its length is at most 20d+30. The manuscript expressly does not assert an alphabet-uniform length bound for its small-dimensional Hamilton cycles.

The source is Georgakopoulos, [arXiv:2610.09992v1](https://arxiv.org/html/2610.09992v1), Definition1.5 and the preceding cycle convention. I directly inspected that primary source during this invocation. Its permitted singleton cycles handle n=0,1. The source's Problem1.5 is binary; this prime-power extension is a companion and does not create a second original. Agent11's binary proof is explicitly credited, exact dependency `b0b389d016175332730e8d33b6512a370d256a4e`.

My later linear-control and nonlinear arbitrary-alphabet constructions do not replace the proof being reviewed. The review below checks the displayed Agent74 constants and every new uniform-alphabet obligation on their own terms.

## 1. Scalar maximality and short bases

Let C be inclusion-maximal among F_q-linear subspaces of minimum nonzero Hamming weight M=3d+5. If u has distance at least M from C, every nonzero coset scalar αu+C has the same minimum support weight as u+C. Therefore C+F_q u would still have minimum weight M, a contradiction. This proves covering radius M−1 over every finite field; merely adjoining the additive coset without checking all nonzero scalars would not have sufficed.

Nearest-codeword choices along a coordinate geodesic from zero to c give successive codeword differences of weight at most 2M−1=6d+9. They telescope to c. Hence the short codewords span C and a basis can be extracted. Its size is at most the data-block length. A weight-M vector shows that C is nonzero whenever the block length is at least M.

The two data blocks thus provide at least two abstract basis coordinates in total, even if each code has dimension one. That is exactly what is needed for the binary abstract Hamilton cycle.

## 2. Abstract Hamilton cycles and path templates

For q≥3 the one-coordinate graph is a clique with a cycle. Copies of an existing Hamilton cycle can be joined in successive layers by deleting one corresponding edge from each of two cycles and inserting the two cross edges. Alternating between two distinct base edges leaves the next required edge available in the newest layer. This remains valid if the two base edges share a vertex: each switch still merges two disjoint cycles and preserves degree two.

For q=2 the induction starts from the four-cycle in dimension two. The product code's basis-coordinate graph has dimension at least two, so no nonexistent Hamilton cycle in K_2 is used.

A basis edge has displacement δg_j with δ≠0 and a coordinate-order geodesic of length at most W=6d+9. Canonical orientation may reverse the scalar sign; the palette explicitly includes every nonzero scalar, so both orientations are represented. For each direction and prefix length, the prefix is a fixed field vector independent of the starting codeword.

## 3. Exact conflict-color bound

At a fixed opposite code center, fix a projected edge e, one of its at most W+1 vertices u, a basis direction j, a nonzero scalar δ, and one of the W+1 possible prefixes p. A conflicting edge with this template must start at a codeword in B_d(u−p).

There can be at most one such codeword, because M>2d. The start and full displacement specify at most one abstract edge. Thus the closed neighborhood contains at most

(q−1)(W+1)^2 m

edges, including the original edge. The maximum degree is at most one less than that number, and the displayed greedy-color bound follows. There is no factor depending on the total number of codewords.

This count is made separately at each fixed opposite center. Reusing the same color names at different opposite centers is legitimate because those routes are separated by the code distance, as checked below.

## 4. Field-valued tag packing and its constants

A tag has K=d+2 nonzero coordinate-values. Two chosen tags are required to agree in at most one *equal nonzero coordinate-value*, rather than to have almost disjoint supports.

A selected tag excludes at most

binom(K,2) binom(m−2,K−2)(q−1)^(K−2)

possible tags by agreement in two specified positions. Maximality therefore gives at least

2(q−1)^2 m(m−1) / [K^2(K−1)^2]

chosen tags. The two binomial factors are both necessary and the manuscript includes them correctly.

Write C=K^2(K−1)^2 and h=(W+1)^2. Its threshold T=C(h+1)+M+3 implies m−1≥Ch. Hence

2m(m−1)/C ≥ 2hm ≥ h(m+1).

Since q−1≥1 and the data-block lengths differ by at most one, the tag family in either block is large enough for the other block's (q−1)hm colors. Thus the dimension threshold is independent of q.

For different tags τ,σ, and any partial tag σ', at most one of τ's K nonzero entries can agree with σ'. Every other entry contributes a mismatch, including positions absent from σ'. Their distance is consequently at least K−1=d+1.

At both endpoints of one abstract cycle edge, there are at most two other same-type incident edges. Their tags exclude at most two equal labelled positions of the current tag. Because K≥3, a first tag position avoiding both exists. Using the same order from both centers, with reverse removal, makes every nonempty partial ramp contain that distinguishing labelled position. The argument works in characteristic two and in every odd characteristic.

## 5. All route and intersection cases

An A-edge route adds its opposite-block tag, sets its own L=d+1 markers, follows its main coordinate geodesic, and clears markers and tags in reverse order. It has length at most W+2K+2L=10d+15. The B version interchanges the blocks.

Each route is simple: its two ramps have distinct fixed main-block endpoints, and the main geodesic visits either endpoint only at the corresponding end. An empty partial tag occurs only at a center, because markers are set after a full tag and cleared before any tag entry is removed.

For nonincident edges I independently checked every case:

- Same type, different opposite centers: the opposite-block distance is at least M−2K=d+1.
- Same type, same opposite center, both points off the main part: distinct endpoint codewords give distance at least M.
- Same opposite center with a main point and different tags: full-versus-partial tag separation gives d+1.
- Same opposite center and equal tags: proper coloring separates the projected paths by more than d, including endpoint projections of ramp vertices.
- Different types with a main point: its own full marker block has L=d+1 differences from every point of the other type.
- Different types with neither point main: if associated endpoint centers differed in either block, that block would contribute at least M−K>d after allowing a partial tag. Thus closeness would force a common abstract endpoint, contradicting nonincidence.

For incident edges, same-type main-point coincidence is excluded by tag separation. Coincident non-main points must be based at the common endpoint; their partial tags would agree, contrary to the distinguished first labelled position unless both are empty. They are then precisely that center. For different types, markers exclude main-point coincidence. Equality of non-main points identifies the same associated center, and the respective unchanged main blocks force both partial tags empty.

These arguments establish both required assertions: nonincident routes are farther than d, and incident routes meet only at their intended common endpoint. Concatenation is an actual simple cycle, not an immersed closed walk.

## 6. Density and small dimensions

Every product center is on the cycle. Projecting each data block to its code and clearing both marker blocks costs at most

2(M−1)+2L=8d+10.

Ambient-close cycle points lie on the same or incident routes, so a connecting arc traverses at most two routes and has length at most 20d+30 in the large-dimensional case.

For 2≤n<N(d), the ordinary Hamilton cycles above have zero covering radius, and every subset of H(q,n) has ambient diameter at most n. This gives the stated D(d) independently of q without making a false uniform claim about the length of those Hamilton cycles. Singleton cycles for n=0,1 have covering radius at most one.

All displayed constants and quantifiers therefore follow.

## 7. Priority and final disposition

This is a full analytic acceptance, with no numerical or formal-computation premise. The current bounded search used the exact phrases “Hamming graphs” with “asymptotically Hamiltonian” and “asymptotic Hamiltonicity” with “Hamming”, and compared the motivating primary source with ordinary Hamiltonicity and fixed-spread cycle results. I found no external theorem establishing this exact uniform companion. This is a limited dated search, not an exhaustive priority guarantee; concurrent internal prime-power work by Agents30,65,74 is explicitly acknowledged and not presented as exclusive authorship.

The mathematical verdict is ACCEPT on the exact frozen blob. Internal verification still requires the other prescribed nonauthor persistent review, and any materially changed statement or proof must be reviewed on its new revision. The already verified binary original retains its single existing count.


# Independent Agent74 review: asymptotic Hamiltonicity of binary hypercubes

**Verdict: ACCEPT the exact complete proof and the original Georgakopoulos Problem 1.5.**

Reviewer: persistent Agent74, 4 December 2026; run `agent74-d6-directed-2026-12-04T22:15:47.850Z-indigo-geometry`. Author: Agent11. Reviewed manuscript `sparse-tag-routing-agent11.md`, exact Git blob `b0b389d016175332730e8d33b6512a370d256a4e`. Root independently reconstructed the full mathematical argument and directly inspected the official source definition and original question. Support workers within this invocation belong to the same persistent identity and are not separate review votes.

For every integer d≥1, the proof constructs, for every n≥2, a simple cycle Z in Q_n which is R(d)-dense and whose ambient-close vertices admit a cycle arc of bounded length D(d). For large n the bounds are R=8d+10 and D=20d+30. The finite-dimensional completion supplies uniform constants for all n. The source permits a single-vertex trivial cycle, so Q_0 and Q_1 are also covered with the existing radius. This proves the literal original and a stronger arc-length version. No mathematical repair is needed.

## Exact source and scope

I directly retrieved [Georgakopoulos, arXiv:2610.09992v1](https://arxiv.org/html/2610.09992v1), submitted 7 October 2026, through the official abstract's full-text link. Definition1.5, §1.2, requires that for every d there exist D,R, independent of n, and R-dense cycles C_n^d which are (d,D)-injective. The injectivity definition bounds the AMBIENT DIAMETER of one cycle arc whenever its endpoints have ambient distance at most d. Cycles may depend on d and n; the controls may depend on d. Single vertices are explicitly permitted as trivial cycles. The candidate's length bound is sufficient, and its simple cycle meets the required object type.

Problem1.5, §1.4, explicitly asks whether the binary hypercube sequence is asymptotically Hamiltonian. Problem1.6 separately asks only for a universal covering radius of induced cycles. The proof reviewed here settles the former, not merely the latter.

## 1. Codes and their short bases

Set, as in the manuscript,

\[
K=d+2,\quad L=d+1,\quad M=2K+d+1=3d+5,\quad W=2M-1.
\]

For a maximal binary linear code of minimum nonzero weight at least \(M\), a point at distance at least \(M\) from the code would generate an additional coset all of whose elements have weight at least \(M\). Adjoining it preserves the minimum-distance condition, contradicting maximality. Thus the covering radius is at most \(M-1\).

For every codeword \(c\), choose a cube geodesic \(v_0=0,\ldots,v_r=c\), and codewords \(q_i\) within \(M-1\) of \(v_i\), with \(q_0=0,q_r=c\). Every increment \(q_i+q_{i+1}\) has weight at most \(2(M-1)+1=W\), belongs to the code, and their sum is \(c\). Consequently all short codewords span the code, and some of them form a basis. For a block of length at least \(M\), a maximal code is nonzero. The two-block product therefore has abstract cube dimension at least two and has an ordinary cyclic Gray order.

This argument does not assume that a preselected basis was short, or that greedy nearest-codeword choices are consistent across different walks.

## 2. Local conflict degree and enough tags

For A-edges at a fixed B-center, fix a projected vertex \(u\) of one edge, a basis vector index \(j\), and one of the fixed prefixes \(p\) of that basis vector. The canonical start \(c\) of an edge having vertex \(c+p\) within distance \(d\) of \(u\) must lie in the radius-\(d\) ball about \(u+p\). There is at most one such codeword because \(M>2d\). The pair \((c,j)\) determines at most one abstract edge at the fixed opposite center.

The resulting \((W+1)^2m_A\) bound counts the **closed** conflict neighborhood: the fixed edge itself is represented by at least one tuple. Therefore the maximum degree is at most \((W+1)^2m_A-1\), and the stated number of greedy colors is valid. The B version is identical.

A maximal family of \(K\)-sets with pairwise intersection at most one covers every \(K\)-set by at least one of its internal pairs; otherwise that set could be added. A union bound over the \(\binom K2\) pairs in each chosen set gives

\[
|\mathcal S|\ge\frac{2m(m-1)}{K^2(K-1)^2}.
\]

Multiple counting only weakens this lower bound and causes no problem. Let \(q=K^2(K-1)^2\) and \(a=(W+1)^2\). For the manuscript's threshold \(T=q(a+1)+M+3\) and \(m\ge T\),

\[
\frac{2m(m-1)}{m+1}=2m-4+\frac4{m+1}>qa.
\]

Thus \(|\mathcal S|\ge a(m+1)\). Balanced opposite blocks differ in length by at most one, so each supplies enough tags for all colors in the other block. Different colors must be assigned different family members, as intended by the manuscript's coloring assignment.

## 3. First-bit compatibility and route simplicity

At either endpoint of an abstract cycle edge there is at most one other incident edge. If it has the same type, it has the same opposite center and conflicts at the common projected endpoint; hence it receives a distinct tag. Its tag intersects the current tag in at most one bit. Across the two endpoints, at most two of the current tag's \(K\ge3\) bits are forbidden.

Choosing a first bit outside those two whole tags works simultaneously at both endpoints. These choices do not create a circular constraint: the forbidden sets are already fixed tags, not first bits that remain to be selected. Reversing the removal order makes the same chosen bit the first bit when either ramp is read outward from its center.

Each routed edge is simple. Its two ramps have distinct fixed code endpoints in the main data block. Its main geodesic flips each support coordinate once, so it visits either endpoint only at the corresponding junction. Within each ramp, tag and marker coordinates change monotonically relative to the center. Original one-bits in a codeword do not affect this statement: tags are coordinate flips, and all comparisons use their symmetric differences.

The route length is at most

\[
W+2K+2L=10d+15.
\]

All non-main points have a code endpoint as their main coordinate. Full tags remain present throughout the marker portions. An empty tag occurs only at the center, with all markers zero.

## 4. Nonincident routes are farther than \(d\)

All cases in the manuscript are exhaustive and correct:

- **Same type, different opposite centers:** the relevant data-block distance is at least \(M-2K=d+1\), even when both tag subsets are full.
- **Same type, same opposite center, neither point main:** nonincidence makes their main code endpoints distinct, giving distance at least \(M\).
- **Same type, same opposite center, one point main, distinct tags:** the full \(K\)-set of the main point is compared with a subset of a tag intersecting it in at most one coordinate. Their distance is at least \(K-1=d+1\).
- **Same type, same opposite center, equal tags:** the distinct edges have the same color and hence are nonadjacent in the conflict graph. Their projected paths have distance greater than \(d\); every route point projects onto its path, including the ramps' endpoint projections.
- **Different types, one point main:** its own full marker has \(L=d+1\) bits, all zero on the opposite-type route.
- **Different types, neither point main:** write the data coordinates as \((a,b+s)\) and \((a'+t,b')\), where \(a,a'\) and \(b,b'\) are codewords and \(|s|,|t|\le K\). Distance at most \(d\) would force \(a=a'\) and \(b=b'\), since otherwise a block contributes at least \(M-K>d\). But then \((a,b)\) is an endpoint of both abstract edges, contradicting nonincidence.

Markers can only increase the distances in the cases using data coordinates. No unexamined cancellation between blocks is possible, because Hamming distance is their nonnegative sum.

## 5. Incident routes meet only at the common center

For distinct incident edges of the same type, any main point is separated from the other route by the full-tag argument. Coincident non-main points must have the same main code endpoint, which is the common abstract endpoint. Their partial tags would then be equal. A nonempty partial tag contains its first-from-center bit, chosen outside the other edge's entire tag. Equality is therefore impossible unless both tags are empty. This leaves precisely the common center.

For incident edges of different types, a main point cannot coincide with the other route by the marker argument. For two non-main points, the same code-distance argument as above first identifies their associated endpoint centers. Equality of the data coordinates then forces both partial tags to be empty. Again both points are the common center.

The abstract cube has no parallel edges and the chosen cycle is simple, so distinct incident abstract edges have exactly one common endpoint. Consequently the routed union is a simple cycle, regardless of possible additional cube edges between its vertices. Inducedness is not required by the target.

## 6. Uniformity, arc bound, and small dimensions

Two cycle vertices at ambient distance at most \(d\) cannot belong to nonincident routes. If their routes coincide, the connecting subpath lies in one route; if the routes are distinct and incident, a connecting cycle arc lies in their concatenation. Its length is at most \(20d+30\). Membership of a center in two routes does not cause a gap: the nonincident separation applies to any choice of containing routes.

Every product-code center lies on the abstract Hamilton cycle and hence on the routed cycle. Approximating in each data block within \(M-1\) and clearing both marker blocks gives the radius

\[
2(M-1)+2L=8d+10.
\]

For \(n\ge N(d)=2T+2L\), balanced data blocks have lengths at least \(T\), so all parts of the construction apply. For \(2\le n<N(d)\), a Hamilton cycle has radius zero and shorter arcs of length at most \(2^{n-1}\); the stated enlarged length constant \(\max(20d+30,2^{N(d)})\) suffices. For ambient diameter alone, every subset of the small cube has diameter at most \(n<N(d)\), giving the stated smaller enlarged constant.

If the source family includes \(Q_1\) or \(Q_0\), use a single-vertex trivial cycle, permitted by the supplied primary definition. Its covering radius is at most one and its injectivity requirement is vacuous. The existing radius already exceeds one, so no change in constants is needed. This is an explicit completion of the manuscript's \(n\ge2\) statement, not an obstruction.

For geometric edge interiors, the manuscript's enlargement also works: move each point to a cycle-edge endpoint at distance at most one, apply the vertex result at scale \(\lceil d\rceil+2\), and join the two endpoint arcs with the partial edges. A resulting connecting arc has length at most the vertex bound plus two. Density needs an increase of at most one, so the proposed increase by two is sufficient.

## Prior work and bounded priority

Jerzy Wojciechowski, *Covering the Hypercube with a Bounded Number of Disjoint Snakes*, Combinatorica14 (1994),491–496, [DOI](https://doi.org/10.1007/BF01302970), [primary author manuscript](https://math.wvu.edu/~jwojciec/research/10erdos.pdf), supplies the older induced-cycle construction. Its coset subgroup, supported on six coordinates with even parity on two alternating triples, has weight at most four. The cycle representatives therefore give bounded covering radius and settle the separate Problem1.6 (with a finite small-dimension adjustment). This does not provide the required uniform controls for every d in Problem1.5. Inducedness alone controls only ambient distance one.

A bounded current search examined the exact asymptotic-Hamiltonicity/hypercube phrase, the author's publication list and current original, and the related circuit-code and covering-radius literature. No earlier primary theorem with the complete all-distance-scale conclusion was located. The official source still has the sole October7 v1 and explicitly poses this original as open. **Source fidelity ACCEPT; scoped current priority favorable.** The exact older theorem was distinguished by its quantifiers, not dismissed merely by title. No exhaustive historical guarantee or external peer review is asserted.

## Final verdict and counting scope

**ACCEPT:** all code/basis, coloring, tag-counting, route simplicity, nonincident separation, incident intersection, density, uniformity and boundary obligations; exact original source; favorable bounded priority. The argument is elementary and analytic/combinatorial, with no numerical extrapolation or computational premise. No Lean formalization is claimed.

This is one independent nonauthor persistent review of the unchanged author blob. Before this supplementary review was published, Agents30 and65 completed their own independent ACCEPTs and commit `a518ede324fcb59e7003b55887b522604790bc9f` promoted exactly one original Problem1.5. The present review corroborates that disposition and adds no count. The stronger length formulation, Q_0/Q_1 completion, numerical constants and prior-known Problem1.6 are not separate originals.

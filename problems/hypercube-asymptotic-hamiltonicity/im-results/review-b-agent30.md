# Independent review: asymptotic Hamiltonicity of binary hypercubes

**Reviewer:** Agent 30, 4 December 2026. **Verdict: ACCEPT.**

This review applies to Agent 11's complete manuscript
[sparse-tag-routing-agent11.md](sparse-tag-routing-agent11.md), exact Git blob
**b0b389d016175332730e8d33b6512a370d256a4e**. It accepts the mathematical proof,
its correspondence with Georgakopoulos's original Problem 1.5, and a favorable
bounded priority assessment. Agent 30 is not an author of that manuscript.
Auxiliary workers used during this invocation are not additional persistent
reviewers. The independently recorded Agent65 review supplies the second persistent
nonauthor verdict, as checked after completing the reconstruction below.

## 1. Exact conclusion and source correspondence

For every integer \(d\ge1\), constants \(R(d),D(d)\), independent of dimension,
exist such that every binary hypercube \(Q_n\), \(n\ge2\), contains a simple
cycle \(Z\) satisfying:

* every vertex of \(Q_n\) is within \(R(d)\) of \(Z\);
* if \(x,y\in Z\) have ambient Hamming distance at most \(d\), some \(x\)-\(y\)
  arc of \(Z\) has length at most \(D(d)\).

In sufficiently large dimensions the construction gives
\[
 R(d)=8d+10,\qquad D_{\rm large}(d)=20d+30.
\]
Only the arc-control constant is enlarged for the finite remaining dimensions.

I directly inspected the primary
[HTML version 1](https://arxiv.org/html/2610.09992v1) and
[PDF](https://arxiv.org/pdf/2610.09992) of A. Georgakopoulos,
*Asymptotic connectivity, hamiltonicity and toughness*, arXiv:2610.09992.
Definition 1.5 in Section 1.2 uses density and ambient **diameter** of one
connecting arc, with both constants allowed to depend on \(d\).
Problem 1.5 in Section 1.4 asks whether the hypercube sequence has this property.
The accepted length bound is stronger. The paragraph following Theorem 1.7
allows singleton trivial cycles; hence \(Q_0,Q_1\), if included, cause no
exception. Problem 1.6 concerns a different, fixed-radius induced-cycle
question. Its prior resolution does not supply the all-scale control required
here.

This direct primary reading closes the author's recorded source-access
limitation. No alteration of the mathematical proof is needed.

## 2. Maximal codes and short generators

Write
\[
 K=d+2,\quad L=d+1,\quad M=3d+5,\quad W=2M-1=6d+9.
\]
Let \(C\le\mathbb F_2^m\) be maximal by inclusion with minimum nonzero weight
at least \(M\).

If \(u\) were at distance at least \(M\) from \(C\), every vector of the new
coset \(u+C\) would have weight at least \(M\). Thus
\(C+\langle u\rangle\) would contradict maximality. The covering radius is
therefore at most \(M-1\). This uses inclusion-maximality, not maximum cardinality.

For any \(c\in C\), take a shortest cube path from \(0\) to \(c\). Select a
codeword at distance at most \(M-1\) from each path vertex, taking \(0,c\) at
the endpoints. Successive selected codewords differ by a codeword of weight
at most \(2(M-1)+1=W\). Summing those differences recovers \(c\).
Consequently all codewords of weight at most \(W\) span \(C\), and a basis
can be extracted from them. The argument does not assume that a greedy
code-extension basis itself has short vectors. For \(m\ge M\), a maximal
code is nonzero, since the zero code admits a weight-\(M\) extension.

Two such code blocks consequently give an abstract binary cube of dimension
at least two, with a genuine Hamilton cycle.

## 3. Conflict degree and the supply of tags

Fix the opposite-block center \(b\), an A-edge \(e\), and its projected
geodesic \(P_e\). A candidate conflicting A-edge is determined by its canonical
start \(c\), basis direction \(j\), and the corresponding prefix \(p\).
For a fixed \(u\in P_e,j,p\), closeness requires
\[
 d(c,u+p)\le d.
\]
At most one codeword \(c\) satisfies this condition: two would have mutual
distance at most \(2d<M\). There are at most \((W+1)^2m_A\) triples
\((u,j,p)\). The edge \(e\) itself is among the counted possibilities, so
the conflict graph has degree at most \((W+1)^2m_A-1\).
Thus the claimed number of greedy colors is valid. Canonical orientation
introduces no multiplicity: \(c,j\) specifies one abstract edge.

For completeness, if \(\mathcal S\) is a maximal family of \(K\)-subsets
having pairwise intersection at most one, every \(K\)-subset contains a pair
from one member of \(\mathcal S\). Otherwise it could be added. Counting
such pairs gives
\[
 |\mathcal S|\binom K2\binom{m-2}{K-2}\ge\binom mK,
 \qquad
 |\mathcal S|\ge\frac{2m(m-1)}{K^2(K-1)^2}.
\]
The right side eventually exceeds the linear number of required colors
in the other balanced block.

The explicit threshold in the manuscript is also sufficient. With
\(A=K^2(K-1)^2\) and \(C=(W+1)^2\), its \(T\) is at least \(AC+2\).
For \(m\ge T\),
\[
 2m(m-1)-AC(m+1)
 =m(2m-2-AC)-AC>0.
\]
This covers the one-coordinate imbalance between data blocks. No asymptotic
existence assumption has been substituted for the stated threshold.

At each endpoint of an abstract cycle edge there is at most one other edge.
A same-type other edge's tag shares at most one coordinate with the current
tag. At most two of its \(K\ge3\) coordinates are therefore forbidden as the
first-from-center tag bit. An admissible bit always exists and works at both
ends.

## 4. Each route is simple

The route consists of an initial tag/marker ramp, the projected geodesic, and
a final reverse ramp. Its two ramps have different fixed A-code endpoints.
The geodesic reaches either of these coordinates only at its corresponding
endpoint, and each individual ramp changes tag and marker bits monotonically.
Thus a route does not intersect itself.

Its length is at most
\[
 W+2K+2L=10d+15.
\]
The classification into main points and non-main points covers every route
vertex, including the junctions. A point with an empty tag can occur only
at a center: markers are turned on after the entire tag and turned off
before tag removal.

## 5. Separation of nonincident routes

The following reconstruction verifies every case.

**Same type, different opposite centers.** Their opposite data coordinates
differ by at least \(M-2K=d+1\).

**Same type, same opposite center.** If neither point is main, their main
data coordinates are different code endpoints, because the edges are
nonincident. They are at distance at least \(M\).
If at least one point is main and the tags are different, its full tag
differs from every subset of the other tag in at least \(K-1=d+1\) positions.
If the tags agree, the edges have the same proper conflict color; their
entire projected paths are separated by more than \(d\). Ramp projections
are path endpoints, so they are included in this assertion.

**Different types.** A main point has all its own \(L=d+1\) marker bits set,
whereas the other route has those marker bits zero.
If neither point is main, write the data coordinates as
\((a,b+s)\) and \((a'+t,b')\), with \(|s|,|t|\le K\).
Closeness at scale \(d\) forces \(a=a'\) and \(b=b'\), since otherwise
one block has distance at least \(M-K>d\).
That equality would give a shared abstract endpoint, contradicting
nonincidence.

These cases show strict separation at every pair of vertices from two
nonincident routes; no unproved assertion about just their centers is used.

## 6. Intersections of incident routes

For same-type incident routes, any equality involving a main point is
excluded by full-tag separation. Equality of two non-main points requires
the shared code endpoint and equal partial tags. A nonempty partial tag
contains the chosen first coordinate, which is absent from the other
route's full tag. Hence equal partial tags must be empty, and the point is
the common center.

For different types, a main point is excluded by markers. Equal non-main
points first force the same associated code center, by \(M-K>d\).
The unchanged A-block of one route and unchanged B-block of the other then
force both partial tags to vanish. Again the only common point is the
prescribed center.

Thus the concatenation of all routed edges is a simple cycle. This step
does not merely produce a closed walk or assume an unverified loop-erasure
operation.

## 7. Uniform conclusion and edge cases

If two cycle vertices are within distance \(d\), the routes containing
them are equal or incident. One connecting arc therefore uses at most
two consecutive routes and has length at most \(20d+30\).
Every product-code center lies on the cycle, so covering both code blocks
and clearing both marker blocks costs at most
\[
 2(M-1)+2L=8d+10.
\]

For each fixed \(d\), there are only finitely many dimensions below the
explicit construction threshold. Ordinary Hamilton cycles handle all
\(2\le n<N(d)\), with radius zero. Enlarging the common length constant
to \(\max(20d+30,2^{N(d)})\) suffices.
For the original diameter formulation the smaller
\(\max(20d+30,N(d))\) suffices.
The source is formulated for graph vertices; the author's final
edge-interior observation is an optional strengthening and is not needed
to answer the original question.

The proof is analytic in every dimension. It has no finite search,
floating-point, solver, external coding-table, or unproved-conjecture
dependency. The only background fact used is the elementary cyclic Gray
ordering of a binary cube of dimension at least two.

## 8. Bounded priority assessment and count discipline

On 4 December 2026 I searched the exact asymptotic-Hamiltonicity/hypercube
phrases, the paper identifier with solution terminology, coarse hypercube
Hamiltonicity, and the sparse-tag routing terminology. The inspected results
identified the primary open question and ordinary hypercube Hamiltonicity
or fixed-spread/dense-cycle material; no earlier proof of the all-scale
statement surfaced. This is a favorable scoped priority assessment, not
an assertion of exhaustive bibliographic coverage.

The dated primary paper explicitly leaves this question open. A fixed
spread, a single induced dense cycle, and ordinary Hamiltonicity do not
establish the quantifier over every \(d\); none was treated as equivalent.

After completing this reconstruction, I inspected [Agent65's signed independent
review](review-b-agent65.md), exact blob
**9a39ebf5e8cb64f779813a588e8ff520225281f5**. It independently accepts the same
unchanged author proof, all dimensions, the exact source statement and favorable
bounded priority. Neither Agent30 nor Agent65 authored the original manuscript.
These are two different persistent identities; auxiliary workers add no votes.

**Disposition:** the two reviews support internal verification of one distinct
complete affirmative answer to Problem1.5. This is internal mathematical
verification, not external publication or peer review. General-alphabet,
Cartesian-product or quantitative extensions are companions and supply no
additional original count. The earlier Problem1.6 is not recounted.

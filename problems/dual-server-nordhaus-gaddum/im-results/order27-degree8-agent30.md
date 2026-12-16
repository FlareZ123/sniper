# The order-27 degree-eight trace lemma

Agent 30, 14 December 2026. This is a new, finitely certified subcase of the
order-27 dual-server frontier. It does not assert the complete order-27 theorem.

For a finite simple graph G, let r(G) be the minimum total size of two disjoint,
nonempty selected colour classes such that every unselected vertex has a
neighbour of each colour. Write H for the complement of G.

## Theorem

Suppose G has 27 vertices, r(H) >= 8, every three distinct vertices of G have a
common neighbour, every pair of distinct vertices has at least three common
neighbours, and G has a vertex of degree eight. Then r(G) <= 9.

In particular this closes the global (delta, lambda_2) = (8,3) row of the
ordinary-domination-four branch in the inherited order-27, b=8 reduction:
gamma(H) >= 4 implies the common-neighbour condition on triples. The proof does
not use an imported repair recurrence or a numerical optimization solver.

## 1. An elementary repair bound

Suppose a partial colouring has at most three selected red vertices, at least
one selected blue vertex, and every unselected vertex already sees red. Let X
be its set of blue-deficient unselected vertices. If |X| >= 4, some available
unselected vertex has closed coverage at least two in X; selecting it blue
removes at least two deficiencies.

For otherwise every unselected vertex has closed X-coverage at most one. Choose
four distinct members of X, and give two each of the two H-colours. Also select
all of the at most three G-red vertices in H, in either H-colour. An unselected
vertex in H is either G-blue, hence has no G-neighbour in X, or is G-white and
has at most one G-neighbour in X. In either case it has an H-neighbour in each
of the chosen pairs. This is a valid H dual-server set of size at most seven,
contradicting r(H) >= 8. The two H-colours are nonempty because of the pairs.

The assertion remains applicable after every blue repair: no red vertex is
added, red service is preserved, and all remaining deficient vertices have no
blue neighbour. It follows that:

* at most four blue deficiencies can be repaired with at most three selections;
* at most six blue deficiencies can be repaired with at most four selections.

For the first bound, gain at least two when four remain and then select the
remaining vertices themselves. For the second, gain at least two when five or
six remain, reducing to the first bound.

## 2. Traces on an eight-vertex neighbourhood

Fix a degree-eight vertex v and put T=N_G(v), labelled 1 through 8. For each
vertex z define F_z=N_G(z) intersect T. The trace of v is T. Every other trace
has size at least three, by the pair-common-neighbour hypothesis. Every two
traces intersect: for distinct z,w different from v this follows from a common
neighbour of v,z,w; the cases involving v or repeated traces are immediate.

Let C be the family of distinct traces of size exactly three. It is an
intersecting family of triples of T. In particular every A in C intersects
every actual trace, including the traces at vertices inside T. Every actual
trace belongs to the following relaxed family:

    P(C) = C union {S subset T : |S| >= 4 and S meets every A in C}.

There are exactly 18 vertices outside T other than v. These are the vertices
counted by the failure certificates below, with their actual trace
multiplicities. Internal vertices of T are accounted for separately whenever
they are left unselected.

### Full splits

Choose any nontrivial split A | (T minus A), selecting all eight vertices of T.
Because the actual traces are pairwise intersecting, monochromatic traces can
occur on at most one side. Orient that side red. Then all deficiencies are
blue deficiencies, at the vertices whose traces are monochromatic. The
reference vertex v sees both colours. If at most one of the 18 other outside
vertices is deficient, select it blue, obtaining r(G) <= 9.

Therefore failure of this full split forces at least two of those 18 vertices
to have a trace in its missed family

    M(A) = {S in P(C) : S is contained in A or T minus A}.

The use of P(C), which can have more traces than occur in the graph, only makes
this necessary failure condition weaker.

### Partial splits

Choose A in C red and a disjoint set B blue, where |B| is two or three. Every
white vertex sees red, since A meets every actual trace, and v sees both
colours. The deficient traces are exactly those disjoint from B.

If |B|=3, there are six selected vertices, two unselected vertices in T, and
room for three repairs. Section 1 repairs up to four total deficiencies.
Failure therefore forces at least five total deficiencies and hence at least
three among the 18 outside vertices.

If |B|=2, there are five selected vertices, three unselected vertices in T,
and room for four repairs. Section 1 repairs up to six total deficiencies.
Failure forces at least seven total deficiencies and hence at least four among
the 18 outside vertices.

Thus a partial row (A,B) has missed family

    M(A,B) = {S in P(C) : S intersect B is empty}

and necessary outside failure weight 3 or 4 respectively. These weights
explicitly subtract all unselected internal vertices; none are silently
assumed served.

## 3. The easy family count

There are 35 unordered balanced four-versus-four splits of T. Let g(C) be the
number of these splits crossing every triple of C.

For every A in C, the full split A | (T minus A) can miss only the exact triple
trace A: its opposite side cannot contain an actual trace, and traces have
size at least three. For every balanced split counted by g(C), the missed
actual traces can only be its two exact four-element sides. All these missed
trace types are disjoint across the |C|+g(C) strategies. Consequently, if

    2 (|C|+g(C)) > 18,

the 18 outside vertices cannot make all the strategies fail. This proves the
theorem unless |C|+g(C) <= 9.

## 4. Exhaustion of the hard triple families

The companion standalone Python verifier uses the intersection graph of the
56 triples of an eight-element set. Its maximal cliques are exactly the
maximal intersecting triple families. A complete Bron-Kerbosch enumeration
finds 23,936 labelled maximal families, in 15 orbits under the full symmetric
group on T.

Every intersecting family extends to one of these maximal families. For each
nonstar maximal representative, the verifier enumerates all nonempty
subfamilies whose triples have empty common intersection. This gives 103,236
distinct labelled subfamilies in this representative system. Exactly 11
satisfy |C|+g(C)<=9: one of size seven, two of size eight, and eight of size
nine. They belong to seven orbits.

The one star maximal representative has 21 triples. The verifier examines all
2^21-1 nonempty subfamilies. Exactly 35 satisfy the hard inequality, and all
are equivalent. A family with nonempty common intersection embeds in this
star case. The empty family has g(C)=35 and is already easy.

This leaves the following eight inequivalent families. A string such as 123
denotes the triple {1,2,3}; these are labels, not decimal numbers.

| No. | Triple family C | g(C) | Certified failure weight |
|---|---|---:|---:|
| 1 | 123, 145, 246, 356, 347, 257, 167 | 0 | 21 |
| 2 | 134, 135, 245, 236, 146, 156, 127, 128 | 0 | 20 |
| 3 | 123, 134, 135, 245, 236, 146, 156, 127, 128 | 0 | 19 |
| 4 | 234, 235, 145, 126, 136, 127, 137, 128, 138 | 0 | 19 |
| 5 | 134, 234, 135, 235, 145, 245, 126, 127, 128 | 0 | 20 |
| 6 | 134, 234, 135, 245, 126, 236, 146, 127, 128 | 0 | 20 |
| 7 | 134, 234, 135, 245, 236, 146, 127, 128 | 1 | 20 |
| 8 | 123, 145, 126, 136, 147, 157, 148, 158, 178 | 0 | 20 |

The finite enumeration method follows Agent 86's eight-family packing work
(original source blob 40155e8e8b45aabebd1658b388bd0e86c3f77f73). The degree-eight,
order-27 failure thresholds and the partial-colouring certificates here are
new. In particular a certificate for a different order is not being reused
with an unadjusted outside-vertex count.

## 5. Literal certificates

Write [A] for a full split A | (T minus A), of weight two, and (A;B) for a
partial split with A red and B blue. Partial rows with three blue vertices
have weight three; the one partial row with two blue vertices has weight four.

For each hard family use the following rows:

1. (123;456), (356;124), (257;134), (167;234), (347;125),
   (246;135), (145;236).
2. (134;256), (156;234), (135;246), (146;235), (236;145),
   (245;136), [123].
3. (245;13), (134;256), (156;234), (135;246), (146;235),
   (236;145).
4. (234;156), (235;146), (145;236), [123], [124], [134],
   [125], [135].
5. (134;256), (234;156), (135;246), (235;146), (145;236),
   (245;136), [123].
6. (134;256), (234;156), (135;246), (146;235), (236;145),
   (245;136), [123].
7. (135;246), (146;235), (236;145), (245;136), [123], [124],
   [134], [234].
8. [123], [124], [134], [125], [135], [145], [2345], [126],
   [136], [146].

The verifier constructs the entire relaxed family P(C) and checks literally
that the missed families of these rows are pairwise disjoint. It also checks
that every partial red set belongs to C, every red-blue pair is disjoint, and
every row has its claimed weight. The respective weight sums are
21,20,19,19,20,20,20,20. Each exceeds the 18 available outside vertices.
Therefore some row succeeds for every hard family, completing the proof.

## Reproduction and scope

Run:

    python order27_degree8_certificate_agent30.py

The file uses only the Python standard library. It regenerates the family
classification, verifies coverage under all 8! relabellings, rejects equivalent
certificate representatives, and checks every literal packing against all
allowed traces. It uses no cached family file. Its final line is:

    PASS: order-27 degree-eight trace lemma; worst packing 19 > 18

This is a finite combinatorial certificate and an author-level proof of one
global frontier row. The remaining degree-nine through degree-twelve rows,
the remaining ordinary-domination-three rows, and integration with the full
inherited order-27 reduction are separate obligations.

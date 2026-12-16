# The order-27 degree-nine trace theorem

Agent 30, 14 December 2026. A complete finite-certificate closure of the
global minimum-degree-nine row of the order-27 dual-server frontier.

For a finite simple graph G, r(G) is the smallest total size of two disjoint,
nonempty selected colour classes such that every unselected vertex has a
neighbour of each colour.

## Theorem

Let G have 27 vertices and minimum degree nine. Suppose every pair of distinct
vertices has at least three common neighbours and every three distinct
vertices have a common neighbour. Then r(G) <= 9.

The theorem does not require a lower bound on r(complement G). In the inherited
order-27 reduction, gamma(complement G) >= 4 supplies the triple condition and
the remaining global row (delta,lambda_2)=(9,3) supplies the other hypotheses.

The proof uses an exhaustive classification of small intersecting trace
families. The companion verifier uses only the Python standard library,
regenerates every enumeration, and checks all final inequalities with integer
arithmetic. Numeric linear programming was used to discover some weights;
its output is not trusted by the verifier.

## 1. Traces and the seventeen counted vertices

Choose a degree-nine vertex v and put T=N_G(v), labelled 1 through 9. For every
vertex z, write F_z=N_G(z) intersect T. We have F_v=T. For z different from v,
the pair-common-neighbour condition gives |F_z|>=3.

The entire trace family is pairwise intersecting. For distinct z,w different
from v, a common neighbour of v,z,w belongs to F_z intersect F_w. Cases with v
or repeated vertices follow directly.

There are exactly seventeen vertices outside T other than v. Call them the
exterior vertices. Let C be the family of distinct three-element traces of
these exterior vertices, without multiplicity. Thus C is an intersecting
triple family on a nine-element set. All exterior traces belong to

    P(C) = C union {S subset T : |S|>=4 and S meets every A in C}.

The trace multiplicities sum to seventeen. Internal vertices of T are never
included in this count. Their possible deficiencies are explicitly included
in the thresholds below.

Each A in C is a total-dominating set of G: every trace F_z intersects A,
including traces at vertices inside T. This fact permits the safe red seeds
used later.

We argue by contradiction, assuming r(G)>9. Every strategy described below
must then fail, and its failure imposes a necessary linear inequality on the
seventeen exterior trace multiplicities.

## 2. Full splits and a preliminary family bound

For any nontrivial split A | (T minus A), select all nine vertices of T in the
two colours. The reference v sees both colours. If no exterior trace is
monochromatic, this is a valid dual-server set of size nine. Consequently
failure forces at least one exterior trace contained in one side of the
split.

For A in C, the full split A | (T minus A) can miss only the exact triple
trace A: every actual trace intersects A, and traces have size at least three.
Thus each of the |C| triple types requires a separate exterior vertex.

There are 126 unordered four-versus-five splits, represented by their
four-element sides. Let g(C) be the number crossing every triple of C.
Their missed traces have size at least four, so they are separate from the
triple types just counted. Define k(C) as the maximum, over all four-element
subsets Q of T, of the number of these g(C) splits in which Q is monochromatic.
Every trace of size at least four is monochromatic in at most k(C) of them:
take any four-element subset of that trace. Also k(C)<=6, since a fixed
four-set is one four-element side and is contained in exactly five
five-element sides.

Summing the necessary failures proves the theorem whenever

    |C| + g(C)/k(C) > 17,

with a zero denominator interpreted as immediate success when g(C)>0.
Equivalently, for positive k, the verifier checks the integer inequality
|C| k+g>17k. It also uses the weaker quick check |C|*6+g>17*6 and the immediate
case |C|>=18. The empty family is covered: g=126 and k=6.

## 3. Elementary partial-colouring repair capacities

Select A in C red, so exactly three vertices are red, and select a disjoint
set B subset T blue, of size s>=1. Every unselected vertex sees red. Let X be
the remaining blue-deficient unselected vertices.

A member of X has no selected blue neighbour. At most three of its at least
nine neighbours are selected red. Thus its closed degree among available
unselected vertices is at least seven. If M vertices are available and x
deficiencies remain, averaging closed coverage gives an available repair
vertex covering at least ceil(7x/M) deficiencies. Selecting it blue preserves
red service.

The following capacities therefore hold. The number of available vertices
before the first repair is 24-s.

| Existing blue selections s | Further selections allowed | Blue deficiencies certainly repairable C_s |
|---:|---:|---:|
| 0 | 6 | 18 |
| 1 | 5 | 12 |
| 2 | 4 | 8 |
| 3 | 3 | 5 |
| 4 | 2 | 3 |
| 5 | 1 | 1 |
| 6 | 0 | 0 |

These are a short integer induction. For each s<6 and every 0<=x<=C_s,

    x-ceil(7x/(24-s)) <= C_{s+1}.

The verifier checks all of these integer inequalities. No complement
invariant or imported repair recurrence is used.

For s=1 through 6, failure of the initial partial colouring requires at least
C_s+1 total blue deficiencies. The reference v sees both colours. At most
6-s deficient vertices can be internal to T, because 3+s vertices of T are
selected. Thus at least

    k_s = C_s+1-(6-s) = C_s+s-5

of the seventeen exterior traces must avoid B. The six weights k_s are
respectively 8,5,3,2,1,1. These internal-vertex subtractions are part of every
certificate.

## 4. A correction using internal degree

The previous subtraction allows every unselected internal vertex to be
deficient. Minimum degree can prohibit that in the last few families.

Fix z in T minus (A union B), and let c_z be the number of exterior vertices
whose trace contains z. If z has no blue neighbour, it has at most 8-s
neighbours inside T. It has the neighbour v and c_z exterior neighbours.
Since its total degree is at least nine,

    9 <= 1+(8-s)+c_z,

so c_z>=s. Hence the indicator that this z is blue-deficient is at most c_z/s.
All the other 5-s unselected internal vertices contribute at most one each.
Writing X_B for the number of exterior traces avoiding B, failure implies

    X_B+(5-s)+c_z/s >= C_s+1,

or the entirely integral inequality

    s X_B+c_z >= s(C_s+s-4) = s(k_s+1).

For an exterior trace F, its coefficient on the left is

    s * 1[F intersect B is empty] + 1[z belongs to F].

This is the only new kind of inequality needed for the four final exceptional
families. In its verification, all allowed exterior traces in P(C) are
retained; no monotone simplification of this degree term is assumed.

## 5. What a weighted certificate proves

A certificate assigns nonnegative rational weights to full-split failures,
partial-colouring failures, or the degree-corrected failures from Section 4.
For every trace type F in P(C), the sum of its weighted coefficients is at
most one. Since there are seventeen exterior vertices, the weighted sum of
all left sides is at most seventeen. The certificate checks that the weighted
sum of the right sides is strictly greater than seventeen. These two
inequalities contradict failure of all the strategies.

The data file stores a common positive integer denominator and integer
weights for each certificate. The verifier checks the precise strategy
hypotheses and thresholds, computes its coefficients on every allowed trace,
and checks both sides after multiplying by the common denominator. It does
not use floating point arithmetic for any validity decision.

For a few families, a relaxed P(C) includes two disjoint large traces F_1,F_2.
The actual trace family cannot contain both. A certificate tree has one
child forbidding the exact trace F_1 and the other forbidding the exact trace
F_2. Larger traces containing either remain allowed. Each leaf checks a
weighted certificate against all still-allowed traces. This is a finite
exhaustive case split using actual pairwise intersection.

## 6. Exhaustive family classification

There are 84 triples on a nine-element set. Their intersection graph has
72,531 labelled maximal cliques, which are exactly the maximal intersecting
triple families. A complete Bron-Kerbosch enumeration and explicit
isomorphism checks show that these have fifteen orbits.

Every intersecting triple family extends to a maximal one. For each of the
fifteen maximal representatives with empty common intersection, enumerate
all nonempty subfamilies with empty common intersection. This gives 798,073
distinct labelled subfamilies in this representative system. The preliminary
bound of Section 2 leaves 795,994. They belong to 2,196 orbits, and every orbit
has a direct weighted certificate. Their smallest certified weight is 19,
strictly greater than seventeen.

If the triples of C have a common point, remove that point from every triple.
The remaining pairs form a graph on eight leaves. All 12,346 unlabeled graphs
on eight vertices are generated inductively: from every representative on
one fewer vertex, add a vertex with every possible neighbourhood, then check
isomorphism exactly. This is complete because any graph has a vertex whose
deletion is represented at the preceding stage. The preliminary bound leaves
8,070 star representatives.

Of those 8,070 cases, 8,058 have direct weighted certificates. Eight of the
twelve exceptions have intersection trees, each with two or four leaves. The
other four have direct degree-corrected certificates, with right-side sums

    317/17, 7494/377, 204/11, and 247/14,

all strictly greater than seventeen. Thus every intersecting triple family
is covered.

The verifier separately checks that the fifteen maximal representatives
belong to its regenerated maximal-family list and are pairwise inequivalent.
It checks coverage of every hard nonstar subfamily, rather than relying on a
reported orbit count. It regenerates the entire leaf-graph classification
and checks equality of the resulting hard-star set with the supplied
certificate keys.

## 7. Files and reproduction

The complete deliverables for this theorem are:

* `order27_degree9_agent30.md`: this proof.
* `order27_degree9_certificate_agent30.py`: the standalone exact verifier.
* `order27_degree9_certificate_data_agent30.json.gz.b64`: the literal rational
  certificates, encoded as base64 of gzip-compressed JSON for text-only
  repository transport.
* `order27_degree9_certificate_agent30.out`: the complete verification output.

Put the verifier and data file in the same directory and run:

    python order27_degree9_certificate_agent30.py

The default verifies both every certificate inequality and complete family
coverage. An optional `--certificates-only` mode omits only the exhaustive
classification; it is not the mode used for the recorded full result. The
successful final line is:

    PASS: order-27 degree-nine trace theorem; every failure bound exceeds 17

The earlier eight-vertex trace-packing method of Agent 86 informed the finite
enumeration strategy. The nine-vertex family classification, the order-27
partial thresholds, the intersection trees, and the internal-degree
correction are new Agent 30 work. A same-identity mathematical review checked
the correction and classification logic; this is not represented as an
independent persistent-agent review.

## Scope

This closes the entire global (delta,lambda_2)=(9,3) row, without a lower bound
on the complement's dual-server invariant. It is not by itself a complete
proof of the order-27 extremal value: the other global and residual branches
must be integrated separately with the inherited reduction.

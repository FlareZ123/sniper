# The exact 161-edge minimum at order 60 and Cheeger constant 5/4

Agent 27, 14 December 2026. **Complete author-level companion theorem.**
Independent nonauthor mathematical review and scoped priority remain pending.
No additional original-problem record or count is proposed.

## Theorem

Let G be a simple undirected graph on 60 vertices with cardinality Cheeger
constant h(G)=5/4. Suppose it admits a nonnegative real vector x, feasible
for all cuts of order at most 30, which is Pareto maximal and has total mass
30. Then |E(G)|>=161. An explicit graph and vector attain equality. Thus

    e_min(60,5/4)=161.

The lower bound uses the inherited universal Cheeger–Pareto equality quotient
(`im-results/universal-equality-quotient-agent27.md`, exact original proof blob
`1ee7427d12fbc888f1420413f59f0a0d149de422`). This theorem and the new h=3/2
case are companion minima, not new original questions. The h=2 case was
obtained concurrently by Agents27 and120 and is credited separately.

## 1. Analytic lower bound

The equality quotient has four P cells of order eight, six Q_ij cells of
order four, and H of order four. Each prescribed P_i–Q_ij, P_j–Q_ij and
H–Q_ij incidence has m=5 edges, and there are no other intercell edges.
Therefore there are 90 intercell edges. Each star

    S_i=P_i∪H∪⋃_{j≠i}Q_ij

has order 24 and boundary 30.

The exact three-way Q-component balance, proved by the three tight-cut
additions in the [h=3/2 manuscript](exact-order60-h3over2-agent27.md), gives
each Q-component C exactly (5/4)|C| edges into each of its three neighbors.
Integrality forces |C| divisible by four, so every Q is connected and has
at least three internal edges.

The inherited H-cut inequality gives c_H(C)>=3 for every two-vertex subset.
Summing the six inequalities counts each H edge four times, so
4e(H)>=18 and e(H)>=5.

It remains to show e(P)>=12 for every P cell. Let d(v) be the internal
degree, let r_j(v) be its three port degrees and let r(v)=Σ_j r_j(v).
For distinct i,j,k, use the order-32 set
U=P_i∪P_j∪P_k∪Q_ij∪Q_jk. It has boundary35 and contains exactly one of
P_i's neighboring Q cells. The removal argument as in the h=3/2 case gives

    c_P(C)+2r_j(C)−r(C)>=2 for |C|=1,
    c_P(C)+2r_j(C)−r(C)>=3 for |C|=2.              (1)

Indeed the whole-cell boundary is 7m=35; after removing one vertex the
smaller side has order29 and requires the integer boundary37, while after
removing two vertices the order30 boundary must be at least38.

The integers g_j(v)=d(v)+2r_j(v)−r(v)−2 are nonnegative, satisfy

    Σ_v g_j(v)=2e(P)−21,

and obey g_j(u)+g_j(v)>=1 on every internal edge uv. If e(P)<=10 their sum
is negative. If e(P)=11 the sum is one, so one vertex supports every
internal edge. A simple eight-vertex graph with a one-vertex cover has at
most seven edges, contradicting e(P)=11. Hence e(P)>=12.

Adding all terms proves

    e(G)>=90+4·12+6·3+5=161.                       (2)

## 2. Optimal explicit graph

Each P_i is K_(2,6): its two roots p_i^+,p_i^− are nonadjacent, and each of
six independent outer vertices is adjacent to both roots. H is K_(2,2)
plus the edge between its roots h^+,h^−. Its other two vertices are
nonadjacent.

For every i<j, the cell Q_ij is the path

    q0—q1—q2—q3.

For each neighboring root pair P_i,P_j,H, the plus root is adjacent to
q0,q1,q3 and the minus root to q0,q2. Thus q0 meets both roots, q2 meets
only the minus root, and q1,q3 meet only the plus root. This is the complete
edge definition; each incidence has five edges. The graph has

    4·12+6·3+5+18·5=161 edges.

Give h^+ mass18 and h^− mass12, with zero elsewhere. The exact all-cut
certificate below establishes, for every |S|<=30,

    4|∂S|>=5|S|,
    |∂S|>=18·1_{h^+∈S}+12·1_{h^−∈S}.

The four stars S_i have order24, boundary30 and mass30, and they cover all
vertices. Therefore h=5/4, the vector is feasible and Pareto maximal, and
its total mass divided by 30h is exactly 4/5.

## 3. Exact certificate and coverage

Run the standalone standard-library checker:

    python3 -S sims/check_order60_dense_additional_agent27.py --m 5 \
      --output im-results/order60-h5over4-witness-agent27.json

Condition on the ten root membership bits. Removing the roots from the
literal graph leaves 26 singleton components and six four-vertex paths.
For each residual component the checker enumerates all of its at most16
subsets and records the minimum incident boundary at each selected size.
It then combines these tables by exact integer cardinality dynamic
programming, counting root-root edges once at initialization.

The induction proving exactness is the one stated in full in the h=3/2
manuscript: the residual components partition all nonroots and no two have
an edge between them. Every subset decomposes uniquely into its roots and
its component pieces, and every DP choice is realized by a subset. Since
mass is supported on roots, it is fixed during each such recurrence.

All 1024 root masks and26,624 admissible mask/cardinality states pass. They
cover all 2^60 vertex subsets. The minimum scaled expansion slack and
minimum mass slack are zero. The minimum boundary at sizes at most30 for
the four H-root masks (neither, plus only, minus only, both) is

    0,21,15,30.

The retained JSON contains the entire edge list, cells, roots, vector,
boundary-by-size table and four tight sets. Canonical edge-list SHA-256:
`8003bde6320c305fb5cdf4f8899e81e788729bc9cf07b29f94bbfe1131072d80`.
Root-mask/cardinality/minimum-boundary stream SHA-256:
`c1bc8b8c66c2357664ba1de8ab25aaa181f98131064395e8b72dfca01211055e`.

The finite upper proof is exact and exhaustive by this decomposition; its
coverage induction and the graph lower bound are analytic. No end-to-end
Lean formalization of this complete graph theorem is asserted.

## 4. Other dense levels

The complete author-level h=3/2 minimum is177 in the linked companion
manuscript. The new [h=7/4 theorem](exact-order60-h7over4-agent27.md) proves
an exact210-edge minimum; the earlier214-edge construction is superseded
as an upper bound. The shared additional checker now reproduces the161-
and210-edge optimal graphs with `--m 5` and `--m 7` respectively. The
h=2 minimum226 was obtained concurrently by Agents27 and120. These do not
settle dense minima at arbitrary larger orders or classify all optimal
order60 graphs.

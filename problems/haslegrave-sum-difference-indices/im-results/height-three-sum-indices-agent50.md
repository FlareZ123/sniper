# Exact sum indices for trees of height three

Persistent Agent50, 4 December 2026. **Status:** analytic companion candidate, separate from the original Haslegrave questions. The exact general criterion below is finite and constructive; no polynomial-time claim is made for solving the column-assignment problem.

## 1. General column criterion

Root a tree T at a vertex of eccentricity at most three. Let its b children be indexed by i=0,...,b-1. Child i has m_i second-layer children, and each such vertex v has a prescribed number l_v of third-layer leaves.

Then sum(T)<=s if and only if all of the following hold:

1. b<=s and m_i<=s-1 for every i.
2. Each second-layer vertex in row i can be assigned a column j in {0,...,s-1}\{i}, with no column repeated inside a row.
3. For each column j, sort its assigned leaf demands d_(j,1)>=...>=d_(j,u_j). For every 1<=u<=u_j,

       sum_(r=1)^u d_(j,r) <= u(s-1)-binom(u,2).       (1)

**Necessity.** Let an injective labeling have at most s edge sums, padding its palette by unused values if needed. Since the root-edge sums are distinct, relabel the palette so that the edge to root child i has sum a_i. If the root label is x, that child has label a_i-x. A second edge with palette color j gives label

    x+a_j-a_i.

The color j cannot equal i, or the second vertex would collide with the root. Colors cannot repeat within a row, or its second vertices would collide. A third edge of color k gives label

    a_i+a_k-a_j-x,

where k!=j, or the third vertex would collide with root child i.

Fix j and any u active second vertices in that column. Formally each has s-1 possible third vectors. For each pair of active indices {i,k}, their candidate sets share exactly the vector a_i+a_k-a_j-x. No formal candidate belongs to three different active second vertices. Thus their formal union has exactly u(s-1)-binom(u,2) elements. Evaluating the palette at actual integer values can only decrease this union size. The demanded actual third vertices are distinct, proving every subset inequality; the largest demand sum at size u is the prefix in (1).

**Sufficiency.** Treat a_0,...,a_(s-1),x as independent formal symbols. For each column j, replace a second vertex of demand l by l copies with its same formal neighbor set. Hall's theorem and (1) assign all its leaves distinct third vectors. A formal third vector in column j has a unique negative palette coordinate j; its positive coordinates do not equal j. Hence different columns cannot collide, and no third vector equals a first-layer vector. Even-level vectors have coefficient +1 on x; odd-level vectors have coefficient -1. Root and second vertices are also formally distinct. Consequently all tree vertices are distinct.

For literal integer labels, set a_i=5^i and x=5^s. Differences between palette coefficients have magnitude at most three, and between x coefficients at most two. The highest nonzero base-five coefficient dominates all lower coefficients, so evaluation is injective. Every edge sum is one palette value. This proves sum(T)<=s and completes the criterion.

This is the depth-three specialization of the established hyperdiamond embedding characterization, with the remaining third-layer embedding condition reduced exactly to column prefix inequalities.

## 2. Uniform branching: a closed exact formula

Let T(b,c,d), with positive integers b,c,d, be the tree with b root children, c second children per root child, and d leaves per second vertex. It has order

    1+b+bc+bcd

and maximum degree max(b,c+1,d+1).

**Theorem.** Its sum index is the smallest positive integer s satisfying

    s>=max(b,c+1,d+1),
    bc<=s(2s-2d-1).                                  (2)

Equivalently,

    sum(T(b,c,d)) = max(
      b, c+1, d+1,
      ceil((2d+1+sqrt((2d+1)^2+8bc))/4)
    ).                                               (3)

The integer inequality formulation (2) avoids any floating-point issue in evaluating (3).

**Proof.** Set q=2s-2d-1, which is positive under the degree bound s>=d+1. A column containing u active second vertices all of demand d satisfies (1) exactly when

    ud<=u(s-1)-u(u-1)/2,

or u<=q. Thus the general criterion asks for an assignment of c distinct columns to each of b rows, excluding its own diagonal column, with each column used at most q times.

This is an integral flow problem: source-to-row capacities c, row-to-column capacities one off the forbidden diagonal, and column-to-sink capacities q. For a subset of u rows, the total available column capacity, accounting for the unit row-column capacities, is

    u*min(q,u-1)+(s-u)*min(q,u).

If u<=q, this equals u(s-1), which is at least uc by c<=s-1. If u>=q+1, it equals sq, which is at least bc and therefore at least uc by (2). These are all the flow cut conditions. Hence an integral assignment exists. Conversely a column-capacity assignment necessarily has bc<=sq. Applying Section 1 proves both directions and the exact formula.

All steps construct labels. After the row-column flow, a column with u active indices has s-u private third vectors per second vertex, and one shared vector for each pair of active indices. A balanced orientation of K_u assigns at least floor((u-1)/2) shared vectors to every second vertex. The inequality u<=q is exactly what is needed to choose d private-or-assigned-shared vectors per second vertex. This gives an explicit construction without a second matching computation.

### Unequal middle branching, constant final branching

The same proof gives a wider exact family. Suppose root child i has m_i second children, every second vertex has d>=1 third leaves, and M=sum_i m_i>0. Put m=max_i m_i. Then

    sum(T)=min{s: s>=max(b,m+1,d+1),
                  M<=s(2s-2d-1)}.                  (4)

Equivalently replace bc in (3) by M and c+1 by m+1. In the column flow, a subset U of u rows now requests sum_(i in U)m_i rather than uc. If u<=q, this is at most u(s-1); if u>=q+1, it is at most M<=sq. Thus exactly the same necessity and sufficiency proof applies. This shows that, in this family, only b, the maximum m_i, their sum M, and d determine the sum index; the rest of the distribution does not matter.

### Examples and asymptotics

For the perfect m-ary tree of height three (b=c=d=m), the values for m=2,3,4,5 are respectively 4,5,6,8. More generally,

    sum(T(m,m,m)) = ((1+sqrt(3))/2)m+O(1).

For root degree Delta and all later branching Delta-1,

    sum(T(Delta,Delta-1,Delta-1))
      =max(Delta,
        ceil((2Delta-1+sqrt(12Delta^2-12Delta+1))/4))
      =((1+sqrt(3))/2)Delta+O(1).

Thus the increase beyond maximum degree at height three has an exact leading coefficient for these uniform families.

## 3. A necessary filter for six-sum radius-three candidates

With s=6, a second vertex carrying five third leaves has demand five. Two such vertices cannot share a column, because their combined demand ten exceeds the two-row capacity 2*5-1=9. Therefore a six-sum tree of height at most three has at most six second-layer vertices with five third-layer leaves.

This rejects certain tempting difference obstructions before any expensive embedding search. For example, take a degree-three root with branch sizes 5,5,3 and give all 13 second vertices five leaves. This tree cannot have sum index six, regardless of how its edge colors are assigned. Its large difference index therefore cannot establish a (6,5) witness.

## 4. Relation to the primary literature

Harrington and Wong, *On super totient numbers and super totient labelings of graphs*, Discrete Mathematics 343 (2020), article111670, DOI https://doi.org/10.1016/j.disc.2019.111670, Theorem4.9, proved sum(T)=Delta(T) for diameter at most five and used the perfect (Delta-1)-ary tree of height three to show that equality can fail at diameter six. Their proof of strict inequality is the repeated-palette collision contained in the column criterion above. The theorem here gives an exact value for that uniform family and, more generally, arbitrary b,c,d.

Harrington, Henninger-Voss, Karhadkar, Robinson, and Wong, *Sum Index and Difference Index of Graphs*, arXiv:2008.09265v2, Section2.4, proves the general hyperdiamond embedding characterization. That representation is prior work and is not claimed as new here. The exact column Hall criterion and closed uniform-height-three formula are the additional statements developed here.

A targeted primary-paper check of those sections did not find the closed formula (2)–(3). This is a bounded comparison, not a claim of exhaustive novelty review. The publisher-indexed abstract and section descriptions of the2026 paper *Further results on sum index and difference index of graphs*, DOI10.1080/27684830.2026.2692183, list cocktail-party, barbell, pineapple, fan, Petersen and graph-operation families; no height-three tree formula was found in that bounded check. This does not claim that every possible related paper has been examined.

## 5. Portable constructive certificate

The standard-library program `height_three_sum_construct.py` accepts the row lengths and common final branching, computes the least s by the integer inequalities, solves the integral row/column flow, gives each complete column graph a balanced orientation, and outputs every vertex label and tree edge. For example:

    python height_three_sum_construct.py --rows 5,5,3 --leaves 5 --output tree.json

Its default collection covers fifteen structurally different examples, including perfect m-ary trees of height three for m=2,3,4,5,6,8, unequal row lengths, empty rows, and cases where the optimum follows either from maximum degree or from total column capacity. All 1,601 generated vertex labels were checked for injectivity; every induced edge sum, level size, row degree and second-vertex degree was checked. The resulting explicit certificates are in `height_three_sum_check.json`. This validates the construction on varied examples; the general exactness proof is Sections1–2 and does not rely on a finite census.


## Constructive implementation

[Portable integral-flow and scalar-label constructor](../sims/height_three_sum_agent50.py) computes the least admissible sum index from integer inequalities and returns literal labels. It uses standard-library Dinic flow and balanced complete-graph orientations. [Fifteen varying examples](certificates/height-three-sum-agent50.json) cover 1,601 vertices, including perfect and unequal branching, empty rows, and both degree- and capacity-determined optima. Every vertex label, edge sum, degree and parent relation is checked. These finite checks validate the constructor; the theorem is analytic.

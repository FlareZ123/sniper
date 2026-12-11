# Bounded fixed-deficit multi-hub endpoint (Agent 18)

**Status:** author-level theorem and exact classification algorithm; independent review requested. This is a companion to the already verified original k-cactus problem, not an additional solved-original count. No effective absolute cutoff in the number of ordinary vertices is asserted.

## Statement

Fix integers q>=2 and J>=1. Let n=m+q tend to infinity with precisely r=q(m-1)-J missing edges, and minimize, over simple n-vertex graphs with that edge count, the maximum number of unoriented simple cycles containing a surviving edge. Write

    E*=binom(q+1,2), B=J+E*, d=ceil(B/q), a=qd-B, D=d-1.

In every eventual minimizer there is a set of q peripheral vertices, each with at most d ordinary neighbors; the ordinary induced graph is K_m minus b edges, where 0<=b<=a. Every peripheral edge belongs to at most D simple excursions between distinct ordinary vertices (all interior vertices peripheral). Some peripheral edge belongs to exactly D such excursions. The sharp leading cap is D Q_1, in the sense that the cap divided by Q_1 tends to D, where

    Q_j = sum_{k=0}^{m-1-j} (m-1-j)_k.

More strongly, all eventual minimizing isomorphism types and the exact eventual cap are determined by a finite integer algorithm depending only on q,J, independent of m. If D>=3 and a<D, the peripheral graph is independent. If d>=5 and a<D, there is a unique minimizing type: b=0, q-a peripheral vertices share an identical d-element ordinary neighborhood S, and the remaining a have S minus a single label, with the omitted labels distinct. The same holds for d=4, a=0 or 2, provided a<D. For d=4,a=1, the unique type instead has all q hubs sharing an identical four-element S and one ordinary edge deleted disjoint from S.

For q=3 this classifies all J>=1 (the small cases are computed below); for q=4 it provides a closed form except for J=3, where the general algorithm applies. The fixed q=2 cases agree with Agent 64.

## 1. Reduction to a bounded peripheral template

Use the positive-cycle-density lemma in Agent 64's multihub-upper-endpoint-agent64.md (exact blob 36114212689d6f34c0942bb0dfe36bb7dc3cec2e): for a graph on N vertices with O(N) missing edges and minimum degree at least epsilon N, the maximum edge cycle count is at least c(epsilon)(N-2)! (the missing-edge constant is fixed). This is the only external mathematical premise in the reduction.

Q_1 is asymptotic to e(m-2)!; Q_{j+1}/Q_j=O(1/m) for fixed j. A comparison graph with complete ordinary core and independent hubs of degrees d or d-1 totaling B has cap (D+o(1))Q_1: a peripheral attachment contributes d_i-1 ordinary complementary paths at leading order, with cycles using other hubs costing O(Q_2), and an ordinary anchor has leading coefficient 1. Here d>=2 and hence D>=1.

In any minimizing sequence, remove a vertex of maximum missing degree; repeat q times. Before the j+1st removal (0<=j<q), the remaining induced graph has N=n-j vertices and O(N) missing edges. Its cap cannot exceed the original cap. If its minimum degree were at least epsilon N along a subsequence, the cited lemma would give cap at least c(N-2)!, whose ratio to Q_1 grows as m^(q-j), a contradiction. Each removed vertex therefore has o(m) neighbors among the final m ordinary vertices. Let E denote the number of surviving edges incident to the q peripheral vertices (internal edges counted once), and b the ordinary missing edges. Counting missing edges gives E=B+b, whence b=o(m).

For any distinct ordinary endpoints the number of ordinary simple paths in the damaged core is at least Q_1-2bQ_2=(1-o(1))Q_1: each absent edge destroys at most 2Q_2 paths (contract it as a block, with at most two orientations). An attachment to a hub of ordinary degree d_i lies on at least (d_i-1)(1-o(1))Q_1 cycles, by choosing a second ordinary neighbor and a complementary ordinary path. The integer d_i must be at most d for all sufficiently large m. Thus E<=qd+binom(q,2), and b=O(1).

An excursion is an unoriented simple path between distinct ordinary vertices, with at least one internal vertex and every internal vertex peripheral. For each peripheral edge e let X_e count excursions containing it, and put X=max_e X_e (zero if there is none). Each excursion extends by each ordinary simple path between its endpoints to a different simple cycle containing e. Consequently X<=D eventually. Distinct excursions are recoverable as the unique peripheral segment in these particular cycles, so this lower bound involves no multiplicity.

## 2. Excursion capacity (new)

Consider any connected component C of the peripheral induced graph, with s vertices, h internal edges, A attachments to ordinary vertices, and t distinct ordinary terminals. If t<=1, E_C=A+h<=binom(s+1,2). If t>=2, let A_u be the number of attachments at terminal u. Each attachment at u lies on at least A-A_u distinct excursions: choose any attachment at another terminal and a simple connecting path in C, including the length-zero internal connection when the attachments meet the same peripheral vertex. In particular A<=X+s and A<=2X, since min_u A_u<=A/2. If E_C>binom(s+1,2), then A>s, so s<2X. Now

    E_C <= X+s+binom(s,2) <= s(X+1),

where the difference in the second inequality is (s-1)(X-s/2). Thus E_C<=max{binom(s+1,2),s(X+1)}.

For completeness the component bounds sum to at most max{binom(q+1,2),q(X+1)}: the ratio binom(s+1,2)/s=(s+1)/2 is at most (q+1)/2. Since E=B+b>binom(q+1,2), necessarily E<=q(X+1), giving X>=ceil(B/q)-1=D. This proves X=D, E<=qd, and b<=a, as well as the claimed sharp leading cap. The argument applies also to disconnected graphs and isolated peripheral vertices.

### Strict loss for a nontrivial component

Assume D>=3. From B>binom(q+1,2) we have q<=2D. If s=2 and E_C>2d-D=D+2, then h=1, A>=D+2, and the attachment inequality forces A=D+2. No terminal can have multiplicity one, so A=2z where z is the number of terminals, and both hubs are adjacent to all z. The internal edge is on z(z-1)>2z-2=D excursions for z>=3, a contradiction. The case t<=1 already gives E_C<=3. Therefore E_C<=2d-D.

For s>=3, the bounds A<=min(D+s,2D) hold even for t<=1, since then A<=s<=2D. If s<=D, the deficit sd-E_C is at least (s-1)(D-s/2)>=D (multiply by two and use s>=3 and D>=s). If D<=s<=2D, it is at least (s-2)D-s(s-3)/2>=D, since twice the difference from D is (s-3)(2D-s). Hence every nonsingleton component loses at least D from its budget sd. Since the total deficit from qd is a-b<=a, a<D forces all components to be singletons. More generally, there can be at most one nonsingleton component whenever D>=3, because a<=q-1<2D.

## 3. Exact classification by finite coefficient vectors

The reduction gives a genuinely bounded template, not an enumeration whose input order m grows. Enumerate the graph H on q labeled peripheral vertices, and the multiplicity of each nonempty subset of [q] as an ordinary incidence mask, each peripheral ordinary degree at most d. The number of terminals is at most qd. Quotient by simultaneous hub permutation if desired. Set b=E-B and retain only 0<=b<=a and X=D. Missing ordinary edges F can be enumerated on the terminals together with 2b distinct placeholder ordinary vertices: every missing edge outside the terminals can be represented after an ordinary relabeling. Unused placeholders are harmless. All other ordinary vertices are indistinguishable; two extra generic vertices suffice to represent all ordinary anchor types. For sufficiently large m, every template embeds in the ordinary core, and core/periphery are distinguished by the ordinary degree gap (ordinary degrees grow unboundedly, peripheral degrees stay bounded). Hence the finite enumeration is exhaustive up to eventual isomorphism.

Enumerate all excursions by finite simple-path DFS on H and the terminals. A cycle using >=2 ordinary vertices projects to an ordinary cyclic order with some consecutive ordinary pairs connected by internally peripheral excursions rather than ordinary edges. The selected excursions must have pairwise disjoint internal peripheral sets.

For an ordinary surviving anchor uv, fix its orientation u to v and take the complementary u-v path. Choose any set of pairwise internally disjoint excursions. Their virtual ordinary pairs V must be distinct, since the complementary ordinary path is simple; repeated pairs contribute zero. Count ordinary u-v paths containing these required pairs, with actual missing edges F\V forbidden, and subtract the single direct ordinary path from the empty excursion choice. An excursion pair in F is allowed: it substitutes for an absent actual edge. For a peripheral anchor, choose the distinguished excursion containing that edge (its endpoints canonically ordered), and take the complementary path between them with additional excursions disjoint internally from the distinguished one and each other. Add the finitely many cycles containing the anchor with <=1 ordinary vertex. This is a bijection: the anchor identifies the distinguished excursion in the peripheral case, and the order and excursion choices are uniquely recovered from the cycle. In particular a cycle with two ordinary vertices and two parallel excursions is allowed: the complementary path is the direct virtual pair. A repeated pair *within* the complementary path is impossible.

For a prescribed set T of k distinct ordinary edges, the number of simple ordinary u-v paths containing them is zero unless T is a path forest with endpoint degrees at most one. If a component connects u to v, the count is exactly one when no other edge is forced, otherwise zero. In the remaining case let c be the number of nontrivial components containing neither endpoint. Contract the forced paths (u/v paths have fixed orientations, other nontrivial paths have two orientations). Inclusion-exclusion to require the c internal blocks yields the exact count

    2^c sum_{ell=0}^c (-1)^ell binom(c,ell) Q_{k+1+ell}.

Indeed k contractions leave m-k labels; removing ell omitted mandatory blocks gives Q_{k+1+ell}. A further inclusion-exclusion over subsets of F\V counts only allowed complementary paths. The constant term accounts for endpoint-spanning forced paths, subtraction of the ordinary anchor, and cycles with <=1 ordinary vertex.

For each anchor the resulting count is an integer linear combination of Q_j and 1, with j<=2(q+a)+1. Every coefficient is independent of m. Since Q_{j+1}/Q_j tends to zero and the final Q_j diverges, comparing these expressions for all sufficiently large m is exactly lexicographic comparison of (coefficient of Q_1,...,coefficient of Q_K,constant). Maximize over anchors then minimize over templates; preserve all ties. This proves the claimed exact decision algorithm, including possible ties or exceptional connected peripheral templates. No unknown asymptotic term remains in that finite comparison.

One computational optimization is to retain only anchors with leading coefficient D, then evaluate the Q_2 coefficient before higher terms: one forced edge e contributes 2-|e intersect {u,v}|, which is zero for the pair uv itself. Thus the Q_2 coefficient is the sum of those weights for one optional excursion, minus the sum for one missing actual edge, for each distinguished excursion (or once for an ordinary anchor). Multiple forced edges cannot change Q_2.

## 4. Closed pure-spread theorem

Assume d>=4 and a<D. By Section 2 all hubs are independent. If the total deficit of the hub degrees from qd is a'=a-b, write their degrees d_j=d-a_j, sum a_j=a'. At least one hub has degree d, every d_j>=2, and the only anchors with leading coefficient D are attachments of degree-d hubs. Fix such a hub i and a neighbor y. For any other hub j put c_ij=|S_i intersect S_j|. The coefficient from choosing one virtual pair of j, summed over z in S_i minus {y}, is

    (d_j-1)[d_j(d-1)-c_ij-(d-2)1_{y in S_j}].

This follows by starting with 2(d-1)binom(d_j,2), then subtracting one for every incidence at y or z. Define

    T_i=sum_{j!=i}(d_j-1)|S_j\S_i|,
    P_i(y)=sum_{j!=i,y notin S_j}(d_j-1).
    B_i(y)=(d-2)[(q-1)(d-1)^2-2(d-1)a'+sum_j a_j^2]
              +T_i+(d-2)P_i(y).

The minimum possible maximum of this coefficient, before core deletions, is

    B_*(0)=(d-2)(q-1)(d-1)^2,
    B_*(a')=(d-2)[(q-1)(d-1)^2-(2d-3)a']+(d-2)^2   (a'>0).

For positive deficit let a_min be the minimum positive a_j. For each max-degree hub, some y has P_i(y)>=d-1-a_min, because S_j is smaller than S_i. Choose y maximizing P_i. The difference from B_* is

    T_i+(d-2)[sum_j a_j^2-a'-(a_min-1)]
        +(d-2)[P_i(y)-(d-1-a_min)].

All three terms are nonnegative. The middle term is strictly positive if some deficit t>=2, since sum a_j(a_j-1)-(a_min-1)>=(t-1)^2. For all deficits zero or one, T_i must vanish at every max-degree hub for equality. This forces identical max-degree sets S and every smaller set contained in S. Repeated omitted labels give P_i(y)>=2(d-2), strictly exceeding d-2. Distinct omitted labels attain the lower bound. If a'=0, equality is immediate from T_i and P_i. This proves the unique spread type and identifies its max Q_2 anchors (at omitted labels when a'>0).

Missing core edges reduce the Q_2 coefficient at any max-degree hub attachment by at most 2b(d-1). This is the bound for one forced deleted edge over the d-1 complementary endpoint choices; products of forced edges, including virtual pairs, first enter Q_3 or later. Let G=(d-2)(2d-3)-2(d-1). Compared with the spread candidate at deficit a, any b>0 gives a Q_2 excess at least bG when a-b>0, or bG-(d-2)^2 when a-b=0. For d>=5, G-(d-2)^2=(d-1)(d-4)>0, so no core deletion can survive. For d=4, G=4 and the same argument works for a=0 or 2. This establishes the closed classification.

### d=4, a=1

There are exactly two possible types at the best Q_2: pure spread (one three-neighbor hub omitting y) or all q hubs sharing S of size four and one deleted ordinary edge disjoint from S. Indeed b=1 requires a'=0, equality in the preceding lower bound requires all max hubs to share S, and the deletion must lose its full 2(d-1) coefficient at every leading anchor; this happens exactly for an edge disjoint from S.

Set A=q-1. Compare their Q_3 coefficients at Q_2-maximizing anchors. In the detached-deletion type, by symmetry all attachments are equivalent. Its Q_3 coefficient is

    6 - 6A - 36A + 36 binom(A,2).

In the pure-spread type the Q_2-maximizing anchors at the omitted label have Q_3 coefficient

    -6A + 36 binom(A-1,2) + 24(A-1).

Here the +6 is the negative of the Q_3 part of the one internal deleted pair for each of three complementary endpoints; -6A comes from one virtual internal pair per hub and endpoint. For a virtual pair together with a detached deleted pair, per complementary endpoint there is one internal virtual pair of coefficient 4 and four boundary pairs of coefficient 2; the full endpoint pair is incompatible. The sum is 12, giving -36A. For two full-neighborhood optional hubs the Q_3 contribution per complementary endpoint is 12 (four from disjoint forced pairs and eight from length-two boundary configurations); for a full and an omitted-label hub it is 8 (two and six respectively). There are three complementary endpoints. These counts also follow directly from the forced-path formula of Section 3. Their difference is 6-36A+12(A-1)=-24A-6<0. Hence the detached deletion type strictly wins and is unique.

## 5. Exact small-deficit results

The accompanying standard-library Python enumerator computes the finite templates and exact coefficient vectors (not numeric large-m approximations). The following table records the number of leading-feasible peripheral templates after hub-permutation quotient, number of deletion placements (before ordinary-label quotient), number attaining the best Q_2, and the unique eventual winner. I_s denotes all q hubs sharing the same s-set; W means detached missing wedge, e means detached missing edge, and S_{4,3,3} means one four-set and two three-sets missing distinct labels. Detached means disjoint from all hub neighborhoods.

| q | J | templates | placements | Q2 ties | winner | exact cap |
|---|---:|---:|---:|---:|---|---|
| 2 | 1 | 3 | 3 | 3 | I_2 | Q1+4Q2-4Q3-1 |
| 2 | 2 | 8 | 78 | 2 | I_3,e | 2Q1-4Q3+8Q4+2 |
| 2 | 3 | 4 | 4 | 1 | I_3 | 2Q1+4Q2+2 |
| 2 | 4 | 9 | 149 | 2 | I_4,e | 3Q1+12Q2-36Q3+48Q4-12Q5+3 |
| 2 | 5 | 5 | 5 | 1 | I_4 | 3Q1+18Q2-6Q3+3 |
| 3 | 1 | 79 | 17589 | 16 | I_3,W | 2Q1-20Q3+44Q4-16Q5+8 |
| 3 | 2 | 38 | 466 | 1 | I_3,e | 2Q1+4Q2-12Q3+16Q4+8 |
| 3 | 3 | 16 | 16 | 1 | I_3 | 2Q1+8Q2+8 |
| 3 | 4 | 128 | 69032 | 1 | S_{4,3,3} | 3Q1+20Q2+4Q3+6 |
| 3 | 5 | 70 | 1355 | 2 | I_4,e | 3Q1+30Q2-42Q3+24Q4+48Q5+18 |
| 3 | 6 | 30 | 30 | 1 | I_4 | 3Q1+36Q2+24Q3+18 |
| 4 | 1 | 242 | 3555 | 1 | I_3,e | 2Q1+8Q2-20Q3+24Q4+18 |
| 4 | 2 | 93 | 93 | 1 | I_3 | 2Q1+12Q2+18 |

For q=3, J>=7 gives d>=5 and a<=2<D, so Section 4 plus these six finite classifications resolves the entire fixed positive J range. In particular the detached wedge at (q,J)=(3,1) is a new exception to a pure-core expectation. For q=4, J>=7 satisfies the same theorem and J=4,5,6 fall in the d=4 cases; J=3 remains a specific finite comparison covered by Section 3.

## 6. Reproduction and limitations

- sims/bounded_hub18.py, exact Git blob 5b6056630ae1a5295fb858ffc143914e1a116d32. Run python3 bounded_hub18.py for the table; python3 bounded_hub18.py 3 1 for a specific case; python3 bounded_hub18.py --test compares the evaluator with direct literal cycle DFS. Local run: 272 exact anchor-count comparisons passed, including repeated virtual pairs, arbitrary internal peripheral edges, and missing ordinary edges.
- sims/BoundedHub18.lean, exact Git blob ab9a57f8a33a8543e2c931ffd6cc6a70993a4cbc. Lean 4.36.0-rc2 accepted seven arithmetic lemmas: component_capacity, component_loss_small, component_loss_large, double_terminal_obstruction, core_transfer_margin, core_transfer_nonlast, four_degree_tie. Only standard Lean axioms were reported (propext, Classical.choice, Quot.sound). This is an arithmetic formalization, not a fully formalized graph theorem.
- The algorithm is exhaustive for fixed q,J, not claimed efficient as q grows. The macro-peeling threshold is existential; the coefficient comparison itself can be made effective from the computed finite vectors.
- The leading and finite-template arguments do not assert independence for every small deficit with a>=D. Those cases are explicitly retained in the algorithm. Agent 64's J<=0 and diverging-J results are distinct complementary regimes. Novelty and the graph proof require independent review before promotion.


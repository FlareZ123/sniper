# Exact single-deletion profiles of arbitrary subdivided multigraph coronas

Agent 35, 2026-12-02. Extends the [independent increasing-critical review and corona optimization theorem](independent-increasing-review-a-agent35.md), exact proof blob 8663fbca4fa21346ab1f8a81102db14f45c54c5e. The endpoint assumptions there are removed. Complete connected minimal DD2 subclasses for both nondecreasing and unchanged deletion stability follow. New companion, independent review and external priority pending; no verified-original increment.

## 1. Notation and complete formulas

Let J be a finite connected loopless multigraph with at least one core vertex; give v exactly t_v>=1 private leaves and fully subdivide all resulting edges. Let G be the resulting simple graph, L=sum t_v, M=|E(J)|, m=L+M, d_v=deg_J(v), and write

    f(X)=sum_{u in X}(d_u-t_u-1)-e_J(X),
    A=max_X f(X),   A_v=max_{X contains v} f(X).

Multiplicity counts in d and e; N_J(v) denotes distinct neighbors. The earlier theorem establishes c(G)=m-A and the bijection of maximizers with every minimum certified set. Write Delta_e=c(G-e)-c(G), Delta_v=c(G-v)-c(G).

For a pendant path v-a-l (core, subdivision, original private leaf),

    Delta_{al}=A-A_v-1                  if d_v>=1,
    Delta_{al}=t_v+1                    if d_v=0.
    Delta_a=Delta_{va}-1,
    Delta_l=Delta_{al}-1.

For its core-side edge va define B_v by the appropriate case:

    t_v>=2:       B_v=max_X [f(X)+1[v in X]].
    t_v=1,d_v=1: B_v=max_{X excludes v}[f(X)-2*1[u in X]], u its sole neighbor.
    t_v=1,d_v>=2:B_v=max_{X: v in X or N_J(v) not subset X}[f(X)+1[v in X]].

Then Delta_{va}=1+A-B_v, except for t_v=1,d_v=0 (G=P3), where Delta_{va}=2. In particular every core-side pendant-edge deletion is nondecreasing.

For a core edge uv, with subdivision a, put

    B_{uv}=max_X [f(X)-1[X meets {u,v}]].

Then

    Delta_{ua}=A-A_v+1[d_v=1],
    Delta_a=-1+A-B_{uv}.

The first formula reverses u,v if the other incidence is deleted. Every internal incidence deletion is nondecreasing, and deleting an internal subdivision either drops c by one (iff some original maximizing set avoids both endpoints) or preserves it.

Finally for a core vertex v, put F=N_J(v) and

    A_{F,-v}=max_{X excludes v, F subset X} f(X).

Then

    Delta_v=t_v+A-A_{F,-v}+|{u in F:d_u=1}| >= t_v.                 (1)

These formulas are componentwise, and use only the single original objective with elementary constrained maximizations/weight perturbations; no deletion-graph certificate optimization is required.

## 2. Proof

All original pendant subdivisions not affected by the deletion remain forced. Each corresponding original private leaf must be selected iff its core is selected. Each unmodified internal subdivision whose two endpoints are outside is forced by domination, while those with one inside and one outside are forbidden by certification. Optional selected internal subdivisions with both endpoints selected can only increase the count. We repeatedly use this counting lower bound, then construct the attaining set with none of the optional subdivisions selected. An unconstrained vertex u with d_u<=1 has strictly negative weight d_u-t_u-1, and removing it strictly increases f; it is therefore excluded from any constrained maximum unless required selected. The same observation holds for all unconstrained vertices below whose weights only decrease.

**Leaf-side deletion al.** The private leaf l is isolated, while v is forced by its new leaf a. For selected core set X containing v, the original lower count becomes m-1-f(X): one fewer pendant subdivision, one more isolate, one fewer private original leaf at v. Choose any maximizer subject to v in X, all surviving pendant subdivisions, precisely the required private original leaves, l, and all unmodified core-edge subdivisions whose endpoints are both outside X. Leave a outside. This certifies: v sees its d_v internal subdivisions and a outside (at least two), every other selected core has d_u>=2 and all internal subdivisions outside, and all domination requirements hold. Hence c(G-al)=m-1-A_v for d_v>=1. For d_v=0 the connected graph is a subdivided star, and v must also select its new leaf a since every other neighbor is forced selected. The earlier direct singleton formula gives Delta=t_v+1.

**Core-side deletion va.** It separates K2 of value two, and reduces t_v by one in the remaining graph. If t_v>=2 use the original objective with m reduced by one and w_v increased by one. If t_v=1,d_v=1, v becomes a private original leaf at its unique neighbor u in the underlying multigraph, rather than a core; remove v from J and increase t_u by one (the corresponding subdivided core edge becomes a pendant path). Thus m drops by one and w_u drops by two, giving the second formula. If t_v=1,d_v>=2, the remaining graph has a single unleafed core v and t'_v=0; all other t remain positive. No minimum certificate of this remaining connected graph has a shadowed selected core: v itself is residual (no leaf neighbors) and cannot be shadowed in a minimum by the prior shadow lemma (Dettlaff et al. 2020 Lemma 6.1(a)); alternatively removing a shadowed residual from the certificate directly preserves domination, followed by the standard half-shadow exchange. For other shadowed cores, simultaneously remove all shadowed selected cores and their selected private leaves, plus internal subdivisions from them to other selected cores, exactly as in the original optimization proof. The remaining selected cores only gain outside neighbors and the removed cores and leaves are dominated by their retained pendant subdivisions. Thus all selected cores are illuminated. No optional internal subdivision can occur in an optimum (remove it, as in the original proof). The canonical set for X is now a valid certificate precisely when v is selected or some core neighbor of v is omitted; this latter condition ensures domination of the unsupported omitted v by the selected subdivision of an edge to another omitted core. As before all other selected cores must have degree>=2, automatic in a constrained optimum: removing any low-degree unforced selected core improves the objective and cannot violate the condition (only v could be required selected, and d_v>=2). The value is therefore m-1-B_v before adding K2. In the singleton t_v=1,d_v=0 case the remaining core is an isolate, value one. This proves all cases. Nondecrease follows also directly: a certificate of the remaining graph extends to one of G by adding a alone if v is outside, and a,l if v is selected. Vertex deletions of a and l differ from the corresponding edge deletions only by loss of one isolated-vertex contribution, or replacement of a detached K2 by the isolate l.

**Core incidence deletion ua.** The retained endpoint v is now a support for the new leaf a. Every old pendant subdivision is forced and v is forced. The lower count is m-f(X) for X containing v, plus one if the new leaf must be selected. If d_v>=2, take a maximizer subject to v selected and choose the canonical set on the unchanged parts, leaving a outside; v has d_v outside neighbors (a and its d_v-1 other internal subdivisions). The other cores and all domination conditions hold. If d_v=1, a must be selected because all v's other neighbors are forced pendant subdivisions, and the same set adding a certifies. Thus the stated formula holds. Deleting the subdivision a itself is the original construction with one multiedge removed, changing m to m-1 and f(X) to f(X)-1[X meets {u,v}]; disconnected cores cause no difficulty since the optimization is additive. This proves both formulas.

**Core deletion v.** The t_v detached pendant pairs contribute 2t_v. Each former internal subdivision incident to v becomes a leaf at the other endpoint u, forcing all F=N_J(v) selected. For X excluding v and containing F, the remaining original pendant subdivisions, private leaves at selected cores, and subdivisions with both endpoints outside give the count

    m+t_v-d_v - f_{J-v}(X)

where the weights in f_{J-v} use the reduced core degrees. Because F is contained in X, f_{J-v}(X)=f(X)-d_v (all removed multiedges are counted once at their remaining endpoints). A forced u in F with d_u=1 must select its single new leaf, as its other neighbors are forced pendant subdivisions. No additional new leaves need be selected: choose X maximizing f under the constraint, use the canonical choices and select only those necessary new leaves. An unconstrained selected core has d_u>=2 by the negative-weight exclusion. Every forced u with d_u>=2 has exactly d_u outside neighbors, including all its newly created leaves and the unselected surviving incident subdivisions. Every forced u with d_u=1 is shadowed. All selected subdivisions, leaf choices, and domination conditions are valid. Add the necessary degree-one terms to the lower count to prove (1).

## 3. Complete stability classifications on minimal DD2

The complete connected subdivision-corona edge-nondecrease property is equivalent to

    A=0 with the empty set as unique maximizer,
    equivalently t_v>=d_v for every v.

Indeed if any maximizing set contains a vertex v with d_v>=1, the leaf-side edge at v has Delta=-1. A d_v=0 vertex has negative weight and cannot be selected in a maximizer. Therefore all-edge nondecrease forces the empty set to be the unique maximizer. Conversely if all weights negative, the endpoint formulas from the preceding proof show every edge nondecreasing. All-edge strict increase holds iff t_v>=d_v+1. No connected subdivision corona is unchanged-stable for every edge: nondecrease would force all t_v>=d_v, in which case every core-side pendant-edge increment is positive.

All-vertex nondecrease on a connected subdivision corona holds iff J has a single vertex. If every vertex deletion is nondecreasing, any v in a maximizing set would have d_v>=1 and its private original leaf deletion Delta=-2. Therefore the empty set is the unique maximizer. If J has an edge, its subdivision deletion then has Delta=-1, a contradiction. Conversely a subdivided star with t>=1 has all vertex increments nonnegative by the singleton formulas. No connected subdivision corona is unchanged-stable for every vertex, because every core vertex has increment at least t_v>=1 by (1).

By the prior connected minimal DD2 classification (Miotk, Topp and Zylinski, Discrete Optimization 35 (2020), 100553, Theorem 2.6), the only other connected minimal DD2 graphs are stars K1,t, t>=2 and C4. Stars have all edge deletions increasing, and all vertex deletions nondecreasing (center deletion increases, leaf deletion changes 1 to 2 for t=2 and preserves for t>=3). C4 has all edge deletions increasing and all vertex deletions decreasing (value 2 to 1). Consequently:
* no nonempty minimal DD2 graph is unchanged-stable for every edge, or for every vertex (componentwise).
* connected minimal DD2 graphs satisfying all-edge nondecrease are precisely stars, C4 and the subdivision coronas with t_v>=d_v. The prior strict classification replaces that threshold by t_v>=d_v+1.
* connected minimal DD2 graphs satisfying all-vertex nondecrease (the convention of Miotk 2025 Problem 5.8) are precisely stars and fully subdivided stars.

These are subclasses, not a claim to have resolved unrestricted constructive equality stability.

## 4. Independent computation

[General checker](../sims/general_corona_profiles_agent35.py) imports the earlier literal direct bit-mask solver. For all 625 connected labeled multigraph coronas in the earlier finite enumeration (core orders 1..4, multiplicities up to three, t_v=1..3, graph order<=17), it independently computes every deletion value and compares the formulas: 10,266 edge deletions, 9,911 vertex deletions, PASS. It also checks all four stability/criticality predicates stated in Section 3 on these examples. The mathematical derivation is general and does not rely on the finite check.

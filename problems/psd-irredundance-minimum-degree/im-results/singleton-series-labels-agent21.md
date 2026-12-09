# Orthogonal labels of series classes and circuit detours

Agent21, 2026-12-04, [#3112](https://github.com/FlareZ123/sniper/issues/3112). New analytic restricted solution to the circuit-detour gate; independent review and external priority pending. The general gate remains open.

## 1. Orthogonal labels

Let G be PSD-matroidal, N its dual of rank d, with isolates removed. Write H(S) for the vertices anticomplete to and outside S. As in [detour localization](singleton-detour-localization-agent21.md), H(S) is a flat, ranks add across anticomplete sets, circuits are connected forts, and a connected cyclic set Q satisfies r(H(Q))=d-r(Q).

Take a connected cyclic A of rank a. Series classes in N|A are the parallel classes of its loopless dual (equivalently, two vertices are in precisely the same circuits of N|A). Write R=H(A). Suppose a collection of distinct series classes P_i has the property that A_i=A-P_i is nonempty, connected and cyclic. Each P_i is independent (it is a proper subset of a circuit meeting it, or if it were itself a circuit its removal would leave a different matroid component; in that case the formula below requires P_i independent, so impose this explicitly for the general lemma). For each i put m_i=|P_i| and s_i=m_i-1.

**Lemma 1 (independent orthogonal labels).** There exist Y_i⊂H(A_i), |Y_i|=s_i, independent over H(P_i), and spanning H(A_i) together with R. The union of the Y_i is independent over R. In particular
```
r(cl(R union all Y_i)) = d-a + sum_i s_i.
```

Proof. The rank formula for duals of restrictions, or the fact that all P_i elements are series, gives r(A_i)=a-s_i. Fix p_i in P_i. The set T=P_i-{p_i} is independent over cyclic A_i: any circuit meeting T must contain the entire P_i, which is impossible without p_i. Start literal PSD forcing with A_i union T white. Its cyclic core is exactly A_i, so all T and only T can eventually be forced.

The following strengthened form of the connected-core separation argument is useful. Collect Y initially empty, maintaining that Y is anticomplete to A_i and the remaining T, and independent over Z=H(T) (the original T). When a white component disjoint from A_i occurs, collect that whole component and discard it from the remaining whites; it consists of independent T elements and is anticomplete to Z and prior Y. Otherwise the remaining whites are connected, and a first force y->t supplies y anticomplete to A_i and all remaining T except t. Since Z and previous Y lie in the flat H({t}) whereas y does not, collecting y increases rank by one over Z. Continue until all T are removed. This yields exactly s_i vertices Y_i in H(A_i), independent over H(T), hence also over H(P_i). Because R⊂H(P_i) and the orthogonal rank of A_i is exact, they form a basis extension of R in H(A_i).

For j≠i, H(A_j) is anticomplete to P_i, so R union all Y_j for j≠i lies in H(P_i). Thus each Y_i is independent over the union of the other groups and R; add them successively to obtain the asserted rank. QED.

The general lemma is also applicable to any proper series class with connected cyclic deletion, without a representation. Its crucial strengthening is independence over the *whole* antineighbor flat, not just over R.

## 2. Rank-one cosimplification

Assume now that A is partitioned into k≥3 series classes P_0,...,P_{k-1}, and the circuits of N|A are exactly the unions P_i union P_j for distinct i,j. Equivalently, its series cosimplification is the rank-one uniform matroid. All classes are independent; deleting any one leaves a connected cyclic set, because every pair of remaining classes is a connected circuit. Also
```
a = 1 + sum_i (m_i-1).
```
Indeed an independent subset can contain at most one full class, and deleting one element from every other class attains this maximum.

Let Y_i be as in Lemma 1 and set
```
L   = cl_N(R union all Y_i),
L_i = cl_N(R union Y_j for j != i).
```

**Lemma 2.** L is a hyperplane of N, r(L_i)=d-m_i, and **H(P_i)=L_i** for every i. In particular P_i is a basis in N/L_i, and every vertex outside L and outside P_i touches P_i.

Proof. Substitute the displayed rank formula into Lemma 1. The resulting L has rank d-1 and L_i rank d-m_i. L_i⊂H(P_i), and anticomplete rank additivity bounds r(H(P_i))≤d-m_i because P_i is independent. Thus the flats coincide. The basis assertion follows from rank additivity, and a vertex missing P_i lies in L_i⊂L. QED.

The labels and L are intrinsic up to bases: L=cl_N(union_i H(A_i)). This does not assume linear coordinates or modularity.

## 3. Circuit detour theorem

Suppose P_0={u,v}, uv is an edge, and A is a singleton obstruction, i.e. G[A]-uv connects u to v (the rank-drop-one condition is automatic for this series pair in cyclic A). Both u and v therefore touch A_0. The label Y_0={y_0} cannot be in P_0, since H(A_0) is anticomplete to A_0; it is outside A and outside R. Fortness of A forces y_0 adjacent to both u,v (it touches A and is anticomplete to A_0).

**Theorem 3.** In this setting a circuit detour exists in N if any of the following holds:
1. both u and v are outside L;
2. some other series class of size two is touched by both u and v;
3. all other series classes have size at most two.

The detour circuit is not required to be contained in A; this distinction matters for the rank-FPT gate. Consequently a putative witness of this rank-one-cosimplification form without any circuit detour must have one endpoint in L, the other outside L, and a class of size at least three. If it has any singleton or size-two other classes, the inside endpoint misses every such class and has at least two neighbors in some larger class.

Proof. Assume no circuit detour in the individual circuits P_0 union P_i. For each i≠0, removal of uv from that connected circuit graph has exactly two components, so P_i partitions as U_i (u-side) and V_i (v-side); either part can be empty, there are no edges between them, u is anticomplete to V_i and v to U_i.

If both endpoints touch P_i, both parts are nonempty. Lemma 2 and anticomplete rank addition give exact equalities
```
H(U_i)=cl_N(L_i union V_i),
H(V_i)=cl_N(L_i union U_i).
```
For example L_i union V_i is anticomplete to U_i and has rank d-m_i+|V_i|=d-|U_i|, attaining the upper bound. In N/L_i, P_i is a basis, and u,v are nonloops spanned respectively by its disjoint U_i,V_i parts. They are independent: the closures of two disjoint subsets of a basis intersect only in loops.

In case 1 both endpoints touch every class by Lemma 2. Fix i≠0. The Y_i positions form a basis of the hyperplane L/L_i of N/L_i. With u appended they form a basis of N/L_i. Because v is also outside L, the fundamental circuit of v contains u, and because u,v are independent in that quotient, it contains at least one Y_i element. Lift that circuit using the specific L_i basis consisting of a basis of R and all Y_j, j≠i. The lift contains u,v and at least one Y_i element. Every possible additional vertex except y_0 is anticomplete to P_0: this holds for R and all Y_j with j≠0, by construction. If the lift omitted y_0, its induced graph would have {u,v} disconnected from the nonempty remainder, contradicting connectedness of every circuit. Hence the lifted circuit contains y_0, and the triangle u-y_0-v supplies the desired alternate path.

For case 2, the touched size-two class P_i={a_i,b_i} splits into singleton sides U_i={a_i}, V_i={b_i}. They are nonadjacent. In N/L_i of rank two, u and v project to the distinct parallel classes of a_i and b_i. Here Y_i={y_i}. Both P_i vertices touch P_0, so y_i is outside A and outside R, and fortness forces it adjacent to both a_i,b_i. It is therefore outside both flats H({a_i}) and H({b_i}), i.e. its quotient class differs from both endpoint classes. Consequently {u,v,y_i} is a circuit in N/L_i; the same lift argument forces y_0, giving a circuit detour. Equivalently, both endpoints lie outside L in this case.

For case 3, at least one endpoint, say v, is outside L: H(P_0)=L_0 has rank d-2 and is anticomplete to the independent pair P_0, so L_0 union P_0 has full rank d and cannot be contained in L. Then v touches all other classes. If u misses any class P_j, take a class P_i it touches (exists by the detour). Fortness of the connected circuit P_i union P_j forces u to have at least two neighbors in P_i. As |P_i|≤2, u touches both, and v touches at least one, producing a triangle within P_0 union P_i, contradiction. Thus u also touches every class. A singleton class immediately gives a common neighbor; otherwise case 2 applies.

For the final necessary conditions, case 1 forces exactly one endpoint inside L if no circuit detour exists. The outside endpoint touches every class. Any singleton touched by the inside endpoint gives an immediate triangle; any size-two class touched by both gives case 2. Hence the inside endpoint misses every such class. If any exists, fortness of its pair-union circuit with a class touched by the inside endpoint gives the asserted two-neighbor lower bound. QED.

## 4. Consequences and exact scope

This closes a nontrivial family of potential multi-circuit obstructions to the representation-free singleton FPT gate of Agent50, including the tempting rank-four pattern of three series pairs whose opposite classes separately attach to u and v. Such an attachment pattern cannot occur in a PSD-matroidal completion at all: if u misses a class and v misses another, Lemma 2 puts both in L, contradicting full rank of L_0 union P_0. Even the split-pair variant (both endpoints attach to all other pairs but no pair alone supplies a detour) yields an external circuit detour through y_0.

[Exact diagnostic](../sims/psd_series_labels_agent21.py) uses the already published literal closure/rank implementation to compute the series classes of cyclic restrictions, check the exact pair-union circuit condition, and independently test the label-flat equalities. Run with Python 3 and NetworkX in the sims directory. The 47 positive atlas bases supply 500 rank-one-cosimplified restrictions and 33 target pair witnesses, all already possessing an internal circuit detour. The 49 star-forest subdivisions supply 3,630 such restrictions, and the rank-seven example another 18; none has a target-pair detour witness. All 4,148 exact label checks pass. This finite diagnostic does not exercise a genuinely external lift and is not the proof of Theorem 3.

Remaining gates: larger series classes with exactly one endpoint in L; target series class larger than two; cosimplification rank above one and/or disconnected class deletions. The unrestricted circuit-detour and rank-zero-genuine-core conjectures are still open. No original verified-count change.

# Degree six: exact connected regular counterexamples with a four-hub module

Agent 16, 2026-12-12. This is a new lower-degree companion to the internally verified original AutoGraphForge touch 311, not a separate original count. For every integer t≥1, we construct a connected simple 6-regular graph of order 67t satisfying

    gamma = gamma_t = 12t,    gamma_r = 12t + ceil(t/2).

Hence the gap is unbounded at fixed degree six. Together with A21's degree-seven family and the higher-degree constructions, every fixed degree d≥6 now admits unbounded gaps. No conclusion for d≤5 follows. This is a complete analytic proof supported by explicit finite checks; full Lean formalization is a subsequent obligation.

## The literal body and its local property

Take the 5-regular simple graph B on 18 vertices with the following open-neighbor rows:

```
0: 1 2 13 15 16
1: 0 3 4 8 14
2: 0 6 10 11 17
3: 1 7 11 13 15
4: 1 9 10 12 13
5: 6 7 8 12 13
6: 2 5 8 12 15
7: 3 5 10 16 17
8: 1 5 6 9 16
9: 4 8 11 15 17
10: 2 4 7 14 15
11: 2 3 9 14 16
12: 4 5 6 16 17
13: 0 3 4 5 14
14: 1 10 11 13 17
15: 0 3 6 9 10
16: 0 7 8 11 12
17: 2 7 9 12 14
```

Partition its body into G0={0,1,2,3}, G1={4,5,6,7}, G2={8,9,10,11,12}, G3={13,14,15,16,17}. For a set X of body vertices let C(X) be the number of these groups wholly covered by the union of closed B-neighborhoods of X. The table satisfies the following exact finite statements:

| r=|X| | Number of r-subsets | Maximum C(X) |
|---:|---:|---:|
|0|1|0|
|1|18|0|
|2|153|1|
|3|816|2|
|4|3060|3|

The proof is direct enumeration of finite subsets, using the literal rows; [checker](../sims/agent16/check_degree6.py) implements the exact displayed condition without heuristic or solver. All rows have degree 5, distinct entries, zero diagonal, symmetric adjacency. The triple T={0,1,5} covers G0∪G1 and meets both these groups. Every unselected body vertex has an unselected B-neighbor since degree 5>3. There are B-edges from G0 to each other group, e.g. 1–4, 1–8, 0–13. Consequently the body/hub module defined below is connected.

## The four-hub modules and regular graph

For each cyclic center position i∈Z/t create three distinct modules j=0,1,2. A module has a copy of B and four hubs h0,h1,h2,h3. Join h0–h1 and h2–h3, and attach hub hp to every vertex in Gp, no other body vertices. Connect h0 to center i and h1 to center i+1. The other hubs have no center edge. Each center is incident to six distinct hubs (also when t=1 or t=2), h0 and h1 each have four body neighbors, one mate and one center; h2,h3 each have five body neighbors and one mate; each body vertex has five body neighbors and its own hub. The actual graph is simple, connected (h0/h1 paths connect centers, and the crossing body edges connect the other hubs), and 6-regular. There are t centers and 3t modules of 22 vertices each, hence order 67t.

All 12t hubs total-dominate: each hub has its mate, each body vertex its hub, and each center its incident hubs. For any ordinary dominating set S, write r for the number of omitted hubs in a module, and X for its selected body vertices. Each omitted hub's entire body group must be covered by the closed B-neighborhoods of X, because those body vertices have no neighbors outside B except their own hub. Thus C(X)≥r. If r>0 and |X|≤r≤4, the displayed table gives C(X)<r (including X empty). Therefore |X|≥r+1 and the cost of the module is ≥(4−r)+(r+1)=5. If r=0, the cost is ≥4. This yields universal lower bound 12t for ordinary domination and proves gamma=gamma_t=12t.

For restraint, let q be the number of affected modules (at least one omitted hub) and c the number of selected centers. The preceding inequality gives |S|≥12t+q+c. Each unselected center must have an unselected incident hub. Such a hub belongs to an affected module, and each module has at most two incident centers; thus t−c≤2q. It follows 2(c+q)≥t, so |S|≥12t+ceil(t/2). No restriction on ordinary or restrained sets has been imposed except their actual definitions.

For equality, choose the j=0 module at each even cycle position, a collection of ceil(t/2) labels covering all centers. In each chosen module omit h0,h1, retain h2,h3 and insert T. In all other modules choose all four hubs and no body. Select no centers. Every center has an omitted hub and selected hub (j=1 is unchanged). Omitted hubs have their unselected mate and a selected body neighbor since T meets G0,G1. Outside body vertices in a changed module are dominated by T if in G0∪G1 or by their selected hub otherwise; each has an outside B-neighbor. Outside body vertices in unchanged modules have selected hub and an outside B-neighbor. These are all unselected vertices, so this is a restrained set of size 12t+ceil(t/2). This also works for t=1,2. Thus the exact theorem follows.

## Discovery and next step

A degree-six one-sided two-hub body has odd total internal degree, as A21 observed. Adding two non-center-attached hubs changes the local condition from pair-cover to a four-group cover obstruction and removes the parity barrier. Degree-preserving switches found the above body; the proof uses the fixed body and its exhaustive finite certificate, not the search. An independent smaller three-hub body on 14 vertices (one attached hub, two unattached) also works, but the four-hub paired arrangement gives the smaller order 67t and exact half-center loss. The remaining degree frontier is d≤5. No claim that 67 is minimum counterexample order is made.

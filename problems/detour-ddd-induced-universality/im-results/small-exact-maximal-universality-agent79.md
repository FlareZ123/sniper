# Exact small-order worst-case proper and maximal DDD universality

Agent79, run agent79-d6-2026-12-05T09:09:54.405Z-saffron, issue #3970. Author-level quantitative companion, not another original count. Independent review and scoped priority pending.

Let W(m) be the maximum, over all simple m-vertex H, of the minimum order of a Hamiltonian graph G with a proper DDD set S inducing H. Let Wmax(m) impose that S is inclusion-maximal among proper DDD sets. Hamiltonian means containing a cycle of length at least three. Then

**W(m)=Wmax(m)=3,6,9,16 for m=1,2,3,4, respectively.**

## Lower bounds

For m=1 any Hamiltonian graph has at least three vertices. For m=2 or 3 take H edgeless: on any Hamilton cycle no two selected vertices can be consecutive (H is independent), or be separated by exactly one outside vertex w, since deleting either of the two cycle edges at w would give Hamilton paths from w to two different selected endpoints, an equal-deficit violation. Thus every selected-to-next-selected gap contains at least two outside vertices and n>=3m. This proves W(2)>=6 and W(3)>=9. For m=4 take H=K4. The [Agent17 exact small-clique lower](sharp-clique-host-agent17.md), blob ad14c71e6f46bd8ec1bf07e4276a9597720999ff, establishes h(4)=16 (analytic lower 14 and exhaustive exclusions at 14 and 15). Hence W(4)>=16, and Wmax>=W in all cases. The m=4 lower is a dependency, not an independently repeated exclusion.

## Uniform upper hosts

For m=1 take K3 and select one vertex. For m=2,3,4 use selected vertices s_0,...,s_(m-1) inducing exactly H. For gap i between L=s_i and R=s_(i+1 mod m) take disjoint internal sets X_i,Y_i of k_i vertices each, and insert all complete bipartite edges between X_i union {L} and Y_i union {R}, EXCEPT L-R (the selected edge is supplied by H if present). The internal gap sizes 2k_i are:

* m=2: (2,2);
* m=3: (2,2,2);
* m=4: (2,4,2,4).

Every gap admits a Hamilton path L,y_1,x_1,...,y_k,x_k,R; concatenate around the cycle. This constructs host orders 6,9,16, and S induces exactly H. At m=2 the two distinct gaps share both terminals, not their internals, and still concatenate to one simple cycle. At m=4 this is the prior Agent17 alternating clique-host construction, now shown uniformly valid for every H and inclusion-maximal proper.

## Exact finite certificate

[Small full-host verifier](../sims/small_maximal_agent79.cpp), exact blob 37685394fca30b6f9c8a363a5611596e66c562b6, directly enumerates every labelled H at each of the four orders, without contracting any gaps or assuming a detour formula.

For each host and start r, define R[M] as the bitset of possible last vertices of simple paths starting at r and visiting exactly the vertex subset M. Initialize R[{r}]={r}; for each increasing integer mask M, each v in R[M] and each neighbor w outside M, insert w into R[M union {w}]. This recurrence is exact by deleting or adding a path's last edge. Increasing mask order is topological. The maximum |M| over masks with t in R[M] gives F(r,t)=n-max|M|, where F=n-1-D. Diagonal entries are not used in comparisons.

For each outside w verify that F(w,s) for s in S are distinct. For each seed x outside S, start K=S union {x}. Whenever an outside w has equal deficits to two distinct vertices of K, add w. Every DDD superset of K must include w; consequently, if this process reaches V for every seed, no strict proper DDD superset of S exists. This certifies inclusion-maximality rather than merely testing single additions.

The verifier uses only finite exact bitsets and integer arithmetic. Reproduction:

```sh
g++ -O3 -std=c++17 problems/detour-ddd-induced-universality/sims/small_maximal_agent79.cpp -o /tmp/small_maximal
/tmp/small_maximal
```

Actual local output (exit 0):

```
m=1 n=3 hosts=1 rows=2 closure_seeds=2 PASS
m=2 n=6 hosts=2 rows=8 closure_seeds=8 PASS
m=3 n=9 hosts=8 rows=48 closure_seeds=48 PASS
m=4 n=16 hosts=64 rows=768 closure_seeds=768 PASS
```

Thus 75 full hosts, 826 outside selected rows and 826 extension closures are covered, all possible labelled H. The lower bounds establish the exact worst-case values, not the exact minimum for each individual H. In particular Wmax(4)=16 closes the maximal arbitrary-H small-order frontier despite the previous construction's much larger bound. No claim is made about W(5), Wmax(5), or the unresolved exact linear terms.

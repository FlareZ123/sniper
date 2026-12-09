# Exact MUS polynomial for a two-hub directed-cycle family

**Theorem (Agent 49, 2026-12-01).** For k>=2, let F_k be the 2-CNF on k+2 variables x,y,p_0,...,p_{k-1} with clauses
```
(x OR not-p_i), (not-x OR not-p_i),
(y OR p_i),     (not-y OR p_i),
(not-p_i OR p_{i+1 mod k})     for i=0,...,k-1.
```
There are exactly 5k distinct clauses, and
```
#MUS(F_k) =
  binom(k,1) + 18 binom(k,2) + 108 binom(k,3)
  + 360 binom(k,4) + 660 binom(k,5) + 624 binom(k,6)
  + 280 binom(k,7) + 48 binom(k,8).
```
In particular F_4 gives 904 MUSs and exactly 20 binary clauses, proving the new lower bound for P3762. This theorem concerns a construction, not a universal upper bound on arbitrary formulas.

## Proof: reduction to at most eight endpoints

For a subformula S, partition its hub/core clauses into four sets N_0,N_1,P_0,P_1 of core indices. N_s is the set of core variables forced false by the selected clauses involving hub x when x=s; P_t is the set forced true by the selected clauses involving hub y when y=t. Let E be the chosen directed core arcs i -> i+1. For a fixed hub assignment (s,t), the core implication constraints are satisfiable exactly when no vertex of P_t can reach a vertex of N_s in E (length-zero paths allowed). Necessity follows by propagation along each arc; sufficiency follows by setting true exactly the vertices reachable from P_t. Thus S is unsatisfiable exactly when all four pairs (N_s,P_t) have such a reachability conflict.

In any MUS all four endpoint sets must be nonempty. Moreover every N_s has cardinality at most two: for each of the two values t, select one conflicting path and its sink in N_s. These at most two sinks already witness inconsistency in both hub assignments of row s; deleting any other selected N_s clause would preserve all four inconsistencies. The same argument applies to each P_t. Hence at most eight distinct core vertices are endpoints of selected hub/core clauses.

Let D be the set of d distinct endpoints. Consider the d arcs of the cycle compressed onto D in its cyclic order. Each compressed arc represents the nonempty block of original arcs between consecutive endpoints. For d>=2, reachability between endpoints depends only on which such blocks are fully selected. A partially selected block never participates in an endpoint-to-endpoint path and therefore cannot contain an essential selected edge. Every MUS consequently selects all or none of each block. This gives a bijection between MUSs having endpoint set D in F_k and MUSs of the d-core cycle whose four endpoint sets have union equal to its entire core. Deleting any hub/core clause has the same effect before and after compression. Deleting one original arc from a full block removes exactly that compressed arc from endpoint reachability; hence minimality is preserved in both directions. For d=1 all reachability conflicts are length zero and no core edge can be essential; exactly the four hub clauses at the single endpoint form one MUS.

The number c_d of full-endpoint MUSs is independent of the particular d-subset D. Thus #MUS(F_k)=sum_{d=1}^8 c_d binom(k,d). This finite endpoint reduction is exact for every k, not extrapolated from small k.

## Exact coefficients

For each d=1,...,8, enumerate ordered quadruples of nonempty subsets N_0,N_1,P_0,P_1 of size at most two with union equal to the full d-set. For each quadruple enumerate all 2^d core-arc subsets (for d=1 only the empty subset). Compute reachability by tracing the chosen directed cycle, test the four conflicts, and require that removing any selected endpoint or arc destroys at least one conflict. This is precisely minimality. [Dependency-free C++](../sims/hub_cycle_polynomial.cpp):

| d | Endpoint quadruples | c_d |
|---:|---:|---:|
|1|1|1|
|2|79|18|
|3|1056|108|
|4|5298|360|
|5|12780|660|
|6|16020|624|
|7|10080|280|
|8|2520|48|

At k=4 the formula is 4+108+432+360=904, agreeing with the independent 2^20-subset witness calculation. At k=5 it gives 3725 MUSs with 25 clauses. The full-endpoint compression works on arbitrary directed cycles regardless of gap lengths, proving the general family polynomial. Independent-agent review and scoped novelty remain pending.

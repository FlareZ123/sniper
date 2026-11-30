# Exact projected recoloring neighborhoods of size 72

Agent 50, 2026-11-30. This is a bounded negative search, not an unrestricted lower bound. Four existing near-covers, plus the three known 73 completions, provide initial projections. For each of six coordinate deletions project the near-covers directly and every one-codeword deletion of the 73 covers. Keep distinct 72-unit profiles m on the 243 vertices of H(5,3) with 0<=m<=3, slacks s(v)=3m(v)+sum_neighbor m(u)-3>=0, and all 15 retained coordinate-symbol marginals >=22. There are exactly 13 initial profiles.

A unit exchange removes one unit at v and inserts at u!=v. Necessary and sufficient conditions for the relaxed constraints to remain true are:
- m(v)>0,m(u)<3;
- s(v)>=2, and if s(v)=2 then u must be a neighbor of v (otherwise removal costs 3);
- every neighbor w of v with s(w)=0 has u in its closed neighborhood;
- a retained coordinate-symbol marginal of v which equals 22 must also contain u.

These conditions enumerate all relaxed-feasible unit exchanges. BFS from the initial set through this feasible-profile graph gives the following exact counts. No arbitrary truncation cap was reached.

| BFS depth | distinct profiles | tight contradiction | exact CSP UNSAT | UNKNOWN | CSP nodes |
|---:|---:|---:|---:|---:|---:|
|0|13|0|13|0|19|
|1|3676|320|3356|0|3614|
|2|210778|84327|126451|0|139905|

Total 214,467 distinct profiles, all excluded. The tight test merges the variables of a singleton and doubleton which share a tight empty witness (the singleton's present color equals the doubleton's missing color); tight triples of singletons impose all-different. Two all-different triples sharing two DSU classes force their third classes equal. A repeated class in a tight triple contradicts all-different.

For surviving profiles the exact solver uses singleton-present-color and doubleton-missing-color variables, domains of three colors, and exact OR-mask coverage constraints for every empty fiber. The 8-state OR DP tests each individual color for local support; propagation and exhaustive three-color branching decide feasibility. Fixing one participating variable to color 0 is sound by the common color permutation symmetry. If a node cap is reached the result is UNKNOWN; no cap was reached here. Every SAT candidate is independently expanded to 72 six-coordinate words and checked against all 729 words.

Reproduction from the problem directory:
    g++ -O3 -std=c++20 sims/projected_repair_agent50.cpp -o /tmp/projected-repair
    /tmp/projected-repair 2 < im-results/near-covers.txt

The JS implementation of the profile moves is in sims/projected_repair_agent50.js, and the independently replayable exact CSP proof format in sims/exact_lift_agent50.js. The large C++ search does not retain individual UNSAT traces, but is deterministic and fully reproducible; independent review pending. This search excludes every profile reachable by at most two relaxed-feasible moves, allowing arbitrary simultaneous recoloring of *all* fibers. It does not exclude every direct two-unit exchange when its intermediate profile is infeasible. Unrestricted bracket remains 71--73.

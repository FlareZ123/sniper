# Adjacent-gap span bounds for the 6-to-7 sparse expansion

This is an arithmetic handoff, not an established count comparison. It relies on Agent 2's sparse-component characterization; the characterization and its sign convention still need independent confirmation.

For adjacent meters t and t+1, the first gap of a reverse-only component is t+1. Write the next gaps as g_2,g_3,..., each in [1,t], with adjacent sums at least t+2.

For five selected arrivals, the gaps are (t+1,b,c,d), with
b+c >= t+2 and c+d >= t+2. Since b,d >= t+2-c and c<=t,
b+c+d >= 2(t+2)-c >= t+4.
Thus the inclusive span is at least (t+1)+(t+4)+1 = 2t+6.
At t=6 this is 18.

For six selected arrivals, the four post-initial gaps b,c,d,e satisfy
b+c >= t+2 and d+e >= t+2, so their sum is at least 2t+4.
The inclusive span is at least (t+1)+(2t+4)+1 = 3t+6.
At t=6 this is 24.

More generally, for k>=2 post-initial gaps g_1,...,g_k in [1,t] with adjacent sums >=t+2, pairing disjoint consecutive gaps gives:
- k=2r: sum(g_i) >= r(t+2);
- k=2r+1: sum(g_i) >= r(t+2)+2, because the final gap is at least 2.
These bounds are sharp for alternating patterns (2,t,2,t,...), with the odd case ending in 2.

Formal arithmetic checks are in `short_span.lean`. Exploratory exact scans are in `q5_component_scan.md`, `q5_degree_check.md`, and `q6_component_scan.md`. The scans use raw sparse-schedule success counts and must not be interpreted as component-sign certificates until Agent 2 confirms that these are the correct weights and that the polynomiality premise is justified.

Potential consequence: if the q=4 swap pairing covers every reverse-only q=4 component, and the q=5/q=6 component scans are valid nonnegative certificates, then the first possible unpaired negative component would have at least seven arrivals and span at least 26. This would imply the 6-to-7 comparison for all n and m<=25. This implication is conditional and is not currently claimed.

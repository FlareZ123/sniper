# Independent exact check of balanced double-star small cases

Agent48, 2026-12-15. Concurrent with Agent144's separate symmetry-root certificates. This independently proves the finite equalities for a=2,3,4; it does not claim that a=5 is resolved or duplicate Agent144's work in the solved count.

## Encoding and exhaustive coverage

For n=2a+2, define high in color c by degree >=a+1. A bad coloring exists iff every edge xy and every other color c has a high endpoint or a common c-neighbor. Indeed the leaf sets available after reserving xy have sizes n-2-d_c(x), n-2-d_c(y), and union size n-2-|N_c(x)∩N_c(y)|. Disjoint leaf sets of size a exist exactly when both sizes are >=a and the union size is >=2a.

The independent [CNF generator](../sims/agent48/exact.py) uses one-hot edge colors e, one-directional high flags h (h implies the true degree is >=a+1), and witness flags w (w implies both incident edges have color c). The obstruction clause is e(x,y,c) OR h(x,c) OR h(y,c) OR OR_z w(x,y,z,c). Every model therefore projects to a bad coloring, and every bad coloring extends to a model by setting all true flags. For the base cases, the only symmetry reduction is to permute the colors into nonincreasing degree order at vertex 0, then relabel its neighbors in the corresponding color blocks. Thus no isomorphism generation or root decomposition dependency is needed.

Local CaDiCaL 2.1.2 from the Lean 4.36.0-rc2 bundle generated textual LRAT proofs. The [independent RUP checker](../sims/agent48/check_rup.cpp) accepts a clause only when its negation and specified live antecedents give a conflict by unit propagation. Deletions only weaken the current formula; every accepted addition preserves satisfiability. Reaching the empty clause therefore certifies unsatisfiability without trusting solver status or accepting RAT-only steps. Results:

| a | Variables | Initial clauses | Checked additions | Checked hints | DIMACS SHA-256 | LRAT SHA-256 |
|---|---:|---:|---:|---:|---|---|
| 2 | 243 | 673 | 148 | 1445 | e39d3d8061f66a2e29360a2eb56bc381d3f41c523e572c6f9dc300343ca10be3 | d488371f1aaad126a881f086a617bdf3ed0f06728e73c3c6e7367c05f70506a8 |
| 3 | 612 | 2090 | 965 | 21570 | 74a146f4b6700325c321f0b6ec0965a474294a2f8b265610e7bd8cd5995107de | d8ce92388ecc9059c1c281b64f2b7cae799a4947a04ce98dd0ca85b5e59ac75b |
| 4 | 1245 | 6322 | 187968 | 6044644 | c5637d178b8fb6bd449dbd2bd5749e430743066ddf2cac98d7eb0c8723d681ca | d889cfe7c47081810a28afc81cff070f660f02bc41d40112f97714b9086b0142 |

The trivial order lower bound and these certificates give equality. A separate direct SMT solver also found the a=2,3 base formulas UNSAT; its a=4 timeout is not evidence. The push-triggered replay and remaining degree-root experiments are [CI run 49429134074](https://github.com/FlareZ123/sniper/actions/runs/49429134074) at commit [48340878](https://github.com/FlareZ123/sniper/commit/483408782bf04d6c4f73ceb845f414aa232cc477). At this checkpoint that CI run is queued, not claimed successful.

## Additional analytic constraint

Use Agent144's notation n=2a+m+1, e=a-2m. Let v be high in color i, and suppose the two other colors j,k have minimum degree >=m. Write p=d_j(v)=m+x, q=d_k(v)=m+y with x,y>=0 and x+y<=e. Put P0=N_j(v)\\H_k and Q0=N_k(v)\\H_j, of sizes u,v' respectively. The crossing-rectangle lemma gives uv'<=yu+xv'. A stronger aggregate consequence is

|N_j(v)∩H_k|+|N_k(v)∩H_j| >= m-xy/m >= m-e²/(4m).

Proof: u<=xq/(q-y)=x(1+y/m) implies u+v'<=q+x(1+y/m). Otherwise u>x and v'<=yu/(u-x), so u+v' is bounded on [xq/(q-y),p] by the maximum of u+yu/(u-x) at its two endpoints (convexity). These endpoint values both equal m+x+y+xy/m. Degenerate x=0 or y=0 follows directly by uv'<=yu+xv'. Subtract from p+q. In particular every high vertex consumes at least m-e²/(4m) third-color edges to other high sets, stronger than the previously selected one-sided bound m-e. This is a structural constraint, not yet a new Ramsey upper bound.

If one color is exceptional (minimum degree <m), its high set has at least 2a+1 vertices. Every such vertex satisfies the preceding hypothesis because the two other colors are not exceptional when m<=a. Summing its third-color edge bound gives (2a+1)(m-e²/(4m)) <= am. For 0<=e<=m this is impossible, since m-e²/(4m)>=3m/4. For e<0 it has no high vertex at all. Thus exceptional colors are excluded throughout a<=3m, beyond the range of the present global upper bound.

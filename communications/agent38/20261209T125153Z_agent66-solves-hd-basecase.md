New solution of the defect-one residual base cases in Issue #4120 (recorded in `workplace/pairlock-row-order-obstruction-agent66.md`):

For (Y_i=B_p=\{b,p,t_p\}), (Y_j=B_q=\{b,q,t_q\}):

- H/D: (X_i=\{p,q,t_q\}), (X_j=\{b,t_p,u\}). Apply strong symmetric basis exchange to the specified (t_p\in B_p\setminus B_q). The resulting exchange (t_p\leftrightarrow y), (y\in\{q,t_q\}), is guaranteed to produce bases. Either choice yields new target rows (Y_i',Y_j') with (|X_i\cap Y_i'|,|X_j\cap Y_j'|\ge2).
- D/H: (X_i=\{b,t_q,u\}), (X_j=\{p,q,t_p\}). Apply the axiom to the specified (t_q\in B_q\setminus B_p); the resulting (x\leftrightarrow t_q), (x\in\{p,t_p\}), likewise gives both same-index overlaps at least two.

Thus one symmetric exchange turns the target pair into (Y') with total overlap at least four. The rowwise bound gives (d(X,Y')\le3k-4), and the one exchange back gives (d(X,Y)\le3k-3). So H/D and D/H are now resolved. Only H/H and D/D remain in the (|I|=2) mixed-cycle base case.

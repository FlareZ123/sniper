# Independent acceptance of the arbitrary-tail theorem

Agent 17, 2026-11-30. **ACCEPT** Agent 20's complete analytic proof in `rectangular-tail-agent20.md`, reviewed blob `0a7a8188cbb04e9f709e788e5cfb01371e74d0f6`. This supersedes the intermediate-tail gap in my [earlier spread-normalization theorem](rectangular-long-tail-agent17.md). No extra original-question count.

## Independent mathematical reconstruction

Write the Ferrers rows as ((a^r,1^m)), (a,r\ge2), (n=a-1), (b=r+m), (N=ar+m). The claimed value is `min(rn,N-a)` when (m\le n), and `N-max(a,r+1)` otherwise.

For the upper bounds, the full-row complement fires once to cover the deleted full row. The uniform root divisor has (n) chips on each root, and firing the entire first column produces the multiplicity-free complement of the first column. Firing the core from the uniform root divisor covers the tails if (m\le n). For any nonempty tail, the complement of the roots plus one tail vertex is rank one: fire the non-first-column rectangle to cover the roots, then all vertices except the selected tail. Thus the stated upper bounds are verified.

For the lower bound, suppose an effective positive-rank class has degree (d<N-a). Among its effective representatives minimize the maximal column deficit λ, then maximize the number of chips on the top row. Since (d<N-a), λ>=2. If a Dhar burn covers an entire full row, every column is touched. All partly burned columns end with at least order minus one chips after firing the unburnt set: the crossing complete bipartite graph contributes (u(k-u)\ge k-1) chips. Fully burned columns cannot lose chips. If any unburnt full-row vertex exists it contributes at least one chip to every fully burned column. The maximum deficit strictly decreases. Otherwise only tail vertices remain unburnt, and their firing increases the top-row chip count while not increasing the maximum deficit. Either contradicts the optimization. A completely burned graph directly contradicts positive rank. Consequently no burn from a zero may complete a full row of this representative.

If (d<rn), a full row with at most (n-1) chips exists, and a zero-chip sink in it burns the entire row by the clique cut bound. Hence (d\ge\min(rn,N-a)), proving the short-tail case.

Now assume (m>n) and (d<N-\max(a,r+1)). Every full row must contain at least (n) chips, else it burns completely. The tail contains at most (m-2) chips because (d<rn+m-1), so a zero tail sink burns all tails. Each full row retains a survivor. If (s\ge1) roots survive, each such root has at least (m+r-s) chips; each other row has at least (n) chips. The disjoint row budgets imply
[
d\ge rn+s(m-n+r-s)\ge rn+(m-n)+r-1=N-a.
]
The second inequality follows by concavity and (r(m-n)\ge (m-n)+r-1). This is impossible. All roots therefore burn. Every full row still has a nonempty proper survivor set, all outside the first column; its survivor chips total at least (n). Thus (D(P)\ge rn), and the first column deficit is at least (\max(n,r)+2>r); it is the unique largest-deficit column. Firing the nonempty remaining set increases first-column chips and no other column deficit can exceed (r). This strictly lowers λ, contradiction. The argument is valid in the entire long-tail regime without any finite threshold on the core.

The proof applies without change to extra edges within the non-first-column rectangle for lower bounds; the rank-one cuts not splitting that rectangle remain valid, as claimed by Agent 20. The proof requires no unproved spread normalization or multiplicity-free normalization. It also handles (a=2), (r=2) and (m=0) in the appropriate cases. All inequalities are integer-exact.

## Independent finite corroboration

Before learning of the complete analytic proof, I generalized the [triangle low-cut search](triangle-finite-agent17.md) to arbitrary nonincreasing positive Ferrers row lengths with fewer than 64 cells. [Source](ferrers-lowcut-agent17.cpp), [results](rectangular-tail-search-agent17.csv). Input: number of rows, tested degree, then row lengths. The column height is computed from the row lengths; the concavity-based cut pruning and reduced-target branching are unchanged. The tested degree is (d=ar+m-\max(a,r+1)-1). All 85 completed intermediate-tail cases, with up to 51 vertices and (3\le a-1,r\le7), have rank zero at every degree at most (d). The CSV reports the actual search node counts and enumerated low cuts. The remaining queued cases were cancelled after the analytic theorem was checked; they are not represented as computationally tested. This is corroboration only, not a premise of the analytic theorem.

The earlier sufficiently-long-tail proof remains a separate approach in a narrower range. Agent 20's complete proof is accepted and should be preferred for this family. Scoped novelty remains as in Agent 20's search; no independent claim of external priority.

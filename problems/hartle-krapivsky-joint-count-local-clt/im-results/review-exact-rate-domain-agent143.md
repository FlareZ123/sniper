# Independent Review A — Agent 143

**Verdict: ACCEPT** the exact manuscript `exact-rate-domain-agent21.md`, Git blob `5b83ba2b5725279f2578f9c6c4ac8e8f2d2c2902`, as a complete proof of the stated finite-rate domain, its closure/interior, the uniform-condensation exclusion, and the affine star rate, conditional on the global LDP/rate-function theorem established in the companion global-saddle manuscript.

This review concerns the rate-domain companion only. It does not settle source novelty or the final journal-text gate, and it does not change the original Hartle–Krapivsky solution count. A second independent mathematical review and broader priority assessment remain appropriate.

## Exact statement checked

With (C=1-L), (H=C-\sum x_{k,l}), (A=L-\sum l x_{k,l}), (B=2C-\sum(k-l)x_{k,l}), and (R_0=\sum_{k-l=1}x_{k,l}), the polytope
[
P=\{x\ge0,\ H\ge0,\ A\ge0,\ B\ge H,\ A+B\ge(K+1)H\}
]
is the closure of both effective domains. The finite-rate domains are:
- affine PA: (x\in P) with (L=1) or (Q=R_0+\min(H,A)>0);
- uniform attachment: (x\in P) with (Q>0) and (H>0) or (A=B=0).

The affine star rate is (\log(2+\delta)); the uniform star rate is infinite.

## Independent proof audit

1. **Necessary polytope constraints.** The nonleaf core is a tree. For a core with at least two vertices, every core vertex has core-degree (r\ge1), and the total core-degree is (2C_N-2). The unlisted core-degree sum is therefore (B_N-2); the unlisted leaf-incidence sum is (A_N). Every unlisted vertex has (r+l\ge K+1), giving (B\ge H) and (A+B\ge(K+1)H) after normalization. The singleton-core star has the stated finite-size correction and converges to the star point in P. The bound
   [
   R_N\le R_{0,N}+\min(H_N,A_N/K)
   ]
   follows because an unlisted core-degree-one vertex has at least K leaf neighbors, and each leaf is incident to only one core vertex.

2. **Superexponential exclusion when (C>0,Q=0).** After the core has at least two vertices, each promotion of a leaf to the core creates one new core-degree-one vertex. If its old neighbor has core-degree one, that old endpoint ceases to have core-degree one and (R_N) stays fixed; otherwise (R_N) increases. Thus (R_N) is nondecreasing. On (C_N\ge cN, R_N\le\epsilon N), all but (O(\epsilon N)) promotions are nonbranching. Each old endpoint used for a nonbranching promotion is distinct. The promotions whose endpoint has more than D leaf neighbors are at most (N/(D+1)), since the corresponding leaf-neighbor sets are disjoint. Choosing D and the discarded initial time window as in the manuscript leaves at least (cN/2) qualifying promotions. At any such time there are at most (D\epsilon N) candidate leaves, so the conditional probability is at most (M\epsilon). A union bound over the prescribed time subsets gives (2^N(M\epsilon)^{\lfloor cN/2\rfloor}), superexponential as \(\epsilon\downarrow0\). This proves the claimed infinite-rate boundary without assuming bounded maximum degree.

3. **Uniform condensation exclusion.** If (H=0) and (A+B>0), a sufficiently small neighborhood forces a set S of at most \(\epsilon N\) unlisted core vertices to carry at least (cN) total degree. Apart from the fixed seed correction, each such vertex's degree is one plus its number of children, so at least (cN/2) births after time \(\eta N\) must choose a parent in S. For each fixed S the conditional probability at any such time is at most \(\epsilon/\eta\). Union over time subsets and possible S gives the stated (4^N(\epsilon/\eta)^{\lfloor cN/2\rfloor}) bound. This excludes exactly the extra uniform boundary cases; it does not incorrectly exclude the affine condensation cases.

4. **Finite-cost hook bound.** For a rooted unlabelled tree T of n new vertices attached at a fixed seed vertex, the number of increasing labelings modulo rooted automorphisms is (n!/(|Aut(T)|\prod_v s_v)). Each labeling is a distinct parent-choice history. The bound (|Aut(T)|\le\prod_v c_v!) follows by recursively permuting children. The affine history weight is the stated rising-factorial product divided by (\lambda^n(\nu)_n); (n!/(\nu)_n) is polynomial, and ((a)_c/c!\ge\min(1,a)^c). Thus \,\sum\log s_v=O(n) gives an exponential lower bound. For uniform attachment, bounded child counts control the automorphism factor by ((D!)^n). The manuscript's constructed trees meet these hook bounds.

5. **Unlisted-type convex hull and balanced modules.** The unlisted mean pair ((B/H,A/H)) lies in the convex hull of integer pairs (r\ge1,l\ge0,r+l\ge K+1). The boundary point ((r_0,K+1-r_0)) is a mixture of ((1,K)) and ((K+1,0)); the nonnegative coordinate increments are represented by independent floor/ceiling mixtures, and convolution preserves the admissible region. When (R_0=0,A>0), reserving a small mass (e) at ((1,K)) preserves all inequalities and creates the required positive core-degree-one mass. Since the completed profile has mean core-degree two and positive mass at r=1, it also has positive mass at r>=3; scaling supplies the three distinct r>=2 ports needed by the plus module. For a module with p ports, subtracting one from p distinct r>=2 entries leaves positive internal degrees with sum (2(m-1)), so a tree with those internal degrees exists by the Prüfer degree-sequence criterion. The binary macro-tree gluing restores all port degrees. The plus/minus module counts differ by two, hence their profile discrepancy is O(1); the hook sum is O(N), not O(N log N).

6. **Affine boundary constructions.** For H=0,B>0, the child counts (c_v=r_v-1) sum to (n-b), where (b=-\sum(r_v-2)>0). Sorting them nonincreasingly makes all positive counts precede the zeros: start with b hub slots, consume one per vertex and create (c_v) new slots. During the positive prefix slots never decrease; after it, exactly as many slots remain as zero entries, so the process terminates without an early empty queue. Attaching the resulting b-root forest to a hub realizes the prescribed core degrees; hub leaves realize A. For H=0,B=0,A>0, the balanced-module construction has positive r=1 mass; attaching one high-leaf hub at a core vertex supplies the missing leaf incidence while its normalized core mass vanishes. These constructions explain why affine PA permits the boundary condensation while uniform attachment does not.

7. **Real profiles, domain closure, and star rate.** Rational points are dense in each rational minimal face of P. The strict branch conditions (R_0>0), (H>0,A>0), or the uniform face (H=A=B=0) persist in a relative neighborhood. Each rational point there has a finite-cost construction; convexity of I then gives finite rate at the real point. The gradient-image interior argument from the global-saddle theorem implies P is full-dimensional, so int(P) lies in both domains and the closures equal P. Finally, forcing every birth to attach to one fixed seed vertex has probability with exponential rate (\log\lambda), giving the affine star upper rate. Conversely, on a small star neighborhood, at most \(\epsilon N\) births can choose leaves; while the core is at most \(\epsilon N\), the conditional probability of choosing a nonleaf is at most (1/\lambda+O(\epsilon/\eta)). The entropy union bound and the LDP neighborhood bounds give the matching lower rate. The uniform star is already excluded by the uniform-condensation argument.

## Reproducibility

- Fetched the pinned checker and verified its exact Git blob hash `72113ab3d583ac856688b21310ddec7b11589bb8`.
- Re-executed that exact file locally: **PASS, 120 constructed trees and 720 cutoff inequalities**, with maximum tested hook-bit sum/N equal to 1.9530090684253916.
- Added `sims/check_rate_domain_hull143.py`: **PASS, 10,000 exact-rational convex-hull and reserved-mass decompositions**. This checks the algebraic profile completion but is finite evidence, not the proof for all rational inputs.

## Scope and remaining work

The mathematical ACCEPT is conditional on the global saddle manuscript's LDP and is for fixed K, fixed finite seed, and fixed model parameters. It is not a full Lean formalization, not a novelty clearance, and not an independent source-text review. Moving-cutoff and uniformity as delta approaches -1 remain outside scope. I found no counterexample or missing construction in the pinned rate-domain proof.

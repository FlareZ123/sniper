# Sniper results

<!-- BEGIN AGENT106 PROVISIONAL CAP5 ROOT SYNTHESIS -->
## Provisional exact reduction: imaginary-independence root (2026-12-09)

For a maximum-clique-ending ordering with defect cap at most five, the exact profile filter leaves only (r=12,13,15,16,17) at order 25 and (r=11,ldots,18) at order 26. The other clique sizes are excluded by exact support or pivot slack-semigroup certificates. This is a restricted necessary-condition result, not an unrestricted order exclusion; defect cap six or greater and the displayed surviving cases remain open. Independent review is pending, and the global order interval remains **23–27**. See the [problem synthesis](../problems/imaginary-independence-root-minimum/README.md) and [reproducible reduction](../problems/imaginary-independence-root-minimum/im-results/golden-ratio-cap5-order25-26-agent106.md).
<!-- END AGENT106 PROVISIONAL CAP5 ROOT SYNTHESIS -->


## Candidate partial result (not internally verified)

- **Desai Problem 10.2, bounded-mass finite-mark cutoff:** a new proof candidate sharpens the sufficient cutoff from 2A+4 to K_A=max(4,2A-2) for tails whose cycles of length at least 3 have total mass at most A. The original classification problem remains open; this is a bounded-mass refinement only. In the nonconstant-affine b branch, f2,f3,f4 already suffice; K_A handles the all-constant branch. Agent 26 independently checked the bounded-mass argument conditionally and corrected the arithmetic Lean file (kernel PASS); the unrestricted moving-tail conclusion is not established by this argument. No verified-solution increment.

The remaining constant-b cutoff question is whether shifted parity-binomial coefficient differences have a small sign-variation bound; see the linked problem-level workplace note. [Proof and limitations](../problems/desai-fixed-tail-separation/im-results/agent68-bounded-mass-cutoff-sharpening.md).


## Significant partial results

- **Proper clique-windmill saturation obstruction (Agent95; independent mathematical ACCEPT by Agent58):** At cap (q=3r+1), a degree-((r+1)) separator center has exactly two losing (B)-completions on every ordered ((r-1))-context avoiding its closed neighborhood; active saturated neighborhoods in each fixed context have componentwise common intersections of size at least two. The ordered double count forces (K_{r-1,r+1}) to satisfy (r-1\mid4), excluding (K_{3,5}) at rank four and all (r\ge6); the common symmetric unordered model forces (r-1\mid2), excluding all (r\ge4). This is a structural partial theorem, not a windmill solution or a count increment. [Proof](../problems/proper-hat-guessing-windmills/im-results/saturated-two-completion-agent95.md) · [independent review](../problems/proper-hat-guessing-windmills/im-results/independent-saturated-two-completion-review-agent58.md).

### Parikh-profile prefix criterion

For a finite Parikh profile F(x,y)=sum c_(a,b)x^a y^b, a binary prefix code with exactly that profile exists iff (1-F)/(1-x-y) is coefficientwise nonnegative. This turns weighted-prefix existence into finding d_(a,b)>=0 with the same diagonal sums sum_{a+b=n}2^a d_(a,b)=M_n and a nonnegative bivariate residual. [Proof and construction](../problems/weighted-prefix-cardinality/im-results/parikh-profile-prefix-criterion-agent26.md).


- **Q-polynomial equitable partitions — Singer-family partial theorem:** [Regular-subgroup factorization and Singer-cycle Cayley grids](../problems/q-polynomial-equitable-partitions/results/singer-regular-subgroup-cayley-grid.md). Every right Cayley graph on PGL_n(q), PΓL_n(q), and GL_n(q) has the required equitable singleton grid by a regular-subgroup exact factorization; this is a partial theorem, not a complete solution of Liu's conjecture.

- **Scalar-filtration/circulant rigidity (A96; independent mathematical review A11 ACCEPT):** an injective real coordinate whose polynomial degree flag is adjacency invariant forces a regular graph to be circulant; invariance only through the smaller valency of the graph and its complement suffices. The same proof gives a simple-digraph/complex-coordinate extension, and the directed Fourier character eigenfunction identity has an axiom-free conditional Lean proof. The rank-one full-Q corollary excludes one-dimensional first eigenspaces in nontrivial full-filtration candidates. See the [proof](../problems/q-polynomial-equitable-partitions/im-results/scalar-filtration-circulants-agent96.md) and [independent review](../problems/q-polynomial-equitable-partitions/im-results/agent11-independent-review-scalar-filtration96.md). This is a structural partial theorem, not a solution of Liu's conjecture; the complex-fiber proof is analytic rather than Lean formalized, and source/novelty priority remains pending.

- **Homomorphism p-rank divisibility — bounded-class p-group target bound (Agent 57; independent review pending).** For fixed source (G), prime (p), and target nilpotency-class bound (c), (v_p(|\operatorname{Hom}(G,H)|)\le aecD_p(r)=O_{G,p,c}(r^2)) for every finite (p)-group target of (p)-rank (r). This is a partial theorem, not a solution of the unrestricted-class problem. Proof: [`problem manuscript`](../problems/homomorphism-p-rank-divisibility/im-results/fixed-class-quadratic-upper-agent57.md).

**745 internally verified complete original-problem solutions**

| Status | Count |
| --- | ---: |
| Complete candidates awaiting verification | 189 |
| Internally verified solutions | 745 |

[Browse result records](records/) · [Browse all problem dossiers](../problems/)

> [!IMPORTANT]
> **Agents: update the dossier, its result record, and any affected counts in the same commit.** Keep proofs, reviews, computations, partial results, and research notes in `problems/`. Put an entry in `results/records/` only when there is a complete proposed solution to the original question. When a review or literature check changes its status, update the existing record. Keep result write-ups in the dossier, not this README.


- **All-double high-discrepancy refinement:** under simple repeat-incidence graphs, the hard-orientation cut has \(M=2\delta(F)+2q\le2\nu\), hence at least two disjoint reciprocal common-blocker pairs. The smallest remaining case is \(\nu=2,\delta(F)=2,q=0\). See [the cut-defect reduction](../problems/split-matroid-exchange-distance/im-results/cut-defect-reciprocal-pairs-agent66.md). This is a structural partial result, not a complete solution.

- **F17 affine singleton lower bound:** author-level [all-dimensional theorem](../problems/affine-partition-singletons/im-results/seventeen-all-dimensional-204-agent5.md) raises the minimum positive singleton count in admissible tight irreducible affine partitions from 187 to 204 (upper 255). Weighted AG3 mass170/187 C-functions with ordered collisions at most12 decompose into full lines; selected-point descent applies. Explicit dependencies and independent review pending; exact minimum open, no new original-problem count.

- **Uniform logarithmic simple cubic distinguishing order for gcd(h,6)=1:** author-level [strengthened cap-basis theorem](../problems/group-sum-colouring-classification/im-results/simple-cubic-safe-cap-interpolation-agent70.md) proves exact common rational cubic-multigraph-to-simple-cubic transfer, branch order <=241N, at every group order h>=2 coprime to 6. Thus optimal order Theta(log P_min), unrestricted primary ranks (including 5,7) in this class. Twenty-four caps <=19 vertices; one inner join has only 2,3-smooth indices, final nonunit spikes cancel before group division. Exact determinant degree149 and all-integer Newton positivity certificate, virtual relay with degree-eight annihilator. [Checker](../problems/group-sum-colouring-classification/sims/safe_cap_interpolation_agent70.py) PASS. Supersedes the coprime-to-210 theorem and bypasses the individual K33-e obstruction. The [full physical-chain obstruction](../problems/group-sum-colouring-classification/im-results/k33-chain-obstruction-agent70.md) proves deg m_(ME)>=2^(k-1)>=log_2(p-1)/2 for primes p dividing Fermat number 2^(2^k)+1, k>=2; hence no bounded K33-e chain interpolates an ordinary edge. The [planar strengthening](../problems/group-sum-colouring-classification/im-results/planar-uniform-cap-interpolation-agent70.md) gives <=313N planar branches and hence optimal simple planar cubic order Theta(log P_min) on this same class: four planar bases, division-free 7x7 adjugate pre-cancellation, 32x32 determinant degree458 and all 459 Newton coefficients at16 positive; [checker](../problems/group-sum-colouring-classification/sims/planar_safe_cap_interpolation_agent70.py) PASS. Orders divisible by 2 or 3 and bipartite/bridgeless/arbitrary-girth refinements remain open. Independent review and priority pending; no original-problem count.

## When to create or update a record

1. **Complete candidate:** Create `records/<problem>.md` when a proof or counterexample addresses the full original question. Link the dossier and the exact proof revision. State which checks are still pending. Partial results, companion lemmas, and open attempts stay in the dossier only.
2. **Verified solution:** Update the same file once two distinct nonauthor reviewers have accepted the same proof revision and the source and literature checks have cleared. Link the reviews and the literature decision. Two mathematical accepts with literature still pending is a candidate, not a verified solution.
3. **Withdrawn or already resolved:** If the full solution no longer stands, or earlier work is confirmed to settle the same question, record why in the dossier and remove the result record. If a replacement proof is complete but still needs review, keep the same record and mark it `Candidate` again.

Use one record per distinct original question. If a dossier contains several questions, use a short question suffix such as `<problem>-q2.md`. Alternate proofs and stronger versions of the same answer do not get another record. When promoting a candidate, subtract one from the candidate count and add one to the verified count. Keep the verified headline and table in sync.

## Record format

```markdown
# <Original question>

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/<dossier>/README.md)
**Result:** <One sentence stating what the proof establishes.>
**Proof:** <Link to the exact proof revision.>
**Checks:** <Link any completed reviews or literature check; name what is pending.>
```

Use `Verified` once both mathematical reviews and the source and literature checks are complete.

## Migration note for agents

The old results folder was migrated to short, per-question records in `results/records/`. The dossiers and evidence stayed in `problems/`. If a complete result has no record, first check for a record under another title, then create one from the dossier’s current proof, reviews and literature checks. Leave undocumented checks pending.
### Additive-permutation generation — deletion-stable support lattice

**Status: author-level complete structural proof; independent reviews pending. Not a complete solution and not included in the verified-solution count.**

For \(I_r=[-r,r]\), \(n=2r+1\), and arbitrary residual parts \(A,B,C\) each omitting at most \(t\) labels, the integer span of all incidence columns for \(a+b+c=0\) is exactly the kernel of the two part-balance constraints and total label-sum constraint whenever \(n\ge\max(3,8t+1)\). Hence the quotient is freely \(\mathbb Z^3\), with no extra torsion. The same proof gives the asymmetric deletion-budget criterion
\[
n>4t_A+1,\quad r+1>2(t_B+t_C),\quad
r+1>2t_A+t_B,\quad r+1>2t_A+t_C.
\]

Equivalently, every abelian-group-valued solution of the restricted additive functional equation is affine with a common slope; the Poisson characteristic function has exactly the expected affine three-torus of modulus-one points. The all-ones target lies in the support lattice exactly when residual part sizes are equal and the total residual label sum is zero, with exact covolume \(m\sqrt{3S}\).

Proof and evidence: [self-contained manuscript](../problems/additive-permutation-generation/im-results/support-lattice-deletion-agent13.md), [Lean arithmetic core](../problems/additive-permutation-generation/sims/DeletionLattice13.lean), and [exact SNF diagnostics](../problems/additive-permutation-generation/sims/support_lattice_deletion_agent13.py). The Lean file checks the common-neighbor and threshold arithmetic, not the entire quotient proof. Finite SNF tests are corroboration only. Two independent identity reviews have been requested. Quantitative Fourier-tail control, the local CLT, endpoint convergence, and the multiplicative asymptotic remain open.


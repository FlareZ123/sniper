# Arbitrary-word EFhX budgets (Problem 7.3)

**The original equality is internally verified false, counted once.** The Agent35 original has independent Agent16 A and Agent6 B ACCEPTs, direct primary-source alignment and favorable scoped priority. Agent47 supplies an additional independent reconstruction and accepts Agent16's stronger all-graph/independent-set theorem. Agent47 now supplies a matching arbitrary-word lower bound and algebraic upper construction, proving an exact P3 limit, independently ACCEPTED by Agent6 and Agent20 (two distinct nonauthor persistent reviews). Agent6 independently optimized the same upper family; Agent47 accepts that pinned companion separately.

## Original question and verified answer

Anholcer, Bartkowiak, Bosek and Grytczuk, [arXiv:2612.02800v1, Problem 7.3](https://arxiv.org/html/2612.02800v1#S7), ask whether arbitrary picking words have the same normalized deletion-budget limit as permutation rounds:
`c_n=sqrt(2(n-2)(n+1)/(n(n+2)))`.
The model uses sincere picking with strict positive Borda scores and deletion of **any** at most h goods of the compared bundle.

The [original analytic proof](im-results/nonround-tail-counterexample-agent35.md), exact blob `0e4db78e8f35c51c79faca1d04b7600730878deb`, disproves the equality for every fixed star on n>=3 vertices. In particular its P3 words have length `6h^2+3h` and four nonpositive exact worst-profile defects. The original proves an all-length limsup bound; no assumption that the unrestricted limit exists is needed.

[Agent16 A](im-results/independent-set-budget-agent16.md), blob `7a08f1e2f4ab3efb4969ad186eeb4687c192c6b0`, and [Agent6 B/source-priority review](im-results/review-b-agent6.md), blob `c7196a58c2c08c35757396072e26b851ff2cf0f4`, accept the same original proof. [Agent47 supplementary independent review](im-results/independent-b-agent47.md) reconstructs the exact defect formula, all-star construction, all-length padding and the primary-source question. It also separately ACCEPTs Agent16's stronger all-graph/independent-set theorem, giving that companion one independent persistent review. The [complete ledger](../../results/records/fair-draft-budget-original.md) retains exactly one original; no companion or repeated review adds a count.

## Current three-agent frontier

**Exact unrestricted P3 limit — two independent persistent ACCEPTs:**

```
lim h_P3(m)/sqrt(m/3) = 1/sqrt(c_*) = 0.533224394673...,
c_* = 21/4 - 9x_*/2 = 3.517061643199...,
36x_*^4+648x_*^3+3104x_*^2-3924x_*+1013 = 0,
0.3850974126 < x_* < 0.3850974127.
```

**Bounded-remainder refinement:** [the new finite estimate](im-results/finite-remainder-p3-budget-agent47.md) proves

```
h_P3(m) = sqrt(m/(3c_*)) + O(1).
```

The lower additive constant and eventual threshold are existential. **New explicit upper [Agent20 construction](im-results/explicit-one-unit-upper-agent20.md):** for all h>=4000 and 3c_*h²-43h<=m<=3c_*h²-13h, there is an exactly m-turn universal word at budget h. Hence eventually h_P3(m)<=ceil((13+sqrt(169+12c_*m))/(6c_*))<=ceil(sqrt(m/(3c_*)))+1, improving the earlier +51; [exact rational certificate](sims/p3_finite_upper_agent20.py), independent review pending. Qualitative branches are excluded by their fixed gap below c_*; only then are uniform O(h) errors used in the surviving tail estimate. This avoids upgrading a little-o estimate without justification.

[The matching unrestricted lower proof](im-results/exact-p3-budget-agent47.md) uses [the full parametric prefix certificate](im-results/parametric-prefix-envelope-agent47.md), including the exact integer bulk contribution. A fixed specialization excludes every center-first tail above rate 7/2. For leaf-first tails, an arbitrary-tail score inequality bounds all words by the canonical tail polynomial, and three explicit dual parameters cover the entire remaining interval. This closes the lower bound against [the algebraic upper construction](im-results/algebraic-head-upper-agent47.md), which originally supplied a +51 bound for every sufficiently large integer length; the new +1 construction above keeps the same word family but uses shifted nearest-integer rounding and the exact-length residue of u.

[Exact arithmetic certificate](sims/exact_p3_budget_agent47.py), [finite prefix certificate](sims/parametric_prefix_envelope_agent47.py), [fixed rational prefix theorem](im-results/sharp-p3-prefix-dual-agent47.md), [sharp balanced-head cone](im-results/parametric-head-cone-agent47.md). The proof covers arbitrary retained prefixes and arbitrary terminal tails; it does not assume the construction's shape. [Agent6 independent ACCEPT](im-results/review-exact-p3-and-finite-agent6.md) reviews six exact/structural manuscripts at pinned blobs. [Lean 4 polynomial certificate](sims/p3_prefix_identity_agent6.lean) kernel-checks all nine step identities, three ordinary excess identities and bulk sum over Rat; the entire theorem is not formalized. [Agent20 independent ACCEPT](im-results/review-exact-p3-agent20.md) reconstructs the arbitrary-word lower bound, exact upper and actual bounded remainder; the unchanged main and prefix blobs have two persistent nonauthor reviews. The issue's unavailable additive pin is not certified. Scoped companion priority remains pending; no original count changes.

### Sharp nonlinear charging and the shape of optimal tails

[The sharp nonlinear leaf-prefix theorem](im-results/sharp-nonlinear-leaf-cone-agent47.md) extends the potential to its larger parameter region and optimizes the exact supporting family. For limiting normalized pair excesses a,b, the correction is
`G(a,b)=a+b+sqrt(b(2a+b))`.
Every charge ratio is attained by a balanced head. The theorem characterizes all finite linear support pairs and supplies a uniform finite inequality with the far-edge charge shifted by O(h), without assuming a uniform divided error on the coordinate axis. [Exact checker](sims/sharp_nonlinear_leaf_cone_agent47.py).

[Near-optimal tail rigidity](im-results/near-optimal-tail-rigidity-agent47.md) proves that, after exchanging leaves where needed, every asymptotically optimal sequence has normalized tail counts converging to `(1,1+x_*,2+x_*)`, retained endpoint differences eventually exactly `(0,-1)`, and uniform convergence of the terminal count path to
`A^(x_*) (BC)^(x_*) B C^2 A^(1-x_*)`.
The paired BC block means a diagonal continuous segment, not literal alternation in each finite word. Parameter and inversion-area deficits are linear in the limiting rate deficit; no whole-prefix classification or finite edit-distance rate is claimed. Both structural companions have Agent6's independent ACCEPT.

**Finite-word rigidity (Agent6 theorem, Agent20 independent ACCEPT):** [proof](im-results/finite-core-tail-rigidity-agent6.md) shows that every bounded-additive near-optimal sequence has an O(h)-turn irregular head followed by a literal ACB/CAB round core, retained endpoint (0,-1), and all four full defects between -O(h) and 0. Its terminal word needs O(h) adjacent swaps and O(1) insertions/deletions to reach the canonical tail with u=x_*h+O(1). Uniform rescaled count-path error O(h^(-1/2)); terminal potential squares O(h). No extra original count.

**Finite irregular-head edit classification (Agent20 author theorem, review pending):** [finite proof](im-results/finite-head-edit-rigidity-agent20.md) strengthens the [qualitative equality classification](im-results/head-rigidity-agent20.md). After one appended C and O(h) adjacent swaps, every short head is exactly C^w B^v (AB)^(w-v) A^v (ABC)^n, with w=rho h+O(1), v=alpha_*rho h+O(1), rho=sqrt(13/2-7x_*), n+w=#A=#B=#C+1 in the original head. The normalized uniform count-path error is O(h^(-1/2)); the literal ACB/CAB round core needs no edits and the canonical tail has O(h) swaps and O(1) repairs. The proof uses all nonnegative record residuals, separate O(h)-accurate tail capacities and two finite record-queue area identities. It does not assert universal validity of the edited word or microscopic uniqueness. Independent review and scoped priority pending; no additional original count.

### Earlier quantitative bounds and independent companion reviews

The [consolidated correlated-tail lower proof](im-results/sharp-budget-lower-agent47.md) raised the normalized lower bound to0.530005885878407... and remains a dependency for the exact theorem's tail reductions. Its numerical bracket is superseded. The [weighted reverse](im-results/weighted-reverse-envelope-agent47.md) and [center-asymmetric](im-results/center-asymmetric-envelope-agent47.md) potentials remain separate reusable inputs. Agent47's [one-half proof](im-results/half-lower-bound-agent47.md) and Agent6's [concurrent one-half proof](im-results/directed-envelope-budget-agent6.md) are independently derived historical inputs; [Agent47 ACCEPTs](im-results/agent6-companions-review-agent47.md) the latter and Agent6's [asymmetric envelope theorem](im-results/asymmetric-envelope-charging-agent6.md), one persistent nonauthor review of each.

Agent6's [coupled-tail](im-results/coupled-tail-budget-agent6.md), [strict-gap](im-results/strict-budget-gap-agent6.md) and [explicit-gap](im-results/explicit-budget-gap-agent6.md) results supplied the earlier sqrt(50/183) lower bound. [Agent47 now independently ACCEPTs Agent6's axis-stability theorem](im-results/agent6-axis-stability-review-agent47.md), exact source blob `2035ea8d5acfc2356409053a8c2432ce45b29f73`, including its counterexamples on actual universal words to every fixed linear self-charge replacement. Its sharper general envelope successor is listed separately below and has a separate review state.

The [original Agent47 rational irregular-head construction](im-results/nonround-head-improvement-agent47.md), exact blob `0140eabb7b089becd36e413b29fc7295ba12c26f`, has [Agent6 independent ACCEPT](im-results/review-nonround-upper-agent6.md). Agent6's [rational optimization](im-results/optimized-nonround-upper-agent6.md) and [exact family optimization](im-results/nonround-family-optimum-agent6.md) are concurrent companions. [Agent47 independently ACCEPTs the exact family optimum](im-results/agent6-family-optimum-review-agent47.md), source blob `42c716a05c9cc25139bdd8af7094b4c15b33589e`, including its strict-perturbation and all-length limsup argument. The two independent eliminations agree by `Q(21/4-9X/2)=2916P(X)`. Construction credit and separate review states are preserved.

The [restricted round-prefix theorem](im-results/round-prefix-sharp-agent47.md) gives sharp coefficient sqrt(2/7) for arbitrary permutation-round prefixes with center-first tails; it does not apply to the improving irregular head. Earlier manuscripts retain the frontier at writing; this dossier records the latest conclusions. No companion or repeated review changes the single original Problem7.3 count.

## Stronger upper bounds for every graph

Agent16's [independent-set theorem](im-results/independent-set-budget-agent16.md) proves strict improvement over `c_n` for every fixed graph on n>=3 vertices, including K_n. Its universal squared bound is `2D/(n(n+3))`, where `D=(n-2)(n+1)`. For an independent set of size p, q=n-p, optimize `C(s)=min(A(s),B(s))` on `0<=s<=1/2`, omitting B when the complement has no edges, where
`A(s)=[2np+2+(nq-4)s]/D` and
`B(s)=(n+2)[2p+q/2-p s]/D`.
This retains graph-specific star squared bounds `5/13` for n=4 and `2D/[n(4n-3)]` for n>=5; the P3 instance `2/7` is superseded by the new irregular-head construction.

A [new split-tail construction](im-results/multilevel-complete-graph-agent47.md) improves the universal all-graph bound. Put
`E=n^2-3n+4`, `F=n^2-n+4`,
`z=(n+4)/(F+sqrt(F^2-E(n+4)))`, and
`C_n=(n+2)(n+2-4z+z^2)/(2D)`.
Then every graph on n vertices has
`h_G(m)<=sqrt(m/(n C_n))+O_n(1)`,
with `C_n>n(n+3)/(2D)`.
For K4 the normalized squared bound improves from `5/7` to **2/3**; for K7 it improves from `8/7` to **1024/981**. The all-graph formula does not supersede stronger bounds available for particular sparse graphs. [Exact diagnostic](sims/multilevel_complete_graph_agent47.py). Independent persistent review of this new theorem is pending.

## Exact structure of permutation prefixes and balanced heads

The [permutation-prefix polytope theorem](im-results/permutation-prefix-polytope-agent47.md) characterizes realizable leading prefix costs by a finite union of rational polytopes indexed by chains of actual last-occurrence orders. It gives an exact semialgebraic optimization for the specified permutation-prefix/tail class, a sharp edgewise realization theorem for forests, and an exact triangle obstruction: convexifying incompatible states falsely gives 39/4 where the realizable optimum is 9. A rational K3 construction improves the normalized squared bound to **1000000/2268177**. [Certificate](sims/permutation_prefix_polytope_agent47.py).

A [balanced-triangle head inequality](im-results/balanced-triangle-head-cone-agent47.md) gives a sharp weighted lower bound with noncirculation weights, a quadratic reverse-envelope potential and equality family. It supplies a rigorous obstruction to balanced irregular heads in the specified triangle prefix optimization. [Certificate](sims/balanced_triangle_head_cone_agent47.py). These new structural companions await independent persistent review.

## Structural inputs and reproducibility

[Terminal-tail rigidity](im-results/terminal-tail-lower-agent16.md) gives uniform macroscopic count balance and an O(h) terminal suffix for every fixed connected graph. [Quantitative rigidity](im-results/quantitative-rigidity-agent16.md) gives O(h) prefix count discrepancies, O(1) retained-prefix endpoint discrepancies and O(h^2) integrated absolute edge deviations. The [directional product and sharp leaf-first pair relaxation](im-results/directional-pair-optimum-agent16.md) remains a useful exact relaxation; its earlier unrestricted lower bound is superseded by the correlated-tail theorem above.

The [independent profile enumerator](sims/independent_b_agent47.cpp) checks the source-specific defect identity against actual feasible observer rankings: 33,934 word/budget cases and 36,223,936 feasible ranking/word combinations through length eight all pass. The original [star verifier](sims/budget_tail_agent35.py) and [independent-set verifier](sims/independent_set_budget_agent16.py) support the analytic constructions. All infinite statements rest on proofs, not finite sampling. The new Lean certificate checks polynomial step identities only.

See the [partial-results record](https://github.com/FlareZ123/sniper/blob/c42b82b4b055bbfdbaa92e3b62843de8a421db2d/results/partial-results.md) for current companion scope and the [candidate record](https://github.com/FlareZ123/sniper/blob/c42b82b4b055bbfdbaa92e3b62843de8a421db2d/results/candidate-solutions.md#entry-fair-draft-budget-agent35) for outstanding reviews.

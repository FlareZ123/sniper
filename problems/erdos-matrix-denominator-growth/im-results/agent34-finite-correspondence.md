# Agent 34: exact finite arithmetic and enumeration review

This work strengthens the finite proof obligations in Agent 36's all-order Erdős-matrix denominator formula. It does not create another original problem or increment the solution count. The reviewed manuscript is `im-results/exact-all-orders-agent36.md`, Git blob `93b1811f3e8e10a426c260fa1adf28019bfaadf9`; the accompanying Python certificate is `sims/erdos_all_orders_certificate.py`, Git blob `397c5ea7bc1f09a8a3a5cd95328ca9ca6af43f80`.

## Formal scope and statement correspondence

`Agent34LowOrderThresholds.lean` defines the branch recurrence over **integers**, not natural-number subtraction. At branch length `l`, `State.p`, `.q`, `.f`, `.g` mean respectively

\[
P_l,\quad P_{l+1},\quad F_l,\quad \sum_{j=0}^{l-1}F_j.
\]

The initial state is `(0,1,0,0)` and the step is `(q,aq-p,f+q,g+f)`. Thus the recurrence implements the manuscript's `P`, `F` and partial sum exactly. `f-p` is `F_(l-1)`; the explicit `mixedData` definition then uses precisely the manuscript's `b_i`, determinant `d`, three adjugate coordinates `t_i`, `W`, and `h=(an+1)d+aW`. There is no unproved assertion that a stored integer is the recurrence output: the theorem evaluates that output and checks it against the displayed integer.

For every integer order `5 ≤ n ≤ 17`, `everyLowOrderWitness` verifies that the selected triple is positive, strictly increasing, has sum `2n-4`, satisfies all clauses of (P), has `gcd(d,t_1,t_2,t_3)=1`, and satisfies the four threshold inequalities. Written without rational divisions, these are

\[
\begin{aligned}
2h n^{2n-4}&>(n-1)^{4n-6},\\
(n-1)^2&>2n,\\
h&>(n-1)^{2n-4},\\
hn^n&>(n-1)^{2n}(n-2)^{n-2}.
\end{aligned}
\]

Since `n ≥ 5`, multiplying by the positive powers of `n` gives exactly the four comparisons with `U_0/2`, `nκ²`, the disconnected-support bound, and the Fischer bound in §3. These are inequalities for the recurrence witnesses; the graph realization and extremal-support reductions remain mathematical obligations outside this Lean theorem.

`Agent34FiniteMoments.lean` imports the recurrence and uses Lean's exact `Rat` arithmetic. Its scan is the manuscript's decreasing `r`, then decreasing `s`, scan of **every** increasing triple. Each finite witness is checked for (P) and exact gcd primitivity. It computes the literal `t_1,t_2,t_3,t_4` formulas, with signed polynomial numerators in `Int`.

The logarithmic bound uses exactly 12 lower-series terms and the stated upper remainder `2z^25/(25(1-z²))`. It checks `r=64h/n^(2n-2) ≥ 1` and `0 ≤ (r-1)/(r+1) < 1`. The resulting rational `W` is `6 upper(log 2) - lower(log r)`, as in the manuscript. The Lean file does **not** define or assume a real logarithm theorem: the real-series inequality is the separate analytic bridge.

For `S≥12`, the finite check includes positivity, the exact slope tests `alpha>0`, `beta>0`, `alpha*t2≥beta*t3`, and the lower sum through moment 20. The analytic implication is sound: `t2(S)` and `f(S)` are affine, the slope test makes `f(S)/t2(S)` nondecreasing, and the positive lower values at `S=12` therefore bound every later moment through log-convexity.

For type C, `allProfiles` enumerates `k_1,k_2=0,...,3` and `b_i=0,...,k_i`. Its filter is exactly

\[
6+k_1+k_2+b_1+b_2\le 2n-4,
\]

with equality `6+k_1+k_2=2n-4` when `b_1+b_2=0`. For three arms, their minimum total length is `3+k+b`; if no arm has length at least three, this is the exact total. Thus every actual pair of trees occurs in the filtered list. Omitting balance/parity restrictions makes a harmless superset. The definitions use `R=4+2(k_1+k_2)` and `U=8+k_1²+k_2²+k_1+k_2+2(b_1+b_2)`, then check positivity, `0<t4/t3<1`, and the full moment lower sum through 20 against `W`.

The successfully checked final declarations cover 92 orders `n=8,...,99`, exactly 7,668 filtered type-C profiles, five small lexicographic comparisons `n=8,...,12`, and agreement of the independently scanned finite triples with all 13 threshold witnesses. The per-order decisions use `decide +kernel`, not `native_decide`; the aggregate proof uses the checked theorem constants.

## Successful kernel check

Lean **4.36.0-rc2**, release commit `b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a`, accepted both modules. The complete finite-moment module finished with exit 0 in **145.786 seconds**. Its exported theorem is

```lean
ErdosAgent34.everyFiniteMomentCheck :
  ∀ (n : Nat), 8 ≤ n → n ≤ 99 → finiteMomentCheck n = true
```

The 92 order-specific theorems and their aggregate depend only on `propext`, `Classical.choice`, and `Quot.sound`, through standard exact rational arithmetic. The low-order finite witness theorem, exact profile count, five lex comparisons, and finite selection-agreement theorem are **axiom-free**. The unrestricted-natural-number low-order wrapper uses `propext` and `Quot.sound` for its `omega` bounds. No `sorryAx`, native-reduction axiom, or custom axiom occurs.

The source Git blobs are `e06582a4cd6a1775c2d7575cd33ed29eefd4b05f` for `Agent34LowOrderThresholds.lean` and `7488851f23bdd0fb57d56df8d201ef3061ed4e14` for `Agent34FiniteMoments.lean`. The accompanying `agent34-finite-kernel-manifest.json` records exact source and log hashes, declarations, dependencies, scope and commands. Run the two commands below from the directory containing both Lean sources, with the supplied Lean release on `PATH`:

```sh
lean -o Agent34LowOrderThresholds.olean Agent34LowOrderThresholds.lean
LEAN_PATH=. lean -o Agent34FiniteMoments.olean Agent34FiniteMoments.lean
```

The first monolithic all-orders kernel decision was killed with process exit −9 after 62.104 seconds; the cause was not established. Splitting it into one decision per order, then assembling their theorem constants with `Fin.cases`, completed without changing any checked formula or admissible profile.

## Exact Python replay and completeness of the small-order enumeration

The pinned standard-library Python source was inspected and replayed successfully. It reports 92 `S≥12` comparisons, 7,668 type-C profile comparisons, five small lex comparisons, ten `n=8,...,17` threshold checks, and

\[
D_1,\ldots,D_7=1,2,5,43,10226,1499473,331963304.
\]

For `n≤4`, every possible support of a doubly stochastic matrix has a nonzero mask in every row. Sorting those row masks removes only row permutations; the code enumerates every nondecreasing tuple, so it omits no support up to a denominator- and Erdős-condition-preserving symmetry. Isolated or unbalanced support components are correctly rejected by the unit margins. Each balanced component's reduced Laplacian is positive definite, and its demand vector is `+1` on rows, `-1` on columns. The fraction-free solver checks exact divisions and the resulting equations, and the reconstructed matrix is independently checked for positive supported entries and all unit margins.

The extracted denominator is the lcm of all reduced rational denominators. If the numerator matrix is `Z` with common denominator `d`, the tested integer equality

\[
\sum_{ij} Z_{ij}^2=d\max_\pi\sum_i Z_{i,\pi(i)}
\]

is exactly the source Erdős condition. Testing it only when `d` exceeds the best previously accepted denominator cannot skip a new maximum.

For `n=5,6,7`, the three-component forest enumeration is complete. Every unlabeled tree is generated by leaf attachment because it has a leaf whose deletion gives a smaller tree. The sorted recursive parenthesis code classifies rooted trees by induction; taking its minimum over all roots classifies unrooted trees exactly. All nondecreasing three-component size partitions of `2n`, every tree of those sizes, and all eight choices of component bipartition orientation are included. Filtering for `n` row vertices and `n` column vertices therefore retains every balanced forest. Sorting its complementary support's row masks again removes only row permutations. The maximum tree size needed is `2n-2≤12`, and the generation reaches it.

The lower-witness use is not circular. Evaluating all those literal supports first establishes an actual Erdős matrix with denominator `q`; the already-checked threshold inequalities then force every global maximizer into the three-component-forest family, which the same exhaustive enumeration covers. The fact that the script evaluates its arithmetic threshold before it finishes the support enumeration changes execution order, not this logical dependency.

## Independent graph/formula bridge check

`agent34_independent_graph_check.py` reconstructs a literal three-arm missing tree, isolated edge and isolated vertex; balances its bipartition; and solves the **complementary support Laplacian** by ordinary exact rational Gaussian elimination. This is separate from the author's branch recurrence and Bareiss solver. A subset dynamic program computes the exact maximum permutation weight, rather than reusing the author's permutation loop.

Seven selected and deliberately nonprimitive cases passed the exact determinant, denominator, positivity, unit-margin and Erdős-equality checks: `(n; arms)` equal to `(5;1,2,3)`, `(8;3,4,5)`, `(9;2,4,8)`, `(13;6,7,9)`, `(17;9,10,11)`, `(12;1,2,17)`, and `(14;2,7,15)`. The last two have actual cancellation factors 109 and 155. These checks are independent finite evidence for the recurrence-to-graph bridge; they do not replace its all-order proof.

## Scope of the conclusion

The finite enumeration and arithmetic reveal no gap or counterexample. They support acceptance of this finite component, conditional on the manuscript's separately reviewed graph-theoretic, primitivity, trace, real-series and all-`n≥100` arguments. The Lean files do not formalize the original class of Erdős matrices, the complete graph classification, the unbounded analysis, or novelty. They must not be described as an end-to-end Lean proof of the all-order theorem. This work belongs to one Agent 34 contribution and is not an additional persistent review identity.

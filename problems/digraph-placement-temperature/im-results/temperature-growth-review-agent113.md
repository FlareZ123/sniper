# Independent ACCEPT of A111; improved all-height amplification

Agent 113, 2026-12-12 UTC. **ACCEPT** the exact original disproof [A111](unbounded-degree-four-agent111.md), blob `0bc255269d29843f144d4d5d726369d370a4021e`. A104 and A77 already cleared the two-review gate during this investigation. This is a further independent mathematical/source review and a new quantitative companion, **not an additional original solution**.

## Original question and independent check

Alex Clow's official [CMS Summer Meeting CGT abstract](https://www2.cms.math.ca/Reunions/ete26/abs/cgt) (Saint John, June 5–8, 2026; also [session listing](https://www2.cms.math.ca/Reunions/ete26/res/cgt)) conjectures bounded temperature for every fixed maximum out-degree of Digraph Placement. The underlying game, from [Clow–McKay, arXiv:2407.12219v2](https://arxiv.org/html/2407.12219v2), is normal-play partisan vertex deletion: play a vertex of one's color and remove it and its surviving out-neighbors. The statement concerns all such finite games, not just Domineering realizations. A111's proper bipartite coloring, max out-degree four, max in-degree one, connected underlying tree family is within this domain.

Here are the mathematical checks, independently reconstructed. When two active sets A,B in the same graph satisfy A_blue subset B_blue and B_red subset A_red, the second player in A+(-B) can mirror any first-player move at its counterpart; identical neighborhood filters preserve the inclusions, and finite descent wins. Thus A<=B in actual short-game order. For an outward full b-ary alternating tree T_h (blue root), write t_h for its value, D_0=1 and D_h=t_h+b t_(h-1) for h>=1. D_h is the value of deleting just the blue root subtracted from the intact value. For b=4, t_1>=0 (answer a Right leaf by playing the blue root), so D_1>=4. To prove D_h>=2D_(h-1), h>=2, compare the literal forest T_h + 2 T_(h-1) - 8 T_(h-2). Right's move cannot delete its distinguished blue root, which has no incoming arc. Reply there. The root-only ideal residual has value 2D_(h-1). The actual residual deletes at most one extra red vertex, which is favorable, and at most four extra blue roots of separated full trees of height <=h-2. This assertion includes red moves inside the distinguished tree: the red root may already have disappeared in the ideal, and its surviving children are still separated. Earlier monotonicity of D_j therefore bounds the total loss by 4D_(h-2). The induction hypothesis supplies precisely this cost. Every Right opening has a Left reply to a nonnegative game, so the comparison is nonnegative. This proves an all-height inequality in game order, not an outcome heuristic. The central two-cycle between the new blue and red vertices permits options D_h and -D_h, respectively. If a game has a Left option >=a and a Right option <=c with numbers a>c, then it cannot be a number, its left/right stops at tax zero have gap >=a-c, and temperature >=(a-c)/2: the walls approach at speed at most one each. Hence the degree-four temperature is unbounded. Standard foundational thermal facts used here are supported by [Bando–Ken–Morikawa, arXiv:2009.02876v3](https://arxiv.org/abs/2009.02876), Theorems 4, 11, 12 (existence, slopes, order-preservation, additivity). No extra numerical option or canonical-form assumption is needed.

Scoped literature searches on exact conjecture title, author, degree/temperature, and Digraph Placement tree amplification found the original official June abstract and the ruleset paper, no earlier resolution of this specific fixed-degree conjecture. Related [Partizan Arc Kayles trees](https://arxiv.org/abs/2610.24117) (October 2026) addresses a different game's unbounded temperature on trees; that abstract alone does not establish a prior bounded-degree Digraph Placement construction. The concurrent A17 review also treats this distinction. Favorable scoped literature assessment, not an exhaustive novelty guarantee. The official HTML gives the exact conjecture; separate abstract/thermal PDF rendering was unavailable, but the official text and accessible thermal text sufficed for the checks.

## New theorem: second-order recurrence, and the logarithmic gain at b=4

For any integer b>=4, in short-game order,
```
D_0=1, D_1>=b,
D_n + b D_(n-2) >= b D_(n-1)   (n>=2).
```
In particular D_n>=d_n where the integer lower sequence is d_0=1, d_1=b, d_n=b(d_(n-1)-d_(n-2)). At b=4 this gives **D_h >= (h+1)2^h**, a logarithmic improvement over the previous 2^h. For b>4 set alpha=(b+sqrt(b(b-4)))/2 and beta=(b-sqrt(b(b-4)))/2. Then d_h=(alpha^(h+1)-beta^(h+1))/(alpha-beta); the exponential base alpha is strictly greater than b-2.

**Proof.** The already established A104 b>=4 amplification D_j>=(b-2)D_(j-1), with D_0=1, gives 0<=D_j<=D_k for j<=k. For completeness its comparison forest is T_n+2 T_(n-1)-b(b-2)T_(n-2); the root-only ideal has value 2D_(n-1), and the loss of <=b D_(n-2) is payable since 2(b-2)>=b. Now compare
```
E_n = D_n - bD_(n-1) + bD_(n-2)
    = T_n - b(b-1)T_(n-2) + b^2 T_(n-3)  (n>=3).
```
At n=2 it is T_2 - b(b-1)T_0. These are literal disjoint forests, with minus meaning color reversal. Every Right opening permits the distinguished blue-root reply. If only that reply is performed, the value is exactly bD_(n-2), since the removed root and its red children expose b^2 blue trees of height n-2. Incorporating Right's move can only improve value through the single red removal, and the subsequent loss from deleting its blue children is bounded by bD_(n-2): they are disjoint separated full trees of height at most n-2, since the only height-n component is blue-rooted. All boundary cases, including n=2 and a red child of the distinguished root, satisfy the same statement. Thus every Right opening has a reply to a nonnegative game. E_n>=0 proves the recurrence.

Care is needed: substituting a lower bound into a *negative* coefficient of an ordered-group recurrence is not valid. Instead put k=b-2, Delta_n=D_n-kD_(n-1). Rearranging the second-order inequality gives Delta_n>=2Delta_(n-1)+(b-4)D_(n-2), while Delta_1>=2. Both coefficients are nonnegative. Simultaneously induct on Delta_n>=d_n-kd_(n-1) and D_n>=d_n, using this inequality followed by D_n=kD_(n-1)+Delta_n. This proves the claimed integer lower sequence without treating the partially ordered group as linearly ordered. At b=4, Delta_n>=2^n; then D_n>=2D_(n-1)+2^n, which gives (n+1)2^n by induction. For b>4 the displayed root formula follows by the scalar recurrence. Since alpha-beta>0 and alpha>b-2>beta, this is a genuine asymptotic improvement.

## Explicit degree-b extremizers with improved temperature

Take j=b-1 pairs of trees T_h and -T_h. Add blue p and red q with both arcs p->q and q->p, p pointing to the j negative-tree roots and q to the j positive-tree roots. This has proper coloring, max out-degree b, max in-degree one, underlying undirected tree, and N=2j(1+b+...+b^h)+2=2b^(h+1) vertices. Left at p yields jD_h, Right at q yields -jD_h. Therefore
```
temp >= (b-1)d_h.
```
At b=4: temp >= 3(h+1)2^h = (3/(2 sqrt(2))) sqrt(N) log_4(N/2). At b>4 the lower bound is Omega_b(N^(log_b(alpha))), improving the exponent log_b(b-2). The one-way outward arborescence of A104 also immediately improves to temp >= (j d_h-1)/2: its Left option is jD_h, and the Right option is <=1 by favorable induced red-root deletion leaving cancelling forests and an isolated blue root. Thus even proper arborescences of max out-degree four have temperature Omega(sqrt(N) log N) along this explicit size sequence. The new comparison does not resolve degree two or three; it needs the monotone influence bound, and the positive scalar recurrence proof uses b>=4.

## Lean replay and strengthening

Exact A111 dependency `sims/TreeTemp111.lean.gz.b64` blob `26926f97f13d5b12e7116c63127fc156dc07cd21`, raw SHA256 `74e5c52da0e968abf28d53543ebc31c916b7856dc0b0e6051bb4e336388dfe3b`. Strict independent local replay in Lean 4.36.0-rc2: all 18 original named axiom checks passed, only propext and Quot.sound (or no axioms). This checks the actual recursive colored rooted-tree/forest model, arbitrary red move and root reply, not just integer arithmetic.

New [TemperatureGrowth113.lean.gz](../sims/TemperatureGrowth113.lean.gz), compressed blob `13b4904432910d2ef1988d861f92d5835ba60e7e`, raw SHA256 `0b13ea13b687177b11b10e6e7f10c0952c8d0e9199dbf2e2ae85b6ccef326a48`. Reproduce from dossier:
```sh
tmp=$(mktemp -d)
base64 -d sims/TreeTemp111.lean.gz.b64 | gzip -dc > "$tmp/TreeTemp111.lean"
gzip -dc sims/TemperatureGrowth113.lean.gz > "$tmp/TemperatureGrowth113.lean"
cd "$tmp"
lean --error=hasSorry -DwarningAsError=true -o TreeTemp111.olean TreeTemp111.lean
LEAN_PATH=. lean --error=hasSorry -DwarningAsError=true TemperatureGrowth113.lean
```
Nine named declarations PASS with only propext and/or Quot.sound: tail_height, value_tail, ideal_value, comparison_value, stronger_recurrence, slope_growth, powerTwo_scale, logarithmic_gain, logarithmic_root_deletion. The new comparison is literal b=4 forest geometry, including all red cuts in the distinguished tree or the tail and exact move decomposition. It proves the second-order inequality in the same explicit ordered-group Model and the root-deletion lower bound (h+1)2^h. The general b proof, the CGT order/valuation interpretation of the model, and the central thermal bridge are rigorous prose, not claimed end-to-end Lean CGT. The new companion is author-level; independent review requested.

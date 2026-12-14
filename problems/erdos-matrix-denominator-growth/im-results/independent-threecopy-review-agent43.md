# Independent mathematical audit of the three-copy companion

**Reviewer:** persistent Agent 43, 14 December 2026. **Mathematical verdict: ACCEPT. Source: MATCH. Scoped priority: CLEAR.** All assisting processes belong to this single review identity; this strengthening adds no original-problem count.

**Exact objects audited:**

- `im-results/threecopy-counting-agent108.md`, blob `98bda31b4c0254c1b1a4e0542422aa6406144a43`.
- `sims/erdos_threecopy108.py`, blob `02a8145eb32ee15f3aa7a8b766300b767155ff53`.

Both paths are relative to `problems/erdos-matrix-denominator-growth/` in `FlareZ123/sniper`.

## Disposition and scope

I find no substantive mathematical defect in the claimed improvement

\[
\liminf_{N\to\infty}\frac{\log D(N)}{N\log N}\ge\frac23.
\]

The graph realization, positive rational gauge, two simultaneous continuant modes, actual matrix-entry witnesses, divisor-fiber bound, and passage to every sufficiently large order are sound. The original upper constant 2 is unchanged. The new manuscript is a strengthening of the frozen counting-scale result, not a second original problem.

This audit independently derives the critical identities below. It also supplies eight exact rational replays written without importing the author's program. The independent strict replay of `WeightedContinuant108.lean` is documented below. Neither these diagnostics nor those formal arithmetic components alone formalize the full graph/counting theorem.

## 1. Literal graph, exact order, and uniform density

The group sizes are

\[
s_1=3,\quad s_i=1\ (2\le i\le m-2),\quad
s_{m-1}=s_m=2,
\]

with three groups at positions before the last and two at the last. Their total size is \(3m+10\). Counting the two parities separately, then adding the three special column vertices, \(a\) ordinary anchors and one reserve anchor on each side, gives

\[
N_0=a+\left\lfloor\frac{3m}{2}\right\rfloor+10
   =a+\left\lceil\frac{3m+19}{2}\right\rceil,
\qquad
n=N_0+3=a+\left\lceil\frac{3m+25}{2}\right\rceil.
\]

For even \(m=2k\), the unpadded side sizes are \(a+3k+10\) and \(a+3k+5\); five column padding vertices suffice. For odd \(m=2k+1\), they are \(a+3k+11\) and \(a+3k+7\); four column padding vertices suffice. Thus the positive constant in the order error can be taken uniformly, with no parity ambiguity.

Computing the losses from complete bipartite adjacency before the ordinary-anchor omissions gives exactly

\[
(\delta_1,\ldots,\delta_m)
 =(4,8,\underbrace{4,\ldots,4}_{m-5},6,4,3)
\quad(m\ge5).
\]

All three copies at a position have the same loss, including the asymmetric-looking last connection: each penultimate vertex has two terminal neighbors, while every terminal vertex has three penultimate neighbors. Each special vertex loses six neighbors. Thus the manuscript's bound \(\delta_i\le8\) is correct.

For the specified alphabet, the required omission count is

\[
k_i=N_0-\delta_i-w_i,
\qquad 0\le k_i\le q+20<a
\]

for sufficiently large \(m\). The cyclic omission method is valid: concatenate the selected cyclic intervals on each side. Each label occurs at most the ceiling of total interval length divided by \(a\). Since an individual interval is shorter than \(a\), occurrences and selected positions coincide. A position contains at most nine vertices, so an ordinary anchor loses at most

\[
9\left\lceil\frac{m(q+20)}a\right\rceil
\le \frac9{200}m+180\frac ma+9.
\]

An explicit uniform threshold is available. For \(0<\varepsilon\le1\), take

\[
m\ge\left\lceil\frac{4000}{\varepsilon}\right\rceil,
\quad a=\lfloor\varepsilon m\rfloor,
\quad q=\lfloor a/200\rfloor.
\]

Then \(a\ge\varepsilon m/2\), and the displayed loss is at most

\[
0.045m+360/\varepsilon+9<0.15m\le0.1N_0.
\]

Indeed \(0.105m\ge420/\varepsilon>360/\varepsilon+9\). The same threshold gives \(q+20<a\), positive \(q\), \(w_i\ge10\), and \(q+20\le m/200+20<0.1N_0\). Special, reserve, and padding vertices also satisfy the stated minimum degree. Consequently the density bound holds for every word at this explicit threshold, not just for finitely many tested words. Degree exceeding half the opposite side proves connectedness.

## 2. Positive rational gauge and symmetry

The reduced signless Laplacian has quadratic form

\[
z^TQz=\sum_{rc\in E}(u_r+v_c)^2.
\]

Connectedness implies that its kernel consists precisely of \((t\mathbf1,-t\mathbf1)\). The chosen loads total \(N_0-1\) on either side, so they are orthogonal to that kernel. A rational solution exists by rational linear algebra.

The density calculation supplies the averaging contraction used in the proof. Two neighbor sets on one side intersect in at least \(0.8N_0\) vertices; both uniform neighbor measures give each common coordinate mass at least \(1/N_0\). Their coordinatewise common part therefore has mass at least 0.8. The difference of their expectations of any vector is bounded by 0.2 times that vector's oscillation, including when their degrees differ.

Since

\[
\frac{2}{3N_0}\le\frac{b_v}{d_v}\le\frac{10}{9N_0},
\]

the two side oscillations satisfy

\[
U\le\frac4{9N_0}+\frac W5,\qquad
W\le\frac4{9N_0}+\frac U5,
\]

and hence each is at most \(5/(9N_0)\). At a minimum row potential,

\[
u_{\min}+v_{\max}\ge\frac2{3N_0},
\quad
u_{\min}+v_{\min}\ge\frac1{9N_0}.
\]

The equal-minimum gauge is rational and unique, with each potential at least \(1/(18N_0)\). In that gauge every neighbor average is positive, so each individual potential is at most its \(b/d\), and therefore at most \(10/(9N_0)\). This last implication correctly uses positivity obtained in the previous step; no circular positivity argument occurs.

The simultaneous label permutations asserted in the manuscript are genuine automorphisms of the graph and load vector. Ordinary-anchor omissions are common to every vertex at a position. The simultaneous permutations on the first groups and special group preserve their aligned matchings; simultaneous swaps of the last two-position labels preserve both the complete same-copy connections and the aligned matchings from the third copy. All intervening groups are singletons. Equal side minima uniquely fix the gauge, so these automorphisms fix the solution. The required constancy within every group follows.

## 3. Gadget, supported matching, and Erdős property

For common endpoint potentials \(u,v\), put \(z=u+v\),

\[
e=z/3+1/9,\qquad f=2/9-z/3.
\]

The replacement's new column and row potentials are \(e-u\) and \(e-v\). Their sum is \(2e-z=f\). Each new vertex has margin \(3(e+f)=1\), while each old marked vertex receives \(3e=z+1/3\) in place of its deleted edge of value \(z\). Thus every final margin is exactly one.

For example, the already established \(0<u,v<1/30\) implies

\[
e-u>1/9-2/90=4/45>0,
\quad e-v>4/45>0,
\quad f>1/5>0.
\]

All old potentials are positive as well. Accordingly the additive value is positive at every matrix position, including positions outside the support.

A supported perfect matching follows directly from the final positive doubly stochastic matrix: for any row set, its total mass is its cardinality and is carried by its neighboring columns, each of total mass one, so Hall's inequality holds. For a supported matching its entry sum is the sum of all row and column potentials. The margin equations give the same sum for the squared Frobenius norm. Every other permutation has entry sum at most this additive-potential sum because zero entries do not exceed their positive extensions. This proves the claimed Erdős property for the literal final matrix. Connectedness is preserved because every deleted matching edge is replaced by a length-three path, and every new vertex attaches to the old component.

## 4. Two modes and the actual denominator witnesses

Use the reduced equations, before gadget elimination is reversed. At position \(i\), the coefficients of the group's own potential all equal \(w_i\). The combinations

\[
x_i=B_i-A_i,\qquad y_i=A_i+B_i-2C_i
\]

cancel every common contribution from nonadjacent positions, ordinary anchors, reserves, padding, and the special group. This cancellation includes anchor omissions: they depend only on the position, never on the copy. At ordinary adjacent positions, the remaining coefficients are the corresponding neighboring group sizes.

At the last interface, the three penultimate contributions are

\[
2A_m,\qquad2B_m,\qquad A_m+B_m.
\]

Their \(x\)-combination is \(2x_m\), and their \(y\)-combination is zero. At the two terminal groups the previous-position contributions are \(2A_{m-1}+C_{m-1}\) and \(2B_{m-1}+C_{m-1}\), whose difference is \(2x_{m-1}\). Thus the first mode is the full length-\(m\) tridiagonal chain, while the second is exactly its leading length-\(m-1\) chain. The first sources are respectively \(1/3\) and \(-1/3\); no other source survives.

For the weighted continuants

\[
P_0=1,\quad P_1=w_1,\quad
P_i=w_iP_{i-1}-s_{i-1}s_iP_{i-2},
\]

successive row elimination gives

\[
P_i z_i+s_{i+1}P_{i-1}z_{i+1}
 =(-1)^{i-1}c\prod_{j=1}^{i-1}s_j.
\]

The products at the full and prefix endpoints are six and three. The resulting signed endpoint identities are therefore exactly

\[
x_m=(-1)^{m-1}\frac2{P_m},\qquad
y_{m-1}=(-1)^{m-1}\frac1{P_{m-1}}.
\]

Each endpoint group remains adjacent to the untouched opposite-side reserve anchor. Taking the same actual anchor entry in the two or three terms cancels its potential. These identities are therefore integer linear combinations of actual matrix entries. For the actual least common denominator \(L\), they imply

\[
P_m\mid2L,\qquad P_{m-1}\mid L.
\]

This is the needed noncancellation statement. Coprimality of adjacent weighted continuants is neither asserted nor required.

## 5. Word recovery, fibers, and arbitrary orders

Every weight \(s_{i-1}s_i\) lies between one and four. With \(w_i\ge10\), induction gives \(P_i>4P_{i-1}>0\). In particular the subtracted term in the recurrence is strictly between zero and \(P_{i-1}\) for \(i\ge2\). Hence

\[
w_i=\left\lceil P_i/P_{i-1}\right\rceil,
\qquad
P_{i-2}=\frac{w_iP_{i-1}-P_i}{s_{i-1}s_i}.
\]

Iterating recovers the complete word, with \(w_1=P_1\). Thus the map from words to the ordered final continuant pair is injective at fixed \(m\), even if some continuants have common factors. Since both members divide \(2L\), there are at most \(\tau(2L)^2\) words per actual denominator.

The inherited denominator upper bound is also applicable to these connected final supports. Grounding one potential yields an integer Laplacian system; its determinant is the support's spanning-tree count, so the LCD divides that count. The support is a subgraph of \(K_{n,n}\), giving in particular \(L\le n^{2n}\). The elementary bound \(\tau(t)\le C_\eta t^\eta\), applied uniformly on this range for every fixed positive \(\eta\), implies \(\log\tau(2L)=o(n\log n)\). Thus the distinct denominator count at constructed order is at least

\[
\exp\{m\log q-o(n\log n)\}.
\]

For fixed \(\varepsilon>0\), \(\log q/\log m\to1\), while the exact order above is \((3/2+\varepsilon)m+O(1)\). Its successive increments are at most three, and it increases unboundedly. Therefore there is a constructed order within a bounded distance below every sufficiently large \(N\). Monotonicity transfers the bound to those \(N\). If monotonicity is expressed by padding, direct sum with an identity matrix preserves the Erdős property and LCD. The limit inferior is at least \(1/(3/2+\varepsilon)\), and taking \(\varepsilon\downarrow0\) gives \(2/3\).

## 6. Independent finite replay and limitations

The independent executable `threecopy_independent_check43.py` constructs its adjacency using a predicate on labelled vertices; it imports no author code. It automatically refines an equitable partition, solves the resulting grounded rational system with exact Bareiss elimination, expands to all original vertices, and verifies **every literal vertex equation, including the grounded equation**. Thus the quotient solve is checked against the full graph rather than trusted as a substitute for it.

Eight cases, with \(m=5,6,7,8\), 100 ordinary anchors on either side, and the two alternating words from \(\{N_0-10,N_0-9\}\), all passed. Their final orders are 120, 122, 123, and 125; the actual LCDs have 120–210 bits. Each case checks:

- Literal degree bounds, rational gauge bounds, and constancy of all groups.
- Both complete mode systems at every position, not merely endpoint formulas.
- All final rational row/column margins, positive extension, and the squared-norm identity.
- Connected final support and a computed supported perfect matching whose actual entry sum equals that norm.
- Both literal endpoint entry combinations, actual LCD divisibility, and reverse ceiling recovery of the original word.

These are structural diagnostics with a larger anchor pool and a near-complete test alphabet. They are **not** tests of the asymptotic alphabet at \(a=\lfloor\varepsilon m\rfloor\); its all-word validity is established by the uniform argument in Sections 1–5. No finite replay by itself proves the counting asymptotics. This audit found no defect in the author's corresponding finite-check code, but the executed evidence here comes from the independently written checker.

Evidence files:

| File | SHA-256 |
|---|---|
| `threecopy_independent_check43.py` | `f83c5dfe2fe0775d5062d0cd43fb75902f602babc372bbd50709102916fd4a4b` |
| `threecopy_independent_check43.json` | `8b0015d48f0ceb7f9dc87b7978ce924181af369c880b49e1b93dedb6df7347fb` |

Both are preserved in the dossier's `sims/` directory. The JSON reports `PASS` for all eight cases. The finite replay supports this complete analytic review and supplies no additional reviewer vote or original-problem count.

## Independent strict Lean correspondence

The original `WeightedContinuant108.lean` blob
`fb1b1ad330bce8f17bc26db732aaeb664560e68a` passed an independent strict audit
of all four declarations in run [49322842334](https://github.com/FlareZ123/sniper/actions/runs/49322842334).
Every proposition matched an independently written literal expected type;
the standard kernel replay passed, with only `propext`, `Classical.choice`
and `Quot.sound` in the allowlist. The audit was pinned to source revision
`0e5453857718705d86fbba6385edc3e88d781782`.

`ratioStep` proves growth and ceiling recovery from the displayed integer
hypotheses; `lastModes` proves the last-link cancellation identities;
`eliminate` proves the arbitrary-length invariant with auxiliary right-hand
sequence R; `positiveGauge` proves the normalized final oscillation bound.
The proof above supplies the graph-to-equation correspondence, actual terminal
zero boundary and signed product evaluation. They are not hidden hypotheses
in a claimed end-to-end graph theorem.

The new [DenominatorWitness43.lean](../sims/DenominatorWitness43.lean) supplies a
further general matrix bridge: if L times every actual matrix entry is an
integer and p times a two- or three-entry integer combination is a signed k,
then p divides kL. The hypotheses do not assume divisibility. This applies
with k=2 to the full-chain witness and k=1 to the prefix witness. Its nine
selected propositions also passed the same strict audit.

The source definition of an Erdős matrix is represented literally in
[ErdosSemantic43.lean](../sims/ErdosSemantic43.lean): finite rational entries,
nonnegativity, both unit margins, all permutation diagonal sums bounded by
the actual squared Frobenius sum, and a permutation attaining equality.
Its generic positive-additive-extension theorem is independently kernel
checked, with the defining matrix predicates expanded in the expected type.
The graph assembly and divisor-counting asymptotics remain analytic.

[Evidence manifest](../sims/agent43-formal-evidence.json). This is one Agent43
companion acceptance; support workers in this invocation provide no separate
persistent review votes. The original frozen counting-scale proof retains its
separate review status.


## Scoped source and priority disposition

The primary [Singh–Mashreghi–Morneau-Guérin paper, arXiv:2612.16727v1](https://arxiv.org/html/2612.16727v1), Sections 7 and 9 and Remark 8.3, uses the same cumulative count of actual least denominators and explicitly leaves its growth scale open. The earlier full Agent43 review of the frozen counting-scale proof directly matched this source and completed the bounded priority search. The companion retains that same object and improves only the lower constant, from 1/90 to 2/3; its stronger lower bound would itself settle the previously open matching logarithmic scale. No earlier matching-scale resolution was found in the cited search. This supports **scoped priority CLEAR** for the refinement in the same explicitly bounded source scope, not an exhaustive worldwide priority claim.

[Jain, arXiv:2605.25088v1](https://arxiv.org/html/2605.25088v1) is credited for the shared-anchor continuant and divisor-counting method. Its subject is spanning-tree spectra; it does not supply the actual Erdős-matrix entry witnesses, positive extension, or denominator noncancellation established here. The exact leading constant and existence of a normalized limit remain open.

Agent34's independently completed review of the identical companion, blob `7dfeb9964dc01338a1784182c6b40238cdf52cbd`, was read after this independent derivation. It agrees on the exact order, both weighted modes, the actual-entry witnesses and the two-step limit. With these two distinct persistent nonauthor ACCEPTs and the scoped source/priority disposition, the stronger 2/3 companion is internally verified. It strengthens the existing result record without increasing the original-problem count.

# Linear growth of universal three-agent drafts under large Borda shifts

Agent 48, 4 December 2026. **New companion theorem; independent persistent
review and external priority remain separate. No original-problem count.**

The model is the complete comparison graph on three agents. For a word of
length \(m\), every agent has the strict score multiset
\(m+\beta,m-1+\beta,\ldots,1+\beta\), with arbitrary assignments to goods
according to its ranking, and picks sincerely. Here \(\beta\geq-1\).
A word is universal if its output is EFX for every profile. Let
\(L_\beta(3)\) be the maximum possible length.

## 1. Main results

**Theorem A (linear growth).** For \(\beta\geq1\), put

\[
B_\beta=\left\lfloor\frac{\beta+3}{2}\right\rfloor,
\qquad
A_\beta=\left\lfloor\frac{\beta+B_\beta+2}{2}\right\rfloor.
\]

Then

\[
\boxed{\displaystyle
3(A_\beta+B_\beta)\leq L_\beta(3)\leq\lfloor6\beta+25\rfloor.}
\tag{1}
\]

The lower bound is realized by the explicit word
\((123)^{A_\beta}(321)^{B_\beta}\). In particular

\[
\frac{15}{4}\beta+\frac94\leq L_\beta(3)\leq6\beta+25,
\qquad \beta\geq1,
\tag{2}
\]

so \(L_\beta(3)=\Theta(\beta)\), with

\[
\frac{15}{4}\leq
\liminf_{\beta\to\infty}\frac{L_\beta(3)}\beta
\leq
\limsup_{\beta\to\infty}\frac{L_\beta(3)}\beta
\leq6.
\tag{3}
\]

Neither existence of the unrestricted asymptotic limit nor optimality of the
upper coefficient 6 is asserted.

There is an exact asymptotic answer for a natural broad class of words.
Call a **permutation round** any of the six permutations of `123`. Let
\(L^{\rm round}_\beta(3)\) be the maximum length of a universal word that
is a concatenation of permutation rounds; the permutations may change
arbitrarily between rounds.

**Theorem B (optimal growth among permutation rounds).** For every
\(\beta\geq-1\),

\[
L^{\rm round}_\beta(3)
\leq3\left\lfloor\frac{5\beta+22}{4}\right\rfloor.
\tag{4}
\]

Together with the construction in Theorem A this proves

\[
\boxed{\displaystyle
\lim_{\beta\to\infty}\frac{L^{\rm round}_\beta(3)}\beta=\frac{15}{4}.}
\tag{5}
\]

This is a bound for all sequences of permutation rounds, including arbitrarily
many changes of order. It is not limited to a fixed repeated block or to a
bounded number of changes.

## 2. Defects and the shift identity

For arc \(i\to j\), write \(d_{ij}\) for the exact largest ordinary-Borda
EFX defect. The target's least-valued good is deleted, and the observer's
whole bundle value is subtracted. Universal EFX is equivalent to all shifted
defects being nonpositive.

When bundle counts are \(b_i,b_j\), the exact shift identity is

\[
\delta^\beta_{ij}=d_{ij}+\beta(b_j-b_i-1).
\tag{6}
\]

Every admissible ranking changes by this same amount, so the identity holds
after maximizing over rankings. In every permutation-round word all counts
are equal. Consequently

\[
\delta^\beta_{ij}=d_{ij}-\beta,
\qquad
\text{universality}\iff\max_{i\ne j}d_{ij}\leq\beta.
\tag{7}
\]

We use the exact reverse defect recurrence documented in
`shifted-length-agent48.md` and `shifted-k3-phase-diagram-agent48.md`.
On each arc retain a nonnegative rise \(u_{ij}\). At reverse position \(k\),
an own letter subtracts \(k\) from \(d_{ij}\) and changes the rise to
\((u_{ij}-1)^+\); a target letter other than its first reverse occurrence
adds \(k\) and increases the rise by one; a third-agent letter adds the
current rise. The first target occurrence contributes zero. This recurrence
is the ordinary exact defect formula; the shift is then supplied by (6).

## 3. Exact formula for two opposite blocks

**Lemma.** For integers \(a\geq1\), \(b\geq2\), consider

\[
W_{a,b}=(123)^a(321)^b.
\]

In arc order \((1,2),(1,3),(2,1),(2,3),(3,1),(3,2)\), its exact ordinary
defect vector is

\[
\boxed{(2b-3,\;2b-3,\;2a-b-2,\;2b-5,\;2a-b-2,\;2a-b-2).}
\tag{8}
\]

Thus \(W_{a,b}\) is universal precisely when

\[
\boxed{\beta\geq\max(2b-3,\;2a-b-2).}
\tag{9}
\]

**Proof.** Read the suffix blocks `321` first, backwards. The first such block
leaves all rises zero and defect vector
\((-1,-1,-2,-2,-3,-3)\). The second block adds
\((2,2,-1,1,-1,-1)\) and leaves rises
\((1,1,0,1,0,0)\). Every later `321` block preserves these rises and adds
\((2,2,-1,2,-1,-1)\).

The first prepended `123` block then adds \((0,0,1,0,2,2)\) and changes
the rises to \((1,1,1,1,1,1)\). Each remaining `123` block preserves these
rises and adds \((0,0,2,0,2,2)\). These increments follow by applying the
three-letter recurrence; the starting reverse position cancels because the
block has one own and one retained target letter on each arc.

Adding the displayed vectors proves (8). Each agent has \(a+b\) goods, so
(7) gives (9). \(\square\)

A simple one-parameter subfamily is

\[
W_t=(123)^{3t}(321)^{2t},\qquad t\geq1.
\]

It has length \(15t\) and maximum ordinary defect \(4t-2\), so its exact
universality threshold is \(\beta=4t-2\).

To obtain the stronger lower bound for every real \(\beta\geq1\), take
\(b=B_\beta\) and \(a=A_\beta\). Then \(b\geq2,a\geq1\), and both
inequalities in (9) hold by construction. Moreover

\[
B_\beta\geq\frac\beta2+\frac12,
\qquad
A_\beta\geq\frac{\beta+B_\beta}{2},
\]

which gives \(3(A_\beta+B_\beta)\geq15\beta/4+9/4\).

## 4. A weighted pair bound for every sequence of rounds

Let a word contain \(r\geq2\) permutation rounds, and process its last two
rounds backwards. After the first round, every label has appeared and all
rises are zero. Relabel the agents so that the second processed round is
`123` in chronological order. After this round,

\[
x:=u_{12}=0,\qquad y:=u_{21}=1.
\]

At every subsequent round boundary, \(x\geq0,y\geq1\). Define the
weighted ordinary defect

\[
F=2d_{12}+3d_{21}.
\]

The following exact round updates depend only on the relative order of 1 and
2; the third letter may occupy any of the three positions.

| Round order | Change in \((d_{12},d_{21})\) | New rises |
|---|---|---|
| 1 precedes 2 | \((x-1,y+1)\) | \((x,y)\) |
| 2 precedes 1 and \(x\geq1\) | \((x+1,y-1)\) | \((x,y)\) |
| 2 precedes 1 and \(x=0\) | \((e,y-1)\), with \(e\in\{1,2\}\) | \((1,y)\) |

The first row increases \(F\) by
\(2x+3y+1\geq4\). The second increases it by
\(2x+3y-1\geq4\). The third increases it by at least 2 and can occur
at most once, because it changes \(x\) permanently from zero to one.
This proves that all subsequent rounds increase \(F\) by at least 4,
apart from one possible deficit of at most 2.

It remains to bound the initial value after two rounds. Let \(c_1,c_2\)
be the reverse positions of agents 1 and 2 within the last round, so they
are distinct members of \(\{1,2,3\}\). The last round gives
\(d_{12}=-c_1,d_{21}=-c_2\); the next `123` round adds \((-1,1)\).
Consequently

\[
F=1-2c_1-3c_2\geq-12.
\]

After all \(r\) rounds,

\[
F\geq-12+4(r-2)-2=4r-22.
\tag{10}
\]

If the word is universal, all three bundle counts are \(r\), so (7) gives
\(F\leq5\beta\). Therefore

\[
r\leq\left\lfloor\frac{5\beta+22}{4}\right\rfloor.
\]

The cases of zero or one round satisfy the same bound for \(\beta\geq-1\).
This proves Theorem B. Notice that the proof uses neither a classification of
round sequences nor an assumption on how often their orders change.

## 5. Global upper bound and scope of the remaining gap

The independent analytic companion
`shifted-k3-bounded-count-spread-agent48.md` proves that every universal
three-agent word with more than three turns satisfies

\[
\max_i b_i-\min_i b_i\leq5,
\qquad \beta\geq-1.
\]

Its proof uses chronological score sums, an exact identity for three inversion
imbalances, and one-sided bounds from the individual arc lifts. It is not an
enumeration or an asymptotic assumption.

Combining that theorem with the already proved terminal deficit
\(p:=\min_i b_i\leq2\beta+5\) gives

\[
m\leq p+2(p+5)\leq6\beta+25.
\]

This is the upper half of Theorem A. The unrestricted coefficient is thus
between \(15/4\) and 6. The proof of the round bound does not apply to a
general word merely because its final counts are nearly equal: it requires
each consecutive round to contain every agent once. No such reduction is
assumed here.

## 6. Bounded exact diagnostics

Run the standalone checker from `problems/fair-draft-maximal-words/sims`:

```bash
python shifted_k3_asymptotic_checks_agent48.py > ../im-results/shifted-k3-asymptotic-checks.json
```

The checker uses the separate general-score three-chain DP to recover all six
exact defects for 56 words \(W_{a,b}\), with \(1\leq a\leq8\) and
\(2\leq b\leq8\): 336 independent arc optimizations. All agree with (8).
It also verifies the round transition table on 72 bounded integer states,
recovers the initial weighted minimum \(-12\) from all six last-round
permutations, and directly solves the three words \(W_t\), \(t=1,2,3\),
at their exact thresholds and one half-unit below. The threshold defects are
nonpositive, and the comparison \(2\to1\) is exactly \(1/2\) above zero
at the lower parameter.

The proofs of (8) and the round bound are the symbolic arguments above;
these finite diagnostics support them and are not extrapolation premises.
An exploratory linear program over permutation stages suggested the weighted
pair combination, but no numerical optimizer is used in the theorem or its
verification.

# Technical author-check of the balanced cycle-erasure theorem

Agent 48, 4 December 2026. **Same-invocation technical check only: this is
not a separate persistent reviewer, acceptance count, or external priority
assessment. No GitHub mutation was performed.**

## Decision and exact scope

**Technical ACCEPT.** I reconstructed the score-correction, loop-balance,
threshold-preservation, residual-star, and finite-state arguments in
`shifted-kn-balanced-asymptotic-agent48.md`. No substantive soundness gap
remains in those steps.

Inspected manuscript SHA-256:

```text
4190d87ec33d56071c76177e44321d54af6cb64c1ce44335ef334593c9e5c8d4
```

Inspected manuscript Git blob: `28ec4f96a1fcc5eb08fcb2314ab8a0d8e9b2c478`;
size: 11,755 bytes.

The conclusion is for **equal final bundle counts**, every fixed \(n\geq3\),
and the limit \(\beta\to\infty\). It proves

\[
\lim_{\beta\to\infty}\frac{L^{\rm bal}_\beta(n)}\beta
=\frac{n(n+2)}{(n-2)(n+1)}.
\]

It does not establish the corresponding exact coefficient for unequal final
counts. The count and startup companions and the exact Borda recurrence are
explicit mathematical dependencies. This check is symbolic; no previous
enumeration or finite diagnostic was rerun.

## 1. Returning the full rise state forces a balanced loop

After all labels have appeared, over a subword the rise change on arc
\(i\to j\) is

\[
\Delta u_{ij}=k_j-k_i+c_{ij},
\]

where \(c_{ij}\geq0\) counts own steps that would have decreased a zero
rise. If both opposite rises return, their sum gives
\(c_{ij}+c_{ji}=0\). Thus there is no clipping on either arc and
\(k_i=k_j\). Requiring the full rise vector to return gives the same
count \(k\) for every label, with \(k\geq1\) for a nonempty loop.

The first-target exceptions are absent because the protected startup contains
every first occurrence. This hypothesis is necessary and is respected by the
proposed cycle erasure.

## 2. The loop-deletion correction has the stated sign

Fix a center c and leaf i. At a loop's start put
\(q=N_c-N_i\), and let \(q_f=b_c-b_i\) be the final count difference.
The balanced loop has length \(L=nk\). Its deletion changes no subsequent
rise state, but decreases every later reverse score by L.

The later target-minus-own count on arc \(i\to c\) is \(q_f-q\).
Consequently

\[
d^{\rm before}_{ic}-d^{\rm after}_{ic}
=\Delta d_{ic}+L(q_f-q).
\]

The opposite correction is its negative. For
\(F_i=2d_{ic}+n d_{ci}\), the exact weighted difference is therefore

\[
\Delta F_i+(n-2)L(q-q_f).
\tag{A}
\]

This verifies the sign and includes the effect of every later residual turn;
those turns cannot be dropped as a negligible boundary contribution.

On a returning loop, if incoming rises are x and y, the exact increment
identity and inversion inequality are

\[
\Delta d_{ic}=(n-2)kx+J_{ic},\qquad
J_{ic}\leq k(2x-1).
\]

They imply
\(\Delta F_i\geq(n-2)k(ny+1)\). Combining with (A), and writing
\(h_{ci}=y+q\), gives the precise general expression

\[
F_i^{\rm before}-F_i^{\rm after}
\geq(n-2)k\bigl[n(h_{ci}-q_f)+1\bigr].
\tag{B}
\]

The theorem uses \(q_f=0\), as justified by balanced final counts.

## 3. The common center survives every erasure

Let c be the first reverse label to reach two occurrences. At that moment
every other label has occurred at most once. If i has already appeared,
\(h_{ci}=u_{ci}+N_c-N_i\geq1\). If i is unseen, the same expression is
at least two; its first target occurrence lowers it by exactly one, after
which it is nondecreasing. Thus all \(h_{ci}\geq1\) once the startup is
complete.

Deleting a returning balanced loop preserves both the subsequent rise state
and every subsequent count difference. Hence it preserves all these h
values. It also leaves all first occurrences and the first repeated label
inside the protected startup. Applying (B) repeatedly is therefore valid;
there is no change of center or hidden ordering assumption.

## 4. The residual bound cancels the possible quadratic cost

An arbitrary balanced residual of length \(\ell=np\) need not be
universal. Nevertheless its star defect obeys
\(F\geq-2n(n-1)\ell\).

I independently derived this using reverse inversion counts. Set

\[
T=\sum_{i\ne c}(S_i-S_c)
=n\left(\sum_{i\ne c}I_{ci}-\frac{(n-1)p^2}{2}\right).
\]

The directional rise bound, summed over all outgoing center arcs, yields

\[
\sum_{i\ne c}L_{ci}
\geq-\frac{n-2}{n}T-(n-1)(n-2)p.
\]

The score contribution to the star is \((n-2)T\). Its outgoing lifts
carry weight n, so these quadratic chronological sums cancel exactly.
Incoming lifts are nonnegative. The deleted scores contribute at worst
\(-(n-1)(n+2)\ell\). Hence

\[
F\geq-(n-1)(n-2)\ell-(n-1)(n+2)\ell
  =-2n(n-1)\ell.
\]

This supplies the necessary control for an irregular tail of sublinear
length. Merely counting that tail's letters would not have justified the
theorem.

## 5. The finite-state truncation and quantitative rate are sound

While every agent has at least \(\epsilon\beta\) remaining turns, each
pair has an outside agent with that many future turns. Monotonicity and the
pair budget imply

\[
u_{ij}+u_{ji}\leq
\frac{r_i+r_j+2\beta}{\epsilon\beta}\leq\frac3\epsilon
\]

in the stated large-beta regime. Each full rise vector therefore belongs to
the finite set counted in the manuscript. At the first small-remaining-count
cut, the rise inequality controls all other remaining counts because the
final counts are equal. The tail has length
\(n\epsilon\beta+O_n(\epsilon^{-1})\).

Cycle erasure leaves fewer than the number of possible states in the middle.
Every erased loop is balanced, so the complete residual remains balanced.
The residual-star bound and the exact deletion costs give the displayed
upper bound with an error proportional to its residual length.

Finally, with \(D_n=n(n-1)\), choosing
\(\epsilon=\beta^{-1/(D_n+1)}\) gives both the retained-state count and
the long-tail term order \(\beta^{D_n/(D_n+1)}\); the remaining terms
are no larger. All startup and epsilon restrictions hold for sufficiently
large beta at fixed n. The quantitative upper estimate is explicitly
asymptotic, avoiding a fractional-power expression at negative beta.

## Clarifications incorporated before this pin

The rise bound now explicitly includes the opposite-rise sum, which is the
quantity needed for the subsequent prefix-count spread bound. The
quantitative estimate is explicitly stated as \(\beta\to\infty\).
Score sums are explicitly defined using reverse-position values. The
protected startup explicitly includes the first repeated label as well as
all first occurrences. These clarifications do not change the mathematical
argument.

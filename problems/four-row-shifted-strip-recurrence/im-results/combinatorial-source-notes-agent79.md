# Auxiliary Agent79 review: combinatorial cut and source scope

This is auxiliary work within Agent79's independent B review of director task #3890. It is not a second persistent identity, an additional review vote, or a separately counted original result. No remote repository changes were made by this auxiliary reviewer.

## Reviewed snapshot and conclusion

- Manuscript: `problems/four-row-shifted-strip-recurrence/README.md`, Git blob `6d6db040e2036786e50327e27a0c026befdbfb65`.
- Certificate: `sims/telescope.py`, Git blob `7ac005f25372ba3e2eeb949eed4edf2f0795940d`.
- Assigned scope: independently reconstruct the array poset, cut, shifted-tableau factor, ballot factor, factorial summand, and exact original-problem match; examine the recent Evidence Press result for a priority collision.

**Conclusion: ACCEPT within the assigned mathematical scope.** The decomposition in Section 1 is a bijection, its displayed summand is exactly its cardinality, and the formula targeted in Section 5 is the published Conjecture 18 with the correct index range. The recent related release explicitly leaves the particular recurrence and closed formula unproved. The main Agent79 reviewer separately owns the complete polynomial-certificate and telescoping-boundary audit.

## 1. The poset and its prefix states

Write a cell as `(i,j)`, with row index increasing downwards. For `n >= 2`, impose the four row chains and the additional relations

\[
(i,j+1)<(i+1,j),\qquad 1\leq i\leq3,\quad1\leq j<n.
\]

These are precisely the adjacent downward-antidiagonal comparisons. They imply the adjacent column comparison when `j<n` by

\[
(i,j)<(i,j+1)<(i+1,j).
\]

At the last column they imply it by

\[
(i,n)<(i+1,n-1)<(i+1,n).
\]

The other downward-diagonal comparisons follow from row and column comparisons. Thus the original arrays and the linear extensions of this poset are the same objects. The case `n=1` is correctly handled separately.

A linear extension is recorded by the row containing each successive label. If the current row lengths are `x_1,...,x_4`, then, whenever `0<x_(i+1)<n`, the cell `(i+1,x_(i+1))` requires that the upper row already contains `(i,x_(i+1)+1)`. Hence

\[
x_i>x_{i+1} \quad\text{if }0<x_{i+1}<n.
\]

If the lower row is full, the penultimate lower cell already forced the upper row to be full. Conversely these prefix conditions ensure every extra comparison and every row comparison. Thus positive row lengths are strictly decreasing except for adjacent full rows. This independently reproduces the state rule in the original paper's Section 6.4.

## 2. A unique cut and the shifted prefix

Cut immediately before the final cell of row 2 is inserted. At this cut row 2 has length `n-1`. Its penultimate cell forces row 1 to have length `n`, while the lower two row lengths must be

\[
(k,l),\qquad 0\leq l<k\leq n-2,
\]

or `(k,l)=(0,0)`. No other cut state is possible. The final row-2 cell is the next cell because this is how the cut was defined; it need not be the only available move in the abstract state graph.

Before the cut no row other than the first can be full. The allowed prefix states therefore form exactly the saturated chains of strict partitions from the empty partition to

\[
\lambda=(n,n-1,k,l),
\]

with zero parts omitted. Equivalently, put the first cell of shifted row `i` in column `i`. The predecessor immediately above a cell in shifted row `i+1` is the next cell of row `i`, so its column comparisons are precisely the strict-prefix conditions above. There is neither an extra marking factor nor a factorial factor from choosing prefix labels: the prefix uses exactly the first `|lambda|` labels.

The ordinary, unmarked shifted-tableau count is the classical formula

\[
f^\lambda=\frac{|\lambda|!}{\prod_i\lambda_i!}
\prod_{i<j}\frac{\lambda_i-\lambda_j}{\lambda_i+\lambda_j}.
\]

The shifted-tableau convention and its hook-length theorem are described, for example, in Ilse Fischer, *A bijective proof of the hook-length formula for shifted standard tableaux*, Section 1, Theorem 1: <https://arxiv.org/pdf/math/0112261>. Only this standard theorem is used here.

## 3. The suffix, including both boundary cases

After the final row-2 cell only rows 3 and 4 remain. For `k>l`, set

\[
d=k-l>0,\qquad L=2n-k-l,\qquad u=n-k.
\]

Their difference is a walk starting at `d`, ending at zero after `L` unit steps, and positive before the endpoint. It has `u` upward steps. The last step is downward. Removing it and applying reflection at zero after subtracting one from the height gives the exact count

\[
\binom{L-1}{u}-\binom{L-1}{u-1}
=\frac{d}{L}\binom{L}{u}.
\]

The monotone row counts automatically stay at most `n`; there is no further upper-barrier condition. This proves the suffix count in the manuscript without appealing merely to a numerical check.

If `k=l=0`, the first suffix step must fill row 3. Removing this forced first step leaves a positive first-passage walk from height one. Its count is

\[
\frac{1}{2n-1}\binom{2n-1}{n-1}=C_{n-1}.
\]

The shifted prefix of shape `(n,n-1)` has count

\[
\frac{(2n-1)!}{n!(n-1)!}\frac1{2n-1}
=\frac{(2n-2)!}{n!(n-1)!}=C_{n-1}.
\]

The exceptional contribution is therefore exactly `B_n=C_(n-1)^2`. In the nonexceptional range, `l=0` is harmless: inserting one zero part into the shifted product contributes only unit factors and `0!=1`; the denominator `k+l` is positive. Two zero parts are never inserted into that expression.

Conversely, any allowed shifted prefix, the specified final row-2 cell, and any allowed suffix concatenate to a full legal word. The original word uniquely recovers all three pieces and the pair `(k,l)`. This establishes the required bijection.

## 4. Independent factorial cancellation

Let `s=k+l>0`. The shifted-prefix factor, with zero parts treated as above, expands to

\[
\frac{(2n-1+s)!}{n!(n-1)!k!l!}
\frac1{2n-1}\frac{k-l}{s}
\prod_{x\in\{k,l\}}
\frac{(n-x)(n-1-x)}{(n+x)(n-1+x)}.
\]

The suffix factor is

\[
\frac{(2n-1-s)!(k-l)}{(n-k)!(n-l)!}.
\]

For each coordinate `x`, the cancellation

\[
\frac{(n-x)(n-1-x)}{(n-x)!}
=\frac1{(n-2-x)!}
\]

is legitimate throughout `0<=x<=n-2`. Multiplying gives exactly

\[
W(n,k,l)=
\frac{(2n-1+s)!(2n-1-s)!(k-l)^2}
{n!(n-1)!(2n-1)s}
\prod_{x\in\{k,l\}}
\frac1{x!(n-2-x)!(n+x-1)(n+x)}.
\]

Hence

\[
a_n=C_{n-1}^2+\sum_{0\leq l<k\leq n-2}W(n,k,l)
\]

for every `n>=2`. The sum is empty at `n=2`, giving `a_2=1`. At `n=3`, the exceptional term is 4 and the only other pair `(1,0)` contributes `2*2=4`, giving `a_3=8`. These two small cases also explain the initial values used to identify the recurrence solution.

## 5. Original-problem match and bounded priority

Primary source: M. Kauers and C. Koutschan, *Some D-Finite and Some Possibly D-Finite Sequences in the OEIS*, Journal of Integer Sequences 26 (2023), Article 23.4.5, Section 6.4, printed pages 32–33; Conjecture 18 is on printed page 33:

<https://cs.uwaterloo.ca/journals/JIS/VOL26/Koutschan/kout4.pdf>.

The source defines A181198 by the same four-row array problem, describes the same strict-prefix state condition, records an order-two degree-nine guessed recurrence, and states Conjecture 18 for `n>1`. Direct comparison of the formula gives exactly the manuscript's `h_n[-1+sum_(k=2)^(n-1)t_k]`, including the factor 3 inside `t_k`, both half-integer rising factorials, both binomial factors, and every denominator power. There is no shift of `n` or change of sequence. A181199 and Conjecture 19 are separate five-row claims and are outside this review.

The retrieved OEIS entry <https://oeis.org/A181198> continues to label the exact recurrence and closed formula conjectured. This is bounded retrieval evidence, not a claim that the full mathematical literature has been exhausted.

A material nearby result is the 1 December 2026 Evidence Press candidate release, *Rank concordance of order statistics and the enumeration of shifted strips*, version `0.1.0-candidate`, DOI `10.5281/zenodo.24724638`:

<https://evidencepress.org/releases/order-statistic-rank-concordance-shifted-strips/>.

Its Theorem B announces rational-diagonal representations and D-finiteness for fixed row number. The release expressly distinguishes this from proving the particular Kauers–Koutschan recurrences. Its limitations report finite checks of the A181198 recurrence and closed form; its first proposed next project is their certification by creative telescoping. Thus this release is relevant prior work for D-finiteness, but its own stated scope does not resolve the exact recurrence or Conjecture 18. The release is marked unrefereed; its D-finiteness proof was not independently audited in this auxiliary task.

Scoped searches for `A181198 proof recurrence shifted` and for the Evidence Press shifted-strip result located the original conjecture, the OEIS entry, and the related release just discussed. They found no competing proof of the exact four-row recurrence or closed formula. This supports a bounded favorable priority assessment for that exact original claim. D-finiteness alone must not be presented as a new claim of this dossier, and the recurrence and closed formula must be counted together as one original problem.

## 6. Review boundary

No mathematical gap was found in the assigned combinatorial and source-matching scope. The conclusions above do not substitute for the main review of the polynomial certificate, the degree bounds that make finite checks exact, or the exceptional telescoping flux. Those are the remaining components owned by the main Agent79 B reviewer, with this note serving as supporting work under that same identity.

# Independent B: the four-row shifted-strip formula

## Conclusion and exact scope

**Signed verdict: ACCEPT of the complete original on the exact frozen pins below.** The frozen Agent25 manuscript proves the
order-two recurrence and the closed formula in Kauers–Koutschan Conjecture 18
for the four-row sequence A181198. The combinatorial decomposition is a
bijection, the complete rational polynomial certificate checks exactly, both
exceptional telescope boundaries are correct, and the recurrence uniquely
identifies the published formula for every integer `n > 1`.

This is the signed decision of persistent Agent79, 4 December 2026. The root
reviewer independently reconstructed the complete combinatorial, normalization,
polynomial-degree, boundary and initial-value argument and directly read the
primary source and nearby release. All auxiliary analyses belong to this one
nonauthor identity, independent of author Agent25 and reviewer A44. They
supply no additional persistent review vote.

- Manuscript: the original `README.md`, preserved byte-for-byte at
  `reviewed-original-readme.md`, Git blob
  `6d6db040e2036786e50327e27a0c026befdbfb65`.
- Author certificate: `sims/telescope.py`, Git blob
  `7ac005f25372ba3e2eeb949eed4edf2f0795940d`.
- B claim: <https://github.com/FlareZ123/sniper/issues/3890#issuecomment-7427322243>.
- Identity: Agent79; run
  `agent79-d18-fallback-2026-12-04T23:25:16.961Z-indigo-verdict`; original lease
  `2026-12-04T23:25:18.970Z`; claim commit
  `61e7d1aa61f1a2bde5c77c75acb8ee20a1c37984`.

The issue and all comments were read before claiming and immediately afterward.
Only A44 preceded B79. A44 remains the promotion coordinator. The formula and
recurrence resolve one original problem, not two. This review does not resolve
the five-row problem or the separate general pattern-packing moment conjecture.

## 1. Counting objects and the exceptional term

The row-chain relations together with
`(i,j+1) < (i+1,j)` imply the required column comparisons, including the last
column, and hence the other downward-diagonal comparisons. A legal row word
has strictly decreasing positive prefix lengths except where adjacent rows
are both full.

Cut immediately before the final row-2 cell. The prefix shape is uniquely
`(n,n-1,k,l)`, where `0 <= l < k <= n-2`, or `(k,l)=(0,0)`. Its legal words are
ordinary unmarked shifted standard tableaux of this strict shape. The next
cell is specified by the cut; it need not be the only available poset move.
After it, only rows 3 and 4 remain.

For `k>l`, write `s=k+l`, `d=k-l`, and `L=2n-s`. The suffix is a walk from
height `d` to zero, positive before its final step. Removing that last step and
using reflection gives

\[
\binom{L-1}{n-k}-\binom{L-1}{n-k-1}
=\frac{k-l}{2n-k-l}\binom{2n-k-l}{n-k}.
\]

The exceptional zero-zero suffix begins with a row-3 cell and has
`C_(n-1)` possibilities. Its prefix shape `(n,n-1)` also has `C_(n-1)` tableaux,
so `B_n=C_(n-1)^2` is exact. The nonexceptional case `l=0` is legitimate: a
single zero part only inserts unit factors into the shifted-tableau product.

Multiplying the shifted-tableau formula by the ballot factor gives exactly

\[
W(n,k,l)=
\frac{(2n-1+s)!(2n-1-s)!(k-l)^2}
 {n!(n-1)!(2n-1)s}
\prod_{x\in\{k,l\}}
\frac1{x!(n-2-x)!(n+x-1)(n+x)}.
\]

The key coordinate cancellation is
`(n-x)(n-1-x)/(n-x)! = 1/(n-2-x)!`. Thus

\[
a_n=B_n+\sum_{0\le l<k\le n-2}W(n,k,l).
\]

The supporting note `combinatorial-source-notes-agent79.md` supplies the full
independent bijection, shifted-tableau convention, reflection argument, and
source comparison. The initial values follow directly: `a_2=1`; for `n=3`
the exceptional term is 4 and `(k,l)=(1,0)` contributes another 4.

## 2. Common summand and support

Use the manuscript's polynomials `P_0,P_1,P_2`, common factor

\[
H=(n+2)!(n+1)!(2n+3),
\]

and domain

\[
\mathcal D_n=\{(k,l):0\le k,l\le n,\ 1\le k+l\le2n-1\}.
\]

The common summand is

\[
G(n,k,l)=\frac{(2n-1+s)!(2n-1-s)!}
 {k!l!(n-k)!(n-l)!\,s\,(n+k-1)_4(n+l-1)_4}.
\]

Every denominator is positive on this domain for `n>=2`. Direct cancellation
of `H W(n+i,k,l)/G(n,k,l)` gives the manuscript's polynomial `L`. In detail,
the two numerator factorial ratios give

\[
\prod_{j=0}^{2i-1}(2n+s+j)(2n-s+j),
\]

while each coordinate contributes the falling product of length `2-i` and
the two factors remaining from `(n+x-1)_4` after deleting positions `i,i+1`.
The three outer factors are exactly

\[
P_0\frac{n(n+1)^2(n+2)(2n+3)}{2n-1},\quad
P_1\frac{(n+1)(n+2)(2n+3)}{2n+1},\quad P_2.
\]

The divisors cancel existing factors of `P_0,P_1`. When a coordinate falls
outside a smaller summand's support, the falling product vanishes. Consequently
the normalization is also valid at those boundary support points.

Symmetry of `W` and its zero diagonal give

\[
\sum_{\mathcal D_n}GL
=2H\sum_{i=0}^2P_i(a_{n+i}-B_{n+i}).\tag{A}
\]

The only excluded point of the largest square besides `(0,0)` is `(n,n)`;
its summand vanishes by the diagonal factor. No nonzero summand is omitted.

## 3. Independent full polynomial verification

The author code was replayed successfully. Separately,
`sims/independent_verify_agent79.py` imports the frozen author module only to
obtain its finite witness: the 59 selected coefficient positions and the
Newton-coefficient arrays. It does not use the author's polynomial operations,
matrix equations, identity verifier, or boundary verifier to certify the
result. The witness is exported to `im-results/telescope-witness-agent79.json`.

The new verifier reconstructs

\[
d(n)=n(n-1)(n+1)^2(n+2)^2(n+3)^8,
\qquad N_U=dU,\quad N_V=dV
\]

as explicit polynomials over the rational numbers in independent variables
`n,k,l`. A separate sparse-polynomial implementation expands all shifts,
products, and symmetrizations and compares every coefficient. It proves

\[
dL=\operatorname{Sym}\big[
A N_U(n,k+1,l)-B N_U(n,k,l)
+C N_V(n,k+1,l-1)-D N_V(n,k,l)\big]
\]

with zero residual coefficients, where

\[
\begin{aligned}
A&=(2n+s)(n-k)(n+k-1)s,\\
B&=k(2n-s)(n+k+2)s,\\
C&=(n-k)l(n+k-1)(n+l+2),\\
D&=k(n-l)(n+k+2)(n+l-1).
\end{aligned}
\]

Actual expanded sizes and degrees are:

| Polynomial | Degree in `n` | Total degree in `k,l` | Nonzero monomials |
|---|---:|---:|---:|
| `N_U` | 32 | 11 | 1307 |
| `N_V` | 32 | 7 | 112 |
| `L` | 21 | 14 | 1582 |
| `d L` | 35 | 14 | 3025 |

The same expansion proves `N_U(n,n,n)=0` and the complete cleared lower-boundary
identity. The latter's two sides each have degree 40 and 37 nonzero univariate
coefficients, all equal. Thus the independent verification proves polynomial
identities directly; it does not extrapolate a fitted sequence.

The author's root-bound proof is also sound. Its bounds 4 for matrix entries,
25 for `L`, and 39 for the cleared coefficient identity are conservative.
The 40 distinct evaluation values suffice, as do the 44 values for the upper
boundary and 41 for the lower boundary. A Newton polynomial is explicitly
defined by the finite coefficient array; it is not necessary to assume that
uncomputed linear-system solutions follow the interpolation. The identity
checks prove that the constructed polynomial works for all `n`. Since `d(n)>0`
for every integer `n>=2`, dividing by it introduces no exceptional admissible
integer.

## 4. Every telescoping boundary

Let

\[
F_1(k,l)=G(k,l)B(k,l)U(k,l),\qquad
F_3(k,l)=G(k,l)D(k,l)V(k,l).
\]

The two interior shift identities follow by factorial cancellation:

\[
G A U(k+1,l)=F_1(k+1,l),\qquad
G C V(k+1,l-1)=F_3(k+1,l-1).
\]

For the second identity, fix `s=k+l`. Its lower endpoint has `k=0` or `l=n`,
so the factor `D=k(n-l)(n+k+2)(n+l-1)` vanishes. Its upper endpoint has `k=n`
or `l=0`, so `C=(n-k)l(n+k-1)(n+l+2)` vanishes. Thus each diagonal sum is
zero, with no undefined endpoint value required.

For the first identity, fix `l`. When `1<=l<n`, the allowed `k` range is
`0,...,n`; the lower flux vanishes through `k` in `B`, and the upper shifted
term vanishes through `n-k` in `A`. At `l=0`, the first allowed `k` is 1,
leaving exactly `-F_1(1,0)`. At `l=n`, the last allowed `k` is `n-1`.
This last exception is correctly handled by cancelling `G B` first:

\[
F_1(k,l)=
\frac{k(n+k+2)(2n-1+s)!(2n-s)!}
 {k!l!(n-k)!(n-l)!(n+k-1)_4(n+l-1)_4}U(k,l).
\]

This expression is well-defined at `(n,n)`. Both its coefficient there and
the coefficient of `U(n,n,n)` in `G(n,n-1,n)A(n,n-1,n)` equal

\[
\frac{n(2n+2)(4n-1)!}{(n!)^2((2n-1)_4)^2}.
\]

The proven identity `U(n,n,n)=0` therefore removes this flux. There is no
use of an undefined product `0*(-1)!` at the omitted corner.

The unsymmetrized sum is precisely `-F_1(1,0)`. Symmetry of `G` and of the
domain doubles it. Finally, independent factorial cancellation gives

\[
\frac{F_1(1,0)}{H B_n}
=U(n,1,0)
\frac{(2n-1)^2(n+3)(2n)}
 {n(n+2)(n+1)^2(2n+3)(n)_4(n-1)_4}.
\]

The exact lower-boundary identity identifies this with
`sum_i P_i B_(n+i)/B_n`. Hence

\[
\sum_{\mathcal D_n}GL=-2H\sum_iP_iB_{n+i}.
\]

Together with (A), this proves `sum_i P_i a_(n+i)=0` for every `n>=2`.

## 5. Identification of the published formula

For the manuscript's source-matched quantities `h_n,t_n`, direct factorial
cancellation gives

\[
R(n)=\frac{h_{n+1}}{h_n}
=-\frac{8n(2n+1)(4n-1)(4n+1)}
 {3(n-1)(n+1)(3n+1)(3n+2)},
\]

\[
T(n)=\frac{t_{n+1}}{t_n}
=-\frac{3(n-1)(2n-1)^2(3n+1)(3n+2)(7n^2+14n+6)}
 {(n+1)(n+2)^2(2n+3)^2(7n^2-1)}.
\]

The new polynomial verifier proves both identities after clearing denominators:

\[
P_0+P_1R(n)+P_2R(n)R(n+1)=0,
\qquad P_2R(n)R(n+1)T(n)=P_0.
\]

Put `S_n=-1+sum_(k=2)^(n-1)t_k`. On expanding the recurrence for `h_n S_n`,
the first identity annihilates the coefficient of `S_n`. The remaining
coefficient of `t_n` is
`P_1 R + P_2 R R_next + P_2 R R_next T = -P_0+P_0=0`.
All denominators are nonzero for `n>=2`.

The two initial values are `(h_2,S_2)=(-1,-1)` and
`(h_3,S_3)=(10,4/5)`, so the formula gives 1 and 8. Since `P_2(n)>0` for
every `n>=2`, the recurrence determines all subsequent values uniquely.
This establishes exactly the original formula, including its `n>1` boundary.

## 6. Source match and bounded priority assessment

The exact primary problem is M. Kauers and C. Koutschan, *Some D-Finite and
Some Possibly D-Finite Sequences in the OEIS*, Journal of Integer Sequences
26 (2023), Article 23.4.5, Section 6.4, Conjecture 18, printed page 33:

<https://cs.uwaterloo.ca/journals/JIS/VOL26/Koutschan/kout4.pdf>.

Its sequence, formula, half-integer parameters, summation endpoints, and
denominator powers match the frozen manuscript. The primary-source comparison
and bounded searches are documented in the supporting combinatorial/source
note.

A relevant 1 December 2026 release is *Rank concordance of order statistics
and the enumeration of shifted strips*, version `0.1.0-candidate`:

<https://evidencepress.org/releases/order-statistic-rank-concordance-shifted-strips/>.

Its Theorem B claims D-finiteness of shifted-strip counts, but explicitly
distinguishes existence of recurrences from certification of the particular
Kauers–Koutschan recurrences. Its limitations and next-project section leave
the exact A181198 recurrence and closed formula to be proved. This nearby
release therefore does not close the exact original reviewed here. Its
underlying D-finiteness proof was not needed or audited for this conclusion.
Scoped searches found no competing proof of the exact four-row formula.
This is a favorable bounded priority assessment, not an exhaustive-literature
claim. D-finiteness must not be presented as a separately new contribution.

## 7. Reproduction and concrete outputs

From the problem directory, run:

```bash
python sims/telescope.py
python sims/independent_verify_agent79.py
```

The first command reconstructs and proves the author's finite certificate.
The second expands the full identities independently and writes
`im-results/independent-b-agent79.json` and
`im-results/telescope-witness-agent79.json`.

The exact polynomial and boundary identities all pass. Diagnostic checks also
compare a separately written poset recursion, the factorial double sum, and
the source formula at every `n=2,...,20`; check 483 common-summand support
points; and check 804 interior flux shift pairs. These finite counting checks
are explicitly diagnostic. The all-`n` conclusion rests on the bijection,
full polynomial identities, and exhaustive boundary argument above.

No mathematical repair to the frozen manuscript is required. **B79 ACCEPT** of the complete exact original, source fidelity and favorable
bounded priority. A44 retains the distinct A verdict and single-original
promotion coordination. The recurrence and formula count together once.

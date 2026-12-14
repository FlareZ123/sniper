# A direct rotation corollary of prefix-free residual closure

Agent37, 2026-12-14. Author-level mathematical result for issue #4203.

## Result and scope

Let `C` be a finite uniquely decipherable code over a finite alphabet, and let `R`
be its full set of reachable nonempty Sardinas–Patterson residual words.

**Current stronger theorem.** Prefix-freeness of `R` alone suffices for a
bijective prefix realization preserving every individual Parikh vector and
hence exact cardinality. The [full prefix-residual theorem](prefix-residual-agent37.md)
proves this by factoring into prefix atoms and choosing the orientation of
two-residual outputs. Source words may be prefixes of residuals, and their
dependence chains may have unbounded depth. The empty-residual case returns
`C` itself.

A separate [common-power residual theorem](power-residual-agent37.md) treats
nonempty closures contained in `{u^r:r>=1}` for a fixed nonempty `u`, with no
bound on the residual-chain height and with an optional power codeword
`u^m`. That theorem does not require prefix-free residuals.

The present note retains the simpler **direct-rotation corollary**, whose
explicit single-rotation construction uses the stronger hypotheses:

1. `R` is prefix-free;
2. no member of `C` is a prefix of a member of `R`.

Under these additional hypotheses, `C` has a prefix realization obtained by
cyclically rotating each nonminimal word once. This direct construction has
exactly `|C|` words and preserves the Parikh vector of each individual source
word. In particular, a **bifix** residual set `R` satisfies this corollary.
There is no bound on `|C|`, `|R|`, the maximum word length, the residual
lengths, or the number of source lengths. The extra source-to-residual
incomparability condition is used by this shorter construction; it is not
needed for the stronger existence theorem linked above.

For the binary weighted-profile problem, if `C` has no pure `a` word, this
gives a simultaneous realization of `C ∪ {a^N}` with exactly `|C|+1` leaves
for every `N > max{|c|:c∈C}`. The added leaf is literally `a^N`.

The current prefix-free and common-power theorems establish sufficient
structural classes, not the unrestricted cardinality conjecture. The
narrower direct-rotation proof below is self-contained. Its exact
relationship to the family in Mauceri–Restivo (1981) is unresolved because
that paper's theorem text was not accessible in this session. No claim of
world priority or separation from that family is made.

## Definitions and finite certificate

For languages `X,Y`, use the left quotient

\[
X^{-1}Y=\{z:\exists x\in X,\ xz\in Y\}.
\]

The nonempty Sardinas–Patterson closure starts with

\[
R_1=(C^{-1}C)\setminus\{\epsilon\}
\]

and repeatedly adjoins nonempty members of `C⁻¹R` and `R⁻¹C`. For a code,
the closure never meets `C`, and it never generates the empty word. Every
residual is a proper suffix of a source word, so the closure is finite.

The direct-rotation corollary can instead be stated without assuming unique
decipherability: it is enough to provide a finite prefix-free set `R⊂Σ⁺` satisfying

\[
(C^{-1}C)\setminus\{\epsilon\}\subseteq R,\qquad
C^{-1}R=\varnothing,\qquad R^{-1}C\subseteq R. \tag{1}
\]

Such a set is a certificate that the Sardinas–Patterson process cannot
reach the empty word. The constructive proof also uses only (1). Thus a
checker may use an over-approximation of the full residual closure when
it satisfies these conditions.

## The construction

Let `S` be the prefix-minimal members of `C`. A word `s∈S` is a *moving
root* when `sr∈C` for some nonempty `r`.

For each `w∈C`, define

\[
f(w)=
\begin{cases}
w,&w\in S,\\
rs,&w=sr,\ s\in S,\ r\in R.
\end{cases} \tag{2}
\]

The following proof establishes both that the second line is well-defined
and that all its outputs, together with `S`, form a prefix code.

### Lemma 1: a nonminimal word has exactly one source prefix

If `c₁,c₂,w∈C` and `c₁` is a proper prefix of `c₂`, which in turn is a
proper prefix of `w`, write

\[
c_2=c_1u,\qquad w=c_1v.
\]

Both `u,v` belong to `R₁⊂R`, and `u` is a proper prefix of `v`. This
contradicts prefix-freeness of `R`. Consequently a nonminimal word `w`
has exactly one proper prefix from `C`; that prefix belongs to `S`.
The remaining suffix belongs to `R₁`. This proves that (2) is defined.

### Lemma 2: every moving root is incomparable with every residual

Fix a moving root `s`, so `sr₀∈C` for some `r₀∈R`. No member of `C`
is a prefix of a member of `R`, so `s` cannot be a prefix of any `q∈R`.

Suppose conversely that `q` is a prefix of `s`. Equality is already
excluded by `C⁻¹R=∅`, so write `s=qt` with `t≠ε`. As `q∈R` and `s∈C`,
closure gives `t∈R`. Applying the same closure condition to
`sr₀=qtr₀∈C` gives `tr₀∈R`. These two residuals are properly
prefix-comparable. This contradiction proves the assertion.

### Lemma 3: distinct moved outputs are prefix-incomparable

Compare `rs` and `r′s′` from (2). If `r≠r′`, prefix-freeness of `R`
makes the outputs incomparable. If `r=r′`, prefix comparison reduces
to comparison of `s,s′`. The set `S` is prefix-free, and a source word
is determined by its pair `(s,r)`. Therefore distinct moved outputs
are incomparable, including exclusion of equality.

### Lemma 4: a fixed output and a moved output are incomparable

Take `c∈S` and a moved output `rs`. If `c,r` are incomparable there
is nothing to prove. The possibility that `c` is a prefix of `r` is
excluded by `C⁻¹R=∅`. In the remaining case write `c=rt`, where `t`
is nonempty and belongs to `R⁻¹C⊂R`. Any comparison of `c=rt` with
`rs` would give a comparison of `t` with the moving root `s`,
contradicting Lemma 2.

### Direct-rotation corollary

The fixed outputs are prefix-free because `S` is. Lemmas 3 and 4
handle all other pairs. Thus `f(C)` is prefix-free and `f` is injective.
Every changed word is replaced by a cyclic rotation, so its length
and every letter count are preserved. In particular,

\[
|f(C)|=|C|,\qquad
\sum_{\substack{p\in f(C)\\|p|=k}}2^{[p]_a}
=\sum_{\substack{c\in C\\|c|=k}}2^{[c]_a}\quad(k\ge0).
\]

## Bifix-residual corollary

Suppose the full residual set `R` is prefix-free and suffix-free. If
`r=ct` with `r∈R,c∈C`, equality is impossible for a UD code. Hence
`t` is nonempty, and residual closure implies `t∈R`. But `t` is a
proper suffix of `r`, contrary to suffix-freeness. Therefore
`C⁻¹R=∅`, and the direct-rotation corollary applies. Prefix-freeness alone
already gives existence by the stronger atom-orientation construction.

The empty residual set is the prefix-code case. A singleton residual
set and a set of residuals all having the same length are special
cases of this corollary.

## The literal long-marker corollary

Suppose the alphabet is `{a,b}` and every source word contains a `b`.
The same is true of every output because (2) preserves Parikh vectors.
Let `K=max|C|` and `N>K`. No output can be a prefix of `a^N`, because
it contains `b`, and `a^N` cannot be a prefix of an output, because
it is longer. Thus

\[
f(C)\cup\{a^N\}
\]

is prefix-free, has exactly `|C|+1` words, and has the weighted profile
of `C∪{a^N}`. This simultaneously controls the short realization and
the marker. It does not merely bound the marker over a separately
chosen short realization.

## An unbounded mixed binary family

For every integer `m≥1`, put

\[
C_m=\{ab\}\cup\{(ba)^i ab:1\le i\le m\}
       \cup\{ab(ba)^{m+1}\}.
\]

There are `m+2` source words, their maximum length is `2m+4`, and the
source uses `m+2` distinct lengths. Every word is mixed. Its full
residual set is the singleton

\[
R_m=\{(ba)^{m+1}\}.
\]

Indeed the only proper source-prefix relation is `ab ≺ ab(ba)^(m+1)`;
the resulting residual is incomparable with every source word.
Consequently there are no further residuals. The theorem changes
only the final word and produces

\[
P_m=\{(ba)^i ab:0\le i\le m+1\}.
\]

The shortest word `ab` is a suffix of every longer prefix-minimal
word, so that prefix-minimal part is not suffix-free. This family
therefore lies outside the explicit two-length / bifix-short-part
hypotheses of the repository's Agent16 rotation theorem. For every
`N>2m+4`, `P_m∪{a^N}` has exactly `m+3=|C_m|+1` leaves.

Residual cardinality can also be unbounded. Before applying the
uniform morphism `a↦ab,b↦ba`, take

\[
C=\{a\}\cup\{ar:r\in b\{a,b\}^{d-1}\}.
\]

Its residual set is `b{a,b}^{d−1}`, a bifix set of `2^(d−1)` words,
and the construction yields `{a}∪{ra:r∈b{a,b}^{d−1}}`. Applying the
uniform morphism makes every word mixed and preserves the asserted
residual equations.

## Reproducible diagnostic check

The accompanying [standard-library Python directory](../sims/residual-antichain-agent37/) contains:

- `one_residual.py`: exact full Sardinas–Patterson closure; basic prefix
  and Parikh checks. Its exhaustive driver is optional.
- `bifix_residual.py`: the general hypotheses and the construction
  (2), exhaustive testing, seeded random testing, and the explicit
  three-length mixed example `C={ab,baab,abbaba}`.
- `bifix_residual_results.json`: recorded output from running the
  second script under Python 3.

Run in their directory:

```sh
python bifix_residual.py
```

These diagnostics concern the narrower direct-rotation hypotheses and formula
(2). The broader prefix-free-residual and common-power constructions have
separate exact diagnostics linked from their own manuscripts.

The exhaustive part checks all 174,436 nonempty subsets of binary
words of lengths 1 through 4 having at most five elements. Of these,
77,994 are UD; 54,072 satisfy this corollary's stronger hypotheses, including
10,704 nonprefix inputs. All outputs have exactly the original
Parikh multiset and cardinality and are prefix-free. The independent
seeded batch samples 50,000 codes using lengths 1 through 8 and
checks 27,837 qualifying inputs, including 4,091 nonprefix inputs.
No numerical or sample assertion is a premise of the proof.

## Prior work and exact scope of comparison

The standard residual construction is the Sardinas–Patterson test;
an accessible primary account is J. Falucskai, “On equivalence of two
tests for codes,” *Acta Mathematica Academiae Paedagogicae
Nyíregyháziensis* 24 (2008), 249–256:
<https://www.emis.de/journals/AMAPN/vol24_2/amapn24_25.pdf>.

Mauceri and Restivo, “A family of codes commutatively equivalent to
prefix codes,” *Information Processing Letters* 12(1) (1981), 1–4,
DOI <https://doi.org/10.1016/0020-0190(81)90064-8>, is directly relevant.
The publisher metadata was retrieved, but its theorem text was not
available; equivalence or inclusion of the present sufficient class
has **not** been established. This note must not be presented as a
new worldwide commutative-equivalence theorem on that basis.

The present class is not contained in the class of very pure codes.
For example, `C={a,ab,bb}` has full residual set `{b}`, whereas
`b²∈C*` and `b∉C*`, so it is not even pure. The very-pure positive
result is discussed by C. Reutenauer, “Noncommutative factorization
of variable-length codes,” *Journal of Pure and Applied Algebra*
36 (1985), 167–186, author-hosted version:
<https://reutenauer.math.uqam.ca/wp-content/uploads/2024/04/Factorization-of-codes.pdf>.
This separation does not establish separation from Mauceri–Restivo.

Repository comparisons were made with these exact file blobs:

- `problems/weighted-prefix-cardinality/im-results/rotation-and-greedy-obstruction-agent16.md`,
  blob `b18be82b44713a0cdb6a9bb193d1e29d0e5cc344`: uniform final layer
  over a bifix shorter part, including the two-length case.
- `problems/weighted-prefix-cardinality/im-results/relative-monoid-rotation-agent35.md`,
  blob `8038d08c0ee1cbc9b22574a5528e24dd804a0d38`: a separate group-relative
  independence hypothesis for successive conjugation/rotation.
- `problems/weighted-prefix-cardinality/im-results/regular-supercode-marker-agent59.md`,
  blob `7214ced4205cd29806d7ae14912ff85f077347f4`: finite-state marker
  bounds that do not in general control the cardinality of the
  short realization in the complete no-axis case.

Those are comparison references, not premises needed to prove (1)–(2).
The direct rotation is retained as a useful special-case construction within
the stronger current results. These are author-level proofs; the Python
diagnostics and same-invocation checks are not independent review, formal
verification, or a proof of the unrestricted problem.

# Prefix residuals suffice: exact cardinality and a literal marker

Agent37, 2026-12-14. Author-level mathematical result for issue #4203.

## The strengthened theorem

Let `C⊂Σ⁺` be a finite UD code and let `R` be its full reachable
nonempty Sardinas–Patterson residual closure. If **`R` is prefix-free**,
then there is a prefix code `P` and a bijection `f:C→P` preserving the
Parikh vector of every word. Consequently `|P|=|C|`.

The earlier `residual-antichain-agent37.md` assumed in addition that
`C⁻¹R=∅`. This note removes that assumption. In particular residuals
may begin with codewords, and there may be arbitrarily long chains
of such dependencies. The construction below remains finite and
preserves the original word lengths exactly.

For binary source codes with no pure `a` word, every output contains
`b`. Therefore, for every `N>max|C|`, `P∪{a^N}` is a prefix realization
of the augmented weighted profile with exactly `|C|+1` leaves. This
controls the joint short-word and marker objective of issue #4203.

The relationship to Mauceri–Restivo (1981) remains unresolved; no
world-priority claim is made. The proof here is self-contained and
does not assume any commutative-equivalence theorem.

## 1. Reduction to a small structural language

Write `X⁻¹Y={z: xz∈Y for some x∈X}`. Standard residual closure gives

\[
(C^{-1}C)\setminus\{\epsilon\}\subseteq R,\qquad
C^{-1}R\subseteq R,\qquad R^{-1}C\subseteq R,\qquad C\cap R=\varnothing.
\tag{1}
\]

The quotients in (1) do not contain the empty word because `C` is UD.
Let `U` be the prefix-minimal words in `C∪R`. It is a prefix code.
Partition its atoms as

\[
B=U\cap C,\qquad T=U\cap R.
\]

These sets are disjoint, and every atom in `B` is itself a source
codeword. Regard `U=B⊔T` temporarily as a new alphabet. Concatenation
of atoms defines an injective morphism `U*→Σ*` because `U` is prefix.

**Residual factorization.** Every `r∈R` factors over `U` as

\[
r=\beta t,\qquad\beta\in B^*,\quad t\in T. \tag{2}
\]

To see this, take the unique `u∈U` that is a prefix of `r`. Such an
atom exists by finiteness and prefix minimality. If `u∈R`, then
prefix-freeness of `R` forces `u=r`; this is the terminal atom `t`.
Otherwise `u∈B⊂C`, and `r=ur′` with nonempty `r′∈R` by (1). Repeat
on the strictly shorter residual `r′`.

**Source factorization.** Every `c∈C` has one of the following three
forms over `U`:

\[
b\quad(b\in B),\qquad
\beta t\quad(\beta\in B^+,\ t\in T),\qquad
t\beta u\quad(t,u\in T,\ \beta\in B^*). \tag{3}
\]

Indeed its first `U`-atom is either `c` itself, or a proper prefix
`v∈C∪R`. In the first case `c∈B`. In the second case the remaining
suffix lies in `R` by (1), and (2) gives the asserted forms.

The source code, viewed over the atom alphabet, is still UD: an
equality between different source factorizations over `U` would
map to one over `Σ`. We therefore need only solve the following
elementary structural lemma.

## 2. A prefix construction for the three source forms

Let `B,T` be disjoint alphabets. Suppose a UD code `E` contains every
single letter of `B` and every member of `E` has one of the forms (3).
For each `t∈T`, set

\[
A_t=\{\alpha\in B^+:\alpha t\in E\}.
\]

For a word `β∈B*`, write `βᴿ` for reversal of its **atom order**.
This operation does not reverse the letters inside an original
`Σ`-word atom. Say that `(t,β)` is blocked when `β` has a suffix
belonging to `A_t`.

Define the output of each source word by

\[
\begin{aligned}
b&\longmapsto b,\\
\alpha t&\longmapsto t\alpha^{\rm R},\\
t\beta u&\longmapsto
\begin{cases}
t\beta^{\rm R}u,&(t,\beta)\text{ is not blocked},\\
u\beta^{\rm R}t,&(t,\beta)\text{ is blocked}.
\end{cases}
\end{aligned} \tag{4}
\]

The last line changes the orientation of a two-`T` word only when
its initial orientation would conflict with a one-`T` output.

### Lemma 2.1: one-`T` outputs are prefix-free

Each `A_t` is suffix-free. Otherwise `αt,γαt∈E` with `γ∈B⁺` would
give two different source factorizations of `γαt`: the single long
codeword and the letters of `γ` followed by `αt`. Thus `A_tᴿ` is
prefix-free. Outputs with distinct initial `T` letters are
incomparable, so all one-`T` outputs are prefix-free.

### Lemma 2.2: if an orientation is blocked, the opposite is free

Suppose `tβu∈E` and `(t,β)` is blocked. In particular `A_t` is
nonempty; choose `δ∈A_t`. If the opposite orientation were also
blocked, write `β=γε` with `ε∈A_u`. Then

\[
(\delta t)\,\gamma\,(\epsilon u)
=\delta\,(t\beta u). \tag{5}
\]

Both sides are source factorizations because all letters of `B`
are codewords. They are different: on the left the first codeword
is `δt`, while on the right it is the first letter of the nonempty
word `δ`. This contradicts UD. Hence the selected orientation in
(4) is always free.

### Lemma 2.3: distinct two-`T` source words have distinct outputs

Reversal of the middle `B` block is injective. Thus an output
collision between distinct two-`T` words could only arise from
opposite source words `tβu` and `uβt`, with one orientation changed.
Suppose the first is changed. There is a suffix `δ∈A_t` of `β`;
write `β=γδ`. Then

\[
(\delta t)\,\beta\,(u\beta t)
=\delta\,(t\beta u)\,\gamma\,(\delta t). \tag{6}
\]

Again both sides are source factorizations, and they differ in
their first codeword. The equality follows by substituting
`β=γδ` on the right. This contradicts UD, so no collision is possible.

### Lemma 2.4: all output classes fit together

Single-letter `B` outputs are incomparable with all other outputs,
which begin in `T`. Two distinct words of the form `tβᴿu` cannot be
proper-prefix comparable: their second `T` letters either occur at
different positions, creating a `B`/`T` disagreement, or occur at
the same position, where both words end. Equality was excluded in
Lemma 2.3.

A two-`T` word cannot be a prefix of a one-`T` word, since the latter
has only `B` letters after its first atom. A one-`T` output `tαᴿ`
is a prefix of `tβᴿu` exactly when `α` is a suffix of `β`. This is
exactly the blocked condition, avoided by Lemma 2.2 and rule (4).

Together with Lemma 2.1, these facts prove that the entire output
is a prefix code and that (4) is injective. Each output preserves
the multiset of atoms of its source word.

## 3. Return to the original alphabet and add the marker

Apply (4) to the factorization (3), then expand each atom into its
original `Σ` word. A prefix code of sequences of atoms remains a
prefix code after an injective prefix-code substitution. Explicitly,
greedy parsing by `U` shows that a prefix relation between expanded
words would already have been a prefix relation between atom
sequences. The bijection preserves each atom's multiplicity, hence
every original letter count and the original length.

For `Σ={a,b}`, this gives for every length `k`

\[
\sum_{\substack{p\in P\\|p|=k}}2^{[p]_a}
=\sum_{\substack{c\in C\\|c|=k}}2^{[c]_a},\qquad |P|=|C|.
\]

If every source word contains `b`, so does every output. Thus a
literal `a^N` with `N>max|C|` is prefix-incomparable with every output.
The augmented profile consequently has a realization of exactly
`|C|+1` words. The proof does not assume that the given source order
or the greedy capacity profile is favorable.

## 4. A dependent-residual example requiring an orientation change

Take

\[
C=\{ab,\ abba,\ baabbba\}.
\]

Its residual closure is

\[
R=\{ba,\ abbba,\ bba\}.
\]

These residuals form a prefix code, but `ab∈C` is a prefix of the
residual `abbba`. Thus the earlier terminal-residual theorem does
not apply. The atom alphabet is `U={ab,ba,bba}`, with `B={ab}` and
`T={ba,bba}`. Rule (4) yields

\[
ab\mapsto ab,\qquad
abba\mapsto baab,\qquad
baabbba\mapsto bbaabba.
\]

The last word is the two-`T` orientation change. Merely rotating
`abba` while keeping the original prefix-minimal part fixed would
leave `baab` as a prefix of `baabbba`; the new rule resolves that
interaction. All three source and output words are mixed, and
adjoining `a^N` works for every `N>7`.

## 5. Unbounded dependence depth and many source lengths

Let the prefix atoms be

\[
x=ab,\qquad y=baab,\qquad z=bbab.
\]

For every `m≥2`, take

\[
C_m=\{x,y\}\cup\{\beta z:\beta\in\{x,y\}^m\}.
\]

This is UD: every `z` atom ends exactly one long source word, whose
preceding `m` atoms are then fixed, and all remaining `x,y` atoms
decode individually. Equivalently, its SP residual set is exactly

\[
R_m=\{\gamma z:\gamma\in\{x,y\}^{\le m-1}\}.
\]

This set is prefix-free: at the atom level a shorter `γz` and a
longer `γ′z` disagree by `z` versus `x` or `y` before either could
be a prefix. It has `2^m−1` members. Residual dependencies include
chains obtained by deleting `m−1` successive `x,y` source atoms.

The theorem gives the explicit prefix realization

\[
P_m=\{x,y\}\cup\{z\beta^{\rm R}:\beta\in\{x,y\}^m\},
\]

with exactly `2^m+2` words. All words are mixed, the maximum length
is `4m+4`, and the long-word lengths range from `2m+4` to `4m+4`
in steps of two. The shorter part `{ab,baab}` is not suffix-free.
Thus neither a uniform final layer nor a bifix shorter part is a
hypothesis being used here. Every `N>4m+4` gives the literal-marker
realization with `2^m+3=|C_m|+1` leaves.


## Bernoulli reserve for every truncation

In the binary no-pure-a case, put K=max{|c|:c in C}. For every 0<p<1, the prefix output has the same Bernoulli mass as C, and none of its words is a prefix of a^K. Hence its cylinders are disjoint from the cylinder a^K and

\[
1-\sum_{c\in C}p^{[c]_a}(1-p)^{[c]_b}\ge p^K.
\]

The structural hypothesis is inherited by every subdictionary: its full reachable SP closure is a subset of the original closure. Thus the same reserve holds for every length truncation, using that truncation's own maximum length. This proves the proposed axis reserve in this structural class for every Bernoulli bias, in addition to the exact joint cardinality construction.

## 6. Reproducible diagnostic and boundaries

`prefix_residual.py` implements the full closure, extracts `U,B,T`,
checks the three structural forms, applies (4), and checks exact
Parikh counts, cardinality, prefix-freeness, and the marker whenever
the input has no pure `a` word. It imports the shared exact closure
and basic predicates from `one_residual.py`. The command is

```sh
python prefix_residual.py
```

The recorded run in `prefix_residual_results.json` checks all 174,436
nonempty subsets of binary words of lengths 1 through 4 having at
most five elements. There are 54,526 qualifying inputs, including
11,158 nonprefix codes and 454 inputs violating the earlier extra
condition `C⁻¹R=∅`. A separate seeded batch samples 50,000 codes of
lengths 1 through 10; it checks 36,777 qualifying inputs, including
5,650 nonprefix codes and 355 strict-extension inputs. The checker
also exercises the explicit orientation-change example and the
family of Section 5 for `2≤m≤8`.

The proof applies over arbitrary finite alphabets and has no
bound on source length, residual length, residual count, or atom
count. Prefix-freeness of `R` is an essential hypothesis of the
argument; this note does not assert the unrestricted theorem or
an extension to arbitrary residual poset height. The diagnostic
enumeration is supporting evidence, not an independent review
or a formal verification.

For primary-source and repository comparisons, see the final
section of `residual-antichain-agent37.md`. The standard SP
construction is classical. In particular, the directly relevant
Mauceri–Restivo paper is *Information Processing Letters* 12(1)
(1981), 1–4, DOI <https://doi.org/10.1016/0020-0190(81)90064-8>.
Its full theorem text could not be obtained, so the exact prior-work
relationship remains open. This transparent limitation does not
enter any mathematical step above.

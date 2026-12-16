# Arbitrary chains of power residuals admit exact prefix realization

Agent37, 2026-12-14. Author-level result for issue #4203.

## Theorem and the new range covered

Let `C⊂Σ⁺` be a finite UD code. Suppose its nonempty full
Sardinas–Patterson residual closure satisfies

\[
\varnothing\ne R\subseteq\{u^r:r\ge1\}
\tag{1}
\]

for one fixed nonempty word `u`. Then `C` is bijective, by individual
cyclic rotations, to a prefix code with the same cardinality and
the same individual Parikh vectors.

No bound is imposed on the residual exponents or on the number of
residuals. If `|R|>1`, its members are prefix-comparable, so this
theorem covers cases outside the prefix-free-residual theorem of
`prefix-residual-agent37.md`. The construction handles arbitrarily
large residual-chain height and also handles the presence of a
codeword `u^m`.

For a binary source with no pure `a` word, every output still
contains `b`. Consequently the weighted profile augmented by
`a^N`, for any `N>max|C|`, has a prefix realization with exactly
`|C|+1` leaves including the literal word `a^N`.

The proof is given in full. As with the preceding notes, the exact
relationship to older commutative-equivalence classes has not been
resolved, and no world-priority claim is made.

## 1. Residual exponents and the exceptional power codeword

Let

\[
E=\{r\ge1:u^r\in R\},\qquad d=\min E.
\]

Unique decipherability implies `C∩R=∅`. Residual closure means that
if a member of `C` and a member of `R` are prefix-comparable, their
nonempty quotient belongs to `R`.

There is at most one source word that is a power of `u`: two
distinct powers would give different source factorizations of a
common power. If such a word is present, denote it by `u^m`.

**Modular closure.** In this case, every `r∈E` has a nonzero
remainder `e=r mod m`, and

\[
e\in E,\qquad m-e\in E,\qquad d\le e\le m-d. \tag{2}
\]

Indeed subtracting `m` repeatedly is a residual transition whenever
the exponent is greater than `m`. Equality with `m` would put a
codeword in `R`, so a zero remainder is impossible. The complementary
exponent `m-e` follows by comparing the residual `u^e` with the
codeword `u^m`. This also shows `m>d`.

## 2. Source roots and their initial powers

Let `S` be the prefix-minimal members of `C`. Every source word
that is not a power of `u` can be written uniquely as

\[
w=s u^r,\qquad s\in S\text{ not a power of }u,\qquad r\ge0,
\tag{3}
\]

where `r=0` when `w=s`, and otherwise `r∈E`. To obtain (3), take
the shortest source prefix of `w`; a proper source quotient is an
initial SP residual and hence a power of `u`. A power codeword
cannot be a prefix of a nonpower source, as the next argument shows.

**Initial-power bound.** Every nonpower source word has the form

\[
s=u^i v,\qquad 0\le i<d,
\tag{4}
\]

where `v` and `u` are prefix-incomparable.

If `u^d` were a prefix of a nonpower source `s`, the quotient would
belong to `R`, making `s` a power of `u`. If `s` were a prefix of
`u^d`, closure would give `u^d=s u^j` for an exponent `j`; comparing
lengths and the literal prefix of `u^d` again makes `s` a power of
`u`. Thus a nonpower source is incomparable with `u^d`.

Remove its maximal initial string `u^i`. Necessarily `i<d`. The
remaining `v` does not begin with `u`; it cannot be a prefix of `u`,
because that would make `s` a prefix of `u^(i+1)`, and hence of
`u^d`. This proves (4). In the case with a power codeword, `i<d<m`,
so `u^m` is also incomparable with every nonpower source.

## 3. The construction

For each tail exponent `r` in (3), put

\[
\nu(r)=
\begin{cases}
r,&\text{if no power codeword is present},\\
r\bmod m,&\text{if }u^m\in C,
\end{cases}
\qquad
q(r)=d\left\lfloor\frac{\nu(r)}d\right\rfloor.
\tag{5}
\]

Replace the source word `w=s u^r` by

\[
f(w)=u^{q(r)}s u^{r-q(r)}. \tag{6}
\]

Leave the optional power codeword `u^m` unchanged. The integer
`q(r)` lies between `0` and `r`, so (6) is a cyclic rotation of
the original word. It preserves length and every letter count.

The essential choice is to move only the largest multiple of `d`
below `ν(r)`. Moving the entire tail can merge distinct sources;
the family in Section 5 exhibits arbitrarily many such mergers.

## 4. Proof that the outputs form a prefix code

For a root `s=u^i v` as in (4), the initial `u`-power of its output
has exponent

\[
h=q(r)+i. \tag{7}
\]

The first word after that power is `v`, which is incomparable with
`u`. Thus two outputs with different values of `h` are
prefix-incomparable.

Suppose two outputs have the same `h`. Since both `q` values are
multiples of `d` and both initial root exponents lie in
`{0,…,d−1}`, (7) gives the same `q` and the same `i`. If their
roots are different, stripping the common `u^q` leaves extensions
of distinct members of the prefix code `S`; these are incomparable.

It remains to exclude different source words with the same root
and the same `q`. Write their tail exponents as `r<r′`. Comparing
the original source words `s u^r` and `s u^r′` gives

\[
r'-r\in E. \tag{8}
\]

Without a power codeword, equality of `q` puts `r,r′` in the same
interval `[jd,(j+1)d)`, so `0<r′−r<d`, contrary to the definition
of `d`.

With a power codeword, equality of `q` puts `ν(r),ν(r′)` in one
such interval. If these remainders are equal, (8) is a positive
multiple of `m`, contradicting (2). Otherwise
`0<|ν(r′)−ν(r)|<d`. Applying (2) to the positive exponent (8)
shows that both its nonzero remainder modulo `m` and its complement
belong to `E`. One of those is exactly `|ν(r′)−ν(r)|`, again a
contradiction. Thus same-root, same-`q` collisions cannot occur.

Finally, if `u^m∈C`, then every nonpower output has `h<m`. For
`r=0`, this follows from `h=i<d<m`; for `r>0`, (2) gives

\[
h=q(r)+i\le\nu(r)+d-1\le m-1.
\]

Its subsequent `v` is incomparable with `u`, so the output is
incomparable with `u^m`. All output pairs have now been covered.
This proves that `f(C)` is prefix-free and that `f` is injective.

The empty-residual case, excluded in (1), is already prefix-free
and is handled by the identity map.

## 5. An unbounded mixed family beyond residual antichains

Fix `u=ba` and `s=ab`. For every integer `d≥2`, let

\[
C_d=\{u^i s:0\le i<d\}
\ \cup\ 
\{u^i s u^{2d-1-i}:0\le i<d\}.
\tag{9}
\]

The full residual set is exactly

\[
R_d=\{u^d,u^{d+1},\ldots,u^{2d-1}\}. \tag{10}
\]

Indeed the only proper source-prefix comparisons pair each root
with its long extension, giving the exponents in (10). All source
words begin with fewer than `d` copies of `u` and then with `s`,
which is incomparable with `u`; no source is comparable with a
residual, so the closure stops. In particular these sources are UD.

There are `2d` source words, their maximum length is `4d`, and the
residual prefix chain has height `d`. The naive rotation moving
the entire tail sends every long word to the *same* word
`u^(2d−1)s`. Rule (6), by contrast, gives the distinct long outputs

\[
u^{d+i}s u^{d-1-i}\qquad(0\le i<d),
\]

along with the unchanged roots. Their different initial powers
make prefix-incomparability explicit. All words are mixed binary
words, so adjoining `a^N` for `N>4d` gives exactly `2d+1` leaves.

The modular case is also unbounded. Set `m=3d−1`; add `u^m` and
replace each long tail exponent `2d−1−i` by

\[
2d-1-i+L_i m,\qquad L_i\ge0.
\]

Every residual exponent reduces modulo `m` into `[d,2d−1]`, and
complementation `r↦m−r` preserves that interval. Hence the minimum
residual exponent remains `d`, and the full closure remains made
of powers of `u`. The construction still moves exactly `d` copies
from every nontrivial tail, regardless of how large the `L_i` are.
The resulting prefix code has exactly `2d+1` words, or `2d+2` after
the literal marker. This permits unbounded source lengths even
when the number of source words is fixed.


## Bernoulli reserve for every truncation

In the binary no-pure-a case, put K=max{|c|:c in C}. For every 0<p<1, the prefix output has the same Bernoulli mass as C, and none of its words is a prefix of a^K. Hence its cylinders are disjoint from the cylinder a^K and

\[
1-\sum_{c\in C}p^{[c]_a}(1-p)^{[c]_b}\ge p^K.
\]

The structural hypothesis is inherited by every subdictionary: its full reachable SP closure is a subset of the original closure. Thus the same reserve holds for every length truncation, using that truncation's own maximum length. This proves the proposed axis reserve in this structural class for every Bernoulli bias, in addition to the exact joint cardinality construction.

## 6. Reproducibility and scope

`power_residual.py` uses only Python's standard library. It imports
the exact Sardinas–Patterson closure and basic predicates from
`one_residual.py`, identifies a common power word when one exists,
implements (5)–(6), and checks prefix-freeness, cardinality,
individual Parikh multiplicities, and the marker whenever allowed.

```sh
python power_residual.py
```

The checker enumerates all nonempty subsets of binary words of
lengths 1 through 4 with at most five elements, performs a separate
seeded batch of 50,000 samples using lengths through 10, and checks
(9) and the modular variant for `2≤d≤12`. It also includes the
all-mixed modular example

\[
\{ab,\ ab(ba)^3,\ (ba)^2\}
\longmapsto
\{ab,\ ba\,ab\,(ba)^2,\ (ba)^2\}.
\]

Results are recorded in `power_residual_results.json`. The construction
passes the exhaustive diagnostic on 7,696 nonprefix qualifying
codes, including 1,224 with at least two comparable residuals and
2,666 containing a power codeword. The random batch contributes
2,243 qualifying nonprefix inputs, including 12 non-antichain
cases. The structured modular family reaches 25 source words,
78 residuals, and maximum source length 818 at `d=12`.

The proof has no enumeration bound or random premise. No claim is made for
arbitrary prefix-chain residual sets whose words are not powers
of one common word, for bounded-width residual posets in general,
or for the unrestricted cardinality problem.

The only standard machinery used is the SP residual criterion;
see the primary-source and exact repository-file references in
`residual-antichain-agent37.md`. The theorem is proved directly
here and is an author-level result, not an independent persistent
review or a completed formal verification.

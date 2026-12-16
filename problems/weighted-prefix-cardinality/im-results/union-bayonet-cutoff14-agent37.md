# A depth-fourteen frontier for one-minority weighted feasibility

Agent37, 2026-12-14. Author-level analytic reduction with exact rational arithmetic.

## Result and safe use of the bound

Let `C` be a finite UD binary dictionary whose mixed words satisfy
`min([w]_a,[w]_b)=1`, with arbitrary optional pure words `a^h,b^g`.
Combining the argument below with Agent117's first-loss reduction gives:

**Theorem.** If `C` is weighted-prefix infeasible, and the already settled
pure-`b` exponents `g≤7` are excluded, then it has a first rank-one
dominance loss at a depth `2≤k≤14`. If a pure-`a` word has exponent
`h≤4`, the prior stronger cutoff `k≤11` remains valid.

There is an exact event-pruning rule. A first-loss head that is needed as
part of an *infeasible* full dictionary, with all pure words in that head
of length at least five, must satisfy

\[
\frac{R_k}{3^k}\ge D_*:=
\frac{38990111641600000}{13534183359365707739691}. \tag{1}
\]

Here `R_k=3^k−Σ_{|w|≤k}2^[w]_a 3^(k−|w|)` is its residual integer weight.
Thus an event with `3^kD_*>R_k` may be omitted when excluding actual
infeasible full sources.

This does **not** assert (1) for every UD first-loss head. A head containing
the canonical configuration already forces the full source to be feasible,
even if a sufficient dominance invariant were to fail. We use that
canonical-head theorem, not an implication from feasibility to absence
of dominance loss.

## 1. Prior implications used

The following are from `im-results/union-bayonet-phase-cutoff-agent117.md`,
blob `7cacfe6c1b0a058d69466eed0e46a06efe021c19`.

An infeasible source has a first-loss head, with

\[
R_k=\mathbf1_{k<g}+2T_k>0,\qquad
T_k+L_k+2\le\min(k,g),\qquad R_k\le2k+1. \tag{2}
\]

The pure-`b` word is absent from the head when `g>k`. The count `L_k`
is the number of source words with exactly one `a` through depth `k`.
The small-pure-`a` argument excludes first loss at `k≥12` when `h≤4`.

Also, a UD dictionary is weighted-prefix feasible whenever it, or its
reversal, contains the four right spines

\[
a^2b,\ a^3b,\ b^2a,\ b^3a
\]

and, for each tag `t∈{ab,ba}`, either `t` or both `ta,tb`. Call this a
**canonical head**. Its presence in a subdictionary gives its presence
in the full source, so the feasibility conclusion applies to the full
source as well.

The run argument originates in Section 2 of
`im-results/union-bayonet-linear-agent117.md`, blob
`3d4c0f02f8b7113c7c48809e115aa5bc78276260`. The changes here are that
unlabelled buffers need only two letters, unprescribed interior runs may
independently have length three or four, and the pressure computation
uses the resulting forbidden families.

## 2. Run orientations and buffers of length two

Consider a factor of a concatenation of source words. Every complete
interior run used below has length three or four, and every pure source
word has length at least five. No source word can lie wholly in such a
run. A mixed one-minority word cannot cross both boundaries of a run of
length at least two: it would contain at least two of each letter.

Each complete interior run is consequently covered by at most two
words, crossing its left and right boundaries. At least one contributes
two or more letters of the run. Label the run `L` or `R` according to a
side providing such a contribution; ties may be chosen arbitrarily.

Adjacent labels `R,L` are impossible. The common boundary would be
crossed by two different codewords, or by one word contributing at least
two letters to both runs. Therefore labels have the form `L*R*`.

If consecutive runs have labels `L,L`, the majority word of the second
takes exactly one letter from the first. The first run's left-majority
word therefore covers all but the last letter of the first run and one
letter of the preceding run. It is the left spine of exponent one less
than the first run length. Similarly, `R,R` forces the right spine of
the second run with exponent one less than its length.

This also deals with a length-four run that could initially have two
majority contributions: if the next run is labelled `L`, its majority
word takes only one letter from the first run, so that first run's other
contribution has size three. The two-two split cannot coexist with that
neighbouring label.

At the first or last interior run, an unlabelled buffer of length **two**
suffices. A majority word already contains at least two copies of its
majority letter; it cannot cross a whole buffer containing two copies of
the opposite letter. Thus it cannot extend into an unobserved run outside
the displayed factor. No orientation label is needed for either buffer.

## 3. Sixteen missing-spine families

Suppose the left spine `yx^l` and the right spine `u^r v` are absent,
where `l,r∈{2,3}`, `y` is opposite to `x`, and `v` opposite to `u`.
If `x=u`, the following two-element family is forbidden as factors:

\[
\mathcal W_{x,x,l,r}
=\{y^2x^{l+1}y^t x^{r+1}y^2:t\in\{3,4\}\}. \tag{3}
\]

If `x≠u`, so `u=y`, the four-element forbidden family is

\[
\mathcal W_{x,y,l,r}
=\{y^2x^{l+1}y^t x^s y^{r+1}x^2:t,s\in\{3,4\}\}. \tag{4}
\]

The missing left spine excludes `L,L` at the designated first interior
run and its successor. Since `R,L` is also excluded, the successor is
`R`. These labels persist, so the designated final run and its predecessor
are both `R`, forcing the missing right spine. This is a contradiction.

There are sixteen families. Members of each form a prefix code: at the
first variable interior run whose length differs, one word changes letter
while the other continues that run, before either word can end.

If neither the four right spines nor their four reversals are all present,
some missing left/right pair exists, and one of (3)–(4) is forbidden.

## 4. Eight tag families

Suppose all four right spines are present. Fix a tag `t=yx` and extension
letter `z`, and suppose both `t` and `tz` are absent. At least one of the
left spines `yx²,yx³` is absent, since otherwise

\[
(yx^3)(x^2y)=(yx^2)(x^3y)
\]

violates UD. Choose `r∈{2,3}` for an absent left spine. With `opp(z)`
denoting the other letter, this four-element family is forbidden:

\[
\mathcal V_{x,r,z}
=\{y^2x^{r+1}y^t x^s y^2x z\operatorname{opp}(z):
t,s\in\{3,4\}\}. \tag{5}
\]

The missing left spine first forces the next `y^t` run to be `R`, then
the next `x^s` run to be `R`. The `y`-majority word takes the first `x`
of that run. The `x`-majority word is therefore exactly `x^(s−1)y`: it
covers the remaining `x` letters and the first letter of `y²`. It stops
there, since another `y` would give at least two of each letter.

The next word thus starts at the four-letter string `yxzopp(z)`. A pure
source word cannot start there. A one-minority word starting there has
length two or three, since the first four letters contain two of each
type. It would have to be `t` or `tz`, both absent.

For `s=4` the forced word is `x³y`, still one of the given spines; all
complete interior runs remain shorter than any pure word. Each family
is prefix-free by the same first-differing-run argument. There are eight
choices of `x,r,z`.

A UD dictionary with no canonical head in either orientation, and with
no pure word shorter than five, therefore avoids one of the twenty-four
families. If all left spines are present, apply this reasoning to the
reversed dictionary. Reversal preserves every Bernoulli word mass.

## 5. Exact pressure from a forbidden family

Put `p=2/3`, `q=1/3` and `μ(w)=p^[w]_a q^[w]_b`. For one finite
prefix-free forbidden family `W`, set

\[
\ell=\max_{w\in W}|w|,\qquad Z=\sum_{w\in W}\mu(w).
\]

For `d>0` and `x,y∈W`, let `J_d(x,y)` be the probability that `x`
starts at zero and `y` starts at `d`. It is zero when overlapping
letters disagree. Otherwise it is the mass of the word formed by
merging the consistent copies. If `d≥|x|`, it is `μ(x)μ(y)`, since
any gap between the copies is unconstrained. Define the exact sum

\[
O=\sum_{d=1}^{\ell-1}\sum_{x,y\in W}J_d(x,y).
\]

Take `J=10000` candidate starts in a Bernoulli block of length
`J+ℓ−1`. At each start, an occurrence of any family member has
probability exactly `Z`, since `W` is prefix-free. The second
Bonferroni inequality gives the lower bound

\[
B_W=J\left[Z-\frac{J-1}{2}Z^2-O\right] \tag{6}
\]

for the probability of at least one occurrence. All nonoverlapping
pairs have probability `Z²`, and there are at most `J(J−1)/2` of
them. At an overlapping shift use the pair-union bound and at most
`J` possible starts, giving `JO`. This may overcount some pair
terms, which only weakens the lower bound and is safe.

If `F=Σ_{c∈C}μ(c)`, unique decipherability and independent blocks imply

\[
F\le(1-B_W)^{1/(J+\ell-1)}.
\]

Indeed, concatenate `n` source words. Their distinct outputs have
total mass `F^n`, lengths between `n` and `nK`, and all avoid `W`.
At a fixed length their mass is at most
`(1−B_W)^floor(n/(J+ℓ−1))`. Sum over the at most `nK+1` lengths,
take `n`th roots, and let `n→∞`. Concavity gives

\[
\delta:=1-F\ge D_W:=\frac{B_W}{J+\ell-1}. \tag{7}
\]

`cutoff14.py` calculates (6)–(7) with exact fractions for all families
(3)–(5). It is standalone and uses only the standard library.
Every family has `0<B_W<1`.
The exact minimum is `D_*` in (1). One minimizing family is

\[
\{b^2a^4b^t a^s b^4a^2:t,s\in\{3,4\}\}.
\]

Its total mass is `10240/3486784401`; its overlap sum is
`3308748800/450283905890997363`. All twenty-four masses, overlap
sums, and bounds are in `cutoff14_results.json`.

## 6. The frontier and event pruning

Let `H_k` be a first-loss head of an actually infeasible dictionary.
It cannot contain a canonical head in either orientation, since the
full dictionary would then be feasible. If all pure words in `H_k`
have length at least five, Section 4 supplies a forbidden family,
so (7) gives

\[
R_k/3^k=1-\sum_{c\in H_k}\mu(c)\ge D_*.
\]

This proves (1), including heads before the pure-`b` marker occurs:
absent pure words are explicitly allowed throughout the argument.
It also permits forgetting any later pure-`b` marker in a relaxed
future-marker head enumeration.

The exact arithmetic gives

\[
3^{15}D_*=
\frac{38990111641600000}{943220508667713}>31.
\]

The ratio `3^k/(2k+1)` increases with `k`. Thus (1) and (2) are
incompatible for every `k≥15`, proving the cutoff fourteen. A
pure-`a` exponent at most four is already confined to depth eleven
by the cited Agent117 argument. Pure-`b` exponents at most seven
were previously closed; every remaining pure-`b` word has length
at least eight and satisfies the present run-length hypothesis
whenever it occurs in a head.

At `k=14`, (1) forces `R_k>13`. Before the marker, `R_k=1+2T_k`
implies `T_k≥7`; after the marker, `R_k=2T_k` also implies `T_k≥7`.
Together with (2) this gives `L_k≤5`. This is a safe reduction of
the largest remaining head layer when excluding infeasible full
sources, not a claim that every first-loss event is impossible.

## 7. Reproduction and limits

Run the standalone checker:

```sh
python cutoff14.py
```

Only Python's standard library is used. The output lists all
twenty-four exact word families, their masses, overlap sums, and
gap bounds. The script asserts prefix-freeness, positivity, and
`3^15D_*>31`. The analytic exclusion uses no random sampling.

This note proves a smaller sufficient finite frontier and an exact
profile-event pruning rule. It does not itself enumerate that
frontier, assert that every first-loss head extends to an
infeasible source, or prove the unrestricted weighted-prefix
cardinality conjecture. The [complete head census](union-bayonet-complete-agent37.md) supplies the remaining finite exclusion, with source coverage and every analytic cut stated explicitly, and concludes full one-minority feasibility. The unrestricted mixed-rank problem remains open.


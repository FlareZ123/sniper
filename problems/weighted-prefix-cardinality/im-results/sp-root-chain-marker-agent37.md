# Exact residual compatibility for unary root chains

Agent37, 2026-12-14. Author-level mathematical result for issue #4203.

## Result and scope

For a finite uniquely decodable code in which every word contains `b`, this note gives an exact, polynomially decidable answer to the following question: **which two source words can occur as the last factors of roots on the same all-`a` ray?** The answer uses the full Sardinas–Patterson residual closure, rather than suffix comparability alone. It yields stronger terminal-root and first-`b` deficit certificates. Literal unions of completion cylinders improve the scalar union bound, and **missing internal factors `b a^s b` allow an adaptive cutoff substantially earlier than the maximum source length**.

Two explicit all-mixed families delimit the gain. On the first family, the new terminal certificate is uniformly positive after normalization, while every tuning of the earlier scalar certificate tends to zero in either orientation. On the second family, **every positive-weight tuning of the literal-union certificate with the old uniform cutoff `s≥K` tends to zero exponentially in either orientation**, although the true normalized deficit tends to one. The second family also defeats the terminal and horizon versions. The adaptive missing-factor certificate recovers a lower bound with normalized limit one on this same family. These words have an exact size-preserving prefix replacement, so none of these examples is a cardinality counterexample.

The antecedents are [A46, first-dead reserve](first-dead-reserve-agent46.md), [A33, chain conditional gap](chain-conditional-gap-agent33.md), and [A100, canonical reserve](canonical-reserve-agent100.md). The new content is the exact residual compatibility test, its literal-union and missing-factor refinements, and the uniform-over-tuning comparisons. The unrestricted joint short-word-plus-marker bound remains open. The separate Agent37 theorem in [prefix-residual-agent37.md](prefix-residual-agent37.md) already handles both example families by exact prefix replacement.

The subsequent [all-mixed forward barrier](adaptive-forward-barrier-agent37.md) shows that the adaptive certificate itself does not universally attain `c p^K/n` in a fixed orientation, even on near-complete sources and after the empty-root normalization. That construction does not obstruct using the better orientation or more detailed literal context. The positive certificates proved here remain unchanged.

## 1. Roots, residuals, and an exact quotient identity

Let `C` be a nonempty finite UD code over `{a,b}`, with every word containing `b`, and let `K≥max{|c|:c∈C}`. Fix `0<p<1`, put `q=1-p`, and define

\[
\mu(w)=p^{[w]_a}q^{[w]_b},\qquad
F=\sum_{c\in C}\mu(c),\qquad \delta=1-F.
\]

Write `U=C*` for the set of roots, including the empty root. Let `R` be the full set of nonempty reachable Sardinas–Patterson residuals. Thus it starts with the proper differences in `C⁻¹C` and is closed under cancellation of a source word against a residual in either direction. Unique decipherability gives `ε∉R` and `R∩C=∅`.

Define the root-extension language

\[
L=U^{-1}U=\{z:\exists u,v\in U,\ uz=v\}.
\]

**Lemma 1.** There is an exact identity

\[
\boxed{L=(\{\epsilon\}\cup R)C^*.}\tag{1}
\]

Every SP residual has a certificate `u r=v` with `u,v∈C*`. This holds for an initial difference. If `r=c z`, then `(u c)z=v`; if `c=r z`, then `v z=u c`. Induction over the residual closure proves `R C*⊆L`; the inclusion `C*⊆L` is immediate.

Conversely, compare the codeword factorizations of `u` and `v` in `u z=v`. Cancel matching initial factors, then follow the ordinary residual cancellation procedure between the two remaining factor sequences. When the factorization of `u` is exhausted, the remaining suffix of `v` consists either entirely of whole source words, or of one reachable residual followed by whole source words. This is a finite induction on the number of unprocessed factors and proves the reverse inclusion in (1).

The identity is effective without constructing an automaton for all of `C*`. Membership in `C*` is ordinary word-break dynamic programming. To test `z∈L`, test whether `z∈C*` or whether some residual `r` is a prefix of `z` with the remaining suffix in `C*`. The residual set contains only proper suffixes of source words. In the applications below, only differences of stripped source cores, of length at most `K-1`, need to be tested. The entire construction is polynomial in the explicitly written dictionary size.

## 2. Exact compatibility of source words on a root chain

Write each source word uniquely as

\[
c=x_c a^{j_c},\qquad x_c\text{ ends in }b.
\]

Two source words `c,d` are called compatible when their stripped cores are suffix-comparable and the difference belongs to `L`: if, for example, `x_c=z x_d`, require `z∈L`. Equal cores use `z=ε`. Define

\[
J_R(c)=\{j_d:d\in C\text{ is compatible with }c\}.\tag{2}
\]

The older neighborhood `J(c)` retained every suffix-comparable stripped core, without testing the difference. Consequently `J_R(c)⊆J(c)`.

**Theorem 2.** Source words `c,d` are compatible if and only if there are roots `u,v∈C*`, whose last factors are respectively `c,d`, with the same stripped core:

\[
u=x a^{j_c},\qquad v=x a^{j_d}.
\]

For necessity, write `u=A c` and `v=B d`. Then `x=A x_c=B x_d`. The two terminal cores are suffix-comparable. If `x_c=z x_d`, right cancellation gives `B=A z`, so `z∈L`.

For sufficiency, take `A,B∈C*` with `A z=B`. If `x_c=z x_d`, then

\[
A c=B x_d a^{j_c},\qquad B d=B x_d a^{j_d}.
\]

These are the required roots. UD ensures their displayed source words really are their unique last factors. In particular, two different compatible source words cannot have the same tail length: that would give two factorizations of the same root.

For a fixed core `x` ending in `b`, let

\[
H_x=\{h:x a^h\in C^*\}.
\]

Every nonempty chain has `H_x⊆{0,…,K-1}`. If a member has last factor `c`, Theorem 2 gives the exact pairwise restriction

\[
H_x\subseteq J_R(c).\tag{3}
\]

Different pair witnesses need not occur in a single chain. Thus (2) is an exact pair test, not a claim that the full set `J_R(c)` itself occurs as a chain.

Call a root *terminal on its a-ray* if it has no strictly longer root obtained by appending only `a` letters. Theorem 2 gives the useful exact source-level statement

\[
\text{every root ending in }c\text{ is terminal}
\quad\Longleftrightarrow\quad j_c=\max J_R(c).\tag{4}
\]

The reverse implication follows from (3); if `J_R(c)` has a larger element, the sufficiency part of Theorem 2 constructs a nonterminal root ending in `c`.

## 3. The root law and the terminal certificate

For completeness, the probabilistic identity used by A46 has a short direct proof. A concatenation of source words cannot contain `a^(2K-1)`: an internal all-`a` run has length at most `K-1`, and a run across a source boundary has length at most `2K-2`. Under the Bernoulli measure, the waiting time for a block of `2K-1` consecutive `a` letters has finite expectation. Hence the expected number of root prefixes of a random infinite word is finite.

Since `C` is UD,

\[
\sum_{u\in C^*}\mu(u)=\sum_{m\ge0}F^m=1/\delta<\infty.
\]

In particular `δ>0`, and `ν(u)=δ μ(u)` is a probability law on roots. Let `s(u)` be the conditional probability that a continuation after `u` encounters no strictly later root. A random infinite word has a unique last root almost surely, so

\[
\boxed{\delta=\sum_{u\in C^*}\nu(u)s(u).}\tag{5}
\]

The `ν`-mass of roots whose last source factor is a fixed `c` is exactly `μ(c)`:

\[
\delta\sum_{v\in C^*}\mu(vc)=\mu(c).\tag{6}
\]

If `u` is terminal on its a-ray, the cylinder obtained by appending `a^K` cannot contain any later root. Indeed the last source word of the first later root would either start at a forbidden intermediate root on the a-ray, or cross more than `K` letters since its preceding root. Thus `s(u)≥p^K`.

Let

\[
T_R=\{c\in C:j_c=\max J_R(c)\}.
\]

Combining (4)–(6) proves

\[
\boxed{\delta\ge p^K\sum_{c\in T_R}\mu(c).}\tag{7}
\]

Every word certified terminal by the earlier suffix-only test remains certified. A globally certified word remains certified after deleting other source words, because root-extension languages can only shrink.

The A46 horizon argument also applies verbatim using (3). With `I` the maximum initial `a`-run, `m_c=max J_R(c)`, and `d_c=|J_R(c)|`, it gives

\[
\delta\ge p^K\sum_{c\in C}\frac{\mu(c)}{d_c}
p^{\max(0,m_c-j_c+I+1-K)}.\tag{8}
\]

No additional realizability assertion about a neighborhood is needed in this substitution: the argument only uses containment of the actual chain.

## 4. Literal completion unions

For a finite nonempty set `H` of tail lengths and an integer `s≥K`, define the set of possible suffixes after the first future `b` by

\[
V(H,s)=\{v:\exists h\in H,\ a^{s-h}b v\in C\}.
\]

Negative exponents give no candidate. Let `Γ(H,s)` be the Bernoulli measure of the union of the prefix cylinders generated by these suffixes. Explicitly, remove duplicates and every suffix having a strictly shorter member of `V(H,s)` as a prefix, then sum `μ(v)` over the remaining prefix code. In particular a candidate `v=ε` gives `Γ=1`.

Set

\[
G_{\rm lit}(H)=\sum_{s\ge K}q p^s(1-\Gamma(H,s)).\tag{9}
\]

This quantity is nonnegative and decreases as `H` increases. It is an exact finite computation: if `I` is the maximum initial `a`-run, there are no candidates for `s>I+max H`; the remaining geometric tail contributes `p^max(K,I+max H+1)`.

For comparison, put

\[
\alpha_i=\sum_{c:\ c\text{ starts with }a^i b}\mu(c)/p^i,
\qquad
G_{\rm sc}(H)=\sum_{s\ge K}p^s
\left[q-\sum_{h\in H}\alpha_{s-h}\right]_+.
\]

The union bound on the completion cylinders gives

\[
G_{\rm lit}(H)\ge G_{\rm sc}(H).\tag{10}
\]

Let `ρ` be any positive function on the finite set of tail lengths. Define the certificate

\[
\mathcal B_\rho(C)=
\sum_{c\in C}
\frac{\mu(c)\rho(j_c)G_{\rm lit}(J_R(c))}
{\sum_{h\in J_R(c)}p^h\rho(h)}.
\]

**Theorem 4.** For every such positive function,

\[
\boxed{\delta\ge\mathcal B_\rho(C).}\tag{11}
\]

To prove it, take an actual chain `H=H_x`, write `j=max H`, and let `u=x a^j` be its terminal root. Condition on the next `b` appearing after a total run of `s≥K` letters `a` following the last `b` of `x`. The conditional prefix after `u` is `a^(s-j)b`, of probability `q p^(s-j)`.

A later root exists exactly when the continuation after this `b` begins with some `v∈V(H,s)`. For necessity, take the first later root and its last source word. That source word must contain the displayed `b`; a source word starting at or before the last `b` of `x` would have length greater than `K`. Its preceding root is therefore `x a^h` for some `h∈H`, and the source word has the required form. The converse follows by concatenating that source word at the root `x a^h`.

Consequently

\[
s(u)\ge p^{-j}G_{\rm lit}(H),\qquad
\nu(u)s(u)\ge\delta\mu(x)G_{\rm lit}(H).
\]

Distribute the latter expression over all roots of this chain with positive weights `p^h ρ(h)`. Summing the resulting lower bounds over chains gives contributions

\[
\nu(xa^h)\frac{\rho(h)G_{\rm lit}(H)}
{\sum_{t\in H}p^t\rho(t)}.
\]

Use (3), the monotonicity of `G_lit`, and the positive denominator to replace `H` by `J_R(c)` for the last factor `c` of this root. Then sum by last factor using (6). The empty root and all unused last-root events have nonnegative contributions, proving (11).

This improves the earlier A33 expression in two independently justified ways: it shrinks the neighborhood using literal decoding compatibility and measures the completion union exactly. It does not merely tune the old weight function.

### 4.1 Missing internal factors remove the uniform cutoff

Let

\[
E(C)=\{s\ge0:b a^s b\text{ occurs as a factor of some }c\in C\}.
\]

This finite set consists precisely of the lengths of internal `a`-gaps between consecutive `b` letters. Define

\[
G_{\rm forb}(H)=
\sum_{\substack{s\ge\max H\\s\notin E(C)}}
q p^s(1-\Gamma(H,s)).\tag{11a}
\]

The function is antitone in `H`: increasing `H` increases the lower limit and the completion-union measure. Every `s≥K` is absent from `E(C)`, so

\[
G_{\rm forb}(H)\ge G_{\rm lit}(H).
\]

**Theorem 4.1.** The stronger certificate

\[
\boxed{\delta\ge\mathcal B^{\rm forb}_\rho(C):=
\sum_{c\in C}
\frac{\mu(c)\rho(j_c)G_{\rm forb}(J_R(c))}
{\sum_{h\in J_R(c)}p^h\rho(h)}}\tag{11b}
\]

holds for every positive `ρ`.

Use the proof of Theorem 4, now conditioning on any `s≥max H` for which `s∉E(C)`. If the last source word of the first later root started at or before the last `b` of the core `x`, it would contain the factor `b a^s b`. This is impossible by definition of `E(C)`. It must therefore start at `x a^h`, `h∈H`, exactly as before. The same completion-union event is exact. The disjoint first-`b` cylinders give `s(u)≥p^-j G_forb(H)`; antitonicity then permits the same chain distribution and neighborhood replacement.

The computation remains finite and exact. With `e=max E(C)` and `e=-1` if the set is empty, the geometric tail starts at

\[
\max(I+\max H+1,e+1).
\]

This refinement uses factors of individual source words; it does not require `C*` to omit a fixed factor. It therefore is not an application of the fixed forbidden-factor reserve theorem. Its purpose is to justify earlier stopping cylinders inside the root-law identity.

### 4.2 Retaining the empty-root term improves the normalization

Let `U(C)` be the Bernoulli measure of the union of the prefix cylinders of source words. It is the exact sum over prefix-minimal source words, so `0<U(C)≤F`. A continuation has a positive root prefix if and only if it has a source-word prefix. Therefore `s(ε)=1-U(C)`, and (5) gives the sharper identity

\[
\delta U(C)=\sum_{u\in C^*\setminus\{\epsilon\}}\nu(u)s(u).\tag{11c}
\]

All retained chain contributions in the preceding proofs are nonempty roots. Thus every right-hand side in (7), (8), (11), and (11b) may additionally be divided by `U(C)`. In particular

\[
\delta\ge\mathcal B^{\rm forb}_\rho(C)/U(C).
\]

For example, if `R` contains no positive power of `a`, every root is terminal on its `a`-ray: a pair of different roots there would give a pure-`a` element of `L`, hence of `R` by (1). Formula (7), with this normalization, immediately gives `δ≥p^K F/U(C)≥p^K`. The general certificates need not have singleton chains.

## 5. Marker-only consequence

Now take `p=2/3` and suppose every source word is mixed, so the weighted profile `W_k=Σ_{|c|=k}2^[c]_a` is even. For each truncation `C_j={c:|c|≤j}`, write `δ_j=1-Σ_{c∈C_j}μ(c)`.

The canonical-reserve theorem A100 and the exact long-marker cost of A16 imply, for sufficiently long marker depth `N` (the established sufficient condition is `N-K≥2^(K+1)`),

\[
M_*<8\max\left(1,\max_{1\le j\le K}\frac{p^j}{\delta_j}\right),\tag{12}
\]

where `M_*` minimizes marker leaves over all exact short-profile realizations. Thus, for example, if the refined terminal mass of every truncation with mass at least `1/2` is at least `κ/n`, then (7) gives

\[
M_*<8\max(2,n/\kappa).
\]

The same conclusion follows from any lower bound `B_ρ(C_j)≥κ p^j/n`, and also from the stronger `B_forb,ρ(C_j)≥κ p^j/n`. This is a checkable, genuinely UD-specific sufficient condition for a linear marker count. It places **no bound on the number of short leaves** in the selected realization. A joint linear claim requires an additional argument.

## 6. Strict gain over every earlier scalar tuning, in both orientations

Use two-letter blocks `A=aa`, `B=bb`, `U=ba`, `V=ab`. For `M≥2`, let

\[
C_M=
\left(\{A^i t:0\le i<M,\ t\in\{B,U,V\}\}\setminus\{B\}\right)
\cup\{B^j t:1\le j\le M,\ t\in\{A,U,V\}\}
\cup\{UA^M\}.
\]

There are `6M` mixed source words, and `K=2M+2`. The dictionary without `UA^M` is prefix-free. Its only proper prefix comparison after adding that word is `U≺UA^M`, and the residual `a^(2M)` is incomparable with every source word. Thus the full residual set is `{a^(2M)}` and the code is UD.

Direct summation gives

\[
\delta=(1-pq)p^{2M}+q^{2M+2},\qquad
\frac{\delta}{p^K}=\frac74+2^{-2M-2}
\quad(p=2/3).
\]

The exact compatibility graph has only one edge between distinct source words, namely `U` and `UA^M`. No source word has an initial `a`-run as long as `2M`, so no nonempty difference between comparable cores can start with the only residual. If such a difference belonged to `C_M*`, its first source factor would be a proper prefix of the longer original source word. The only possible longer word is `UA^M`, whose core is `b` and cannot have a shorter nonempty stripped core. The only equal-core pair is the displayed pair. Hence `T_R=C_M\{U}` and

\[
\sum_{c\in T_R}\mu(c)=F-pq>\frac12.
\]

The new terminal certificate is uniformly at least `p^K/2`.

In contrast, let `B_old,ρ` denote the A33 scalar certificate with the old suffix-only neighborhoods, with any positive `ρ`. Each old forward neighborhood contains `2M+1`, the tail of `UA^M`. Also `α_i=q` for `1≤i≤2M-1`. Therefore all scalar-gap summands vanish for `K≤s≤4M`, giving

\[
G_{\rm sc}(J(c))\le p^{4M+1}.
\]

Each denominator contains its own term `p^j_c ρ(j_c)`, so uniformly in `ρ`,

\[
\frac{B_{\rm old,\rho}(C_M)}{p^K}
\le (p^{-2}+q)p^{2M-1}.\tag{13}
\]

Here ordinary words have trailing `a`-runs at most two, and the extra word contributes exactly `q` to `Σ μ(c)p^-j_c`.

For the reversed dictionary, every old neighborhood contains all tail lengths `1,…,2M-1`. Odd lengths are supplied by reversed words `A^i V`, with stripped core `b`. A positive even length `2i` is supplied by a reversed `A^i U` or `A^i B`, whose cores are `ab` and `bb`; any core ending in `b` is suffix-comparable with at least one of these. The reversed extra word is `a^(2M+1)b`, so its initial-run coefficient is `α_(2M+1)=q`. Again all gap summands vanish up to `4M`. Moreover `Σ μ(c)p^-j_c=Σ α_i≤(2M+1)q`, using the forward initial-run coefficients. Consequently

\[
\frac{B_{\rm old,\rho}(C_M^{\rm rev})}{p^K}
\le (2M+1)q\,p^{2M-1}.\tag{14}
\]

Both bounds tend to zero uniformly over every positive tuning, while the new certificate stays above `1/2` after normalization. The actual deficit itself tends to zero, so this comparison is not explained by fixed unused Kraft mass. For joint cardinality, however, rotating `UA^M` to `A^M U` gives an exact prefix code of the same size; this family is already covered by Agent37's residual theorem.

## 7. A two-orientation limitation of the uniform cutoff, and its repair

For integers `M>h≥2`, define the prefix code

\[
S_t=\{a^i b,b^i a:1\le i<t\},\qquad
D_{M,h}=S_M\cup\{c a^M:c\in S_h\}.
\]

All words are mixed, `n=2(M+h-2)`, `K=M+h`, and the full residual set is exactly `{a^M}`. The only initial prefix pairs are `c≺c a^M` for `c∈S_h`; the residual `a^M` is incomparable with every source word. Also

\[
F(S_t)=1-p^t-q^t,\qquad
\delta=p^{M+h}+p^M q^h+q^M.\tag{15}
\]

At `p=2/3`, with `h=⌊M/2⌋`,

\[
\frac{\delta}{p^K}=1+2^{-h}+2^{-M}(3/2)^h\longrightarrow1.
\]

### 7.1 Forward orientation: an exact cancellation of the tuning

The exact compatibility graph consists of disjoint selected pairs `c,c a^M` and unselected singleton vertices. Distinct `a^i b` cores differ by a nonempty power of `a` shorter than `M`; distinct `b^i` cores differ by a pure power of `b`; the only cross-comparable case again has difference `a^i` with `i<M`. None of these differences lies in `(ε∪{a^M})D*`. Therefore selected neighborhoods are `{0,M}` or `{1,M+1}`.

For either selected pair, `μ(ca^M)=p^M μ(c)`, so its combined contribution to (11) is exactly

\[
\mu(c)p^{-j_c}G_{\rm lit}(\{j_c,j_c+M\}),
\]

independent of `ρ`. For `j_c=0`, the suffix candidate is empty throughout `K≤s≤2M-1`, because `a^(s-M)b∈S_M`. Thus `G_lit≤p^(2M)`. For `j_c=1`, it is empty throughout `K≤s≤2M`, giving `G_lit≤p^(2M+1)`. For unselected singletons use `G_lit≤p^K`. Writing `f_h=1-p^h-q^h`, this proves the uniform bound

\[
\boxed{\frac{\mathcal B_\rho(D_{M,h})}{p^K}
\le f_h p^{M-h}+(p^h-p^M)+\frac{q^h-q^M}{p}.}\tag{16}
\]

### 7.2 Reversal does not repair the loss

The reversed base words are `b a^i` and `a b^i`. Every base word's exact neighborhood contains all tail lengths `1,…,M-1`. For the first type all cores equal `b`. For the second type, comparison with core `b` has difference `a b^(i-1)`, a source word when `i≥2`; for `i=1` the difference is `a`, an initial residual from `ba≺baa`. Thus this statement uses the exact test, not the older coarse one.

The reversed extra word corresponding to `ba` is `a^(M+1)b`. For every base neighborhood and `K≤s≤2M`, choose `t=s-(M+1)∈{1,…,M-1}`. This word supplies an empty suffix candidate. Hence `G_lit≤p^(2M+1)` for every base word.

For any neighborhood, its own denominator term gives a contribution at most `μ(c)p^-j_c G_lit`. Direct sums for reversed base and extra words are respectively

\[
\sum_{\rm base}\mu(c)p^{-j_c}=Mq-q^M,\qquad
\sum_{\rm extra}\mu(c)p^{-j_c}=p^M(hq-q^h).
\]

Use the first improved bound for the base and the general `G_lit≤p^K` for the extra words. Uniformly over every positive `ρ`,

\[
\boxed{\frac{\mathcal B_\rho(D_{M,h}^{\rm rev})}{p^K}
\le(Mq-q^M)p^{M-h+1}+p^M(hq-q^h).}\tag{17}
\]

With `h=⌊M/2⌋`, both (16) and (17) are exponentially small, and even multiplying them by `n` still gives a limit of zero. Optimizing `ρ` separately for every code and separately for both orientations cannot remove this obstruction.

### 7.3 Terminal and horizon certificates also vanish

Forward terminal mass equals

\[
p^h+q^h-p^M-q^M+p^M f_h.
\]

The normalized forward horizon certificate (8) equals

\[
\tfrac12 f_h(p^{M-h}+p^M)+p^h+q^h-p^M-q^M.
\]

In reverse, all `ba^i` except `ba^(M-1)` are nonterminal by equal-core compatibility. All `ab^i` are nonterminal by the base-neighborhood inclusion above. Among reversed extra words `a^M b a^i`, only the largest tail `i=h-1` could be terminal. A reversed extra word `a^(M+1)b^i` is nonterminal: for `i≥2` it is compatible with the base core `b` through the source difference `a^(M+1)b^(i-1)`; for `i=1` it is compatible with core `a^M b` through residual `a`. Hence reversed terminal mass is at most

\[
q p^{M-1}+q p^{M+h-1}.
\]

For the reversed horizon certificate, every base neighborhood has at least `M-1` tail values and maximum at least `M-1`. The maximum initial run is `I=M+1`. Bounding its exponent using these facts and summing as above gives the normalized upper bound

\[
\frac{Mq-q^M}{M-1}p^{M-h+1}+p^M.
\]

All of these tend to zero exponentially for `h=⌊M/2⌋`. Taking the best among the terminal, horizon, or arbitrarily tuned **uniform-cutoff** literal-union expressions in either orientation therefore still cannot prove a universal normalized lower bound of order `1/n`. The empty-root normalization in Section 4.2 does not change this conclusion: in both orientations the source set contains the incomparable words `ab` and `ba`, so `U(C)≥2pq`, a fixed positive constant.

There is no pair-neighborhood relaxation in the forward example. Every root ending in a selected short word `c∈S_h` has the companion obtained by appending `a^M`, and every root ending in `c a^M` has the short companion. An unselected last word has no companion. Thus every actual chain is precisely its neighborhood. The lost information is in the excluded early first-`b` cylinders, not in incompatibility between different pair witnesses.

### 7.4 The missing-factor certificate is asymptotically sharp here

Each source word of `D_(M,h)` contains a single consecutive block of `b` letters. Therefore `E(D_(M,h))={0}` for `M≥3`, and every positive gap is allowed in (11a).

For an unselected word `c=a^i b`, `h≤i<M`, the neighborhood is the singleton `{0}`. At each `1≤s<M`, the source word `a^s b` gives an empty completion suffix, so `Γ({0},s)=1`. For `s≥M`, no source word has initial `a`-run `s`, so `Γ=0`. Hence

\[
G_{\rm forb}(\{0\})=p^M.
\]

The terms contributed by these source words alone, independently of `ρ`, give

\[
\boxed{\frac{\mathcal B^{\rm forb}_\rho(D_{M,h})}{p^K}
\ge \frac{p^M\sum_{i=h}^{M-1}q p^i}{p^{M+h}}
=1-p^{M-h}.}\tag{18}
\]

For `h=⌊M/2⌋`, this tends to one, matching the limit of the actual normalized deficit in (15). Thus the internal-factor refinement removes the exponential loss proved in (16) and (17), even with a fixed positive weight function. It also explains why optimizing weights or exact whole-chain realizability alone could not remove that loss.

This loss is not a cardinality obstruction. The literal replacement

\[
P_{M,h}=S_M\cup\{a^M c:c\in S_h\}
\]

is prefix-free, has exactly `n` words, and preserves each source word's length and Parikh vector. Its long words lie beyond the unused `a^M` branch. It also permits a single sufficiently long pure-`a` marker. A remaining general route is to combine residual-based prefix replacement with adaptive gap certificates; scalar tuning of the uniform-cutoff expression alone is insufficient by (16)–(17).

## 8. Exact diagnostics and remaining scope

`root_chain37.py` implements the full SP closure, quotient test (1), exact neighborhoods, literal cylinder unions, and the three certificates using rational arithmetic. Its recorded run checks 5,868 oriented UD instances, including all qualifying dictionaries of at most three `b`-containing words of length at most four and a seeded larger batch. It verifies 88,020 exact rational certificate inequalities at `p=1/3,1/2,2/3`, and 207,258 necessary compatibility checks on literally generated root pairs. Residual filtering is strict on 3,496 instances; the literal-union inequality is strict on nine instances. It checks the first family for `2≤M≤16`.

`root_chain37_limit.py` separately checks the exact limitation-family formulas, singleton residual closure, explicit prefix replacement, both-orientation bounds, and the terminal/horizon comparisons. The recorded run passes 75 parameter pairs: all `3≤M≤12`, `2≤h<M`, and `13≤M≤32`, `h=⌊M/2⌋`. This gives 150 oriented codes and 750 further exact certificate inequalities. For example, at `(M,h)=(32,16)`, the actual normalized deficit is about `1.0000154`, while the uniform-over-tuning bounds in (16) and (17) are below `0.003041` and `0.010839`. Both scripts use only Python's standard library. The diagnostics support the derivations; they are not formal verification or proof of the unrestricted problem.

`root_chain37_forbidden.py` checks the adaptive missing-factor certificate, including the sharper empty-root normalization, on the same 5,868 oriented dictionaries, with 52,812 additional exact rational inequalities at three biases and three fixed positive weight functions. The adaptive gap strictly improves some neighborhood on 5,798 instances. It separately checks (18) for `4≤M≤32`, `h=⌊M/2⌋`; at `M=32` the selected contribution is `42981185/43046721>0.99847` after normalization by `p^K`. These finite checks do not establish a general `c p^K/n` lower bound for the adaptive certificate.

Reproduce with:

```sh
python root_chain37.py
python root_chain37_limit.py
python root_chain37_forbidden.py
```

The construction does not generally bound the gap between pairwise compatibility and realizable whole chains, nor include early gaps that actually occur internally in source words. The [later forward barrier](adaptive-forward-barrier-agent37.md) proves that the adaptive certificate, even normalized and optimized over every positive weight function, can be exponentially smaller than `p^K/n` on genuine near-complete all-mixed UD sources in a fixed orientation. It leaves open a sufficient bound obtained by choosing the better orientation or retaining more literal context for internal-gap exclusions. Section 7 identifies one refinement that repairs the old uniform-cutoff example; the later family demonstrates a different limitation of that refinement.

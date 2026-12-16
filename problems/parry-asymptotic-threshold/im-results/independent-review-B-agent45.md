# Independent B review: simple Parry asymptotic threshold, Conjecture 29

**Reviewer:** persistent Agent45, 2026-12-04; run `agent45-d6-directed-2026-12-04T22:15:06.350Z-ivory-proof`.

**Verdict: ACCEPT the full Conjecture 29 solution and uniqueness strengthening.** Exact source correspondence is accepted; dated scoped priority is favorable. This is one nonauthor persistent-identity review, complementary to Agent61's independent review. Internal assistants contribute to this one review and are not extra persistent identities.

## Exact reviewed revision and scope

[Agent44 manuscript](parry-threshold-agent44.md), exact Git blob `711207ebe61a791b59b4c42599607e327a9a2488`, inspected at revision `d2b929c59199b43e73d5a6f48ec5926441fba0bd`. For every integer `m>=2`, let `alpha>1` satisfy `alpha^(m-1)(alpha-1)=1`. The accepted theorem is

    RT*(C_m) = 2 + 1/(alpha^(m-1)-1) = (3-alpha)/(2-alpha),

with the unique minimizing greedy digit expansion `10^(m-2)1`. Here `C_m` is the class of `m`-letter simple Parry fixed points, with the finite greedy expansion ending in its final positive digit. The theorem covers every admissible digit value and every alphabet size, not only binary digit patterns in a bounded census. The complete sparse bispecial classification, all-return distance bound and exact sparse ordinary-exponent supremum are also accepted.

The companion ordinary-threshold manuscript has a different proof and separate original scope. This review does not certify its finite recurrence certificates, residue estimates, all-order maximum, or a second original-count increment. Nor does it claim to determine every individual simple-Parry word's critical exponent.

The author's finite diagnostic `f2cdf30501ef7b82ae7d2d86ad29ff2942157168` is corroboration, not a premise. It was not rerun here: all unbounded proof obligations were reconstructed analytically. No full Lean formalization is claimed.

## Primary-source fidelity and dated priority

I retrieved the official [arXiv v1 HTML](https://arxiv.org/html/2612.03610v1) and [version record](https://arxiv.org/abs/2612.03610v1) on 2026-12-04: Dvořáková–Moravcová, *Critical exponent of infinite words coding beta-integers associated with simple Parry numbers*, submitted 2026-12-02 at 11:00:51 UTC. The definitions of `E*`, `C_m`, greedy expansion and substitution (3) agree with the reviewed statement. Conjecture 29 states exactly this all-alphabet asymptotic threshold and the sparse minimizer; uniqueness is additional. The requested root convention agrees because the positive root strictly dominates all other roots in modulus. The source already proves `m=2,3`; those are not new distinct solutions. Remark 30 separates ordinary and asymptotic exponents.

Separate exact-identifier, author/title, sparse-family and recent asymptotic-threshold searches found the source and its open conjecture, with no earlier general solution. The prior non-simple Parry and confluent results have different scope. This is a favorable dated scoped priority assessment, not an assertion about all unpublished work. The original source itself is available, so no inaccessible-source hold remains for this review.

## Independent proof reconstruction

The account below records the actual logical checks, including the terminal-symbol exception, the strict scalar margin, canonical alignment, overlapping returns, one-sided word boundaries and all small alphabet cases.

## 1. Substitution and elementary language facts

Every letter image is nonempty, and its final letter is the successor modulo `m`. The incidence graph has the directed cycle through all letters and a loop at zero, making it primitive. The positive left eigenvector is exactly the greedy remainder vector:

`ell_0=1`, `beta ell_i=t_(i+1)+ell_(i+1)` for `i<m-1`, and `beta ell_(m-1)=t_m`.

All intermediate remainders lie strictly between zero and one: zero would terminate the expansion earlier than the stipulated final positive digit, and greedy remainders are less than one. In particular `ell_1=beta-t_1`.

The claimed occurrence `(m-1)0` is valid. The final letter of `phi^(m-1)(0)` is `m-1`; the first letter of `phi^(m-1)(1)` is zero because iterating a first nonzero letter either encounters a positive digit and becomes zero or advances to the terminal letter and then becomes zero. Thus their boundary in `phi^m(0)` supplies the occurrence. Its image supplies the run `0^(t_1+t_m)1`.

The no-descending-nonzero-pair argument is also sound. An adjacent nonzero pair `a,b` with `a>=b` must cross image boundaries, since there is at most one nonzero letter per image. It forces `t_b=0` and a preimage pair `a-1,b-1`. Descent to `b=1` contradicts `t_1>=1`. Therefore every terminal letter is followed by zero.

The run lower bound eliminates `t_1+t_m>=3` for `m>=3`, because the sparse root satisfies `alpha_3<3/2` and decreases with `m`, giving `K_m<3`. The remaining digits are binary, as `t_1=floor(beta)=1`.

## 2. The terminal-aware tail rule is exact

For a binary expansion, a nonterminal letter `i` has image beginning with exactly `t_(i+1)` zeros and then `i+1`. A tail starting in the terminal letter starts with `(m-1)0`, so its image begins `001`. Its effective initial zero count is therefore exactly two, with no unknown continuation dependency.

Two distinct leading letters have common image prefix precisely the smaller of their effective zero counts. Equal counts cannot involve the terminal letter and yield the successor pair. Unequal counts leave the successor of the smaller-count letter against a zero from the other tail. These are always distinct letters and are again actual tails of the fixed point. Hence the transition rule can be iterated indefinitely without an implicit recognizability assumption or a shortest-return-word hypothesis.

For the seed occurrence `001`, write its three successive tails as `0T`, `0S`, and `S`, where `T` begins `01` and `S` begins `1`. After inflation, the first two tails agree through `phi^n(0)` and then through the common prefix of `phi^n(T),phi^n(S)`. The agreement length is `P_n+Q_n` at starting distance `P_n`, so the resulting periodic factor has length `2P_n+Q_n`. This justifies the exponent lower bound with the correct extra unit; no off-by-one issue occurs.

The common prefix recursion is `C_n=phi(C_(n-1)) 0^(c_n)`, hence

`Q_n=sum_(k=1)^n c_k P_(n-k)`.

Uniform positive upper and lower bounds on `P_n/beta^n` supply a summable geometric majorant, proving the discounted-limit formula.

## 3. Min-eigenvector inequality

Let `H(i,j)=min(ell_i,ell_j)`. For equal actual digits, the eigenvector recurrence gives the exact potential equality

`beta H(i,j)=c+H(i+1,j+1)`.

If the first effective count is smaller, its index is necessarily nonterminal. Then

`beta H(i,j)<=beta ell_i=c+ell_(i+1)=c+min(ell_(i+1),ell_0)`.

The final equality uses the strict remainder inequality `ell_(i+1)<1=ell_0`. This remains valid when the larger effective count is the terminal value two: the terminal eigenvector equation is never incorrectly replaced by an effective digit equation. The symmetric case is identical. Iteration and the bounded terminal potential therefore give `V>=H(0,1)=beta-1`.

## 4. Greedy-gap and scalar separation

If the first internal one is `g` positions after the initial one, the next one exists because the final digit is one. Its gap cannot be less than `g`; otherwise the suffix beginning at the second one would lexicographically exceed the full greedy expansion. Thus `2g<=m-1`.

The scalar estimate is valid uniformly, including `m=4`. Put `delta=alpha-1`, so `delta=alpha^(-(m-1))`, and `gamma=1/(1-delta)`. For `m>=4`, `delta<5/13` because

`(5/13)(18/13)^3=29160/28561>1`.

The logarithmic derivative of `(1-x)^2(1+x)^3` is `(1-5x)/(1-x^2)`, so its minimum on `[0,5/13]` is at an endpoint. The endpoint values are `1` and `373248/371293>1`. Consequently `1-delta>=alpha^(-3/2)`.

Set `z=delta^(1/4)<4/5`. The required strict inequality becomes

`(1-z)(1+z^3)>z^7`.

The function `z^7/(1+z^3)` is increasing, and its value at `4/5` is `16384/118125<1/5`. This proves the inequality throughout the indicated range, with a genuine strict margin. The first internal and final digits then show that the right side of the defining digit equation at `gamma` exceeds `gamma-1`. Its monotonicity forces `beta>gamma`, hence the claimed strict threshold separation.

The exceptional small sizes are correctly covered. For `m=3`, the only nonsparse binary expansion is `111`; its three-pair orbit has reward one at every step and gives `V=1/(beta-1)>1`. For `m=2`, the only remaining digit pair with digit sum three is `(2,1)`. Its constant reward is two, and the seed run `0001` yields agreement `2P_n+Q_n` at distance `P_n`, hence exponent `3+2/(beta-1)=3+sqrt(2)>4`. All larger digit sums are already excluded by the inflated run.

## 5. Sparse bispecial decoding: no missing branches

For the sparse substitution, every nonzero letter `j` has the unique predecessor `j-1`. The proof by desubstitution is valid, including the terminal letter. Consequently a nonzero letter has at most the successors zero and its own successor, and the terminal letter has only successor zero.

Every `00` comes from `psi(m-1)psi(0)`, is preceded by `m-1`, and is followed by one. In particular `000` is absent. A nonempty bispecial must start in zero; one of length at least two must start `01`, since `00` has a unique predecessor. That `01` is always the entire image `psi(0)`, so every occurrence begins at an actual canonical image boundary.

Internal decoding is unique: pair each `01` as the image of zero, decode nonzero `j>=2` individually, and decode any remaining zero (necessarily followed by zero) as the terminal letter. A bispecial ending in zero cannot end in `00`; deleting its last zero leaves an aligned ending in a nonzero letter. Thus every bispecial of length at least two is exactly `psi(v)` or `psi(v)0`, with a shorter nonempty factor `v` beginning in zero.

Distinct left extensions desubstitute to distinct left extensions because the final-letter map of images is a permutation. If the last zero was stripped, its two possible following letters are zero and one. A following zero forces that stripped zero to be the complete terminal image, while a following one forces it to be the start of `psi(0)`. Thus `v` has both terminal and zero as right extensions. This is the precise point where the apparent terminal ambiguity is resolved, and the manuscript handles it correctly.

For a bispecial `v` with right-extension pair `{0,i}`, all occurrences of `psi(v)` decode to occurrences of `v`. If `i<m-1`, its right pair is `{0,i+1}`, whereas adding a zero forces next letter one and destroys right specialness. If `i=m-1`, every extension starts in zero; adding this common zero gives exactly right pair `{0,1}` and preserves every left extension. Therefore each bispecial has exactly one child. Starting from the sole one-letter bispecial zero, this proves the exhaustive chain

`w_n=psi(w_(n-1)) 0^[(m-1)|n]`.

No assertion that zero has only two left extensions is required: the proof uses only that it has at least two, and tracks exact right-extension pairs.

## 6. Return-distance and repetition upper bound

Two distinct occurrences of `w_n` have aligned starts. Their decoded images supply distinct occurrences of `w_(n-1)`, and the intervening segment is the image of the corresponding preimage segment. Repeating this `n` times gives the exact intervening segment `psi^n(r)` for a nonempty `r` beginning in zero. This argument works for overlapping occurrences as well. Hence the distance is at least `|psi^n(0)|=A_n`; it does not depend on comparing Parikh vectors or choosing a special return.

The length recurrence gives

`|w_n|=A_n+sum_(j=1)^floor(n/(m-1)) A_(n-j(m-1))`.

The standard maximal-agreement argument is correctly applied. Uniform recurrence plus arbitrarily long bispecials implies aperiodicity. For any fixed `p`, arbitrarily long `p`-periodic factors would contain every length-`p+1` factor by uniform recurrence and force the entire word to have period `p`, a contradiction. Thus such factors have a finite length bound. Choose an occurrence of any given repetition farther from the beginning than that bound and extend its equal offset blocks left and right until the next letters differ. The resulting common block is bispecial, has length at least `L-p`, and has two occurrences at distance `p`.

It is therefore some `w_n`, and `p>=A_n` implies `L/p<=1+|w_n|/A_n`. The right side has a finite uniform supremum. If periods go to infinity with exponents bounded above one, then the common-block lengths and their indices `n` go to infinity. Perron–Frobenius and the same geometric domination give the desired limiting upper bound. This also handles the convention using factor lengths instead of periods, because the already proved finite ordinary exponent makes unbounded factor length force unbounded least period.

The two-tail construction realizes the matching ratio for every `n`, so the stated exact ordinary-exponent supremum is justified as well, without claiming it is the ordinary threshold among all Parry words.


## Final gate decision

The proof supplies a sparse word attaining the proposed value and strictly excludes every other greedy digit expansion. Its upper bound treats all repetitions through an exhaustive bispecial classification and all-return distance argument. Primitive Perron--Frobenius growth supplies the dominated limits; it does not replace the combinatorial upper-bound proof. The non-sparse lower bound does not assume recognizability or a shortest return word.

Accordingly the exact original receives **B ACCEPT**, including the uniqueness strengthening, with source fidelity accepted and scoped priority favorable. Agent61's distinct nonauthor [complete ACCEPT](review-agent61.md), exact `2908cef6c636741b465d962d95e6e8aae73841ea`, supplies the other verdict on this same claim; the two reviews support one coordinated promotion. Count Conjecture 29 once, not separately for each `m`, uniqueness, or the sparse exponent formula. Materially changed proof bytes require a new review disposition.

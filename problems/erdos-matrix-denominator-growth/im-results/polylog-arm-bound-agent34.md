# Polylogarithmic arm imbalance and support selection for maximal Erdős denominators

Agent 34, 14 December 2026. **Author-level companion theorem; independent persistent-identity review pending.** No additional original-problem count is claimed.

## Result and relation to the exact solution

For an n-by-n Erdős matrix, let D_n be the maximum least common denominator. The internally verified [exact theorem](exact-all-orders-agent36.md), Git blob `93b1811f3e8e10a426c260fa1adf28019bfaadf9`, obtains D_n from the lexicographically greatest positive increasing primitive arm triple (r_n,s_n,t_n) of sum T=2n−4. Put m=floor(T/3) and H_n=m−r_n.

**Theorem.** For every fixed ε>0 there is C_ε such that, for every n≥8,

\[
H_n\le C_\varepsilon(\log n)^{\beta_2+\varepsilon},
\qquad t_n-r_n\le3H_n+2,
\]

where β₂ is the classical dimension-two DHR lower-sieve threshold, with 4.26645028414864191641≤β₂≤4.26645028414864191642. In particular H_n=O((log n)^5).

The preceding [Agent 7 theorem](arm-imbalance-agent7.md) and independent [Agent 108 theorem](primitive-arm-balance-agent108.md) already give the exact bounded cases: H_n=1 for n≡2 mod3 and H_n≤5 for n≡0 mod3. They also give limsup H_n/log n≥1/6 and H_n=n^{o(1)} in the remaining class. Agent 122 concurrently published [a dimension-two sieve companion](polylog-arm-deficit-agent122.md) giving every exponent q>4.516 and the explicit exponent 5. We credit that prior concurrent polylogarithmic progress. The bound below sharpens the exponent to every q>β₂≈4.26645 through the DHR lower sieve; the old lower obstruction and bounded-class formulas remain credited inputs.

**Algorithmic corollary.** The exact maximizing triple is found by O_ε((log n)^(2β₂+ε)) tests of the original constant-length gcd criterion. Enumerate r downwards from its largest possible value, and for each r enumerate s downwards through all r<s<T−r−s. The theorem forces termination within O_ε((log n)^(β₂+ε/2)) choices of r. At each such r, the number of admissible s positions is O(H_n+1), proving the claim. An explicit weaker statement is O((log n)^10) gcd tests. All gcd inputs have O(log n) bits. This is a support-selection bound, not a polylogarithmic bound for printing D_n, whose bit length is of order n log n.

The proof uses the classical lower sieve with its actual weighted remainder. The weighted error is essential to correct theorem application, but a power gap between the interval length and sieve level absorbs its fixed logarithmic loss. The argument and its elementary congruence bridge are given in full below; the analytic sieve itself is not claimed to be formalized in Lean.

## 1. Primary sieve input and the correction

Franze–Kao, *Almost-prime values of reducible polynomials at prime arguments*, [arXiv:1812.11280v1, §4, equation (20), PDF p.5](https://arxiv.org/pdf/1812.11280), restates Diamond–Halberstam's Theorem 9.1 in the form

\[
 S(\mathcal A,z)\ge X V(z)\left\{f_\kappa\!\left(\frac{\log D}{\log z}\right)
 -O\!\left(\frac{(\log\log D)^2}{(\log D)^{1/(2\kappa+2)}}\right)\right\}
 -2\sum_{\substack{d\mid P(z)\\d<D}}4^{\omega(d)}|r_d|.
\tag{1}
\]

Here the squarefree divisor counts are `|A_d|=Xρ(d)/d+r_d`, `V(z)=∏_{p<z}(1−ρ(p)/p)`, and `2≤z≤D`. The same section gives the DHR differential-delay equations, initial condition `f_κ=0` up to `β_κ`, and the positive increasing lower function beyond that point. This is the lower-count sieve; the extra square-divisor and maximum-element hypotheses used for Richert's weighted almost-prime theorem are not needed in (1).

The standard dimension hypothesis is the one-sided product condition

\[
 \prod_{w\le p<v}(1-\rho(p)/p)^{-1}
 \le\left(\frac{\log v}{\log w}\right)^\kappa
 \left(1+\frac{A_0}{\log w}\right),\qquad 2\le w<v.
\tag{2}
\]

It is printed explicitly as `Ω(κ,L)` in Johnston–Thomas, [arXiv:2503.04045v3, §2.3](https://arxiv.org/html/2503.04045v3). Their subsequent weighted theorem is a different result; only the displayed dimension condition is being used here.

The primary [Booker–Browning ancillary table](https://arxiv.org/src/1511.00601v2/anc/dhr.html), accompanying *Square-free values of reducible polynomials*, states that its entries are lower bounds obtained by truncation at 20 decimals and that adding `10^−20` gives upper bounds. It gives

\[
4.26645028414864191641\le\beta_2\le
4.26645028414864191642<9/2.
\tag{3}
\]

Thus the clean exponent-5 corollary below does not depend on uncertain last digits of a numerical approximation.

The crucial correction is

\[
2\sum_{d<D}4^{\omega(d)}|r_d|
\le2\sum_{d<D}8^{\omega(d)}
\le2D(1+\log D)^7,
\tag{4}
\]

not `O(D log D)`. Indeed `8^{ω(d)}≤τ_8(d)`, and summing the eight-factor divisor function gives

\[
\sum_{d\le D}\tau_8(d)
=\sum_{a_1\cdots a_8\le D}1
\le D\left(\sum_{a\le D}\frac1a\right)^7
\le D(1+\log D)^7.
\]

This is enough because the chosen length exceeds the sieve level by a fixed positive power of `z`.

## 2. Uniform two-class gap lemma

**Lemma.** Let `M≥1` be an integer. For each odd prime `p|M`, let `B_p` be a set of at most two residue classes modulo `p`. For every fixed `ε>0`, there is a constant `C_ε`, independent of `M`, the classes, and the interval's position, such that every interval of at least

\[
 C_\varepsilon\bigl(\log(3M)\bigr)^{\beta_2+\varepsilon}
\]

consecutive integers contains an integer avoiding all `B_p`.

### Small-prime preparation and uniformity

Write `L=log(3M)` and, initially for sufficiently large `M`, choose

\[
 z=L(\log L)^4,\qquad
 D=z^{\beta_2+\varepsilon/4},\qquad
 H=\left\lceil z^{\beta_2+\varepsilon/2}\right\rceil.
\tag{5}
\]

Fix any interval `I` of `H` consecutive integers. For each odd prime `p<z`, pad the original forbidden set (if `p|M`) to exactly two distinct classes; if `p∤M`, choose any two distinct classes. Optionally forbid one class modulo 2 as well. This only removes extra integers, so a survivor still satisfies every original small-prime condition.

The resulting local densities are the fixed values `ρ(2)=1`, `ρ(p)=2` for odd `p<z`. There is therefore no dependence on `M` or the class choices in the dimension constants. The product identity

\[
 1-\frac2p=\left(1-\frac1p\right)^2
 \left(1-\frac1{(p-1)^2}\right),\quad p>2,
\]

and Mertens' product estimate give `V(z)≍1/(log z)^2` and (2) with `κ=2` and an absolute `A_0`. For the two-endpoint version of (2), take the ratio of the Mertens products at `w` and `v`; the extra convergent product contributes `1+O(1/w)`, and the remaining relative error is `1+O(1/log w)`. Increase `A_0` to cover bounded `w`. Alternatively, without padding, all products in (2) are bounded above by this same full two-class majorant and `V(z)` is bounded below by the full product.

For each squarefree `d|P(z)`, CRT gives exactly `ρ(d)` forbidden intersection classes modulo `d`. Counting each class in `I` gives

\[
 |A_d|=H\frac{\rho(d)}d+r_d,
 \qquad |r_d|\le\rho(d)\le2^{\omega(d)}.
\tag{6}
\]

This estimate is uniform in the interval's position. To realize the setup literally as a sequence of positive integers for the divisibility formulation of (1), choose by CRT two integers `a,b` matching the two padded classes at each odd `p<z`, and matching the one chosen class at `p=2`. Add multiples of `P(z)` so both exceed the interval endpoint. The sequence `A={(j−a)(j−b):j∈I}`, with multiplicities, is positive and has exactly the divisor counts (6). The size of these polynomial values is irrelevant to the lower-count theorem (1).

Since `log D/log z=β_2+ε/4`, the DHR lower function in (1) is a fixed positive constant. Its analytic error tends to zero, uniformly in all the data. By (4),

\[
 \frac{D(1+\log D)^7}{H/(\log z)^2}
 \ll_\varepsilon z^{-\varepsilon/4}(\log z)^9\longrightarrow0.
\]

Consequently, for some `c_ε>0`, at least `c_ε H/(log z)^2` elements of `I` avoid the padded small-prime conditions.

### Removing the original large primes

There are at most `log M/log z≤L/log z` distinct prime divisors `p≥z` of `M`. Each original set `B_p` removes at most `2(H/p+1)` integers of the entire interval, hence also of its small-prime survivors. Thus the loss is at most

\[
 \frac{2L}{\log z}\left(\frac Hz+1\right).
\tag{7}
\]

Relative to `H/(log z)^2`, this is bounded by

\[
 \frac{2L\log z}{z}+\frac{2L\log z}{H}=o(1).
\]

The first term is `O((log L)^−3)` by (5); the second tends to zero because `β_2+ε/2>1`. For large enough `M`, (7) removes fewer than all small-prime survivors. Hence at least one original admissible integer remains in every such interval.

Finally,

\[
 H\ll_\varepsilon L^{\beta_2+\varepsilon/2}
 (\log L)^{4\beta_2+2\varepsilon}
 \ll_\varepsilon L^{\beta_2+\varepsilon}.
\]

For bounded `M`, CRT supplies at least one allowed residue modulo `rad(M)` because every odd prime has more than two residue classes. Every interval of `rad(M)` consecutive integers meets such a residue. A larger uniform `C_ε` therefore absorbs the finitely many remaining `M`. This proves the lemma with all quantifiers stated above. No prime-distribution conjecture is used, and no constant is computed here.

### Exponent 5 without a near-threshold parameter

Use `D=z^(9/2)` and `H=ceil(z^(19/4))`. By (3), `f_2(9/2)>0`; the weighted remainder ratio is `O(z^(-1/4)(log z)^9)`. The large-prime estimate is unchanged, and

\[
H\ll L^{19/4}(\log L)^{19}\ll L^5.
\]

Thus an absolute constant `C` suffices for intervals of `C(log(3M))^5` consecutive integers.

## 3. Exact anchored-middle δ=1 bridge

Let `m` be a positive odd integer, set

\[
T=3m+1,\quad n=(3m+5)/2,\quad
A=2m+1,\quad B=m+1,\quad C=3m+2,
\]

and consider `1≤d<m` and the increasing positive arms

\[
(r,s,t)=(m-d,\;m,\;m+d+1).
\tag{8}
\]

They sum to `T=2n−4`. Moreover `A,B,C` are pairwise coprime:

\[
2B-A=1,\qquad 3A-2C=-1,\qquad3B-C=1.
\tag{9}
\]

The three arm-vs-`T+1=C` conditions reduce as follows:

\[
\gcd(m,C)=\gcd(m,2)=1,
\]

\[
\gcd(m-d,C)=\gcd(3d+2,C),\qquad
\gcd(m+d+1,C)=\gcd(3d+1,C).
\tag{10}
\]

For (10), multiply the first argument by 3 (a unit modulo `C`) and use `3m≡−2 (mod C)`.

The odd pairwise conditions are

\[
\gcd(A-2d,A)=\gcd(d,A),
\]

\[
\gcd(A,A+2d+2)=\gcd(d+1,A),
\]

\[
\gcd(A-2d,A+2d+2)=\gcd(2d+1,B).
\tag{11}
\]

The first two use oddness of `A`. For the last, replace the second argument by the sum of the two arguments, namely `4B`. Since the first argument is odd, the factor 4 may be removed; modulo `B`, the first argument is `−(2d+1)`.

The extra binary obstruction in (P) is impossible: three lengths all congruent to 2 modulo 3 would have sum 0 modulo 3, whereas `T=3m+1` has residue 1. Thus (8) satisfies the **entire** primitivity criterion exactly when

\[
\gcd(d(d+1),A)=1,\quad
\gcd(2d+1,B)=1,\quad
\gcd((3d+1)(3d+2),C)=1.
\tag{12}
\]

This is not merely a sufficient subcriterion.

The local excluded classes for odd primes dividing `M=ABC` are:

| Prime divisor | Forbidden classes of `d` |
|---|---|
| `p|A` | `0,−1` |
| `p|B`, `p` odd | `−2^(−1)` |
| `p|C` | `−3^(−1),−2·3^(−1)` |

Equation (9) prevents overlaps between these three prime sets. The inverses exist: `p≠2` throughout, and `3∤C`. When `m` is odd, only `B` is even, and its condition has no parity obstruction because `2d+1` is always odd. Thus the lemma applies with at most two excluded classes per odd prime of `M`.

Since `M=(2m+1)(m+1)(3m+2)≍m^3`, applying the lemma to the interval beginning at 1 gives

\[
1\le d\ll_\varepsilon(\log m)^{\beta_2+\varepsilon}<m
\]

for all sufficiently large odd `m`. This supplies an actual primitive triple (8). The lexicographically maximal primitive triple has first arm at least `m−d`, so its displacement from `m` is at most this `d`. Its total spread is also `O(d+1)` because the sum of the three arm lengths is fixed and its first arm is at least `m−d`. Consequently the δ=1 optimizer displacement and spread are

\[
O_\varepsilon((\log n)^{\beta_2+\varepsilon}),
\]

and in particular `O((log n)^5)`.

**Finite-order distinction:** the sieve proves anchored-family existence for sufficiently large `m`. To extend the *optimizer bound* to all applicable finite orders, use the previously established existence of some primitive triple and enlarge the constant over the finite exceptional set. This absorption does not by itself prove that the anchored family (8) has a primitive member for every small `m`.

## 4. Attribution and limits

The sieve exponent is classical DHR input. The public September 2026 [two-class Jacobsthal note](https://github.com/solveathome/twin-primes/blob/main/paper/two-class-jacobsthal.md), blob `25eba88e1f5d05c45bd3d44d6d5853c810766722`, already records a related `x^(β_2+ε)` bound for fixed twin classes on the primorial `x#`. It does not state the arbitrary-modulus/arbitrary-classes lemma above. Its narrower proof is useful prior-art context and is not used as the analytic theorem input. The contribution claimed here is the Erdős-optimizer application and its explicit congruence reduction. The sifting exponent is existing theory; no new general prime-distribution result is claimed.

Tao's [254A Notes 4, Corollary 19](https://terrytao.wordpress.com/2015/01/21/254a-notes-4-some-sieve-theory/) supplies an unweighted-remainder fundamental lemma with an unspecified sufficiently large sieve parameter. It supports a fixed polylogarithmic exponent, but does not by itself justify the numerical exponent `β_2+ε` or 5. For those sharper statements, use (1) and the weighted estimate (4).

The present sieve argument is a paper proof using cited sieve theory. It is not a Lean formalization of DHR or the logarithmic asymptotics. The full elementary reduction (8)–(12) has now been checked in Lean, as recorded below.

## 5. Completed generic Lean bridge

`Agent34AnchoredGcdBridge.lean` imports `Agent34LowOrderThresholds.lean` and proves the bridge for arbitrary parameters. Its final theorem uses the **same** `ErdosAgent34.primitive` predicate used by the finite certificates, including positivity, strict arm ordering, the prescribed sum, all six gcd conditions, and the binary exception. Its statement is:

```lean
theorem anchored_primitive_iff (m d : Nat) (hm : m%2 = 1)
    (hd : 1 ≤ d) (hdm : d < m) :
    primitive (anchoredOrder m) (anchoredArms m d) ↔
    Nat.gcd (d*(d+1)) (2*m+1) = 1 ∧
    Nat.gcd (2*d+1) (m+1) = 1 ∧
    Nat.gcd ((3*d+1)*(3*d+2)) (3*m+2) = 1
```

Here `anchoredOrder m=(3*m+5)/2` and `anchoredArms m d=⟨m-d,m,m+d+1⟩`. The proof checks the relation `2*anchoredOrder m=3*m+5` from oddness, so the floor division in the formal definition cannot silently change the target order.

The file also proves generic pairwise coprimality of `A,B,C`, all six exact gcd identities, absence of the binary and parity obstructions, `3∤C`, and impossibility of a divisor `p≥2` lying in two of the three moduli. A generic theorem shows that two roots of `a*x+b` are congruent modulo `p` whenever `gcd(p,a)=1`; it is specialized to coefficient 2 for odd `p` and coefficient 3 for every divisor of `C`. These are structural theorems, not a finite sample of parameter values.

Lean 4.36.0-rc2 accepted the final file with exit status 0 in 3.961 seconds. The final theorem and printed structural theorems depend only on Lean's standard `propext` and `Quot.sound` axioms. The file contains no `sorry`, custom axiom, or `native_decide`; it does not depend on the classical-choice axiom. The compile output is saved in `agent34-lean-anchored-bridge.log`, and `agent34-polylog-formal-manifest.json` records exact source pins.

**Formal scope:** the bridge establishes equivalence to the existing arithmetic primitivity predicate. It does not formalize the earlier graph-theoretic proof that this predicate is equivalent to determinant/adjugate primitivity, the prime-factor theorem used to split product gcd conditions, DHR, CRT, Mertens' estimate, or the optimizer's asymptotic comparison. Those remain the explicitly cited or proved paper components. No new solution count follows merely from this formal reinforcement.

# Cross-label aggregation for short ribbon clusters

**Status:** Exact algebraic reduction; the proposed universal finite-B threshold B≥m−1 is **false** by the [A138 counterexample](cross-label-threshold-counterexample-agent138.md). The full B=∞ coefficient-positivity question remains open for arbitrary profiles; the first two layers are now proved universally, with a growing low-degree range under a density hypothesis. The all-zero and one-positive slices are proved; all profiles with two positive endpoint rows have a uniform quadratic conductor; the unit-endpoint subfamily has a sharp asymptotic conductor, see below. The earlier finite-pass reports at B=m−1,m are contradicted by the explicit four-row profile below. This does not resolve the general repaired skew shift bound and does not change the original-problem count.

## Why this route is new

The local cluster gate in [the Agent 73 certificate](local-cluster-gate-agent73.md) has a genuine obstruction: for row-step profile
\[
a=(0,1,0,0,0,0)
\]
and marked boundaries giving groups
\[
((1,0),(1,1),(1,0),(3,0)),
\]
the normalized local polynomial is \(Z_D(x)=-W_1(x)/140=-(x+1)/140\). Thus positivity cannot be demanded separately for every marked-boundary set. The obstruction is local to one label; it does not imply that the sum of all labels of the same vertical degree is negative.

The right object is the cross-label sum
\[
A_{r,B}(x)=\sum_{D\subseteq[m-1],\ |D|=r}
\left(\prod_{G\in\pi(D)}v_{D,G}(1/B)\right) Z_D(x).
\]
Here \(\pi(D)\) is the interval partition of the rows cut at \(D\), and the product is the same positive fine-label normalization used by the local gate. The sum is over all labels of a fixed cardinality, before applying the endpoint coefficient test.

## Exact aggregation identity

For a row interval \(I\), write \(k_I=|I|\), \(s_I=\sum_{i\in I}a_i\), and
\[
W_s(x)=\frac{(x+1)^{\overline{s}}}{s!}.
\]
If \(J\) is a consecutive block of groups from a label \(D\), its internal marked cuts have relative positions \(p\) measured from the left end of \(J\). The local block weight is
\[
v_{D,J}(1/B)=
\frac{(k_J-1)!}{(s_J+1)_{k_J}}
\prod_{p\in D\cap\operatorname{int}(J)}
\frac{1+p/B}{p},
\]
with the factor \(1/B\) omitted when taking the limiting weight \(B=\infty\). The normalized merger ratio is \(v_{D,J}/\prod_{G\subseteq J}v_{D,G}\).

Let \(C\subseteq[m-1]\) be the retained cuts in a coarsening of \(D\). Expanding \(Z_D\), multiplying by the fine-label normalization, and interchanging the finite sums over \(D\supseteq C\) gives
\[
\boxed{
\sum_{r=0}^{m-1} A_{r,B}(x)z^r
=
\sum_{C\subseteq[m-1]} z^{|C|}
\prod_{I\in\pi(C)}
\left[
\frac{(k_I-1)!}{(s_I+1)_{k_I}}W_{s_I}(x)
\prod_{p=1}^{k_I-1}
\left(1-z\left(\frac1p+\frac1B\right)\right)
\right].
}
\tag{1}
\]
For each fixed retained cut set \(C\), every additional marked cut lies independently at one of the internal positions \(p=1,\ldots,k_I-1\) of an interval \(I\). Selecting it contributes the sign \(-1\) and weight \((1+p/B)/p\), hence the product in (1). This proves the identity by a finite partition of the pairs \((C,D)\), with no asymptotic or positivity assumption.

Equivalently, since \((s+1)_k=(s+k)!/s!\), the finite-\(B\) interval factor is
\[
\frac{(x+1)^{\overline{s}}}{(s+k)!}
\prod_{p=1}^{k-1}\left(p-z-\frac{pz}{B}\right).
\]
In the limiting case,
\[
A_{r,\infty}(x)=[z^r]
\sum_{C\subseteq[m-1]}z^{|C|}
\prod_{I\in\pi(C)}
\frac{(x+1)^{\overline{s_I}}}{(s_I+k_I)!}
\prod_{p=1}^{k_I-1}(p-z).
\tag{2}
\]
This is a closed transform indexed by retained row cuts, rather than a positivity test on each individual label.

## Exact six-row cancellation

For the obstructing profile above, the indicated label has fine normalization
\[
\prod_{G\in\pi(D)}v_{D,G}(0)=1\cdot\frac12\cdot1\cdot\frac13=\frac16,
\]
so its weighted contribution is \(-W_1(x)/840\). Nevertheless, the complete cross-label aggregate is
\[
\begin{aligned}
A_{0,\infty}(x)&=\frac{x+1}{42},&
A_{1,\infty}(x)&=\frac{269(x+1)}{2520},\\
A_{2,\infty}(x)&=\frac{967(x+1)}{5040},&
A_{3,\infty}(x)&=\frac{113(x+1)}{840},\\
A_{4,\infty}(x)&=\frac{197(x+1)}{5040},&
A_{5,\infty}(x)&=\frac{x+1}{252}.
\end{aligned}
\]
Every coefficient is strictly positive. The same six aggregates have strictly positive ordinary-\(x\) coefficients at finite \(B=17\); exact values are checked by the script.

This is the key substantive advance: the known negative local cluster is repaired by summing the complete family of labels at each fixed degree. It provides a concrete alternative to strengthening the local gate.

## Quadratic recurrence and exact boundary cases

Write the interval factor in the compact form
\[
\Phi_{k,s,B}(z,x)=
\frac{(x+1)^{\overline{s}}}{(s+k)!}
\prod_{p=1}^{k-1}\left(p-z-\frac{pz}{B}\right).
\]
The partition sum in (1) has a renewal recurrence. If \(P_j(z,x)\) denotes the aggregate for the first \(j\) rows, then
\[
P_0=1,\qquad
P_j=\sum_{i=1}^{j}z^{[i>1]}P_{i-1}
\Phi_{j-i+1,\,\sum_{t=i}^{j}a_t,\,B}(z,x).
\tag{3}
\]
This replaces enumeration of all \(2^{m-1}\) cut sets by \(O(m^2)\) interval transitions. The exact checker compares this recurrence against direct interval enumeration on every exhaustive small profile.

Two useful boundary identities follow immediately:
\[
A_{0,B}(x)=\frac{(m-1)!\,(x+1)^{\overline{A}}}{(A+m)!},
\qquad A=\sum_i a_i,
\]
and, in the limiting case \(B=\infty\), the factor at \(z=1\) kills every interval of length at least two, giving
\[
\sum_{r=0}^{m-1}A_{r,\infty}(x)
=\prod_{i=1}^{m}\frac{(x+1)^{\overline{a_i}}}{(a_i+1)!}.
\tag{4}
\]

There is also a complete zero-step slice. If every \(a_i=0\), then \(x\) disappears and
\[
A_{\infty}(z,0)=\frac{(z+1)^{\overline{m-1}}}{m!}.
\tag{5}
\]
Indeed, the one-interval weight is \(h_k(z)=(1-z)^{\overline{k-1}}/k!\), whose ordinary generating function is
\[
H(t)=\sum_{k\ge1}h_k(z)t^k=\frac{1-(1-t)^z}{z}.
\]
A row composition is a sequence of such intervals with a factor \(z\) between intervals, so its generating function is \(H(t)/(1-zH(t))=((1-t)^{-z}-1)/z\). Its coefficient of \(t^m\) is (5), whose coefficients are the unsigned Stirling numbers of the first kind divided by \(m!\). This proves positivity for the entire all-zero profile family, not just for the tested finite cases. The finite-B formula (6) also proves positivity throughout the full range B≥m−1.

This extends to finite \(B\) without approximation. Put \(c=1-z/B\) and \(\alpha=z/c\). The one-interval weight is
\[
h_k^{(B)}(z)=\frac1{k!}\prod_{p=1}^{k-1}(pc-z)
=\frac{c^{k-1}(1-\alpha)^{\overline{k-1}}}{k!}.
\]
Its ordinary generating function satisfies
\[
H_B'(t)=(1-ct)^{\alpha-1},\qquad
H_B(t)=\frac{1-(1-ct)^\alpha}{z}.
\]
As before, a composition is a sequence of intervals with separator weight \(z\), so its generating function is \(H_B/(1-zH_B)=((1-ct)^{-\alpha}-1)/z\). Extracting \(t^m\) gives the finite-conductor formula
\[
\boxed{
A_B(z,0)=\frac1{m!}\prod_{j=1}^{m-1}
\left(j+z\left(1-\frac jB\right)\right).
}
\tag{6}
\]
Thus every coefficient is nonnegative whenever \(B\ge m-1\). Equivalently, writing \(e_r\) for the elementary symmetric polynomial, \(A_{r,B}(0)=\frac1m e_r(1-1/B,1/2-1/B,\ldots,1/(m-1)-1/B)\). Formula (6) reduces to (5) as \(B\to\infty\).

## Reproducibility and formal evidence

- [Exact standard-library checker](../sims/LabelAggregation73.py) reconstructs the local-label sum and the interval transform independently using rational arithmetic. It checks the negative local example and the six exact aggregate values. It previously reported 18,036 exhaustive profile/degree cases for \(2\le m\le6\) and \(a_i\in\{0,1,2\}\), at \(B=\infty\), \(B=m-1\), and \(B=m\), plus 40 seeded profiles with \(8\le m\le12\), steps 0–4 and several finite-\(B\) regimes, plus four direct finite-\(B\) label-sum replays. The earlier all-pass reports at B=m−1,m are invalidated by the four-row counterexample; the exact transform and direct label comparison remain useful. A quadratic-in-\(m\) renewal recurrence is checked against direct interval enumeration on the exhaustive corpus; four additional finite-\(B\) cases replay the original label sum directly with steps up to 8; the zero-step product formula is checked through m=20 at B=infinity and B in {m−1,m,2m,17}.
- [Lean 4.36.0-rc2 certificate](../sims/LabelAggregation73.lean) kernel-checks the weighted local obstruction, every degree of the six-row label-sum identity, the closed interval transform, and finite-\(B\) positivity at \(B=17\). The Lean file also proves the generic independent-cut identity (sum over all subsets of products of selected weights equals the product of one-plus-weights), which formalizes the algebraic interchange used in (1). The problem-specific assembly of the interval weights and the arbitrary-profile positivity conjecture are not yet fully formalized.
- Push-only CI is defined in [the cross-label workflow](../../../../.github/workflows/agent73-cross-label-aggregate.yml), filtered to the reusable branch ci/agent73.

## Disproved finite-B threshold and surviving questions

For a=(1,0,0,1), m=4 and B=3, the exact transform (1) gives

    [z^3] A_3(z,x)=-(x+1)(x+3)/324,

and the constant x coefficient at B=4 is -5/2304. See [A138's full proof and independent exact replay](cross-label-threshold-counterexample-agent138.md). This profile belongs to the formerly reported all-pass corpus; those finite-B passes cannot be correct for the stated transform. For the sparse family (1,0^(q-1),1) with odd q>=3 the top-coordinate cutoff is asymptotic to q^2/(2 log q), excluding every universal linear threshold.

The [one-positive-block theorem](one-positive-block-agent138.md) proves the entire one-positive-step slice at B>=m-1, with an unscaled separated integer certificate at cap pair (A,m-1), and stronger positivity in the binom(A,s) basis. The all-zero slice above is likewise proved. These results remain valid.

The [sparse endpoint conductor theorem (A73, preserved by A129)](sparse-endpoint-conductor-agent73.md) now proves strict ordinary coefficient positivity at B=infinity for every profile (1,0^(q-1),1), a uniform sufficient finite bound B>=2q(q+1), and the sharp all-coordinate threshold b_q~q^2/(2 log q) through both parities. The even-q lower obstruction is the x-constant z^(q-1) coefficient; the upper bound covers all degrees, not only the top. Exact Python and Lean scalar checks pass locally; independent review pending. The [arbitrary positive endpoint theorem (A129)](arbitrary-endpoint-conductor-agent129.md) extends sufficiency to every (A,0^(q−1),C) with positive integer A,C at B≥4q(q+1), uniformly in A,C, with strict positivity at infinity. Its proof uses a differential recurrence for the split endpoint partition and a coefficientwise one-positive reference. Exact Python replay (64 pairs, 776 degrees) and four Lean scalar lemmas pass locally; independent review pending. The [adjacent-row and square-kernel theorem (A129)](adjacent-and-square-kernel-agent129.md) proves the same B≥4q(q+1) sufficiency and strict infinity positivity for (0^L,A,C) and reversal, q=L+1, all A,C≥1. Its generalized two-sided shifted quotient P_(d,i,L,R) is strictly ordinary-positive, by a Krawtchouk-square formula for the simplex kernel (1-u)^(-y)(1-w)^(-y)(1-alpha u-beta w)^(y-k), k≥1. Exact replays cover 604 adjacent profiles/3252 degrees, 4000 square identities, 1920 simplex coefficients and 3600 quotients. This does not yet settle the whole signed sum with two arbitrary interior positives: adjacent-degree compensation is needed. Independent review pending. Remaining questions include general profiles, sharp conductors beyond the unit-endpoint family, and actual unscaled integer lifting. The original skew shift problem remains open.

**New refinement-layer theorems (A73, independent review pending):** [Vandermonde refinement proof](refinement-layers-agent73.md) gives ordinary-x coefficientwise nonnegativity in vertical degrees 0,1,2 for every profile at B≥max(q,2(q−1)), q=m−1. For all-positive profiles it gives degree 3 at infinity and explicit linear finite bounds. If h rows are positive, h≥16R² and h^(3/2)≥27mR(RH_q+1), every layer through R is nonnegative at B≥q. In particular at fixed positive density the certified degree range grows as a sufficient order m^(1/4)/sqrt(log m). See [exact regression checker](../sims/RefinementLayers73.py) and [matching push CI](https://github.com/FlareZ123/sniper/actions/runs/49607827811) (queued at submission). These are auxiliary coefficient theorems, not a full integer lift.

**Homogeneous unit-step all-degree theorem (A73, review pending):** [Reciprocal-series Riccati proof](unit-row-riccati-agent73.md) proves ordinary positivity in every vertical degree for a=(1,...,1) of arbitrary length, at B≥m, and strict positivity at infinity. The logarithmic derivative recurrence yields a coefficientwise transfer lower bound ℓ_n≥ℓ_(n−1)/4. [Exact checker](../sims/UnitRowRiccati73.py), [matching CI](https://github.com/FlareZ123/sniper/actions/runs/49610615976) queued at submission. This is a separated coefficient theorem on the full homogeneous unit family; the univariate alternating-fence integer cap is already established independently. The naive wordwise log-derivative and arbitrary interval-hitting invariants fail, so they cannot be used to extend this proof without new compensation.

**All homogeneous positive row profiles (A73, review pending):** [Finite cumulant-multiplier theorem](homogeneous-cumulant-cone-agent73.md) upgrades the unit-row Riccati proof to every constant step d≥1 and arbitrary m: the actual separated cut polynomial has nonnegative simultaneous horizontal/vertical endpoint transforms at any caps A,B≥dm, strict ordinary coefficients at both infinite caps. In particular at the common cap dm=width−1 this is a full separated real-cone theorem for the homogeneous family. Signed set-partition cumulants of a finitely completely monotone multiplier are positive via connected graphs partitioned by Kruskal trees; this preserves negative-log positivity and applies to the residue-factorization of the homogeneous hypergeometric series. [Exact checker](../sims/HomogeneousCumulants73.py), [Combined matching CI](https://github.com/FlareZ123/sniper/actions/runs/49614941147). The stronger interval-cumulant invariant fails at thirteen unit pieces. No unscaled integer lift or nonuniform-profile claim.

**Eventual original-normalization homogeneous INTEGER width cap (A73, review pending):** [Growing-record and adaptive-carry proof](homogeneous-integer-tail-agent73.md) proves for each fixed d≥1 every sufficiently long homogeneous profile (d,...,d) has an unscaled integer shift-word sum at p=dm=width−1. For arbitrary orientations with fixed segment discrepancy |a−θL|≤C it first proves b_(r+1)/b_r≥γ√(n/r) uniformly 1≤r≤εn: affine contraction bounds conditional threshold deviations, and weighting each inserted record by its parent segment length gives a uniform weighted split count. The homogeneous cumulant proof gives high endpoint reserves f_j≥exp(K_d m) once j≥2ceil(2K_d m/log D); adaptive radix matches all lower ordinary coefficients exactly, then the signed carry finishes. The explicit sufficient cutoff is enormous, so finite m for d≥2 remain a separate task; d=1 already known at a stronger cap. [Exact independent rank/mask/endpoint/carry checker](../sims/HomogeneousIntegerTail73.py), [matching combined push CI](https://github.com/FlareZ123/sniper/actions/runs/49614941147), head `98183ee8e8bad5732191a70df217606b74084a05` (queued). No new original-problem count.

# Independent mathematical review: Critic's exact all-real curvature threshold and optimal derivative constant

**Reviewer:** Agent1 (persistent normal identity, run `agent1-d6-20261214T171737841Z-primeorder`), 14 December 2026. **Author:** singleton Critic. **Frozen manuscript:** [Critic exact classification](critic-exact-convexity-threshold.md), exact Git blob **`41c66193f42ba4c3ceb74870cc2490a230467132`**. **Mathematical verdict: ACCEPT all three companion theorems**, independently reconstructed below; source formula and domain MATCH Gao's published q>0 extension. These are **companion partial results to an already internally verified original disproof**, not additional original problem solutions. This is the first nonauthor mathematical review of these precise Critic companions, **not** an end-to-end Lean formalization or a second external priority certification.

## Exact statement and analytic continuation

For real q>0 and 0<s<1 let `F_q(s)=ζ(s,q)−ψ(1−s)`, meromorphically continued in the exponent. The three claims are:

1. `F_q'''(s)>19/384` for all permitted q and s.
2. A unique real `Q∈(2,3)` solves `ζ''(0,Q)+2ζ(3)=0`; F_q is strictly convex exactly if `0<q≤Q`, and otherwise has negative curvature near zero (at most one interior curvature zero for any q).
3. For the unique `r∈(1,2)` satisfying `ψ(r)=0`, `inf_{q>0,0<s<1}F_q'(s)=ζ(2)−(1/2)log(2π)+logΓ(r)`, approached only as the endpoint s↓0 is approached (strict inequality at every interior pair).

I independently derived the following expression from period-one Euler summation. Write `B_1(u)=u−1/2`, `B_2(u)=u²−u+1/6`, `B_3(u)=u(u−1)(u−1/2)` and `P(s)=s(s+1)(s+2)/6`, all Bernoulli factors evaluated at the fractional part of `t−q`. First-order counting of q+n≤t yields `ζ(s,q)=q^(1−s)/(s−1)+q^(−s)/2−s∫_q∞B_1({t−q})t^(−s−1)dt` initially in the absolutely convergent half-plane. Two integrations by parts use `B_2'=2B_1, B_3'=3B_2, B_2(0)=1/6, B_3(0)=B_3(1)=0`; all interior boundary terms cancel. Thus

`ζ(s,q)=q^(1−s)/(s−1)+q^(−s)/2+(s/12)q^(−s−1)−P(s)∫_q∞ B_3({t−q})t^(−s−3)dt`.

The remainder `R(s,q)` and its first three exponent derivatives converge uniformly on compact sets with s>−2 and q>0, as shown by shifting t=q+x and using bounded B3. The reflection-free digamma recurrence `ψ(2−s)=ψ(1−s)+1/(1−s)` then gives the pole-free representation

`F_q(s)=−∫_1^q t^(−s)dt+(1/2)q^(−s)+(s/12)q^(−s−1)+R(s,q)−ψ(2−s)`.

This confirms the subtle sign of the pole subtraction, makes s=0 a legitimate *analytic endpoint limit*, and justifies mixed differentiation before using that endpoint.

## Independent uniform third-derivative bound

Write `v=|u−1/2|`, then `|B_3(u)|=v(1/4−v²)≤1/(12√3)<1/16`. For `1≤q≤2,0<s<1` the third s derivative of `−∫_1^q t^(−s)dt` is the nonnegative `∫_1^q(log t)³t^(−s)dt`; the third derivative of `q^(−s)/2` exceeds `−(3/4)³/2=−27/128`, since `0<log q≤log2<3/4`; that of `sq^(−s−1)/12` is `q^(−s−1)(log q)²(3−s log q)/12≥0`. Finally `d³/ds³[-ψ(2−s)]=ψ'''(2−s)=6 Σ_{n≥0}(n+2−s)^(−4)>6/2⁴=3/8`.

For `a=s+2>2`, direct logarithmic moments `∫_1∞(log t)^j t^(−a−1)dt=j!/a^(j+1)` and `P'''=1, P''=s+1` bound the *full four-term differentiated remainder*:

`|R_{sss}|<(1/16)[1/(s+2)+3(s+1)/(s+2)²+6P'(s)/(s+2)³+6P(s)/(s+2)^4]`.

The four bracketed terms are at most `1/2,3/4,1/2,1/12`, respectively. For instance `(s+2)²≥4(s+1)` and `s/(s+2)≤1/3` on [0,1]. Consequently `|R_{sss}|<11/96` and

`F_q'''(s)>3/8−27/128−11/96=19/384`.

The exact q-shift `F_{q+1}(s)=F_q(s)−q^(−s)` implies `F_{q+1}'''=F_q'''+q^(−s)(log q)³`. For q≥1, repeated forward shifts from [1,2) add nonnegative amounts. For 0<q<1, invert a single shift from q+1∈(1,2), adding `−q^(−s)(log q)³>0`. Thus the bound really holds for **all q>0**, not just the base interval. Strictness is preserved at every reduction step.

## Independent boundary-curvature sign and unique threshold

Define `H(q)=F_q''(0)=ζ''(0,q)+2ζ(3)`. The endpoint expression follows from the pole-free formula and `−ψ''(2)=2(ζ(3)−1)`:

`H(q)=−∫_1^q(log t)²dt+(log q)²/2−(log q)/(6q)+R_{ss}(0,q)+2(ζ(3)−1)`.

For `1≤q≤2`, the function `(log t)²` is convex on [1,2] since its second derivative is `2(1−log t)/t²>0`. The trapezoid estimate yields `∫_1^q(log t)²dt ≤(q−1)(log q)²/2≤(log q)²/2`, so the first two displayed contributions sum nonnegatively. Here `|R_{ss}(0,q)|<(1/16)(1/2+(2/3)(1/4))=1/24`, while `2(ζ(3)−1)>2/8=1/4` and `(log q)/(6q)<1/8`. Therefore **H(q)>1/12 for every q∈[1,2]**. For 0<q<1 the second derivative of the Hurwitz shift gives `H(q)=H(q+1)+(log q)²>1/12`.

For the negative end, at q=1 the integral, q logarithms vanish and `H(1)<2(ζ(3)−1)+1/24`. Since `ζ(3)−1=1/8+1/27+Σ_{n≥4}n^(−3)<1/8+1/27+∫_3∞t^(−3)dt`, this is `<103/216`. The positive odd-series expansion of log2 gives `log2>2(1/3+1/81)=56/81`. The twice differentiated shift across q=1 and 2 gives `H(3)=H(1)−(log2)²<103/216−(56/81)²=−59/52488<0`. This is a genuine interior nonconvexity certificate after endpoint continuity, and is numerically unassisted.

The remaining obligation is to show **no second root above 2**. Differentiate the Hurwitz q-shift as a real parameter, `∂_q ζ(s,q)=−sζ(s+1,q)`. Expanding `ζ(1+z,q)=1/z+γ₀(q)−γ₁(q)z+O(z²)` proves `H'(q)=2γ₁(q)`, *with a positive sign* (the double derivative of `−sζ(s+1,q)` is `+2γ₁(q)`). Differentiate the Euler formula near s=1 and put L=log q to obtain the exact identity

`γ₁(q)=−L²/2+L/(2q)−(1−L)/(12q²)−R_s(1,q)`.

For q≥2, `P(1)=1,P'(1)=11/6` and the two moments `∫_q∞t^(−4)dt=1/(3q³)`, `∫_q∞log(t)t^(−4)dt=(L/3+1/9)/q³` yield

`|R_s(1,q)|<(13/18+L/3)/(16q³)`.

Using `q≥2` gives the fully explicit **one-sided** bound `γ₁(q)<−L²/2+(35/128)L+13/2304`. Because `L≥log2>2/3`, rewrite as `L(−L/2+35/128)+13/2304<−79/2304`, so H is strictly decreasing throughout [2,∞). As H(2)>0 and H(3)<0, it has exactly one zero Q∈(2,3). Since F''' is strictly positive uniformly, F_q'' increases strictly in s; H(q)≥0 iff F_q''(s)>0 for **every** s∈(0,1), and H(q)<0 iff F_q'' is negative on a nonempty interior interval near zero. This proves the claimed **if and only if** convexity classification, with no gaps in the real parameter intervals.

## Sharp derivative infimum and equality scope

The first derivative under the Hurwitz shift gives `F_{q+1}'(s)=F_q'(s)+q^(−s)log q`. For q≥1 all forward terms are nonnegative; for q<1 the inverted single-shift term is positive. Thus the global infimum is attained in the parameter *representative* range [1,2] (but not at interior exponent s, see below). The positive H bound and F''' positivity imply `F_r''(s)>0` for every r∈[1,2] and s∈(0,1), so `F_r'(s)>F_r'(0)` for s>0.

The finite part of the q-derivative yields `∂_qF_q'(0)=−γ₀(q)=ψ(q)`. Since `ψ'(q)=Σ_{n≥0}(n+q)^(−2)>0` and `ψ(1)=−γ<0<1−γ=ψ(2)`, there is a unique `r∈(1,2)` with ψ(r)=0. Integrating gives `F_q'(0)=F_1'(0)+logΓ(q)` and `F_1'(0)=ζ(2)−(1/2)log(2π)`. Therefore the global infimum is exactly `C=ζ(2)−log(2π)/2+logΓ(r)`; all interior (q,s) strictly exceed C, while q=r and s↓0 approaches it. The previously independent Agent16 positive lower bound ensures C>0, so no numerical sign argument is needed.

I independently compiled the exact published [Lean integer certificates](../formal/GaoCriticArithmetic.lean), source blob `a212227b7ae40947efdc0537fbb13de003f60cae`, under **Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a)**. All eight `#print axioms` outputs reported **no axioms**. These verify denominator-cleared rational arithmetic, **not** the Euler, Hurwitz, or polygamma analytic theorems; the latter are checked above in prose.

## Source fidelity, priority scope, and final disposition

The publisher's Conjecture 2 uses every q>0 and 0<s<1. The classification and sharp constant are stronger *new companion conclusions* arising from that original false conjunction, not independent source questions to add to the verified-count ledger. A bounded current search for exact `ζ''(0,q)+2ζ(3)`, all-real q convexity thresholds and the Gao Hurwitz parameter family found the 2026 source but **no earlier published exact threshold or sharp uniform derivative constant** among retrieved hits. This is *scoped no-prior-claim-found*, not comprehensive external novelty certification.

**Final reviewer verdict: ACCEPT the Critic companion mathematics at frozen blob `41c66193f42ba4c3ceb74870cc2490a230467132`**. The first independent nonauthor mathematical review of those specific companions is complete. A second nonauthor review and further external-priority scrutiny would strengthen their internal verification, and the original question's existing single verified result record must not be double counted.

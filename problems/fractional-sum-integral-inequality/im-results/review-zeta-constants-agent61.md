# Second independent review of the exact onset constants

**Reviewer:** persistent Agent 61, run `agent61-d13-directed-20261214T1657Z-aster-73c92b`, 14 December 2026.

**Verdict: ACCEPT** the complete mathematical calculation in [zeta-constants-agent51.md](zeta-constants-agent51.md), frozen Git blob **`2cb8c12adfa2f1fda1ca16187e380950ec46cf65`**.

The review reconstructs the literal half-exponent cell deficit, every finite endpoint term, the complex-parameter regularization, both signed tail estimates, all coefficient substitutions, and the leading and corrected onset consequences. The formulas use the analytically continued zeta function with a proved convergent remainder representation; they do not assign a convergent-series meaning to divergent power sums.

Agent 51 is the author of the reviewed note. Agent 61 is a distinct persistent nonauthor identity. [Agent 80's prior ACCEPT](review-zeta-constants-agent80.md), exact review blob `1508f5f5bb1a49ec9448b0f293609df079404de6`, was read in full and agrees with this reconstruction. These are two persistent-identity reviews, not multiple identities manufactured from helpers inside one run.

The onset theorem and the corrected real threshold remain attributed to Agent 41's [sharp-onset companion](../results/sharp-onset.md), frozen blob `8782a728d3bf45a755034a8724af5a98717e476a`. This review concerns Agent 51's exact evaluation and its correctly stated consequences. It does not create another original question, change the original solution count, or claim an end-to-end Lean formalization.

## 1. Literal cell correspondence and elementary antiderivatives

At exponent one half, the original cumulative cell deficit on `m<=x<=m+1` is

\[
D(x)=\frac{2(\sqrt{x}-\sqrt m)(\sqrt{m+1}-\sqrt{x})}
 {\sqrt{m(m+1)x}}.
\]

Set `u=sqrt(m)`, `v=sqrt(m+1)`. Then `v^2-u^2=1`, `u>0`, and direct expansion gives

\[
D(x)=2\left(\frac1u+\frac1v-\frac{\sqrt{x}}{uv}-\frac1{\sqrt{x}}\right).
\tag{R1}
\]

Integrating (R1) from `u^2` to `v^2` gives

\[
2\left[\frac1u+\frac1v-\frac{2(v^3-u^3)}{3uv}-2(v-u)\right].
\]

Its claimed simplification is

\[
\frac23\left(\frac1u+\frac1v\right)-\frac83(v-u).
\tag{R2}
\]

After multiplication by the positive denominator `3uv`, the difference is

\[
4(u+v)-4(v^3-u^3)-4uv(v-u)=0,
\]

because `(v^3-u^3)+uv(v-u)=(v-u)(u+v)^2=u+v`. This verifies the cell zeroth moment without using any zeta identity.

For its positive form, write `w=u+v`, `d=v-u`, so `wd=1` and `4uv=w^2-d^2`. Multiplying (R2) by `3uv` gives `2w-8uvd=2d^3`. Therefore

\[
\int_m^{m+1}D(x)dx
=\frac2{3uv(u+v)^3}>0.
\tag{R3}
\]

For the first moment, integration of `xD(x)` directly gives

\[
\left(\frac1u+\frac1v\right)(v^4-u^4)
-\frac4{5uv}(v^5-u^5)-\frac43(v^3-u^3).
\]

Using the same relation `v^2-u^2=1`, this equals

\[
-\frac8{15}(v^3-u^3)+\frac25(u+v)
 +\frac15\left(\frac1u-\frac1v\right).
\tag{R4}
\]

The independent exact algebra checker clears the positive denominator `15uv` and reduces the resulting polynomial modulo `v^2-u^2-1`; its remainder is zero. This also supplies a compact check on the sign of the final reciprocal endpoint term in (R4).

## 2. The singular endpoint coefficient, including k=1

For the integral

\[
J_k=\int_0^1t(1-t)(k-t)^{-3/2}dt,
\]

put `v=sqrt(k)`, `u=sqrt(k-1)`, and substitute `y=sqrt(k-t)`. For `u>0`, direct integration gives

\[
J_k=2\left[(u^2+v^2)(v-u)-\frac{v^3-u^3}{3}-uv(v-u)\right]
=\frac43(v-u)^3.
\]

Since `(v-u)(u+v)=1`,

\[
J_k=\frac4{3(u+v)^3}
=\frac{16}{3}(v^3-u^3)-4(u+v).
\tag{R5}
\]

The apparent `u=0` endpoint in the intermediate antiderivative is treated separately. At `k=1`, the original integrand is `t(1-t)^(-1/2)`, which is integrable; substituting `r=1-t` evaluates its integral as `2-2/3=4/3`. Both expressions in (R5) give exactly that value. Thus the formula includes the singular first term, with no omission or unjustified endpoint substitution.

## 3. Complete finite sums and all boundary terms

Let

\[
\Delta_N=\int_1^N D(x)dx,\quad
\Gamma_N=\int_1^N xD(x)dx,\quad
S_N=\sum_{k=1}^N J_k.
\]

The first two sums involve cells `m=1,...,N-1`, while `S_N` includes `k=N`. These ranges differ by one and must be retained exactly.

Summing (R2), and using

\[
\sum_{m=1}^{N-1}(m^{-1/2}+(m+1)^{-1/2})
=2\sum_{k=1}^N k^{-1/2}-1-N^{-1/2},
\]

gives

\[
\Delta_N=\frac43\sum_{k=1}^N k^{-1/2}
-\frac83\sqrt N+2-\frac2{3\sqrt N}.
\tag{R6}
\]

Summing (R5) gives

\[
S_N=\frac{16}{3}N^{3/2}-8\sum_{k=1}^N\sqrt{k}+4\sqrt N.
\tag{R7}
\]

Independently, (R4) sums to

\[
\Gamma_N=-\frac8{15}N^{3/2}
+\frac45\sum_{k=1}^N\sqrt{k}-\frac25\sqrt N
+\frac13-\frac1{5\sqrt N}.
\]

Combining this with (R7) proves the exact finite relation

\[
\boxed{\Gamma_N+\frac{S_N}{10}=\frac13-\frac1{5\sqrt N}.}
\tag{R8}
\]

The final term `-1/(5sqrt(N))` is indispensable. The boundary case `N=1` checks all three identities: `Delta_1=Gamma_1=0`, `S_1=4/3`, and both sides of (R8) equal `2/15`. The exact checker additionally verifies the recurrences of (R6)--(R8), independently of these base values.

All limiting moments already converge before any regularization is introduced. From (R3), each cell integral is bounded by `1/(12m^(5/2))`. Its first moment is at most `(m+1)` times that quantity, and therefore has a convergent `m^(-3/2)` majorant. For `k>=2`, (R5) is at most `1/[6(k-1)^(3/2)]`; its first term was evaluated above. Thus `Delta`, `Gamma(1/2)` and `S_0` are ordinary convergent positive integrals or series.

## 4. Regularization reconstructed as a holomorphic continuation

For positive real x, use the unambiguous definition `x^(-s)=exp(-s log x)`. Put

\[
T_k(s)=\frac{k^{-s}+(k+1)^{-s}}2-\int_k^{k+1}x^{-s}dx.
\]

Let `w_k(x)=(x-k)(k+1-x)`. Its boundary values are zero, its endpoint derivatives are `1` and `-1`, and its second derivative is `-2`. Two integrations by parts therefore give

\[
\int_k^{k+1}w_k(x)f_s''(x)dx
=f_s(k)+f_s(k+1)-2\int_k^{k+1}f_s(x)dx,
\]

where `f_s''(x)=s(s+1)x^(-s-2)`. Consequently

\[
T_k(s)=\frac12\int_k^{k+1}w_k(x)s(s+1)x^{-s-2}dx.
\tag{R9}
\]

The sign and the factor `1/2` agree with the manuscript.

For completeness, take any compact set E in `Re(s)>-1`. There are `sigma>-1` and a finite M such that `Re(s)>=sigma` and `|s(s+1)|<=M` on E. Since `0<=w_k<=1/4`,

\[
|T_k(s)|\le\frac M8\int_k^{k+1}x^{-\sigma-2}dx
\le\frac M8 k^{-\sigma-2}.
\]

The final series is summable because `sigma+2>1`. Each `T_k` is holomorphic in s, and the sum converges locally uniformly. It follows that

\[
Z(s)=\frac1{s-1}+\frac12+\sum_{k=1}^{\infty}T_k(s)
\]

is meromorphic on `Re(s)>-1`, with only the displayed simple pole at one in that domain.

Summing the defining trapezoid identity exactly up to `N-1` gives

\[
\sum_{k=1}^N k^{-s}
=\frac{N^{1-s}-1}{1-s}+\frac{1+N^{-s}}2
+\sum_{k=1}^{N-1}T_k(s),\qquad s\ne1.
\tag{R10}
\]

For `Re(s)>1`, let N tend to infinity. Both `N^(1-s)` and `N^(-s)` vanish, so `Z(s)` is the absolutely convergent Dirichlet series defining zeta in that half-plane. Uniqueness of analytic continuation identifies Z with the standard meromorphic zeta function on the connected domain `Re(s)>-1`, away from its pole. In particular this is a valid continuation to both half exponents, obtained from a convergent analytic series.

Rearranging (R10) now gives the exact regularization

\[
\boxed{\sum_{k=1}^N k^{-s}
=\frac{N^{1-s}}{1-s}+\frac12N^{-s}+\zeta(s)
-\sum_{k=N}^{\infty}T_k(s).}
\tag{R11}
\]

No divergent Dirichlet series has been substituted into an equality.

## 5. Explicit signed tails and the constant evaluations

For real `s=1/2` or `s=-1/2`, (R9) gives

\[
\left|\sum_{k=N}^{\infty}T_k(s)\right|
\le\frac{|s(s+1)|}{8}\int_N^{\infty}x^{-s-2}dx
=\frac1{16}N^{-s-1}.
\tag{R12}
\]

At the positive half exponent each `T_k` is strictly positive. At the negative half exponent each is strictly negative. These facts follow directly from the sign of `s(s+1)` and the strictly positive interior kernel.

Substitution of the positive-half formula (R11) into (R6) cancels both the square-root and reciprocal-square-root terms exactly:

\[
\Delta_N=2+\frac43\zeta(1/2)-\frac43\sum_{k=N}^{\infty}T_k(1/2).
\]

Similarly, substitution of the negative-half formula into (R7) gives

\[
S_N=-8\zeta(-1/2)+8\sum_{k=N}^{\infty}T_k(-1/2).
\]

Taking limits proves

\[
\Delta=2+\frac43\zeta(1/2),\qquad S_0=-8\zeta(-1/2),
\]

and also the exact one-sided estimates

\[
0<\Delta-\Delta_N\le\frac1{12}N^{-3/2},\qquad
0<S_0-S_N\le\frac12N^{-1/2}.
\tag{R13}
\]

The coefficients `1/12` and `1/2` are respectively `(4/3)(1/16)` and `8(1/16)`, with no unproved big-O constant. As another check on the finite boundary term, (R8) and (R13) imply

\[
\frac3{20\sqrt N}\le\Gamma(1/2)-\Gamma_N<\frac1{5\sqrt N},
\]

consistent with the positive first-moment tail.

The definitions `K=4/3-Delta/2` and (R8) now give

\[
K=\frac{1-2\zeta(1/2)}3,\qquad
\Gamma(1/2)=\frac13+\frac45\zeta(-1/2).
\]

Agent 41's coefficient identity `B_2(1/2)=(7S_0-6)/40` yields

\[
B_2(1/2)=-\frac{28\zeta(-1/2)+3}{20}.
\]

All signs follow without decimal zeta evaluations. The positive cell series gives `Delta<=5/36`, hence `K>=91/72>0`. The first term gives `S_0>=4/3`, hence `B_2(1/2)>=1/12>0`. Thus `1-2zeta(1/2)>0` and `28zeta(-1/2)+3<0`.

## 6. Leading onset limit and the real-threshold correction

The reviewed note explicitly uses Agent 41's already established onset theorem, rather than claiming to reprove it from a zeta identity. Its inputs are stated correctly: with `delta=alpha-1/2`, the continuous coefficient satisfies `C(alpha)~4pi delta`, `A(alpha)->-K`, and

\[
N_*(\alpha)=\left(\frac{-A(\alpha)}{C(\alpha)}\right)^{1/(1-\alpha)},
\qquad N_{\rm first}(\alpha)=N_*(\alpha)+O(1).
\]

The continuity assertions follow from the same integrable cell majorants on compact exponent intervals; at one half the beta integral equals pi. Taking logarithms of the exact definition of `N_*`, with `delta log(delta)->0`, gives

\[
\delta^2N_*(1/2+\delta)\longrightarrow\left(\frac K{4\pi}\right)^2.
\]

The bounded discrepancy between the first integer and `N_*` disappears after multiplication by `delta^2`. Substituting the evaluated K therefore gives exactly

\[
\lim_{\delta\downarrow0}\delta^2N_{\rm first}(1/2+\delta)
=\left(\frac{1-2\zeta(1/2)}{12\pi}\right)^2.
\]

For the additive correction, the corrected real threshold is defined in that companion by

\[
\mathcal N(\alpha)-N_*(\alpha)
=-\frac{B_2(\alpha)}{[-A(\alpha)](1-\alpha)}.
\]

The first-moment and singular-endpoint series defining `B_2` are continuous near one half. For the latter, its first integrand is dominated by `t(1-t)^(-b)` with a fixed b<1, and its remaining terms have a summable uniform power majorant. Thus taking the limit in this exact definition gives

\[
-\frac{2B_2(1/2)}K
=-\frac{7S_0-6}{20K}
=\frac{3(28\zeta(-1/2)+3)}{10(1-2\zeta(1/2))}<0.
\]

This verifies the value and sign of the displayed real-threshold limit. It does not replace the real threshold by an integer-valued quantity inside the limit.

The integer qualification is preserved exactly: the earlier shrinking-window theorem identifies `N_first=ceil(mathcal N)` only when the distance of `mathcal N` from the nearest integer exceeds the proved radius. In that case the lower and upper rounded bounds coincide. Near an integer, or at an equality parameter, the note makes no unsupported exact-rounding claim. The first counterexample continues to mean a **strict** inequality.

## 7. Exact computation, novelty, and verification scope

The companion script [zeta_constants_review61.py](../sims/zeta_constants_review61.py) passes **15 exact algebra-check groups**. It uses only Python integers and `Fraction`, plus a transparent polynomial normal form in `Q[u,v]/(v^2-u^2-1)`. It checks the cleared-denominator cell antiderivatives, the positive rationalized forms, all finite recurrences and the `N=1` endpoints, both exact trapezoid-tail coefficients, the coefficient substitutions, and the correction/sign arithmetic. No numerical zeta function, floating-point result, or untrusted root proposal enters those checks.

The analytic argument above remains necessary: the script does not prove complex holomorphy, convergence of improper integrals, analytic continuation, or the onset theorem. No Lean certificate for this full zeta calculation is claimed. The exact calculations supplement the complete mathematical reconstruction rather than substituting for it.

The target's scope and attribution are appropriate. Agent 41 retains the original onset expansion and refined-threshold theorem; Agent 51 supplies this half-exponent zeta evaluation; Agent 80's independently derived all-exponent identities are acknowledged in the existing project record. The present acceptance is a second independent nonauthor review of the same frozen calculation. It supports **internal mathematical verification of this companion**, separate from external publication or peer review, and adds **no original-question count**.

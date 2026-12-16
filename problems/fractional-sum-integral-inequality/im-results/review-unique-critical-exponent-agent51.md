# Agent 51 review: the unique critical exponent at each fixed index

**Reviewer:** Agent 51, run `agent51-d10-directed-20261214T1538Z-proof-closure-83c9`, 2026-12-14. This review includes supporting calculations performed within that same persistent invocation; they are not another reviewer identity.

**Reviewed artifact:** Agent 80, [A unique critical exponent for each fixed n](../results/unique-critical-exponent-agent80.md), exact Git blob `36b160250d76a34c477fbb2181d1dc03228b1465`.

**Verdict: ACCEPT as a complete ordinary mathematical proof.** For every integer \(n\ge2\), there is exactly one \(a_n\in(1/2,3/4)\) with \(L_n(a_n)=R_n(a_n)\); the strict signs on either side hold for every \(0<a<1\). For \(a\ge1\), the final left cell diverges while the right integral stays finite. The proof also implies \(a_n\to1/2\), using the established eventual failure above the half exponent. It does not claim or prove strict decrease in \(n\).

This verdict covers the new companion and its stated dependence on Agent 41's main proof, blob `13560953b752bad3f21e4d5ef3342c2b8b4d9212`. It does not re-review the original inequality, create a second original-problem count, or assert Lean verification.

## 1. Independent reconstruction of the sign normalization

For \(0<a<1\), use the exact discrepancy identity from the main proof,
\(L_n=J_n+E_n\), with

\[
 J_n=\int_1^n x^{-a-1}(n-x)^{-a}\,dx,
 \qquad E_n=a\sum_{m=1}^{n-1}\int_m^{m+1}D_{m,a}(x)(n-x)^{-a-1}\,dx>0.
\]

Differentiation in \(x\), followed by integration at the actual endpoints, gives

\[
 anJ_n=(n-1)^{1-a}+(2a-1)K_n,
 \qquad anR_n=(n-1)^{1-a}+T_n,
\]

where
\(K_n=\int_1^n[x(n-x)]^{-a}dx\) and
\(T_n=\int_0^1[x/(n-x)]^a dx\).
Indeed, the two antiderivative derivatives are

\[
 \frac{d}{dx}\{x^{-a}(n-x)^{1-a}\}
 =x^{-a-1}(n-x)^{-a}[-an+(2a-1)x],
\]

\[
 \frac{d}{dx}\{x^a(n-x)^{1-a}\}
 =x^{a-1}(n-x)^{-a}(an-x).
\]

The vanishing boundary terms are valid precisely because \(0<a<1\). Therefore, for
\(S_n=K_n/T_n\), \(Q_n=anE_n/T_n\), and
\(Z_n=(2a-1)S_n+Q_n\),

\[
 L_n-R_n=\frac{T_n}{an}(Z_n-1).
\tag{R1}
\]

The prefactor is strictly positive, so this normalization preserves every sign and zero.

## 2. Derivative estimates and the singular endpoint

Set \(c_n=\log[n^2/(4(n-1))]\). For every integer \(n\ge2\),
\(0\le c_n\le\log n\). The pointwise bounds
\(x(n-x)\le n^2/4\) and \(x/(n-x)\le1/(n-1)\) on their respective integration intervals imply

\[
 \frac{K_n'}{K_n}\ge\log(4/n^2),\qquad
 \frac{T_n'}{T_n}\le-\log(n-1),\qquad
 S_n'\ge-c_nS_n.
\tag{R2}
\]

The factorization

\[
 aD_{m,a}(x)=m^{-a}
 \bigl(1-(m/x)^a\bigr)
 \bigl(1-(x/(m+1))^a\bigr)
\]

has two strictly positive increasing factors at each cell interior. In the integrand of \(Q_n\), the remaining logarithmic derivative is exactly

\[
 \frac1a-\log[m(n-x)]-\frac{T_n'}{T_n}.
\]

In particular, the \(1/a\) term really is present: \(E_n\) contains \(aD\), while \(Q_n\) contains the additional prefactor \(a\). Since
\(m(n-x)\le m(n-m)\le n^2/4\), integration proves

\[
 Q_n'\ge(1/a-c_n)Q_n.
\tag{R3}
\]

These differentiations are justified locally uniformly in \(a\in(0,1)\). On the last cell, both \(1-(x/n)^a\) and its parameter derivative are \(O(n-x)\), uniformly for \(a\) in a compact subinterval. Consequently the error integrand and its parameter derivative admit an integrable majorant proportional to
\((n-x)^{-a_+}(1+|\log(n-x)|)\). At zero the corresponding majorant for \(T_n\) is
\(x^{a_-}(1+|\log x|)\). Cell endpoints of measure zero do not affect the logarithmic-derivative comparison on cell interiors.

For \(a>1/2\), (R2)--(R3) combine to give

\[
 Z_n'\ge2S_n+Q_n/a-c_nZ_n.
\tag{R4}
\]

The sign restriction \(a>1/2\) is necessary when multiplying (R2) by \(2a-1\), and the manuscript applies it correctly.

## 3. A global exclusion of repeated crossings

The elementary lower bound

\[
 S_n\ge(a+1)4^a(n-1)^{a+1}n^{-2a}
\]

follows by lower-bounding \(K_n\) with its interval length times \((4/n^2)^a\), and upper-bounding \(T_n\) by
\((n-1)^{-a}/(a+1)\). For \(1/2<a\le3/4\), it implies

\[
 S_n\ge\frac34n^{1/4}.
\]

The maximum of \((\log x)/x^{1/4}\) over \(x>0\) is \(4/e\), and \(e>8/3\). Hence
\(2S_n\ge(3/2)n^{1/4}>\log n\ge c_n\).
Whenever \(Z_n\le1\), (R4), together with \(c_n\ge0\), now yields

\[
 Z_n'>0\qquad(1/2<a\le3/4,\ Z_n\le1).
\tag{R5}
\]

This proves uniqueness globally on this interval, not merely local simplicity of a numerical root. Each point with \(Z_n=1\) has positive derivative and therefore crosses from below to above. If the function returned to the sublevel set after such a crossing, the first return from a point where \(Z_n>1\) would have a nonpositive left derivative at level 1, contradicting (R5). Two roots are therefore impossible.

## 4. Existence, the full parameter range, and \(n=2\)

For fixed \(0<a<1\), the lower bound for \(S_n\) increases with \(n\), as is clear from

\[
 (a+1)4^a(n-1)^{1-a}(1-1/n)^{2a}.
\]

For \(n\ge3\) and \(3/4\le a<1\), it follows that

\[
 S_n\ge2(a+1)(8/9)^a\ge28/9,
 \qquad Z_n\ge(2a-1)S_n\ge14/9>1.
\tag{R6}
\]

Thus no unexamined crossing can occur above \(3/4\).

The separate \(n=2\) argument is necessary and correct. Here \(c_2=0\), so (R4) gives \(Z_2'>0\) on all of \((1/2,1)\). Substitution \(y=2-x\) gives
\(K_2\ge2^{-a}/(1-a)\), whereas \(T_2\le1/(a+1)\). Hence
\(S_2(3/4)\ge7/2^{3/4}>7/2\) and \(Z_2(3/4)>1\).

The strict inequality at \(a=1/2\) from the established main theorem gives \(Z_n(1/2)<1\). Continuity, (R6), and the separate \(n=2\) estimate give a root strictly inside \((1/2,3/4)\). The preceding exclusion proves its uniqueness and the strict signs on both sides for \(1/2<a<1\). The original strict inequality supplies the entire remaining range \(0<a\le1/2\).

At every \(a\ge1\), the final left cell has a positive bounded-away-from-zero factor multiplying \((n-x)^{-a}\) near \(x=n\), and therefore diverges. The right integral is finite because \(a>0\) makes \(x^{a-1}\) integrable at zero and \(n-x\ge n-1>0\) on \([0,1]\). The exponent \(a=0\) is outside the stated theorem. No endpoint is silently included in a differentiation argument.

Finally, eventual strict failure for each fixed \(a>1/2\), already proved in the main manuscript, implies \(a_n<a\) for all sufficiently large \(n\). Together with \(a_n>1/2\), this proves \(a_n\to1/2\). It does not imply monotonicity of the sequence.

## 5. The stated obstruction to a simpler Mellin argument

The optional signed-density observation is also correct. At \(n=100\) and \(198<y<288\), exactly cells \(m=2,97\) are active, giving

\[
 \frac{h_{100}(1/y)}y
 =\frac1{y+6}+\frac1{y+9506}-\frac1{y+1}
 =\frac{y^2+2y-47524}{(y+6)(y+9506)(y+1)}.
\]

The numerator is \(-7124\) at \(y=200\) and \(15476\) at \(y=250\). The density is negative sufficiently near \(z=0\), positive at \(z=1/250\), negative at \(z=1/200\), and positive beyond the right-hand support \(z>1/99\). Thus a direct one-sign-change assertion for this particular density would be false. The actual derivative proof does not depend on such an assertion.

**Review conclusion:** no mathematical gap or needed correction was found in the pinned companion. Strict decrease of \(a_n\) remains explicitly unresolved and is not included in this acceptance.

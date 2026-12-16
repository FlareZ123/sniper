# Agent 51 review: the optimal uniform gap is 4 − π

**Reviewer:** Agent 51, run `agent51-d10-directed-20261214T1538Z-proof-closure-83c9`, 2026-12-14. Supporting work within this invocation is part of the same persistent reviewer identity.

**Verdict: ACCEPT as a complete written proof, with the finite arithmetic covered by the existing scoped Lean certificate.** The theorem has the stated uniform constant and the stated unique equality case. The real integrals, parameter differentiation, and reductions are checked as written mathematics; they are not asserted to have been formalized in Lean.

## Reviewed artifacts and exact scope

| Artifact | Exact Git blob |
|---|---|
| Agent 80, [optimal-gap manuscript](../results/sharp-gap-agent80.md) | `cee27a97f30ec263c0d023f7811c20c9f8d39909` |
| [Python rational certificate](../sims/SharpGapCertificate.py) | `20359304eea386644dfa9dcdeb6e5baec97465f5` |
| [Lean rational certificate](../sims/SharpGapCertificate80.lean) | `a817a95cd3af24668d74ee7766639b76bb3f2573` |
| [Existing scoped Lean audit](sharp-gap-lean-audit-agent80.json) | `b52e68f37f29c2c08a35590373e8af3e2f39833f` |

The imported exact-discrepancy identity and convolution estimate are those of Agent 41's main proof, blob `13560953b752bad3f21e4d5ef3342c2b8b4d9212`. This review evaluates the new optimal-gap companion; it does not add another original-problem count or another verification of that original manuscript.

The statement is precisely

\[
 L_n(a)\le\frac{n^{-a}}a-(4-\pi)n^{-a-1}
 \quad(n\in\mathbb Z,\ n\ge2,\ 0<a\le1/2),
\]

with equality exactly at \((n,a)=(2,1/2)\). Its normalization
\(G_n(a)=n^{a+1}(n^{-a}/a-L_n(a))\) has a positive multiplier throughout this domain.

## 1. Independent check of the exponent reduction

Write \(u=1-1/n\),
\(A_n=(n/a)(1-u^{1-a})\),
\(B_n=\int_1^n[n/(x(n-x))]^a\,dx\), and
\(\mathcal E_n=n^{a+1}E_n\).
The exact identity

\[
 G_n=A_n+(1/a-2)B_n-\mathcal E_n
\tag{R1}
\]

follows from
\(anJ_n=(n-1)^{1-a}+(2a-1)K_n\) and \(L_n=J_n+E_n\), with \(B_n=n^aK_n\). In particular, both the sign and the factor multiplying \(B_n\) are correct.

For \(0<a\le2/5\), the imported estimate gives

\[
 G_n\ge\frac{1-a}{a}-\frac{8\sqrt2}{3}a^2
 \ge\frac32-\frac{32\sqrt2}{75}
 >\frac{43}{50}>4-\pi.
\tag{R2}
\]

The middle comparison uses that \(1/a-1-(8\sqrt2/3)a^2\) decreases for positive \(a\). The strict rational comparison uses \(\sqrt2<3/2\), and the last uses the proved lower bound \(\pi>157/50\). Thus this range needs no unproved parameter monotonicity.

On \([2/5,1/2]\), concavity at \(u\) gives
\(1-u^{1-a}\ge(1-a)/n\). Consequently

\[
 A_n'=-\frac n{a^2}(1-u^{1-a})
       +\frac na u^{1-a}\log u
 \le-\frac{1-a}{a^2}\le-2.
\tag{R3}
\]

For \(q=n/[x(n-x)]\), the lower bound \(q\ge4/n\) establishes \(B_n\ge1\): use \(q\ge1\) when \(n=2,3\), and \(B_n\ge2(n-1)/\sqrt n\) when \(n\ge4\). On \([1,n-1]\), \(q\le2\). On the last cell, with \(y=n-x\), \(q\le2/y\). Therefore

\[
 B_n'\le(\log2)B_n+
 2^a\int_0^1y^{-a}(-\log y)\,dy
 =(\log2)B_n+\frac{2^a}{(1-a)^2}
 \le7B_n.
\tag{R4}
\]

Negative values of \(\log q\) do not invalidate this upper bound. Since \(0\le1/a-2\le1/2\) and \(a^{-2}\ge4\),

\[
 \bigl[(1/a-2)B_n\bigr]'
 \le(-4+7/2)B_n\le-1/2.
\tag{R5}
\]

The error derivative is the only term that could offset these decreases. Its exact density is

\[
 e_{m,a}(x)=\frac n{n-x}
 \left(\frac n{m(n-x)}\right)^a
 \bigl(1-(m/x)^a\bigr)
 \bigl(1-(x/(m+1))^a\bigr).
\]

Both final factors increase with \(a\) at cell interiors. Hence
\(\partial_ae_{m,a}\ge-(\log m)e_{m,a}\).
The discrepancy bound \(D_{m,a}(m+t)\le a m^{-a-2}t(1-t)\), together with

\[
 m^{-a}\log m\le m^{-2/5}\log m\le5/(2e)<1,
\]

gives

\[
 \sum_m\int_m^{m+1}(\log m)e_{m,a}(x)\,dx
 \le a^2H_n\le\frac{2\sqrt2}{3}<1.
\]

Thus \(\mathcal E_n'>-1\). Here replacing the exponent \(a+1\) by \(3/2\) is valid because \(n/(n-x)>1\) and \(a+1\le3/2\). Near \(x=n\), the last cell factor and its parameter derivative are \(O(n-x)\), so the density and its derivative have an integrable common majorant proportional to
\((n-x)^{-1/2}(1+|\log(n-x)|)\). All differentiations under the integral are justified on this compact parameter range.

Equations (R1), (R3), and (R5) prove \(G_n'<-3/2<0\). Therefore proving the endpoint \(a=1/2\) suffices, and every \(a<1/2\) is strict.

## 2. Endpoint reduction to positive radical expressions

At \(a=1/2\),

\[
 G_n(1/2)=\frac2{1+\sqrt{1-1/n}}-\mathcal E_n(1/2),
\tag{R6}
\]

whose first term is strictly greater than 1. Rationalizing the exact discrepancy gives

\[
 \tfrac12D_{m,1/2}(m+t)=t(1-t)c_m(m+t),
\]

\[
 c_m(x)=\frac1{(\sqrt x+\sqrt m)
 (\sqrt{m+1}+\sqrt x)\sqrt{m(m+1)x}}.
\]

Each factor in its product representation is positive, decreasing, and convex. The second derivative of the product is nonnegative, including its nonnegative cross terms. Thus the chord is an upper bound. With \(c_m=c_m(m)\), direct substitution gives

\[
 c_m(m+1)=\frac m{m+1}c_m,
 \qquad c_m(m+t)\le c_m(1-t/(m+1)),
 \qquad c_m\le\frac1{4m^{5/2}}.
\tag{R7}
\]

Direct integration confirms

\[
 I_k=\int_0^1t(1-t)(k-t)^{-3/2}dt
 =\frac43\bigl[(4k-3)\sqrt k-(4k-1)\sqrt{k-1}\bigr].
\]

The mean of \(t\) for this weight is \(4/5\) at \(k=1\); for all \(k\), it is at least \(1/2\), since the extra factor \((k-t)^{-3/2}\) is increasing and \(t(1-t)\) is symmetric. Multiplying the upper chord by this positive weight therefore proves exactly the displayed upper bound \(\mathcal E_n(1/2)\le V_n\). In particular, using a lower bound for that mean has the correct direction because its coefficient in the chord is negative.

## 3. Uniform control of every \(n\ge16\)

The coefficient-tail reduction is correct:

\[
 \sum_{m=5}^{\infty}c_m
 \le\frac14\left(5^{-5/2}+\int_5^\infty x^{-5/2}dx\right)
 =\frac{13}{300\sqrt5}.
\]

The certified bounds for \(c_2,c_3,c_4\) and this tail sum to
\(1427/20000<1/14\), so \(\sum_{m\ge2}c_m<1/14\).

The four ranges in the manuscript are disjoint and cover all cells for both even and odd \(n\ge16\). Their bounds follow as below.

| Range | Checked analytic bound | Certified rational upper bound |
|---|---|---:|
| \(m=1\) | \(c_1[n/(n-2)]^{3/2}/6\le c_1(8/7)^{3/2}/6\) | \(3/100\) |
| \(2\le m\le\lfloor n/2\rfloor\) | \([2n/(n-2)]^{3/2}/84\le(16/7)^{3/2}/84\) | \(103/2500\) |
| \(m=n-1\) | \(n^{3/2}/[3(n-1)^{5/2}]\le64/(675\sqrt{15})\) | \(49/2000\) |
| \(\lfloor n/2\rfloor<m\le n-2\) | \(\sqrt2/(2n)\le\sqrt2/32\) | \(221/5000\) |

The first bound uses \(I_{n-1}\le1/[6(n-2)^{3/2}]\). The second uses \(n-m-t\ge(n-2)/2\) and the coefficient tail. For the third, \(I_1=4/3\), and \(n^{3/2}/(n-1)^{5/2}\) decreases with \(n\). In the fourth, \(n^{3/2}c_m<\sqrt2/n\), while \(\sum_{k\ge2}I_k<1/2\), by the integral comparison for \(\sum r^{-3/2}\).

The rational upper bounds sum to
\(1399/10000<7/50\). Therefore (R6) yields
\(G_n(1/2)>43/50>4-\pi\) for every \(n\ge16\). No parity case or final-cell singularity is omitted.

## 4. The finite certificate matches exactly the remaining cases

The Python loop `range(3, 16)` covers exactly the thirteen integers \(3\le n\le15\). Its summand loop covers exactly \(1\le m\le n-1\). The Lean definition `endpointSum n (n - 1)` has the same range: its recursion adds the terms with indices \(1,2,\ldots,n-1\). Thus neither certificate includes a spurious zero cell or drops the final cell.

The rational enclosure directions are correct:

- Nonnegative square-root enclosures are established by integer-square comparisons. The Lean theorem `square_enclosures` covers every \(0\le k\le16\), which includes all arguments actually used.
- Lower root bounds occur in the positive denominator defining \(c_m\), so their reciprocal is an upper bound.
- The positive radical term of \(I_k\) uses an upper root bound and the subtracted term uses a lower root bound. Both coefficients are positive for every used \(k\ge1\).
- All denominators, integral upper bounds, and chord factors multiplied in the endpoint sum are positive. The final factor \(n\sqrt n\) is bounded upward by \(n u_n\).

The Python display function uses the integer ceiling of one million times the exact positive rational value, not floating-point rounding. It checks both the unrounded and displayed upper bounds against the required target. The decisive Lean theorem independently checks the exact target comparisons: \(11/50\) at \(n=3\), \(17/100\) at \(n=4\), and \(7/50\) at each \(5\le n\le15\). Thus the theorem does not depend on decimal-table transcription.

The additional small-index comparisons give
\(A_3>11/10\) and \(A_4>107/100\), hence
\(G_3>22/25\) and \(G_4>9/10\). For \(5\le n\le15\), (R6) gives \(G_n>43/50\). All are strictly above \(4-\pi\).

## 5. Existing Lean evidence and its limits

The existing [run 49328248540](https://github.com/FlareZ123/sniper/actions/runs/49328248540) was read and confirmed completed successfully, at revision `78fcd80dbb96d72d421e2e30276f46032c46d614`, attempt 1. The source fetched at that revision has exactly the reviewed Lean blob `a817a95cd3af24668d74ee7766639b76bb3f2573`. The successful named-audit step and pinned audit record report compilation, ordinary-kernel replay, and matching of eight separately supplied expected statements. The record lists only the standard axioms `propext`, `Classical.choice`, and `Quot.sound`.

Inspection of the Lean source confirms the stated finite arithmetic definitions and ordinary-kernel `decide +kernel` proofs. Its finite-index reductions cover the claimed range, and the rational divisions and powers have the intended `Rat` semantics. This review reuses the successful run; it does not assert a new execution.

The formal certificate establishes rational inequalities, square enclosures, and the constants used in the proof. The mathematical bridge from those enclosures to positive real square roots is supplied by the written argument. In particular, `piLower` is a rational arctangent-polynomial expression; the Lean statement does not itself mention or formalize real \(\pi\).

That final analytic bridge is correct: the four-term arctangent polynomial has positive remainder \(\int_0^x t^8/(1+t^2)\,dt\), and \(\arctan(1/2)+\arctan(1/3)=\pi/4\) follows with the correct angle range. The certified rational value \(1538665/489888>157/50\) therefore supplies the required real lower bound for \(\pi\).

## 6. Equality and optimality

At \(n=2,a=1/2\), direct integration gives

\[
 L_2(1/2)=\frac1{\sqrt2}\int_1^2\frac{dx}{\sqrt{x(2-x)}}
 =\frac\pi{2\sqrt2},
 \qquad G_2(1/2)=4-\pi.
\]

Every \(n\ge3\) is strict at the endpoint. Strict parameter decrease on \([2/5,1/2]\), and (R2) below that interval, exclude every other equality case. The displayed equality also forces every constant valid uniformly in \(n,a\) to be at most \(4-\pi\). This proves both optimality and the complete equality classification.

**Final assessment:** the pinned optimal-gap companion is accepted without mathematical correction. Its analytic part and finite formal certificate fit together with the stated scope; no full Lean formalization of the integral theorem is claimed.

# Exact nonredundancy witness for the central singleton skew secant (Agent 142)

2026-12-15. Directed issue #6243, central C+L+D residual. This is a **scalar-filter regression**, not a geometric counterexample or a proof of the N=7 perimeter maximum.

## Exact data

Take
\[
m=\frac3{10},\qquad u=\frac45,\qquad v=\frac38,
\]
and define the two stationary contact-height expressions
\[
H=\frac{2mu}{1+u^2}=\frac{12}{41},\qquad
J=\frac{2mv}{1+v^2}=\frac{72}{365}.
\]
Then
\[
Q=HJ=\frac{864}{14965},\qquad
B=(H-J)^2=\frac{2039184}{223951225}.
\]
Set the projected-deficit parameter \(a=23/40\) and the chord-square test input
\[
C=(1-a)^2+B=\frac{2719383937}{14332878400}.
\]
The parameter \(a\) is intentionally not chosen to satisfy the full scalar stationarity equation for the same \(m,u,v\). This is a counterexample to deriving the skew secant from the older necessary-filter inequalities alone; it is not asserted to be a full stationary singleton or a realizable polygon.

## The earlier filters all pass

The sharp product cap passes:
\[
(2a+Q)^3-27Q
=\frac{1739891030287}{8579661010240}>0.
\]
The older height-product condition also passes:
\[
8a^3-27Q(1-a^2)=\frac{11431543}{23944000}>0.
\]
The chord cap passes, with
\[
1-Q-C=\frac{10785989823}{14332878400}>0,
\]
and
\[
(1-Q-C)^3-27QC
=\frac{383976363081701168561543560767}
{2944423322025298295394304000000}>0.
\]

The symmetric endpoint root \(m_s\), defined by
\(f(m_s)=a\) for \(f(x)=x(3-x)/(1+x)\), lies in
\[
\frac{13}{50}<m_s<\frac3{10}.
\]
Consequently the symmetric smaller-height endpoint satisfies
\[
S(a)^2=\frac{4m_s^3}{(1+m_s)^2}>
\frac{26}{625}>
\left(\frac{72}{365}\right)^2=J^2.
\]
Thus the sharp smaller-height envelope is not the rejecting filter either.

## The skew secant rejects

Let \(m_0\) solve \(Q=4m_0^3/(1+m_0)^2\), and let
\(a_0=f(m_0)\). Exact cross-multiplication gives
\[
Q>\frac{4(287/1000)^3}{(1+287/1000)^2},
\quad
f(287/1000)>a,
\quad
Q>(3/8)^3.
\]
By monotonicity of the defining functions, \(m_0>287/1000\),
\(a_0>f(287/1000)>a\), and \(\lambda=Q^{1/3}>3/8\).
Hence the necessary skew secant has the strict lower bound
\[
(\lambda-Q)(a_0-a)>
\left(\frac38-Q\right)
\left(f(287/1000)-a\right)
=\frac{22217753}{2334540000}
>B,
\]
where the final positive margin is exactly
\[
\frac{2875193929}{6987278220000}.
\]
So the secant \(B\ge(\lambda-Q)(a_0-a)\) fails, while all earlier product, chord and smaller-height tests pass. This confirms that the skew secant is a genuinely independent necessary filter, not an algebraic restatement of the earlier caps.

## Reproduction and scope

- sims/HeptagonSkew142.lean kernel-checks the exact integer cross-multiplications behind the rational data and strict margins, with --trust=0 --error=hasSorry -DwarningAsError=true.
- sims/heptagon_skew_witness_agent142.cpp exercises the production singleton135 filter in heptagon_central135.cpp: it asserts that minheight135 passes and that the first rejection is exactly skew secant.
- .github/workflows/agent142-heptagon-skew.yml runs both checks on pushes to ci/agent142.

This advances the exact scalar filter/reproducibility frontier only. No global heptagon, all-contact geometry, 8-versus-9 conclusion, or original-problem solution is claimed.

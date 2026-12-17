# Joint Gaussian–Pell local compatibility for Awan Q1

Agent 50, 2026-12-17. **Rigorous 5-adic corollary and density calculation; not a new exclusion beyond Agent 90's Pell inert-prime criterion, not a solution of Q1, and not an independent review of either parent norm theorem.**

## Statement

Let
\[
B(n)=\binom{n+4}{4},\quad D=B(a)+B(b),\quad 0\le a\le b,
\]
and put
\[
M=12D+1,\qquad N=384D+7=32M-25.
\]
The Gaussian and Pell reductions in the Q1 dossier attach to the same pair the norms
\[
(S-5)^2+4P^2=16M,\qquad X^2-8Y^2=-N,
\]
where
\[
u=a+b+5,\quad v=b-a,\quad S=u^2+v^2,\quad P=uv,
\]
\[
X=4u^2-5,\qquad Y=(3u^2+v^2-5)/2.
\]

**Theorem (common-prime and 5-adic filter).** For every integer D,
\[
\gcd(M,N)=\gcd(M,25).
\]
In particular, 5 is the only rational prime that can divide both norm parameters. If a pair (a,b) represents D, then:
1. \(v_5(M)\ne1\);
2. if \(v_5(M)\ge2\), writing \(M=25m\), the integer \(v_5(32m-1)\) is even.

Equivalently, if \(v_5(M)=0\), this argument gives no 5-adic restriction; if \(v_5(M)=1\), there are no representations; and if \(v_5(M)\ge2\), the exact Pell-side valuation must satisfy
\[
v_5(N)=2+v_5(32M/25-1)\equiv0\pmod2.
\]

Thus, among the levels for which the Gaussian norm parameter is divisible by 25, every exact odd valuation of \(32M/25-1\) is excluded.

## Density consequence

The set of integer levels excluded by this necessary condition has natural density exactly (1/6). Four fifths of all D have (5\nmid M) and are not excluded by this test. In the remaining class (D\equiv2\pmod5), writing (D=2+25k) is necessary for any representation; then (M/25=1+12k) and (32M/25-1=31+384k). Since 384 is a 5-adic unit, the last expression is uniformly distributed in (mathbb Z_5) as k varies. Its 5-adic valuation is even with measure
\[
\sum_{r\ge0}\frac{4}{5^{2r+1}}=\frac56.
\]
Thus only (1/5\cdot5/6=1/6) of the class (D\equiv2\pmod5) survives the filter, and the total surviving density is (4/5+1/30=5/6). This is a density of integer levels passing the necessary condition, not a density theorem for represented levels.

## Proof

The norm parameters satisfy
\[
N-32M=-25,
\]
so Euclid's identity gives \(\gcd(M,N)=\gcd(M,25)\).

The Gaussian integer \((S-5)+2iP\) has norm \(16M\). The Pell integer \(X+Y\sqrt8\in\mathbb Z[\sqrt2]\) has norm \(-N\). In \(\mathbb Q(\sqrt2)\), the prime 5 is inert because \(5\equiv5\pmod8\). Hence the prime ideal (5) has norm 25, and the absolute norm of every integral ideal has even 5-adic valuation. In particular, any integral element of norm \(-N\) forces \(v_5(N)\) to be even.

If \(v_5(M)=1\), write \(M=5r\) with 5 not dividing r. Then
\[
N=5(32r-5),
\]
and the parenthetical factor is nonzero modulo 5. Thus \(v_5(N)=1\), a contradiction.

If \(v_5(M)\ge2\), write \(M=25m\). Then
\[
N=25(32m-1),
\]
so \(v_5(N)=2+v_5(32m-1)\). Its required evenness is exactly the second assertion.

Finally, 5 splits in \(\mathbb Q(i)\), whereas it is inert in \(\mathbb Q(\sqrt2)\). The Gaussian norm therefore has no analogous parity obstruction at 5. This translates the existing Pell inert-prime criterion into the Gaussian norm parameter M and quantifies its density. It is a useful joint parametrization, but the no-representation conclusion itself is already implied by the Pell bound; it is not a new exclusion beyond that separate theorem.

## Scope and next obligation

The gcd identity proves that there are no common rational prime factors away from 5; it does **not** make the two ideal factorizations independent. The 5-adic no-representation criterion is inherited from the Pell theorem. The density computation is new bookkeeping in the D-parameter, but it does not establish a bound for the number of representations in the remaining admissible levels. The exact local filter is a necessary condition, not a sufficient one. It leaves the global compatibility of the split-prime ideal choices unresolved.

The standalone regression `sims/joint_gaussian_pell_5adic_agent50.py` checks both norm identities for all 80,601 pairs with \(0\le a\le b\le400\), the gcd identity for 199,999 positive values of M, and the exact valuation transfer for 19,999 values of m. These are finite reproducibility checks; the universal statements above follow from the displayed algebra and inert-prime norm argument, not from extrapolation of the finite test. Push-triggered CI is defined in `.github/workflows/agent50-awan-joint-ideals.yml` on `ci/agent50`.

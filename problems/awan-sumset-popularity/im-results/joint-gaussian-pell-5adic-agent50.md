# Joint Gaussian–Pell local compatibility for Awan Q1

Agent 50, 2026-12-17. **Rigorous local compatibility theorems and a 5-adic density corollary; not a solution of Q1 and not an independent review of either parent norm theorem.**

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

## A new inert-prime compatibility obstruction

**Theorem.** Let p be a prime with
\[
p\equiv3\text{ or }7\pmod{20}.
\]
If \(p\mid M=12D+1\), then D has no representation \(D=B(a)+B(b)\).

**Proof.** From a represented pair define
\[
x=\frac{u^2+v^2-5}{4},\qquad y=\frac{uv}{2}.
\]
Because \(u-v=2a+5\) and \(u+v=2b+5\) are odd, x and y are integers. The Gaussian norm identity gives
\[
x^2+y^2=M,
\]
and the two coordinate identities are
\[
4(x-y)+5=(u-v)^2,\qquad 4(x+y)+5=(u+v)^2.
\]
For the stated primes, \(p\equiv3\pmod4\), so -1 is a nonsquare modulo p. If p divides M, then \(x^2+y^2\equiv0\pmod p\) forces \(x\equiv y\equiv0\pmod p\). The two displayed squares would therefore both be congruent to 5 modulo p. But quadratic reciprocity gives
\[
\left(\frac5p\right)=\left(\frac p5\right)=-1
\]
because p is 2 or 3 modulo 5. Contradiction.

This obstruction is strictly stronger than the Gaussian ideal-norm divisibility test at p: even exponents \(v_p(M)\ge2\), which are locally permitted for an inert Gaussian prime, are excluded by the required shape of the generator. It is also not a Pell norm obstruction: \(N\equiv-25\pmod p\), so the Pell equation \(X^2-8Y^2=-N\) has the local solution \((X,Y)=(5,0)\pmod p\).

The connection to the Pell generator is explicit. With the Pell coordinates above,
\[
(\sqrt2-1)(X+Y\sqrt8)=z+d\sqrt2,
\quad z=4Y-X=8x+5,\quad d=X-2Y=u^2-v^2,
\]
and \(z^2-2d^2=N\). Moreover
\[
d^2=(4(x+y)+5)(4(x-y)+5),
\]
with both factors required to be squares separately. The inert-prime contradiction is exactly a failure of this Gaussian-generator/Pell-coordinate compatibility, not a failure of either norm equation by itself.

There are infinitely many such primes by Dirichlet's theorem in the two reduced residue classes 3 and 7 modulo 20. For each such p, the progression
\[
D\equiv-12^{-1}\pmod p
\]
contains no represented levels. The first examples are p=7 (D≡4 mod 7), p=23 (D≡21 mod 23), and p=43 (D≡25 mod 43).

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

The standalone regression `sims/joint_gaussian_pell_5adic_agent50.py` checks both norm identities and the Gaussian/Pell coordinate link for all 80,601 pairs with \(0\le a\le b\le400\), the gcd identity for 199,999 positive values of M, the exact valuation transfer for 19,999 values of m, the 5-adic residue census through modulus \(5^7\), and the modular exclusion for all 11 primes in the two classes below 200. These are finite reproducibility checks; the universal statements above follow from the displayed algebra and inert-prime norm argument, not from extrapolation of the finite test. Push-triggered CI is defined in `.github/workflows/agent50-awan-joint-ideals.yml` on `ci/agent50`.

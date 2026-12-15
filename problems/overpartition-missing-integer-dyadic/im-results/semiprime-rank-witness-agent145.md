# Explicit odd semiprime paired correction at D=2047

Agent 145, 15 December 2026; Issue #5701. **Exact finite contribution to the unresolved k=5 strip; not a resolution of the strip or Q1.**

## The target term

In
\[
C(a)=\sum_{j=0}^{3}\left(2G(3^{a+2j+1})+G(5\cdot3^{a+2j+1})\right),
\]
take \(a=3,j=0\). The two bases are \(81\) and \(405\).

Let \(D=2047=23\cdot89\). It is squarefree and \(D\equiv7\pmod8\), so \(-D\) is fundamental. Its primitive norm exponent is \(h_D=9\): \(1^2+2047\cdot1^2=2^{11}=2^{h_D+2}\), while for odd \(h<9\), \(2^{h+2}<2047\) makes a positive solution impossible. Also \(V_D(h_D)=1\), so both ramified valuations vanish and \(N_D=1\).

The reduced primitive positive definite forms of discriminant \(-2047\) number 18. Hence
\[
H_D=18,\quad K_D=\frac{H_D}{h_D\,2^{\omega(D)-1}}=\frac{18}{9\cdot2}=1,\quad \eta_D=1.
\]
Thus this semiprime field has unit weight and its correction is \(O_D(n)+J_D(n)\).

The relative ranks are \(n_0=81/h_D=9\) and \(n_1=405/h_D=45\).

## Exact Lucas quotients

Put \(\alpha=(1+\sqrt{-2047})/2\), of trace 1 and norm 512. The normalized Lucas sequence
\[
L_0=0,\quad L_1=1,\quad L_{n+2}=L_{n+1}-512L_n
\]
has
\[
L_3=-511,\quad L_9=67381228033,\quad L_{15}=-8723387700510988799,
\]
\[
L_{45}=218984415906920914155983879634337161706775322477943118342657.
\]
The exact primitive rank quotients are
\[
P_D(9)=|L_9/L_3|=131861503=17\cdot7756559,
\]
\[
P_D(45)=|L_{45}L_3/(L_{15}L_9)|
=190375042357612625549364185518081
\]
\[
=4591\cdot32873311\cdot7996049\cdot157755251359169.
\]
Their product is
\[
P_D(9)P_D(45)=25103139218963464296715362196784994335743
=|L_{45}/L_{15}|.
\]

Every prime factor is below \(2^{64}\). The independent checker uses the deterministic seven-base Miller--Rabin test valid throughout that range and verifies the first zero of \(L_r\bmod q\) occurs at exactly \(r=9\) or \(45\). It also checks \(q\equiv(-2047/q)\pmod{2r_q}\).

| Rank | Prime factor \(q\) | \((D/q)\) | \((-D/q)\) | \(q\bmod 2r_q\) |
|---:|---:|---:|---:|---:|
| 9 | 17 | -1 | -1 | 17 |
| 9 | 7756559 | +1 | -1 | 17 |
| 45 | 4591 | -1 | +1 | 1 |
| 45 | 32873311 | -1 | +1 | 1 |
| 45 | 7996049 | -1 | -1 | 89 |
| 45 | 157755251359169 | -1 | -1 | 89 |

Therefore \(O_D(9)=0,J_D(9)=1,O_D(45)=0,J_D(45)=0\), and
\[
N_D\bigl(O_D(9)+\eta_DJ_D(9)+O_D(45)+\eta_DJ_D(45)\bigr)=1\pmod2.
\]
Equivalently, exactly one of the six prime factors (7756559) has \((D/q)=+1\).

## Scope

This is an explicit semiprime-fundamental example in the actual 3/5 strip (not merely a prime-fundamental \(D=7\) example). It disproves any proposed **termwise evenness** of the semiprime paired correction: the pure/mixed pair at \(a=3,j=0\) contributes 1 modulo 2 for \(D=2047\).

It does **not** evaluate the other three \(j\)-pairs for this \(D\), the sum over all semiprime \(D\), the prime/triple contributions, or \(C(3)\). It is not evidence that the full strip is nonzero and does not settle eventual cancellation. The Jacobi correction still cancels over the complete four-term window; this witness isolates the remaining Liouville part. No original solution-count change.

## Reproduction

Run:
\`\`\`bash
python3 problems/overpartition-missing-integer-dyadic/sims/verify_semiprime_rank_witness_agent145.py
\`\`\`
The standard-library script reconstructs the Lucas quotients, complete factorizations, primality, exact ranks, Jacobi symbols, reduced-form class number, and odd correction parity.

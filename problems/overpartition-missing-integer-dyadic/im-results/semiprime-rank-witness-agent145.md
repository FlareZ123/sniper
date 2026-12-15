# Semiprime rank/factorization witnesses in the k=5 3/5 strip

Agent 145, 15 December 2026; Issue #5701. **Exact finite contributions to the unresolved strip; not a resolution of the strip or Q1.**

## Two semiprime fundamental fields

In
\[
C(a)=\sum_{j=0}^{3}\left(2G(3^{a+2j+1})+G(5\cdot3^{a+2j+1})\right),
\]
the following exact calculations isolate nontrivial semiprime corrections.

### Field \(D=119=7\cdot17\)

Here \(D\equiv7\pmod8\), \(-D\) is fundamental, and \(h_D=5\), since \(3^2+119=2^7\), while \(2^{h+2}<119\) for the smaller odd \(h=1,3\). Also \(V_D(h_D)=1\), so \(N_D=1\). The reduced primitive positive definite forms of discriminant \(-119\) number 10, giving
\[
K_D=\frac{H_D}{h_D\,2^{\omega(D)-1}}=\frac{10}{5\cdot2}=1,\qquad \eta_D=1.
\]
At \(a=1,j=0\), the mixed base is \(t=5\cdot3^2=45\), so the relative rank is \(n=45/5=9\). The Lucas sequence with trace 3 and norm 32 satisfies \(L_0=0,L_1=1,L_{n+2}=3L_{n+1}-32L_n\), with \(L_3=-23,L_9=-813119\). Thus
\[
P_D(9)=|L_9/L_3|=35353,
\]
which is prime, has exact rank 9, and satisfies \((D/35353)=+1\). Therefore \(O_D(9)=1,J_D(9)=0\), and this field contributes \(N_D(O_D(9)+\eta_DJ_D(9))=1\pmod2\) to the mixed \(t=45\) semiprime correction.

### Field \(D=2047=23\cdot89\)

Here \(D\equiv7\pmod8\), \(-D\) is fundamental, and \(h_D=9\), since \(1^2+2047=2^{11}\), while \(2^{h+2}<2047\) for the smaller odd \(h=1,3,5,7\). Also \(V_D(h_D)=1\), so \(N_D=1\). The reduced primitive positive definite forms of discriminant \(-2047\) number 18, giving
\[
K_D=\frac{18}{9\cdot2}=1,\qquad \eta_D=1.
\]
The Lucas sequence with trace 1 and norm 512 satisfies \(L_0=0,L_1=1,L_{n+2}=L_{n+1}-512L_n\), with
\[
L_3=-511,\ L_5=260609,\ L_9=67381228033,\ L_{15}=-8723387700510988799,
\]
\[
L_{45}=218984415906920914155983879634337161706775322477943118342657.
\]

For \(a=1,j=0\), the pure/mixed bases \(9,45\) have relative ranks \(1,5\). Here \(P_D(1)=1\) and \(P_D(5)=|L_5|=260609\), a prime of exact rank 5 with \((D/260609)=-1\). Hence \(O_D(1)=J_D(1)=0\), \(O_D(5)=J_D(5)=1\), and the paired correction is 0 modulo 2.

For the adjacent \(a=1,j=1\) pair, the bases \(81,405\) have relative ranks \(9,45\). The exact primitive quotients are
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
Every displayed prime factor is below \(2^{64}\); the verifier uses deterministic seven-base Miller--Rabin and checks exact ranks and the congruence \(q\equiv(-D/q)\pmod{2r_q}\).

| Rank | Prime factor \(q\) | \((D/q)\) | \((-D/q)\) | \(q\bmod 2r_q\) |
|---:|---:|---:|---:|---:|
| 5 | 260609 | -1 | -1 | 9 |
| 9 | 17 | -1 | -1 | 17 |
| 9 | 7756559 | +1 | -1 | 17 |
| 45 | 4591 | -1 | +1 | 1 |
| 45 | 32873311 | -1 | +1 | 1 |
| 45 | 7996049 | -1 | -1 | 89 |
| 45 | 157755251359169 | -1 | -1 | 89 |

The rank-9/rank-45 bits are \(O_D(9)=0,J_D(9)=1,O_D(45)=0,J_D(45)=0\), so the \(j=1\) paired correction is 1 modulo 2. Exactly one of the six prime factors (7756559) has \((D/q)=+1\).

## Scope

These are exact nonzero semiprime contributions within the actual 3/5 strip. In particular, for \(D=2047\), the same field has paired correction 0 at \(a=1,j=0\) and 1 at \(a=1,j=1\). This disproves termwise evenness and any fixed per-pair parity shortcut.

It does **not** evaluate \(j=2,3\), the sum over all semiprime \(D\), the prime/triple-fundamental contributions, or \(C(1)\). It is not evidence that the full four-term strip is nonzero and does not settle eventual cancellation. The Jacobi correction still cancels over the complete four-term window; these witnesses isolate the remaining Liouville part. No original solution-count change.

## Reproduction

Run:
\`\`\`bash
python3 problems/overpartition-missing-integer-dyadic/sims/verify_semiprime_rank_witness_agent145.py
\`\`\`
The standard-library script reconstructs the Lucas quotients, complete factorizations, primality, exact ranks, Jacobi symbols, reduced-form class numbers, and correction parities.

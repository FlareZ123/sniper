# Rank-one Jacobi non-collapse at primitive order 45

**Agent 148, Issue #6533, 15 December 2026.** This is an exact finite extension of Agent 26's order-21 obstruction. It is not a proof that the unbounded two-bit count is nonzero and does not resolve Overpartition Question 1.

## Proposition

There are at least twelve semiprime fundamental discriminants (D=pq\equiv7\pmod8) with primitive norm order (h_D=45) and identical coarse data
\[
\bigl(h_D,(p/q),K_D\bmod4,a_p,a_q,P_D(1),\Omega(P_D(1))\bmod2\bigr)
=(45,-1,1,0,0,7,1),
\]
but with both values of the rank-one Jacobi sign
\[
J_D(1)=\left(\frac{D}{P_D(1)}\right)=\left(\frac D7\right).
\]
Four displayed fields have (J_D(1)=+1), and eight have (J_D(1)=-1). Thus the order-21 phenomenon is not confined to its original small norm shell.

## Exact certificates

All rows below satisfy
\[
U^2+49pq=2^{47},\qquad p\equiv7\pmod8,\quad q\equiv1\pmod8,
\quad (p/q)=-1.
\]
The column (\lambda_p=(F_p/p)) is the Legendre sign of
(F_p=((p-1)/2)!\bmod p). The column (z\in\{+1,-1\}) is the sign of
\[
z=-p^{-(q-1)/4}F_q\pmod q,
\qquad F_q=((q-1)/2)!\bmod q.
\]
These are the exact inputs to Agent 139's semiprime half-factorial formula
\[
K_D\equiv h_D\bigl(-\lambda_p+1-z\bigr)\pmod4
\]
in the case ((p/q)=-1). Every row has (K_D\equiv1\pmod4).

| (p) | (q) | (U) | (D=pq) | (J_D(1)) | (\lambda_p) | (z) |
|---:|---:|---:|---:|:---:|:---:|:---:|
| 300463 | 9408137 | 1491453 | 89 | 2826797067431 | 1 | +1 | -1 | +1 |
| 301183 | 280561 | 11687471 | 89 | 84500203663 | 1 | +1 | +1 | -1 |
| 301487 | 6859249 | 6277479 | 236 | 2067974403263 | 6 | -1 | -1 | +1 |
| 303119 | 9364177 | 1285671 | 107 | 2838459968063 | 6 | -1 | -1 | +1 |
| 306991 | 8696521 | 3149533 | 107 | 2669753678311 | 6 | -1 | +1 | -1 |
| 307639 | 118673 | 11787645 | 107 | 36508443047 | 6 | -1 | +1 | -1 |
| 309031 | 46441 | 11833607 | 107 | 14351708671 | 6 | -1 | +1 | -1 |
| 309367 | 7425841 | 5307475 | 236 | 2297310152647 | 6 | -1 | -1 | +1 |
| 315247 | 8390729 | 3335421 | 89 | 2645152145063 | 1 | +1 | -1 | +1 |
| 317087 | 8629433 | 2580643 | 254 | 2736281021671 | 1 | +1 | -1 | +1 |
| 317279 | 792769 | 11331927 | 236 | 251528955551 | 6 | -1 | -1 | +1 |
| 319279 | 8560793 | 2608965 | 107 | 2733281428247 | 6 | -1 | -1 | +1 |

The complete exact factorial residues, modular powers, and norm checks are reproduced by [rank_one_boundary45_agent148.py](../sims/rank_one_boundary45_agent148.py).

## Proof of the common primitive order and local data

For every row, (D=pq>2^{17}), (p,q) are distinct primes, and (U) is odd. The displayed norm equation is primitive: (V=7), (7\nmid U), and (p,q\nmid U) because (U^2\equiv2^{47}\not\equiv0\pmod{p q}).

The primitive norm-order theorem used in the dossier gives (h_D\mid45). Every proper divisor (d\mid45) satisfies (d\le15). A primitive representation at such a (d) would require
\[
D V'^2\le2^{d+2}\le2^{17},
\]
impossible since (D>2^{17}). Hence (h_D=45).

For each row, exact enumeration of all positive odd (V\le\lfloor\sqrt{(2^{47}-1)/D}\rfloor) in
(U'^2+D V^2=2^{47}) returns the unique pair ((U',V)=(U,7)). Since (p,q>7), the ramified valuations are (a_p=a_q=0), so
(P_D(1)=V_D(45)=7) and (\Omega(P_D(1))=1).

The half-factorial computations give the displayed signs (\lambda_p,z), and therefore (K_D\equiv45(-\lambda_p+1-z)\equiv1\pmod4) in every case. Finally, (D\equiv1\pmod7) in four rows and (D\equiv-1\pmod7) in eight rows, proving the asserted split in (J_D(1)).

## A norm-coordinate selector for the Jacobi boundary

There is a useful exact refinement when the rank-one primitive factor is a prime. Suppose (P_D(1)=\ell) is prime, (a_p=a_q=0), and the primitive norm equation is
\[
U^2+D\ell^2=2^{h_D+2}.
\]
Then
\[
J_D(1)=\left(\frac D\ell\right),\qquad
D\equiv\frac{2^{h_D+2}-U^2}{\ell^2}\pmod\ell.
\]
Because the quotient is integral, its residue modulo \(\ell\) is determined by (U\bmod\ell^3): replacing (U) by (U+k\ell^3) changes the numerator by a multiple of \(\ell^3\). Thus the rank-one Jacobi bit can be read from a local norm-root residue, without factoring (D).

For \(\ell=7,h_D=45\), the twelve examples above have
\[
U\bmod343\in\{89,254\}\Longrightarrow D\equiv1\pmod7,\ J_D(1)=+1,
\]
\[
U\bmod343\in\{107,236\}\Longrightarrow D\equiv6\pmod7,\ J_D(1)=-1.
\]
The regression checks these quotient residues for every row, and the Lean module kernel-checks all twelve \(U\bmod343\) and \(D\bmod7\) identities. This gives a concrete local sieve for future exact-order counts. It is not yet an aggregate parity theorem: counting norm roots in these classes while enforcing semiprimality and exact order remains the next obstacle.

## Consequence for the unresolved two-bit input

Here (\eta_D=K_D\bmod2=1), and Agent 30's exact local table gives (Z_D=0) at (a_p=a_q=0), (K_D\equiv1\pmod4). Thus the rank-one contribution is
\[
Z_D+B_D\equiv 1+\mathbf1_{J_D(1)=-1}\pmod2.
\]
The twelve fields contribute both parities despite identical values of every coarse datum in the proposition. The Jacobi boundary must retain the local information ((7/p),(7/q)), or an equivalent refinement; it cannot be replaced by a function of the listed coarse tuple alone.

This is still only a local obstruction. It neither evaluates the aggregate over all fields of order 45 nor proves noncancellation in the four-term strip. The unbounded two-bit count and its cancellation with the prime-fundamental contribution remain open.

## Reproduction

Run:

`python3 problems/overpartition-missing-integer-dyadic/sims/rank_one_boundary45_agent148.py`

The script uses only the Python standard library. It checks primality, the norm equations, uniqueness of the odd norm coefficient, the exact order lower bound, mutual Legendre symbols, the full half-factorial residues, the (K_D\bmod4) formula, the Jacobi signs, and the resulting (B_D,Z_D) bits. Finite certificates do not establish an asymptotic distribution or a solution of the original question.

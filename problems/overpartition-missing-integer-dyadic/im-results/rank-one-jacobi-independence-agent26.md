# Rank-one Jacobi boundary is independent of the existing coarse semiprime data

**Status:** exact finite obstruction, independently reproducible arithmetic; not a resolution of the unbounded two-bit count or of Question 1.

## Statement

For the semiprime exact-order contribution in Agent 139's notation, the rank-one term contains
\[
B_D=(a_p+1)(a_q+1)\left(O_D(1)+\eta_D\,[J_D(1)=-1]\right)\pmod 2,
\]
where \(O_D(1)=\Omega(P_D(1))\bmod2\), \(J_D(1)=(D/P_D(1))\), and \(\eta_D=K_D\bmod2\). The examples below show that the unresolved Jacobi sign cannot be inferred from the tuple
\[
\bigl(h_D,\ (p/q),\ K_D\bmod4,\ a_p,\ a_q,\ P_D(1),\ \Omega(P_D(1))\bmod2\bigr).
\]
In fact, two fields have identical values of every entry in this tuple and opposite values of both \(J_D(1)\) and \(B_D\).

## Two exact certificates

Take
\[
D_+=171151=31\cdot5521,\qquad D_-=170743=1511\cdot113.
\]
The four displayed factors are prime, the factors are distinct, and in both cases \(p\equiv7\pmod8\), \(q\equiv1\pmod8\), so \(D\equiv7\pmod8\) is squarefree.

The primitive norm representations are
\[
47^2+171151\cdot7^2=2^{23},\qquad
149^2+170743\cdot7^2=2^{23}.
\]
Thus both fields occur at norm exponent \(t=21\). The norm-order divisibility property \(h_D\mid t\) leaves only \(h_D\in\{1,3,7,21\}\). Since both \(D>512\), a positive norm coefficient \(V\) would give
\[
U^2+DV^2\ge D>512\ge2^{h_D+2}
\]
for each proper divisor \(h_D\in\{1,3,7\}\). Hence \(h_D=21\) in both cases.

At exponent 21, the admissible odd coefficients satisfy \(V\le7\). Exact enumeration of \(V=1,3,5,7\) gives only \(V=7\): the corresponding remainders \(2^{23}-DV^2\) are, respectively,
- for \(D_+\): \(8217457,6848249,4109833,2209=47^2\);
- for \(D_-\): \(8217865,6851921,4120033,22201=149^2\).

The ramified primes are larger than 7, so \(a_p=a_q=0\) and
\[
P_D(1)=V_D(21)=7,\qquad O_D(1)=\Omega(7)=1
\]
for both fields.

Both mutual Legendre symbols are negative:
\[
\left(\frac{31}{5521}\right)=-1,\qquad
\left(\frac{1511}{113}\right)=-1.
\]
A direct enumeration of primitive reduced positive forms of discriminant \(-D\) gives
\[
H_{D_+}=H_{D_-}=210.
\]
Consequently the semiprime class-number quotient is
\[
K_D=\frac{H_D}{2h_D}=\frac{210}{42}=5\equiv1\pmod4,
\]
so \(\eta_D=1\) in both cases. The half-factorial formula independently gives the same residue. Its exact intermediate values are:
\[
\begin{array}{c|rrrrrr}
(p,q)&F_p&F_q&p^{-s}\bmod q&z\bmod q&(F_p/p)&K_D\\
(31,5521)&1&765&4756&5520&+1&1\\
(1511,113)&1510&15&15&1&-1&1
\end{array}
\]
where \(s=(q-1)/4\), \(F_r=((r-1)/2)!\bmod r\), and for \((p/q)=-1\), \(z=-p^{-s}F_q\bmod q\). This is also checked by the Lean module below.

The pair is not isolated within this small shell. The reproduction program exhausts every positive odd \(U\le\sqrt{2^{23}-1}\), filters all semiprime exact-order rows with \(P_D(1)>1\), and computes both \(K_D\bmod4\) by reduced forms and by the half-factorial formula. It finds 30 such fields in 9 groups with the same coarse tuple \(((p/q),K_D\bmod4,a_p,a_q,P_D(1),\Omega(P_D(1))\bmod2)\). Three groups contain both Jacobi signs:
- \((-1,1,0,0,7,1)\): five \(J=+1\), one \(J=-1\);
- \((+1,0,0,0,7,1)\): four \(J=+1\), five \(J=-1\);
- \((-1,3,0,0,7,1)\): two \(J=+1\), two \(J=-1\).

The first group contains the two displayed certificates. This is exhaustive for the finite \(t=21\) shell only; it is not evidence of an asymptotic distribution.

The Jacobi signs, however, are opposite:
\[
J_{D_+}(1)=\left(\frac{171151}{7}\right)
=\left(\frac17\right)=+1,
\qquad
J_{D_-}(1)=\left(\frac{170743}{7}\right)
=\left(\frac67\right)=-1.
\]
Quadratic reciprocity gives a useful explicit evaluation route for the missing sign. Since \(p\equiv3\pmod4\) and \(q\equiv1\pmod4\),
\[
J_D(1)=\left(\frac{pq}{P}\right)
=(-1)^{(P-1)/2}\left(\frac{P}{p}\right)\left(\frac{P}{q}\right).
\]
Thus the remaining local data can be represented by the two Jacobi symbols of \(P\) modulo the ramified primes, without factoring \(P\). For \(D_+\), these symbols are \(((7/31),(7/5521))=(+1,-1)\); for \(D_-\), they are \(((7/1511),(7/113))=(+1,+1)\). The reciprocity sign is \((-1)^3=-1\) in both cases, giving the opposite \(J_D(1)\) values above.

For both fields \(k=K_D\bmod4=1\) and \(a_p=a_q=0\), so the both-even local Z-weight is \(u=a_p/2=0\). Therefore
\[
\begin{array}{c|cc}
 &D_+&D_-\\
\hline
h_D&21&21\\
(p/q)&-1&-1\\
K_D\bmod4&1&1\\
(a_p,a_q)&(0,0)&(0,0)\\
P_D(1)&7&7\\
O_D(1)&1&1\\
J_D(1)&+1&-1\\
Z_D&0&0\\
B_D&1&0\\
Z_D+B_D\bmod2&1&0
\end{array}
\]

## Consequence for the open arithmetic reduction

This is an exact counterexample to any proposed reduction of the rank-one boundary bit to only the existing coarse data \((h_D,(p/q),K_D\bmod4,a_p,a_q,P_D(1),\Omega(P_D(1))\bmod2)\). Even fixing all of those entries, the Jacobi term can change the semiprime rank-one contribution. Any successful evaluation of the remaining aggregate must retain additional information, at least enough to distinguish the residue of \(D\) against the prime factors of \(P_D(1)\), or prove a cancellation across fields that does not occur termwise.

This does **not** show that the aggregate \(\sum_D B_D\) is nonzero, does not rule out cancellation with the prime-fundamental sector, and does not resolve the source's eventual congruence. It is a local obstruction that narrows the possible proof routes.

## Reproduction and formal checking

- [rank_one_boundary26.py](../sims/rank_one_boundary26.py) uses only the Python standard library. It checks primality, the norm equations, uniqueness of the odd norm coefficient at exponent 21, reduced-form class numbers, the mutual Legendre symbols, the half-factorial formula, and the opposite rank-one B bits. Run with python3 rank_one_boundary26.py.
- [RankOneBoundary26.lean](../sims/RankOneBoundary26.lean) kernel-checks the norm identities, primality by trial division, modular inverse residues, half-factorial/Euler-character calculations, the common \(K_D\bmod4\), the opposite Jacobi values, and the resulting B bits. It also proves the elementary exclusion of the proper norm-order divisors 1, 3, and 7 for \(D>512\). Run with Lean 4.36.0-rc2: lean --trust=0 --error=hasSorry -DwarningAsError=true RankOneBoundary26.lean.
- The Lean arithmetic is kernel-checked with no sorryAx; the generic no-lower-norm lemma reports only the standard propext and Quot.sound dependencies, and the B-bit theorem additionally reports standard Classical.choice. The reduced-form class-number count and the uniqueness enumeration are independently checked by the exact Python program, not claimed as Lean theorems.

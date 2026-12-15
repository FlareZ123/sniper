# Low 2-primary layers controlling the Deuring excess (Agent 133)

**Status:** exact structural reduction of the mod-eight class-group excess; the all-field cancellation in Issue #5701 remains unresolved.

## The invariant-factor parameter

Retain the notation of [the Deuring excess reduction](class-group-excess-agent133.md). For an order discriminant \(-m\) with \(h_m=t\) odd, let \(C_m\) be its proper class group, \(c_m\) the class above 2, and
\[
Q_m=C_m/\langle c_m\rangle,\qquad K_m=|2Q_m|.
\]
Genus theory gives
\[
\dim_{\mathbb F_2} C_m[2]=r=\omega(m)-1.
\]
Since \(\langle c_m\rangle\) has odd order, the 2-Sylow subgroup of \(Q_m\) is isomorphic to that of \(C_m\). Write
\[
P_m\cong\prod_{i=1}^{r}\mathbb Z/2^{e_i}\mathbb Z,\qquad e_i\ge1,
\]
and let \(u_m\) be the odd part of \(|C_m|\), divided by \(t\). This is an odd positive integer because \(t\mid |C_m|\) and \(t\) is odd. Put
\[
s_m=\sum_{i=1}^{r}(e_i-1)=v_2(|C_m|)-r.
\]
The doubling map on each cyclic factor has image of order \(2^{e_i-1}\), while its image on the odd part is the whole odd part. Therefore
\[
\boxed{K_m=2^{s_m}u_m.}
\]

## Exact contribution table modulo eight

The summand of \(E(t)\) from \(m\) is \(2^{\omega(m)-1}(K_m-1)\). Substituting \(K_m=2^{s_m}u_m\), with \(u_m\) odd, gives:

| \(\omega(m)\) | 2-primary layer | Contribution modulo 8 |
|---:|---|---:|
| 1 | necessarily \(s_m=0\) | \(u_m-1\pmod 8\) |
| 2 | \(s_m=0\) | \(2(u_m-1)\pmod 8\) |
| 2 | \(s_m=1\) | \(2\) |
| 2 | \(s_m\ge2\) | \(6\) |
| 3 | \(s_m=0\) (elementary abelian) | \(0\) |
| 3 | \(s_m\ge1\) (non-elementary) | \(4\) |
| \(\ge4\) | arbitrary | \(0\) |

Thus
\[
\begin{aligned}
E(t)\equiv{}&
\sum_{h_m=t,\,\omega=1}(u_m-1)
+2\sum_{h_m=t,\,\omega=2,\,s_m=0}(u_m-1)\\
&+2\,\#\{m:h_m=t,\omega=2,s_m=1\}
+6\,\#\{m:h_m=t,\omega=2,s_m\ge2\}\\
&+4\,\#\{m:h_m=t,\omega=3,s_m\ge1\}
\pmod8.
\end{aligned}
\]
All \(\omega\ge4\) orders vanish. The only odd class-number quotients required are for one-prime fields and the \(\omega=2,s=0\) layer.

## Transfer through nonmaximal conductors

The preceding table applies to every order, but its parameters can be made more explicit. Write
\[
-m=-Df^2
\]
with \(-D\) the fundamental discriminant and \(f\) odd. Since \(D\ge7\), both the maximal and nonmaximal orders have unit group \(\{\pm1\}\). The ring-class-number formula is therefore
\[
H_m=H_D f\prod_{q\mid f}\left(1-\frac{\chi_D(q)}q\right)
=H_D\prod_{q^e\parallel f}q^{e-1}(q-\chi_D(q)),
\]
where \(\chi_D(q)=\left(\frac{-D}{q}\right)\), including \(\chi_D(q)=0\) when \(q\mid D\).

Set
\[
s_D=v_2(H_D)-(\omega(D)-1).
\]
Because \(\omega(m)=\omega(D)+\#\{q\mid f:q\nmid D\}\), taking 2-adic valuations in the ring-class formula gives the exact transfer law
\[
\boxed{s_m=s_D+
\sum_{\substack{q\mid f\\q\nmid D}}
\bigl(v_2(q-\chi_D(q))-1\bigr).}
\tag{6}
\]
A conductor prime \(q\mid D\) contributes the odd factor \(q^e\) and does not change the genus rank. A conductor prime \(q\nmid D\) adds one to \(\omega\), and its class-number factor adds \(v_2(q-\chi_D(q))\) to \(v_2(H)\), explaining the subtraction of one in (6).

Every prime divisor of an eligible order discriminant \(m\) is \(1\) or \(7\pmod8\), by the primitive norm equation and \((2/p)=1\). Hence for every \(q\mid f\), \(q\nmid D\), the local increment in (6) is never one:
\[
v_2(q-\chi_D(q))-1=
\begin{cases}
0,&q\equiv1\pmod8,\ \chi_D(q)=-1,\\
0,&q\equiv7\pmod8,\ \chi_D(q)=+1,\\
\ge2,&q\equiv1\pmod8,\ \chi_D(q)=+1,\\
\ge2,&q\equiv7\pmod8,\ \chi_D(q)=-1.
\end{cases}
\tag{7}
\]
The four cases are exactly the residues of \(q-\chi_D(q)\) modulo eight. Thus conductor primes either leave \(s\) unchanged or raise it by at least two; they can never create a new \(s=1\) layer from \(s_D=0\).

The odd quotient also transfers explicitly. If \(\operatorname{odd}(n)=n/2^{v_2(n)}\), then
\[
\boxed{
u_m=\frac{\operatorname{odd}(H_D)
\prod_{q^e\parallel f}q^{e-1}\operatorname{odd}(q-\chi_D(q))}
{t}.}
\tag{8}
\]
The quotient is integral because \(t=h_m\) divides \(H_m\) and is odd. Equations (6) and (8) show that the nonmaximal-order contribution is not an independent unknown class-group invariant: it is determined by the fundamental class number and explicit local conductor factors.

In particular, for the \(\omega(m)\le3\) layers that can affect \(E(t)\pmod8\), the fundamental discriminant \(D\) has at most three prime factors and there are at most two conductor primes outside \(D\). The maximal-order 2-primary data and at most two explicit local terms control every nonmaximal conductor layer.

## Rédei data for the fundamental part

For a fundamental discriminant \(-D\) with \(\omega(D)\) prime factors, the classical Rédei matrix gives
\[
r_4(C_D)=\omega(D)-1-\operatorname{rank}_{\mathbb F_2}R_D.
\]
Consequently:

- At \(\omega(D)=2\), \(s_D=0\) iff the \(1\times1\) Rédei matrix has full rank. If its entry is zero, \(s_D\ge1\); distinguishing \(s_D=1\) from \(s_D\ge2\) is an 8-rank question.
- At \(\omega(D)=3\), \(s_D\ge1\) iff the \(2\times2\) Rédei matrix is singular.
- At \(\omega(D)=1\), \(s_D=0\), and the class number is odd.

Combining this with (6) means the complete low-layer classification for nonmaximal orders can be organized using: the fundamental 4-/8-rank data, at most two conductor primes with the local signs in (7), and the odd factors in (8). No assertion that the maximal-order Rédei matrix alone determines a nonmaximal order is being made.

## Relation to the four-term question

The previous exact identity
\[
2T_b\equiv-2E(3^b)-E(5\cdot3^b)\pmod8
\]
still governs the target window. The present theorem does not evaluate these four-term sums and is not a disproof or proof of eventual cancellation. It is an exact reduction of every contributing summand to fundamental class-number data and explicit conductor factors, preserving all nonfundamental order discriminants.

## Formal and computational checks

- TwoPrimaryExcess133.lean has eleven named theorems, all passing strict Lean 4.36.0-rc2 with --trust=0 and warningAsError; their reported axioms are limited to propext and Quot.sound. It proves the scalar residue table, the four local residue cases in (7), and the vanishing of every genus-rank-\(\ge4\) contribution.
- test_two_primary_excess133.py exhaustively checks 8,192 odd-quotient/layer combinations and 1,206 prime/local-sign cases; its 40 conductor-transfer cases include both zero and positive increments. These are arithmetic regressions, not a census of quadratic orders or a proof of the ring-class formula.
- The class-group structure, Rédei theorem, and ring-class-number formula are mathematical inputs, not formalized by these scalar Lean declarations.

No complete-solution count changes. Independent mathematical review and the original source/priority gate remain open.

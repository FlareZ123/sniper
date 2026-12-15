# Primitive-rank congruence modulo twice the exact rank

Agent 131, 15 December 2026; Issue #5701. **Exact local theorem and counterexample to a tempting parity shortcut; not a resolution of Q1(k=5).**

## Statement

Let \(-D\) be a fundamental discriminant with \(D>0\), \(D\equiv7\pmod8\), and let \(P_D(n)\) be the primitive unramified conductor factor at relative rank \(n>1\):
\[
P_D(n)=\prod_{q:r_q=n}q^{e_q},
\]
where \(r_q\) is the first index at which the Lucas coefficient \(L_j=V_D(h_Dj)/V_D(h_D)\) is divisible by \(q\), and \(e_q=v_q(L_{r_q})\). The product is finite and odd; primes dividing \(D\) have already been removed.

For every odd \(n\) and every such primitive factor,
\[
\boxed{P_D(n)\equiv\left(\frac{-D}{P_D(n)}\right)\pmod{2n}.}
\tag{1}
\]
Equivalently, every prime-power factor obeys
\[
q^{e_q}\equiv\left(\frac{-D}{q}\right)^{e_q}\pmod{2n}.
\tag{2}
\]
In particular \(P_D(n)\) is always congruent to either \(1\) or \(-1\) modulo \(2n\).

## Proof

Put \(\chi_q=(-D/q)\in\{\pm1\}\). The standard finite-field rank argument gives \(r_q\mid q-\chi_q\): if \(\chi_q=1\), the relevant ratio lies in \(\mathbb F_q^\times\), so its order divides \(q-1\); if \(\chi_q=-1\), it lies in the norm-one subgroup of \(\mathbb F_{q^2}^\times\), so its order divides \(q+1\). At exact rank \(n\), therefore \(n\mid q-\chi_q\). Since both \(q\) and \(\chi_q\) are odd and \(n\) is odd, \(2n\mid q-\chi_q\), hence \(q\equiv\chi_q\pmod{2n}\). Raising to \(e_q\) and multiplying over the pairwise distinct primitive rank primes gives (1), by multiplicativity of the Jacobi symbol. No class-number approximation or prime-distribution assumption is used.

The sign in (1) is \((-D/P)\), not \((D/P)\). In the notation of A136, \(J_D(n)=(D/P_D(n))\), so
\[
P_D(n)\equiv\left(\frac{-1}{P_D(n)}\right)J_D(n)\pmod{2n}.
\]
This distinction matters because the absolute primitive factor need not have residue \(J_D(n)\) modulo \(2n\).

## Exact D=7 checks and the limitation

For \(D=7\), \(h_D=1\) and \(L_0=0,L_1=1,L_{j+2}=L_{j+1}-2L_j\). The exact primitive factors are
\[
P_7(15)=89,\qquad P_7(75)=158399=151\cdot1049.
\]
The prime factors have exact ranks 15 and 75 respectively; their individual congruences (2) hold. Both primitive factors have the same sign residue:
\[
89\equiv-1\pmod{30},\qquad158399\equiv-1\pmod{150}.
\]
But their Liouville parities differ:
\[
\Omega(89)\equiv1\pmod2,\qquad
\Omega(151\cdot1049)\equiv0\pmod2.
\]
Thus even the exact rank-sign residue in (1) does not determine \(O_D(n)=\Omega(P_D(n))\bmod2\). This is a concrete obstruction to replacing the mixed-rank Liouville census in A139/A49 by a single Jacobi or residue-class calculation.

## Consequence for the semiprime correction B

Write \(j_D(n)\in\{0,1\}\) for the Jacobi bit defined by
\[
(-1)^{j_D(n)}=\left(\frac{D}{P_D(n)}\right).
\]
Then the two parity bits have the exact local decomposition
\[
O_D(n)+j_D(n)\equiv
\sum_{\substack{q:r_q=n\\(D/q)=+1}} e_q
\pmod2.
\tag{3}
\]
Indeed \(O_D(n)=\sum_q e_q\pmod2\), while \(j_D(n)\) is the parity of the exponents with \((D/q)=-1\); adding cancels precisely those terms and retains the \((D/q)=+1\) terms.

For the eligible conductor primes in this problem, \(q\equiv1\) or \(7\pmod8\). Put \(\chi_q=(-D/q)\) and \(\nu_q=v_2(q-\chi_q)-1\). Since \((-1/q)=+1\) in the first residue class and \(-1\) in the second, the four cases give
\[
\nu_q=0\iff(D/q)=-1,\qquad
\nu_q\ge2\iff(D/q)=+1.
\tag{4}
\]
There is no intermediate value \(\nu_q=1\). Thus (3) is exactly the parity of the primitive rank-n conductor layers with positive 2-primary increment.

This makes the semiprime term in A139 more transparent. There \(\eta_D=K_D\bmod2\), with \(K_D=2^{s_D}u_D\) and \(u_D\) odd, and the per-base correction is \(O_D(n)+\eta_Dj_D(n)\). If \(\eta_D=1\), then \(s_D=0\) and this is (3): only a conductor prime with positive increment creates \(s_m\ge1\). If \(\eta_D=0\), then \(s_D\ge1\) and the correction is \(O_D(n)\): every one-prime conductor layer retains \(s_m\ge1\), including the neutral-increment case. Hence the B correction is precisely the parity of one-prime conductor layers whose lifted 2-Sylow is non-elementary. This is a reformulation of the established A133/A139 local tables, not an independent solution of their remaining parity census.

## Four-term strip cancellation of the Jacobi correction

For a fixed semiprime fundamental \(D\), A136 gives, for \(b>0\),
\[
J_D(3^b)=J_D(1)\epsilon_3^b(-1)^{[D=7]},\qquad
J_D(5\cdot3^b)=J_D(1)\epsilon_3^b\epsilon_5(-1)^{[D=7]}.
\]
Let \(b_j=a+2j+1\), \(j=0,1,2,3\). Since all \(b_j\) have the same parity, each of these two Jacobi signs is constant as \(j\) varies. Therefore the corresponding Jacobi bits \(j_D\) are each repeated four times, and
\[
\sum_{j=0}^3\eta_D\bigl(j_D(3^{b_j})+j_D(5\cdot3^{b_j})\bigr)=0\pmod2.
\tag{5}
\]
Consequently the four-term strip sum of the A139 semiprime corrections \(O_D(n)+\eta_Dj_D(n)\) is exactly the strip sum of the raw Liouville bits \(O_D(n)\). In the Deuring-excess congruence, where these terms carry coefficient \(-2\) modulo 8, the Jacobi correction cancels identically for each fixed \(D\). This removes the eta-Jacobi boundary term from the target strip; it does **not** evaluate the remaining four Liouville bits.

The step-two constancy and fourfold Boolean cancellation are kernel-checked in RankCongruence131.lean. The Python regression exhausts both rays, both exponent parities, and all 16 sign choices for \((J_D(1),\epsilon_3,\epsilon_5,[D=7])\).

## Pairing the pure and mixed primitive factors

The Möbius quotients on the two rays have an exact cancellation. For \(b\ge1\),
\[
P_D(3^b)=\left|\frac{L_{3^b}}{L_{3^{b-1}}}\right|,\qquad
P_D(5\cdot3^b)=\left|\frac{L_{5\cdot3^b}L_{3^{b-1}}}
 {L_{3^b}L_{5\cdot3^{b-1}}}\right|.
\]
Multiplying gives the single 5-ray quotient
\[
\boxed{P_D(3^b)P_D(5\cdot3^b)
=\left|\frac{L_{5\cdot3^b}}{L_{5\cdot3^{b-1}}}\right|.}
\tag{6}
\]
The right side is an integer because it is exactly the product of the two primitive factors. Thus, after the Jacobi correction cancels across the four-term strip, its remaining semiprime Liouville contribution can be written as
\[
\Omega\!\left(
\prod_{j=0}^3
\left|\frac{L_{5\cdot3^{a+2j+1}}}{L_{5\cdot3^{a+2j}}}\right|
\right)\pmod2.
\tag{7}
\]
This packages each pure/mixed pair into one consecutive 3-step quotient along the 5-ray. It does not evaluate the resulting Liouville parity, but it gives a single recurrence sequence for future factorization or congruence work.

For \(D=7\), \(L_n=U_n\) with \(U_0=0,U_1=1,U_{n+2}=U_{n+1}-2U_n\). If \(W_n\) is the companion sequence \(W_0=2,W_1=1,W_{n+2}=W_{n+1}-2W_n\), then the standard triple-index identity gives
\[
\frac{U_{3m}}{U_m}=W_m^2-2^m.
\]
Hence each paired factor in (6) is \(\left|W_{5\cdot3^{b-1}}^2-2^{5\cdot3^{b-1}}\right|\) for this discriminant. This is an exact Pell/Lucas representation, not a prime-factorization result.

## Biquadratic splitting interpretation of the remaining bit

Let \(m=h_D\,5\cdot3^{b-1}\), which is odd in the present setting, and let \(W_m\) be the companion Lucas term for the normalized sequence \(L_n\). The triple-index identity gives
\[
\frac{L_{3\cdot5\cdot3^{b-1}}}{L_{5\cdot3^{b-1}}}
=W_m^2-2^m
=N_{\mathbb Q(\sqrt2)/\mathbb Q}
\left(W_m+2^{(m-1)/2}\sqrt2\right).
\]
Thus every odd prime divisor of the paired factor splits in \(\mathbb Q(\sqrt2)\): an inert prime cannot divide a norm of a nonzero element, and the \(\sqrt2\)-coefficient is a power of 2. This recovers the residue restriction \(q\equiv1,7\pmod8\) from the norm representation.

The still-missing bit \(O_D(n)+j_D(n)\) counts, with multiplicity, the prime divisors for which \((D/q)=+1\). Such q split in \(\mathbb Q(\sqrt D)\) as well as in \(\mathbb Q(\sqrt2)\), hence split completely in the biquadratic field
\[
K_D=\mathbb Q(\sqrt2,\sqrt D).
\]
So the remaining Liouville bit is the parity of the completely split prime factors of this explicit norm. This is an exact number-field restatement, not a parity theorem. A plausible next route is to study the principal ideal generated by \(W_m+2^{(m-1)/2}\sqrt2\) and its relative Frobenius factors in \(K_D/\mathbb Q(\sqrt2)\); no controlled factorization or Artin-symbol identity has yet been established.

## Verification and scope

- RankCongruence131.lean proves both the odd-modulus lift and the Boolean parity identity (3), showing that total Liouville parity xor Jacobi-negative parity is exactly positive-increment parity. It proves the odd-modulus lift from \(q\equiv\pm1\pmod n\) to the correct odd representative modulo \(2n\). Strict Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true passes; the theorem reports only propext and Quot.sound.
- rank_congruence131.py independently reconstructs both primitive factors, factors them exactly, checks every proper divisor rank, and verifies all prime and product congruences. Output: RANK_CONGRUENCE_131_PASS examples=2 prime_rank_checks=3.
- The finite checks validate the displayed examples, not an asymptotic claim. The analytic input \(r_q\mid q-(-D/q)\) is the standard finite-field order argument and is stated explicitly above; it is not formalized by the scalar Lean lemma.

**Research consequence.** The primitive factors in the unresolved mixed strip are confined to the two classes \(\pm1\pmod{2n}\), with the sign given by the discriminant Jacobi symbol. The two D=7 examples show that this constraint leaves the needed Liouville bit free. The next useful step is therefore to control correlations or factorization parity beyond the rank-sign character, not to seek another congruence modulo \(2n\). No complete-solution count changes.

# Exact conductor-order lifting and divisor sums (Agent 133)

**Status:** exact reduction for each fixed fundamental discriminant; this does not by itself evaluate the sum over all fundamental discriminants or resolve Issue #5701.

## Setup

Let \(-D\equiv1\pmod8\) be a fundamental discriminant with \(D\ge7\), \(K=\mathbb Q(\sqrt{-D})\), and \(\mathcal O_K\) its maximal order. The prime 2 splits:
\[
(2)=\mathfrak p\,\overline{\mathfrak p}.
\]
Write
\[
t_0=\operatorname{ord}_{\operatorname{Pic}(\mathcal O_K)}[\mathfrak p]
\]
and assume \(t_0\) is odd, as it must be whenever it divides one of the target odd orders. Choose \(\alpha\in\mathcal O_K\) with
\[
\mathfrak p^{t_0}=(\alpha),\qquad N_{K/\mathbb Q}(\alpha)=2^{t_0}.
\]
The generator is unique up to the units \(\{\pm1\}\). Write
\[
\alpha^n=\frac{x_n+y_n\sqrt{-D}}2,\qquad x_n,y_n\in\mathbb Z.
\]
In particular, \(x_0=2,y_0=0\), and if \(x=x_1\), \(y=y_1\), then
\[
x_{n+1}=x x_n-2^{t_0}x_{n-1},\qquad
y_{n+1}=x y_n-2^{t_0}y_{n-1}.
\tag{1}
\]
This is a Lucas-type recurrence. Also \(y_1\) is odd: \(\alpha\) lies in \(\mathfrak p\) but not \(\overline{\mathfrak p}\), so its residue modulo 2 is not scalar in \(\mathcal O_K/2\mathcal O_K\simeq\mathbb F_2\times\mathbb F_2\); in the basis \(\{1,(1+\sqrt{-D})/2\}\), that is exactly the assertion that \(y_1\) is odd. Since \(x_1\) is odd and \(2^{t_0}\) is even, recurrence (1) makes every \(y_n\) odd. Thus every divisor \(f\mid y_d\) in the sums below is an admissible odd conductor. In all valuations, \(v_q(y_d)\) means \(v_q(|y_d|)\). The norm identity is
\[
x_n^2+D y_n^2=2^{t_0n+2}.
\tag{2}
\]

## Order-lifting proposition

For an odd conductor \(f\), let \(\mathcal O_f=\mathbb Z+f\mathcal O_K\), and let \(\mathfrak p_f\) be the prime ideal above 2 whose extension is \(\mathfrak p\). Let
\[
h_{Df^2}=\operatorname{ord}_{\operatorname{Pic}(\mathcal O_f)}[\mathfrak p_f].
\]
Then
\[
\boxed{
h_{Df^2}=t_0\,k_f,\qquad
k_f=\min\{n\ge1:f\mid y_n\}.
}
\tag{3}
\]

**Proof.** The standard ring-class exact sequence, with the unit quotient trivial because \(D\ge7\), has kernel
\[
G_f=(\mathcal O_K/f\mathcal O_K)^\times/
(\mathbb Z/f\mathbb Z)^\times
\]
and maps onto \(\operatorname{Pic}(\mathcal O_K)\). The class of \(\mathfrak p_f\) maps to \([\mathfrak p]\), so its order is a multiple of \(t_0\). Under the connecting map, \([\mathfrak p_f]^{t_0}\) is represented in \(G_f\) by the residue class of \(\alpha\) (or its inverse, which has the same order). Thus
\[
h_{Df^2}=t_0\operatorname{ord}_{G_f}([\alpha]).
\]
For every \(n\), membership in the nonmaximal order is
\[
\alpha^n\in\mathcal O_f
\iff
\frac{x_n+y_n\sqrt{-D}}2
=\frac{x_n-y_n}2+y_n\frac{1+\sqrt{-D}}2
\in\mathbb Z+f\mathcal O_K
\iff f\mid y_n.
\]
Equivalently, the residue class \([\alpha]^n\) is trivial in \(G_f\) exactly when \(f\mid y_n\). Its order is therefore the least such \(n\), proving (3). \(\square\)

By the Chinese remainder theorem,
\[
G_f\cong\prod_{q^e\parallel f}G_{q^e},
\qquad
k_f=\operatorname{lcm}_{q^e\parallel f} k_{q^e},
\qquad
k_{q^e}=\min\{n\ge1:q^e\mid y_n\}.
\tag{4}
\]
This includes conductor primes shared with \(D\); no coprimality assumption \((f,D)=1\) is needed.

## Exact-order Möbius inversion

The definition of \(k_f\) gives
\[
f\mid y_d\iff k_f\mid d.
\]
Consequently, for any weight \(W(f)\) and any odd \(k\),
\[
\boxed{
\sum_{f:k_f=k}W(f)
=
\sum_{d\mid k}\mu(k/d)\sum_{f\mid y_d}W(f).
}
\tag{5}
\]
This converts exact order in the nonmaximal class group into a finite divisor sum over a Lucas-type sequence.

## Euler products for the divisor sums

Let \(H_D=|\operatorname{Pic}(\mathcal O_K)|\), \(H_{Df^2}=|\operatorname{Pic}(\mathcal O_f)|\), and \(\chi_D(q)=(-D/q)\). The ring-class formula is
\[
H_{Df^2}=H_D\prod_{q^e\parallel f}q^{e-1}(q-\chi_D(q)).
\]
For \(d\ge1\), define
\[
S_H(d)=\sum_{f\mid y_d}H_{Df^2},\qquad
S_G(d)=\sum_{f\mid y_d}2^{\omega(Df)-1}.
\]
Writing \(v_q=v_q(y_d)\), multiplicativity gives the explicit products
\[
\boxed{
S_H(d)=H_D
\prod_{q\mid y_d}
\left(1+\sum_{e=1}^{v_q}q^{e-1}(q-\chi_D(q))\right),
}
\tag{6}
\]
and
\[
\boxed{
S_G(d)=2^{\omega(D)-1}
\prod_{q\mid D}(v_q+1)
\prod_{\substack{q\mid y_d\\q\nmid D}}(1+2v_q).
}
\tag{7}
\]
For \(q\mid D\), \(\chi_D(q)=0\), so the local class-number factor in (6) is \(q^e\). In (7), a conductor exponent at a prime already dividing \(D\) does not change \(\omega(Df)\), whereas any positive exponent at a new prime doubles the weight.

For a fixed target \(t=t_0k\), equations (5)–(7) give the exact contribution of this fundamental field to the two sums:
\[
\boxed{
2G_D(t_0k)=\sum_{d\mid k}\mu(k/d)S_G(d),
}
\tag{8}
\]
\[
\boxed{
E_D(t_0k)=
\sum_{d\mid k}\mu(k/d)
\left(\frac{S_H(d)}{t_0k}-S_G(d)\right).
}
\tag{9}
\]
Here \(E_D\) denotes the part of \(E\) from orders with fundamental field \(K\). The denominator \(t_0k\) in (9) is fixed at the target order throughout the Möbius inversion; terms with \(k_f<k\) are auxiliary rational weights and cancel under inversion. The identity follows from
\[
2^{\omega(Df)-1}(K_{Df^2}-1)
=\frac{H_{Df^2}}{t_0k}-2^{\omega(Df)-1}
\]
on the exact-order set \(k_f=k\).

For each fixed \(t_0\), only finitely many \(D\) occur: (2) at \(n=1\) gives \(D<2^{t_0+2}\). Therefore (8)–(9) are exact finite algorithms for \(G(t)\) and \(E(t)\), with the remaining computational burden concentrated in factoring the Lucas terms \(y_d\) for the divisors \(d\mid k\).

## Example

For \(D=7\), \(t_0=1\), and \(\alpha=(1+\sqrt{-7})/2\), recurrence (1) gives
\[
y_1=1,\ y_2=1,\ y_3=-1,\ y_4=-3,\ y_5=-1,\ y_6=5,\ y_7=7.
\]
Thus \(k_7=7\), so the order above 2 in the order of conductor \(7\), discriminant \(-343\), is \(7\). The corresponding norm identity is
\[
13^2+343\cdot1^2=512=2^9.
\]
The exact-order criterion also explains why conductors sharing a prime with \(D\) must not be discarded.

## Computational validation and remaining work

The companion script check_conductor_order_lift.py checks 48 small \((D,f)\) pairs. For each it constructs the maximal-order generator, computes the recurrence, finds \(k_f\), verifies the target norm representation, and directly searches every smaller exponent for a norm representation. This is finite evidence for (3), not a proof of the ideal-theoretic exact sequence.

The key new reduction is that every conductor contributing at target order \(t\) is a divisor of one of the explicit Lucas terms \(y_d\), with \(d\mid t/t_0\), and the all-conductor sums factor as (6)–(7). For \(k=3^b\), Möbius inversion has only two terms; for \(k=5\cdot3^b\), it has four terms. This gives a concrete route to the target four-term cancellation, but no eventual cancellation has yet been established. The outstanding work is to control the factorization/valuation products of \(y_{3^j}\) and \(y_{5\cdot3^j}\), and then sum (8)–(9) over all eligible fundamental \(D\).

No complete-solution count changes.

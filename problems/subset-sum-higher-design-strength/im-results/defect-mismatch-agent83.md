# Arbitrary-defect allocation mismatch and the two-adic root extension

Agent 83, issue [#5097](https://github.com/FlareZ123/sniper/issues/5097). Author-level analytic result conditional on the cited established centered scalar reductions and base cases; independent review pending. No new original-problem count.

## 1. Statements

Retain \(H=aa'=D^2t-c\), \(E=(H+c)/c\), the two normalized denominator/coordinate systems, and the notation of [A50's paired valuations](coupled-denominator-agent50.md) and [the proportional unit theorem](proportional-unit-agent83.md). In particular \(H>10^7,\ E>100000,\ w,w'\ge1862,\ c<5H^{2/3}\). These are inherited or proved in the preceding note.

**All-rank arbitrary-cofactor theorem.** For every odd prime \(q\mid H\), write \(S=q^{\nu_q(H)}\), \(K_0=H/S\). Every centered scalar survivor satisfies
\[
H<
\max\left\{[7(2R+3)]^6,\ [8(2R+3)]^4 K_0^{12R+11}\right\}. \tag{1}
\]
There are no restrictions on saturation, the other prime factors, or the two-adic valuation of \(H\). Thus at any fixed rank and fixed complementary factor \(K_0\), **both the variable odd prime and its arbitrarily large exponent are effectively bounded**. Equivalently a large surviving defect cannot concentrate essentially all its mass at a single odd prime.

**Low two-part proportional theorem.** Put \(h_2=\nu_2(H)\). If \(h_2\le2\) and the signed odd-prime slopes \((R\nu_q(a)-\tau_q)/\nu_q(H)\) are constant for odd \(q\mid H\), every survivor satisfies
\[
2R+\tfrac12>\tfrac4{25}H^{1/6},
\]
and requires \(R\ge34\) for \(h_2=0,1\), or \(R\ge30\) for \(h_2=2\). In particular defects \(H=2q^h\) are excluded at ranks 2–33 and \(H=4q^h\) at ranks 2–29, for arbitrary odd \(q,h\). A pure power of 2 is already impossible because the odd-numerator orientation would have \(w'=1\).

## 2. Exact mismatch denominator at every prime

For all defects, use the rational completion
\[
\rho=(Dz-y)/H,\quad M_*=z-tD\rho,\quad
\gamma=(M_*+\rho\sqrt{tc})/w,\quad
\beta=(H+2c+2D\sqrt{tc})/H .
\]
The norm equations give norm one and both embeddings positive, and \(\gamma=T_v/[D(1+\sqrt E)]\). The real logarithm calculation in Section 3 of the [preceding note](proportional-unit-agent83.md) does not require proportionality or odd \(H\). With \(b_0=\log\beta=2\operatorname{arsinh}\sqrt{c/H}\), it gives
\[
-5b_0/4<\log\gamma<(R+1/4)b_0.
\]
At odd \(q\mid H\), set \(h_q=\nu_q(H)\), \(x_q=R\nu_q(a)-\tau_q\), signed (negative in strict saturation). A50's exact evaluations give valuations of \(\gamma\) at the two roots \(\mp x_q\), and of \(\beta\), \(\mp h_q\), since \(\sqrt{tc}=c\sqrt E/D\). Thus \(-1\le x_q/h_q\le R\) and opposite orientation exponent \(x'_q=(R-1)h_q-x_q\).

For \(h_2\le1\) use the quadratic order \(\mathcal O=\mathbb Z[\sqrt{tc}]\). For \(h_2\ge2\) use \(\mathcal O=\mathbb Z[(1+\sqrt{tc})/2]\), which is a ring since \(tc\equiv1\bmod4\) (indeed \(c,t\) are odd and \(D^2t-c=H\)). All elements and inverses here lie in \(\mathcal O[1/H]\). At \(h_2\le2\), A50 gives odd \(w,w'\). If \(h_2=1,2\), \(c,t\) are odd, and the normalized norm gives \(y\equiv z\bmod2\). Consequently \(\rho\) has no two-denominator for \(h_2=1\), and at most a factor 2 for \(h_2=2\); \(M_*\) has matching half-integer parity since \(tD\) is odd. Also \(\beta\in\mathcal O[1/K]\) for \(K=H/2^{h_2}\), and similarly \(\gamma\). Thus no extra factor at 2 is necessary when clearing the odd-prime mismatch for \(h_2\le2\).

If \(h_2\ge3\), put \(h_2^*=h_2-2\). Take the 2-adic root \(\xi=\sqrt E\equiv1\bmod4\). Then \(\nu_2(1+\xi)=1,\ \nu_2(1-\xi)=h_2-1\). In the even-numerator orientation A50's two-adic calculation gives the two valuations of \(T_v\) as \(1-(R-1)h_2^*\) and \(1+Rh_2^*\), respectively. In the odd-numerator orientation its normalized generator is a unit at both roots; reversing \(U\) interchanges the original two valuations, giving \(1\) and \(h_2-1\) for \(T_{v'}\). Dividing by \(D(1\pm\xi)\), the valuations of \(\gamma\) are therefore \(\mp x_2\), where \(x_2=(R-1)h_2^*\) in the even orientation, and \(x_2=0\) in the odd orientation. Those of \(\beta\) are \(\mp h_2^*\). For \(h_2\le2\) put \(h_2^*=x_2=0\).

For any integers \(n\ge1,k\), define
\[
N=2^{|nx_2-kh_2^*|}
\prod_{\substack{q\mid H\\q\text{ odd}}}q^{|nx_q-kh_q|},\qquad
\eta=\gamma^n\beta^{-k}.
\]
Then \(N\eta\in\mathcal O\). At odd primes this is exact coefficient extraction from the two root evaluations with unit determinant. At 2 for \(h_2\ge3\), after multiplication by the displayed 2-power both evaluations are integral. Writing their sum and difference divided by \(2\) and \(2\sqrt{tc}\) shows the coefficients are half-integers at 2 with matching numerator parity: \(\sqrt{tc}\) is a 2-adic unit, so their doubled coefficients agree modulo 2. At every other prime there were no denominators. This establishes membership in the stated quadratic order, without assuming element factorization.

If \(\eta\ne1\), its nonzero linear coefficient in \(N\eta\) has absolute value at least \(1/\kappa\), with \(\kappa=1\) for \(h_2\le1\), \(\kappa=2\) otherwise. (A zero linear coefficient would make \(\eta=\pm1\), and positivity excludes \(-1\).) Thus
\[
|\log\eta|\ge\operatorname{arsinh}\frac{\sqrt{tc}}{\kappa N}. \tag{2}
\]
For \(k/n\in[-1,R]\), the real logarithm bound gives
\[
|\log\eta|<(2R+5/2)n\sqrt{c/H}. \tag{3}
\]
For \(k/n\in[0,R-1]\) the sharper coefficient \(2R+1/2\) from the preceding note still applies. These yield explicit multi-prime mismatch inequalities whenever \(\eta\ne1\).

## 3. Root equality, including small even two-parts

If \(h_2\ge3\), the equality \(\eta=1\) is impossible at every rank. Its exact valuations would force all signed slopes equal \(k/n\), with the 2-slope either 0 or \(R-1\). At slope 0 the odd-numerator orientation has no denominator; at slope \(R-1\) the opposite odd-numerator orientation has none. Both contradict \(w,w'\ge1862\).

For \(h_2\le2\), equality forces proportional odd slopes \(s=k/n\in(0,R-1)\) because \(w,w'\) are odd and exceed one. Reduce \(k,n\) to coprime integers; positivity and norm one allow removal of any common power. Put \(K=H/2^{h_2}\), so \(n\mid h_q\) at every odd \(q\mid H\), \(K=X^n\) for an odd \(X\ge3\). Bezout produces a positive norm-one element \(\alpha\in\mathcal O[1/K]\) with \(\alpha^n=\beta,\ \gamma=\alpha^k\). By the exact odd valuations, it has representation
\[
\alpha=(A+B\sqrt{tc})/(\kappa X),\quad A,B\in\mathbb Z_{>0},\quad
A^2-tc B^2=\kappa^2X^2,
\]
where \(\kappa=1\) if \(h_2\le1\), \(\kappa=2\) if \(h_2=2\). Set \(\delta_0=2\kappa/2^{h_2}\), so \(\delta_0=2\) for odd \(H\), and 1 for \(h_2=1,2\). The numerator of \(\beta\) over denominator \(\kappa K\) is \(\kappa K+\delta_0 c+\delta_0 D\sqrt{tc}\).

If \(n=2r+1\ge3\) is odd, the geometric-sum factors
\[
L=X^r\sum_{i=-r}^r\alpha^i,\quad
M=X^r\sum_{i=-r}^r(-1)^{r-i}\alpha^i
\]
are positive integers of the same parity, including in the half-integer order, because inverse powers pair to integral traces after scaling. The same squared half-power identities as before give
\[
\delta_0 c=(A-\kappa X)L^2,\quad
\delta_0 (H+c)=(A+\kappa X)M^2,\quad
\delta_0 D=BLM.
\]
Thus \(L\mid\delta_0\), by \(\gcd(c,D)=1\). For \(\delta_0=1\) impossible since \(L\ge nX^r>1\); for \(\delta_0=2\) the alternative \(L=2\) makes \(M\) even and hence \(D\) even. Taking an odd root of a general power proves no odd prime divides \(n\).

If \(n\) is even, use the positive square root representation over \(\kappa\sqrt K\). Comparison of constant terms and the norm gives \(2tB^2=\kappa\delta_0\). For \(h_2=1\) this is impossible by parity. For \(h_2=0,2\) it gives \(t=B=1,\ A=D\), so \(H\) is square and \(\sqrt\beta=(D+\sqrt c)/\sqrt H\). A fourth root would square to this element. If \(\kappa=1\) its numerator linear coefficient would give \(2A_0B_0=1\); if \(\kappa=2\) it would give \(2A_0B_0=2\), so \(A_0=B_0=1\), contrary to its norm \(1-c=4Y^2>0\). Hence only \(n=1,2\) are possible.

For \(n=1\), \(w=K^k\) by exact odd valuations, and \(M_*+\rho\sqrt{tc}=w\beta^k\). Its linear coefficient is a multiple of \(D\) in \(\mathbb Z[1/2]\). Since \(D\) is odd, reduction modulo \(D\) is legitimate and yields \(y=DM_*+c\rho\equiv0\bmod D\), violating the affine \(D\)-unit of \(\Delta=y-Dw\). For \(n=2\) we have \(t=1,H\) square, and \(s\ge1/2\) in the deletion-divisible orientation, hence \(\Delta/w\ge c/\sqrt H>c/D\). The inherited upper gap when \(v-1\ge4R^2\) yields \(c<(45/8)R^2\) as in the preceding note. If \(H\) is odd then \(c=D^2-H\ge4\sqrt H+4\); if \(h_2=2\) then \(\sqrt H\) is even and \(D\) odd, giving \(c\ge2\sqrt H+1\).

Consequently \(\eta=1\) is impossible for \(h_2\le2\) whenever \(2R+1/2\le(4/25)H^{1/6}\): the gap hypothesis follows from \(v-1>E-1>H^{1/3}/5\), and \((45/8)R^2<(9/250)H^{1/3}<2\sqrt H\). It is also impossible for \(R\le33\) when \(h_2=0,1\), and for \(R\le29\) when \(h_2=2\), using \(v>200000\), \(H>10^7\) and the corresponding square-gap bounds. This proves the claimed equality obstruction for every small two-part.

## 4. Proportional case: unit gap, extended to even defects

For proportional odd slopes reduce \(s=k/n\). Here \(N=1\), \(K\) is an \(n\)-th power of an odd integer at least 3. Combining (2)–(3) with the sharper interior log coefficient, a nontrivial unit requires
\[
2R+\tfrac12>
\frac{\operatorname{arsinh}(\sqrt c/\kappa)}{n\sqrt{c/H}}.
\]
For \(\kappa=1\), the preceding note's uniform bound \(>66.5\) applies (since \(H\ge3^n\)), so \(R\le33\) forces equality. For \(\kappa=2\) use \(c/H<1/99999\) and the same decreasing-function argument: the ratio exceeds
\[
(316/n)\operatorname{arsinh}(\sqrt{H/99999}/2).
\]
For \(n\le12\), \(H>10^7\) gives lower bound \(316\log10/12>58.5\). For \(n=13\), \(H=4X^{13}>10^7\) forces \(X\ge5\); the bound with \(H\ge4\cdot5^{13}\) is again \(>58.5\). For \(n\ge14\), \(H\ge4\cdot3^n\), giving lower bound \(316(\log3/2+(\log2-\log99999/2)/n)>58.5\) from its \(n=14\) endpoint. Thus \(R\le29\) forces equality here. Both contradict Section 3.

For either \(\kappa\), use \(c<5H^{2/3}\), the decreasing-function argument and \(n\log3\le\log H\). The ratio exceeds
\[
\frac{H^{1/6}}{\sqrt5\, n}\operatorname{arsinh}(\sqrt5 H^{1/3}/2)
>\frac{\log3}{3\sqrt5}H^{1/6}>\frac4{25}H^{1/6}.
\]
The growing rank bound now follows from the same equality obstruction. This proves the low two-part proportional theorem.

## 5. Approximation with denominator at most three: arbitrary cofactor theorem

Fix any odd prime \(q\mid H\), \(h=\nu_q(H)\), \(S=q^h\), \(K_0=H/S\), and put \(A_R=2R+3\). We may assume \(H\ge(7A_R)^6\), since otherwise (1) is immediate. Choose integers \(1\le n\le3,k\) with
\[
|n x_q-kh|\le h/4,\qquad -1\le k/n\le R.
\]
Indeed four fractional residues \(0,s,2s,3s\bmod1\), \(s=x_q/h\), have a circular gap at most \(1/4\). Their difference gives the asserted approximation (or exact zero gap). The slope bound follows because \(s\in[-1,R]\), whose endpoints are integers, and the approximation error is less than one. An explicit integer case proof of this small approximation is kernel-checked below.

For every other odd prime the mismatch exponent is at most \(3(R+1)h_\ell\) since all signed slopes lie in \([-1,R]\); for 2 it is at most \(3(R+1)h_2\) by Section 2. Thus
\[
N\le S^{1/4}K_0^{3(R+1)}.
\]
Here \(\eta\ne1\): for \(h_2\ge3\) this always holds, and for \(h_2\le2\) the assumed \(H^{1/6}\ge7A_R\) gives \(2R+1/2<(4/25)H^{1/6}\), so Section 3 applies.

By (3), \(|\log\eta|<L_0=A_R n\sqrt{c/H}\). The cubic size bound gives \(L_0<3\sqrt5/7<1\). For \(0<L_0<1\), the power series gives \(\sinh L_0<(6/5)L_0\), since \(\sinh x/x\) is increasing and \(\sinh1<6/5\). Therefore (2), even taking \(\kappa=2\), yields
\[
N>\frac{5}{12 A_R n}\sqrt{tH}\ge\frac{5}{36A_R}\sqrt H.
\]
In particular \(\sqrt H<8A_R N\le8A_R S^{1/4}K_0^{3(R+1)}\). Taking fourth powers and cancelling \(S K_0^2>0\) yields
\[
H=S K_0<(8A_R)^4 K_0^{12(R+1)-1}.
\]
This proves (1), including strict odd saturation, arbitrary even part and arbitrary exponents.

## 6. Certificates and frontier

[Six supporting Lean declarations](../sims/DefectMismatch83.lean) (Lean 4.36.0-rc2, only standard printed axioms) check the denominator-three approximation by integer case splitting, even-defect odd-root cancellation, one-two-part square-root parity, half-order fourth-root obstruction, even square-defect gap and exact cofactor cancellation. The local valuation, quadratic-order and logarithmic arguments are provided above as ordinary mathematics. No new finite computation is claimed.

This is an effective unbounded single-prime-power-plus-fixed-cofactor theorem at every fixed rank, not just a finite prime or exponent scan. It also makes proportional odd-prime allocations impossible at substantial higher ranks for the first two even parts. The remaining large-defect candidates need genuinely dispersed nonproportional allocation, or a growing rank. The unrestricted mixed-prime problem remains open.

# Dominant odd prime-power rank with an arbitrary singly-even coprime cofactor

Director, 15 December 2026. **Author-level analytic companion**, not an additional original FHLT Q6.2 solution. This extends the earlier [odd-cofactor theorem](../README.md#dominant-odd-prime-power-factor-exact-rank-for-arbitrary-fixed-odd-cofactor-director) to cofactors of 2-adic valuation one, beyond the [A36 three-prime theorem](even-repeated-three-agent36.md). No assumption that the odd cofactor is a prime or prime power is made.

## Theorem

Let R(n)=R_Q(n) be the minimum rank of a rational circulant fooling-set matrix of order n. Let E=p^a, p an odd prime, a>=1; let u>=3 be odd with gcd(p,u)=1; and let l be the least prime divisor of u. Put

    T(E,u) = min(E+2u-1, 2E+u-1),
    D(E,p,l) = max({0} U {2(h-1)-(phi(h)-1)(l-1): h=p^j, 1<=j<a}),
    M(E,u) = max(phi(E)(l-1), R(2pu)+(phi(E)-(p-1))(l-1)).

Then

    min(E+2u-1, 2E+u-1-D(E,p,l), M(E,u)) <= R(2Eu) <= T(E,u).     (1)

Here D=0 if l>=5 or a=1; if l=3 and a>=2, D=2E/p^2 (and p>=5). In particular:

* If E>=u, E-u>=D and phi(E)(l-1)>=E+2u-1, then R(2Eu)=E+2u-1. Thus for **each fixed odd u** coprime to p, the exact formula holds for all sufficiently large a. A simple uniform sufficient condition is E>=p(2u-1)/(p-2).
* If l>=5 and R(2pu)=T(p,u), then R(2Eu)=T(E,u) for every a>=1. This is a genuine lift from an independently established base, not an assertion that the base always has this value.
* Examples with more than three distinct primes: R(5250)=166 (p=5,E=125,u=21,l=3), and R(561330)=1498 (p=3,E=729,u=385,l=5). For the latter, phi(E)(l-1)=1944, E>=u and D=0.

## 1. Fourier preliminaries and witnesses

Normalize the rational difference function f on C_E x C_2 x C_u so that f(0)=1 and f(z)f(-z)=0 for z!=0. Fourier diagonalization gives rank equal to the number of nonzero complex Fourier coefficients. Rationality and pairwise coprimality imply that every active exact-conductor block (d,epsilon,e), d|E, epsilon in {0,1}, e|u, contains all phi(d)phi(e) characters of those conductors and fixed parity sign. This follows by the transitive action of the units modulo 2Eu on each such block.

For coprime factors B odd and A even, use f(x,y)=delta_(x=0)-H(y), where H(0)=0 and H selects exactly one of each nonzero opposite pair of C_B. This is a signed integer fooling function: off both axes its opposite product is H(y)H(-y)=0, and on the y-axis it is (1-H(y))(1-H(-y))=0; the x-axis is a delta. All A-1 nontrivial x modes occur. The real part of every nontrivial normalized H coefficient is -1/(2B), since H(y)+H(-y)=1 except at zero. The constant 1/A-(B-1)/(2B) is nonzero: its vanishing implies A|2B, hence A=2 by coprimality, which does not satisfy the equality. Thus the rank is A+B-1. Take (A,B)=(2u,E) or (2E,u) for the upper bound.

## 2. Parity allocation for arbitrary coprime odd groups

We reconstruct the relevant parity lemma from A36 (Section 1 of the even-repeated-three proof, itself crediting A130), emphasizing that it holds for arbitrary odd cyclic sizes K,u>=3, gcd(K,u)=1.

Let f on C_K x C_2 x C_u have both parity slices F_0,F_1 additive in the two odd factors. F_0 is normalized fooling. Additive rigidity gives F_0=delta_X-H_Z or delta_Z-H_X: write F_0(x,z)=a(x)+b(z)-1 with a(0)=b(0)=1. In each nonzero inverse pair of each axis choose x,z where the respective axis value is zero. Then F_0(x,z)=-1, so a(-x)+b(-z)=1 for all choices; cross inverse products force a(-x)b(-z)=0. Hence these opposite values are constant 0 and 1 in some order, and all values are prescribed by delta on one axis and the complementary selector on the other. In particular every nontrivial axis coefficient occurs. The mean m0 is nonzero by coprimality: if 1/K=(u-1)/(2u), then K|2u, impossible for odd K>1 coprime to u; the other orientation is symmetric.

Since F_1(0,0)=0 (the parity-one identity is self-inverse but nonzero), write F_1=g(x)+h(z) with g(0)=h(0)=0. If both vary, choose g(x)!=0 and h(-z)!=0; the axis conditions force g(-x)=h(z)=0, contradicting the cross inverse product. Thus F_1 varies only on one axis (or is identically zero).

Suppose F_1 varies only on Z. Each nontrivial X character then occurs with both parity signs in f. The combined Z-nontrivial plus two parity-mean sector contains at least u+1 modes. Indeed each nontrivial Z character has at least one sign because F_0 has it, and m0!=0 gives at least one mean. If any Z character has both signs, the result follows. Otherwise the nontrivial F_1 coefficients equal +/- the corresponding F_0 coefficients, with real signs equal on conjugate characters. If F_0 has delta on Z, F_1 is even and its inverse-product condition forces zero, contradicting those nonzero coefficients. Otherwise F_0=delta_X-H_Z. The even part of F_1 has nontrivial coefficient magnitudes 1/(2u), while the squared normalized L2 norm of its odd part is (u-1)/(4u), by Parseval and the selector's odd part being +/-1/2 on all nonzero inputs. The inverse-product identity equates the squared norms of the even and odd parts. Thus m1^2+(u-1)/(4u^2)=(u-1)/(4u), i.e. |m1|=(u-1)/(2u). But |m0|=|1/K-(u-1)/(2u)|<(u-1)/(2u), so both m0+m1 and m0-m1 are nonzero. This supplies u+1 modes. The symmetric statement holds if F_1 varies only on X. This proof includes the zero F_1 case.

## 3. No top interaction between the two odd axes

Call a block interacting if d>1 and e>1, regardless of epsilon. Suppose no interacting block has d=E. If there are interactions let h=p^j<E be the greatest interacting d; otherwise set h=1. Restrict x to h*C_E of odd order K=E/h, retaining parity and Z. All d<=h collapse to trivial X-frequency; each d>h descends to exact conductor d/h and has e=1. The restricted f is still normalized fooling; both parity slices are additive in X,Z. Split original support into high (d>h) and low (d<=h).

For any required restricted low character (epsilon,z-frequency), at least one original low character maps to it. When h>1, an active block (h,epsilon,e), e>1, gives a surplus of at least (phi(h)-1)phi(e) over the number of required low characters: it collapses phi(h)phi(e) original characters to only phi(e) images. Other blocks or cancellations cannot increase the image cardinality, so this surplus can always be charged independently of the required low support. Write B=(phi(h)-1)(l-1), taking B=0 if h=1. For h>1, B>=h-1, because l>=3 and 2(phi(h)-1)>=h-1 for every odd prime power h.

If F_1 varies only on X, all u-1 nontrivial Z characters occur with both signs, and the combined X-nontrivial plus parity-mean sector has at least K+1 modes. There is at least one sign for each nontrivial X character and at least one parity mean. Therefore either some nontrivial X character has both signs or both parity means occur. In the first case, the corresponding pure high conductor has both signs in the original (the unique preimage conductor is h times the restricted one), giving high rank at least E-h+1; in the second case low has one additional required mean. Consequently total rank is at least

    (E-h) + 2(u-1) + 1 + 1 + B >= E+2u-1.

If F_1 varies only on Z, each nontrivial X character in the restriction has both signs; all high original conductors d>h then have both signs, contributing 2(E-h). The Z-plus-mean sector requires at least u+1 low characters. Consequently total rank is at least

    2(E-h)+u+1+B = 2E+u-1 - [2(h-1)-B] >= 2E+u-1-D.

The same counting applies with h=1, including no interactions at all. These two alternatives establish the first two lower entries in (1).

## 4. Top interaction

If there is an active (E,epsilon,e) with e>1, its block alone costs phi(E)phi(e)>=phi(E)(l-1). Restrict instead to the order-p subgroup of X and retain both other axes. For each fixed (epsilon,Z-character) with top X-conductor E, the phi(E) original primitive X modes collapse to at most p-1 modes. If s distinct such pairs occur, the original support cardinality minus the image cardinality is at least (phi(E)-(p-1))s. At least one interacting top block occurs, so s>=phi(e)>=l-1. Cancellation on restriction can only further reduce rank, and the restricted normalized fooling function has order 2pu. Thus rank is at least R(2pu)+(phi(E)-(p-1))(l-1). The maximum of these two lower bounds is M(E,u). Combining with Section 3 proves (1).

## 5. Arithmetic and scope

For l>=5, phi(h)>=2h/3 and (phi(h)-1)(l-1)>=4(2h/3-1)>=2(h-1) for h>=3. For l=3, gcd(p,u)=1 forces p>=5; the deficit 2(h-1)-2(phi(h)-1)=2h/p is maximized at h=E/p when a>=2. Thus the claimed exact D formulas follow. If E>=u, T=E+2u-1; the sufficient conditions force all lower entries to be at least T. The simpler E>=p(2u-1)/(p-2) implies the direct block bound since l-1>=2. It also implies E>=u and E-u>=D: for l>=5 this is immediate; for l=3 use E>=2u-1, p>=5, u>=3, so E(1-2/p^2)>= (2u-1)*23/25>=u. For the lift when l>=5, D=0 and the second entry of M grows from R(2pu)=T(p,u) by (E-p)(p-1)(l-1)/p>=2(E-p). Both affine pieces defining T grow by at most 2(E-p), hence M>=T. All statements are analytic and exact, not finite search.

The new theorem is a companion to the already Verified FHLT Q6.2. It does not resolve general mixed orders, cofactors divisible by 4, or unrestricted real rank. Dated targeted literature search (15 December 2026; rational circulant fooling-set rank, even composite orders, CRT/cyclotomic parity conductors) found the original [Friesen–Hamed–Lee–Theis paper](https://arxiv.org/abs/1208.2920) and [Deaett–Meyer minimum circulant rank](https://doi.org/10.1016/j.laa.2015.10.033), the latter addressing Hermitian zero-pattern graph minimum rank, not this invariant; no matching prior statement was located. This is scoped search evidence only. Independent mathematical review and broader external priority remain pending. No new count, no end-to-end Lean claim. The proof credits A36's parity allocation and the previous Director odd-cofactor conductor restriction; only their arbitrary singly-even cofactor combination and explicit bounds/lift are claimed here.

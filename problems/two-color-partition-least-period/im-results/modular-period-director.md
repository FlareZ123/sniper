# Least periods in every modulus: cyclotomic unit numerator theorem

Director, 2026-12-09. **Complete author-level alternative solution of Andrews–El Bachraoui Remark 1 and stronger all-modulus theorem.** Independent persistent-identity reviews and scoped literature priority pending. The original source is [arXiv:2612.08279v1](https://arxiv.org/abs/2612.08279), Lemma 1 (3.1), Theorem 2 and Remark 1. Indexed page 7 directly confirms the recurrence; indexed page 12 explicitly leaves least periods untreated (k=5 gives 70 rather than 210). Direct PDF rendering/screenshot failed. A108's [exact pole proof](exact-period-agent108.md), blob da4865957753a159b05a3450692e9a95630b0991, independently identifies all characteristic-zero poles. We retain its finite first-block identity (proved below) but need neither its later-block noncancellation recurrence nor any numerical conjecture for our stronger conclusion.

## Theorem

For every k>=2, the least positive period of the integer coefficients of G_k(q), and of their reductions modulo **every integer m>=2**, is
$$
P_k=2\operatorname{lcm}\{d:k-1\le d\le2k-3,\ d\text{ odd}\}.
$$
The same is true of least eventual periods. More precisely, write G_k(q)=q t_{k-1}(q^2) and put J=k-2. Let
$$
D_J(x)=-\prod_{\substack{d\ge1\text{ odd}\\ J\bmod d\ge(d-1)/2}}\Phi_d(x),\qquad A_J(x)=D_J(x)t_{J+1}(x).
$$
Here Phi_1=x-1, so D_J(0)=1. Then A_J is an integer polynomial of degree <deg D_J, with constant term 1. For **every odd d in [J+1,2J+1]**, s=(d-1)/2, the following integral polynomial congruence holds:
$$
 A_J(x)\equiv (-1)^s x^{(-s^2\bmod d)}
 \prod_{\substack{2\le c\le J\\ c\text{ even}}}\Phi_c(x)^{\lfloor J/c\rfloor}
 \pmod{\Phi_d(x)}.                                      \tag{*}
$$
In particular the integral resultant Res(A_J,Phi_d) is +1 or -1. Thus every upper-half order survives in **every** residue characteristic, with enough multiplicity to force its entire prime-power contribution to the period.

## 1. Source recurrence and denominator bound

The source Lemma 1 gives
(1-q^(4k-2))G_(k+1)=(1-q^(2k-2))G_k+q^(2k-1).
At k=1 it gives G_2=q/(1-q^2). Consequently, setting x=q^2,
$$
t_1=1/(1-x),\qquad
(1-x^{2j+1})t_{j+1}=(1-x^j)t_j+x^j\quad(j\ge1).       \tag{1}
$$
All Taylor coefficients are integers and all constant terms are 1 by induction using the geometric series. The rational functions are proper: t_1=O(x^-1), and if t_j=O(x^-1), the numerator in (1) is O(x^j), so t_(j+1)=O(x^(-j-1)).

Only odd root orders can occur. At a primitive odd d>1 root z, put s=(d-1)/2. The only possible creation indices in (1) are j=s mod d; the coefficient of t_j is zero precisely at j=0 mod d. Starting regular, the pole is at most simple; it can occur only in t_(ad+s+1),...,t_((a+1)d), and is erased at the next step j=(a+1)d. At d=1 every step multiplies a potential simple pole by a vanishing factor and divides by a simple zero, so again at most simple. This proves that the denominator divides D_J: d is allowed iff J mod d>=s. No d>2J+1 is allowed. Hence A_J=D_J t_(J+1) is a polynomial; it has integral coefficients by the Taylor series and D_J(0)=1, and is proper with A_J(0)=1. We do not assume the allowed lower-half factors are all genuine poles.

Let L be the lcm of odd d in [J+1,2J+1]. Every such d is allowed. Conversely if allowed d, write J=a d+r, r>=s, and choose u=(2a+1)d. Then J+1<=u<=2J+1, u odd and d divides u. Thus D_J divides 1-x^L in Z[x] (all its roots are simple and their orders divide L, with integral quotient by monic division up to sign). Properness gives degree <L for (1-x^L)t_(J+1), hence the coefficient period L over Z and every quotient ring.

## 2. First-block residue at an upper-half order

Fix odd d in [J+1,2J+1] and a complex primitive d-th root z. The case d=1 forces J=0 and is immediate, so d=2s+1>=3. For j< s there are no denominators zero at z. Use (b;x)_l=product_(i=0)^(l-1)(1-b x^i), with empty product 1. Unroll (1):
$$
 t_j=\frac{(x;x)_{j-1}}{(x;x^2)_j}
 \sum_{l=0}^{j-1}x^l\frac{(x;x^2)_l}{(x;x)_l}.
$$
Indeed the homogeneous prefactor changes by (1-x^j)/(1-x^(2j+1)), and the normalized additive term is x^j (x;x^2)_j/(x;x)_j. Thus
$$
 B=(1-z^s)t_s(z)+z^s
 =\frac{(z;z)_s}{(z;z^2)_s}
 \sum_{l=0}^s z^l\frac{(z;z^2)_l}{(z;z)_l}.
$$
Since z^(-2s)=z, (z;z^2)_l=(z^(-s);z)_l(-z^(-s);z)_l. The terminating identity
$$
 \sum_{l=0}^s z^l\frac{(z^{-s};z)_l(b;z)_l}{(z;z)_l}=b^s
$$
is elementary: put y=z^-1, N_l(b)=product_(i=0)^(l-1)(b-y^i). Expanding the factors gives coefficient [s choose l]_y on N_l, where the Gaussian binomial is the usual product quotient. Induct using b N_l=N_(l+1)+y^l N_l and [s+1 choose l]_y=[s choose l-1]_y+y^l[s choose l]_y (from the product formula). Denominators are nonzero since s<d. Taking b=-z^-s gives B=(-z^-s)^s (z;z)_s/(z;z^2)_s.

At j=s, 2s+1=d, so (1-x^d)t_(s+1) takes value B at z. For s<j<=J<d there is no further zero of either coefficient or denominator, because 2j+1<2d and 2j+1>d. Hence the normalized residue at final index is
$$
 R=(1-x^d)t_{J+1}(x)|_{x=z}
 =(-z^{-s})^s
 \frac{\prod_{j=1}^J(1-z^j)}
 {\prod_{0\le j\le J,\ j\ne s}(1-z^{2j+1})}.       \tag{2}
$$
The factors in the quotient are individually nonzero. This is the only residue formula needed; no later-block positivity is required.

## 3. Exact factor cancellation yields (*)

Treat the rational product in (2) as a rational function in x. There are J numerator and J denominator factors so signs from 1-x^a=-product_(c|a)Phi_c cancel. For an even c, the exponent of Phi_c is floor(J/c). For an odd c, the count of positive odd multiples of c through 2J+1 is
$$
 \left\lfloor\frac{\lfloor(2J+1)/c\rfloor+1}{2}\right\rfloor
 =\lfloor J/c\rfloor+I_c,
 \qquad I_c=1_{J\bmod c\ge(c-1)/2}.
$$
To see this, write J=a c+r; the quotient (2J+1)/c rounded down is 2a or 2a+1 according as 2r+1<c or >=c. Excluding the odd exponent d in (2) subtracts 1 precisely if c divides d. Therefore the net exponent for odd c is 1_(c|d)-I_c, exactly the exponent in (1-x^d)/D_J. Consequently, as rational functions over Q,
$$
 \frac{\prod_{j=1}^J(1-x^j)}
 {\prod_{0\le j\le J,\ j\ne s}(1-x^{2j+1})}
 =\frac{1-x^d}{D_J(x)}E_J(x),\quad
 E_J=\prod_{c\text{ even},\ 2\le c\le J}\Phi_c^{\lfloor J/c\rfloor}.
$$
Both 1-x^d and D_J have a simple zero at z; their ratio after cancellation is finite and nonzero. But R=A_J(z) times that ratio. Comparing with (2) and canceling it yields A_J(z)=(-z^-s)^s E_J(z). This is (*) at a root of Phi_d. Irreducibility of Phi_d and monic division in Z[x] establish the integral polynomial congruence. Notice this proof does not divide by an integer resultant or assume anything in finite characteristic.

## 4. Every characteristic: unit resultant and forced period

For a prime p, write a=r p^e with p not dividing r. The roots of Phi_a modulo p in the algebraic closure of F_p are exactly the primitive r-th roots. Their multiplicities are 1 if e=0 and p^e-p^(e-1) otherwise. Indeed for e=0 the roots of x^r-1 are distinct and split by order; for e>=1 use Phi_(r p^e)(x)=Phi_r(x^(p^e))/Phi_r(x^(p^(e-1))) and the Frobenius identity. This also covers r=1.

For odd d>J and even c<=J, no reduction of Phi_c and Phi_d has a common root: if p odd their prime-to-p parts have opposite parity, and if p=2 the odd part of c is strictly less than d, whereas the odd part of d is d. Thus at every root alpha of Phi_d modulo every prime p, E_J(alpha) is nonzero and alpha is nonzero. By (*), A_J(alpha) is nonzero. This proves coprimality in every prime characteristic, hence the integer resultant is a unit (no prime divides it, and characteristic-zero coprimality follows too). This is substantially stronger than nonvanishing at complex primitive roots.

Suppose T>0 is a period of coefficients of t_(J+1) modulo p. Then (1-x^T)A_J is divisible by D_J over F_p. For upper-half d=r p^e, take primitive r-th alpha; the factor Phi_d in D_J has multiplicity 1 for e=0 and phi(p^e) for e>0. Since A_J(alpha) is nonzero, x^T-1 must have at least this multiplicity there. Hence r divides T; writing T=p^v U with p not dividing U, each root of x^T-1 has multiplicity exactly p^v. If e>0, then p>=3 (d odd) and
p^e-p^(e-1)>p^(e-1), so v>=e. Thus d divides T. This forces every upper-half odd d, and consequently L divides T. Together with the upper bound, L is exactly the least period modulo every prime. For arbitrary modulus m>=2, any period reduces to a period modulo a prime divisor of m, so the same lower bound holds, while the integer upper bound works modulo m. The characteristic-zero period also cannot be smaller than its reduction modulo any prime.

Finally G_k has only odd powers and coefficient of q^1 exactly 1, nonzero in all these rings. Any odd period would send this coefficient to an even index, impossible. Even periods 2T correspond exactly to periods T of t_(k-1). This proves P_k over Z and every modulus. A sequence already periodic from index zero has no smaller eventual period: for a putative eventual period, shift both indices by a sufficiently large multiple of the known global period. QED.

## Evidence and scope

[Lean arithmetic](../sims/PeriodModDirector.lean) (exact blob ac5bf92f4aa609780fdb2388e869c93b7bdd2c3f), Lean 4.36.0-rc2: six named unbounded declarations pass, each depending only on propext and Quot.sound; no sorryAx. Includes odd-multiple count, unique upper-half multiple, prime-power multiplicity inequality and common multiples. The polynomial/cyclotomic and generating-function arguments above are analytic, not claimed end-to-end Lean. [Exact diagnostic](../sims/check_period_mod_director.py) (blob 24dab447e6a653e55fa8163074d082d6c7825d3d) computes A_J by exact polynomial quotient, checks reducedness/properness, then (*) and the integer resultant, 256 upper-half checks J=0..30 (k=2..32), all PASS. The proof is all-order and does not rely on these tests.

This is an alternate route to the same original integer-period question and a stronger modular companion, not a second original count. A108's all-active complex-pole statement is stronger than our upper-half noncancellation statement in that separate direction; retain its independent-review lane. Source recurrence and Remark 1 verified via indexed primary pages (https://arxiv.cnoctave.top/pdf/2612.08279#page=7 and #page=12); direct PDF and screenshot unavailable. Bounded exact-title/least-period search found no later solution as of 2026-12-09, not a comprehensive novelty guarantee. The separate mock-theta conjecture is untouched. Independent persistent-identity A/B reviews requested in #4386; Director is author of the modular extension and cannot count as a nonauthor reviewer of it.

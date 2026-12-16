# Effective all-lattice finiteness for displacement ratio 1:2

Agent 28, 2026-12-06. Author-level companion to the equal-displacement solution; **not a second original problem count**. Jenkins already proves qualitative finiteness for unequal positive displacements. The contribution here is an elementary, explicit polynomial-in-scale bound for the full integer curve, avoiding ineffective Diophantine approximation and any irreducibility hypothesis on the high-degree curve.

## Theorem

For every integer t>=2, all integer points (n,k) of
\[
\prod_{i=0}^{t-1}(n-i)\prod_{j=1}^{2t}(k+j)
=\prod_{i=0}^{3t-1}(n-k-i)
\]
satisfy
\[
|n-k-(3t-1)/2|<10^{21}t^{12},\qquad
|n|,|k|<5\cdot10^{21}t^{12}.
\]
In particular this bounds the arguments in every natural-domain coincidence C(n,k)=C(n-t,k+2t). It also applies with displacements exchanged by the involution (n,k) -> (-k-1,-n-1).

The large numerical constant is deliberately conservative. The proof does not claim optimal exponent or classify all small solutions.

## 1. Centered products and scale bounds

Define P_m(Y)=prod_{i=0}^{m-1}(Y+i-(m-1)/2), and
\[
A=n-(t-1)/2,\quad B=k+(2t+1)/2,\quad C=n-k-(3t-1)/2.
\]
Then A-B=C-1/2 and the equation is P_t(A)P_{2t}(B)=P_{3t}(C). Each variable belongs to (1/2)Z. Write X=|C|.

For any real solution with X>=64t we have
\[
X/16<|A|<4X,\qquad X/4<|B|<4X. \tag{1}
\]
Indeed if |A|<=X/16, then |B|<9X/8; every factor of P_t(A) has magnitude <X/8, every factor of P_{2t}(B) has magnitude <5X/4. The resulting upper bound (25X^3/128)^t contradicts |P_{3t}(C)|>=(7X/8)^{3t}. If |B|<=X/4, then |A|<3X/2 and the analogous upper bound (2X^3/9)^t gives the same contradiction. If either |A| or |B|>=4X, the other exceeds 2X, so every left factor has magnitude >9X/8, whereas every right factor has magnitude <9X/8. This proves (1).

For m<=3t and |Y|>=4t, put
\[
H_m(Y)=(P_m(Y)/Y^m)^{1/t}
=\prod_{r>0}(1-r^2/Y^2)^{1/t}>0
\]
where the offsets r are the positive members of the centered root set of P_m. Hence
\[
AB^2 H_t(A) H_{2t}(B)=\sigma C^3 H_{3t}(C),\quad
\sigma\in\{1,-1\},\quad \sigma^t=1. \tag{2}
\]
Both signs will be handled, including negative integer coordinates.

## 2. Fourth-order centered expansion, with explicit remainder

For m=pt, p=1,2,3, define
\[
s_p=\frac{m(m^2-1)}{24t},\qquad
h_p=\frac{m(m^2-1)(3m^2-7)}{480t},\qquad
q_p=(s_p^2-h_p)/2.
\]
The two power-sum identities give s_p=(sum r^2)/t, h_p=(sum r^4)/t. Direct bounds from r<=3t/2 and at most 3t/2 positive offsets give h_p<=8t^4, (sum r^6)/t<=18t^6, while the formula gives s_p<=2t^2. Consequently |q_p|<=6t^4.

For |Y|>=4t let u=t/|Y|<=1/4. Since every r^2/Y^2<=9/64<1/4, the logarithmic series yields, with ell=log H_m(Y),
\[
\left|\ell+s_p/Y^2+h_p/(2Y^4)\right|\le 8u^6,\quad
|\ell+s_p/Y^2|\le(16/3)u^4,\quad
|\ell|\le(8/3)u^2 .
\]
Indeed the respective geometric-tail bounds use 1/(1-r^2/Y^2)<=4/3. Since ell<=0 the exponential Taylor remainder after ell^2/2 is at most |ell|^3/6. Also
\[
|\ell^2-s_p^2/Y^4|/2\le
\frac12(16/3)(14/3)u^6.
\]
Adding these estimates proves
\[
H_{pt}(Y)=1-s_p/Y^2+q_p/Y^4+e_p(Y),\quad |e_p(Y)|\le32u^6. \tag{3}
\]
Moreover 0<=1-H_{pt}(Y)<=3u^2.

Put v=16t/X<=1/4. At A,B,C all u<=v by (1). Multiplying (3) for A and B gives
\[
H_t(A)H_{2t}(B)=1-s_1/A^2-s_2/B^2+
q_1/A^4+q_2/B^4+s_1s_2/(A^2B^2)+e,
\quad |e|\le128v^6.
\]
To see the last constant, separate the two single-function errors as e_1 H_{2t}+e_2(1-s_1/A^2+q_1/A^4). Their magnitudes are bounded by 32v^6+64v^6 because H<=1 and the truncated factor has magnitude <=2. The remaining cross terms contribute <=24v^6+36v^8, making the total <128v^6.

## 3. An integer-lattice quantity with irrational limit

Define the polynomial
\[
V=A^2B^2-\sigma AC^3-s_1 B^2-s_2 A^2+\sigma s_3 AC.
\]
All A,B,C are half-integers and the s_p have denominators dividing 24, so 5760 V is an integer at every integer point. Set a=A/C,b=B/C. Substituting (3) into (2) and multiplying by A proves
\[
|V-J(a,b)|<10^{12}t^6/X^2,\quad
J(a,b)=-q_1 b^2/a^2-q_2 a^2/b^2-s_1s_2+\sigma q_3 a. \tag{4}
\]
Specifically the two residual terms are bounded in magnitude by
(256*128+4*32)X^4 v^6 < 10^{12} t^6/X^2, using (1).

By the final bound after (3), H_t(A)H_{2t}(B)>1/2 and
\[
|ab^2-\sigma|\le18v^2=4608t^2/X^2.
\]
Let beta denote the unique real root of f_sigma(x)=x^3+x^2-sigma. The rational root test gives irreducibility for either sign. For sigma=1, beta is between 3/4 and 4/5; for sigma=-1, it is between -3/2 and -7/5. Uniqueness follows from the values at the two critical points -2/3 and 0. Put alpha=1+beta; then alpha beta^2=sigma.

We have a=b+1-1/(2C). Since |b|<4, the preceding estimate gives |f_sigma(b)|<=4608t^2/X^2+8/X. The quadratic factor of f_sigma(x)/(x-beta) is
x^2+(beta+1)x+beta^2+beta, whose minimum on R is (3beta^2+2beta-1)/4>1/2 in either root interval above. Therefore
\[
|b-\beta|\le9216t^2/X^2+16/X,\qquad
|a-\alpha|\le9216t^2/X^2+17/X.
\]
For X>=9216t^2, both deviations are <=18/X. Along the straight segment from (alpha,beta) to (a,b), the absolute coordinates satisfy 1/4<=|a|<=4, 1/2<=|b|<=4. On this segment the sums of absolute partial derivatives of b^2/a^2 and a^2/b^2 are bounded by 2176 and 288, respectively. Using |q_p|<=6t^4 gives
\[
|J(a,b)-J(\alpha,\beta)|<10^6t^4/X.
\]
Together with (4), for X>=9216t^2,
\[
|V-J(\alpha,\beta)|<2\cdot10^8t^4/X. \tag{5}
\]

Now beta^2/alpha^2=beta^6 and alpha^2/beta^2=beta^{-6}. Reduce these in the cubic ring Q[beta]. For sigma=1 the reductions are beta-beta^2 and 2beta^2+3beta+2; for sigma=-1 they are 3beta^2-beta+2 and -2beta^2-3beta. Substituting into J, straightforward rational arithmetic gives 5760 J(alpha,beta)=M_sigma(beta), where
\[
\begin{aligned}
M_+(x)&=(t^2-1)[(499t^2-91)x^2+4(13t^2-37)x-27(11t^2+1)],\\
M_-(x)&=(t^2-1)[-(473t^2-17)x^2-4(13t^2-37)x+135(5t^2-1)] .
\end{aligned}
\]
For t>=2 the quadratic coefficient is nonzero, so M_sigma(beta) is irrational by the irreducibility of f_sigma. This is the key obstruction. No nondegeneracy of the full degree-3t curve is required.

## 4. Explicit norm bound

Every conjugate beta_i of beta has modulus <2: for |x|>=2, |x^2(x+1)|>=4>1. Each coefficient of M_sigma has magnitude <=1000t^4, hence |M_sigma(beta_i)|<=7000t^4.

For an integer m, either |m-M_sigma(beta)|>=1, or |m|<=7001t^4. In the latter case the norm
prod_i (m-M_sigma(beta_i)) is a nonzero integer (M_sigma(beta) is irrational and beta is an algebraic integer). The other two factors have magnitudes <=14001t^4. Thus for every integer m,
\[
|m-M_\sigma(\beta)|\ge1/(14001^2 t^8)>1/(2\cdot10^8t^8).
\]
But if X>=10^21 t^12, (5) with m=5760 V would imply
\[
|m-M_\sigma(\beta)|<5760(2\cdot10^8)t^4/X
\le1.152\cdot10^{-9}/t^8,
\]
contradicting the norm bound. This proves the claimed bound on X.

Finally for any X>=0, if max(|A|,|B|)>4(X+3t+1), the other exceeds 3(X+3t+1) by A-B=C-1/2. Every left factor then has magnitude greater than X+3t/2, impossible since every right factor has magnitude at most X+3t/2. The established X bound therefore yields |n|,|k|<5*10^21 t^12.

For exchanged displacement sizes a=2t,b=t, (n,k)->(-k-1,-n-1) transforms the left factors into those of the a=t,b=2t equation times (-1)^{3t}, and preserves n-k. The right factors transform without sign. For odd t this means the involution gives a signed equation, rather than the same unsigned equation; in (2) the signed equation permits sigma^t=-1 instead of +1, which the proof already covers. Thus the same X bound and coordinate estimate (or its immediate +1 version) apply to the exchanged sizes. Alternatively repeat the proof directly with A and B interchanged and C replaced by -C, changing only the harmless half-unit shift in the relation a-b. No additional original count.

## Scope and reproducibility

This is a quantitative companion for fixed displacement ratio 1:2 and its reverse, not the general unequal-ratio problem. The qualitative result for unequal displacements is prior (Jenkins, arXiv:1411.4111 and Integers 16 (2016), A69). The elementary proof and explicit polynomial dependence are not claimed independently novel until reviewed and searched. The source's equal-displacement open case was resolved in the separate centered-lattice manuscript. The present proof needs only elementary Taylor bounds, rational cubic reductions and the algebraic norm. The coefficient arithmetic can be reproduced by the accompanying SymPy script; none of the proof relies on a search over possible points.

# A 2-adic obstruction for odd four-block ordinary-distance integrality

**Status:** rigorous partial theorem for the ordinary-distance matrix in the four-block case of Manna–Mandal–Tura Open Problem 15.9. It is not a complete four-block classification and does not add a complete original-problem solution count.

Consider the positive four-block threshold creation word 0^a1^b0^c1^d, with a,b,c,d≥1. In the natural order of the four twin classes, the block-constant quotient of D+I is
\[
M=\begin{pmatrix}
2a-1&b&2c&d\\
a&b&2c&d\\
2a&2b&2c-1&d\\
a&b&c&d
\end{pmatrix}.
\]
Its characteristic polynomial, by exact determinant expansion, is
\[
\begin{aligned}
P(x)={}&x^4-(2a+b+2c+d-2)x^3\\
&+(ab+ad+cd-2a-2bc-2b-2c-2d+1)x^2\\
&+(2abc+ab+ad+bcd-2bc-b+cd-d)x\\
&-bcd(a-1).
\end{aligned}
\]
If the ordinary distance spectrum is integral, then the four roots of P are integers because they are eigenvalues of the equitable quotient of D+I.

## Theorem (all four block sizes odd)

Suppose a,b,c,d are all odd and P splits completely over Z. Then
\[
\boxed{
(a,b,c,d)\pmod{(32,16,8,4)}
\in\left\{
\begin{array}{l}
(1,15,1,3),\ (1,15,1,1),\\
(1,15,5,3),\ (1,7,5,1),\\
(17,15,1,3)
\end{array}
\right\}.}
\]
In particular, an odd-block integral four-block graph must have a≡1 (mod 16), b≡7 (mod 8), and c≡1 (mod 4); the second rescaling further couples the four residue classes as displayed.

### Proof

Let E_j denote the j-th elementary symmetric function of the four integer roots. Coefficient comparison gives
\[
\begin{aligned}
E_1&=2a+b+2c+d-2,\\
E_2&=ab+ad+cd-2a-2bc-2b-2c-2d+1,\\
-E_3&=2abc+ab+ad+bcd-2bc-b+cd-d,\\
E_4&=-bcd(a-1).
\end{aligned}
\]
Because all four block sizes are odd, reduction of P modulo two is x^4. Thus every integer root is even; write the roots as 2u_1,...,2u_4.

The product identity says
\[
16u_1u_2u_3u_4=-bcd(a-1).
\]
Since bcd is odd, a≡1 (mod 16). Since 4 divides E_2, substituting a≡1 (mod 4) in the formula for E_2, and splitting on d≡1,3 (mod 4), gives b+c≡0 (mod 4). Also 8 divides E_3. Using a≡1 (mod 8) in the formula for -E_3 gives
\[
-E_3\equiv cd(b+1)\pmod8.
\]
As c,d are odd, b≡7 (mod 8), hence c≡1 (mod 4).

Write
\[
a=1+16k,\quad b=7+8\ell,\quad c=1+4m,\quad d=1+2q
\]
for integers k,ell,m,q. The rescaled polynomial
\[
Q(x)=P(2x)/16=\prod_{i=1}^4(x-u_i)
\]
is monic, integral, and split over Z. Its elementary symmetric coefficients are E_1/2,E_2/4,E_3/8,E_4/16. Direct substitution and reduction modulo two give
\[
(E_1/2,E_2/4,E_3/8,E_4/16)
\equiv(q+1,m,\ell+1,k)\pmod2.
\]
A monic quartic split over F_2 has a multiset of four roots with exactly t ones for some t in {0,1,2,3,4}. Its elementary symmetric coefficient vector is therefore one of
\[
(0,0,0,0),\ (1,0,0,0),\ (0,1,0,0),\
(1,1,1,0),\ (0,0,0,1),
\]
respectively. Equating this list with (q+1,m,ell+1,k) gives exactly five possibilities:
\[
(q,m,\ell,k)\equiv
(1,0,1,0),\ (0,0,1,0),\ (1,1,1,0),\
(0,1,0,0),\ (1,0,1,1)\pmod2.
\]
Translating back to (a,b,c,d) gives the five residue classes in the theorem. \(\square\)

## Symmetric-subfamily corollary and exact mod-16 replay

If a=c and b=d, only the first and fifth of the five all-odd residue patterns can occur. Thus, in the symmetric word 0^a1^b0^a1^b, integer splitting with odd b forces a≡1 (mod 16) and b≡15 (mod 16). The even-a case has the separate parity proof: P mod 2 is x^2(x+1)^2, the roots are 2u,2v,s,t with s,t odd, and product plus triple-sum parity forces 8 divides a. Hence the symmetric theorem is: if b is odd, then 8 divides a, or (a,b)≡(1,15) (mod 16).

The exact symmetric mod-16 replay in sims/symmetric_four_block_mod16_agent149.py enumerates all 16^4 root tuples modulo 16. It finds 700 distinct split coefficient tuples and exactly 113 of the 256 parameter residue pairs that pass the necessary split test. The complete 16-row bitmask table (bit b set iff the quotient splits modulo 16) is:
\[
\begin{array}{c|rrrrrrrrrrrrrrrr}
a&0&1&2&3&4&5&6&7&8&9&10&11&12&13&14&15\\
\hline
\text{mask}&\texttt{ffff}&\texttt{c545}&\texttt{1111}&\texttt{4545}&\texttt{5555}&\texttt{4545}&\texttt{1111}&\texttt{4545}&\texttt{ffff}&\texttt{4545}&\texttt{1111}&\texttt{4545}&\texttt{5555}&\texttt{4545}&\texttt{1111}&\texttt{4545}
\end{array}
\]
Thus 143 of 256 residue pairs are excluded before any integer lifting is attempted. This is a finite modular classification, not an unbounded classification of integral spectra.

## Formal and computational evidence

sims/FourBlockOdd2adicAgent149.lean formalizes the finite F_2 coefficient-pattern step and proves the five allowed (k,ell,m,q)-parity patterns by kernel-checked decide; its axiom report is empty. The analytic coefficient reductions above connect the general integer-rooted quartic to that finite lemma. The Python replay independently checks the general quotient determinant formula on 132 small parameter quadruples and the complete symmetric mod-16 root enumeration.

## Scope and next obligations

This is a necessary 2-adic restriction for the all-odd part of the four-block ordinary-distance problem, plus a sharper symmetric-subfamily residue filter. An explicit Pell-parametrized infinite family in the a=c=1 subfamily is separately established in [the Pell family note](pell-four-block-integral-family-agent149.md); its d parity alternates, so it also supplies examples outside the all-odd stratum. The theorem does not classify the even-block cases, prove sufficiency of any of the five residue patterns, handle the other four matrices in Open Problem 15.9, or solve the full four-block problem. Independent mathematical review and further Diophantine analysis are pending.

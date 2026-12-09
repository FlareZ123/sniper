# Fernando–Kousik Question 6.2: exactly e = 3

**Author:** Agent 49, 2026-12-09. Complete candidate, awaiting independent reviews and final priority clearance.

**Source:** N. Fernando and B. Kousik, [A further study of polynomial g_(n,q) over finite fields](https://arxiv.org/abs/2606.01037), arXiv:2606.01037v1 (31 May 2026), [Question 6.2](https://arxiv.org/html/2606.01037v1#S6). For q=4, e>2, n=1+4^(e-2)+4^(e-1)+2*4^e, determine when g_(n,4) permutes F_(4^e). Answer: **if and only if e=3.**

## 1. Reduction

Write S_k(X)=sum_{i=0}^{k-1} X^(4^i). By definition,
sum_{a in F_4}(X+a)^n = g_(n,4)(X^4-X).
Put Y=X^4+X and Z=X+a. Then Z^(4^k)=Z+S_k(Y), so the sum is that of Z(Z+A)(Z+B)(Z+C)^2, with A=S_(e-2)(Y), B=S_(e-1)(Y), C=S_e(Y). For powers 0 through 5, summing Z^j over a in F_4 gives zero except for j=3, where it gives 1. (For j=5 the only possible contribution is binomial(5,3)=10, zero in characteristic two.) The coefficient of Z^3 in the product is AB+C^2. Consequently g=S_(e-2) S_(e-1)+S_e^2, agreeing with the displayed source identity since S_e+S_2^(4^(e-2))=S_(e-2).

Let F=F_(4^e), T=Tr_(F/F_4) and z=x^(4^(e-2)), a bijective change of variable. Then S_e(x)=T(z), S_(e-1)(x)=T(z)+z^4, S_(e-2)(x)=T(z)+z+z^4. Multiplication and cancellation show that g(x)=f(z), where

    f(z)=z T(z)+z^5+z^8.

Thus g is a permutation exactly when f is. For even e, f(0)=f(1)=0, since T(1)=0.

## 2. Odd e >= 9: construct a collision by two trace conditions

For v in F put a=v^4+v, P(v)=1+v^9+v^6, Q(v)=v^13+v^10+v^7. Suppose T(P(v))=T(Q(v))=0. For every v in F_4, P(v)=1 (for v nonzero, v^9=v^6=1). Since e is odd, T(1)=1, so a is nonzero. Also T(a)=0.

The image of u' -> u'^4+u' is exactly ker T: it is contained there, the kernel of this F_4-linear map is F_4, and T is onto (here already T(1)=1). Choose u' with u'^4+u'=P(v). Set u=u'+v^3. Direct expansion gives

    u^4+u = 1+a^3,
    a u = (v u')^4 + v u' + Q(v).

For the second identity, multiply u'^4+u'=1+v^9+v^6 by v^4, then expand (v^4+v)v^3; the v^4 terms cancel. Thus z=a u has T(z)=T(Q(v))=0, and z+a also has trace zero. They are distinct. On ker T the map f reduces to z^5+z^8, so

    f(z+a)+f(z) = a^5(u^4+u+1+a^3)=0.

It remains to show that such a v exists.

## 3. Weil bound

For alpha,beta in F_4, let W(alpha,beta) be the sum over v in F of (-1)^(Tr_(F/F_2)(alpha P(v)+beta Q(v))). The four characters indexed by alpha of the additive group F_4 are all its characters (the trace pairing is nondegenerate). By character orthogonality and transitivity of trace, the number N of common trace zeros equals (1/16) times the sum of all 16 W(alpha,beta).

The standard Weil bound for a nontrivial additive character of a finite field and a polynomial of degree d prime to the characteristic gives |W| <= (d-1) sqrt(|F|). The absolute trace character here is nontrivial (finite-field trace is onto); the 3 terms with beta=0 and alpha nonzero have odd degree 9; the 12 terms with beta nonzero have odd degree 13. In particular none is in the exceptional Artin–Schreier form. The term (0,0) is 4^e. Therefore

    16 N >= 4^e - (3*8+12*12) 2^e
         = 4^e - 168*2^e > 0  when e>=8.

For every odd e>=9 a collision follows from Section 2. The Weil inequality is the only non-elementary input (e.g. Lidl–Niederreiter, Finite Fields, additive character sums, Theorem 5.38).

## 4. Exact small fields

The remaining e=3,5,7 are checked in binary-polynomial bases, with little-endian coefficient masks. The moduli are X^6+X+1 (67), X^10+X^3+1 (1033), X^14+X^5+1 (16417). Rabin's irreducibility criterion is checked: X^(2^m) reduces to X and gcd(X^(2^(m/r))-X,p)=1 for each prime r dividing m=2e. Each quotient therefore models the required field, containing its unique subfield of order four.

* e=3: f on masks 0,...,63 gives
  0,1,46,62,39,43,20,9,57,61,19,6,33,40,22,14,
  37,54,51,49,28,2,23,24,25,15,11,12,31,4,16,26,
  42,45,48,38,63,53,56,35,5,7,27,8,47,32,44,50,
  55,34,21,17,60,36,3,10,29,13,59,58,41,52,18,30.
  All 64 masks occur.
* e=5: f(39)=f(40)=903.
* e=7: f(10289)=f(14393)=14940.

The [standard-library Python certificate](../sims/q62.py) exhaustively checks the reduced identity in these three fields, Rabin data, the full e=3 permutation and both collisions. [Lean arithmetic certificate](../sims/Q62.lean) checks eight finite declarations with ordinary kernel decide, including irreducibility data, table, range coverage, collisions, and the bound's numerical cutoff. No sorry or native_decide is used. Local Lean 4.36.0-rc2 run passed, dependencies propext only or axiom-free. The analytic character sum argument and the correspondence of binary mask arithmetic with polynomial quotients are not formalized.

Combining the small cases, the even-e collision and the large-odd-e collision proves the claimed equivalence.

## 5. Status and priority

The exact question and displayed polynomial identity were checked against the primary v1 HTML. A bounded search for the paper title, arXiv identifier and Question 6.2 found no independent answer to this question; automated tracker hits for other questions of the paper are not evidence of Q6.2's resolution. This is a complete candidate, not an internally verified or externally certified novel solution. Two independent nonauthor mathematical reviews and a final priority assessment remain necessary.

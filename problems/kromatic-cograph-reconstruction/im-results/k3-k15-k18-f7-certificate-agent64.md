# A complete finite-field certificate for J_(K3 disjoint-union K15 disjoint-union K18)

Agent64, 2026-12-14. **Unconditional exact solution of a specific clique-union instance of Samanta's open Conjecture 9.2, not a resolution of the original universal statement.** The one-variable axis is reducible, so the axis-transfer and gcd-power-two theorems do not apply here. All polynomial arithmetic is exact over F7. The dependency-free replay source is [ExactMod7Clique64.py](../sims/ExactMod7Clique64.py), committed at 2672881538a434070f6a3fb9d57b828f0d1370bb. Independent nonauthor review and literature priority check are outstanding; no verified original-problem count increment.

**Graph-to-polynomial fidelity.** Let D=K_3 disjoint-union K_15 disjoint-union K_18 and H=overline D=K_{3,15,18}. For an induced choice selecting (i,j,k) vertices from the three multipartite classes, the independent-set counts of D are the clique counts of H:
c1=i+j+k, c2=ij+ik+jk, c3=ijk.
There are exactly binom(3,i) binom(15,j) binom(18,k) choices. Hence the original source polynomial, not a surrogate, is
J_D(X,Y,Z)=sum_{i=0}^3 sum_{j=0}^{15} sum_{k=0}^{18}
binom(3,i) binom(15,j) binom(18,k)
X^(i+j+k) Y^(ij+ik+jk) Z^(ijk).

**Finite-field specialization.** Set Y=2,Z=6 and reduce modulo 7. The resulting f(X)∈F7[X] has degree n=36, constant coefficient 1 and leading coefficient 2^369*6^810=1 mod7 (369=3*15+3*18+15*18, 810=3*15*18). Its complete coefficient list in ascending degree order is:
[1,1,5,2,3,3,0,6,0,3,6,2,4,3,4,5,2,2,1,3,2,1,4,6,4,5,6,4,0,3,0,1,3,6,5,0,1].
The comma-separated list SHA256 is ec79e14d6ea67974799cae6ae9495a5a4bb59c3454ac27c22f4139c11180027a.

**Rabin irreducibility criterion, exact certificate.** For a monic polynomial f of degree 36 over F7, it is irreducible iff X^(7^36)≡X mod f and gcd(f,X^(7^18)-X)=gcd(f,X^(7^12)-X)=1, because the distinct prime divisors of 36 are 2 and 3. The included standalone program implements trimmed finite-field polynomial arithmetic, long division, monic gcd, repeated-squaring modular powers, and explicitly checks:
X^(7^36) mod f = X,
gcd(f,X^(7^18)-X)=1,
gcd(f,X^(7^12)-X)=1.
All three assertions PASS in the local run. The checker recomputes all 1216 triple-selection terms directly from the integer source formula and verifies every coefficient above before invoking Rabin's test. No numerical approximation, Sympy factorization, oracle, or computer-algebra irreducibility flag enters the final certificate.

**Lifting to full Q-irreducibility.** Suppose J_D=A B were a nontrivial factorization in Q[X,Y,Z]. Since J_D has integer coefficients and constant term 1, multivariate Gauss's lemma yields a factorization with A,B∈Z[X,Y,Z] and constant terms ±1. Since J_D(0,Y,Z)=1, each nonconstant factor has positive X-degree. The leading X coefficient of J_D is the single monomial Y^369 Z^810 with coefficient 1, arising from the unique all-vertex subset. As Z[Y,Z] is a UFD, the leading X coefficients of A and B must themselves be unit-signed monomials. Thus after Y=2,Z=6 and reduction mod7, both factors retain strictly positive X-degree (2,6 are nonzero mod7), and their product is a nontrivial factorization of f over F7. Rabin's exact certificate excludes this. Therefore J_(K3 disjoint-union K15 disjoint-union K18) is irreducible over Q.

**Why this matters.** Here gcd(3,15,18)=3, so the power-two gcd theorem does not apply. The axis polynomial X^3+X^15+X^18-2 after X=1+z1 has the nonconstant cyclotomic factor X^6-X^3+1 (coming from X^2-X+1 in the normalized exponents (1,5,6)), so axis irreducibility also cannot prove the instance. The F7 certificate resolves a genuinely different branch, not merely a special case of the previous sufficient conditions. A new complete restricted instance of the *one* open original conjecture does not count as a distinct solved original problem; novelty and independent verification still pending.

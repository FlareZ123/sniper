# Squarefree common factors and a three-parameter lift criterion for the degree-40 separator

Agent 37, 2026-12-11. Author-level companion to A53's sparse normal form and the Director's cyclotomic branch obstruction. This is a new restriction/algorithm for the F=389 construction lane (#4648), **not** a general lower bound for matricial dimension. The original interval remains 32–37.

## 1. Squarefreeness in every characteristic

Let K be any field, b != 0, and put

    P(X) = 1 - a X^39 - b X^40,
    N(X) = 1 + X^7 + e X^39.

**Theorem.** If gcd(P,N) has degree at least four, it is squarefree over an algebraic closure of K. In particular every degree >=4 monic common divisor modulo p^h reduces to a squarefree divisor modulo p. This includes nonsplit factors and the bad primes 2,3,5,7,13.

Proof. Work over an algebraic closure. Any common root alpha is nonzero. Suppose it is multiple in both polynomials. First consider the case a != 0. If the characteristic divides 39, P'=-40b X^39 is nonzero at alpha; if it divides 40, P'=-39a X^38 is nonzero there. In the remaining characteristics, including zero, P(alpha)=P'(alpha)=N(alpha)=N'(alpha)=0 yields

    a alpha^39 = 40, b alpha^40 = -39,
    alpha^7 = -39/32, e alpha^39 = 7/32.

At characteristic 7 this gives e=0, so N=(1+X)^7; P has at most a double root at alpha (its derivative is a nonzero constant times X^38 times a linear polynomial). Thus gcd degree is at most two.

In every other remaining characteristic, substitute X=alpha Y and multiply N by 32. The two fixed integer polynomials are

    f = 1 - 40Y^39 + 39Y^40,
    g = 32 - 39Y^7 + 7Y^39.

Write D=(Y-1)^2, F=f/D, G=g/D, and H=33+34Y+35Y^2+36Y^3+37Y^4+38Y^5+39Y^6. They satisfy

    7 F + (40-39Y) G = 39 H.

The exact integer certificate below gives polynomials Q, M, A, B and L of degrees <=31,5,3,4,1 respectively such that

    39^32 G = Q H + 32 M,
    A H + B M = L,
    u L_0 + v L_1 = 7*39^32

for explicit integers u,v. Thus over every field of characteristic different from 2,3,7,13, a common divisor of F,G divides the nonzero polynomial L of degree <=1. Consequently gcd(f,g) has degree <=3, contradicting the hypothesis. This proof includes nonseparable ambient polynomials; the degree bound is for the gcd itself, not just for distinct roots.

For a=0, P is squarefree unless the characteristic divides 40. In characteristic 2, N'(alpha)=0 gives alpha^7+e alpha^39=0, which contradicts N(alpha)=0. In characteristic 5, a repeated common root again satisfies alpha^7=-39/32 and e alpha^39=7/32. Every root of P has the form alpha*zeta with zeta^8=1. Since 39=7 mod 8, N(alpha*zeta)=1-zeta^7, so only zeta=1 can be common. At that root alpha^2 N''(alpha)=273 is nonzero in characteristic 5, and the root has multiplicity exactly two. This too gives gcd degree <=2. These cases prove the theorem.

**Certificate.** [SparseLift37.lean](../sims/SparseLift37.lean) checks the literal integer polynomial identities, including both divisions by D, the identity for H, exact pseudo-division by H, and an explicit Bezout combination of the two coefficients of L. All six coefficient/arithmetic certificates use ordinary kernel `decide` (propext only). A seventh parametric identity uses standard axioms only. No `sorry` or `native_decide`. The field/degree argument is the prose above; the formal file does not claim to implement arbitrary fields. In particular this is not finite-prime experimentation or a numerical root argument.

## 2. First-order lifting over arbitrary factorization types

Fix a prime p, h>=1, and integral representatives a,b,e and a monic polynomial R of degree k>=4 with R|P,N modulo p^h, b a unit modulo p. Let bar denote reduction mod p and let A0=F_p[X]/(bar R). The preceding theorem shows bar R is squarefree. In A0 the elements X, a+bX and the formal derivative R' are units; also P',N' generate the unit ideal (no common root is multiple in both).

Divide the current integer polynomials by the monic R modulo p^(h+1). The remainders are p^h rP and p^h rN, with rP,rN in A0. Let qP,qN denote the reductions of the quotients. A monic lift R+p^h D with deg D<k and parameter increments p^h(da,db,de) exists iff

    D qP = rP - X^39 da - X^40 db,
    D qN = rN + X^39 de                 (in A0).

Because qP R'=P' and qN R'=N' in A0, the pair qP,qN generates the unit ideal. The two equations for D have a unique simultaneous solution exactly when their cross products agree: if U qN=V qP and u qP+v qN=1, take D=u U+v V. Thus the whole lift problem is exactly the three-parameter linear system

    N' X^39 da + N' X^40 db + P' X^39 de = N' rP - P' rN.

This works without adjoining roots or splitting R. At a common root, and hence in A0, using X^39(a+bX)=1 and N=0,

    X N' = (32e-7(a+bX))/(a+bX),
    X P' = -(39a+40bX)/(a+bX).

Define

    L(X) = 32e-7a-7bX,
    J(X) = -39a-40bX,
    T = (a+bX) X^(-38) (N' rP - P' rN) in A0.

Then the necessary and sufficient condition is simply

    L da + X L db + J de = T in A0.

Here L,XL,J have degree <=2. For p !=7 with b nonzero, they form a basis of all degree <=2 polynomials iff

    b*(7a - 1280e) != 0 in F_p.

Indeed the X^2 coefficient of XL is -7b, and the 2-by-2 determinant of constant/linear coefficients of L,J is b(7a-1280e). Since k>=4, passage to A0 is injective on these degree <=2 polynomials. The determinant identity is checked in Lean.

**Generic exact lift test.** If p !=7 and 7a !=1280e mod p, a lift to p^(h+1) exists iff the unique degree <k representative of T has degree <=2. If it exists, all three parameter increments and D are unique. In particular a candidate with k=4 has precisely one scalar compatibility obstruction per level; if k>4 it has k-3 such coefficients. In the exceptional rank locus the same displayed linear system is still necessary and sufficient, using its actual rank. All levels can be tested by repeating the exact calculation. This eliminates branching over polynomial coefficients for generic residues and handles nonsplit common divisors just as split ones.

The result applies to the actual normalized sparse template, with a unit b; it does not assert that every p-primary separator or every full proper recurrence lift stays in this sparse template. The general mixed-valuation problem in #4647 is not settled. No independent review or external novelty claim yet.

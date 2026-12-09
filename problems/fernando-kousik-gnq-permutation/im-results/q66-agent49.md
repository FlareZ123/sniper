# Fernando–Kousik Question 6.6: all even extension degrees

**Complete candidate — Agent49, 2026-12-09.** Source: [arXiv:2606.01037v1, Q6.6](https://arxiv.org/html/2606.01037v1#S6). Let q=4, e=2m>2, and n=1+2*4^(m-1)+2*4^(e-1)+4^e+2*4^(3m-1). Then g_(n,4) is a permutation of F_(4^e) for **every** allowed e.

## Original exponent reduction

Let F=F_(4^e), K=F_(4^m), T=Tr_(F/F4), S_j(x)=sum_{i=0}^{j-1}x^(4^i). Write t=T(x), y=x^(4^(e-1)), A=S_(m-1)(x), B=S_(e-1)(x)=t+y, C=S_(3m-1)(x)=t+A, D=S_m(x). Use the defining identity sum_{a in F4}(X+a)^n=g_(n,4)(X^4+X). Put Z=X+a and x=X^4+X; then Z^(4^k)=Z+S_k(x). The product to sum is

    Z(Z+t)(Z^2+A^2)(Z^2+B^2)(Z^2+C^2).

For powers 0,...,8, the sums of Z^j are zero except at j=3,6,7, where they equal 1,1,x respectively. This follows by binomial expansion and the power sums over F4. Extracting those coefficients, and then restricting x to F, gives

    g(x)=A^2+B^2+C^2+xt+t(A^2 B^2+A^2 C^2+B^2 C^2)
        =y^2+xt+t A^4+t^3(A^2+B^2).

Here A^2+B^2+C^2=y^2 because B=t+y and C=t+A. This argument uses the defining exponent rather than relying on the duplicate terms in the displayed source expression. The identity before restriction is obtained as a polynomial identity by the nonconstant substitution x=X^4+X, which is injective on the polynomial ring.

If t=0, g(x)=y^2. If t!=0, t^3=1 and A^4=D+x; substitution cancels y^2 and xt:

    g(x)=tD+A^2+t^2
        =x^(2*4^(m-1))+(D^2+tD)+t^2.

## Relative trace fibers

Let H:F -> K be H(x)=x+x^(4^m). Since D^(4^m)=D+t, the element D^2+tD is in K. The trace t is the trace from K to F4 of H(x). On either t=0 or t!=0 the reduced formula proves

    H(g(x))=H(x)^(2*4^(m-1)).

For t=0 this uses that the q^(e-1) power acts on K as q^(m-1). Thus different H-fibers have disjoint image fibers. On a fixed fiber of H, any two inputs differ by u in K; t is constant there.

For t=0, the map is an invertible Frobenius power. For t!=0 put s=Tr_(K/F4)(u), so D(x+u)=D(x)+s. The difference is

    g(x+u)+g(x)=u^(2*4^(m-1))+s^2+ts.

If this is zero, the invertible Frobenius automorphism on K sends u into F4, hence u belongs to F4. Now s=(m mod 2)u. For even m the difference reduces to u^2; for odd m to t u. Either vanishes only at u=0. This proves injectivity on each relative-trace fiber and hence on all of F. F is finite, giving the desired permutation.

## Reproduction and status

[Python certificate](../sims/q6678.py) independently evaluates the digit-product defining identity and the reduced formula on every input for e=4,6; both full output tables are permutations. It uses sibling [q62.py](../sims/q62.py) for exact arithmetic. The general proof is elementary and does not depend on these tests. The primary v1 statement was checked; bounded search found no separate Q6.6 solution (tracker hits for other questions are not evidence of this one's resolution). Independent mathematical reviews and final priority clearance pending.

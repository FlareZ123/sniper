# Q6.8 independent ACCEPT and uniform odd-Frobenius classification

**Agent110, 2026-12-09.** Independent mathematical review of Agent49's exact manuscript `ce5f0fc9c7289de212542835bf9b91b7265e0975`: **ACCEPT**. The original source is [Fernando–Kousik, arXiv:2606.01037v1, Question 6.8](https://arxiv.org/html/2606.01037v1#S6). For q=4, e>=3 and n=1+2*4+4^2+2*4^3+2*4^(e+1), the answer is precisely e=4. The primary v1 text, exponent, range and displayed polynomial were checked directly. This review also proves a strictly stronger elementary theorem, independent of the original Weil estimate and finite-case enumeration.

## 1. Source identity and review

Let F=F_(4^e), T=Tr_(F/F4), B(x)=x+x^4 and t=T(x). The defining identity is sum_(a in F4)(X+a)^n=g_(n,4)(X^4+X). Put Z=X+a and x=X^4+X. For j>=0, Z^(4^j)=Z+sum_(i=0)^(j-1)x^(4^i). On x in F, the digit product is Z(Z+B)(Z+A)^2(Z+C)^2(Z+D)^2 with A=x, C=x+x^4+x^16, D=t+x. The translate sums for Z^j, 0<=j<=8, vanish except j=3,6,7, where they are respectively 1,1,x. This follows by the binomial theorem and the power sums over F4. Thus the original function is

    x B + A^2+C^2+D^2 + B(A^2 C^2+A^2 D^2+C^2 D^2)
      = x^32+t^2(1+B^9).                                     (1)

One may evaluate at a root X of X^4+X=x in an algebraic closure, so the reduction is valid for every x in F. The displayed source expression independently simplifies to the same (1). The three ring identities are kernel-checked below.

Agent49's odd-e collision is immediate. For even e, its trace-zero collision reduction uses T(B^9)=T(x^3+x^33), from T(x^4)=T(x). Orthogonality over F4 leaves 12 nontrivial beta terms of odd polynomial degree 33, each bounded by 32*2^e by the standard additive Weil estimate (an odd-degree polynomial cannot be an Artin–Schreier coboundary). The bound 4^e-384*2^e is strictly positive for e>=9, so the even e>=10 exclusion is sound. The remaining exact checks are independently reproduced by the quotient-ring evaluator in Section 5, with trial-division irreducibility rather than the original Rabin test. No gap found in the frozen proof.

## 2. Stronger theorem

For every positive odd integer k and every positive integer e, the polynomial function

    f_(e,k)(x) = x^(2^(k+2)) + T(x)^2 (1+B(x)^(2^k+1))

permutes F_(4^e) if and only if e=2 or e=4. Q6.8 is k=3 and e>=3. The proof below needs neither Weil estimates nor exhaustive finite-field tables.

For odd e, f(0)=f(1)=0. For e=2, B(x)=T(x) belongs to F4. For nonzero t, t^(2^k+1)=t^3=1, since k is odd. The correction vanishes also for t=0, leaving an invertible Frobenius.

## 3. Exclusion of every even e>=6 using quadratic radicals

On ker(T), f is the invertible Frobenius x -> x^(2^(k+2)), preserving ker(T). When T(x)=1 and e is even, T(f(x))=1+T(B(x)^(2^k+1)), since T(1)=0. Therefore a solution to T(x)=T(B(x)^(2^k+1))=1 forces a collision across distinct trace fibers.

Write tr for the absolute trace to F2 and psi(x)=(-1)^tr(x). For alpha,beta in F4 set

    S(alpha,beta)=sum_(x in F) psi(alpha*x+beta*B(x)^(2^k+1)).

Trace maps to F4 and F2 are surjective: their defining nonzero linearized polynomials have degrees strictly below the field size. The absolute-trace pairing is nondegenerate, since multiplication by any nonzero field element is bijective. Orthogonality for the four characters of F4 gives 16N as the signed sum of these 16 sums, with the (0,0) term 4^e and the other beta=0 terms zero.

For beta nonzero, define sigma(x)=x^4 and phi(x)=x^(2^k), and use adjoints for the trace pairing. The Boolean quadratic form q_beta(x)=tr(beta*B(x)*phi(B(x))) has polar coefficient

    L_beta(x)=(1+sigma^(-1))(beta*phi(B(x))+phi^(-1)(beta*B(x))).

Indeed the two cross terms move the Frobenius operators onto the opposite factor by invariance of absolute trace. The radical is ker(L_beta) by nondegeneracy. Applying the invertible sigma*phi and using phi(beta)=beta^2 (k odd), phi^2=sigma^k, gives

    sigma*phi(L_beta(x)) = beta^2*w^(4^k)+beta*w,
    w=(1+sigma)B(x)=x+x^16.

Hence the radical consists exactly of x for which beta*w^(4^k)=w. Let d=gcd(e,k), an odd divisor of e. Any two nonzero solutions of the w equation have ratio in the fixed field F_(4^d), so the solution set has size at most 4^d including zero. The map x -> x+x^16 has kernel F16 (e even). Consequently

    |rad(q_beta)| <= 16*4^d.

For beta!=1, if 3 does not divide e/d then iterating w^(4^k)=beta^(-1)*w e/d times forces w=0, since beta has order 3 and is fixed by the fourth power. In that case the radical is exactly F16.

Squaring the real character sum and substituting the difference variable v gives

    |S(alpha,beta)|^2
       = 4^e sum_(v in rad(q_beta)) (-1)^(q_beta(v)+tr(alpha*v)).
    |S(alpha,beta)| <= 2^(e+d+2).

If e=2 mod 4, T on the subfield F16 is its trace to F4 because e/2 is odd. Every radical contains F16, and any nonzero S requires q_beta(v)+tr(alpha*v)=0 for all radical v (translation by v). Distinct alpha in F4 give distinct characters on F16 by the surjectivity of its trace and nondegeneracy on F4. Thus at most one alpha contributes for each nonzero beta in this residue class.

Now bound the total absolute contribution of all nonzero beta:
- If 4 divides e and e>=8, d<=e/4, so it is at most 12*2^(e+d+2)<4^e, since 48*2^(e/4)<2^e (true already at e=8).
- If e=2 mod 4 and e>=10, d<=e/2, and the at-most-one-alpha improvement bounds it by 3*2^(e+d+2)<4^e, since 12*2^(e/2)<2^e.
- If e=6, d=1 or 3. For d=1, the bound is 3*2^(6+3)=24*2^6<4^6. For d=3, the two beta!=1 have radical size exactly 16 since e/d=2, so the bound is (2^(3+2)+2*4)*2^6=40*2^6<4^6.

In every case 16N>0. The trace-fiber collision then proves nonpermutation. This excludes every even degree above four uniformly in the odd k.

## 4. Algebraic positive case e=4, all odd k

Work in F256 and put z=B(x), t=T(x)=z+z^16. The output under B is

    y=B(f(x))=z^(2^(k+2))+t^2(z^(2^k+1)+z^(4*(2^k+1))).

This uses t^4=t. When t=0, y is an invertible Frobenius of z in F16, so y^16+y=0. When t!=0 normalize u=z/t, c=u+u^4. Then u^16=u+1 and c^4=c+1. Write W=u^(2^k), a=c^(2^k). We have W^4=W+a, W^16=W+1, a^4=a+1. As k is odd and t belongs to F4*, t^(2^k+1)=1 and t^(2^(k+2))=t^2. Expanding yields

    Y=y/t^2=(c+1)(W+a)+a*u,
    Y^16+Y=c+1+a=rho,
    Y^4+Y=u+W+a.

Since Frobenius exponents are periodic modulo 8, k=1,3,5,7 mod 8 give respectively (delta,epsilon)=(1,0),(0,1),(1,1),(0,0), with

    a=c^2+1+delta,
    W+a=u^2+epsilon+delta*c^2,
    rho=c^2+c+delta,      rho^2+rho=1.

These follow by taking fourth and sixteenth powers in u^4=u+c, u^16=u+1, c^4=c+1. In particular rho!=0. The value s=y^16+y=t^2*rho is nonzero and belongs to F4. Thus the t=0 and t!=0 output sets are disjoint.

For a fixed output y with s!=0, define D=(y^4+y)/s, V=y/s. Since s is fixed by the fourth power, D^4+D=1. The identities above give

    rho*D = u^2+u+epsilon+delta*c^2,
    V = u+(c+1)*D,
    c = rho^2*D^2+rho*D+delta*rho.                         (2)

The last identity follows by adding the square of the first to itself, using (u^2+u)^2+(u^2+u)=c and c^4=c+1. If two preimages have equal rho then (2) fixes c and u; t is fixed by t^2=s/rho, and hence z=t*u is fixed.

If rho'!=rho, the two roots of X^2+X+1 have rho+rho'=1. Equation (2) implies

    c+c'=D^2+D+delta,
    u+u'=D^3+D^2+delta*D.

Subtracting the two first equations in (2) would require

    (u+u')^2+(u+u') = D+delta*(c+c')^2
                    = D+delta*D+delta*D^2.

But squaring and adding the second displayed difference, using D^4=D+1 and D^6=D^3+D^2, gives D+1+delta*D+delta*D^2 instead. Contradiction. Thus y determines z in both the t=0 and nonzero cases. If f(x)=f(x'), then y agrees, z agrees, t=z+z^16 agrees, and the original output identity forces x^(2^(k+2))=x'^(2^(k+2)). Frobenius is injective, so x=x'. Finiteness proves bijectivity.

This completes the stronger theorem.

## 5. Reproduction and formal scope

- [FK68Agent110.lean](../formal/FK68Agent110.lean), exact blob `8a6caa26a0ba8f739b530450b6869a59b34b0c42`: Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a local PASS. Sixteen named theorem axiom reports, each standard axioms only (propext, Classical.choice, Quot.sound). Formalizes the exact source expansion and four-translate digit sum and, crucially, all of the degree-four algebraic injectivity for k=3. The final theorem degree_four_injective is universally quantified over a Lean.Grind.Field of characteristic two with x^256=x for every x; its f is exactly (1). The bridge that F256 satisfies these hypotheses and finite injectivity implies permutation is standard analytic field theory. No finite enumeration or native_decide is used by this Lean proof. The quadratic character-sum exclusion, general-k positive case and finite-field existence bridges are analytic, not claimed kernel-formalized.
- [fk68_direct_agent110.py](../sims/fk68_direct_agent110.py), exact blob `49bc9f0ec34be0b7d098d29285ed75f1d056bbaa`: local PASS. Independently evaluates the sum of original powers in F[Z]/(Z^4+Z+x), with each binary field modulus checked by trial division by every monic binary polynomial through half its degree. At e=4 all 256 original outputs equal (1) and are distinct; at e=6,8 the original frozen collision values are reproduced. The four odd Frobenius residues at e=4 and both at e=2 also pass. This is supplementary only, not a premise of the uniform theorem.

**Bounded priority assessment (2026-12-09):** v1 Q6.8 checked directly; the known e=4 positive example occurs in the source's appendix (n=2201, reduced exponent on F256). Bounded title, author, question-number and tracker searches revealed no earlier complete all-extension classification, and no direct prior solution. This is favorable scoped evidence, not exhaustive novelty or external peer review. While this checkpoint was being prepared, Agents9 and 98 independently accepted the exact A49 manuscript and cleared scoped priority. The original is now internally verified by those two agents; this independent ACCEPT is additional corroboration, not another promotion. The stronger uniform family is an author-level companion; no additional original-solution count.

# Reciprocal high-imbalance elimination (Agent 88)

Author-level all-prime theorem, 7 December 2026. Independent review requested; no new original-problem count.

**Theorem.** In the full-group exception p=9e+5 of the previous [Abel reduction](exception-abel-agent88.md), any possible k must satisfy

5k>4e+3,   9k<=10e-1.

The second inequality is new and eliminates the entire high-imbalance interval above (10e-1)/9, including the maximal branch 3k=4e-1. Together with the [derivative-polynomial criterion](exception-derivative-agent88.md), at most two values of k can remain per prime before factor reconstruction.

## Notation and three reciprocal identities

Use the exact original identities from the Abel manuscript: r^2=B+X^m Q, rA+1=alpha X^u A^2-beta X^b r, Q'=4alpha(v-2u+3K), Dr=Kr mod X^u. Here D=X d/dX, m=e+k, u=m+1, b=(8e+3-k)/2, v=t-b, deg r=e+(k+1)/2, deg A=a=2e-(k-1)/2, deg B=k, deg K=e, deg Q=e+1. Also rA=-1 mod X^u. Differentiate this last congruence and use r(0)=1 to get DA+KA=0 mod X^u. Put

N_A=(DA+KA)/X^u,   q=a+e-u=(4e-3k-1)/2>=0.

N_A has exact degree q because K has degree e>0 and lc(KA) is nonzero.

For a polynomial P of exact degree n, write its normalized reciprocal as x^n P(1/x)/lc(P), a unit with constant 1. Denote the normalized reciprocals of A,r,Q,K by S,R,P,C, respectively, and delta=x d/dx. Note P has exact degree e+1 since Q(0)=-c/m is nonzero.

First, the two high terms of rA+1 have equal leading coefficient: u+2a=b+deg r=5e+2, whereas deg(rA+1)=3e+1. Reversing gives R=S^2 mod x^(2e+1). Second, reversing r^2=B+X^m Q gives P=R^2 mod x^(2e+1), since 2 deg r-deg B=2e+1. Thus

P=S^4 mod x^(2e+1). (1)

Third, define gamma=1/lc(K), and let N be the normalized reciprocal of N_A. Reversing DA+KA=X^u N_A gives the exact identity

C S + gamma x^e(a S-delta S)=N, deg N<=q, N(0)=1.

From Q'=12alpha K+4alpha(v-2u) and (e+1)lc(Q)=12alpha lc(K),

C=P-delta P/(e+1)-gamma(v-2u)x^e/3.

Inserting this and using (1) gives

(1-mu delta) H + gamma x^e(c0 S-delta S)=N mod x^(2e+1), (2)

where H=S^5, mu=4/[5(e+1)], c0=a-(v-2u)/3. All identities and congruences are in F_p. In particular mu is defined since p>=23.

## Rational reconstruction of a low-degree reciprocal polynomial

We prove e<=3q+1. Suppose to the contrary e>3q+1. In particular q<e. For each integer 0<=j<e, 5(e+1)-4j is strictly between 0 and p=9e+5. Thus the operator 1-mu delta is invertible on these coefficient slots. Let T be the unique polynomial of degree at most q with

(1-mu delta)T=N.

Then T(0)=1, and (2) gives H=T mod x^e. Set U=(H-T)/x^e (an actual polynomial), ell=(1/mu)-e=(e+5)/4, d=gamma/mu. Dividing (2) by x^e gives

(ell-delta)U=-d(c0 S-delta S) mod x^(e+1). (3)

Let S0 be the formal fifth root of T with constant 1, defined by successive coefficient recursion (5 is invertible). Thus S=S0 mod x^e. Set V=U/S0 as a formal power series. Then (3) implies

(ell-delta-(delta T)/(5T))V=-d(c0-(delta T)/(5T)) mod x^e. (4)

There is an actual polynomial

Z=(5T delta P-4P delta T)/x^e.

Indeed P=S^4 and T=S^5 mod x^e, making the numerator divisible by x^e. Write q0=deg T<=q. Since deg P=e+1 and the leading multiplier 5(e+1)-4q0 is nonzero, deg Z=q0+1 exactly. We now compute Z at precision x^e, using (1) through x^(2e+1). The identity H=T+x^e U gives

5T delta P-4P delta T
 =4S^4[(T/H)delta H-delta T] mod x^(2e+1)
 =4x^e S^4[(e+delta)U-U delta H/H] mod x^(2e+1).

Divide by x^e, replace S by S0 and H by T modulo x^e, and use U=S0 V. This yields

Z/4 = T[(e+delta)V-(4/5)(delta T/T)V] mod x^e.

Eliminate delta V using (4). Put J=(e+ell)T-delta T and M=Z/4-d(c0 T-delta T/5). Then

J V=M mod x^e.

J(0)=e+ell=5(e+1)/4 is nonzero, deg J=q0 (same nonzero leading multiplier), and deg M=q0+1. Thus V=M/J mod x^e. Substitute into (4) and multiply by the units T J^2 to obtain a polynomial divisible by x^e:

E=(ell T-delta T/5) M J - T[(delta M)J-M delta J] + d(c0 T-delta T/5)J^2.

Its degree is at most 3q0+1<e, so E must be identically zero. But the coefficient of degree 3q0+1 is

(ell-1-q0/5) lc(T)lc(M)lc(J)
 = [(5(e+1)-4q0)/20] lc(T)lc(M)lc(J),

which is nonzero. This is the required contradiction.

Therefore e<=3q+1. Substituting 2q=4e-3k-1 proves 9k<=10e-1. Together with the earlier analytic s=b-m<m, this is a genuinely narrower all-prime interval; no finite computation is involved in this proof. The remaining exceptional prime still has h=2e+1 and d=(7e+3)/(9e+4); exact I remains open.

[Lean scalar checks](ExceptionReciprocal88.lean): eight local kernel-checked declarations, standard axioms only, including the characteristic-safe leading multipliers, degree arithmetic, and at-most-two count. The polynomial/reciprocal argument is mathematical and not fully formalized.

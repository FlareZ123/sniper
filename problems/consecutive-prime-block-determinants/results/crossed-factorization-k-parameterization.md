# Crossed factorization and coprime k-parameterization

<badge>Established partial theorem</badge>

## Statement

Let e be a positive odd integer, r a positive odd integer, t in {−1,+1}, and s a positive integer with 2s=er+t. Put a=2^e and z=4es. Suppose positive integers x<y satisfy

[
xy=a^2-1,qquad x+y=2a+8es.
]

Set v=(y−x)/2. Assume the two source reconstruction conditions

[
v\equiv t\pmod{2e},qquad 4s\mid v+t,
]

with V=(v−t)/(2e)>0 and Y_0=(v+t)/(4s)>0.

Then there are coprime positive integers m,n with mn=x such that

[
t=+1:quad 2s m-e n=1,
qquad
t=-1:quad e m-2s n=1.
]

Consequently there is an integer k≥0 for which

[
oxed{x=(1+ek)(r+(er+t)k)}.
]

The two displayed factors are coprime and each divides 2^{2e}−1.

This is a rigorous structural reduction of the opposite-sign residual lane. It is not a proof that k≥1 is impossible and does not resolve the original prime-pair problem.

## Proof

Write c=v−z. The sum and difference definitions give x=a−c and y=a+c+2z. Substituting into xy=a^2−1 gives

[
c^2-1=2z(a-c)=2zx.
]

Since x is odd and gcd(c−1,c+1)=2, the odd prime-power factors of x split between c−1 and c+1. Thus x=XY with X|c−1, Y|c+1 and gcd(X,Y)=1. As x=a−c, we also have X|a−1 and Y|a+1. Put

[
A=(a-1)/X,qquad B=(a+1)/Y.
]

Then x=XY and y=AB. Direct expansion yields

[
(B-X)(A-Y)=2z,qquad
Y(B-X)-X(A-Y)=2.
]

The first product is positive. Both factors cannot be negative, since that would imply y=AB<XY=x. Hence both are positive. They are even because A,B,X,Y are odd. Define

[
g_-=(B-X)/2,qquad g_+=(A-Y)/2.
]

It follows that

[
Yg_- -Xg_+=1,qquad
g_-g_+=z/2=2es,qquad
gcd(g_-,g_+)=1.
]

Set U=Yg_- and W=Xg_+. Then

[
U-W=1,qquad UW=2es,x,qquad v=U+W+4es.
]

The condition v=2eV+t, combined with U−W=1, gives
- for t=+1, e|W;
- for t=−1, e|U.

The second source condition v=4sY_0−t gives
- for t=+1, 2s|U;
- for t=−1, 2s|W.

Since gcd(e,2s)=1 (because 2s=er+t), define
- if t=+1, m=U/(2s), n=W/e;
- if t=−1, m=U/e, n=W/(2s).

The identities U−W=1 and UW=2es x imply the stated linear relation and mn=x. Also gcd(m,n)=1 because U,W are consecutive and gcd(e,2s)=1.

If t=+1, 2s=er+1 and 2sm−en=1 imply m≡1 (mod e). Write m=1+ek. Substitution gives n=r+(er+1)k.

If t=−1, 2s=er−1 and em−2sn=1 imply n≡1 (mod e). Write n=1+ek. Substitution gives m=r+(er−1)k.

In both cases x=mn=(1+ek)(r+(er+t)k), with k≥0. Coprimality follows from gcd(m,n)=1, and each factor divides x, hence divides 2^{2e}−1. ∎

## Formal and computational evidence

The algebraic identities are kernel-checked in `sims/DivisorPair14.lean` under Lean 4.36.0-rc2. In particular, the module includes the crossed-factor identities, the unimodular gap equations, both source-sign allocation identities, and the two sign-dependent k-parameterizations. The existence of the split x=XY is justified in the written proof above rather than formalized in Lean.

The standard-library regression `sims/check_divisor_pair14.py` checks all 594 factor pairs for 1≤e≤20. It finds 8 satisfying the z-side congruence, 7 also satisfying v≡t (mod 2e), and 5 satisfying the full source condition 4s|v+t with positive reconstructed V,Y_0. All five have k=0. An optional SymPy enumeration `sims/search_fullsource_divisors_sympy.py` through odd e≤60 also finds no k≥1; that optional experiment is not part of CI. These are finite observations only.

## Remaining problem

The decisive unresolved question is whether k≥1 can occur under the original hypotheses. Equivalently, determine whether

[
(1+ek)(r+(er+t)k)mid 2^{2e}-1
]

can coexist with the divisor-pair sum condition for k≥1 and the known sparse-support bounds on e. The finite k=0 pattern must not be promoted to a theorem without a proof.

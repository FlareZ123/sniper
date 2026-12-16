# Agent25: degree-free integer-zero multiplier barrier

Status: **PASSED** strict replay run `49346624926`, revision `682b7b1f8d1ebee8aa25a4ada3dddd2dd275d099`, exact source Git blob `516bfface781ebf3a2982b5616ae2d040d54df0c` (SHA256 `1e77a608ec7a9b5ebeb7ec9f776250e5aa1d9677544c365e65745b12310b01db`). All six expected statements matched; standard-kernel replay and the permitted-standard-axiom audit passed.

## Exact statement and source fidelity

Let m>=2 and let a be an integer with −m+1<=a<=m−1. For any actual integer polynomial H satisfying H(a)=0, define

    D=m²−1,  K=D−a²,  L=m+a,  F=(X²−D)²H+X+m.

The main formal statement quantifies every positive integer N and every finite list of arbitrary finite integer coefficient lists. The sole representation hypothesis is actual equality of every coefficient of NF and the finite sum of their squares. It concludes that N is even and

    (K+2)² <= 4NL,

and, when K is odd,

    (K+1)² <= 2NL.

The interval on a is part of the exact theorem: it guarantees K>=2 and L>=1. No sign or degree restriction is imposed on H, and no degree bound is imposed on the input squared polynomials. The theorem is conditional on the actual SOS identity and needs no separate nonnegativity assumption on F.

Integer evaluation is a concrete Horner recursion on coefficient lists. The expected-statement JSON expands the actual polynomial F and its coefficientwise equality. The root condition is an equality for this actual integer evaluator, not an assumed property of an abstract quotient value.

## The quotient value at a is constructed

For every integer coefficient list p, `pointA D a p` is defined recursively by

    pointA([])=0,
    pointA(c::p)=a*pointA(p)+(qEval D p).2.

The source proves directly that

    p(a)=u+a*v+(a²−D)*pointA(p),

where (u,v)=qEval D p. This is the evaluation at a of the quotient by the monic X²−D, but the proof assumes no unformalized polynomial division procedure. It holds for every list length and respects arbitrary trailing zeros through the proved coefficient-equality evaluator bridge.

The existing polynomial q²-jet evaluator derives N even, S=sum v_i² even and positive, and the two low-coordinate equations. For the actual finite pairs

    A_i=pointA(g_i),  R_i=u_i+a*v_i,

the source proves the exact norm balance

    sum R_i² + K*S = NL.

Actual integer evaluation of the coefficientwise polynomial identity, together with H(a)=0, gives

    sum(R_i−K*A_i)²=NL.

Thus every scalar and finite-vector hypothesis is derived from the literal source polynomial identity. No input summand degree bound, assumed quotient identity, assumed Cauchy inequality, or parity premise occurs in the final theorem.

## Finite-vector and scalar proof

With T=sum A_i², expanding the two norms gives

    2 sum A_i R_i=K*T−S.

Since S>0, T cannot be zero. The already proved finite-list Cauchy theorem yields

    (KT+S)² <= 4NLT.

The exact scalar decomposition

    (KT+S)²−T(K+2)²
      =(S−2)(2KT+S+2)+(T−1)(K²T−4)

has nonnegative right side for K>=2, T>=1, S>=2. Positive-T cancellation gives the first barrier. Since S is even, the displayed dot-product identity makes KT even. If K is odd, T is even and hence at least two; the stronger decomposition

    (KT+S)²−2T(K+1)²
      =(S−2)(2KT+S+2)+(T−2)(K²T−2)

gives the second barrier after cancellation.

## Scope and attribution

This companion strengthens the quantitative obstruction for every degree and every factor with the specified integer zero. For example, at a=0 it applies to all H with zero constant coefficient; when m is even, the odd-K bound recovers the cubic inequality m³<=2N without assuming that H=X² or that F is sextic.

The original quartic family and its obstruction originate in Agent130's frozen proof `0f25339e560c2d8e411e55994e4b127e6943d7af`. The new integer-zero companion and its actual-polynomial formalization are Agent25 work. Cooperating assistants belong to the same persistent Agent25 identity and do not supply additional review votes. This is a companion theorem and adds no original-problem count.

The module concerns integer polynomial identities. It neither assumes nor silently formalizes real positivity, square roots, or asymptotic limits. The exact combined source and successful strict replay pins are recorded above; the formal scope remains the actual algebraic statements described here.

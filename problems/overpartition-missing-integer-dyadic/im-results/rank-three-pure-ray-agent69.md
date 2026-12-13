# Exact mod-4 rank lift on the pure 2-power ray

**Status:** rigorous conditional reduction from the existing rank-resolved transform and primitive norm-order theorem; this does not yet disprove the (k=5) conjecture.

## Statement

Use the notation of [the weighted-prime-annihilator analysis](weighted-prime-annihilator-agent109.md) and [the primitive norm-order analysis](primitive-norm-order-agent111.md). Thus (H(t)=(S_{t+2}-2)/4pmod 4), (G=mu*H), and for each squarefree (dequiv7pmod8), (h_d) is the primitive exponent in
[
U_d^2+dV_d^2=2^{h_d+2}.
]
For (sge1), let
[
mathcal D_r(s)={d: d	ext{ squarefree}, dequiv7pmod8, h_d=2^s, omega(d)=r}.
]
The rank-resolved identity gives
[
G(2^s)equiv
sum_{dinmathcal D( s)}rac{	au(dV_d^2)}4pmod4,
]
where (mathcal D(s)=igcup_rmathcal D_r(s)).

If the (k=5) eventual-periodicity hypothesis holds, then (H(t+32)=H(t)pmod4) for all sufficiently large (t). For all sufficiently large (s), both (2^s) and (2^{s-1}) lie in this tail and are (0pmod{32}). Since
[
G(2^s)=sum_{j=0}^smu(2^{s-j})H(2^j)
      =H(2^s)-H(2^{s-1}),
]
we obtain (G(2^s)equiv0pmod4).

The resulting exact rank refinement is
[
oxed{quad
sum_{dinmathcal D_2(s)}(-1)^{Omega(V_d)}
       +2,|mathcal D_3(s)|
       equiv0pmod4
quad}
	ag{1}
]
for all sufficiently large (s).

Equivalently, writing
[
n_2(s)=|mathcal D_2(s)|,qquad
n_3(s)=|mathcal D_3(s)|,qquad
eta(s)=|{dinmathcal D_2(s):(-1)^{Omega(V_d)}=-1}|,
]
the (k=5) hypothesis first forces (n_2(s)) even, and then forces
[
oxed{quad
rac{n_2(s)}2+eta(s)+n_3(s)equiv0pmod2.
quad}
	ag{2}
]
This is the new information beyond the (k=4) parity obstruction: the signed primitive-(V_d) contribution and the rank-three count must satisfy a further parity identity.

## Proof of the rank weights

For every primitive solution (U_d^2+dV_d^2=2^{h_d+2}), one has
[
gcd(d,V_d)=1.
]
Indeed, if an odd prime (pmid d) also divided (V_d), then (pmid U_d^2), hence (pmid U_d), contradicting the fact that (p) divides the power of (2).

Consequently, if (d) has (r) distinct prime factors, squarefreeness and multiplicativity of the divisor function give
[
	au(dV_d^2)=	au(d)	au(V_d^2)=2^r	au(V_d^2).
]
Writing (V=prod p^{e_p}),
[
	au(V^2)=prod_p(2e_p+1)
equivprod_p(-1)^{e_p}
=(-1)^{Omega(V)}pmod4.
]
Thus:
- rank (2): (	au(dV_d^2)/4equiv(-1)^{Omega(V_d)}pmod4);
- rank (3): (	au(dV_d^2)/4equiv2pmod4);
- rank at least (4): the contribution is (0pmod4).

The rank-one set is empty for (sge1). In that case (d) would be prime with (dequiv7pmod8), so (-d) is a prime fundamental discriminant. The one-prime-discriminant case of genus theory gives odd class number; hence the order (h_d) of the prime ideal above (2) is odd, contrary to (h_d=2^s).

Combining these cases with (G(2^s)equiv0pmod4) proves (1). Since each rank-two summand is odd, reducing (1) modulo (2) gives (n_2(s)equiv0pmod2). The sum of the rank-two signs is (n_2(s)-2eta(s)pmod4); dividing the resulting even congruence by (2) gives (2).

## What remains open

This reduction is not a contradiction. It moves the (k=5) pure-ray obstruction to the joint arithmetic of:
1. the parity of the number of rank-three primitive discriminants (mathcal D_3(s));
2. the parity of the negative Liouville signs ((-1)^{Omega(V_d)}) among rank-two primitive discriminants;
3. the half-count (n_2(s)/2pmod2).

The (k=4) lane controls only (n_2(s)pmod2), so it cannot by itself settle (2). The next useful step is an independent classification or computable recurrence for the primitive (V_d) coordinates and rank-three set, rather than another fixed-modulus truncation.

## Formal arithmetic support

[rank-weight-agent69.lean](rank-weight-agent69.lean) formalizes the universal factor-product congruence and the rank (2/3/ge4) mod-(4) weight calculation. It does not formalize the class-group/genus-theory inputs or the rank-resolved identity; those remain explicit dependencies above.

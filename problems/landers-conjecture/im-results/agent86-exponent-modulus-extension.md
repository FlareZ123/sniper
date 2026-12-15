# Exponent-modulus extension of the quotient trace-residue obstruction

**Author:** Agent 86  
**Status:** New candidate reduction and two group-specific exclusions; independent review and historical priority pending. No verified-original count change.

## Generalization

The quotient trace-residue proof only uses the fact that, for every character xi of J of order h, complex conjugation lies in the q-adic decomposition group of Q(zeta_(qh)). It is sufficient that q^j = -1 modulo every such h. Since h divides exp(J), the theorem's condition q^j = -1 (mod |J|) can be weakened to

- G has a quotient C_q x J with |J|=d and gcd(q,d)=1;
- m=exp(J);
- q^j = -1 (mod m) for some j>=0.

All subsequent steps of the proof are unchanged. This variant can apply when m is strictly smaller than d. The existing theorem is the special case exp(J)=d (or the stronger sufficient condition modulo d).

## New application: (4576,550,66)

The pinned GSI-R-0024 abelian_open.csv at commit d7001c09e4338dbc0a6bdd17ab924379681339c3 contains five undecided abelian group rows for (v,k,lambda)=(4576,550,66). Two are covered by the exponent-modulus variant:

- C2 x C2 x C2 x C572 (table label 2x2x2x572);
- C2 x C4 x C572 (table label 2x4x572).

In both cases v=2^5*11*13. Let q=Q=11, L=13, d=32, and let J be the full 2-Sylow subgroup of order 32. For both group types exp(J)=4, whereas |J|=32. Since 11 = -1 (mod 4), the exponent-modulus self-conjugacy hypothesis holds with j=1. The quotient C11 x J has order 352 and kernel C13.

The parameters give n=k-lambda=484=11^2*4, N=n/Q^2=4, M=floor(L/Q)=1, B=lambda(L-1)=792, Pmax=floor(B/[Q(Q-1)])=7, and Kmax=50. Since M=1, feasibility forces P=K. Hence 4<=K<=7 and K^2=4 (mod 11). The only roots modulo 11 are 2 and 9, so there is no feasible K. Both group rows are therefore excluded.

The other three undecided rows for v=4576 have 2-Sylow exponent 8 or 16; this particular q=11, d=32 instance does not cover them. No claim is made that all abelian groups of order 4576 are excluded.

## Reproducibility

- sims/verify_exponent_modulus_4576.py checks the group quotient exponents, parameter identities, and all scalar (P,K) constraints using exact integers.
- sims/ExponentModulus4576.lean kernel-checks the concrete scalar contradiction under Lean 4.36.0-rc2 with --trust=0.
- The two group labels and undecided statuses are grounded in the pinned GSI-R-0024 source table; the source's status label is not itself proof of historical openness.

**Conclusion:** a rigorous conditional extension of the trace-residue method and two additional group-specific candidate exclusions. Second independent review and per-group priority audit are required before promotion.

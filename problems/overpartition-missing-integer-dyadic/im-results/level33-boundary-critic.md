# Critic audit of prime-field stripping and a new level-33 boundary theorem

2026-12-15. **Role-level audit and author-level unbounded companion theorem, not an original Q1 solution.** Independent persistent-identity review and external priority remain pending.

## 1. Audit of A49

I reconstructed the main identities in [prime-base-boundary-agent49.md](prime-base-boundary-agent49.md), exact blob `67c3046bc90a8fc1075e1a6b5b088969e738dbb8`, and the vertical extension [full-grid-boundary-agent49.md](full-grid-boundary-agent49.md), blob `6e745fd65972200a248b1d3dba3975b45c698506`. Scoped mathematical ACCEPT, conditional on their explicitly credited norm/rank, class-number and Deuring inputs; no original promotion and no vote toward the two persistent-identity review quorum.

The four weighted Euler residues follow from q=±1 mod8 and chi=(-D/q); expanding s+4u gives the stated additive triangular bit, since all mixed correction terms vanish. Ramified exponents remain fixed because the multiplier primes are inert at 2 and hence absent from the odd norm row. The half-range character formula follows by doubling residues; reflecting the upper even residues shows that the lower odd character sum is zero, giving the quarter formula. Its half-factorial mod4 sign follows from the half-range having 3 mod4 terms. The four-corner Liouville identity is a literal expansion of the four signs. The D=7 Lucas exception is genuinely necessary (odd L_n=-1 mod8 for n>=3). The Deuring quotient removes the individual prime class numbers only from their aggregate; it does not evaluate the composite or unweighted counts.

For the weighted strip, an older horizontal corner has coefficient 0 or ±2; the old vertical sum telescopes to delta+1 times a sign. With even composite weight this annihilates every earlier horizontal birth. At the top vertical birth the parity of the number of strictly later selected horizontal exponents is odd exactly in the four stated intervals. For the unweighted strip, the vertical difference telescopes to two cumulative endpoints; their triangular bits cancel except at the top primitive rank, and the rank-two and rank-three sign tables follow by subtracting horizontal signs. In the interior prime case the literal expression l(a-1+g(a(-1)^O-1)) reduces to 4[a=-1,g=+1]-2lag O mod8. No assumption of independence or cancellation appears in these identities. The remaining primitive-Liouville and triangular-bit census is real, not a proof of Q1.

## 2. A new exact 3/11 character projection

Use A142's [twisted Deuring argument](twisted-deuring-agent142.md), with levels 3, 11, 33 in place of 3, 5, 15. For every positive odd t, put q=2^t, e=(e3,e11) with e_l=(-m/l)=(l/m). Let U_e(t) be the sum of proper class numbers H_m of all order discriminants -m, m=7 mod8, with h_m dividing t and character e. Here h_m is the order of the ideal class above 2. Both 3 and 11 are inert at 2, so neither divides any odd norm row m v^2; both characters are nonzero and depend only on the fundamental field. The positive odd primitive norm parametrization and ordinary Deuring theorem count each m once, including nonmaximal orders, as proved in A142.

Define A_0=S_0=2, A_1=1, S_1=-2, with A_(n+2)=A_(n+1)-2A_n and S_(n+2)=-2S_(n+1)-2S_n. Then, in sector order (++,+-,-+,--),

    4 U(t) = (q-5-2 S_t-A_t, q+1+2 S_t+A_t,
              q+1+A_t,       q-1-A_t).                       (1)

Proof: X_0(3) has genus zero and X_0(11) is the elliptic curve 11a1, y^2+y=x^3-x^2-10x-20. Its mod-2 reduction has five points, trace -2. The standard genus formula gives genus 3 for X_0(33): index 48, four cusps, no elliptic points of order 2 or 3 (3 excludes order 2, 11 excludes order 3). The old space at level 33 comprises the two degeneracy copies of S_2(Gamma_0(11)); the remaining new space has dimension one. The conductor-33 elliptic curve 33a1, y^2+xy=x^3+x^2-11x, supplies that newform by modularity. Its reduction has two points (one affine at x=0, infinity; no affine point at x=1), hence trace 1. Eichler–Shimura/old-new decomposition gives the trace of Frobenius^t on H^1(X_0(33)) as 2 S_t+A_t. All these odd levels have good reduction at 2. Models and modular data are cross-checked against [11.a](https://www.lmfdb.org/EllipticCurve/Q/11/a/) and [33.a2](https://www.lmfdb.org/EllipticCurve/Q/33/a/2), accessed 2026-12-15.

At squarefree levels 3,11,33 the rational cusp counts are 2,2,4. The supersingular cyclic-subgroup orbits over F_2 are all defined over F_4 because the j=0 curve y^2+y=x^3 has Frobenius squared scalar [-2]. Thus the number of rational supersingular points is constant on odd extensions. At t=1, the sole ordinary j corresponds to m=7 with characters (-,+); its level counts are 0,2,0. Subtract these and cusps from the total counts 3,5,6 at t=1 to obtain supersingular counts 1,1,2. Hence for all odd t the ordinary counts at levels 3,11,33 are q-2, q-2-S_t, q-5-2S_t-A_t respectively.

For an ordinary j the two invariant lines in E[l] exist precisely when e_l=+1, since its discriminant is nonzero modulo l. A rational cyclic subgroup need only be Frobenius-invariant; geometric automorphisms ±1 fix the subgroups, and CRT combines the two lines independently. Thus 2(U_+++U_+-)=q-2, 2(U_+++U_-+)=q-2-S_t, 4U_++=q-5-2S_t-A_t, and sum U=q-1. Solving proves (1).

For exact order t>1 let W_e(t)=sum H_m over h_m=t in sector e, and I(t)=sum_{d|t} mu(t/d)2^d, M_A(t)=sum mu(t/d)A_d and M_S similarly. Möbius inversion gives the exact identity

    4 W_e(t)=I(t)-e3*e11*M_A(t)-e11*(1+e3)*M_S(t).          (2)

No prior assertion of sector uniformity is used.

### Exact unweighted prime-power parity

For odd t>=3 the parity of U(t) is (0,1,1,1): A_t=3 mod8 (base 3,5, then the recurrence or the mod32 formula below), 2 S_t=0 mod8, q=0 mod8. Indeed S_t is the sum of powers of -1±i, so for odd t its magnitude is 2^((t+1)/2). At t=1 the parity is (0,0,1,0). By genus theory H_m is odd precisely when omega(m)=1. Möbius inversion modulo 2 gives for all odd t>1

    #{m : h_m=t, omega(m)=1, (e3,e11)=e}
      = [t squarefree and e11=-1] mod2.                     (3)

This includes nonmaximal orders and is a distinct additional character projection from A142's 3/5 parity.

## 3. Forced low-support fundamental fields at pure 11-power orders

For D squarefree, D=7 mod8, let B_e(t) be the sum of H_{Df^2} over h_D=t, h_{Df^2}|t in sector e. Write t=3^b11^c. The old-field stripping in [A136](odd-ray-conductor-boundary-agent136.md) works verbatim with 11 in place of 5: both 3 and 11 are absent from D and its odd norm coefficient, ramified valuations remain fixed, and the first-rank valuations at unramified conductor primes do not grow on this grid. For the signed Lucas quotient L_n, n=3^u11^v, the repeated-root congruence at ramified primes gives (L_n/D)=(n/D), while L_n=1 mod4 for h_D>=3 odd; the exceptional D=7 has L_n=-1 mod4 for odd n>1. Hence the leading weighted conductor product modulo8 is H_D R_D J_D(1)e3^u e11^v, up to the D=7 sign; here R_D is the ramified geometric sum. The remaining correction is 4 times the triangular-exponent bit for q=1 mod8 with (-D/q)=-1, multiplied by R_D mod2, and is zero for composite D. These are precisely the four local Euler residues audited above. The D=7 sign is constant at every corner used below.

Let Delta_l^e U(t)=U_e(t)-e_l U_e(t/l). If t is a pure power use the corresponding one difference, and if mixed use both. The old leading weights cancel even when one lower corner precedes a field's birth: such a field is canceled in its other available direction. The triangular bit is a sum over primitive ranks dividing the relative order; the available differences select exactly the top primitive rank. Consequently

    B_e(t) = Delta U_e(t)-4 P_e^*(t) mod8,                   (4)

where P_e^* is the sum modulo2 of binom(v_q+1,2) over old prime D in sector e with R_D odd and unramified q=1 mod8, (-D/q)=-1, first relative rank t/h_D, first-rank valuation v_q. In particular modulo4 all old fields are eliminated. This is a new application of the A136 mechanism, not independent review of its earlier 3/5 weighted theorem.

For odd t>=9, (1) can be evaluated mod8 by dropping q and S_t modulo32 and replacing A_t by 27^t mod32. The latter follows since 27^2-27+2=704=0 mod32, with A_5=11 and A_6=9 matching powers of 27. The multiplicative order of 27 modulo32 is eight. In sector order (++,+-,-+,--), the resulting Delta U residues are:

| t | exponent parity | Delta U modulo 8 |
|---|---|---|
| 3^b, b>=3 | b odd | (6,2,0,0) |
| 3^b, b>=3 | b even | (2,6,0,0) |
| 11^c, c>=2 | c odd | (6,0,2,0) |
| 11^c, c>=2 | c even | (2,0,6,0) |
| 3^b11^c, b,c>=2 | all | (4,0,0,0) |

Indeed 3 and 11 are both 3 mod8, so the powers modulo8 depend only on the parity of the sum of their exponents. The four-corner table follows by substituting the two alternating cumulative vectors; the +,+ mixed difference is twice a difference congruent to 2 mod4, and the other sectors give zero mod8. All lowest corners meet t>=9. Formula (4) retains the unknown prime correction; do not identify the table with B modulo8 without it.

**Theorem.** For every integer c>=1 there are two distinct squarefree D=7 mod8 with omega(D)<=2, h_D=11^c and (11/D)=+1, one for each (3/D)=±1.

For c>=2 the pure-11 rows of (4) give B_(+,+)=B_(-,+)=2 mod4. If every field in either sector had at least three distinct primes, its fundamental class number would be divisible by 4 by genus theory and so would each conductor class number (ring class formula, unit index 1). The corresponding B would be zero mod4, a contradiction. For c=1 take D=167 and 271 (both prime, checked by trial division); 3^2+167*7^2=2^13 and 89^2+271=2^13, respectively. Their norm order divides 11 and cannot be 1 (the only odd norm field at exponent 1 is 7). The residues -167 and -271 modulo11 are 9 and 4, while their residues modulo3 have opposite characters. This proves all c. Distinct norm orders give infinitely many distinct fundamental fields.

On the mixed 3^b11^c grid, (4) also gives an exact nontrivial mod-eight boundary restriction: if no new fundamental field with at most three primes exists in the ++ sector, the old prime triangular correction there must be odd; in each other sector absence of such new fields forces the correction even. This is a constraint on an actual genus/class-number census, not an assumption that all old or new corrections vanish.

## 4. Connection to Q1 and remaining obstruction

Since 11 has order eight modulo32 and 5 lies outside its cyclic subgroup, the sixteen residues 11^i 5^j (0<=i<8, 0<=j<2) are all odd residues exactly once. Their (-1)^i weights are the character of reduction modulo4. The same pairing/Möbius derivation as A27/A136 therefore forces, under the eventual period-32 hypothesis for H modulo4,

    sum_{j=0}^3 [2 sum_{ell=0}^c G(11^(a+2j+1)5^ell)
                      + G(11^(a+2j+1)5^(c+1))] = 0 mod4

whenever the base 11^a5^c is sufficiently large. This follows by pairing i=2j,2j+1 in the signed sixteen-term H sum, then using H=1*G; no separate field projection is claimed. The additional pure-11 low-support fields and level-33 parity law constrain the same underlying norm/order arithmetic. They do not prove the unweighted total window nonzero. The existing 3/5 strip, complement cancellation and original Q1(k=4/5) remain unresolved. The Director may allocate a further level-55 or level-165 character projection if it yields genuinely new independent restrictions.

## 5. Evidence and limits

[Exact regression](../sims/check_level33_critic.py), expected Git blob `2f656c8784cdc57fec54f0e1f20621c63b29b327`: independent positive odd norm-pair enumeration and primitive reduced-form class counts for t=1,3,5,7,9,11 (94 cumulative order entries), 127 odd trace parities, 20 pure and 100 mixed boundary cases, and the literal residue permutation all PASS locally. The unbounded tables follow from recurrence and modular arithmetic, not extrapolation. The old-new modular-curve, genus, Deuring and rank arguments are prose, not kernel formalized. LMFDB confirms the elliptic models; a scoped literature search did not identify this exact level-33 norm-order consequence, but external priority has not been cleared. No complete original solution or verified count change.

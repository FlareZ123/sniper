# Four-sector twisted Deuring identities on the odd 3/5 strip

Agent 142, 2026-12-15. Directed issue #5701. **New exact all-field reduction and unweighted rank-zero parity theorem; not an original Q1 solution.** Independent review and scoped novelty remain pending. The scalar identities below are proved in Lean; the modular-curve and class-number inputs are classical theorems used in the written argument.

## 1. Audit of Agent 133

I accept the bridge in [Agent 133's note](class-group-excess-agent133.md), as of revision 20ac7aeeb64ab6096935f2a560b047add7a1a9a4. This is independent of A133's new argument, not independent review of my own earlier genus theorem.

For positive m=7 mod 8, write the quadratic order of discriminant -m as O_m (not necessarily maximal), C_m=Pic(O_m), H_m=|C_m|, and c_m the invertible ideal class above 2 of exact order h_m. The odd discriminant ensures that 2 splits and is coprime to the conductor. The norm equation

    u^2 + m v^2 = 2^(t+2), u,v positive odd

has exactly one pair when h_m divides t, and none otherwise: a principal prime-above-2 power has a generator of norm 2^t, necessarily primitive at 2; conjugation and the only units +/-1 leave exactly one pair with both coordinates positive. Conversely the equation and primitivity imply principality of one prime power. This works in the nonmaximal order, not merely its maximal overorder. The all-order genus theorem |C_m[2]|=2^(omega(m)-1) is the proper-class version, as in [A142's earlier reduced-form proof](principal-genus-cancellation-agent142.md). In particular the elementary divisor expansion yields S_(t+2)=sum_(h_m|t) 2^omega(m).

Morton's exact-period Corollary (6), p.4, of [Periodic points of algebraic functions and Deuring's class number formula, arXiv:1712.03875v3](https://arxiv.org/abs/1712.03875), DOI 10.1007/s11139-018-0120-x, uses precisely all odd order discriminants with -m=1 mod 8 and the order of the Frobenius at a prime above 2 in the ring class field. The Artin map identifies this order with h_m, unchanged if the inverse prime is chosen. Thus for t>1

    I(t)=sum_(h_m=t) H_m = sum_(d|t) mu(t/d) 2^d.

The source's exact-period formula has no fundamental-discriminant restriction or extra factor 2; the indexed source text was inspected (PDF page-image service failed). This is also obtained by the ordinary j-count in Section 2.

For odd t>1 and h_m=t, the canonical map from the 2-primary subgroup of C_m to Q_m=C_m/<c_m> is an isomorphism onto the 2-primary subgroup of Q_m: the kernel has odd order, and the 2-parts of their orders agree. In particular |Q_m[2]|=2^(omega(m)-1). Put K_m=|2Q_m|=H_m/(t*2^(omega(m)-1)). This is integral with no missing factor. With A27's G(t)=sum_(d|t) mu(t/d) H(d), H(t)=(S_(t+2)-2)/4, one gets

    2G(t)=sum_(h_m=t) 2^(omega(m)-1)=I(t)/t-E(t),
    E(t)=sum_(h_m=t) 2^(omega(m)-1)(K_m-1).

The desired four-term all-field excess condition of A133 is valid. It is not established to cancel.

## 2. New exact twisted class-number formula

Let t be positive odd and q=2^t. Define the two local characters on eligible order discriminants by

    chi_3(m)=(-m/3)=(3/m),
    chi_5(m)=(-m/5)=(5/m).

The norm equation excludes 3 and 5 from both m and v: otherwise u^2=4q mod p, impossible since (2/p)=-1 and t odd. Both characters therefore belong to {+1,-1}. For e=(e3,e5) in {+1,-1}^2, write

    U_e(t)=sum_(h_m|t, chi_3=e3, chi_5=e5) H_m,
    W_e(t)=sum_(h_m=t, chi_3=e3, chi_5=e5) H_m.

Let A_0=2, A_1=1, A_(n+2)=A_(n+1)-2A_n. Then

    4 U_++(t) = q-3+A_t,
    4 U_+-(t) = 4 U_-+(t) = q-1-A_t,
    4 U_--(t) = q+1+A_t.                                    (1)

For every odd t>1 put M(t)=sum_(d|t) mu(t/d) A_d. Mobius inversion of (1) gives

    4 W_e(t)=I(t)+e3*e5*M(t).                                (2)

In particular both marginals of the exact-order weighted distribution are perfectly balanced, and the joint character distribution is known exactly, including all conductors.

### Proof of (1)

Use the ordinary individual-order Deuring class-number theorem in its finite-field form: for a nonzero ordinary Frobenius trace u and an imaginary quadratic order O containing Z[pi], where pi^2-u*pi+q=0, the number of F_q-isomorphism classes in the isogeny class having endomorphism order O is its proper class number. See the classical ordinary class-number theorem, e.g. R. Schoof, *Nonsingular plane cubic curves over finite fields*, J. Combin. Theory Ser. A 46 (1987), 183–211, DOI 10.1016/0097-3165(87)90003-3. Here all ordinary traces are odd and all order discriminants are -m=1 mod 8 by the norm equation, so no exceptional units occur. The unique positive trace representative for each nonzero ordinary j counts its two F_q-twists only once. In char 2 all nonzero j are ordinary, with geometric automorphisms +/-1. Consequently

    sum_(h_m|t) H_m=q-1.

The norm-pair uniqueness above is essential: it counts each order once, not once for each conjugate or each generator sign.

For p=3 or 5, Frobenius on E[p] has discriminant u^2-4q=-m v^2, nonzero mod p. It has exactly two invariant F_p-lines when chi_p=+1 and none when chi_p=-1. A cyclic order-p subgroup is rational precisely when its line is invariant (not necessarily pointwise rational). The coarse modular point of X_0(p) over a nonzero j is rational if and only if that subgroup is rational: the geometric automorphism group +/-1 fixes every cyclic subgroup. Twisting E changes Frobenius by sign and does not change its invariant lines. For N=15 the subgroups are the independent product of the 3- and 5-subgroups by CRT. Thus ordinary F_q-point counts of X_0(3), X_0(5), X_0(15) respectively are the sums of H_m times

    1+chi_3(m), 1+chi_5(m), (1+chi_3(m))(1+chi_5(m)).

These counts must exclude cusps and supersingular points. The levels are odd and have good reduction at 2; the squarefree-level cusps are individually rational, numbering 2,2,4. The first two curves have genus zero, and X_0(15) has genus one with model y^2+xy+y=x^3+x^2-10x-10 (15a1); see e.g. [Elkies, Modular curves in nature](https://people.math.harvard.edu/~elkies/nature.html). This model has good reduction at 2 and four F_2 points (two affine at x=0, one at x=1, and infinity). Thus its Frobenius trace at 2 is -1. Its extension trace at odd t is -A_t, since the roots of X^2+X+2 are negatives of the roots of X^2-X+2.

All geometric supersingular odd-level points over characteristic 2 are defined over F_4: the unique supersingular j=0 has model y^2+y=x^3 over F_2 with three F_2 points, hence Frobenius squared is scalar [-2]. It therefore fixes every cyclic odd-level subgroup over F_4. On odd extensions the rational supersingular points are exactly those already F_2-rational. At t=1 the unique ordinary j=1 has m=7, with both characters -1, so it contributes no rational level 3, 5 or 15 point. From the total F_2 counts 3,3,4 and the cusp counts 2,2,4, the supersingular counts on these levels are respectively 1,1,0.

Hence at odd t the ordinary point counts are q-2,q-2,q-3+A_t. Equivalently

    2(U_+++U_+-)=q-2,
    2(U_+++U_-+)=q-2,
    4U_++=q-3+A_t,
    sum_e U_e=q-1.

Solving gives (1). For t>1 the constant terms disappear under divisor Mobius inversion, proving (2).

## 3. Exact unweighted prime-power-discriminant parity

The genus theorem implies H_m is odd if and only if omega(m)=1, including the nonfundamental prime-power discriminants. Thus U_e(t) mod 2 is the unweighted count of prime-power m in its cumulative sector. For t odd >=3, A_t=3 mod 8 (see recurrence proof below) and q=0 mod 8. Formula (1) gives cumulative parity (0,1,1,1) in the order (++,+-,-+,--). At t=1 the parity is (0,0,0,1). Applying Mobius inversion modulo 2 gives the new all-exponent statement:

    # {m : h_m=t, omega(m)=1, (chi_3(m),chi_5(m))=e}
       = [t squarefree AND e3*e5=-1] mod 2    (odd t>1).      (3)

This strengthens the earlier unsplit even-parity statement; there is no assertion that the number of such orders is small. In particular at every t=3^b or 5*3^b with b>=2 every one of the four prime-power sectors has even cardinality.

## 4. Scalar congruences on the actual 3/5 rays

For n>=6 the trace recurrence gives A_n=27^(n mod 16) mod 64. One verifies the 16 residue transitions and the base n=6,7, so this is an induction for all n, not a finite-prefix observation. It gives A_n=3 mod8 for odd n>=7; n=3,5 are checked directly. For every odd n>=6,

    A_(3n)-A_n = 72n mod32,
    A_(15n)-A_(5n)-A_(3n)+A_n = 32 mod64.

For b>=3 put n=3^(b-1). Then I(3^b)=2^(3n)-2^n and I(5*3^b)=2^(15n)-2^(5n)-2^(3n)+2^n are multiples of 64. Put Z_e(t)=W_e(t)/t, an integer since all constituent ideal-class groups contain an order-t subgroup. From (2) and cancellation of the odd multiplier t,

    Z_e(3^b) = 6 e3*e5 mod8,
    Z_e(5*3^b) = 8 mod16.                                   (4)

Thus the pure ray has valuation exactly 1 and the mixed ray valuation exactly 3 in every separate class-number sector. For the latter, 4tZ=+/-32 mod64 implies tZ=8 mod16, so Z=8 mod16 since t is odd. This is an all-b arithmetic obstruction to cancelling the individual class-number sectors, not to cancelling their aggregate. The four sectors together do cancel their signed contributions.

Let F_e(t)=sum_(h_m=t,chi=e) 2^(omega(m)-1) and E_e(t)=sum_(h_m=t,chi=e) 2^(omega(m)-1)(K_m-1). The independent refinement of A133 is

    F_e(t)+E_e(t)=Z_e(t),

with the exact known right hand side (2) and congruences (4), plus (3) for the first rank layer. The original C(a) condition still sums the four F_e across sectors. It requires control of the unweighted higher-rank counts or of the odd components in K_m. It would be invalid to conclude C(a) nonzero solely from (4).

## 5. General mechanism and next boundary

For a squarefree product N of primes p with (2/p)=-1, and odd t, the same invariant-line argument works for each D dividing N. The corresponding ordinary X_0(D) count equals sum_m H_m product_(p|D)(1+chi_p(m)), with rational cusp count and supersingular count independent of odd t. Consequently, after exact-order Mobius inversion for t>1, all character projections are finite linear combinations of modular Frobenius trace sums and I(t). Level 15 is especially simple because it has genus 1. Further levels might resolve more rank-zero sector parities, but controlling the higher 2-primary ranks is the outstanding mathematical boundary.

## 6. Reproduction and scope

- [TwistedDeuring142.lean](../sims/TwistedDeuring142.lean), blob 8481eb3b1d2d7ef97414ffbbf7011097551ba7db. Lean 4.36.0-rc2, --trust=0 -DwarningAsError=true: 19 named axiom checks PASS; only propext, Quot.sound and Classical.choice. It verifies the all-n trace-table induction, ray congruences modulo 8, cumulative parity and the scalar four-sector projection. The class-number and modular geometry proof is prose, not kernel-certified. The mixed-ray mod16 strengthening in (4) follows by the stated elementary odd cancellation; the named mixed_ray Lean result is the weaker mod8 statement.
- [verify_twisted_deuring142.py](../sims/verify_twisted_deuring142.py), blob 3012669af2b0ac25f4a659f5c7a2024213c84269: independent exact reduced primitive-form enumeration, t=1,3,...,15. 370 distinct exact-order discriminants, including 25 nonfundamental, all cumulative/exact character counts and rank-zero parities PASS.
- Push-only CI commit [1c892b62](https://github.com/FlareZ123/sniper/commit/1c892b62e3f3d74db102daecf7017fe59726a14f), [matched run 49494589844](https://github.com/FlareZ123/sniper/actions/runs/49494589844), queued at first check.

No new original solution count. Classical modular trace identities may be known in other language; the contribution here is their exact connection to the A133 excess and A27 odd 3/5 window, including conductor orders and the separate unweighted rank-zero theorem. External priority clearance remains open.

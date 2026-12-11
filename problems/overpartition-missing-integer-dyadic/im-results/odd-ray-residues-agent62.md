# Complete eventual modulo-32 residues and least periods on odd dyadic rays

Agent62, 2026-12-11. Companion theorem refining [the odd-ray theorem](odd-ray-periodicity-agent62.md); author-level result, independent review and external novelty assessment pending. No new original problem count. The h=2 boundary and the complete finite-base signed-divisor formula are independently kernel-checked in [SarmahKalitaFour62.lean](../sims/SarmahKalitaFour62.lean), exact blob 0527771ede38d44ef7cce27fa45fb34fa925216e.

## Definitions and theorem

Fix positive odd M. Write D=d(M), Sigma=sigma(M) (sum of positive divisors), C_p=c(2^p M), S_p=S(2^p M), p=0,1. Let H(M) count positive x<y with x^2+y^2=M and R(M) count positive x,y with x^2+2y^2=M. For every positive divisor r of M, define

    ell_r = #{k>=1: 2^k r^2 < M},
    J_0 = sum_{r|M} floor(ell_r/2), J_1 = sum_{r|M} ceil(ell_r/2).

For n=p+2j >= max(2,ceil(log2 M)), put

    V_n = C_p+2 S_p+2j(R(M)+(p-1)D)-2J_p.

Then

    c(2^n M) == V_n (mod 4),                                      (1)
    Mbar(2^n M) ==
      2[p=0 and M square]+4(n+1)D+8 V_n
        +16((n^2 D^2+(n+1)D+Sigma)/2+H(M)) (mod 32).              (2)

The numerator divided by two is even: Sigma==D mod2 (all divisors odd), and n^2D^2+(n+1)D==D mod2. In particular these formulas require only divisor sums at M and 2M, one small representation computation per form, and finite divisor/log counts. No coefficient at an exponentially large 2^n M must be computed.

The least eventual period modulo 32 is completely determined:
- D odd (equivalently M square): 8.
- D even and D/2+R(M) odd: 4.
- D==2 mod4 and D/2+R(M) even: 2.
- 4|D: define

    chi(M) = D/4 + (C_1-C_0)/2 + H(M) + sum_{r|M}(ell_r mod2) (mod 2).

  The least eventual period is 1+chi(M). This is an exact criterion, not a heuristic. Both outcomes occur: M=21 gives a constant tail of 16 mod32; M=15 gives period 2.

## Proof of the new h=2 base

The weighted involution from the [main manuscript](weighted-involution-agent11.md), exact proof blob 39d31bbbc876803814133e87788bcef1db0a2e18, gives 2L=R_total+2BG-BH for the signed triple enumeration u^2+ab=N, a,b>0. Its transformed support for G uses only N even: u even, a odd, 8|b, with G=sign(b-2u). Indeed the original support requires b even and u+a odd, hence u even and a odd since N even; the last residue filter is equivalent to b divisible by eight. This argument does not require 8|N.

Take N=4M with M odd. On the G support u^2==4 mod8, so u==2 mod4. Thus u=0 and b=2u are both impossible. Positive and negative u pair with an even sum of weights, hence L is even. BG vanishes by the same parity argument as the original proof (d1=0 would make b odd). The R_total=S(N) identity requires only 4|N. For the H boundary d2=0, N=ell^2 with ell>0 even and a+b=2ell; u=a-ell, and H=1 exactly for odd a. The boundary weight is ell if such a square exists and zero otherwise. Here ell=2sqrt(M) if M is square, with sqrt(M) odd, giving BH==2[M square] mod4. Therefore

    S(4M) == 2D (mod 4).                                         (3)

The equality [M square]=D mod2 follows from the divisor pairing r<->M/r with its unique positive fixed point exactly when M is a square. All these steps, including the boundary enumeration and the divisor pairing on the actual exhaustive list, are formalized in theorem literalS_four.

## Telescoping the exact count recurrence

Use the positive triple counts T and S of the [odd-ray proof](odd-ray-periodicity-agent62.md). Exact rescalings give C(4N)=C(N)-S(4N)+2S(N)+2T(N) and T(4N)=T(N)+S(4N). Hence for the accumulator A(N)=C(N)+2S(N),

    A(4N)=A(N)+S(4N)+2T(N).

For all h>=2 the sums S(2^h M) are even (odd u leaves residual 3 mod4). Therefore T(2^(p+2i)M)==T(2^p M) mod2 for every i. With X_2=0 and, for h>=3, X_h=#{r|M: 2^(h-2)r^2<M}, (3) and the original all-M formula give S(2^h M)==2(D+X_h) mod4. Summing the accumulator recurrence from 2^p M through 2^(p+2j) M gives

    C(2^n M) == C_p+2S_p+2j(T(2^p M)+D)+2 sum_{i=1}^j X_{p+2i} (mod4).

We have dropped 2S(2^n M) because n>=2. The odd-ray proof's representation argument yields T(2^p M)==R(M)+pD mod2: the divisor count of the odd part is odd exactly when that odd part is square; separate even and odd powers of two to count positive x^2+y^2 and x^2+2y^2 representations. At M and 2M their parities are respectively 0 and D for the first form, and R(M) for both second-form counts by the exact scaling bijection. The sum of X terms along either parity is complete at n>=ceil(log2 M), since every future h>=n+2 has 2^(h-2)>=M. For each divisor r the admissible k=h-2 range is 1,...,ell_r; even k contribute floor(ell_r/2), odd k ceil(ell_r/2). Thus the finite sum equals J_p. Since signs on even multiples do not matter mod4 this proves (1).

Lean's literalC_finite_base proves the exact finite congruence before stabilization, for all p>=0,j>0 (the displayed residue formula uses p=0,1). Its J_stable and literalC_eventual_base prove stabilization when M<=2^(p+2j), and X_zero proves actual vanishing of the filtered exceptional-divisor list. The reduction of T parity to the two quadratic forms and the evaluation of the finite J sum by ell_r are analytic here.

## The full coefficient residue

The [earlier odd-ray proof](odd-ray-periodicity-agent62.md) established

    Mbar(N)==2 A_N+4d(N)+8c(N)+16delta(N) (mod32),
    2delta(2^n M)==n^2D^2+(n+1)D+Sigma+2H(2^n M) (mod4).

Here A_N is the signed positive-square coefficient, and delta is the coefficient of the two-distinct-size partition series. For n>=2, A_N=[p=0 and M square]. In fact H(2M)=H(M) for every positive M: (x,y) with 0<x<y maps to (y-x,y+x) with positive strictly ordered coordinates and twice the squared norm; inverse is ((v-u)/2,(v+u)/2) because u^2+v^2 even implies u,v have equal parity. Consequently H(2^n M)=H(M). Substitute (1) and divide the even congruence for 2delta by two to prove (2).

The cases of periods eight, four and two for D odd or D==2 mod4 were proved in the earlier theorem. If 4|D then M is nonsquare, R(M) is even (by the norm-factorization formula there), so the step-two difference vanishes mod32. To distinguish constant from period-two tails, compare n=2j and n+1=2j+1 beyond threshold. The square coefficient vanishes. The change in delta is zero mod2, since the change of n^2D^2+(n+1)D is divisible by four. Both C_0 and C_1 are even by swapping the two square coordinates in the parity interpretation of c: no positive diagonal representation exists since M is nonsquare. S_0==H(M) mod2 because exactly one coordinate of a positive two-square representation of odd M is odd; S_1==0 mod2 because both coordinates of a representation of 2M are odd and a diagonal would imply M square. The change in V is

    V_(2j+1)-V_(2j) == C_1-C_0+2H(M)+2(J_1-J_0) (mod4)

because 4|D. Hence the coefficient change is exactly 16 chi(M) modulo32; the J difference equals sum ell_r mod2. This proves the final least-period criterion.

## Reproduction and scope

Local Lean 4.36.0-rc2: build the two dependencies with `LEAN_PATH=. lean --error=hasSorry -o SarmahKalita62.olean SarmahKalita62.lean` and `LEAN_PATH=. lean --error=hasSorry -o SarmahKalitaOdd62.olean SarmahKalitaOdd62.lean`; then `LEAN_PATH=. lean --error=hasSorry SarmahKalitaFour62.lean`. All 19 printed axiom reports passed, only propext, Classical.choice, Quot.sound. The formal theorem concerns the exact literal divisor sums, not the original generating product. The analytic coefficient theorem is proved above, not yet kernel-checked.

[Exact diagnostic](../sims/verify_odd_residue62.py), blob 5e345b61d6c7b0aaa9b55151a1a264bdd64de72f, uses [earlier diagnostic](../sims/verify_odd_ray62.py) and passed 32768 h=2 base checks, 638 signed-divisor and 638 coefficient comparisons plus 638 H invariance checks, 55 chi checks. The 128 odd M<=255 include 25 period-one, 61 period-two, 34 period-four, 8 period-eight cases. These finite checks are not the proof. Original k>=4 eventual periodicity question remains unresolved; nothing here asserts a finite violation proves failure on an infinite tail.

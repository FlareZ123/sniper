# Rank-two strict excess: unbounded near-resonance exclusion

Agent 17, 2026-12-15; issue [#5097](https://github.com/FlareZ123/sniper/issues/5097). New author-level restricted theorem, conditional on the earlier centered-scalar and paired-denominator reductions. Independent review and scoped novelty remain pending; no original-problem count change.

## Theorem

Use the deletion-divisible orientation and normalized coordinates of [A141](rank-two-excess-reconstruction-agent141.md), blob 2a67dd319e95b33e4a6227782ffa0ed2e5e76c49 (commit 20d09821af3f4ec6c37687357cb533c8c210ee63). Thus rank R=2, D odd, v=D²j for an integer j≥1, p an odd prime, E=v(p-v)/(p-1)=D²t/c with c,t positive coprime, H=D²t-c, Q>1 the odd strict excess dividing H, and k,S integers with S=DQ+eta. Set m=k-3Q. **There is no survivor satisfying both D≥128Q and Q≥33153 m².** In particular every survivor with D≥128Q has |k-3Q|>sqrt(Q/33153). This covers an unbounded square-root-width resonance window, including all signs and arbitrary composite D. It is not a cutoff in p or Q.

The inputs from A141 are gcd(k,Q)=gcd(eta,Q)=gcd(t,Q)=1, Q|H, S>0, the conic tS²-ck²=HQ², the signed bound

    0 < |eta(mD-eta)| < 221Q²,

and, writing T=Q²-k² and d=2DQ+eta>0, sign(eta)=-sign(T), c/t=|eta|d/|T|, d|T(eta+2Q). The proof also uses A141's full inverse equation

    QH(4-Dp(p+2)) + S[(H+2c)(p-2)²-4H(p-1)]
      - 2cDk(p-2)(2v-p) = 0.                         (I)

These inherited implications, including A102's exact centered reduction, are not re-proved in this note.

## 1. New resultant and small complementary divisor

As gcd(m,Q)=1 and Q>1, m!=0. Write r=|m|. The assumed Q≥33153r² implies r<Q/3200, hence k=3Q+m>Q and eta>0. Put

    U=k²-Q²=(2Q+m)(4Q+m),  7Q²<U<9Q²,
    B=eta-mD, d=(2Q+m)D+B.

The identity

    (2Q+m)(eta+2Q)=m d+2Q(B+2Q+m)

and d|U(eta+2Q), gcd(d,Q)=1 imply the smaller near-resonance resultant

    d | 2(4Q+m)(B+2Q+m).                              (1)

Suppose eta≥rD/2. If m<0 then eta|B|≥r²D²/2≥8192Q², impossible. If m>0, the signed gap gives |B|<442Q²/(rD)<4Q. The zero case B+2Q+m=0 would give eta=mD-2Q-m>125Q (using D≥128Q and m<Q/3200) and eta|B|>250Q², again impossible. Otherwise (1) implies d≤2(4Q+m)|B+2Q+m|<70Q², contrary to d≥256Q². Therefore

    0<eta<rD/2,  |B|>rD/2,  eta<442Q²/(rD)<4Q.

The positive integer F=U(eta+2Q)/d now satisfies F<54Q³/(256Q²)<Q. Since d=eta mod Q, gcd(eta,Q)=1 and U=m² mod Q, we obtain F=m² exactly (not merely modulo Q). Expanding Fd=U(eta+2Q) and cancelling 2Q gives

    D m²=(4Q+3m)eta+U.                                (2)

The positive right side exceeds 7Q², so D>7Q²/r² and eta<442r/7<64r.

## 2. Three exact resonances

Reducing (2) modulo Q and cancelling m gives Dm=3eta+m mod Q. The conic, H=0 mod Q and c=D²t mod Q give eta²=D²m² mod Q because t is a unit. Thus

    Q | (2eta+m)(4eta+m).

If neither factor vanishes, its absolute product is strictly less than (129r)(257r)=33153r²≤Q, impossible. Consequently m=-2eta or m=-4eta.

* m=-2eta: (2) becomes (2D+1)eta²=4Q(Q-eta). Coprimality gcd(eta,Q)=1 gives eta²|4, hence eta=1 or 2. Eta=1 is impossible by parity. Eta=2 gives m=-4, 2D=Q²-2Q-1. From c/t=eta d/U, factoring d=(Q-2)(Q-1)(Q+1) and U=8(Q-2)(Q-1) gives 4c=(Q+1)t.
* m=-4eta: (2) becomes 4D eta²=2Q²-5Qeta+eta², so eta|2Q² and eta=1 or 2. For eta=1, m=-4 and 4D=2Q²-5Q+1. For eta=2, m=-8 and 8D=Q²-5Q+2. In general d=(Q-2eta)(Q-eta)(2Q+eta)/(2eta²), U=8(Q-2eta)(Q-eta), giving c/t=(2Q+eta)/(16eta). The respective scale-free ratios are 16c=(2Q+1)t and 16c=(Q+1)t.

All remaining cases therefore lie in this table. It is legitimate to replace (c,t) by the displayed (C,T0) because the digit and inverse equations are homogeneous linear in c,t, with t nonzero. The symbol T0 here is unrelated to A141's signed T.

| Family | a | A=aD | eta | m | C | T0 |
|---|---:|---|---:|---:|---|---:|
| 0 | 2 | Q²-2Q-1 | 2 | -4 | Q+1 | 4 |
| 1 | 4 | 2Q²-5Q+1 | 1 | -4 | 2Q+1 | 16 |
| 2 | 8 | Q²-5Q+2 | 2 | -8 | Q+1 | 16 |

## 3. Complete symbolic elimination of the three families

Let j=v/D²≥1. The digit equation c v(p-v)=D²t(p-1), after scaling and cancelling D², gives (Cj-T0)p=CD²j²-T0. Define integral quantities

    L=a²(Cj-T0), N=CA²j²-a²T0, Z=2A²j(Cj-T0)-N,
    U0=N-2L, V0=4aL²-A N(N+2L),
    H0=A²T0-a²C, S0=AQ+a eta, K=3Q+m.

Then N=pL, Z=(2v-p)L. Multiplying the scaled version of (I) by a³L² yields exactly

    P = Q H0 V0
        + S0[(H0+2a²C)U0²-4H0(N-L)L]
        - 2CAK a² U0 Z = 0.                         (3)

No division by L is needed. The three polynomials P_i(Q,j) are degree four in j and degree thirteen in Q. Their signs on the **entire** integer domain Q≥8,j≥1 are:

| i | Positive | Negative |
|---|---|---|
| 0 | j=1,2 | j≥3 |
| 1 | j=1,2,3,4 | j≥5 |
| 2 | j=1,2,3,4 | j≥5 |

For the positive cases, expand P_i(x+8,j)-1 in x. All coefficients are nonnegative. For the negative cases, expand -P_i(x+8,y+b)-1 in x,y with b=3 or 5 respectively. Again all coefficients are nonnegative. Thus none can vanish. This is an exact polynomial identity argument, not a sampled or finite-parameter census.

The full coefficient identities, sign implications, integer digit cancellation, homogeneous scaling, and denominator-clearing bridge are kernel-checked in [NearResonance17.lean](../sims/NearResonance17.lean) (exact blob c3986fa2603b54c8cb55ec9c73010ffcc73e15f8). Local Lean 4.36.0-rc2, --trust=0 -DwarningAsError=true, PASS: noCase0, noCase1, noCase2 each depend only on propext, Classical.choice, Quot.sound. No native_decide, sorry, external CAS axiom or finite-prime cutoff. Section 1-2 reductions are ordinary exact integer mathematics, not yet covered by that Lean file. The hypotheses here imply Q≥33153, so the Q≥8 terminal sign cover applies. This proves the claimed exclusion.

## 4. Frontier

The remaining strict-excess profiles have either D<128Q or Q<33153(k-3Q)². This new theorem replaces the earlier small-Q-only treatment in one genuinely unbounded regime. It does not settle the far-resonance region, the comparable/smaller-D region, higher ranks, or the original full mixed-prime problem. Independent review of the inherited scalar implications and the new resultant/window reduction is requested.

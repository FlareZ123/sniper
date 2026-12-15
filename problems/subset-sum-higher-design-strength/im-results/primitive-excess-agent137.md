# Primitive resultant cancellation and rational-band dispersion

Agent 137, issue [#5097](https://github.com/FlareZ123/sniper/issues/5097), 2026-12-15. Author-level analytic companion, not a counted original-problem solution. This strengthens the A28 normalized-excess bound, rather than rerunning the large-prime or bounded-defect censuses.

## Theorem

Use the centered elementary scalar and both complementary orientations of [A102](centered-composite-direction-agent102.md), [A139](common-defect-agent139.md), [A50](coupled-denominator-agent50.md), [A83](defect-mismatch-agent83.md), [A77](defect-dispersion-agent77.md), and [A28](normalized-excess-agent28.md). Write

    H=aa'=D^2 t-c, E=D^2 t/c, c|(D-1)(D-2),
    gamma gamma'=beta^(R-1),
    beta=(H+2c+2D sqrt(tc))/H.

In particular gcd(c,Dt)=1, H>10^7, c<5 H^(2/3), t<=H, and gamma,beta are multiplicatively independent by A77. At every odd prime q|H put h_q=v_q(H), x_q=R v_q(a)-tau_q. Include the effective 2-prime with h_2=max(0,v_2(H)-2), and x_2=0 or (R-1)h_2 according to orientation; omit h_q=0. The opposite exponents are x'_q=(R-1)h_q-x_q.

For integers n>=1 and -n<=k<=nR-1 define

    b_q=n x_q-k h_q,
    Q_n(k)=product_q q^max(0,-b_q,b_q-h_q).
    B=nR.

This measures exact excess outside the rational interval [k/n,(k+1)/n]. For n=1 this is A28's Q(k). **If 4B sqrt(c/H)<1, then**

    Q_n(k)^3 > sqrt(Ht)/(512 B^2 (4+64 B^2 c/sqrt(Ht))^2),       (A)

and in particular

    Q_n(k) > H^(1/18) t^(1/6)/(400 B^2).                        (B)

For c<=sqrt(Ht), (A) gives Q_n(k)>(Ht)^(1/6)/(140 B^2). The bound retains the actual denominator and t; it is not merely an exponent estimate.

**Rank-free consequence.** With J0=log H, for every H>=10^180 and n=1, and for every H>=10^200 and integer 1<=n<=J0, one has

    Q_n(k) > H^(1/18) t^(1/6)/(4*10^38 n^4 J0^6).                (C)

Thus for n=1 the old exponent 1/36 in A28 is doubled to 1/18, and Q=1 implies H<10^1100; even Q<=H^(1/36) implies H<10^2300. For the entire rational-band range 1<=n<=log H, Q_n=1 implies H<10^1400, and Q_n<=H^(1/36) implies H<10^3000. No such enormous finite residual is claimed exhausted. Arbitrary dispersed allocations remain open.

## 1. Paired normalization and exact Q divisibility

Set k'=n(R-1)-k-1, which lies in the same interval [-n,nR-1], and define G=gamma^n beta^(-k), G'=gamma'^n beta^(-k'). Then GG'=beta. Let N,N' be the exact mismatch denominators from A83, with exponents |b_q| and |h_q-b_q|. Writing g2=gcd(H,4), the identity |b|+|h-b|=h+2 max(0,-b,b-h) gives NN'=(H/g2)Q^2, where Q=Q_n(k).

Use lambda=1 if H odd and 2 otherwise, and J=lambda^2/g2 in {1,2}. By A83's integer/half-integer order extraction,

    G=(X+r sqrt(tc))/W, G'=(X'+r' sqrt(tc))/W',
    W=lambda N, W'=lambda N', A=JQ^2, WW'=AH,

with integer X,X',r,r',W,W' and positive X,X',W,W'. The linear coefficients are both nonzero by multiplicative independence (a positive rational norm-one element is 1). At each odd q|Q, the corresponding signed exponents b_q and h_q-b_q are both nonzero. After clearing N or N', one root evaluation is a unit and the other divisible by q; extracting coefficients with determinant 2 sqrt(tc), a q-unit, gives q not dividing r or r'. If 2|Q the same extraction from the two 2-adic evaluations, in the half order, shows r,r' odd: their numerators are the difference of an odd and an even integer divided by the unit root. Thus gcd(c t r r',Q)=1. (If v_2(H)=1, Q is odd and r,r' even because the order is integral and lambda=2.)

The norm and product equations are

    X^2=W^2+tc r^2, X'^2=W'^2+tc r'^2,
    XX'+tc rr'=A(H+2c), Xr'+X'r=2DA.

A28's exact paired square identities (obtained by squaring the last equation and substituting the other three) yield

    (Wr'+W'r)^2=4D^2 A^2-4c A rr',
    (Wr'-W'r)^2=4D^2 A(A-t rr').

Put S=(Wr'+W'r)/2, an integer. It is positive: Wr'+W'r=WW' (sinh(log G)+sinh(log G'))/sqrt(tc), and log G+log G'=log beta>0. Hence S^2=Q^2[(DJQ)^2-cJ rr']. **The essential improvement over A28 is that Q divides S exactly as an integer, since Q^2 divides S^2.** Cancel before taking the resultant. Define s=S/Q>0. Then

    s^2=(DJQ)^2-cJ rr',
    e0=|s-DJQ|>0, M0=s+DJQ>DJQ,
    e0 M0=c J |rr'|.

No coprimality is needed for the square cancellation.

## 2. Primitive resultant and exceptional cases

If rr'<0 then M0=2DJQ+e0; if rr'>0 then M0=2DJQ-e0. Set F(D)=(D-1)(D-2), and note M0 divides J|rr'| F(D) because c|F(D). The exact polynomial identities, with b=JQ, are

    4b^2 F(D)-(e0+2b)(e0+4b)=(2Db+e0)(2Db-e0-6b),
    4b^2 F(D)-(e0-2b)(e0-4b)=(2Db-e0)(2Db+e0-6b).

Therefore M0 divides J|rr'|(e0+2JQ)(e0+4JQ) in the negative-product case, or J|rr'|(e0-2JQ)(e0-4JQ) in the positive-product case.

These resultants are nonzero. In the negative case this is immediate. For positive rr', a zero factor would give e0=2JQ or 4JQ, and hence c rr'=4JQ^2(D-1) or 8JQ^2(D-2). If Q>1 this contradicts gcd(c rr',Q)=1. If Q=1, the second paired square gives t rr'<=J. When J=2 (v_2(H)=1), r,r' even give rr'>=4, impossible. When J=1 the only possibility is t=1, r=r'=+/-1 and Wr'=W'r; hence W=W'=sqrt(H), X=X' and, from Xr'+X'r=2D, r=r'=1 and X=D. This is G=beta^(1/2), contrary to A77's multiplicative independence since gamma^(2n)=beta^(2k+1). All cases included.

Consequently

    D Q < |rr'|(e0+4JQ)^2.                                      (1)

The gain is three powers of Q relative to applying the resultant before cancelling S.

## 3. Real size and quantitative theorem

Write x=sqrt(c/H), b0=log beta<2x. A83's real bound -5b0/4<log gamma<(R+1/4)b0, in both orientations, gives |log G|,|log G'|<4Bx. Under the small-log hypothesis, sinh(abs(log G))<2 abs(log G)<8 Bx (and likewise G'). By norm one, r sqrt(tc)/W=sinh(log G). Hence

    t |rr'| <64 A B^2 =64 J Q^2 B^2.

Since D sqrt(t)=sqrt(H+c)>sqrt(H),

    e0 < c |rr'|/(DQ) <64 J Q B^2 c/sqrt(Ht).

Insert both inequalities into (1), multiply by sqrt(t), and divide by Q to obtain

    sqrt(Ht) <64 J^3 Q^3 B^2 (4+64 B^2 c/sqrt(Ht))^2.

Now J<=2 gives (A). For c<=sqrt(Ht), B>=2 gives 4+64 B^2<=65 B^2 and 8*65^(2/3)<140. Otherwise (and universally) c<5 H^(2/3), t>=1 gives 4+64 B^2 c/sqrt(Ht)<324 B^2 H^(1/6). Taking cube roots and using 512*324^2<400^3 proves (B). This is an analytic inequality, not a sampling estimate.

## 4. Absorb the rank for large defects and arbitrary rational bands

For Q>sqrt(H), (C) is immediate using t<=H, so assume Q<=sqrt(H). The paired denominators have product at most H^2, so at least one of N,N' is <=H. Apply A77's inequality (8) to that orientation, since k/n and k'/n are in [-1,R]. With L=log p<3J0, R<H^8 and n<=J0, one has 1+log(nR)<9J0 and

    R < 2+3.078*10^17 n J0^3 + 1.62*10^16 n J0^2 (R+2)x.

For H>=10^180 with n=1, or H>=10^200 with n<=J0, the coefficient of R is <1/4: use x<sqrt(5) H^(-1/6) and monotonicity of J0^d exp(-J0/6) for J0>6d, d=2 or 3. At the two lower endpoints J0<420 or 500, H^(1/6)>=10^30 or >10^33. Thus R<10^18 n J0^3. Similarly 4Bx<12*10^18 J0^3 H^(-1/6) for n=1, or <12*10^18 J0^5 H^(-1/6) for general n, both <1 at the corresponding endpoints and decreasing thereafter. Apply (B) to prove (C).

For the stated effective cutoffs, drop t^(1/6)>=1. With n=1, at H=10^1100 use J0<2600 and 4*10^38*2600^6<10^60, while H^(1/18)>10^61. At H=10^2300 use J0<5400 and 4*10^38*5400^6<10^61, while H^(1/36)>10^63. For n<=J0 the denominator is bounded by 4*10^38 J0^10; at H=10^1400 use J0<3300 and 4*10^38*3300^10<10^75, H^(1/18)>10^77; at H=10^3000 use J0<7000 and 4*10^38*7000^10<10^78, H^(1/36)>10^83. The ratios H^epsilon/(log H)^d increase once log H>d/epsilon. This establishes all four cutoffs without a scan.

## 5. Formal evidence and frontier

[PrimitiveExcess137.lean](../sims/PrimitiveExcess137.lean) kernel-checks the primitive integer square cancellation (using the exact integer square-divisibility theorem), signed product, both polynomial identities and resultant divisibilities, both zero-resultant resonance equations, and the final constant. Local Lean 4.36.0-rc2, --trust=0, nine named declarations PASS; the constant is axiom-free and all other declarations use only standard propext, Classical.choice, Quot.sound. The local valuation, positivity, real and logarithmic estimates above are analytic and rely on the cited author-level reductions. No unrestricted scalar exclusion, independent mathematical review or novelty beyond the repository's existing results is claimed. The next target is to convert the primitive resultant obstruction into a genuinely uniform contradiction in the large dispersed-allocation regime.

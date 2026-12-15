# Affine parity cancellation: stronger all-rank rational-band excess bounds

Agent 141, [#5097](https://github.com/FlareZ123/sniper/issues/5097), 2026-12-15. Author-level analytic result conditional on the cited scalar reductions, exact paired valuation and affine congruence, and A77's logarithmic-form bound. No complete original-problem solution or independent review is claimed.

## 1. Statements

Use the elementary-centered scalar and both complementary orientations from [A102](centered-composite-direction-agent102.md), [A139](common-defect-agent139.md), [A50](coupled-denominator-agent50.md), [A83](defect-mismatch-agent83.md), [A77](defect-dispersion-agent77.md), [A82](defect-parity-agent82.md), and [A137](primitive-excess-agent137.md). Thus D>=3 is odd, R>=2, H=D^2 t-c=aa'>10^7, E=D^2t/c, c|(D-1)(D-2), gcd(c,Dt)=1, gcd(H,ct)=1, t<=H, c<5H^(2/3). The positive norm-one elements gamma,gamma' satisfy gamma gamma'=beta^(R-1), where beta=(H+2c+2D sqrt(tc))/H, b0=log beta=2 asinh sqrt(c/H). Gamma and beta are multiplicatively independent by A77.

At each odd prime q|H put h_q=v_q(H), x_q=R v_q(a)-tau_q. Include the effective 2-prime with h_2=max(0,v_2(H)-2), x_2=0 or (R-1)h_2, omitting zero effective exponents. For n>=1 and -n<=j<=nR-1 define

    b_q=n x_q-j h_q,
    Q=Q_n(j)=product_q q^max(0,-b_q,b_q-h_q),
    B=nR, x=sqrt(c/H).

This is exactly A137's rational-band excess, not the entire mismatch denominator. Write c=c1 c2 uniquely with c1|D-1 and c2|D-2; c1,c2 are coprime, c2 odd.

**Exact parity theorem (no size or rank condition).** There are integers S>0, K!=0, eta=S-DQ!=0, T=Q^2-K^2!=0, d=S+DQ>0, satisfying

    t S^2-c K^2=H Q^2,
    t eta d=-c T,  t|T,  gcd(Q,S K)=gcd(Q,eta)=1.

If n is even, c1|eta and c2|eta; hence c|eta and **t d|T**.
If n is odd and R even, c1|eta+2Q and c2|eta; hence d|(T/t)(eta+2Q).
If n and R are odd, c1|eta and c2|eta+4Q; hence d|(T/t)(eta+4Q).
Both odd-parity resultants are nonzero. For n=1 there is also the global affine congruence

    c | S-(-1)^R (3D-4)Q.

**Growth theorem.** Whenever 4 B x<1, the following inequalities hold.

* Even n: Q > sqrt(Ht)/(16 B^2).
* Odd n: Q^2 > sqrt(Ht)/(16 B^2 (4+16 B^2 c/sqrt(Ht))). In particular Q>H^(1/6)t^(1/4)/(37 B^2); if c<=sqrt(Ht), Q>(Ht)^(1/4)/(17 B^2).
* n=1: Q>(Ht)^(1/6)/(10 R^(4/3)), by a different estimate using the global affine congruence.

These improve A137's general H^(1/18) bound. They are necessary conditions for all signed allocations, including two-sided saturation and all two-adic parts.

**Rank-free theorem.** Put J0=log H. For H>=10^200 and any integer 1<=n<=J0:

    even n: Q_n(j) > sqrt(Ht)/(2*10^37 n^4 J0^6),
    odd n:  Q_n(j) > H^(1/6)t^(1/4)/(4*10^37 n^4 J0^6).

For n=1, already at H>=10^180:

    Q_1(j) > (Ht)^(1/6)/(10^25 J0^4).

Consequently every integer-band Q_1(j)=1 forces H<10^216, and Q_1(j)<=H^(1/12) forces H<10^456, replacing A137's much larger integer-band effective bounds. For every even 1<=n<=log H, Q_n(j)<=H^(1/6) forces H<10^200; for odd n in that range, Q_n(j)<=H^(1/12) forces H<10^1000. These are effective absolute finiteness statements for broad allocation subfamilies, not completed scans of the resulting finite ranges.

## 2. Primitive integer coordinates, including the two-part

Put j'=n(R-1)-j-1 and G=gamma^n beta^(-j), G'=gamma'^n beta^(-j'). Both j,j' lie in [-n,nR-1] and GG'=beta. Let N,N' be A83's exact mismatch denominators, with exponents |b_q|, |h_q-b_q|. The exact local equality |b|+|h-b|=h+2 max(0,-b,b-h) gives NN'=H Q^2/g2, where g2=gcd(H,4).

Use lambda=1 if H odd and 2 otherwise, J=lambda^2/g2. Write

    G=(X+r sqrt(tc))/W, G'=(X'+r' sqrt(tc))/W',
    W=lambda N, W'=lambda N', WW'=J H Q^2.

A83's coefficient extraction gives integers X,X',r,r',W,W', both X and X' positive. Multiplicative independence gives r r'!=0. At an odd prime dividing Q both b_q and h_q-b_q are nonzero; after multiplying by N or N', one evaluated root is a unit and the other is divisible by q. Extracting the coefficients with determinant 2 sqrt(tc), a q-unit, gives q not dividing r or r'. If 2|Q the same extraction has one odd and one even evaluation, so in the half order the doubled radical coefficient is odd. This is A137's exact local proof: gcd(c t r r',Q)=1. If J=2 then v_2(H)=1, Q is odd, and r,r',W,W' are even.

The norm equations and product GG'=beta give

    X^2=W^2+tc r^2, X'^2=W'^2+tc r'^2,
    XX'+tc rr'=JQ^2(H+2c), Xr'+X'r=2DJQ^2.

The paired square identities (A137, Sec. 1) imply

    [(Wr'+W'r)/(2Q)]^2=D^2 J^2 Q^2-cJ rr',
    [(Wr'-W'r)/(2DQ)]^2=J^2 Q^2-tJ rr'.

A rational number whose square is an integer is an integer. When J=2, each displayed numerator is divisible by 4 and its denominator is twice an odd integer, so these two integers are even. Thus in every two-part define integers

    S=(Wr'+W'r)/(2JQ), K=(Wr'-W'r)/(2DJQ).

They satisfy S^2=D^2Q^2-c rr'/J and K^2=Q^2-t rr'/J. At any q|Q, J is a q-unit and c,t,r,r' are q-units, so S,K are q-units. Since rr'!=0, T and eta are nonzero. Subtraction gives the stated conic and t eta d=-cT. The latter implies t|T by gcd(c,t)=1.

In terms of rational coefficients G=M+Y sqrt(tc), GG'=beta gives Y'=[2D M-(H+2c)Y]/H. The definitions above reduce exactly to

    S=Q(DM-cY), K=Q(M-DtY).

Let L=log G-b0/2. The A82 difference-of-squares identity, or direct multiplication by 1/sqrt(beta), gives

    cosh L = sqrt(t/H) S/Q,
    sinh L = -sqrt(c/H) K/Q.

Thus S>0 and K!=0: K=0 would make gamma^(2n)=beta^(2j+1), impossible by A77. In particular if Q=1 then eta cannot be negative, since S<D would give K^2<1 in the conic. For Q>1 the unit condition gcd(Q,eta)=1 prevents eta being any integer multiple of Q. In both cases eta+2Q and eta+4Q cannot vanish. This handles the zero-resultant resonance without a size assumption.

## 3. Affine parity cancellation at c1 and c2

Write gamma=m0+y0 sqrt(tc). By A26's [affine denominator congruence](affine-denominator-congruence-agent26.md), as used explicitly in A77 Sec. 2,

    D m0+c y0 = y/w = (-1)^R (3D-4) mod c.

Here y/w is the normalized signed coordinate in the original orientation. These reductions are legitimate in the rational localization at primes dividing H: A83's coefficients have no other denominators, and gcd(c,H)=1. The constant coefficient of a product in this quadratic algebra is congruent modulo c to the product of constant coefficients, since the cross term contains tc. The constant coefficient of beta and its inverse is 1+2c/H, congruent to 1. Hence M=Re(G)=m0^n mod c for every integer j, positive or negative. Also S/Q=D M-cY, so S=Q D m0^n mod c.

At c1|D-1, D=1 and 3D-4=-1 modulo c1, yielding m0=(-1)^(R+1) mod c1. At c2|D-2, D=2 and 3D-4=2 modulo c2, yielding m0=(-1)^R mod c2, since c2 is odd. Thus

    c1 | eta+(1-(-1)^(n(R+1)))Q,
    c2 | eta+2(1-(-1)^(nR))Q.

The factors c1,c2 are coprime by gcd(D-1,D-2)=1, including their full prime-power multiplicities. This proves the claimed parity divisibilities. When n is even, c|eta and t eta d=-cT imply td|T by integer cancellation. When n is odd, put e0=2 for even R and 4 for odd R. We have c|eta(eta+e0 Q). Write T=tT0 and eta d=-cT0. Multiplying that divisibility by d and cancelling c gives d|T0(eta+e0 Q). The nonzero cases were checked in Sec. 2. No cancellation of a nonunit modulo c was used. This is the new step that removes an entire linear factor from the old primitive resultant for odd n, and all such factors for even n.

At n=1 the original affine congruence already gives the stronger global relation c|S-(-1)^R(3D-4)Q. It is not necessary to use the rank-two inverse polynomial, so the relation holds at both rank parities and for every integer band.

## 4. Quantitative growth

The exact real bound inherited from A83 is -5/4<theta=log(gamma)/b0<R+1/4. Since -n<=j<=nR-1,

    |L|=|n theta-j-1/2| b0
        < (B+5n/4-1/2) 2x < (13/4) B x < 13/16

under 4 B x<1 (n<=B/2). On this interval cosh L<3/2 and |sinh L|<(6/5)|L|. For example, the positive series for cosh(13/16) is bounded by 1+((13/16)^2/2)/(1-(13/16)^2/12)<3/2, and sinh(1)<1+(1/6)/(1-1/20)<6/5. Thus

    0<S<(3/2) D Q, |K|<4 B Q, |T|<16 B^2 Q^2.

If n is even, td<=|T| by Sec. 3, while d>DQ and H<D^2t. Hence sqrt(Ht)<Dt<|T|/Q<16B^2 Q, proving the strongest even-n bound.

If n is odd, the conic and the primitive resultant give

    |eta|=c|T|/(td)<16 B^2 Q c/sqrt(Ht),
    sqrt(Ht)<Dt<|T|(|eta|+4Q)/Q
               <16 B^2 Q^2 (4+16 B^2 c/sqrt(Ht)).

Use c<5H^(2/3), H>1, t>=1 to bound the parenthesis by 84 B^2 H^(1/6), and sqrt(1344)<37. If c<=sqrt(Ht), bound it instead by 17 B^2 since B>=2, and sqrt(272)<17. This proves both odd-n estimates.

Finally n=1: ell=S-(-1)^R(3D-4)Q is nonzero. For odd R it is positive; for even R, S<(3/2)DQ<(3D-4)Q since D>=3. Hence c<=|ell|<3d, and t|eta|<3|T|. Use the same primitive resultant with this better absolute eta bound to obtain

    sqrt(Ht)<Dt<3|T|^2/(t Q)+4|T|
              <768 R^4 Q^3/t +64 R^2 Q^2
              <=832 R^4 Q^3 <1000 R^4 Q^3.

This yields the integer-band estimate. The two displayed terms retain useful dependence on t and may be stronger than the simplified statement.

## 5. Rank absorption and explicit cutoffs

If Q>H then all claimed rank-free lower bounds are immediate (t<=H). Otherwise NN'=H Q^2/g2<=H^3, so at least one of N,N' is <=H^(3/2). Apply the exact A77 logarithmic-form inequality (8) to that orientation, since j/n,j'/n are in [-1,R]. With J0=log H, Lp=log p<3J0, R<H^8 and 1+log(nR)<9J0, it reads

    R < 2+6*10^14 Lp [log N+n(6Lp+(R+2)x)] (1+log(nR))
      < 2+3.159*10^17 n J0^3+1.62*10^16 n J0^2 (R+2)x.

The coefficient of R is <1/4 for H>=10^180 with n=1, and for H>=10^200 with n<=J0: use x<sqrt(5)H^(-1/6) and monotonicity of J0^a exp(-J0/6) for J0>6a, a=2,3. At the two lower endpoints J0<420 or 500, and H^(1/6)>=10^30 or >10^33. Thus R<10^18 n J0^3. Similarly

    4 B x <12*10^18 n^2 J0^3 H^(-1/6)<1,

by the same monotonicity with powers 3 and 5, respectively. (At H=10^200, n<=J0, the right side is at most 12*10^18*500^5/10^33<1.) Substitution into Sec. 4 proves the rank-free claims. In particular, even n and n<=J0 give Q>sqrt(Ht)/(2*10^37 J0^10). For H>=10^200 this exceeds H^(1/6), since H^(1/3)>2*10^37 J0^10 already at J0=200 log 10<500 and the ratio increases for J0>30.

For n=1 and Q=1, the claimed inequality would require H^(1/6)<10^25 J0^4; this fails at H=10^216 (J0<500 and 10^25*500^4<10^36) and thereafter. For Q<=H^(1/12), the required H^(1/12)<10^25 J0^4 fails at H=10^456 (J0<1100 and 10^25*1100^4<10^38) and thereafter. For arbitrary odd n<=J0 and Q<=H^(1/12), H^(1/12)<4*10^37 J0^10 fails at H=10^1000 (J0<2400) and thereafter. The monotonicity in each case follows from J0>d/epsilon for J0^d in the denominator of H^epsilon.

## 6. Scope and formal evidence

[AffineBand141.lean](../sims/AffineBand141.lean) kernel-checks thirteen named declarations: the paired conic, both affine specializations, arbitrary natural exponent constant/power residue inductions, Bezout and two odd split divisibilities, exact integer cancellation in both parity cases, both global n=1 polynomial identities, and constants. Local Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true passed; the constants are axiom-free, all others have only standard axioms (propext, Classical.choice, Quot.sound or a subset). The q-adic extraction, rational localization, real estimates and Matveev absorption are analytic arguments, not an end-to-end Lean proof. The result uses A26's actual affine congruence, not an assumed equidistribution of valuations.

The arbitrary growing-excess regime still remains: these necessary conditions do not establish that every scalar survivor must fall in a small-excess rational band. That is the next structural target; the bounded-prime and small-rank-two-excess sweeps should not be repeated. The original problem count remains unchanged. Independent review requested.
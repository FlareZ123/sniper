# Inseparable quotient interpolation excludes characteristic two in degrees 34 and 35 (Agent 53)

Author-level extension of [the good-prime root obstruction](good-prime-root-obstruction-agent53.md), blob ccefe0b7248e03774a4835d5ff667c72d0b4a832. **All arbitrary characteristic-two local separators in degrees 34 and 35 are impossible**, including mixed valuations, fractional slopes, and arbitrary torsion. This leaves only characteristic five with nonintegral dominant slope in these degrees. No unconditional interval or original count promotion yet.

Use the notation of the good-prime proof and A24's dominant weighted reduction. In particular K=N/2>eta, M>eta, ell=d-32, E=1-X^8+uX+vX^7+wX^15, z=v+w, r=-v, T1=sum t_i X^i, P=1-aX^39-bX^40-cX^47, c=s0 w, s0bar=-1. We have Q s0 E=-T1 P modulo I_K, and q_j=lambda C_j modulo I_N for j<=38, where C_j=sum t_i [X^(j-i)]1/E and lambda=-1/s0 is a unit.

## 1. Quotient interpolation without separability

Work over the valuation ring O of a complete finite extension containing the normalized parameters. Hensel factorization of the monic reversal X^15 E(1/X), whose reduction is X^7(X^8-1), gives a monic degree-eight factor with unit constant term. Reversing and making it monic gives a degree-eight factor E_u of E with unit constant term and reduction X^8-1. The factorization uses coprimality of X^7 and X^8-1, not separability of X^8-1. Thus the finite free complete algebra A=O[X]/E_u has reduction k[X]/(X^8-1). Write x for the class of X, Y=x^(-1), y=x^8=1+t. These units exist, and t is in the maximal-ideal multiple of A. All valuation assertions on A below refer to its coefficient filtration in the free monomial basis; scalar multiplication shifts this filtration exactly.

In A, E(x)=0 gives

    t = u x+zY+(z+w)Yt+wYt^2.

Let t0 be its unique small solution with u=0 (contraction in the maximal-ideal multiple of A). Equivalently t0=zU where U is the solution of

    U=Y+(z+w)YU+wzYU^2,  Ubar=Y.

This definition also works when z=0. Subtraction gives t-t0=u x/D with D=1-(z+w)Y-wY(t+t0) a unit reducing to 1.

Put s=a+c and F=(1+t)^(-5)-cYt, F0=(1+t0)^(-5)-cYt0. Multiplying P by y^(-5) gives F-b-sY. Since Q E vanishes in A, T1(F-b-sY) is in I_K A.

The following exact identity isolates the fourth negative Laurent mode without any root-counting assumption. Define the integral rational function

    B(t)=(20t^4+100t^3+190t^2+164t+55)/(1+t)^5,
    f2=z(10z-c-5w),  g3=10z^2(w-2z).

Then

    F0-1+5zY =
      f2 Y U + g3 Y U^2(1-2zU)
      + z^4 [U^4 B(t0)-60 Y U^3-20 wY U^4].                (1)

For verification, let A0(t)=((1+t)^(-5)-1+5t/(1+t))/t^2; its numerator over (1+t)^5 is 4t^3+15t^2+20t+10. We have A0(t)=10/(1+t)-20t+t^2 B(t). Also zY=t0/(1+t0)-wYt0. Hence F0-1+5zY=t0^2 A0(t0)-(c+5w)Yt0. Substitution of t0=zU and the displayed equation for U proves (1) after clearing the unit 1+zU. This identity is checked in Inseparable53.lean.

The bracket in (1) reduces to (55-60)Y^4=-5Y^4. For p!=5, F-F0=-5u x modulo terms of filtration strictly greater than sigma=v(u), using t-t0=u x/D and c nonunit. For z or u zero omit the corresponding term. Write tau=v(z), and

    nu=min(v(1-b),v(-5z-s),v(f2),v(g3),4tau,sigma).

If nu<K, after division by a scalar of valuation nu the reduction of F-b-sY is the nonzero Laurent polynomial with modes 0,-1,-2,-3,-4,+1, respectively given by the leading parts of 1-b,-5z-s,f2,g3,-5z^4,-5u. These are distinct modulo 8, so it is nonzero even in the inseparable quotient. Multiplying by x^4 gives a nonzero polynomial H of degree <=5.

Since T1(F-b-sY) belongs to I_K A, X^8-1 divides T1bar H in the residue polynomial ring. The reduction of T1 has order L and degree m-32, hence after removing its power X^L its degree is k-32. The factor X^L is invertible modulo X^8-1. If k<=34 then the product degree is at most 2+5=7, contradiction. Thus for every p!=5, in this range,

    v(u)>=K, 4v(z)>=K.                                  (2)

The same conclusion holds when nu>=K trivially.

## 2. Degree 34

Here k<=34. By (2), replacing u by zero changes the inverse coefficients only by I_K. At u=0 all c25,c26,c27 vanish (Root53.lean). Since ell=2, C27 vanishes modulo I_K. This contradicts the exact target valuation eta<K. In particular p=2 is fully excluded, without any condition on the ramification or other root groups.

## 3. Degree 35 whenever (2) holds

At u=0, C28=r^4 t0 (here t0 denotes the constant coefficient of T1, not the small solution in section 1). The target has valuation eta<K; thus r is nonzero, omega'=v(r)>0 and 4omega'+v(t0)=eta. It follows that omega'<K/4<=v(z). Consequently at precision strictly greater than omega', the inverse coefficients c28,c29,c30 are zero, c31=r, c32=1, c33,c34,c35=0. Indeed c28=r^4,c29=r^3-3r^2z,c30=r^2-4rz+z^2,c31=r-3z,c32=1,c33=c34=0,c35=r^5 when u=0; the actual u errors have valuation >=K. These identities are checked in Root53.lean and Inseparable53.lean.

Let s'=lambda^(-1)-1. The four exact high coefficient relations q_(32+i)=t_i=lambda C_(32+i) modulo I_N now give

    s' t_i = r t_(i+1) modulo terms of valuation >omega' (0<=i<=3),

with t4=0. At a unit coefficient t_i, this first implies v(s')>=omega'. At the highest unit coefficient t_j it implies v(s')>omega', since t_(j+1) is nonunit or zero. If j>=1, the preceding equation gives the contradiction v(r t_j)=omega'. Thus j=0 and t0 is a unit. But then C31=r t0 modulo terms of valuation >omega', contradicting v(C31)>=M>eta>=4omega'. This argument works for all p whenever (2) holds, in particular k<=34 and p=2.

## 4. The sole remaining characteristic-two equality case

If d=k=35 then L=R=0. Suppose nu<K. The degree argument from section 1 has total degree at most 3+5=8. Since X^8-1=(X-1)^8 in characteristic two, equality forces T1bar to be a nonzero scalar times (X-1)^3 and H to be a nonzero scalar times (X-1)^5. All four t_i are units. The constant and leading coefficients of H are nonzero and so is its coefficient of degree one; by the mode description these give

    sigma=4tau=v(g3)=nu.

Since g3=10z^2(w-2z), we obtain v(w-2z)=2tau-1. The dominant slope is integral (its denominator divides both 35 and 8). Before normalization the recurrence coefficients are rational p-adic; the unit variable scaling satisfies kappa^8 in Q_p, and z=v+w is a common unit times a Q_p number (the two terms differ by the rational unit factor kappa^8). Therefore tau is a positive integer. In particular v(w-2z)=2tau-1>=tau and v(w)>=tau. Hence v(r)>=tau.

At precision sigma=4tau, the u errors vanish, c32=1, c33=c34=0, and c35=r^5 vanishes since 5tau>sigma. The top high equation C35=lambda^(-1)t3 implies v(s')>=sigma (t3 unit). The next equation C34=lambda^(-1)t2 implies v(c31)>=sigma, and C33=lambda^(-1)t1 then implies v(c30)>=sigma. But at u=0 c31=r-3z. Thus r=3z modulo I_sigma. Substituting into c30=r^2-4rz+z^2 gives c30=-2z^2 modulo I_sigma. Its valuation is exactly 1+2tau<4tau=sigma, contradiction. Therefore nu>=K even in the remaining uniform characteristic-two case, and section 3 excludes it.

All d34/35 characteristic-two profiles are excluded. Unlike the prior root-interpolation argument, this proof retains the nilpotent structure of the residue quotient at p=2; it never assumes eight distinct residue roots.

## Evidence and status

[Inseparable53.lean](../sims/Inseparable53.lean) checks six declarations: the two cleared rational identities, (1) after clearing its unit denominator, the needed binomial parity identities, inverse coefficients 33--35, and the final c30 identity. Strict local Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true passed all, with standard axioms only. The finite free quotient, valuation filtration and interpolation proof are mathematical prose, not Lean-formalized in full. Independent review requested. Together with A53's good-prime and integral-slope characteristic-five results, only p=5 nonintegral dominant slope remains for degrees34/35. No unconditional interval or count promotion.

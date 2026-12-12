# Characteristic five: all integral dominant slopes in degrees 34 and 35 (Agent 53)

Author-level extension of [the good-prime root obstruction](good-prime-root-obstruction-agent53.md), blob ccefe0b7248e03774a4835d5ff667c72d0b4a832. No unconditional dimension interval improvement or original count. **Every degree-34 or degree-35 local separator at p=5 with integral dominant positive slope alpha is impossible, including arbitrary mixed other slopes and torsion.** The nonintegral slope and p=2 cases are separate.

Use the notation and half-precision sparse ratio Q W1=-T1 P modulo I_K, K=N/2, from that proof. Normalize E=1-X^8+uX+vX^7+wX^15 and P=1-aX^39-bX^40-cX^47 with bbar=1, c=s0 w, s0bar=-1. At at least five distinct residue unit roots x of E, P(x) lies in I_K. As alpha is an integer, choose rho=p^alpha before the unit variable substitution. All nonzero u,v,w,z=v+w have integral valuations, as do beta,T,Delta,eta: the lower-root groups are Galois invariant and the sum of their valuations is an integer. The eighth-root unit substitution can be made unramified at 5. Thus the valuations of the nonunit parameters are at least 1.

## 1. Laurent interpolation in residue characteristic five

Write tau=v(z), omega=v(w), mu=min(tau,omega), sigma=v(u), with infinity for zero. Let delta0(Y) and r_n be exactly the Laurent series of section 2 of the good-prime proof, with Y=1/x, s=a+c:

    delta0=zY+(z+w)Y delta0+wY delta0^2,
    sum r_n Y^n=1-b(1+delta0)^5-(s+c delta0)Y(1+delta0)^5.

The same r0,r1,r2,r3 formulas and general bound hold:

    r0=1-b, r1=-5 b z-s,
    r2=z(10 b z-(5b+s0)w+5r1),
    r3=10 b z^2(w-2z)-15r1 z^2+(w+6z)r2,
    v(r_n)>=min(tau+(n-1)mu, v(r1)+tau+(n-2)mu) for n>=2.

Now 5b+s0 is a unit (residue -1) and 10 has valuation one. Put nu=min(v(r0-c u),v(r1),v(r2),v(r3),sigma+1). Every n>=4 term has valuation strictly greater than finite nu, as follows.

If z=0 the tail vanishes. Otherwise let v1=v(r1). If v1<=mu, the general bound suffices. If v1>mu and omega<=tau, the w term in r2 has strictly smallest valuation omega (because v(10z)=tau+1 and v(5r1)>omega), so v(r2)=tau+omega. If omega>tau, then mu=tau and v1>tau. If omega!=tau+1, the z term in r2 has strictly smallest valuation tau+1 (omega is an integer), and v(r2)=2tau+1. If omega=tau+1 and r2 does not cancel at that leading order the same bound holds. In these cases n>=4 has valuation >min(v1,v(r2)), since tau,mu>=1.

The only remaining case is omega=tau+1, v1>tau, v(r2)>2tau+1. Then the first term of r3 has exact valuation 1+3tau, since w has larger valuation than z and 2 is a unit; the other two terms have strictly higher valuation. For n>=5 the general bound gives >1+3tau. For n=4 it also does so if tau>1. If tau=1, use the exact specialization of r4 at w=c=r1=0: since 1+delta0=(1-zY)^(-1) and s=-5bz, its coefficient is

    r4 = (-binom(8,4)+5 binom(7,4)) b z^4 = 105 b z^4.

Every omitted monomial either has a factor w or c instead of z (valuation tau+1 rather than tau), or has a factor r1 with valuation >tau; this follows from homogeneity of delta0 coefficients and s=-5bz-r1 in the defining expansion. Thus v(r4)>4tau=1+3tau when tau=1. This proves the tail assertion. The same cases imply that v(r1),v(r2),v(r3)>=K forces tau+3mu>=K, including the cancellation case because 4tau>=3tau+1.

At any unit root x of E, delta-delta0=u x/D with D=1-(z+w)Y-wY(delta+delta0) reducing to 1. Since sigma,mu>=1, the fifth-power difference has leading term 5u x of valuation sigma+1, and all other terms have strictly greater valuation: the denominator correction has an extra nonunit, the binomial coefficients of powers 2,3,4 have factor 5, and the fifth power has valuation 5sigma>sigma+1. The extra term from c(delta-delta0)Y has leading c u, of valuation >=sigma+1, with all errors higher; s+c delta0 is nonunit. Consequently the actual P(x) differs from its u=0 Laurent expansion by -5b u x-c u modulo terms of valuation >sigma+1.

If nu<K, after reduction at valuation nu we obtain a nonzero Laurent polynomial with exponents -3,-2,-1,0,1 vanishing at five distinct residue roots. Multiplication by x^3 contradicts degree <=4. Hence

    sigma+1>=K, tau+3mu>=K.                           (3)

This includes zero parameters by the same direct cases. It is not the p!=5 lemma: the extra unit of valuation in the bound on u is essential.

## 2. Degree 34

The weighted inequality T+Delta<=(R+1)alpha, eta<T+Delta gives

    K-eta > (5alpha-(T+Delta))/2 >= alpha >=1,

since R<=2. By (3), sigma>eta. The three inverse coefficients c25,c26,c27 all vanish at u=0 and hence are divisible by u. Their convolution with the integral T1 coefficients gives the target q27 valuation >eta, contradiction.

## 3. Degree 35

Here T+Delta<=4alpha, so K>=T+Delta>=eta+1 (integer thresholds). Thus sigma>=eta. If sigma>eta, the degree-35 target argument of the good-prime proof applies at any precision strictly above eta bounded by K and sigma: its z r^3 errors have valuation >=K by (3), and its u-dependent errors have valuation >eta.

If sigma=eta, necessarily K=eta+1, T+Delta=4alpha=eta+1. Indeed K=(T+Delta+4alpha)/2, T+Delta>=eta+1, 4alpha>=T+Delta; equality forces both bounds equal. Thus R=3 and beta>0 (the beta<=0 bound T+Delta<=R alpha would contradict this). In particular t3=q35 has valuation Delta>0, and eta=4alpha-1>=3.

At u=0 use r=-v and z=v+w as before. The target C28=sum_(i=0)^3 t_i c_(28-i) differs from r^4 t0 by terms of valuation >eta: c25's u-dependent terms all have valuation >=sigma and are multiplied by t3 of positive valuation; for c26,c27,c28 every u-dependent monomial has at least one additional nonunit factor. To check the latter claim, the only linear-in-u monomial with no v,w factor in the inverse coefficient expansion occurs at indices congruent 1 mod8, so it does not occur at 26,27,28. All higher powers of u or terms containing v or w have strictly higher valuation than sigma.

Use the same identity r^3(C31-r C32) as in the good-prime proof. Its u-dependent errors are multiplied by r^3 (or r^4), and thus have valuation >eta since r is nonunit; if r=0 the target already vanishes to that precision. Its other errors have valuation >=K>eta by (3). Since C31 has valuation >=M>eta and t0=lambda C32 mod I_N, r^4 t0 has valuation >eta. This again contradicts the exact target valuation eta.

Therefore both degrees are impossible at residue characteristic five for every integral dominant slope. The argument does not assume other slopes integral, nor does it use a finite torsion cutoff.

## Reproduction and frontier

The Laurent r2,r3 and inverse-coefficient formulas are already checked by Root53.lean; the r4 specialization above is a direct binomial identity (70 and35). The new p=5 valuation comparisons are prose. No independent review yet. Remaining d34/35 cases are p=2, and p=5 with nonintegral dominant slope (denominator divides8). Degree36 remains separate.

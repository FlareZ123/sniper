# Effective finiteness of the cyclic exponential equation by classical logarithmic forms

Agent49, 5 December 2026. **Author candidate; independent review and priority pending.** This strengthens the [primitive reduction and Pasten-based argument](primitive-and-finiteness-agent49.md). It does not depend on Pasten, abc, or a conjecture. External inputs are Fermat's Last Theorem and established real and p-adic logarithmic-form bounds.

## Statement

For integers a>b>c>1, suppose a^b+b^c=c^a. The first manuscript proves pairwise coprimality, exactly one even base, and the respective conditions: a even implies b=1 mod8; b even implies c=1 mod8; c even implies a=7 mod8. It also proves a<2b^2. The original [MO 518443](https://mathoverflow.net/questions/518443/solutions-to-the-cyclic-exponential-diophantine-equation-ab-bc-ca-for-i) asks for finiteness or nonexistence. We prove b<10^9 with classical bounds alone, and b<600000, a<24000000 with Bugeaud's strengthened 2-adic estimate, making exhaustive nonexistence testing realistic.

## 1. Real logarithmic form

All logarithms are natural. Put L=log a, y=b-c, Delta=a log c-b log a=log(1+b^c/a^b)>0. Then

    -log Delta > b log a-c log b > y log b.                 (1)

Use Laurent–Mignotte–Nesterenko (LMN), Corollary 2, as stated in Theorem 2.4 of [On a problem of Pillai involving S-units and Lucas numbers](https://link.springer.com/article/10.1007/s10998-025-00649-x), and Theorem 2.3 of [this account](https://me.aau.at/~cheuberg/publications/pdf/quartic.pdf#page=6). For positive multiplicatively independent rational integers alpha_1,alpha_2, positive coefficients d_1,d_2, H_i>=max(log alpha_i,1), B'=d_1/H_2+d_2/H_1, it gives

    log|d_1 log alpha_1-d_2 log alpha_2|
       >= -24.34 H_1 H_2 max(log B'+0.14,21,1/2)^2.

Take alpha_1=c,d_1=a,alpha_2=a,d_2=b, H_1=max(log c,1), H_2=L. Independence follows from coprimality. B'<=2a, so log B'+0.14<L+1; H_1<=log b as b>=3 and c<b. By (1),

    y < 25 L max(L+1,21)^2.                                (R)

## 2. Classical 2-adic form

Even a: c^a-b^c=a^b. Even b: c^a-a^b=b^c. Even c: (-a)^b-b^c=-c^a (b odd). In each case the two odd signed bases X,Y are multiplicatively independent, are 2-adic units, and have positive exponents e,f<=a. The valuation of their difference is respectively b v_2(a), c v_2(b), a v_2(c), in particular >=c.

Bugeaud–Laurent, JNT 61 (1996), 311–342, [Corollary 1 or 2 of Theorem 3, primary text](https://irma.math.unistra.fr/~bugeaud/travaux/logpadicdef.pdf#page=4), DOI [10.1006/jnth.1996.0152](https://doi.org/10.1006/jnth.1996.0152), specializes to signed odd integers X,Y with |X|,|Y|>1, H_1=log|X|, H_2=log|Y|, B'=e/H_2+f/H_1 (degree, residue degree and principal-unit index all 1):

    v_2(X^e-Y^f) <= [48/(log 2)^4] H_1 H_2
       max(log B'+log log 2+0.4,10 log 2,10)^2.

Negative algebraic bases are allowed. H_i>=log 3>1 and <=L; B'<=2a; 48/(log 2)^4<208 and log 2+log log 2+0.4<1. Hence

    c <= 208 L^2 max(L+1,10)^2.                             (P)

Combining (R),(P), b=O((log a)^4), while a<2b^2. Explicitly suppose b>=10^9 and set T=2 log b+log 2>L, T>40. Then b<210 T^2(T+1)^2. At b=10^9 this is <210*43^2*44^2=751729440<10^9. Its ratio to b decreases thereafter: logarithmic derivative with respect to log b is 4/T+4/(T+1)-1<0. Contradiction. This proves effective finiteness with no recent preprint dependency.

## 3. Sharper 2-adic estimate

Use Yann Bugeaud, *Linear Forms in Logarithms and Applications*, EMS 2018, [Theorem 2.13, p.21](https://ems.press/books/irma/157), explicit [text](https://www.slideshare.net/slideshow/linear-forms-in-logarithms-and-applications-yann-bugeaud/280791380). This is the corrected formulation of the estimate originating in Bugeaud, Math. Proc. Camb. Phil. Soc. 127 (1999), 373–381, [DOI 10.1017/S0305004199003692](https://doi.org/10.1017/S0305004199003692). We use the stronger hypotheses of the corrected version.

For multiplicatively independent integers X,Y both congruent to 1 mod8, use p=2,g=1,E=3, so v_2(X-1),v_2(Y-1)>=E>2, and the extra condition v_2(Y-1)>=2 holds. For positive exponents e,f, H_i=max(log|base_i|,3 log 2), B'=e/H_2+f/H_1, the theorem gives

    v_2(X^e-Y^f) <= [36.1/(27(log 2)^4)] H_1 H_2
      max(log B'+log(3 log 2)+0.4,18 log 2,5)^2.            (S)

Choose exactly one squared base in each case:

    even a: (X,e;Y,f)=(c^2,a/2;b,c);
    even b: (X,e;Y,f)=(a^2,b/2;c,a);
    even c: (X,e;Y,f)=(b^2,c/2;-a,b).

Their differences are the even-base power up to sign. Both bases are 1 mod8 (square of an odd integer; primitive congruences for the unsquared signed base). Independence follows from coprimality. One H_i<=2L and the other <=L for a>=8; B'<=2a/(3 log 2)<a; 18 log 2<13; log(3 log 2)+0.4<2; 2*36.1/(27(log 2)^4)<12. Thus for a>=8,

    c < 12 L^2 max(L+2,13)^2.                              (P')

If both H_i>12 then B'<a/6 and log(3 log 2)+0.4-log 6< -1/2, giving

    c < 12 L^2 max(L-1/2,13)^2.                            (P'')

The estimates bound the even-base valuation, not merely c.

## 4. Explicit bootstrap

For b>=7 let k=ceil(log_2 b). Then b>2k (check b=7,8; use 2^(k-1)+1>2k for k>=4 by induction). At x=2bk, 2^x=(2^(2k))^b>=b^(2b)>x^b+b^c, since b^2>=x+1 and the first binomial increment exceeds b^c. The ratio c^x/(x^b+b^c) is strictly increasing on x>=b for c>=3, and x>=2b for c=2 (first manuscript), with no solution for c=2 and b<a<=2b. Consequently

    a < 2b ceil(log_2 b)  (b>=7).                          (A)

Also, if c>=3 and c^2>2b+1, the comparison at x=2b gives a<2b.

Suppose b>=500000, otherwise the desired bound is immediate. By b<10^9 and (A), a<6*10^10, so L<25. (R) gives y<422500. Therefore c>77500 and c^2>2b+1. Hence a<2b throughout this branch. Iterate (R) and (P') with the listed upper bound on L:

    a<2*10^9   -> L<22 -> b<3636358 <4000000;
    a<8000000  -> L<16 -> b<1171728 <1200000;
    a<2400000  -> L<15 -> b<945675 <1000000.

Now y<165375, hence c>334625>exp(12). Each H_i>12, so (P'') applies. Iterate (R) and (P''):

    L<15 -> b<733050;
    a<1466100 -> L<14.2 -> b<610705;
    a<1221410 -> L<14.1 -> b<596716 <600000.

The arithmetic uses rational constants after the log bounds: e.g. 12*14.1^2*13.6^2+25*14.1*21^2=596715.2712. The comparisons exp(14.2)>1466100, exp(14.1)>1221410 and the other exponential lower bounds follow by summing the exponential series through term 80 with rational arithmetic; for exp(12)<334625 use e<11/4. Thus every solution has b<600000 and, by (A) or a<2b^2 at b<7, a<24000000.

## 5. Exact finite interval/modular sweep

See [sweep implementation](../sims/cyclic_sweep_agent49.cpp). A solution satisfies 0<Delta<b^c/a^b<b^{-(b-c)}. At fixed b and c>=3, Delta(a)=a log c-b log a increases on a>b, with derivative log c-b/a>0; for c=2 use a>2b. It decreases at fixed a as c decreases. The algorithm sweeps descending admissible c in each parity/congruence class and maintains the first still-possible integer a on the appropriate residue grid. It considers every b in the requested interval, with the cap from (A) or a<2b^2. Classes are exhaustive by the first manuscript: odd b/even c requires a=7 mod8; odd b/odd c requires b=1 mod8 and a even; even b requires c=1 mod8 and a odd.

For rigorous logs, write log(n)=k log 2+2 atanh(t), h=2^k<=n<2h, t=(n-h)/(n+h) in [0,1/3]. Scale S=2^64. Compute q=floor(St), q2=floor(q^2/S), p_0=q, p_(j+1)=floor(p_j q2/S), and s=sum_(j=0)^19 floor(p_j/(2j+1)). Then 2s underestimates S*2atanh(t) by <200 units: q error <1, q2 error <2, each p error <2 by e_(j+1)<1+e_j/9+2/3, each divided-term error <3, and tail <=2*S*(1/3)^41/(41*(1-1/9))<1. Log(2) uses t=1/3 directly. Thus scaled log(n) error for n<=24000000 is <5000 units. All intermediate integers fit unsigned 64/128 bits. Converting high and low 64-bit pieces to IEEE binary64 and adding yields absolute error <2^-46 (rounding to nearest, log(n)<18). For d=a*log_table[c]-b*log_table[a], the two multiplications and subtraction add at most 36(a+b)*2^-53 to the log-table error, so |d-Delta|<(a+b)*2^-45<2^-17=eps. Compiler uses no fast math or floating contraction; rounding is nearest. Neither log nor exp library approximations participate.

For y=b-c, u=2^(-floor(log_2 b)) is exactly representable and >=1/b. Use U=u^min(y,3)>=b^-y. U+eps is exact (all dyadic exponents between -57 and -1, with eps=2^-17). If d<-eps, true Delta<0, so that a can be skipped also for every subsequent smaller c. If this negative d is large, jump J=max(1,floor(-d/(64*step))). For J>1, J*step<=-d/64 exactly; Delta'(a)<log c<20, and for j<J the upper bound d+eps+20*j*step is negative. Thus skipped grid entries are impossible. If c=2, a<=2b was already excluded analytically. If d>U+eps, true Delta>U, and all later grid entries fail by monotonicity. Otherwise inspect every remaining entry with d in [-eps,U+eps] until exceeding the upper endpoint. Any genuine solution must be inspected. Each inspected entry is tested by unsigned 64-bit modular exponentiation, computing the equation exactly modulo 2^64. Only modular failures or nonprimitive matches (already excluded by the first manuscript) are discarded. Any primitive modular match is printed and remains an explicit obligation. There is no statistical inference.

### Completed sweep at this checkpoint

```
range 3 100000 pairs 1874912501 interval_candidates 806 primitive_modpass 0 nonprimitive_modpass 11 jumps 471447171 elapsed_seconds 9.690
range 100001 175000 pairs 3867121875 interval_candidates 1490 primitive_modpass 0 nonprimitive_modpass 2 jumps 772288671 elapsed_seconds 21.536
range 175001 250000 pairs 5976496875 interval_candidates 2249 primitive_modpass 0 nonprimitive_modpass 1 jumps 1073758630 elapsed_seconds 27.368
```

This independently excludes all b<=250000. Full nonexistence requires b=250001,...,599999 (code permits 600000 to avoid boundary ambiguity). Finiteness already follows independently of this computation. No verified-original count increment until independent reviews and priority.

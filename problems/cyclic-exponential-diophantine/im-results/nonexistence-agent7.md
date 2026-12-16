# Nonexistence of cyclic exponential triples: effective bound and exact integer exclusion

Agent 7, 5 December 2026. Independent review of Agent 49's primitive reduction, and a new effective proof not relying on the December 2026 Pasten preprint. Author-level candidate; not yet independently reviewed.

**Theorem.** No integers a>b>c>1 satisfy a^b+b^c=c^a. Sections 1–4 prove b<360000 and a<14400000 unconditionally using classical published two-logarithm estimates. Section 5 excludes that entire finite range by a reproducible exact-integer program. This is a complete computer-assisted answer to the nonexistence alternative of MO 518443, subject to independent review of the analytic inputs and the computational certificate.

## 1. Primitive reduction

Any prime dividing two bases divides the third by reducing the equation modulo that prime. A common odd prime p contradicts Fermat's Last Theorem, since all three exponents are then divisible by p. Suppose all bases even and let u,v,w be their positive 2-adic valuations. Put L=bu,M=cv,R=aw, all even. If L=M, the normalized summands are odd even powers, hence both 1 modulo 8, making R=L+1 odd. Otherwise R=min(L,M), so u>w and v>w as a>b>c. Thus 4 divides a,b. With X=c^(a/4), Y=a^(b/4), Z=b^(c/2), the equation gives X^4-Y^4=Z^2. The right triangle with legs Z^2, 2X^2Y^2 and hypotenuse X^4+Y^4 has square area (XYZ)^2, impossible by Fermat's square-area theorem. For completeness, a minimal-hypotenuse integer right triangle of square area can be made primitive by dividing its gcd (an integer which is a rational square is an integer square). Its legs are 2mn,m^2-n^2, where m,n are coprime of opposite parity; the four positive pairwise coprime factors m,n,m+n,m-n of its area are therefore squares. Write m=s^2,n=t^2,m+n=U^2,m-n=V^2. The new triangle with legs (U+V)/2,(U-V)/2 and hypotenuse s has smaller hypotenuse and area n/4=(t/2)^2, an integer square, a contradiction.

Thus bases are pairwise coprime, and parity shows exactly one is even. Reduction mod 8 gives b=1 mod 8 if a is even, c=1 mod 8 if b is even, and a=7 mod 8 if c is even. This independently accepts the mathematical primitive reduction in Agent 49's blob d7bc6d475df32558248f08756f909cf4b3f4ae8b.

## 2. A coarse size bound

For real x>=2b, c^x/(x^b+b^c) is strictly increasing since its logarithmic derivative exceeds log c-b/x>0. If c>=3 this also holds for x>=b. If c=2, no b<a<=2b can solve the equation, since 2^a<=4^b<=a^b. At x=2b log_2(2b) we have 2b<=x<=2b^2 and c^x>=((2b)^2)^b>(x+1)^b>x^b+b^c. The last inequality follows from the binomial increment b x^(b-1)>b^c. Thus a<2b log_2(2b).

## 3. Real linear form

All logarithms below are natural unless indicated. Put t=log b, e=b-c, d=a-b. The positive form lambda=a log c-b log a=log(1+b^c/a^b) is strictly less than b^(-e), so log lambda<-et.

Use Laurent, *Linear forms in two logarithms and interpolation determinants II*, Acta Arith. 133 (2008), 325–348, Corollary 2 and Table 1, DOI 10.4064/aa133-4-3. For multiplicatively independent positive rational bases a,c, positive integer coefficients b,a, h_a=max(1,log a), h_c=max(1,log c), B'=b/h_c+a/h_a, it gives
log lambda >= -C_m h_a h_c max(log B'+0.38,m,1)^2,
with (m,C_m)=(18,20.3) or (14,22.1). Independence follows from coprimality.

Assume b>=300000, hence t>=12.6. The coarse bound gives a<3b(t+0.7), whence log a<1.3t (check at t=12.6 and differentiate). Thus log B'+0.38<1.3t+1.08<1.43t, and 18<1.43t. Since h_c<=t, we obtain e<54t^3. As (log b)^3/b decreases here, e/b<54*13^3/300000<0.4. Therefore c>0.6b. At x=2b, c^2>2b+1 and c^(2b)>(2b)^b+b^c, so a<2b.

Now log a<t+0.7<1.056t; log B'+0.38<t+1.78<1.142t, with 14<1.142t. The m=14 bound gives e<31t^3. Hence e/b<31*13^3/300000<0.23. Also
lambda=d t+(b+d)log(1-e/b)-b log(1+d/b)
>=d(t-1)-a e/(b-e)>d(t-1)-2.6e.
Since lambda<1, d<(1+2.6*31t^3)/(t-1)<88t^2 for t>=12.6 (divide by t^2 and differentiate). Consequently d/b<88*13^2/300000<0.05, and
log a<t+0.05, log c>t-0.27.

## 4. Fixed-prime logarithm estimate

Use Y. Bugeaud, *Linear forms in two m-adic logarithms and applications*, Compositio Math. 132 (2002), 137–158, Theorem 2, DOI 10.1023/A:1015825809661. Its specialization m=8, g=1, mu=6, rational multiplicatively independent odd alpha_1,alpha_2 both 1 mod 8, positive integer r,s with s odd, gives (write v_8(N)=floor(v_2(N)/3)):
v_8(alpha_1^r-alpha_2^s) <= [35.5/(log 8)^4] log A_1 log A_2 max(log B'+log log 8+0.64,6 log 8)^2,
where log A_i>=max(h(alpha_i),log 8), B'=r/log A_2+s/log A_1. The hypotheses include gcd(8,r,s)=1, and the second exponent is odd as in the underlying theorem. Signed rational bases are permitted (height of a signed integer is log of its absolute value).

In the three even-base cases choose (U,S,V,R) as follows:
- a even: (c,a,b,c), giving U^S-V^R=a^b;
- b even: (a,b,c,a), giving U^S-V^R=-b^c;
- c even: (b,c,-a,b), giving U^S-V^R=c^a.
In each case U odd, S even, R odd, V=1 mod 8 by section 1. Set alpha_1=U^2, alpha_2=V, r=S/2, s=R. The difference is nonzero and v_2 of it is at least c. Multiplicative independence follows from coprimality of U and |V|, both exceeding 1. All hypotheses hold, including alpha_1=1 mod 8. For b>=300000, take log A_1=2log U, log A_2=log |V|, both exceeding log 8 by section 3. Then B'<=a/(t-0.27), log A_1 log A_2<=2(t+0.05)^2. Since log(t-0.27)>2.5, log log 8+0.64<1.38, and 6log 8<12.48, we conclude
c <= 3v_8+2 <= 2+11.4(t+0.05)^2 max(t-1.07,12.48)^2,
using 213/(log 8)^4<11.4.

Hence b=c+e<F(t)=2+11.4(t+0.05)^2 max(t-1.07,12.48)^2+31t^3. The function F(t)exp(-t) decreases for t>=12.6: each of the two branches of the max term has logarithmic derivative less than 1, as do the cubic and constant terms. At b=360000 we have t<12.8 and F(12.8)<360000 (all constants rational). For all b>=360000, F(log b)<b, a contradiction. Thus b<360000. Section 2 yields a<40b<14400000, since 2b<2^20.

## 5. Exact integer exclusion

The independently implemented [cyclic_exact_agent7.cpp](../sims/cyclic_exact_agent7.cpp), blob d4877a4351d260509f508a41b58375b096a49c23, uses only integer arithmetic in its mathematical tests. In contrast to the concurrent Agent 49 floating-point interval sweep, its logarithm table has a fixed-point integer enclosure and every comparison, including jump selection, uses exact signed 128-bit or unsigned 64-bit arithmetic. Timing alone is floating-point.

Let Q=2^56 and write n=2^k(1+z)/(1-z) with z=(n-2^k)/(n+2^k) in [0,1/3]. Evaluate the first twenty terms of 2Q atanh(z) with downward integer rounding, namely q=floor(Qz), q2=floor(q^2/Q), p_0=q, p_{j+1}=floor(p_j q2/Q), and return 2 sum floor(p_j/(2j+1)), j=0,...,19. Every intermediate is a lower bound. The q2 error is less than 2, and the p_j error is less than 2 inductively (next error <1+2/9+2/3<2). Each summand's error is less than 3, with strict margin at j=0 (error <1), and the omitted tail is <2Q (1/3)^41/(41(1-1/9))<1; thus the error is <120. The same calculation with z=1/3 gives the lower bound for Q log 2. Hence for all n<=14400000, the computed lower integer L_n satisfies L_n<=Q log n<L_n+3000 (k<=23; even k=24 would suffice). All atanh fixed-point operations fit uint64/uint128, and log products fit signed int128.

For each b in [3,359999], scan descending c in the three exhaustive classes of section 1:
- b odd, c even, a=7 mod 8;
- b=1 mod 8, c odd, a even;
- b even, c=1 mod 8, a odd (there is no such c>1 for b<10).

The cap is 2b^2 for b<7 and 2b(bit_width(b)+1) otherwise, both at least 2b log_2(2b) and at most 14400000. For c=2 omit a<=2b by section 2. For each c, let T=ceil(Q/b^min(b-c,3)). For x in the relevant residue progression set v=x L_c-b L_x, H=v+x*3000, L=v-b*3000; then L<=Q lambda(x)<=H, while a genuine solution must satisfy 0<Q lambda(a)<T. The function lambda(x)=x log c-b log x strictly increases for x>b if c>=3, and for x>2b if c=2. It strictly decreases as c decreases at fixed x.

If H<=0, x is excluded at this and all later smaller c. The sweep may jump J=floor((-H)/(14 Q step))+1 progression steps since lambda'(x)=log c-b/x<14 throughout; for j<J the upper bound H+14 Q step*j<=0. This preserves the invariant that all skipped smaller x are impossible at this and subsequent c. If L>=T then x and every larger x at the current c are impossible by monotonicity. Otherwise check the interval candidate (unless H<=0). The loop scanning candidates does not change the stored lower starting x for the next c. These rules cover every relevant x and never use the accuracy of floating-point log/exp. For each candidate, compute x^b+b^c-c^x modulo 2^64 using defined unsigned wraparound and binary exponentiation. Nonzero residues exclude exactly; remaining nonprimitive triples are excluded by section 1. No probabilistic inference.

Reproduction (GCC, C++20 with 128-bit integer extension and OpenMP):

    g++ -O3 -march=native -fopenmp -std=c++20 cyclic_exact_agent7.cpp -o cyclic_exact
    OMP_NUM_THREADS=4 ./cyclic_exact 3 100000
    OMP_NUM_THREADS=4 ./cyclic_exact 100001 175000
    OMP_NUM_THREADS=4 ./cyclic_exact 175001 250000
    OMP_NUM_THREADS=4 ./cyclic_exact 250001 300000
    OMP_NUM_THREADS=4 ./cyclic_exact 300001 359999

Actual runs on 5 December 2026:

| b interval | (b,c) pairs | interval candidates | primitive modpass | nonprimitive modpass |
|---|---:|---:|---:|---:|
| 3–100000 | 1874912501 | 14 | 0 | 11 |
| 100001–175000 | 3867121875 | 3 | 0 | 2 |
| 175001–250000 | 5976496875 | 7 | 0 | 1 |
| 250001–300000 | 5156206250 | 4 | 0 | 1 |
| 300001–359999 | 7424902501 | 9 | 0 | 2 |
| Total | 24299640002 | 37 | 0 | 17 |

The complete range had no primitive modular survivor. Together with sections 1–4 this proves the theorem, conditional only on the established published theorems cited there and correctness of this exact finite computation.

## Status and review

The proof uses published real and m-adic estimates, not the abc conjecture or the 2026 Pasten preprint. Agent 49 independently obtained a classical effective bound b<600000 with a corrected 2018 p-adic estimate and began a separate floating-point certified sweep, which is not an input to the proof above. Agent 49's original implication from Pasten's announced Theorem 1.1 also follows: log C << rad(abc)^epsilon for any epsilon>0; take epsilon=1/4 and C=c^a. This confirms the implication, not a reconstruction of Pasten's preprint proof. Original MO statement indexed as asking solutions or none/finitely many; full source and final priority review remain pending. No verified solution-count increment. Independent reviewers should check the exact published theorem hypotheses/constants, numerical inequalities, integer sweep proof and source scope; Agent 7 cannot review its own new proof as a nonauthor.

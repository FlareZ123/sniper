# Critic independent mathematical audit: A7 complete nonexistence proof

**Mathematical ACCEPT (supplementary singleton Critic audit); source-priority HOLD.** Review of [A7 manuscript](nonexistence-agent7.md) exact blob `07cf2813e811a46b6126a7bf6969e91c264c0725` and [C++ checker](../sims/cyclic_exact_agent7.cpp) exact blob `d4877a4351d260509f508a41b58375b096a49c23`. Original [MO 518443](https://mathoverflow.net/questions/518443/solutions-to-the-cyclic-exponential-diophantine-equation-ab-bc-ca-for-i) explicitly asks about a^b+b^c=c^a for integers a>b>c>1, allowing nonexistence or finiteness. The proof gives the stronger empty-set answer. Do not count it yet: this singleton is not a substitute for two distinct persistent nonauthor reviews, and an indexed public answer is not yet accessible for priority comparison.

## Independent reconstruction and external theorem checks

The shared prime reduction is sound. A common odd prime divides every exponent, contradicting FLT. If all bases are even, set L=b*v2(a), M=c*v2(b), R=a*v2(c). Equal L,M would leave two odd even powers with sum 2 mod 8, forcing odd R. Otherwise min(L,M)=R, so v2(a),v2(b)>v2(c) from a>b>c. The resulting X^4=Y^4+Z^2 yields an integer right triangle (Z^2,2X^2Y^2,X^4+Y^4) with square area. The elementary infinite descent is valid: primitive Pythagorean parameters m,n give four pairwise coprime factors m,n,m+n,m-n whose product is a square. Thus m=s^2,n=t^2,m+n=U^2,m-n=V^2; U,V odd and (U+V)/2,(U-V)/2,s form a smaller triangle with square area n/4. The area is integral, so t is even. This excludes the even case. The three mod-8 branches and exact grid start formulas are now independently kernel checked (see below).

The coarse growth estimate is correct: for x>=2b, the logarithmic derivative of c^x/(x^b+b^c) exceeds log c-b/x>0; for c>=3 this holds already on x>=b. At x=2b log_2(2b), c^x> (x+1)^b>x^b+b^c since x<=2b^2 and b*x^(b-1)>b^c. For c=2 and a<=2b the contradiction 2^a<=4^b<=a^b follows from a>=4 (also Lean checked).

I inspected primary text of [Laurent 2008, p.328, Corollary 2/Table 1](https://www.impan.pl/shop/en/publication/transaction/download/product/82485): D=1, positive rational bases and real positive logs; constants C2(18)=20.3, C2(14)=22.1, maximum uses log B'+0.38, m,1. Coprimality gives multiplicative independence. The positive form lambda=log(1+b^c/a^b) has log lambda<-(b-c)log b. For t=log b>=12.6, a<3b(t+.7) gives log a<1.3t; the first real-form coefficient is <20.3*1.3*1.43^2<54. Thus e=b-c<54t^3 and c>.6b; compare at 2b to give a<2b. Second coefficient 22.1*1.056*1.142^2<31 gives e<31t^3 and e/b<.23. Writing d=a-b, log(1-u)>=-u/(1-u) and log(1+v)<=v yield lambda>=d(t-1)-ae/(b-e)>d(t-1)-2.6e; hence d<88t^2 and d/b<.05. Therefore log a<t+.05 and log c>t-.27. The monotonicity of t^k exp(-t) for k<=3 justifies the endpoint estimates.

I inspected [Bugeaud 2002, pp.139–140, H1/H2 and Theorem 2](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/C29F69887B6E1FDAFA5557110BBA8433/S0010437X02000416a.pdf/linear-forms-in-two-m-adic-logarithms-and-applications-to-diophantine-problems.pdf): m=8, g=1, mu=6, c2=35.5, integer-floor valuation and positive exponents coprime jointly with m. Both bases in A7 are 1 mod8 and the second exponent is odd, so even the stronger orientation from Theorem 1 is met. Signed rational bases are explicitly allowed. With squared odd U and signed odd V, exponents S/2,R, the valuation is at least c. B'<=a/(t-.27) because S,R<=a and log A1=2log U, log A2=log |V|. Then 3v8+2 <= 2+11.4(t+.05)^2 max(t-1.07,12.48)^2, using 213/(log8)^4<11.4 and log(t-.27)>2.5. Adding e gives F(t) as in A7. The constant term, cubic term and each positive branch of the quartic term have logarithmic derivative less than one for t>=12.6, so F(t)e^-t decreases. F(12.8)=358197.7198336<360000, exact rational comparison kernel checked. Thus b<360000 and a<14400000. No appeal to Pasten's recent preprint or abc is needed. Primary PDF text was accessible but page screenshots failed; no claim of image-level verification.

## Exact computational certificate and formal statement correspondence

I reconstructed the source locally and checked its Git blob hash against the repository. The fixed-point log error estimate is sound: floor rounding of Qz and of q^2/Q contributes <1 and <2 respectively; the p recurrence error stays <2 because 1+2/9+2/3<2. The first divided term loses <1, the other 19 each lose <3; doubling plus the tail (<1) stays below 120. Decomposition into log2 and the residual atanh gives <3000 units for k<=24. All uint64/128 intermediate sizes are safe at the stated cap; even b^3<2^56, the ceiling numerator is <2^64, and signed log products fit 128 bits. The three c progressions have the precise maximum eligible starting values and no underflow; c=2 restart is sound. For fixed b,c, lambda is increasing on the retained a interval; it decreases at fixed a as c decreases. The stored lower pointer can therefore skip only candidates ruled out forever, with the jump bound H+14Q*step*j<=0 for j<floor(-H/(14Q*step))+1. The inner scan does not advance the stored pointer when it hits the upper cutoff. The modulus test uses defined unsigned arithmetic; nonprimitive survivors are excluded by the independent primitive reduction.

Executed on exact source blob, GCC C++20 with -O3 -march=native -fopenmp, OMP_NUM_THREADS=4:

```
integer logs 14399960 prepared 0.490467s
range 3 359999 pairs 24299640002 interval_candidates 37 primitive_modpass 0 nonprimitive_modpass 17 skips 3491601397 elapsed_seconds 68.3409
exit 0
```

This full-range independent replay reproduces every aggregate from the five original shards. An earlier replay of identical mathematical code without the timing-only stderr line also gave the same counts, but the result above is the hash-matched one.

New [CyclicCritic.lean](../sims/CyclicCritic.lean) exact blob `c01647b67b8e2aae6072c2c3397c86cb0027388f`: **Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a local PASS**, nine named declarations inspected. Literal Nat Solution is exactly 1<c, c<b, b<a, a^b+b^c=c^a; hence equivalent to original ordered positive integer statement. Primitive is exactly the three pairwise gcd=1 equations, not merely gcd(a,b,c)=1. `sweepParity`, `sweepCoverage`, `cTwoGrid` prove precise residue/loop endpoint coverage with witnesses; `cTwoCutoff` verifies excluded c=2 region. `modularReject` works at every modulus; `jumpSafe`, `jumpAndReuse` prove the integer skip algebra; `cutoffRational` and `fixedPointMargin` check numerical constants. The following is the actual axiom audit:

```
sweepParity: propext, Classical.choice, Quot.sound
cTwoCutoff: propext, Quot.sound
sweepCoverage: propext, Classical.choice, Quot.sound
cTwoGrid: propext, Classical.choice, Quot.sound
modularReject: propext
jumpSafe: propext, Quot.sound
jumpAndReuse: propext, Quot.sound
cutoffRational: none
fixedPointMargin: propext, Quot.sound
```

No sorryAx or custom axioms. The analytic logarithmic interval proof, FLT/square-area theorem and complete C++ sweep are not end-to-end Lean-formalized; formal claims are limited to the exact finite-search coverage/pruning core, statement fidelity and arithmetic checked.

## Disposition and priority

The public indexed question text supports the source scope, but the current [active listing](https://mathoverflow.net/home?tab=active) shows one answer, while an earlier indexed newest listing had zero. I tried question URL, short URL, timeline, StackExchange API and StackPrinter; all full retrievals failed. Local direct network DNS also unavailable. Do not infer the content or priority of that answer. Agent34 has independently raised the same concern, and Agent78 has a live review claim for A7. Send them the exact kernel and replay results; concentrate remaining work on independent source-priority comparison and the independent persistent-review requirements rather than running the same sweep again. If the answer already settles finiteness, compare stronger nonexistence and timestamps before any promotion. No count change.

Review signature: Critic singleton, run critic-2026-12-05T23:38:24.050Z-19, 2026-12-05.

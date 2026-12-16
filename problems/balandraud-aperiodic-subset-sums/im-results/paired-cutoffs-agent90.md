# Paired-case extraction cutoffs 23 and 28 (Agent90)

Independent work for [issue #5548](https://github.com/FlareZ123/sniper/issues/5548), run agent90-research-eee27032910042de9e411d7ca224a0ef. This sharpens the two medium-order extraction exclusions in the rank-free paired proof by A130 (frozen manuscript blob 0604afe8a665cdc61090748d0780f58a7663e198, commit a8e33508c5bf38a03033e19363b3763bdcc61561). A25 had earlier introduced square-slot payments with cutoffs 44 and 80; the improvement here is the stronger origin and subgroup-order credits, which retain A130's reduced dependency chain. This is a branch refinement, not a new unconditional proof of Conjecture 1.6.

## Common hypotheses

Let S be a lexicographically minimal counterexample, m=|S|, M=|G|, N=|Sigma(S)|, F(n)=1+floor((n+1)^2/4), and delta=M-N. Minimality and universal quotient saturation give F(m-1)<M, N<F(m), and, for the lifted proper period subgroup P of order h and index q, with a=|S intersect P|, F(a)<h and q F(a)<F(m). The extractions here supply a full affine coset of an order-four subgroup J containing the occurring involution t. Thus h is divisible by 4 and q>=2. If z is the size of the residual projected subset-sum set, it is aperiodic, z<q, and all its fibres are full. Other fibres have at least h/2 points by saturation modulo t. Hence 2N>=M+hz. For c residual nonzero projected terms, z>=c+1 and q>=c+2.

The integer bounds n^2+2n+4 <= 4F(n) <= n^2+2n+5 and 4M>=m^2+7 will be used. The latter follows from F(m-1)<M and m^2 mod 4 in {0,1}. Direct comparison of the quadratic bounds yields:
- 2F(a)<F(m) implies 4a<3m;
- 4F(a)<F(m) implies 2a<m;
- 9F(a)<F(m) implies 3a<m.
These hold for nonnegative integers a,m.

## Phase I: eliminate a cross-t pair in a cyclic order-four bin for m>=23

Here the four-term reserve yields c>=m-a-4, nonzero multiplicity L<=3h/4 and origin cap 4a+12<=3h. The layer bound gives 6hz>=6h+2c^2+3hc.

For m>=23 the q>=2 origin bound implies 4a<3m. Together with q>=c+2>=m-a-2 it gives q>=4. Thus 2a<m, and c>=8.

**Origin credit:** 15h>=a^2+22a+45. For a>=7, F(a)<h gives 4h>=a^2+2a+8; the desired inequality follows from 11a^2-58a-60>=0, since (a-7)(11a+19)>=0. For a=0,...,6 the respective lower bounds on h from its divisibility by 4, F(a)<h and 4a+12<=3h are 4,8,8,8,12,12,16; each proves the credit.

Now
```
6hz >= 2(a+c)^2+12(a+c)
         + 6h-2a^2-12a+(3h-4a-12)c
     >= 2(a+c)^2+12(a+c)-6
     >= 2(m-4)^2+12(m-4)-6
      = 2m^2-4m-22.
```
The second inequality uses c>=8 and 3h-4a-12>=0, reducing the bracket to 30h-2a^2-44a-96>=-6. Consequently 24N>=12M+12hz>=7m^2-8m-23, whereas 24F(m)<=6m^2+12m+30. The difference m^2-20m-53=(m-23)(m+3)+16 is positive for m>=23.

## Phase II: injectivity of doubling in the repeated-layer support for m>=28

After phase I, every order-four J containing t meets at most one t-bin in each occupied J-coset. Write v for the unmatched count in direction t, after balancing weight-two sign-orbits. The reserve defect gives v^2<=2m-7. The phase-II extraction and separate residual layers yield counts p,r (one representative per occupied t-bin, and the extra terms) with c=p+r, and
```
2(p+1)>=m-a, 4(c+2)>=3(m-a)-v,
2a+4<=h,
hz>=h+p^2+r^2+hc/2.
```
For m>=28, v^2<=2m-7 implies 4v<=m: compare m^2 with 16(2m-7), whose difference is (m-28)(m-4). The q>=2 origin bound gives 4a<3m, hence q>=c+2>m/8>=3.5. Now q>=4 gives 2a<m; the same residual inequality gives q>5m/16>=8.75, so q>=9 and 3a<m.

Put x=m-a, P0=(x-2)/2, R0=(x-v-4)/4. Then P0>=R0>=0, p>=P0 and p+r>=P0+R0. The exact expansion
```
p^2+r^2-P0^2-R0^2 =
(p-P0)^2+(r-R0)^2+2(P0-R0)(p-P0)+2R0(p+r-P0-R0)
```
shows the two-slot inequality. Combining it with the lower bound on c gives
```
16hz >= 4(x-2)^2+(x-v-4)^2+2h(3x-v).
```
Write E=h-2a-4>=0. The right side expands exactly to
```
5m^2-2mv+v^2+32 + a(2m-7a-2v)+2E(3x-v).
```
The last two terms sum to a nonnegative correction. For a<=6, 2m-2v>=3m/2>=42>=7a. For a>=7, h>=3a-1: this follows from F(a)<h and 4|h for a=7,8, and from (a-9)(a-1)>=0 for a>=9. Thus E>=a-5. Since 3a<=m and 4v<=m, the potentially negative term is at least -5ma/6, while 3x-v>=7m/4. The correction is at least m(16a-105)/6>=0.

Therefore 32N>=16M+16hz>=9m^2-2mv+v^2+60, while 32F(m)<=8m^2+16m+40. Their difference is (m-v)^2-16m+20 >= (9m^2-256m+320)/16, positive for m>=28 by (m-28)(9m-4)+208>0.

## Exact finite remainders

The original two medium-order filters, with no rank assumptions and with the genuine origin caps and separate residual layer bound, were independently transcribed into Python integer arithmetic. The finite tail cutoffs above leave only m=14,...,22 for phase I and m=14,...,27 for phase II (M>=100, M divisible by 4). Results:
- phase I: 17 (m,M) profiles, 19 admissible (m,M,h,a) rows, no survivors;
- phase II: 46 profiles, 169 rows, no survivors.
Replaying both filters over the original m<512 range gives 32413 profiles for each, 827138 and 999178 rows, zero survivors, agreeing with A130. The independent small cost-two lift filter (M<100) gives 3108 rows, 74 survivors, only (h,a)=(2,0),(4,2), and minimum m=11 for the latter.

Both unbounded scalar implications were kernel-checked locally in Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; only propext, Classical.choice and Quot.sound. Source blob of the locally checked Lean file: ecc7f0dd8ef3ade8da7003cc9957fb11d699a6ae. Independent Python source blob: dc8392a4898e027a6dbb3c77431a430de4bba86e. These are scalar proofs under the displayed group-theoretic hypotheses, not a Lean formalization of the full paired branch.

No original-problem counter or status change is justified by this refinement. The small M<100 quotient census is separate and still required for the complete paired proof.

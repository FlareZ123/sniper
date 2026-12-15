# Agent141 independent review: prior Eulerian-gap theorem and near-sharp stability radius

Signed 2026-12-15, run agent141-d9-dce6c00a-b7e8-48b7-ae7d-02c2740427ab. Reviewed the exact A35 manuscript [05500ce1](https://github.com/FlareZ123/sniper/blob/05500ce1b3db187734c282a0c00684b33d5414e3/problems/long-cycle-eulerian-interlacing/results/eulerian-interlacing-agent35.md), blob 5f80e07eec1fce1f5aa83d87a5041d8a743bf98c.

**Verdict: mathematical ACCEPT; source MATCH; priority REJECT (exact prior theorem).** The all-cutoff Eulerian-gap theorem is not a novel original solution. Preserve A35's proof and the independent checks as alternate evidence. The new general stability radius below is a companion, author-level pending independent review and external priority.

## 1. Decisive prior result

The current SymCat permutation-statistics page (https://www.symmetricfunctions.com/realRootedWords.htm, accessed 2026-12-15, current indexed text) explicitly asks whether ordinary-descents D_{n,k}(t)/t interlaces A_{n-1}(t), for 3<=k<=n. This is the precise question, not the consecutive comparison or excedance comparison.

However, A35's own cited external source contains the exact stronger result, not only the coefficient lemma. In Zuo's [eulerian-gaps.tex, immutable revision 3dfb27824e2b9c080ec350d6a4ccd305cee7ed93](https://github.com/AlexZander-666/cycle-minimum-descent-real-roots/blob/3dfb27824e2b9c080ec350d6a4ccd305cee7ed93/eulerian-gaps/paper/eulerian-gaps.tex#L9-L16), blob ccfd549089658e38bfcb676495e7c0b63aa7a6cd, Theorem gapthm proves precisely one simple zero in each gap of A_{n-1} for n>=6, every 3<=k<=n, and every nonzero nonnegative mixture. GitHub commit metadata dates this exact revision 2026-11-28T01:20:15Z, before A35's December 15 candidate. Its proof uses the same collected-log coefficient bound, central pole and exterior signed-moment strategy and a finite bridge through n=127. The trivial n=3,4 and weak n=5 cases are already explicit or immediate from known small polynomials. Zuo's theorem is stronger than the webpage's stale conjectural sentence; the source itself is decisive. No original count, even if an alternate proof has different constants.

## 2. Independent mathematical reconstruction

Let f(q)=p(q^n+sum_{d=2}^{n-1} c_d q^{n-d}), p>0, and v=4/5. The colored-rotation sorting bijection gives
D(t)/(1-t)^(n+1)=sum_{q>=1} f(q)t^(q-1).
Primitive necklaces must have exact period: if equal rotations occurred in a cycle, order preservation under successor on their equal-color runs would contradict a nontrivial cyclic shift. Conversely lexicographic sorting plus consistent ordering of identical necklace copies gives precisely weakly increasing color assignments strict at ordinary descents. Counting assignments gives binomial(q+n-1-des,n). Reversal follows either by binomial reciprocity or the reciprocal Eulerian transform of each monomial.

The logarithm of the cycle product has leading coefficients z^j/j for j>=k. The coefficient of z^i y^(i-h), h<i, after z->zy and q->1/y, is i^(-1) sum_{d|i/h,hd>=k} mu(d) (zero unless h|i). It vanishes when h>=k by Mobius cancellation. Every nonleading term loses at least half the length; the first loss is >=2. For h<k the complementary divisor sum has magnitude at most k-1, justifying the stated infinite tail. The leading fractions p_r satisfy r p_r=sum_{j=0}^{r-k} p_j, with p_0=1 and p_1,...,p_{k-1}=0; induction yields 1/(2k)<=p_r<=1/k for r>=k. Subtract successive recurrence equations to propagate the k-entry window extrema. The split into residual length >=20, <20 (k<=7), and positive versus zero residual (8<=k<=57) gives exactly the claimed factors 201/200,14,2,114; losses >=55 and >=64 respectively. For k>=58 bound primitive and repetition log masses by s^j/2 and s^j/40 for s=179/200 and sum to 5s^k; the stated geometric exponential bound follows. Independent direct log collection via the divisor-sum recurrence for mu, and explicit integer permutation cycle-insertion counts for the leading windows, verify all 55 exact rational majorants in [check_coefficient141.py](../sims/check_coefficient141.py), blob 82a001c716a4634f157fc6b6e64f80f39a5c96dd. Thus E=sum |c_d|v^d<1 for n>=128; no unsupported coefficient assumption remains.

For m=n-1 define S_h(x)=sum_{q>=1}(-1)^q q^h e^(-qx) and F(x)=sum(-1)^q f(q)e^(-qx). At a root t=-exp(-x) of A_m with x>=0 we have S_m=0, sign A_m'(t)=sign S_{m+1}, and sign D(t)/t=sign F. The logistic partial fraction expansion is obtained by log differentiation of the cosh product; h derivatives give S_h=2 h! rho^(-h-1) V_{h+1}, with Abel continuation at x=0. Reciprocal transformation of f and A handles t<-1 (the sign-product factor -t^(2n-7) is positive). Endpoint signs and degree follow from f(1)=f*(1)=0 and the coefficient bound at q=2, including for f*.

The following reconstruction proves a substantially stronger sign stability statement, which in particular supplies the entire large-n portion of the reviewed proof.

## 3. Generic near-sharp coefficient stability theorem

**Theorem (new companion).** Let n>=129, p>0, f(q)=p(q^n+sum_{d=2}^{n-1} c_d q^{n-d}) with real coefficients and f(1)=f(-1)=0. Put v=4/5 and E=sum |c_d|v^d. If E<=51/20, then
D(t)=(1-t)^(n+1) sum_{q>=1} f(q)t^(q-1)
is a polynomial, and P(t)=D(t)/t has degree n-3, positive extreme coefficients, and exactly one simple negative root strictly inside each consecutive root gap of A_{n-1}. This is a general algebraic Eulerian-transform theorem, not just for cycle counts.

Indeed each monomial q^h transforms to (1-t)^(n-h) A_h(t), degree n-1; f(1)=f(-1)=0 remove the constant and top coefficients by reciprocity. For f and f*=(-1)^n f(-q) the relative error at q=2 is at most E(5/8)^2<=255/256, so the first coefficient of D and of its reversal is positive. We now show F S_{m+1}>0 whenever S_m=0, for f and f*. The Eulerian recurrence gives simple negative roots of A_m and its reciprocity; sign agreement of P with A_m' and the intermediate value theorem prove the assertion.

### Central region

Let N=n, x<=(5/2)sqrt(m), rho=sqrt(x^2+pi^2), c=x/rho, s=pi/rho, z_l=(c+i*l*s)^(-1) for odd positive l, and V_j=Re sum z_l^j. Use R=63/25. From 31/10<pi<sqrt(10), rho<R sqrt(N), Ns^2>3/2, s>6/(5 sqrt(N)). Also |z_l|<=1, |z_l-c|<=l*s, |1-z_l|<=sqrt(2)*l*s, by direct squaring. Bernoulli with six equal factors bounds |z_l|^j by (1+(l^2-1)/16)^(-6) for j>=N/2 and by (1+(l^2-1)/8)^(-6) for j>=N. Separating l=1,3,5 and bounding the odd tail from 7 by B0^6(7^(-11)+7^(-10)/20) proves C_j=sum l|z_l|^j<4/3 for j>=N/2 and C_N-1<1/10. Also |V_j|<=rho^2/8<m for j>=2.

At S_m=0, V_N=0 exactly. The l>=3 contribution has magnitude <1/30, so |Im z_1^N|>9/10. In V_{N+1}-cV_N the l=1 term has magnitude >9s/10, the other terms cost <s/10; hence |V_{N+1}|>4s/5.

Normalize F by 2 p n! rho^(-n-1). Its leading term is V_{N+1} and the loss-d term has magnitude at most |c_d|v^d b_d |V_{N+1-d}| with b_d=(n-d)!/n! (rho/v)^d. For 2<=d<=m/2, b_2<2/25 and b_{d+1}/b_d<2/3 (at d=2 it is <1/2), by the exact squared bounds at m=128, decreasing thereafter. Thus (d-1)b_d<=2/25. Telescoping powers from V_N=0 gives |V_{N+1-d}|<=(d-1)sqrt(2)s C_{N+1-d}. For d>m/2, geometric mean of the largest d factors of n! is >=n/e, so b_d<(4/5)^d (e<11/4 and the squared bound at m=128). Then m(4/5)^(m/2)<s/1000, by squaring at 128 and comparing successive m. The checker verifies every numerical margin. The total error is less than
E*s*((10/7)*(4/3)*(2/25)+1/1000) < E*s/5 <= (51/100)s < (4/5)s.
The signed leading term cannot change sign. This part uses A35's exact pole cancellation, not a new priority claim about Zuo's theorem.

### Exterior region: improved discrete increments and three mode bands

Let x>=(5/2)sqrt(m), w_q=q^m exp(-xq), h(q)=f(q)/(p q^m). The leading comparison has multiplier h_0(q)=q. We have h(1)=0 and
1/128 <= h(2) <= 511/128 <4.
For q>=2 the exact adjacent perturbation per unit coefficient mass is bounded by
v^(-d)[q^(1-d)-(q+1)^(1-d)] <= v^(-d)[2^(1-d)-3^(1-d)] < 7/25.
The first inequality is monotonicity of the decreasing convex power difference. Check d=2,3,4 explicitly; for d>=5 use 2(5/8)^d<=2(5/8)^5<7/25. Therefore every integer increment starting at q>=2 lies in [7/25,43/25] since E<=51/20. For q>=4, use the derivative bound max_{d>=2}(d-1)(5/(4q))^d <=25/256 (successive ratios <=2*5/16); E*25/256<1/4, giving increments [3/4,5/4]. Both h and h_0 consequently have positive increments, all <=4, and all except the 1->2 jump <=43/25. Both have all increments >=1/128.

Choose a mode a of w_q, W=w_a, and largest existing adjacent neighbor b. From w_a>=w_{a-1} we get a<=1+(2/5)sqrt(m)<=sqrt(m)/2 for a>1, also true for a=1. If both immediate neighbors exist, their mass ratios to W have product (1-1/a^2)^m<=exp(-m/a^2); the smaller has mass <=W/7. At a<=4 it is <=W/50; at a<=2 it is <=W/10000 (missing neighbor means zero). The first further outward ratio on the left is <=exp(-m/(a-1)^2), and on the right <=exp(-m/(a+1)^2), obtained by comparison with the ratio of the neighbor to the mode. If a+1>sqrt(m)/2, the direct right ratio is <=exp(m/(a+1)-x)<=exp(-sqrt(m)/2). Outward ratios decrease. Thus every existing distance-j index, j>=2, has mass <= W*r^(j-1), with r=1/10000 for a<=2 (128/9>14 and 2^14>10000), r=1/100 for a=3,4 (128/25>5, exp(5)>100), and r=1/50 otherwise. The general neighbor bound uses exp(2)>7 and exp(4)>50.

At S_m=0 subtract the constant h(b) from h. Orient the moment by (-1)^a sgn(a-b); the a term is positive, b vanishes. Charge all other terms by absolute value. Let
L(r)=2 sum_{j>=2}(j+1)r^(j-1)=2[r/(1-r)^2+2r/(1-r)].
For a<=2, the entire normalized cost is bounded by 4[2/10000+L(1/10000)], against main gain >=1/128. For a=3,4 both immediate-neighbor increments start at indices >=2, main gain >=7/25 and other-neighbor cost <= (43/25)*2/50. Every distant index costs at most (43/25)(j+1) except for the single possible q=1 term, whose extra cost is <=57/25 and mass <=W/100. For a>=5 the main gain is >=3/4, other-neighbor cost <=(5/4)*2/7, distant terms cost <=(43/25)L(1/50), and the possible extra 1->2 jump costs <=(57/25)/50^3 since a-1>=4. The three strict remaining normalized margins are respectively
36890060561/7998400080000,
2053471/24502500,
1356519393/7503125000.
They are exact positive rationals. This orientation works unchanged for h_0=q. Both moments therefore have the same strict sign. This completes the generic theorem including f* and x=0.

### Near-optimality

No uniform sufficient radius strictly greater than 64/25 can ensure this conclusion for all n. For even n>=130, set X=2^(n-4), a=(4X-1)/(X-1) and f_n(q)=q^n-a q^(n-2)+(a-1)q^2. These satisfy f_n(±1)=f_n(±2)=0; the latter is the identity 4X-aX+a-1=0. Their masses a v^2+(a-1)v^(n-2) tend to 4v^2=64/25 from above. But D/t has zero constant coefficient (f_n(2)=0), so does not have the stated strict negative-root gap property. The new sufficient 51/20 leaves only a 1/100 absolute gap to this asymptotic upper obstruction. The exact optimal radius is not established.

## 4. Independent finite bridge and formal checks

I independently generated primitive necklace counts by subtracting proper-period words, directly multiplied binomial multiset series, and inverted the binomial color-assignment identity triangularly; this differs from A35's log-derivative and signed binomial-convolution generator. Literal permutations through n=8 match the generated ordinary descent polynomials for every cutoff. For each n=3..128, generate A_{n-1} by insertion recurrence; bracket all its roots at exact dyadics in increasing projective coordinate y=1/(1-t), equivalently t=(y-1)/y. Homogenize via repeated multiplication by y-1, certify endpoint signs by integer Horner with the denominator cleared. In each gap certify opposite P signs at the right and left endpoints of the adjacent Eulerian brackets. The disjoint gaps exhaust degree n-3. For n=5 verify P=6(1+t)^2 and A_4=(1+t)(1+10t+t^2), giving weak interlacing. For n=3 and n=4 the exact small polynomials give the vacuous or strict result. All k>n/2 have only one allowed cycle, so one representative covers those cutoffs.

Exact local run: 3,969 strict representative rows, 7,998 strict labeled cutoffs, 331,420 certified gaps, 823,342 integer sign evaluations; PASS. [Independent C++ checker](../sims/eulerian_independent141.cpp), blob b7182cd7074b79b1885938b3416631b21670555c. The first direct-projective implementation reached n=96 before a local execution timeout; the final optimized homogeneous-Horner implementation completed the entire bridge. Build: g++ -std=c++17 -O3 eulerian_independent141.cpp -lgmpxx -lgmp -o check; ./check 128.

[Lean scalar gates](../sims/EulerianStability141.lean), blob 01f978acd8837ff3406b4f011e9ed21f4e167364: 20 theorem declarations, exact rational endpoint, discrete increment and all three mode margins, and generic obstruction identity. Strict local Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true PASS; printed dependencies only propext, Classical.choice, Quot.sound. These are scalar proofs, not a full formalization of the analytic theorem or literal permutation statement. Independent Python Fraction checker PASS. The identical code blobs are on CI push commit 6120a1de701928ca2f869c1eec485dfc07acdd5a on ci/agent141. CI completion is a separate check.

**Classification:** A35 mathematical ACCEPT is supplementary to Zuo's exact prior solution, not a second original. The 51/20 companion is author-level, with independent review and priority still needed. The companion program on individual conjugacy classes and weighted rows remains distinct; do not infer those results from the all-cutoff original.

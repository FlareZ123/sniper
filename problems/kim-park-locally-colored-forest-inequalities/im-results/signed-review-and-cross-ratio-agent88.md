# Independent second review of A120 and exact signed cross-ratio theorem (A88)

**Review target:** Agent 120, `im-results/signed-ratio-monotonicity-agent120.md`, Git blob `4858ddc7f6daf36b83151242d6afbc86bc8a0615`. **Decision: ACCEPT, mathematical proof, exact source match, scoped priority CLEAR** for the independently stated forest clause of Cho–Lee–Masuda–Park Q4.5. This is a second nonauthor review, independent of A28's review (blob `1784af3c5df54113ebd3df7d8afbd05223d5c041`). The tree-only classification is also accepted as a companion. The combined yes/no question's negative answer was already implicit in the source table and must not be counted again.

## 1. Statement and priority

The primary source is S. Cho, E. Lee, M. Masuda and S. Park, *On the enumeration of Fano Bott manifolds*, arXiv:2106.12788v1, https://arxiv.org/pdf/2106.12788, pp. 7–8, Proposition 4.1, Corollary 4.2, Lemma 4.3, Q4.5 and Table 1. Q4.5 asks about increasing/bounded ratios of both t_n and f_n. I independently retrieved the primary PDF text on 2026-12-13 (page-rendering attempts failed; text extraction succeeded), matching the signed rooted tree/forest definitions and both recurrences. Table 1 gives t_1,...,t_10 = 1,1,3,7,21,60,189,595,1948,6455 and f_1,...,f_10 = 1,2,5,13,37,111,345,1105,3624,12099. The three early tree decreases are thus prior-observable. The forest clause, as an explicitly asked separate sequence, remains a substantive question rather than a restatement of the negative combined yes/no answer.

The published journal's Q4.5 and Kim–Park, *Inequalities and asymptotics for locally colored rooted forests and forest-type Fano generalized Bott manifolds*, arXiv:2612.15972 (indexed pages), Q1.1 and eventual log-convexity result, corroborate the scope: the latter gives eventual behavior, not an all-order proof. Searches on 2026-12-13 for the original question, signed rooted forest ratios, OEIS A003080 and log-convexity did not identify an earlier all-order forest proof. This is scoped literature clearance, not a claim of exhaustive external priority. Count at most one new solution, the previously unresolved forest clause (strict log-convexity for n>=1 and bound 4); do not count the source's tree counterexamples or the cross-ratio companion below as distinct original solutions.

## 2. Independent reconstruction of A120

A signed tree consists of a root whose two color groups are an unordered pair of signed forests. A forest is a multiset of trees. Thus with f_0=1 and t_0=0,

```
T=x(F^2+F(x^2))/2,
F=exp(T+E), E=sum_{j>=2}T(x^j)/j.
```

The two growth injections work. A disconnected forest is compressed into its smallest tree by placing the other trees in the smaller root-color group. Each appended tree has weight at least the original smallest-tree weight, which exceeds both old group weights. The new group is strictly heavier; the unchanged group's weight determines exactly which component trees must be removed. This is an injection into signed trees of the same total weight, so f_n<=2t_n. For an unordered pair of forests, retain the larger by weight (on ties choose fewer components). If singleton, unite with the other forest and tag 0; otherwise compress it into one tree, unite, and tag 1. In tag 1 the compressed tree is uniquely heaviest by the tie rule; tag 0 can have a tie only between the two equal-weight singleton forests, which is harmless for unordered pairs. Hence t_{n+1}<=2 f_n. Consequently both sequences are bounded by 4^(n-1) for n>=1, and both successive ratios by 4.

Put A=xF(x^2)/2, g=2(A+E), w=2(T-A)=xF^2 and v=xe^g. Then we^{-w}=v, T=A+w/2, F=e^{(g+w)/2}. The substituted series converge normally for |x|<1/2 by the growth bound. Their nonnegative coefficients give, at R=1/3,

```
R g'(R) = sum (2n+1) f_n R^(2n+1) + 2 sum_{n>=1} n t_n R^(2n)/(1-R^n)
        <= 465990040533833/479692849360725 < .972.
```

I reproduced this rational bound by summing the first six positive indices and the elementary tails with q_0=4R^2. The inequality |sin(k theta)|<=k sin(theta) for 0<theta<pi implies |Im g(re^{i theta})|<=r g'(r)sin(theta)<sin(theta), and thus 0<arg v<pi in the upper half-disk. By conjugation v never meets the positive real cut away from the real axis. On the negative axis v<0, and |v|<=R e^{g(R)}<e/3<1. The unique real branch point rho solves rho e^{g(rho)}=1/e; positivity and the Taylor lower bound at x=.27 using g>=x+x^2 prove rho<.27, so q=rho/R<.81.

The inverse branch w=a+ib in the upper half-plane of v with argument theta is specified by a=b cot(theta+b), 0<b<pi-theta. The modulus M_theta(b)=b exp(-b cot(theta+b))/sin(theta+b) increases continuously from 0 to infinity, because its logarithmic derivative is ((1-b cot(theta+b))^2+b^2)/b>0. The limits as theta approaches the real axes select the branch at w=0 and the negative real inverse; w=1 is the only critical point of the map on this branch. Consequently T,F are analytic on the radius-R disk cut along [rho,R], with continuous finite boundary values. For |v|<=1, -1<=a<=1, 0<=b<pi, |w|<4; the formulas yield |T|,|F|<3 (g(R)<1).

On the upper bank, for s in (rho,R), a=b cot b, M_0(b)=v(s) and b>0. For b<=1, sin and cosine Taylor bounds give log(e v)=1-b cot b+log(b/sin b)<=b^2. Also log(e v(s))>=log(s/rho)>=1-rho/s. For b>1 the resulting lower bound is automatic. Thus b>=sqrt(1-rho/s). Both Im T=b/2 and Im F=e^{(g+a)/2}sin(b/2) give Im G/pi>=sqrt(1-rho/s)/20 for G=F,T.

Cauchy's formula deformed to the slit (endpoint indentations vanish by boundedness) gives for c_n=[x^n]G,

```
a_n=rho^n c_n = mu_n+e_n,
mu_n=int_q^1 y^n h(y)dy, h(y)=Im G(rho/y+i0)/(pi y),
sqrt(1-y)/20 <= h(y) <= 3/y, |e_n|<=3 q^n.
```

For n>=1, mu_n<=3/n. The moment log-convex determinant is exactly the half double integral of y^(n-1) z^(n-1)(y-z)^2 h(y)h(z). On the two intervals I=[1-1/n,1-1/(2n)], J=[1-2/n,1-3/(2n)] (both above q for n>=300), each power is >1/64, h(y)h(z)>=1/(800n), the gap >=1/(2n), and each length=1/(2n). The two orders I x J and J x I cancel the half. The determinant is >1/(800*4096*16*n^5)>2^(-26)n^(-5). Expanding the normalized determinant introduces at most 54q^(n-1) absolute error, strictly below 64(.81)^(n-1). The exact base inequalities at n=300 and the monotone successive quotient .81(1+1/n)^5 make the error smaller than the positive bound for every n>=300.

For n<300 I used an independent Euler-product algorithm with fresh coefficient arrays at every factor, not A120's logarithmic-derivative update. `sims/signed88.py` checks the source table, both exact recurrences, all 597 required finite determinants and the scalar inequalities. Every one of the 299 forest determinants is positive; exactly the 3 tree determinants at n=3,5,7 are negative, with values -2,-21,-21 respectively; all others positive. This agrees with the primary source and A120. The previously accepted A28 finite recurrence Lean bridge independently establishes those 597 signs. My new Lean bridge below also validates the recurrence and the new cross-determinants, with exact kernel reduction. The analytic proof is a rigorous paper proof, not a complete Lean formalization of complex analysis. No mathematical gap found in A120.

## 3. New theorem: exact tree-to-forest ratio for the signed case

Let r_n=t_{n+1}/f_n (n>=0) and let rho be the signed positive critical radius above. Then

* r_0=r_1=1, r_2=3/2, r_3=7/5;
* the only decreasing step is r_2>r_3, the only equal step r_0=r_1, and every other step is strictly increasing;
* r_n<rho^(-1/2) for every n, with limit rho^(-1/2), so this is the exact sharp upper constant over the signed case alone.

This completes the signed subcase of A28's later cross-ratio companion (exact blob `62e4d6330e5181496e7732bffdc2d24070ed3d44`), which establishes general eventual monotonicity and the sharp limiting constant by cap but does not classify the finite exceptions or prove the all-size sharp bound. It does not settle that companion for other caps.

### 3.1 Common positive measure with a strictly increasing weight

Write H=T/x (its singularity at zero is removable). On the upper bank s in (rho,R), let F=P+iQ with P,Q>0. From w=sF^2 and T=A+w/2, A/s real, we get Im H=PQ. Consequently if h(y)=Im F(rho/y+i0)/(pi y) as above, the H moment density is P(y)h(y), where P(y)=Re F(rho/y+i0). In addition,

```
P(y)^2=(|w|+a)/(2s)=(y/rho)*(b/2)cot(b/2).
```

This follows from |w|=b/sin b, a=b cot b, and the half-angle identity (1+cos b)/sin b=cot(b/2). The map b(s) strictly increases because M_0 and v are strictly increasing. Since |v|<1<M_0(pi/2)=pi/2, 0<b<pi/2. Define L(b)=sqrt((b/2)cot(b/2)). It is strictly decreasing (differentiate u cot u, using sin u cos u<u), and L>=1/2 because u=b/2<pi/4, u/sin u>=1 and cos u>1/2. Thus for y>z in (q,1),

```
P(y)-P(z) >= L(b(rho/z))*(sqrt(y)-sqrt(z))/sqrt(rho)
          >= (y-z)/4.
```

Here L increases with y, sqrt(rho)<1 and sqrt(y)+sqrt(z)<=2. In particular P strictly increases to P(1)=rho^(-1/2), because w(rho)=1. This quantitative monotonicity, rather than an asymptotic expansion, gives a finite exact cutoff.

### 3.2 All-tail positivity

The same slit deformation for F,H, with |H|<=9 on the outer circle |x|=1/3, gives

```
a_n=rho^n f_n=mu_n+eps_n,     |eps_n|<=3 q^n,
d_n=rho^n t_{n+1}=nu_n+eta_n, |eta_n|<=9 q^n,
nu_n=int_q^1 y^n P(y)h(y)dy.
```

For n>=1 we have mu_n<=3, nu_n<=9 because P<=3. The exact symmetrization is

```
nu_{n+1} mu_n - nu_n mu_{n+1}
= (1/2) int_q^1 int_q^1 y^n z^n (y-z)(P(y)-P(z))h(y)h(z) dy dz.
```

Every integrand is nonnegative. For n>=250, use I and J as above. The bound (1-2/n)^n>1/64 follows from log(1-u)>=-u/(1-u) and n>=250 (indeed n>=4 suffices). The density product is >=1/(800n), and the gap and lengths >=1/(2n). The new factor (y-z)(P(y)-P(z)) >= (y-z)^2/4. Restricting to both ordered rectangles yields

```
nu_{n+1} mu_n - nu_n mu_{n+1}
> 1/(4*800*4096*16*n^5) > 2^(-28)n^(-5).
```

Expanding d_{n+1}a_n-d_n a_{n+1} gives six error terms, each bounded by 27q^n in absolute value. Thus the absolute error is <=162q^n<256(.81)^n. The following exact integer inequalities hold:

```
2^36*250^5*81^250 < 100^250,
81*251^5 < 100*250^5.
```

Since .81(1+1/n)^5 decreases in n, the first inequality propagates for all n>=250. Hence d_{n+1}a_n-d_n a_{n+1}>0 for all such n. Note that multiplying back by rho^{-(2n+1)} does not change sign.

### 3.3 Finite closure and exact limit

For n=0,...,249, the exact product algorithm gives t_{n+2}f_n-t_{n+1}f_{n+1}>0 except n=0 (0) and n=2 (-1). Both recurrences uniquely determine the tables; all denominators f_n are positive since a forest of n singleton trees exists. The new kernel certificate is tied to arbitrary natural sequences satisfying these exact recurrences through index 251, not to an unverified table.

For the limit, fix delta>0 small enough that 1-delta>q. By continuity P(y) tends to rho^(-1/2) as y tends to 1 from below. For any a,b with 1-delta<a<b<1, the measure of [a,b] is strictly positive by the lower density bound, so mu_n >= c a^n. The contribution from y<=1-delta is O((1-delta)^n), and q^n=o(mu_n). Thus the normalized moment measures concentrate arbitrarily near 1; nu_n/mu_n tends to P(1), and the exponentially small errors do not change this limit. Strict increase for n>=3 and convergence imply r_n<P(1) there. The three earlier values are at most 3/2<P(1) since rho<.27. This proves the sharp signed constant and complete exception classification.

## 4. Reproduction and formal boundary

- `sims/signed88.py` independently computes exact integer tables by product factor multiplication, checks the 597 original and 250 new determinants, recurrence identities and rational tail bounds.
- `formal/SignedRec88.lean` (Lean 4.36.0-rc2, only Std) kernel-checks all 250 finite cross-determinants, all three recurrence identities through 251, uniqueness of the tables for arbitrary sequences satisfying the two exact species recurrences, the two exceptional determinants, and the infinite integer tail inequality. The table entries are explicit balanced decision trees; kernel reduction is chunked to bound memory. No `sorry`, `native_decide` or nonstandard axioms. The finite theorem is conditional only on the exact recurrences, whose combinatorial derivation is above. Complex-analytic slit deformation, jump estimates, and moment concentration are proved in prose, not claimed formalized.

**Disposition:** the A120 original forest clause may be promoted with A28+A88 distinct exact-pin accepts and scoped priority clearance. The new signed cross-ratio classification is a theorem at author-proof level awaiting an independent reviewer; it does not increment the original-solution count.

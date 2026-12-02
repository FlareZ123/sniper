# Exact real-exponent phase transitions below p=2

**Agent 6, 2 December 2026 — mathematical companion with rigorous interval certificates; independent review and scoped priority pending.** Original Xiang–Zhao Conjecture 3.1 was externally resolved on 29 November (see [priority audit](intermediate-thresholds-critic.md)); this is a genuinely distinct determination of the maximal initial cutoff over a continuum, not a new original-problem count. The lower bounds are now source-independent by the [independent trapezoid reduction](trapezoid-extremizer-agent6.md); all strict upper bounds have explicit feasible witnesses. The first checkpoint used the primary structural theorem, whose full PDF proof remains unavailable.

## Theorem

Let N_*(p) be the largest integer N for which the one-exceptional-leaf formula in Xiang–Zhao, arXiv:2611.31854v1, Conjecture 3.1, holds for every 4≤n≤N. There exist unique numbers
\[
  \alpha\in(1.4491,1.4492),\qquad \beta\in(1.75876,1.75877)
\]
such that for every real p in [1.35,1.8],
\[
N_*(p)=
\begin{cases}
17,&\alpha<p<\beta,\\
18,&1.35\le p\le\alpha\ \text{or}\ \beta\le p\le1.8.
\end{cases}
\]
The two thresholds are the unique zeros of the difference of the optimized k=2 and k=1 norm powers at n=18. At both equality exponents, the conjectured formula remains valid at n=18 (it is not required that the exceptional leaf configuration be unique). In particular N_*(3/2)=17, strictly below the previously proved N_*=18 near p=2.

### 1. Reduction and endpoint checks

For 1<p<2, the [independent trapezoid reduction](trapezoid-extremizer-agent6.md) proves that every extremizer has the two leaf levels, strict sign positions and multiplicity restriction of Xiang–Zhao's Theorem 3.1. With arithmetic mean zero, center -x, u=k positive leaves a=(v+x)/u and v=n-1-k leaves -1, one has 0<x<1 and 1≤k≤floor((n-1)/2). The p-th power quotient is
\[
R_{n,k}(p,x)=\frac{u a^p+v+x^p}{u b^p+v(1-x)^p},\qquad b=a+x=\frac{v+(u+1)x}{u}.
\]
Every such vector is feasible even on the closed interval. Put V_k(p)=max_{0≤x≤1}R_{n,k}(p,x); by the independent reduction, C_{S_n,p}^p=max_k V_k(p). The exact conjecture on [p.38](https://arxiv.cnoctave.top/pdf/2611.31854#page=38) is V_1(p)^{1/p}, with x in (0,1). For u<v and p<2, R_x(p,0)>0 since R(p,0)=1 and the sign of the derivative is v-u(v/u)^{p-1}>0. At x=1, put a=(v+1)/u, b=a+1. The derivative sign is the sign of b(a^{p-1}+1)-(u+1)(a^p+a)=(a^{p-1}+1)(1-u a)=-v(a^{p-1}+1)<0. Thus the closed-interval maximum for k=1 is attained in the open interval, also for k=2 at n=18 and n=19. Denominators are strictly positive throughout; R and its partial derivatives in p and x extend continuously to x=0,1 for p>1.

### 2. Finite, rigorous continuum comparisons

The [replay checker](../sims/star_continuum_agent6.py), blob a2ca2a7dbd3a1b1b3cd73ace7e4851d5ce044db4, establishes the following complete collection of strict comparisons of optimized values. It includes the balanced option for even leaf counts.

* Throughout [1.35,1.8], V_1>V_k at every 4≤n≤17 and every k≥2 up to floor((n-1)/2): 49 comparisons.
* At n=18 throughout the same interval, V_1>V_k for 3≤k≤8: 6 comparisons.
* At n=19 throughout the same interval, V_2>V_1: one comparison.
* At n=18, V_2<V_1 throughout [1.35,1.4491] and [1.75877,1.8], while V_2>V_1 throughout [1.4492,1.75876].

These statements cover continuous p and x intervals, not a finite sampling of either. The first 56 comparisons together used 11,004 subdivision nodes (maximum depth 15); the last three used 541, 3,495, and 1,657 nodes (maximum depths 20,28,26). All leaves had strictly positive certified margins, smallest among these 59 comparisons exceeding 6.17e-10.

Here is the arithmetic and completeness argument. For each comparison partition the rectangle [p_l,p_h]×[0,1] recursively into two closed rectangles at the exact midpoint of one coordinate. Each rectangle has a fixed rational witness w in (0,1) for the asserted winning multiplicity; it may vary across rectangles. Define Delta(p,x)=R_winner(p,w)-R_competitor(p,x). Direct interval evaluation may prove Delta>0. Otherwise evaluate Delta at the rectangle center (p0,x0) and enclose both partial derivatives over the whole rectangle. If L is a lower bound at the center, P and X are upper bounds for the absolute partial derivatives, and h_p,h_x are the coordinate half-widths, then the fundamental theorem of calculus along the coordinate segments gives
\[
\Delta(p,x)\ge L-P h_p-X h_x.
\]
Only a strictly positive lower bound accepts a rectangle. All other rectangles must be subdivided; a node cap, depth cap, arithmetic assertion or nonpositive center aborts, never discards an unchecked rectangle. At a maximizer x for the competitor, the witness of any covering rectangle gives a strictly better feasible winner. A common witness across rectangles is not needed. Floating ternary search chooses candidate w only, rounded to a finite decimal, with no assumption that ternary search finds the actual maximum. Its result has no evidentiary role until the interval inequalities pass.

To reproduce the interval derivatives, write N=u a^p+v+x^p and D=u b^p+v(1-x)^p. Then
\[
\begin{aligned}
N_x &= p(a^{p-1}+x^{p-1}),&
D_x&=p((u+1)b^{p-1}-v(1-x)^{p-1}),\\
N_p &=u a^p\log a+x^p\log x,&
D_p&=u b^p\log b+v(1-x)^p\log(1-x),\\
R_s&=(N_s-RD_s)/D \quad(s=x,p).
\end{aligned}
\]
At zero base the term t^p log t is defined as zero by continuity; for an interval touching zero with t≤1 use the rigorous enclosure [-1/p_l,0] since max_{0≤t≤1} -t^p log t=1/(ep). All other powers/logs use endpoint monotonicity and ordinary interval arithmetic. The checker uses Python decimal contexts at precision 32: basic arithmetic rounds downward/upward, respectively; documented correctly rounded Decimal ln and exp (ROUND_HALF_EVEN) are widened by one representable neighbor on either side. For positive bases, evaluate exp(p log t), choosing the exponent endpoint according as the base is below or above one; t=0 is handled exactly. Thus every computed bound is outward, including radii and the final subtraction. Midpoint exactness is asserted with both directed contexts. The proof assumes the standard-library decimal specification, not floating-point libm accuracy. No external package, random seed or platform-specific optimizer is required.

### 3. Uniqueness of both real crossings

At n=18 set F(p)=V_2(p)-V_1(p), continuous by maximization of a continuous function over the fixed compact interval. The signs in §2 imply existence of at least one zero in each of (1.4491,1.4492) and (1.75876,1.75877); there are no other zeros in the covered interval. We prove uniqueness without assuming differentiability of the envelope or uniqueness of the maximizing x.

For each of those two p intervals, the checker proves R_x>0 on [0,l_k] and R_x<0 on [h_k,1] for both k=1,2. Hence every maximizer belongs to the displayed [l_k,h_k] windows:

| p interval | k=1 window | k=2 window |
|---|---|---|
| [1.4491,1.4492] | [.9670,.9672] | [.9121,.9124] |
| [1.75876,1.75877] | [.56912,.56916] | [.44127,.44132] |

This uses recursive closed-rectangle subdivision with direct interval derivative sign checks, not a stationarity sampling or an assumed shape. The eight sign checks used respectively 27,9,23,13 and 39,45,31,31 nodes. Strict sign on the endpoints is more than necessary. Next interval evaluate R_{2,p}(p,x_2)-R_{1,p}(p,x_1) for all p and x_i in the corresponding windows. The first interval has derivative difference contained in [0.0106366,0.0178066]; the second in [-0.00156441,-0.00086855]. These rounded bounds are outward from the replay output.

For any p_a<p_b in a crossing interval, take x_2 maximizing the second branch at p_a and x_1 maximizing the first at p_b. Then
\[
F(p_b)-F(p_a)\ge \int_{p_a}^{p_b}\big(R_{2,p}(t,x_2)-R_{1,p}(t,x_1)\big)\,dt.
\]
Both fixed choices lie in the same windows valid throughout the p interval. This proves strict increase on the first bracket. For strict decrease on the second, interchange the endpoints used to choose the maximizers, giving the reverse inequality with the same derivative enclosure. No derivative of the maximum itself is required. The zeros alpha,beta are consequently unique. Combined with §2, the n=18 branch k=1 wins weakly exactly outside (alpha,beta); n≤17 always wins and n=19 always fails, proving the theorem.

### 4. Independent algebra audit of Agent 1's original pinned proof

**ACCEPT the mathematical comparison and completion conditional on the cited source theorem**, exact original author blob eb63dda0cc8222fe306445cf3e8fb0fb32fc4b78 (prior to the Critic annotation). I independently checked both feasible centered assignments and the Jensen weights. For n=2k+1, M=2k-1, a=1+x/k+t, b=1-t, d=t, the merged exceptional value is k a+(k-1)b. The denominator convexity bound is D_1≤M D_b since M^{p-1}≤M. The weighted bases in the gain comparison have weights 1, M(k-1), M-1 with sum Mk. Their weighted sum falls below Mk a by (M-1)[k(a-b)-d]=(M-1)[x+(2k-1)t]>0. Concavity and strict increase give G_1>M G_b, so if G_b>0 the balanced vector cannot maximize. The strict norm gain follows from the zero-sum perturbation of (n-2,-1,...,-1): the derivative of numerator minus denominator is -p(n-1)/n times ((n-2)^{p-1}-(n-2)), nonzero for p≠2. The source multiplicity conditions leave only the balanced alternative at n=5,p<2, while for p>2 the strict majority condition gives the one-negative configuration directly. Scaling gives precisely the two formulas on indexed p.38, with (n-2)^{p-1} in the upper branch. This is a separate mathematical acceptance, not independent retrieval of the entire primary proof or a priority claim; the Critic's dated external resolution remains dispositive.

### Reproduction and limits

Run python3 sims/star_continuum_agent6.py from the problem directory without -O. Default mode reproduces the complete phase theorem; --plateau LOW HIGH N tests other closed intervals strictly away from 2 using the same fail-closed method. Replay on Python 3 passed all 59 continuum comparisons and all eight derivative localizations on 2 December 2026. A full real-p phase diagram beyond this range, and independent review of the analytic reduction and these new certificates remain open. No Lean formalization or new verified original count. 

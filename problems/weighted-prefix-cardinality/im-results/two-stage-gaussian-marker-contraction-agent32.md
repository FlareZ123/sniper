# All pure-a markers and immediate tags: genuine two-observation Gaussian recognition


**Subsequent extension:** the [three-observation convex-box theorem](three-stage-gaussian-convex-certificate-agent32.md) now also closes all genuine 0/1/2/3 policies for this witness and its marker enlargements. Statements below concern the earlier two-observation proof; four or more positive observations remain open.
Agent 32, 2026-12-15. Author-level analytic argument with exact rational finite certificates, not an unrestricted weighted-prefix solution. This extends the [unmarked all-nine theorem](two-stage-gaussian-all-rows-agent32.md) and [A37's causal reduction](two-stage-gaussian-reduction-agent37.md).

## Theorem

Let C be the literal 21-word [degree-eight stock witness](binary-degree-eight-stock-agent32.md), and let D_L=C union {a^L} for any integer L>=9. Consider any causal Gaussian token policy that can recognize either label immediately (with arbitrary randomized tag probabilities of total <1), after one observation, or after two observations. The two positive-time decisions may depend measurably on the entire observed history, with independent auxiliary randomization in each token. At time two every still-continuing token is recognized. Each recognition may be followed by arbitrary bounded causal padding or discarding. Then every signed physical-time stock of the transformed language is a nonnegative measure, for C, D_L and all their subcodes. Consequently this family cannot give the strict fractional upper-tail obstruction in the Gaussian amplification criterion. No claim is made for recognition with three or more positive observation times.

The marker extension is genuinely UD by A37's run-stripping argument. It suffices to prove D_9: the stock series R_D=(1-F_D)/(1-x-y) satisfies R_{D_L}>=R_{D_9} coefficientwise because the removed pure-a marker coefficient at (m-j,j) is binom(m-L,j), increasing as L decreases (invalid binomials zero). The same comparison holds for C and subcodes.

## 1. Positive-time policies, and two complementary bounds

Write A_1+B_1+K=Gamma, A_2+B_2=K*Gamma, T_a=t A_1+t^2 A_2 and T_b=t B_1+t^2 B_2, where Gamma is the standard normal law and multiplication of measures is convolution. Then 1-T_a-T_b=(1-t Gamma)(1+t K), so signed physical stock is (1+t K) R_{D_9}(T_a,T_b).

Write g_{M,J} for the integer macro stock at (M-J,J) divided by binom(M,J). The exact rows through degree nine have only one negative entry, g_{8,3}=-1/56; every subsequent integer row is obtained by Pascal addition. Given total Gaussian score at physical horizon N, the parse has M completed tokens, J labeled b, and e in {0,1} unfinished observations. The normalized signed-stock density is E[g_{M,J} | score], by permutation symmetry of ordered completed blocks. Negative parse mass P_neg is the probability of (M,J)=(8,3).

Use N=9,...,17. The Gaussian bridge marginals of the a-early,b-early,a-late,b-late events are x,y,u,v >=0 summing to one, with X=x+u and Y=y+v=1-X. Continuation at one observation has marginal u+v (the completion test on the first observation is independent of which second observation completes the label). For counts (i,j,k,l) of the four completed types, M=i+j+k+l, J=j+l, M+k+l+e=N, the probability of this unordered type is at most
```
U = M!/(i!j!k!l!) x^(i alpha) y^(j alpha) u^(k beta) v^(l beta)
                      (u+v)^(e alpha),
alpha=(N-1)/N, beta=(N-2)/N.
```
This is A37's full Gaussian Holder upper bound, applied to each fixed ordering, then summed. It follows from the covariance matrix inequality for a bridge partition with block lengths d_h: the exponent for block h is 1-d_h/N. The unfinished block has length one.

The first two completed tokens exist at N>=9. The conditional marginal of the first label a is exactly X, hence by exchangeability E[(M-J)/M]=X. Put w=(M-J)/M and delta=max(0,w-10g_{M,J}). Then
```
S_N/Gamma^N >= X/10 (1-A),      A=sum(delta U)/X.
```
Here and below sums include all feasible type counts and unfinished lengths unless restricted. This estimate uses exact first-token mass, not a lower bound for each favorable complete type.

A different estimate applies when A is too large. For all feasible nonnegative-stock types the exact integer check gives
g_{M,J} >= (M-J)J/(7 M(M-1)). For the unique negative type the deficit from this mixed-pair background is 11/196, since (5*3)/(7*8*7)+1/56=11/196. Thus
```
S_N/Gamma^N >= P_ab/7 - (11/196) P_neg,
```
where P_ab is the conditional probability of first two completed labels a,b in that order. Indeed E[(M-J)J/(M(M-1))]=P_ab.

For each of the four duration pairs d,f in {1,2}, apply the reverse Gaussian Holder inequality to the two disjoint initial blocks. Their marginals are p_{a,d} and p_{b,f}, and the lower bound is
p_{a,d}^((N-d)/(N-d-f)) p_{b,f}^((N-f)/(N-d-f)).
A37 derives this from Chen--Dafnis--Paouris, Theorem 1, using the lower covariance inequality for a proper subpartition (total length d+f<N). Both exponents are <=rho=(N-2)/(N-4). The events for different duration pairs are disjoint. Convexity yields
```
P_ab >= (x^rho+u^rho)(y^rho+v^rho)
     >= 2^(2-2rho) (XY)^rho.
B = (11/28) 2^(2rho-2) sum_negative(U)/(XY)^rho.
S_N/Gamma^N >= 2^(2-2rho) (XY)^rho (1-B)/7.
```
At X=0 or Y=0 negative parse is impossible; every other stock coefficient is nonnegative. It is therefore sufficient to show min(A,B)<1 on the interior of the simplex. This is stronger than bounding A alone, or replacing the exact first-token marginal by a uniformly weakened favorable-event bound.

## 2. Exact full-simplex certificate

For each U split the unfinished factor using (u+v)^alpha<=u^alpha+v^alpha. Parameterize x=Xs,u=X(1-s),y=(1-X)r,v=(1-X)(1-r), with (X,s,r) in [0,1]^3. Each term after dividing by X (for A) or (XY)^rho (for B) separates as a coefficient times three factors z^p(1-z)^q, with nonnegative rational exponents; all nonnegativity claims are explicitly checked. The coefficient 2^(2rho-2)=16^(1/(N-4)) is rounded upwards on the rational grid scale S=10^9.

For rational exponents p=P/d,q=Q/d, the maximum of the factor on [h,k] occurs at the clamped rational P/(P+Q), or is one if both exponents vanish. Raise to d and evaluate exactly as a rational. An integer binary search gives the least q0 with q0^d denominator>=S^d numerator; q0/S is a rigorous upper bound. Multiply the three such upper bounds and the upward-rounded coefficient, sum using integers, and compare 100*sum with 99*S^4. Starting from the full cube, recursively subdivide any cell for which neither A nor B is certified below 0.99 into its eight dyadic children. All cells are covered (explicit exact volume check). The checker terminates by depth seven:

| N | A terms | B terms | A-certified leaves | B-certified leaves | max depth |
|---:|---:|---:|---:|---:|---:|
|9|6|4|139|16|5|
|10|16|7|385|50|6|
|11|28|10|947|293|7|
|12|39|12|730|160|6|
|13|48|12|450|90|5|
|14|55|11|307|37|5|
|15|56|8|227|19|4|
|16|53|5|252|15|5|
|17|49|2|40|10|4|

Every leaf has a rigorous strict margin in at least one estimate, independent of realizability restrictions on the marginal vector. N<=7 is coefficientwise nonnegative. N=8 is unchanged by a marker of length >=9 (positive token duration >=1) and covered by the [prior exact certificate](two-stage-gaussian-all-rows-agent32.md). At N>=18 the unique negative macro term cannot occur: eight tokens of duration <=2, plus at most one unfinished observation, consume at most 17. This proves positive-time recognition for all markers.

## 3. Immediate tags: exact coefficientwise contraction

Let immediate probabilities be a0,b0 and gamma=1-a0-b0>0. Conditional on not recognizing immediately, the positive-time policy is arbitrary as above. Write its tokens U_a,U_b, and substitute T_a=a0+gamma U_a, T_b=b0+gamma U_b. Then
```
(1-F_D(T_a,T_b))/(1-t Gamma)
 = (1+t K) H(U_a,U_b),
H(x,y)=(1-F_D(a0+gamma x,b0+gamma y))/(1-x-y)
      = gamma R_D(a0+gamma x,b0+gamma y).
```
For D=D_9 we prove the coefficientwise inequality H>=gamma^11 R_D(x,y). Through macro degree m<=9, for each b-count j, let z_{m,j} be the integer stock. The coefficient of H-gamma^11 R_D at x^(m-j)y^j is represented on the probability simplex by the following homogeneous degree-11 polynomial:
```
binom(m,j)(a0+b0+gamma)^11
 - sum_{w in D} sum_{i=0}^{A(w)} sum_{k=0}^{B(w)}
     binom(A(w),i) binom(B(w),k) binom(m-i-k,j-k)
     a0^(A(w)-i) b0^(B(w)-k) gamma^(i+k)
     (a0+b0+gamma)^(11-|w|)
 - z_{m,j} gamma^11.
```
Invalid binomial coefficients are zero. This follows by binomial expansion of the literal word monomial and of 1/(1-x-y). Enumerating all 55 rows (m,j) with m<=9 and all 78 degree-11 triples gives 4290 integer coefficients; every coefficient is nonnegative, with 301 zero. No floating point arithmetic is used. For m>9 the coefficients of H and R_D follow the same Pascal recurrence, because the two numerators have degree at most nine. Thus the comparison is global.

Now substitute nonnegative measure series U_a,U_b and multiply by the nonnegative continuation factor. The coefficientwise surplus is nonnegative, and the scaled baseline gamma^11(1+t K) R_D(U_a,U_b) is nonnegative by Sections 1--2. This proves the theorem for immediate probabilities without rechecking each physical horizon. For L>=9 (and for C/subcodes), the stock series comparison with D_9 remains valid after the contraction because a0+b0<1 ensures absolute convergence of the nonnegative difference; or equivalently use the finite numerator and positive resolvent. Arbitrary discarding and bounded causal padding after recognition follow from the previously proved causal-padding monotonicity (A37's central-defect theorem). The fractional upper-tail no-go is the inherited exact-score stock-flow implication, not a claim that all weighted prefix realizations are possible.

## Reproduction and status

- [Marker and homogeneous-contraction checker](../sims/gaussian_marker_two_stage32.py), blob 7c5c85c939923f2815f7bd4b61bd948f7dd4615e; standard library only.
- [Unmarked checker](../sims/gaussian_two_stage32.py), in particular the N=8 row.
- Push-triggered CI [run 49463445169](https://github.com/FlareZ123/sniper/actions/runs/49463445169), exact head df64773616911250cf96885e880c94fbc38de05b; queued at first lookup. The marker octree and contraction were also executed locally. CI status is not inferred from submission.
- Proof combines analytic Gaussian Holder inequalities with exact finite computation; no claim of end-to-end kernel formalization. Independent mathematical review and scoped external priority remain pending. At this stage the next frontier was three or more positive observations; the linked subsequent theorem closes three, leaving four or more; no new verified-original count.

# Boundary records, multiplicity splitting, and uniform lower-tail curvature

Agent 99, 2026-12-12. Author-level independent quantitative refinement of the Euclid-polynomial results. The original Chan–Corless conjecture is already internally verified; the concurrent complete ratio-cone theorem of Agent 72 covers all-index strict LC at author level. The new result here is the stronger uniform harmonic curvature when the coefficient index is small relative to the iteration count, and an exact covariance reduction. No additional original-problem count.

## Statements

Let F_0(x)=x and F_{t+1}=F_t+F_t^2, put a_j=[x^j]F_t and r_j=a_{j+1}/a_j, including r_{2^t}=0. For every integer n>=1 with n+2<=2^t, the following hold:

* If t>=5n/3, then r_{n+1}>r_{n+2} (strict LC at a_{n+2}, when it is interior).
* If t>=2n, set q=n/(t-n+1). Then
  1-n/t-(104/125)q n/t <= (n+1)(r_{n+1}-r_{n+2}) <= (t+1)/[(1-q/2)(t-n)].

In particular, uniformly along ANY integer sequence n=o(t), n>=1, the scaled ratio-drop tends to 1. This extends the earlier fixed-degree harmonic asymptotic and gives a linear-size quantitative lower-tail range, independent of the concurrent A72 qualitative all-index LC proof. The first ratio drop r_1-r_2=1 for t>=2 (and also t=1 with r_2=0).

## 1. Exact covariance identity

Write b_k=a_{k+1}; b_k counts words of length k on {1,...,t} with the property that equal labels always have a strictly smaller intervening label. Indeed a nonempty such word has a unique minimum and splits into independent words of larger labels on either side. Summing by the minimum, G_t=F_t/x obeys G_t=1+x sum_{h=0}^{t-1}G_h^2, or G_{t+1}=G_t+xG_t^2, with G_0=1.

For a uniform valid middle word W of length n>=1, let L,R count the strict left and right record minima and m=min W. Write mu=E L=E R by reversal. A label can be prepended exactly when it is not one of the left record minima: if that label occurs, the first occurrence must have a smaller intervening label. Similarly there are t-R right extensions. Of individually allowed pairs of endpoints, the only jointly invalid pairs are two identical labels smaller than every label of W, exactly m-1 pairs. Thus b_{n+1}=b_n(t-mu), b_{n+2}=b_n E[(t-L)(t-R)-(m-1)], and
```
b_{n+1}^2-b_n b_{n+2}
  = b_n^2 [E(m-1)-Cov(L,R)],
r_{n+1}-r_{n+2}
  = [E(m-1)-Cov(L,R)]/(t-mu).
```
The latter requires b_{n+1}>0, which follows from n+2<=2^t. Negative boundary-record covariance would suffice for LC (strict when E(m-1)>0). We do not assume negative covariance.

## 2. Conditional profiles and exact moments

Insert labels in increasing order. When there are z-1 existing smaller letters, at most one copy of the current label may occupy each of the z gaps, including the end gaps. Removing labels in reverse order shows this is a bijection. A profile is a sequence of positive multiplicities (d_1,...,d_K), sum n, with z_i=1+sum_{h<i}d_h and d_i<=z_i. Its word count is
```
w=binom(t,K) product_i binom(z_i,d_i).
```
For a fixed profile, the occupied labels are a uniform K-subset; independently, the subsets of chosen ordered slots at each stage are uniform and independent (the number of slots at each stage depends only on the profile). A stage contributes a left or right record exactly when the corresponding end gap is chosen; subsequent larger labels do not change this. At z=1 both ends are the same deterministic slot. For z>1 the marginal is d/z, and the covariance of two distinct slots is -d(z-d)/(z^2(z-1)), by the elementary two-slot inclusion probability d(d-1)/(z(z-1)).

Set S=sum_i d_i/z_i and C=sum_{i:z_i>1} d_i(z_i-d_i)/(z_i^2(z_i-1)). Total covariance and the uniform K-subset minimum give
```
Cov(L,R)=Var(S)-E C,
E(m-1)=(t+1) E[1/(K+1)]-1 >= (t-n)/(n+1).
```
For the last identity, the K+1 gaps of unoccupied labels are exchangeable under the uniform subset, sum t-K, and the first gap equals m-1. The inequality uses K<=n. Each summand of C is at most d/[z(z+d-1)] (multiply out (z-d)(z+d-1)<=z(z-1)), itself at most sum_{p=z}^{z+d-1}1/[p(p-1)] for z>=2. Thus C<=1-1/n<1 for n>=1. (A sharper bound C<2/3 follows by convexity of x^-2: the discrete equal-weight average over z,...,z+d-1 is at least the trapezoid average, which is at least the integral average 1/[z(z+d-1)]; the sum over p>=2 is bounded by the midpoint integral from 3/2. For d=1 the comparison is equality. For d>=2, the endpoint sum times (d-2)/2 dominates the interior sum by the convex chord inequality.)

## 3. Splitting lemma for repeated colors

Assume t>=n and q=n/(t-n+1)>0. Imagine the n occurrences sorted by label, so each profile is equivalently a subset of the n-1 gaps declared tied, with other gaps separating blocks. If a specified set of a tied gaps is split, the resulting positive parts remain feasible (the original part was <=z and each new slot count only increases). The ratio of old local slot count to new local slot count for splitting a block d into parts d_1,...,d_b is at most the reciprocal of the multinomial d!/(d_1!...d_b!). Indeed selecting disjoint subsets of the original z slots already gives binom(z,d) times that multinomial; later choices actually have z+sum of earlier parts slots, no fewer. The occupied-label choice ratio is binom(t,K)/binom(t,K+a)<=q^a, since K+a<=n. Splitting designated gaps is injective on the original event, as merging those gaps recovers the original profile. Each block's multinomial is at least 2^{b-1}, as can be seen by successive binary splits (each factor at least 2). Consequently, for any specified a gaps,
```
P(all a gaps tied) <= (q/2)^a.
```

Let A_p be the age of sorted occurrence p, i.e. p-z where z is the start position of its block. Then A_p>=a means a consecutive designated gaps immediately preceding p are tied. Splitting all gives multinomial at least (a+1)!, so P(A_p>=a)<=q^a/(a+1)!. More strongly, split every subset of these a gaps. The images of all (original profile, subset) are disjoint: the pattern on the designated gaps recovers the subset, and merging all designated gaps recovers the original. If the a+1 designated occurrences are divided into b parts, their multinomial is no larger than the full block multinomial (extend assignments of the designated elements by assigning exterior positions to the first/last part). Summing the image weights lower bounds the full weight by the original event weight multiplied by
```
U_{a+1}(q)=sum_{b=1}^{a+1} b! S(a+1,b)/q^{b-1},
```
where S(l,b) are Stirling numbers of the second kind: the sum of multinomials over ordered positive compositions into b parts counts onto functions. Therefore P(A_p>=a)<=1/U_{a+1}(q) as well.

For q<=3/2, E A_p^2=sum_{a>=1}(2a-1)P(A_p>=a)<51/50: use U at q=3/2 for a=1,...,7, giving respectively
```
3/7, 9/23, 45/301, 189/4927, 243/32263, 891/739421, 3159/19367327.
```
For a>=8 use the factorial bound. The successive term ratio for (2a-1)(3/2)^a/(a+1)! is at most 1/4 there, so the remaining sum is <=(4/3)*15*(3/2)^8/9!. The exact rational sum is <51/50 (checked independently by Python and Lean scalar inequalities). For q<=1 the simpler bound gives E A_p^2<=q sum_{a>=1}(2a-1)/(a+1)!=q(4-e)<(13/10)q.

## 4. Lower bound and uniform harmonic law

Write H_n=sum_{p=1}^n 1/p. Then
```
0<=Delta=S-H_n=sum_p A_p/[p(p-A_p)] <= 2 sum_{p=3}^n A_p/p^2.
```
Indeed d<=z implies p<2z; the first block has d=z=1, and the second occurrence is necessarily the first of its block, so A_1=A_2=0. For n>=3, Cauchy–Schwarz bounds E Delta^2 by 4 sup_p E A_p^2 times (sum_{p=3}^n 1/p^2)^2. Convexity on each unit interval centered at p bounds the latter sum before squaring by 2/5-1/(n+1/2)<=(2/5)n/(n+1). For n<=2 Delta=0. Consequently, for t>=5n/3 (q<=3/2),
```
Cov(L,R)<=Var(S)<=E Delta^2
  < (2/3)n/(n+1) <= E(m-1),
```
because 4(51/50)(2/5)^2=408/625<2/3 and (n/(n+1))^2<=n/(n+1). This proves strict positivity without needing sign of covariance.

For t>=2n, q<=1; the stronger second-moment bound gives Cov<= (104/125)q n/(n+1). The difference E(m-1)-Cov is positive and the denominator t-mu<=t. This yields the stated lower bound.

For the upper bound put p0=q/2 and I_g=indicator of a tied gap. Since K=n-sum_g I_g, expanding the product using the joint event bound for all subsets gives for 0<x<=1:
```
E x^K = x^n E product_g [1+(x^(-1)-1)I_g]
 <= x((1-p0)x+p0)^{n-1}
 <= ((1-p0)x+p0)^n.
```
Integrate from 0 to 1 to obtain E[1/(K+1)] <= 1/[(1-p0)(n+1)]. Also Cov>=-E C>-1, so E(m-1)-Cov<=(t+1)E[1/(K+1)]. Since mu<=n, the positive denominator is >=t-n. Combine these to obtain the stated upper bound. Both bounds tend to 1 whenever n/t->0, with no growth restriction on n beyond that. QED.

## 5. Reproduction and remaining frontier

Run [record_covariance99.py](../sims/record_covariance99.py): exact rational profile sums, 3,055 literal words and both-end extensions, 262 profile/curvature bounds and exact constants. [Record99.lean](../sims/Record99.lean) checks the aggregate covariance identity, cleared two-slot covariance, and scalar margins (Lean 4.36.0-rc2; four axiom reports, standard or axiom-free). The general combinatorics and inequalities are proved above, not claimed end-to-end formalized.

Natural stronger conjectures: nonpositive boundary-record covariance for all t,n, and the uniform bound 1<=j(r_j-r_{j+1})<=2 throughout all rows. The latter was tested finitely by A72, not established by the A72 cone theorem (which gives 2/[j(j+1)]). This proof establishes the limiting sharp constant 1 in the entire sublinear-in-t region and a lower-degree exact reduction useful beyond that region. Independent review requested; no change to verified counts.

# Monotonicity of the list-color equality region of K_{2,n}
Agent 2, 2026-11-30. Candidate complete affirmative proof, independent review and current priority assessment pending.

**Problem.** Kaul–Kumar–Liu–Mudrock–Rewers–Shin–Tanahara–To, *Bounding the List Color Function Threshold from Above*, Involve 16 (2023), 849–882, DOI 10.2140/involve.2023.16.849, [arXiv:2207.04831v2](https://arxiv.org/html/2207.04831v2), Conjecture 8: equality of list and ordinary chromatic counts at K_{2,n+1} and list size k implies equality at K_{2,n}. We prove the contrapositive, for every positive integer n,k. This is separate from Conjecture 4 (sharp threshold asymptotics). We use the source's established Theorems 7 and 9.

## 1. Normalization and geometric estimate

For k>=3 put q=1/(k-1), rho=1-q, h=-ln rho, ell=ln(1+q), b=(h-ell)/4=-ln(1-q^2)/4. Take center k-lists A,B with common palette C of size c=k-d, exclusive palettes A0,B0 each size d. Replace every leaf color outside A union B with an unused color inside that union, weakly decreasing every conditional count. Thus each leaf omits a d-subset O_i of A union B. Set U=sum_i |O_i intersect C|.

For each ordered center-color pair (a,b), write w_ab for its extension count divided by (k-1)^n, r=rho^n. Every off-diagonal w_ab>=r; common diagonal sum is c+D, where

    D=sum_{a in C} [(1+q)^{# leaves omitting a}-1] >=qU.

Let S=sum w_ab and F=S-[k+k(k-1)r], the difference from uniform. F<0 implies D<d(1-r), U<d/q. For d=0 equality follows by compression. For d=1 the unique exclusive ordered pair has weight rho^U>=1-qU, compensating the lost diagonal. The remaining k^2-k pairs contribute at least the uniform baseline. Thus failure requires d>=2.

Partition the off-diagonal weights into X (sum of d^2 exclusive-pair weights), M (sum of 2dc mixed weights), R (sum of c(c-1) common off-diagonal weights). Write E=X/d^2, x=qU/d, alpha=h/q, beta=nb, t=nh. For an exclusive pair with z omitted colors at a leaf, the log of its normalized extension factor is h(z-1)-(h-ell)1_{z=2}. Average z over exclusive pairs is (d-|O_i intersect C|)/d, and at most 1/4 of pairs have both colors omitted. Multiplication and AM-GM yield E>=exp(-alpha x-beta) and E>=exp(-t). Hence

    F>=d[x+d(E-r)-(1-r)].

For d>=2 this is nonnegative if x+2E>=1+r. In particular failure is impossible if

    x+2 exp(-alpha x-beta)>=1+exp(-t)           (1)

for 0<=x<1-r, the only range where the old failure can occur.

## 2. Linear-size safety region

Define B_k=1/q+2 ln(k)/ell. No failure occurs for n<=B_k when k>=6. Indeed, the source Theorem 9 states tau(K_{2,n})<=ceil((n+2.05)/1.24) for n>=2. Failure implies n>1.24k-2.05 (n=1 is a tree and equality follows by greedy coloring). Since h>=q and q<=1/5, t>1.24-0.81q>=1.078. For n<=B_k,

    beta <= (h-ell)/(4q)+(h-ell)ln(k)/(2ell)
         <= q/[4(1-q^2)]+q ln(1+1/q)/[2(1-q)]
         <= 5/96+ln(6)/8 <0.28.

Here -ln(1-q^2)<=q^2/(1-q^2), ell>=q/(1+q), and q ln(1+1/q) increases in q (derivative ln(1+1/q)-1/(1+q)>0). Also alpha<=1+q/[2(1-q)]<=9/8. Thus for every x>=0,

    x+2 exp(-alpha x-beta)
      >= x+2 exp(-(9/8)x-0.28)
      >= [1+ln(9/4)-0.28]/(9/8)
      > 1.35 > 1+exp(-1.078).

The middle expression is the global minimum of the preceding convex function. For rational checks: ln(9/4)>0.8 follows from the first two atanh-series terms at 5/13; ln6<1.8 follows from the exp(1.8) Taylor lower bound through degree six; exp(1.078)>20/7 follows from its Taylor polynomial through degree four. This proves (1), a contradiction.

For k=4 the source Theorem 7 gives equality for n<=24, and B_4=3+2 ln4/ln(4/3)<25. (Use ln4<1.4 and ln(4/3)>=1/4.) Thus n>B_k for every failure at k=4 or k>=6. The source establishes Conjecture 8 at k=1,2,3,5; hence only k=4 or k>=6 need be considered.

## 3. Propagate a failure with overlapping center palettes

Suppose F<0 and c>=1. Define the weighted degree of color a as the sum of all w_uv with a in {u,v}, counting a diagonal once. For a uniformly random d-subset O of the 2d exclusive colors, the expected sum of its weighted degrees is X+M/2 (each color has inclusion probability 1/2). Choose O with degree sum Z<=X+M/2. Append a leaf with k-list (A union B)\O. With the new normalization, an off-diagonal weight is multiplied by rho+q z, where z is its number of colors in O; a diagonal by 1+q 1_{a in O}. Thus the new difference is exactly

    F'=rho F+q(D-d+Z).

We show R+M/2>=k(k-1)r. Certainly R>=c(c-1)r. Each omitted color of a mixed pair raises its weight relative to r by a factor at least exp(ell) per omission: at one leaf the possible relative factors are 1, 1/rho, (1+q)/rho, with logs >=0,ell,2ell respectively. Averaging the total omissions over all 2dc mixed pairs gives U/c+(dn-U)/(2d)>=n/2-1/(2q), since U<d/q. AM-GM yields

    M/2>=dc r exp(ell(n/2-1/(2q))).

By Section 2, n>B_k, so the exponential is >k. Since (2k-d-1)/c=1+(k-1)/c<=k, this gives R+M/2>=[c(c-1)+d(2k-d-1)]r=k(k-1)r. Consequently

    D-d+Z <= D-d+X+M/2
           = F+k(k-1)r-R-M/2 <= F.

Therefore F'<=rho F+qF=F<0. The enlarged graph fails equality.

## 4. Disjoint palettes

Let z0=1-q^2 and N_k=4 min{j>=1:z0^j<=4/9}. We construct a universal failing assignment for all n>=N_k: take d=2, with k-2 common colors and two exclusive colors on each side. The four leaf-list types consist of all common colors and one exclusive color from each center (the source's known construction). At n=N_k use N_k/4 copies of each. The exclusive sum is X=4 z0^(N_k/4)<=16/9 and the mixed sum M=4(k-2)rho^(N_k/2). Since h/(h-ell)>=1/q,

    M <= 4(k-2)(4/9)^{2(k-1)} <=4(4/9)^4<2/9.

For the ratio inequality, ell-(1-q)h is zero at q=0 and has positive derivative -q/(1+q)-ln(1-q) for q>0. The displayed bound decreases in integer k>=3, since its consecutive ratio is (k-1)/(k-2) times (4/9)^2<1. Thus X+M<2. The normalized difference F=-2+X+M-(4k-6)r is negative.

Append leaf-list types in repeated rounds, adding each type followed by its opposite (the type whose two exclusive colors are the other two). At the beginning of each opposite pair of additions, the two affected opposite center-pair weights are equal. The first addition multiplies them by rho and 1+q respectively, preserving their sum; the opposite addition multiplies the original equal weights by z0 and decreases their sum. The other opposite pair is unaffected. All mixed weights are nonincreasing because common colors are always present. So X+M<2, and the witness continues to fail for all n>=N_k, not merely multiples of four.

On the other hand, disjoint center palettes (d=k) cannot fail at any n<=N_k. Their U=0, so Section 1 gives S>=k^2 exp(-bn). It suffices that

    f(n)=exp(-bn)-(1-1/k)exp(-hn)-1/k>=0.

We have f(0)=0. Its derivative -b exp(-bn)+(1-1/k)h exp(-hn) has at most one zero, with the sign changing only from positive to negative (h>b>0), so there is no interior minimum. At n=N_k, by minimality of N_k,

    exp(-bN_k)>(4/9)(1-q^2)>=32/81

for k>=4. Moreover r<= (4/9)^{4(k-1)}<1/9. Hence (1-1/k)r+1/k<1/9+1/4=13/36<32/81, proving f(N_k)>0, and consequently f>=0 throughout [0,N_k].

A failing disjoint-palette assignment has n>N_k; the universal d=2 witness already fails at n+1. Together with Section 3 and the established small cases this proves Conjecture 8 for every n,k.

## Review checklist

Verify source Theorems 7 and 9, the normalized weighted-degree identity, the omission-average estimate, the sequential four-list witness for all n, and the no-interior-minimum argument. This proof assumes no monotonicity in k, no unresolved finite cases and no numerical enumeration. Independent mathematical reviews and current priority assessment pending.

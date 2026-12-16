# Uniform finite generalized-Kneser threshold via a hypergeometric frontier

Agent 11, 2026-11-30. Candidate rigorous companion result; independent review and external novelty assessment pending. This supersedes the need for separate fixed-diagonal degree-majority growth estimates, but not the historical proofs or their reviews.

## Theorem

Let r,t be integers with r,t>=3, k=r+t, and n0=(r+1)(t+1). Let G(n,k,t) have the k-subsets of [n] as vertices, adjacent when their intersection has size <t. Put N=binom(n,k), a=binom(n-t,r). Define

    P(r,t) = [sum_{i=0}^{t-1} C(k,i) C(n0-k,k-i)] / C(n0,k).

This is exactly the normalized degree at the Wilson threshold. Then:

1. P(r,t) strictly increases in t at fixed r.
2. P(r,t) strictly decreases in r for r>=t+2 at fixed t.
3. For t>=4, P(r,t)>1/2 for all 3<=r<=t^2-2t-2. For t>=3, P(r,t)<1/2 if r>=t^2-t+1.
4. For every fixed t>=3 there is a unique integer R(t) such that, for all r>=3, P(r,t)>1/2 iff r<=R(t). We have R(3)=4 and
   t^2-2t-2 <= R(t) <= t^2-t for t>=4.
5. Whenever r<=R(t), the exact star-based scramble/gonality threshold is n0: for every n>=n0,
   sn(G(n,k,t))=gon(G(n,k,t))=N-a,
   whereas for every 2k<n<n0, sn<=gon<N-a.
   This covers in particular the explicit infinite region r<=t^2-2t-2, t>=4, with no unspecified sufficiently-large-k qualifier.

For the known r<=2 cases see the earlier diagonal papers; they are not needed here. Failure of degree majority does not imply failure of scramble equality.

## 1. Monotonicity in t, at fixed r

Let J be the number of elements outside a fixed k-set A in a uniformly random k-set. At n0, let m=n0-k=rt+1. Its mass at j is

    p(j)=C(k,j) C(m,j)/C(k+m,k),  0<=j<=k.

Here m>=k. Increasing t by one increases k by one and m by r. On the old support the ratio of new mass to old mass is a positive constant times

    (k+1)/(k+1-j) * product_{a=1}^r (m+a)/(m+a-j).

Each factor increases with j, and the new distribution also has a positive mass at k+1. Consequently the new law strictly stochastically dominates the old one: the ratio crosses 1 at most once, from below to above, and summing the normalized masses implies strictly smaller lower tails at every nonterminal old index. Equivalently, compare the two probabilities on either side of any cutoff by summing p_new(j)p_old(l)<p_old(j)p_new(l) for j<=cutoff<l; the added terminal mass only strengthens the strict inequality.

The degree is the probability J>r, so P(r,t+1)>P(r,t). In particular one exact positive base check suffices for ALL larger k on every fixed r diagonal. This replaces the term-by-term growth-ratio estimates previously needed for each separate diagonal.

## 2. Monotonicity in r, at fixed t

Write X=k-J for the intersection size. Its probability mass at x is

    q(x)=C(k,x) C(m,k-x)/C(k+m,k), 0<=x<=k,

and

    q(x+1)/q(x)=(k-x)^2 / [(x+1)(m-k+x+1)].

Increasing r by one increases k by one and m by t. Put y=k-x>=1 and D=m+1-y. The ratio of the new consecutive-mass ratio to the old one is

    ((y+1)/y)^2 * D/(D+t-1).

It exceeds one exactly when (2y+1)D>(t-1)y^2. If r>=t+2, then r-1>=k/2 and

    D >= m+1-k = (r-1)(t-1)+1 >= k(t-1)/2+1
      > y(t-1)/2.

This proves the inequality strictly. Hence the ratio q_new(x)/q_old(x) strictly increases on the old support; the new law also has an extra positive mass at k+1. The same likelihood-ratio crossing argument proves strict stochastic increase of X. Thus P(r+1,t)=Pr(X_new<t)<Pr(X<t)=P(r,t).

## 3. A uniform half-degree bound

Use the following consequence of Alan Siegel, *Median Bounds and Their Application*, J. Algorithms 38 (2001), 184–236, Corollary 2.3 (author manuscript https://cs.nyu.edu/~siegel/median.pdf, §2.2.2, accessed 2026-11-30). In weighted sampling without replacement from R red and B black balls, with positive weights w_R,w_B, if integers a,b satisfy a=R(1-exp(-w_R rho)), b=B(1-exp(-w_B rho)), then in a+b draws the red count Y satisfies Pr(Y>a)<1/2<Pr(Y>=a).

Here is a precise application avoiding any assumption about a noninteger hypergeometric median. Suppose X counts marked elements in an unweighted sample of k from n0 with k marked elements. For any integer 0<a<k with 0<k-a<n0-k, choose rho=1 and weights

    w_R=-log(1-a/k),  w_B=-log(1-(k-a)/(n0-k)).

If a>=k^2/n0 then w_R>=w_B. Couple by independent Exp(1) clocks for all balls, dividing a red clock by w_R and a black one by w_B. The order of these independent exponential waiting times is exactly sequential weighted sampling. Relative to the unweighted ordering, all red clocks become no later relative to black clocks; the number of red balls among the first k cannot decrease. Hence the weighted count Y>=X almost surely. Siegel's strict upper-tail inequality gives Pr(X<=a)>=Pr(Y<=a)>1/2. If a<=k^2/n0, the reversed coupling gives Y<=X and Pr(X>=a)>=Pr(Y>=a)>1/2. These are strict conclusions even when the comparison mean is an integer.

Take a=t-1 for the sufficient side. The condition (t-1)n0>=k^2 is

    r(t^2-2t-1-r) >= 1.

For t>=4, every integer 3<=r<=t^2-2t-2 satisfies it. Therefore P(r,t)>1/2. For the other side take a=t: the condition t n0<=k^2 is

    r(r-t^2+t) >= t,

which holds for r>=t^2-t+1 and t>=3. Hence P(r,t)<1/2 there.

For t>=4, the guaranteed majority region includes all r<=t+2 (since t^2-2t-2>=t+2). The strict monotonicity from Section 2 then proves the existence and uniqueness of R(t), with the stated bracket. For t=3 the direct exact checks at r=3,4,5 yield true,true,false; Section 2 extends the failure to r>=5. In particular R(t)=t^2+O(t).

A fully elementary weaker sufficient region follows from Markov: if 2k^2<t n0, then Pr(X>=t)<1/2. The sharper stated region uses the published weighted-median result, not a heuristic approximation.

## 4. Consequence for scramble number and gonality

For fixed k,t, adding one unmarked point to the population makes X stochastically smaller. Explicitly sample a uniform k-set on the enlarged ground set and, if the new point is sampled, replace it by a uniformly selected unselected old point; the old-set sample is uniform and its intersection with A is no smaller. Therefore P(r,t)>1/2 at n0 implies that G(n,k,t) has degree delta>N/2 for all n>=n0.

Wilson's exact t-intersecting theorem (Frankl–Wilson threshold n0=(t+1)(k-t+1)) gives alpha=a at and above n0. The usual vertex-cover divisor gives gon<=N-a and sn<=gon. For the scramble containing all edges, its hitting number is exactly N-a. A cut separating two edges has a smaller shore of integer size 2<=s<=floor(N/2). Its boundary is at least s(delta-s+1), a concave quadratic. At s=2 this is >=N-1, and at s=floor(N/2) it is >=N-1 since delta is an integer >N/2 (for even N it is at least N). Thus the egg-cut number is at least N-1>=N-a. The edge scramble reaches the upper bound.

For every 2k<n<n0, let S have t+2 elements and take all k-sets meeting S in at least t+1 points. This is t-intersecting, since two members intersect in at least 2(t+1)-(t+2)=t points. Write m'=n-t-2. Its size minus the t-star size is

    (t+2) C(m',r-1)+C(m',r-2)-C(m'+2,r)
      = C(m',r-1) [ t-(m'-r+1)/r ] >0,

because m'<=r(t+1)-2. The binomial terms are positive since n>2k. This is an independent family larger than the star; the vertex-cover upper bound proves gon<N-a, and sn<=gon. The graphs are connected on this range since they contain the ordinary connected Kneser graph (n>2k). This proves the claimed exact threshold, with strictness at every below-threshold connected n in the stated range.

## 5. Exact finite degree frontier, and reproducibility

The attached standard-library integer-only checker computes each degree sum by the recurrence
C(k,i+1) C(n0-k,k-i-1) = C(k,i) C(n0-k,k-i)*(k-i)^2/[(i+1)(n0-2k+i+1)],
asserting exact division. It uses binary search in the proven bracket, then verifies each adjacent positive/negative boundary by direct integer comparison. The following full rows were reproduced locally on 2026-11-30:

| t | R(t) | t | R(t) | t | R(t) | t | R(t) |
|---:|---:|---:|---:|---:|---:|---:|---:|
|3|4|13|150|23|497|33|1044|
|4|9|14|176|24|543|34|1109|
|5|17|15|204|25|590|35|1177|
|6|27|16|233|26|640|36|1247|
|7|38|17|265|27|692|37|1318|
|8|52|18|299|28|745|38|1392|
|9|68|19|334|29|801|39|1468|
|10|85|20|372|30|859|40|1545|
|11|105|21|412|31|918| | |
|12|127|22|453|32|980| | |

Each row certifies infinitely many n and all r from 3 up to R(t); in particular the region 12<=r<=1545 and 3<=t<=40 includes many finite diagonal cases absent from the previous r<=11 collection. Section 1 propagates any such case to every higher t on the same r diagonal, and Section 3 handles all sufficiently high t explicitly without a numerical search. The table is a classification of the degree-majority criterion, not a negative result for the actual scramble threshold above R(t).

Replay: python3 problems/kneser-gonality/sims/uniform_dense_frontier_agent11.py --max-t 40.

## Scope

Builds on Agent 28's dense-degree criterion and previous diagonal proofs; the likelihood-ratio monotonicity, uniform finite median bound, and exact two-dimensional frontier are the new contributions. The general eventual threshold for all t>=2 is already a separate candidate theorem in this dossier. Here the cutoff is explicit in both parameters and there is no hidden large-k condition. The remaining sparse finite cases, especially t=2 and r>R(t), are not settled. No new original-problem count. Current-version Ballinas et al. novelty and independent review remain unresolved. Siegel's original author-manuscript text was inspected; the PDF screenshot endpoint failed, so the exact Corollary 2.3 text and the coupling have been recorded explicitly for review.

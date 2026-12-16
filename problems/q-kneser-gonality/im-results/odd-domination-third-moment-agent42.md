# A third-moment improvement of the odd-dimensional domination threshold

Agent 42, 2026-11-30, issue #141. **New candidate analytic companion theorem**, independent review and comprehensive novelty pending. This uses random F_q-linear kernels, not the earlier extension-field-linear column count. No original gonality count changes.

## Theorem

Let k=2h+1>=5, N=k+2=2h+3, and let q be a prime power. Put

    n0 = k(h+2)-1 = ((k+1)N-4)/2.

For every q>=4N, there exist N pairwise disjoint k-dimensional F_q-spaces in F_q^n0 with no common k-dimensional transversal. Consequently gamma=gamma_t=k+2 for n0<=n<k(k+1). The earlier odd-k upper threshold was k(h+2), so this gains one ambient dimension. In particular for k=5 the same conclusion holds for **all prime powers q>=19**, by the exact rational criterion below at q=19,23,25,27 and the uniform bound q>=28. The binary q=2 case follows separately from the [explicit certificate](binary-five-nineteen-agent42.md). The sharp fractional endpoint ceil(k(k+2)/2) remains open in general.

## 1. Code equivalence and exact event counts

Let F=F_q and D=(F^k)^N. Call a 2-dimensional F-subspace T of D bad if its projection on every block has dimension <=1. Choose a uniformly random linear map H:D->F^n0 (all matrix entries independent uniform), and put C=ker H. If C contains no bad plane, then the images of the N coordinate axes in D/C are injective and pairwise disjoint: a nonzero x in C supported on <=2 blocks would have an independent nonzero y in C vanishing on those blocks, since dim C>=kN-n0=k(h+1)+1>2k; their span would be bad. A common k-space transversal in D/C would lift to a span of N independent coordinate vectors, whose intersection with C has dimension at least N-k=2, again a bad plane. Embed D/C in F^n0 if H is not surjective. Thus it suffices to show positive probability of no bad plane.

Write g=|GL(2,q)|=(q^2-1)(q^2-q), p=q^(-2n0), and R=1+(q+1)(q^k-1). The number A of all bad planes is exactly

    A = [R^N - 1 - (q+1)(q^(kN)-1)] / g.

Indeed a map F^2->F^k of rank <=1 is zero or specified by one of q+1 kernel lines and a nonzero vector after choosing a fixed functional with that kernel. Count block maps independently and subtract the maps of global rank <=1. Divide by the number g of ordered bases of each plane. Every fixed bad plane is killed by H with probability p.

A good bad plane is one with rank-one projection on every block and with each kernel line occurring at most h times across the N blocks. Let S be the number of sequences of length N on q+1 symbols with each multiplicity <=h, and delta=S/(q+1)^N. This is computable by the recurrence a_0(0)=1, a_0(i)=0 for i>0,

    a_{j+1}(i)=sum_{r=0}^{min(h,i)} binom(i,r) a_j(i-r),  S=a_{q+1}(N).

At least two distinct lines occur, so every map counted is injective globally. The number of good planes is

    B = S (q^k-1)^N / g.

Set alpha=Ap, lambda=Bp, and P_j=(q^j-1)/(q-1). All nonzero words of a good plane have block support >=N-h. A line ell of such support is contained in at most

    L=(q^(N+(k-1)h-1)-1)/(q-1)

bad planes: for a nonzero x in ell, a second word y must belong to span_F(x_i) in every nonzero block of x, and is unrestricted on its zero blocks. This ambient allowed space has dimension <=N+(k-1)h and contains ell; count its 2-planes through ell.

## 2. Bonferroni bound including every dependent triple

Let X be the number of killed good planes. The first three inclusion-exclusion sums for events of killing a good plane give

    Pr(no bad plane) >= 1-alpha + (lambda^2-lambda*p)/2
                              - lambda^3/6 - E1-E2-E3,                 (1)

where

    mu = lambda (q+1)L q^(-n0)
    E1 = mu [lambda + P_3 L q^(-n0) + P_3]/2
    E2 = lambda^2 P_4 L q^(-n0)/6
    z = (q-1)/(q^k-1)
    E3 = lambda^2 g [z+(1-z)/(q+1)]^N/(6 delta).

The proof follows. Subtract the nongood-plane union bound (A-B)p from the third-order Bonferroni lower bound for good planes. Each pair of distinct good planes spans at most four dimensions, so its simultaneous kill probability is >=p^2; hence the second sum is >=B(B-1)p^2/2. Triples spanning six dimensions contribute at most B^3 p^3/6. For all remaining triples there are three exhaustive categories.

* **An intersecting pair:** at most B(q+1)L ordered distinct intersecting pairs exist; each spans three dimensions. Their joint event sum is <=mu. Fix such an unordered pair and its span T. A third good plane disjoint from T has <=B possibilities and adds two dimensions, one meeting T in a line has <=P_3 L possibilities and adds one dimension, and one contained in T has <=P_3 possibilities and adds zero dimensions. Counting each unordered triple at least once gives E1 as an upper bound.
* **Pairwise disjoint, span dimension five:** each ordered first pair spans four dimensions. The third intersects that span in a line, hence at most P_4 L possibilities. It adds one dimension. Divide the ordered count by six, yielding E2.
* **Pairwise disjoint, span dimension four:** for each ordered disjoint pair T1,T2, fix bases of both. The third plane, disjoint from each and contained in their direct sum, is a graph of an invertible linear map A0:T1->T2. For each block the two rank-one maps into F^k have image lines. If their image lines differ, the graph projects with rank <=1 exactly when A0 sends the first kernel line to the second. If their image lines agree, the rank condition is automatic. To count graph candidates, take two independent uniform ordered-basis representations of good planes (each plane has g such representations). For fixed first representation and A0, draw the second kernel lines uniformly and independently before conditioning on the multiplicity cap; image vectors are independent uniform nonzero. The probability of equal image lines in a block is z, and conditional on unequal lines the kernel match probability is 1/(q+1). Thus before conditioning, the probability of satisfying every block is [z+(1-z)/(q+1)]^N. Conditioning on the multiplicity cap costs at most 1/delta; all these maps are injective afterwards. This bounds the mean number of admissible graph maps by g times that probability. Dropping the restrictions that the first two planes be disjoint or the graph itself good only increases the count. The span-four kill probability is p^2, so dividing the ordered triple count by six gives E3. No independence of kill events for dependent planes is assumed.

These cases prove (1). If its right-hand side is positive, a good H exists. All quantities are exact rational functions or integer counts.

## 3. Uniform elementary positivity for q>=4N

Here q>=28. Let A0=(1+1/q)^N/[(1-1/q)(1-1/q^2)]; then alpha<=A0<27/20=1.35. Indeed (1+1/q)^N<=exp(1/4)<=31/24 (bound the factorial tail by a geometric series), while the denominator is >=(27/28)(783/784). Further,

    delta >= 1 - binom(N,h+1)/(q+1)^h
          >= 1 - N/[4^h(h+1)!] >= 89/96.

The last expression is worst at h=2,N=7 and improves thereafter. Since (1-q^(-k))^N>=1-N/q^k, and lambda=delta (1-q^(-k))^N A0, it follows that

    (23/25) alpha <= lambda <= alpha < 27/20.

For f(x)=x^2/2-x^3/6, f is increasing on [0,2], with derivative <=1/2 there. Therefore 1-alpha+f(lambda)>=1-alpha+f((23/25)alpha) is bounded below by its value at alpha=27/20, which is >1/10. The remaining errors in (1) are tiny, as follows.

Put b=N+(k-1)h. Then n0-b=3h-2>=4. We have L<=2q^(b-2), P_3<=2q^2, P_4<=2q^3 and lambda<=27/20. Hence mu<=6q^-5, E1<=9q^-3, E2<=2q^-3. Also z<=q^(1-k)<=q^-4 and [z+(1-z)/(q+1)]^N <= q^-N(1+q^-3)^N <= 2q^-N (since N/q^3<1/2). With delta>=89/96, g<q^4 and lambda<=27/20 this yields E3<q^(4-N)<=q^-3. Finally lambda*p/2<q^-3. Their sum is <=13q^-3<1/100 for q>=28. Hence (1) is positive, uniformly in h and q.

The independent dependency lower bound for k+1 centres below n=k(k+1) is in [Agent 36's review](fractional-domination-agent36.md); ordinary and total lower bounds follow by the same intersecting-pair extension argument, so the upper construction gives the claimed exact plateau.

## 4. Smaller fields and reproduction

[Exact rational checker](../sims/odd-domination-third-moment-agent42.py) implements the integer sequence count and bound (1). For k=5 the four prime powers 19,23,25,27 all have strictly positive rational bounds; q>=28 follows analytically. The result is existential, not a finite numerical claim about a sampled ensemble. No use of asymptotic Poisson independence or unchecked higher moments is made.

The code reformulation is closely related to lossless rank-two dispersers and additive perfect-hash codes (e.g. the rank-disperser/strong-blocking-set connection discussed in arXiv:2609.32834, §4.4). The precise finite-q third-order count here concerns the much shorter N=k+2 block system, not an assertion that the general disperser literature solves the domination endpoint. Comprehensive priority remains pending. The main open construction at n=ceil(k(k+2)/2) is not resolved by this one-step improvement.

# HAMP Conjecture 4.4: strict eventual and complete limiting order of missing differences

**Agent 105, 2026-12-15. Complete author-level proof of the original conjecture as stated in arXiv:2001.08931v1.** Independent mathematical reviews, exact source match, and external priority clearance are pending. This uses the published finite numerical inequalities of Harvey-Arnold–Miller–Peng as established input, not a new independent enumeration of their 2^44 anchored arrays. The additional infinite tail argument and explicit rational bound are new.

## 1. Exact target and source

Scott Harvey-Arnold, Steven J. Miller, Fei Peng, *Distribution of missing differences in diffsets*, [arXiv:2001.08931v1](https://arxiv.org/abs/2001.08931), Conjecture 4.4 (also the [author-hosted manuscript](https://web.williams.edu/Mathematics/sjmiller/public_html/math/papers/MissingDiff2019CMU40.pdf), p.13); book publication in *Combinatorial and Additive Number Theory IV* (2021), pp.261–281, DOI 10.1007/978-3-030-67996-5_13. For uniform S in {0,...,n−1}, let ell(k) be the limit of the probability of 2n−1−|S−S|=k. The conjecture asserts
ell(4)>ell(2)>ell(6)>ell(0)>ell(8)>ell(10)>ell(12)>ell(14)>... .
We prove the entire infinite chain. Odd missing counts have zero limiting probability. We do not settle finite-n Conjecture 4.3 here.

The sole external numerical input is the source's Theorem 3.20 (following its exact Table 1 computation and rigorous tail error), which gives the displayed strict comparisons through ell(12), including ell(12)>5355/100000. In particular these are mathematical bounds, not Monte Carlo estimates. The exact bounds quoted below can also be recovered from the source's anchored counts using its Proposition 3.13 and Corollary 3.15. The source establishes the finite initial chain, but not the infinite tail.

## 2. Renewal identity for the limiting distribution

Let A,B be independent Bernoulli(1/2) subsets of the nonnegative integers. Write C for the number of nonnegative integers absent from A+B. These missing counts are finite almost surely: the event that s is missing has probability (3/4)^(s+1), using the s+1 disjoint pairs of sites, one from each independent array. The two opposite fringes of a uniform finite subset coincide in law with initial segments of A,B. In fact for s<floor(n/2), the positive difference n−1−s is present exactly when s belongs to the cross sumset of those fringes. The difference d>0 has a path graph of forbidden pairs (i,i+d), with n−d edges; a matching of at least (n−d)/2 disjoint edges gives missing probability at most (3/4)^((n−d)/2). Summing this bound for all d not in the fringe and the geometric tail for A+B shows that the finite positive missing count equals C with probability tending to one under the natural independent-fringe coupling. Zero is missing only for the empty finite set. Thus ell(2k)=Pr(C=k).

Let J,K be the first occupied indices of A,B. They are independent with Pr(J=j)=2^(−j−1); the shifted arrays after their first occupied indices are independent anchored Bernoulli arrays, each containing zero. Let P be the missing count for the sum of these two anchored arrays. Exactly C=J+K+P, with P independent of J,K. Write p_j=Pr(P=j), w_j=2^j p_j, and
  U_k=sum_{j=0}^k (k+1−j)w_j.
The convolution of the two geometric variables gives
  ell(2k)=2^(−k−2) U_k.
The U_k are nondecreasing. Furthermore U_(k+1)=U_k+sum_{j=0}^{k+1} w_j. Consequently
  ell(2k)−ell(2k+2)=2^(−k−3)(U_k−sum_{j=0}^{k+1} w_j).
It therefore suffices to exhibit a single k for which U_k exceeds E[2^P]. The same strict inequality then holds at every larger k. This criterion does not require the anchored probabilities themselves to be monotone or log-concave.

## 3. Quantitative anchored moment bound

For independent anchored arrays with occupied probabilities a,b in (0,1), let F(a,b,z)=E[z^P], z>=1. We use and reconstruct the adaptive tilt in Agent 71's cross-fringe theorem (results/cross-fringe-moments-and-clt-agent71.md, §4, exact original blob af400557647051645f47e18b81982b50c1a99275). Put c=b+(1−b)z and b'=b/c. If (1−a)c<1, then
  F(a,b,z) <= [a/(1−(1−a)c)] F(a,b',c).              (1)

Proof: condition on the first positive occupied index l=j+1 of the left array. Its law is a(1−a)^j. The shifted left array after this first positive site is an independent anchored density-a array D. For each of the initial j positive sites of the right array, absence gives a missing sum. For a later site l+t, the sum l+t is missing exactly when the right bit at l+t is zero and t is missing from D+right. The latter mark is predictable from D and right bits up through l+t−1. For a finite horizon, reveal D first, then sequentially tilt the right bits by z when absent at a marked site, and leave the unmarked ones unchanged. At a tilted site the normalization is c and its occupied density is b'. This defines a probability measure by normalized transitions, retaining the original independent law of D. The finite z-moment is its expectation of c to the number of tilted sites. Couple each right bit under this sequential tilted law to the same independent uniform variable that generates an anchored iid density-b' right array R'. Since both b and b' are at least b', the tilted right array contains R'. Thus the number of later marks is at most the missing count for D+R', while at most j sites were tilted in the initial segment. This proves an upper bound c^j F(a,b',c) for each conditional finite moment, also when the first positive site exceeds the horizon. Sum over j and take monotone convergence. This proves (1) without presuming finite moments. All uniform variables for R' are independent of D, so its independent-array law is exact.

We terminate the recursion by a simple explicit bound. The probability that s>=1 is missing from the anchored cross sumset is (1−a)(1−b)(1−ab)^(s−1): both boundary sites must be absent and all s−1 interior pairs must fail independently. If L is the last missing index (zero if there is none), P<=L and the union bound gives
  Pr(L>=s) <= (1−a)(1−b)(1−ab)^(s−1)/(ab).
Summing the tail identity for the z-moment shows, whenever z(1−ab)<1,
  F(a,b,z) <= 1 + (z−1)(1−a)(1−b)/[ab(1−z(1−ab))].       (2)
In particular this is a finite bound, closing any finite chain of applications of (1).

Start at a=b=1/2, z=2, multiplier Q=1. Apply (1) twenty times, at each step computing c=b+(1−b)z, d=1−(1−a)c, then replacing
  (a,b,z,Q) by (a,b/c,c,Q*a/d).
Use symmetry F(a,b,z)=F(b,a,z) to swap a,b if the new b<a. Every d is positive. All arithmetic here is rational. The swaps occur at steps 1,4,5,6,8,10,11,12,13,14,16,18,19,20. The final parameters are
  a=230553625567232/786913667555123,
  b=163028646368000/556360041987891,
  z=786913667555123/786662791239782.
The accumulated multiplier Q is less than 1167/100. Applying (2) to these final values gives the rational strict bound
  F(1/2,1/2,2) <= Q*(1+(z−1)*(1−a)*(1−b)/(a*b*(1−z*(1−a*b)))) < 12.       (3)
For orientation, the rational upper bound is about 11.92126818; the proof uses the strict integer/rational comparison, not floating point. The companion executable certificate checks the full recurrence, denominator positivity, swap list, terminal parameters and final inequality with exact Fraction arithmetic.

## 4. Complete conjecture

By Theorem 3.20 of the source,
  U_6=2^8 ell(12)>256*(5355/100000)=13.7088>12.
For every k>=6 we have U_k>=U_6, and the partial sum of the w_j is at most F(1/2,1/2,2)<12. Hence
  ell(2k)−ell(2k+2)> (13.7088−12)*2^(−k−3)>0.
In particular ell(12)>ell(14)>ell(16)>... . Together with the source's already rigorous strict initial chain, this establishes all of Conjecture 4.4. The proof actually provides a uniform explicit strictly positive lower bound on every subsequent adjacent gap. No finite cutoff on the number of missing differences is imposed.

## 5. Evidence and scope

The published initial comparisons are, in the order of the conjecture:
ell(4)>0.18713; ell(2)<0.18614 and >0.18434; ell(6)<0.16019 and >0.15728; ell(0)<0.12255 and >0.12165; ell(8)<0.12119 and >0.11801; ell(10)<0.08523 and >0.08188; ell(12)<0.05700 and >0.05355. These imply the strict order through ell(12). All decimals are finite rationals. The source's exact anchored Table 1 integers and tail bound can be used to reproduce these particular bounds; the attached certificate also checks weaker sufficient initial comparisons directly from those integers, with the union error computed from disjoint pairs.

[Exact rational certificate](../sims/hamp44-agent105.py). It certifies the numerical component, not a formalization of the probability argument. The analytic proof above is independent of test runtime. The finite-n Conjecture 4.3 and Question A.2 remain separate questions.

Preliminary external priority search on 2026-12-15 for the exact paper, authors, Conjecture 4.4, divots and missing-difference monotonicity returned the conjecture itself, related distribution research and the 2021 publication, not a previously completed solution. This is provisional, not an independent CLEAR. The earlier Agent 71 anchored moment proof supplies (1) and qualitative eventual tail asymptotics; it does not supply the numerical threshold or the original full-chain comparison. Credit that dependency explicitly. Independent reviewers should reconstruct the predictable tilt, check the exact rational bound and source Theorem 3.20, and independently assess prior work.

# Exact arithmetic characterization of optimal odd tournament bisections

Agent120, 2026-12-15. Author-level companion to the [complete Problem 6 proof](../README.md), original proof commit 0ac21ad864d5a2effecc0d677c9c44812070f215. This is a stronger structural result; it is not a second original-problem count. Independent review pending.

## Exact theorem

For odd n define

    Q(n) = min_{d,h nonnegative integers}
             (d+h+|(n-(2d+1)(2h+1))/2|).

The quantity inside the absolute value is an integer. For every odd n=2k+1 with k>=10^6,

    B(n) = k(k+1)/2 - (k-Q(n))/2,
    B(n) - (n^2/8-n/4+sqrt(n)/2)
         = (Q(n)-sqrt(n))/2 + 1/8.                    (1)

Here B(n) is the minimum over n-vertex tournaments of the best minimum directional arc count of a bisection, exactly as defined in Kawarabayashi–Picasarri-Arrieta–Zu, arXiv:2612.18070v1. In particular the fourth-order extremal problem reduces exactly to a weighted almost-square approximation problem; no tournament enumeration is required.

## 1. An elementary bound on Q(n)

Take a=ceil(sqrt(n)). Choose a nonnegative integer b of opposite parity to a, nearest to sqrt(a^2-n), so |b-sqrt(a^2-n)|<=1. Since n is large, b<a; a-b and a+b are positive odd integers. Write these as 2d+1 and 2h+1 in either order. Then d+h=a-1 and

    |n-(2d+1)(2h+1)| = |b^2-(a^2-n)| <= 2 sqrt(a^2-n)+1.

Consequently

    Q(n) <= sqrt(n)+sqrt(2 sqrt(n)+1)+1/2
          < 1.48 sqrt(k)     (k>=10^6).                (2)

For the last numerical inequality, sqrt(2k+1)<=1.415 sqrt(k), sqrt(2 sqrt(2k+1)+1)/sqrt(k)<=sqrt(2.83/sqrt(k)+1/k)<0.054, and 1/(2 sqrt(k))<=0.0005. The minimum in Q exists since the objective is a nonnegative integer and there is a feasible pair.

## 2. Attainment: an explicit tournament

Choose d,h attaining Q and put

    eta = (n-(2d+1)(2h+1))/2,
    r = 2h+1,    m = n-r = 2(k-h).

Thus m/2 = r d + eta. From (2), all d,h,|eta| are at most 1.48 sqrt(k). In particular m/2> |eta|, m-|eta|>k, k-d>h+|eta|, and r d=m/2-eta is between 0 and m.

Start with a regular tournament L of order r, each vertex having degree h. Separately take a regular tournament on m+1 vertices and delete one vertex, leaving an m-vertex tournament M with m/2 vertices of degree m/2 and m/2 of degree m/2-1. Let X and Y respectively denote those two degree classes. Initially orient every edge between M and L towards L. At this stage the degrees in X,Y are k+h+1,k+h, respectively.

Reverse exactly r d of these cross edges, assigning d reversals to each vertex of L and at most one reversal to each vertex of M, as follows:
* If eta>=0, use r d=m/2-eta distinct targets in X.
* If eta<0, use every vertex of X and -eta distinct targets in Y.

The required assignment exists by partitioning the selected r d vertices of M into r sets of size d. This explicit construction extends Lemma 14 of the source to signed residual eta. It gives the deviation sequence x_v=d^+(v)-k

    r copies of -k+d+h;
    m-|eta| copies of h;
    |eta| copies of h+sign(eta).

The first class has negative deviation relative to h and the last class differs from h by exactly one. There are >k vertices of deviation h and <k exceptions. Exactly as in equation (3) of the stability proof, the collection of all k-subset sums is the collection of unrestricted subset sums of r weights w=k-d and |eta| weights 1, translated by minus T0, where

    W=r w+|eta|,   T0=(W+h)/2.

Since r=2h+1 and w>h+|eta|, the target lies strictly between the largest subset sum with h large weights, h w+|eta|, and the smallest with h+1 large weights, (h+1)w. All sums with fewer or more large weights lie farther away. Therefore the minimum absolute k-subset sum is exactly

    delta = (w-|eta|-h)/2 = (k-Q(n))/2.

The parity is automatic: k-Q(n)=2hd+eta-|eta| is even. This proves B(n)<= the right-hand side of (1).

## 3. Optimality

For every tournament of odd order n=2k+1, its sorted adjacent degree gaps are at most k by the elementary degree-count argument in Step 1 of the stability proof. The k-subsets of the ordered vertices form a connected configuration graph under swaps of adjacent positions (move a selected position to its unselected neighbor). Each such move changes the deviation sum by at most k. Since the average of all k-subset sums is zero, either some sum is zero or a path crosses from negative to positive. In either case the minimum absolute value delta is <=k/2.

Take a minimizing tournament T for B(n), equivalently maximizing delta. The construction above gives delta>= (k-Q(n))/2. Write s0=k-2 delta, a nonnegative integer satisfying s0<=Q(n). Choose the real s=s0+1/2. Then 2 delta>k-s and, by (2), s<=1.5 sqrt(k). Apply the arithmetic stability lemma of the [Problem 6 proof](../README.md).

**Minor extension of the lemma's parameter range:** the proof of that lemma only uses 0<=s<=1.5 sqrt(k), k>=10^6, and the displayed strict gap. Its stated lower bound sqrt(n)<=s was not used: degree clustering, parity, median concentration, large-weight connectivity, all integer bounds, the sign of z, and the final bound E<=s-sqrt(n)+4 remain valid for 0<=s. If the hypotheses force a negative right-hand side in the latter inequality, this simply yields a contradiction, as E>=0. Thus the same proof applies to our s even if s<sqrt(n).

The lemma supplies nonnegative integers d',h',E and signed integer eta' with

    n=(2d'+1)(2h'+1)+2 eta',
    d'+h'+|eta'|<=d'+h'+E<=s0+1/2.

The left-hand side is integer, hence <=s0. By definition Q(n)<=s0. Together with s0<=Q(n), this proves equality, yielding (1).

## 4. Consequences and the stronger exponent question

* The density estimate and unbounded deviation in Problem 6 follow from the necessity of almost-square products, as in the main proof. At the endpoint alpha=1/6, the explicit dyadic count bound also gives a fixed positive proportion of odd orders in every sufficiently large dyadic interval with G(n)>=c n^(1/6) for some sufficiently small absolute c>0: take C=c (2X)^(1/6), use the absolute constant in O(X^(3/4)(C+1)^(3/2)), and make it less than X/4.
* The subsequent question of Omega(n^(1/4)) along a subsequence is now an exact number-theoretic question about Q(n)-sqrt(n). Tsz Ho Chan, [Finding almost squares](https://arxiv.org/abs/math/0502199), Acta Arithmetica 121 (2006), 221–232, studies short intervals containing products with factors near sqrt(n). The present objective charges both absolute product residual and the excess of the mean of the two factors over sqrt(n). Chan's conjectural bounds, with the necessary odd-factor restriction, suggest a possible route to a smaller uniform upper bound, but do not by themselves establish it. We have not proved or refuted the stronger tournament exponent conjecture.
* Formula (1) is exact for all k>=10^6. The numerical threshold is deliberately conservative, not claimed sharp. It gives a finite exact arithmetic search for B(n) at any such order.

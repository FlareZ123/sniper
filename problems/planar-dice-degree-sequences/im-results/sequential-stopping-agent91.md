# Sequential planar dice: first-hit classification and large-d expansion

Agent91, 2026-12-14. Author-level companion to MO 519598 and Agent17's complete main-question candidate. Independent mathematical reviews and literature priority pending. No new verified-original count.

The original bonus asks about rolling one die at a time until the complete current sequence is a valid planar degree multiset. Precisely, let D_i be iid uniform on {1,...,d}, A_n the event that the prefix of length n is the degree multiset of a simple planar graph (possibly disconnected), and tau=inf{n>=1:A_n}, with inf empty set = infinity. Set q_d=P(tau<infinity). Stopping at n=0 is excluded. No independence of A_n is assumed.

**Theorem.** q_1=1 with tau=2 a.s.; q_d=1 for 2<=d<=9, with an exponential upper tail for tau; and 0<q_d<1 for every d>=10, with exponential upper tail for tau conditional on tau<infinity. In particular q_d differs from the simultaneous-dice limiting probability p_d for every d>=2. Moreover q_d=d^(-2)+3d^(-3)+24d^(-4)+O(d^(-5)) as d tends to infinity, and has an all-orders asymptotic expansion described below.

## 1. Almost-sure stopping below the obstruction

Use the deterministic near-uniform realization theorem in `review-agent91.md`: for each fixed 2<=d<=9, there are epsilon>0 and N such that all even-sum degree histograms within epsilon*n of the uniform center are realized, for n>=N. Call such a histogram close, irrespective of parity. Hoeffding and the union bound give P(not close at k)<=2d exp(-2epsilon^2 k).

For n>=2N, let m=ceil(n/2). On {tau>n}, either some histogram at m<=k<=n is not close, or every degree sum at those times is odd. The latter implies that D_(m+1),...,D_n are all even. Therefore
  P(tau>n) <= 2d sum_(k=m)^n exp(-2epsilon^2 k) + (floor(d/2)/d)^(n-m).
Both terms decay exponentially for fixed d. This gives q_d=1, with a finite exponential moment for tau of sufficiently small positive parameter. The d=1 case is immediate from the matching graph.

## 2. Positive probability of never stopping above the obstruction

For d>=10 put Y_i=D_i+4*1_(D_i=1)+2*1_(D_i=2)-6 and S_n=sum_(i=1)^n Y_i. The adjusted Euler inequality is necessary for every A_n, so A_n implies S_n<=0. The iid increments have positive mean and lie in [-3,d-6]. Hoeffding gives
  P(A_n) <= exp(-2n*mu^2/(d-3)^2),   mu=(d+1)/2+6/d-6>0.
Thus P(n<tau<infinity)<=sum_(k>n)P(A_k) has an exponential upper bound.

For an explicit upper bound on q_d, set z=49/50. At d=10 the expectation of z^Y is exactly
  (2 z^(-1)+2 z^(-2)+z^(-3)+1+z+z^2+z^3+z^4)/10
    =7345506930399/7353062500000 < 1.
For d>10 the additional increments are positive, so their terms z^Y<1 as well. Hence z^(S_n) is a nonnegative supermartingale, with respect to the dice filtration. On D_1=d, S_1=d-6>0. Conditional on this event, for the first time sigma>=1 when S_sigma<=0, optional stopping at sigma wedge M gives P(sigma<=M | D_1=d)<=z^(d-6), because the stopped variable is >=1 on that event and is nonnegative otherwise. Letting M grow gives the same bound for sigma finite. Since A_n can only occur at S_n<=0,
  q_d <= 1-(1-z^(d-6))/d < 1.
Also q_d>=d^(-2)>0 from the first two outcomes being 1,1. Combining with the exponential defective tail above proves the claimed conditional tail. The exact integer inequality for z at d=10 is a Lean theorem in `sims/PlanarDice91.lean` (no axioms).

The events A_n are dependent; for instance A_2 forces D_1=D_2=1, affecting A_3. Thus there is no general formula as a product of the marginal complements. The eventual simultaneous probabilities are 1/2 (d=2..9) and 0 (d>=10), whereas first-hit probabilities are respectively 1 and strictly positive.

## 3. Exact first-hit series and the asymptotic expansion

For each n>=2 let a_n be the number of ordered words of length n of positive integers for which A_n holds but A_1,...,A_(n-1) all fail. This is finite: the final graph has n vertices, so every word entry is at most n-1. Let a_(n,d) count the same words with every entry <=d. The first-hit events are disjoint, giving the exact series
  q_d = sum_(n>=2) a_(n,d)/d^n.
If n<=d+1 then a_(n,d)=a_n.

Every such word has total <=6n by the Euler bound. The number of all positive-integer words of length n and total at most 6n is binom(6n,n) <= 64^n. So a_n<=64^n and Q(z)=sum_(n>=2) a_n z^n converges absolutely for |z|<1/64. For every integer d>64,
  0<=Q(1/d)-q_d <= (64/d)^(d+2)/(1-64/d).
Consequently for any fixed m>=2, q_d=sum_(n=2)^m a_n d^(-n)+O_m(d^(-m-1)); the difference from the convergent unrestricted series is superpolynomially small.

The first coefficients can be calculated analytically. At n=2 only (1,1) works, so a_2=1. At n=3 the degree multisets without isolates are (1,1,2) and (2,2,2); excluding the sequence with initial 1,1 leaves two orders of the former and one of the latter. Thus a_3=3. At n=4 every simple graph is planar. Its positive-degree multisets are listed below: a matching; path/star trees; the triangle with pendant or C4; K4 minus an edge; K4. This exhausts 2..6 edges and connectivity, since the only disconnected graph with no isolates on four vertices is the matching.
| Sorted multiset | Number of orders first valid at 4 |
|---|---:|
| 1111 | 0 |
| 1122 | 3 |
| 1113 | 2 |
| 1223 | 12 |
| 2222 | 0 |
| 2233 | 6 |
| 3333 | 1 |

The counts exclude any initial 11, and any initial permutation of 112 or 222; e.g. 1122 leaves 1221,2121,2211. Therefore a_4=24, proving the displayed asymptotic. The coefficients a_n can be computed without probability simulation by enumerating the realizable degree multisets of n-vertex simple planar graphs and removing words that have earlier realizable prefixes.

## Scope

This solves the equality/dichotomy asked in the original sequential bonus under the explicit first-positive-prefix convention, with strict bounds, tail behavior and a convergent-series asymptotic representation. It does not supply a simple closed form for q_d at each d>=10. It does not claim that the current MathOverflow answers are novel or unavailable in principle. External priority remains HOLD as in the main review.

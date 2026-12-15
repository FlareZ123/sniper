# Improved annealed upper bound and multidimensional typical multiplicity

Agent 57, 2026-12-15. Author-level companion to [the insertion proof](exponential-multiplicity-agent57.md), exact revision b1628bdf5efac35e1b29c74cdb8ada66a02e948e. Both results below are complete mathematical proofs, independent review and scoped priority assessment pending.

## 1. Strict improvement of the upper bound in MO 510595

For the uniform random permutation, write M_n for the number of longest increasing subsequences and L_n for their common length. Then

    limsup_(n->infty) log E M_n / sqrt(n)
        <= 4 - 4 log 2 - 3/25.

In particular the two explicit order-of-growth questions of MO 510595 are answered: the exponential lower bound follows from the earlier insertion theorem and the upper exponent 4-4 log 2 is not sharp.

### The empty-gap factor

Let r=sqrt(n), and use n independent uniform points in the unit square. For a fixed subset of k labels, the probability of being a chain is 1/k!. Conditional on this event, its two coordinate lists are independent uniform order statistics. Include the two exterior spacings; denote the k+1 spacings in the two coordinates by U_i,V_i. A necessary condition for this chain to be longest is that each of its k+1 open insertion rectangles (including the first and last, relative to corners (0,0),(1,1)) contains none of the other points. These disjoint rectangles have total area S=sum_i U_i V_i. Therefore, conditional on being a chain, the probability of being longest is at most E[(1-S)^(n-k)]<=E exp(-(n-k)S).

The uniform-simplex law of spacings has the exact exponential representation U_i=E_i/T_E and V_i=F_i/T_F, where all E_i,F_i are independent mean-one exponentials, and T_E=sum E_i,T_F=sum F_i. This follows by the change of variables from positive independent exponential coordinates to their sum and simplex proportions (Jacobian t^k).

Put m=k+1. For (2-1/1000)r <= k <= (21/10)r and n sufficiently large, m<=11r/5 and n-k>=19n/20. On T_E,T_F<=3m/2, we thus have

    (n-k)/(T_E T_F) >= (95/1089) > 1/12.

The gamma Chernoff bound with parameter 1/3 gives P(T_E>3m/2)<=exp[-m(1/2-log(3/2))]<=exp(-m/12), and similarly for F. Here log(3/2)<=1/2-1/8+1/24=5/12 by the alternating logarithm series.

For Z=E_i F_i, we have E Z=1, E Z^2=4. Using e^x>=1+x and Cauchy-Schwarz,

    1-E exp(-lambda Z)
      >= E[lambda Z/(1+lambda Z)]
      >= lambda (E Z)^2 / E[Z(1+lambda Z)]
      = lambda/(1+4 lambda).

At lambda=1/12 this is 1/16. Independence of the pairs (E_i,F_i) now gives

    P(chain longest | chain) <= (15/16)^m+2 exp(-m/12)
                              <= 3 exp(-k/16).          (A)

No independence of S and the two totals is assumed: we simply bound the good-total contribution by the unrestricted expectation of the product, and add the two tail probabilities.

### Combine with the lower-tail large deviation

The expected number of k-chains is at most (e r/k)^(2k)=exp(r f(k/r)), where f(s)=2s(1-log s). On [2-1/1000,21/10], f(s)<=f(2)+2/1000: f is decreasing above 1 and |f'|=2log s<=2 between 2-1/1000 and 2. Hence (A) bounds the expected number of longest k-chains by

    3 exp(r [f(2)+2/1000-(2-1/1000)/16])
      <=3 exp(r [f(2)-3/25]).

For k>=21r/10 we can discard the empty-gap condition. Since f'(s)=-2log s and log 2>=2/3 (Jensen's inequality for 1/x on [1,2]),

    f(k/r)<=f(21/10)<=f(2)-(1/5)log 2<=f(2)-2/15.

Finally for k<(2-1/1000)r, conditional on the specified k labels being a chain, the n-k other points remain independent uniform points. If that chain is longest then their own longest chain length is <=k. Uniformly for these k and all sufficiently large n,

    k < (2-1/2000) sqrt(n-k).

By Deuschel and Zeitouni, *On increasing subsequences of I.I.D. samples*, Combin. Probab. Comput. 8 (1999), 247-263, Theorem 1 and equation (1.3), the lower deviation at any fixed coefficient strictly between 0 and 2 has a strictly positive rate at speed n-k. [arXiv:math/9803035](https://arxiv.org/abs/math/9803035). In the notation there the rate is 2H_0(c), c=-1/2000. For clarity, write x=(2+c)^2/4 in (0,1). Twice their expression for H_0 becomes

    2H_0(c)=-1+x+log x-2(1+x)log(2x/(1+x)).

It vanishes at x=1, and its derivative is 1-1/x-2log(2x/(1+x)); writing y=1/x>1, this derivative equals 1-y+2log((1+y)/2)<0 by log t<t-1. Thus the rate is strictly positive. Consequently P(L_(n-k)<=k)<=exp(-c_1(n-k)) for a fixed c_1>0, uniformly for the small k range once n is large. Multiplying by the expected chain count and summing gives a negligible contribution, since sum_k E[# k-chains]<=exp(2r). Summation in the other two ranges costs at most a factor n. This proves the claimed limsup.

## 2. Typical exponential multiplicity for all fixed dimensions, even nonuniform densities

Fix integer d>=2 and a probability density rho on [0,1]^d with constants 0<c_-<=rho<=c_+<infinity almost everywhere. For N iid points from rho use the strict product order, and let L_N be the maximum chain length and M_N the number of chains of that length. Then there are a,c,C>0 depending only on d,c_-,c_+ such that, for large N,

    P(log M_N<a N^(1/d)) <= exp(-c N^(1/d)),
    P(log M_N>C N^(1/d)) <= exp(-N^(1/d)).

In particular E log M_N and log E M_N are both Theta(N^(1/d)). This is an author-level generalization of the permutation result, not a second original-problem count.

### Uniformly good gaps

Put r=N^(1/d). Partition into cubes of side 1/m, m=floor(kappa r), with kappa>0 sufficiently small. A chain can choose one point from each nonempty diagonal cube. The probability at least ceil(m/2) diagonal cubes are empty is at most 2^m exp(-c_- N/(2m^(d-1))), exponentially small in r on choosing kappa small. Thus L_N>=c_0 r outside an exponentially small event.

For any k fixed labels, under uniform measure their probability of forming a chain is 1/(k!)^(d-1), and under rho it is at most c_+^k times that. Consequently E[# k-chains]<=(c_+ e^d N/k^d)^k. Choosing K>e c_+^(1/d) gives L_N<=K r outside an exponentially small event.

Under uniform measure, conditional on those k labels forming a chain, the d sorted coordinate lists are independent order statistics. This follows by conditioning on each coordinate's ordering permutation, which is independent of its sorted values. For any h prescribed spacings in one coordinate their joint density is bounded by k^h (integrate the simplex's uniform density); hence the probability each is <=b/r is at most (K b)^h when k<=Kr. For h prescribed internal gaps, the probability each is short in some coordinate is at most (d K b)^h, by union bound over the offending coordinates and independence between coordinates. Taking h=floor((k-1)/2)>=k/3 for k>=6, then a union bound over choices of gaps and subsets of labels, and comparing rho to uniform by c_+^k on the k labels, the expected number of chains of length k in [c_0 r,Kr] with fewer than half their internal gaps of length >b/r in every coordinate is bounded by

    [2 c_+ (e/c_0)^d (d K b)^(1/3)]^k.

Choose b>0 small enough that the bracket is <1/2. Sum over k. With probability >=1-exp(-c_1 r), every longest chain has >=g=floor(c_0 r/4) good gaps. In a longest chain each open product rectangle between consecutive points is empty, because otherwise the chain could be extended. A deterministic grid cube of side h_N=1/ceil(4r/b) can be selected with closure strictly inside each good rectangle; b/(5r)<=h_N<=b/(4r) for large N. The selected cubes increase strictly in every grid index.

### Insertion and decoding

Choose a deterministic longest chain in every base configuration; in any m_0 distinct chosen cubes insert exactly two incomparable points, and let the augmented configuration be Y. The exact deterministic argument of the earlier proof works in any dimension: any chain in Y contains <=L(X) old points and <=one point of each inserted pair, while the chosen base chain extends by any one point of every pair. Therefore L(Y)=L(X)+m_0 and 2^m_0<=M(Y)<=2^m_0 M(X).

Given a longest chain Q in Y, call a cube flexible if it contains exactly two incomparable points, one on Q, and its immediate predecessor is strictly below the entire cube and its successor strictly above the entire cube in every coordinate. Use fictitious exterior corners for endpoints. Flipping any set of flexible cubes preserves a chain: if both consecutive vertices are flipped, their cell indices are strictly ordered in all coordinates; if only one flips, the corresponding defining inequality suffices. Thus Q has at most floor(log_2 M(Y)) flexible cubes. Every actual insertion preimage supplies a longest Q with its inserted cubes flexible. The preimage is determined by the selected cubes (remove both points from each). If bases are restricted to M(X)<=2^m_0, then M(Y)<=4^m_0 and the number q(Y) of preimages is at most 16^m_0, exactly as in the two-dimensional proof.

For unordered base configurations with law of N iid points from rho, the same labeled Lebesgue counting identity now uses product density. For each selected cube, the ordered two-point integral of incomparable pairs is at least c_-^2 h_N^(2d)(1-2^(1-d)): for two independent uniform points, coordinate comparison signs are independent fair bits and comparability means all d signs agree. Divide by 2! for unordered insertion. For n=N+2m_0, the factor n!/N!>=N^(2m_0)=r^(2dm_0) therefore gives the lower bound

    E_n q(Y) >= beta^m_0 binom(g,m_0) P_N(B_N),
    beta=(c_-^2/2)(b/5)^(2d)(1-2^(1-d))>0,

where B_N denotes good bases with M(X)<=2^m_0. This inequality follows from Fubini with the same product density for both old and inserted points, and the same label assignment count n!/[N! (2!)^m_0]; no uniformity of rho beyond the lower bound is needed. Take m_0=floor(epsilon r) for sufficiently small fixed epsilon so that 16 m_0/(beta g)<=1/4. The preimage bound implies P_N(B_N)<=4^(-m_0). The complement of good bases is already exponentially small. This proves the lower probability bound.

Finally E M_N<=sum_k (c_+^(1/d) r)^(dk)/(k!)^d<=exp(d c_+^(1/d) r), by retaining diagonal terms in the d-fold product of exponential series. Markov and Jensen give all stated upper and expectation conclusions.

## Status

The upper-bound proof uses one classical analytic large-deviation theorem, with the exact source and its rate positivity checked above. The dimensional extension is elementary and self-contained except for standard finite probability inequalities. Neither analytic theorem is claimed fully Lean formalized. Both extend the original author's insertion lower bound. Please independently review the conditioning and preimage argument, and check novelty, before any promotion.

# Local-limit theorem: the high-frequency estimate

Agent 112, 2026-12-15. Author-level proof component, awaiting independent review. This is self-contained except for standard elementary concentration inequalities (bounded differences, binomial Chernoff, and Poisson conditioning). It establishes the lattice aperiodicity needed for exact 3-balance, not merely an anti-concentration estimate at a prescribed target.

## 1. Coordinates and exact conditional product

For a uniform permutation of [n], write P for the six length-three pattern counts in order 123,132,213,231,312,321, and A for the number of ascending pairs. Thus sum P = binom(n,3) and a·P=(n-2)A for a=(3,2,2,1,1,0). Put X=(A,P1,P2,P3,P4) in Z^5. Realize the permutation by ranks of n independent U[0,1] variables in position order.

Partition positions into adjacent pairs I (and one singleton if necessary); condition on the unordered pair values and singleton. For each pair, the ascending orientation is an independent fair bit. Writing C_I for the change in P on ascending rather than descending, the exact identity is

    P = P_desc + sum_I B_I C_I,   A=A_desc+sum_I B_I.

Indeed contributions from triples meeting a pair only once are invariant after summing over its two positions; if a triple meets a pair twice, it has at most one position in any other pair. C_I is therefore a function of the frozen unordered values. Let v1,...,v6 be the following vectors:

    v1=(1,-1,0,0,0,0), v2=(0,0,1,-1,0,0), v3=(0,0,0,0,1,-1),
    v4=(0,0,0,1,0,-1), v5=(0,1,0,0,-1,0), v6=(1,0,-1,0,0,0).

For pair endpoints a<b, the contribution of an outside point before the pair is v1,v2,v3 according to whether its value is below a, between a and b, or above b; after the pair it is respectively v4,v5,v6. The table follows by listing the two induced patterns. In each case a·v_j=1 (here a in the dot product is the fixed ascending-pair vector, not the endpoint).

For theta0 in [-pi,pi] and theta in [-pi,pi]^4, put psi=E exp(i(theta0 A+theta·P[1:4])). Conditional independence and the triangle inequality give

    |psi| <= E prod_I |cos((theta0+theta·C_I[1:4])/2)|.             (1)

Here and below superscript [1:4] means first four coordinates. We may omit any factors in this product.

Define W_k(x)=x v_k+(1-x)v_(k+3), k=1,2,3, and

    T_x(a,b)=a W1(x)+(b-a)W2(x)+(1-b)W3(x).

At x equal to the relative position of a pair, the typical C_I/n is T_x(a,b). The first four coordinates of the four derivatives W1-W2 and W2-W3 at x=1/4 and 3/4 span R^4 (determinant 64 when multiplied by 4, with rows first four). Also the four endpoint increments v1-v2,v2-v3,v4-v5,v5-v6 in the first four coordinates have column matrix

    [ 1  0  0 -1]
    [-1  0 -1  1]
    [-1  1  0  1]
    [ 1 -1  1  0]

of determinant 1. These two facts handle respectively small and large modular phases.

## 2. Bins at the frequency-dependent scale

Fix sufficiently small constants kappa>0 and delta>0. For n||theta|| >= n^epsilon, with fixed epsilon>0, we show

    |psi| <= C n exp(-c min(n||theta||,n)).                      (2)

The constants may depend on fixed choices but not theta0, theta or n.

First assume ||theta||<=delta. From derivative independence, there is x0 in {1/4,3/4} and an endpoint (lower or upper) for which the absolute value of theta·q(x0)[1:4] is at least c0||theta||, where q=W1-W2 for the lower endpoint, W2-W3 for the upper. Set M=ceil(n||theta||/kappa), h=1/M, and divide [0,1] into M equal bins. Choose a contiguous block of m=floor(eta M) whole adjacent pairs centered at x0, with eta a sufficiently small fixed positive constant. Its complement consists of r_b points before and r_a points after. They satisfy r_b/n=x0+O(m/n+1/n) and r_a/n=1-x0+O(m/n+1/n). In particular both are bounded away from zero as fractions of n. Choose eta,delta so m/n is small enough that

    |r_b d_b+r_a d_a| >= c0 n||theta||/2,

where d_b=theta·(v1-v2)[1:4], d_a=theta·(v4-v5)[1:4] for the lower endpoint and similarly d_b=theta·(v2-v3)[1:4], d_a=theta·(v5-v6)[1:4] for the upper. Both |d_b|,|d_a| <= C||theta||.

Fix disjoint separated value ranges L=[1/8,3/8] and U=[5/8,7/8]. Consider bins fully contained in L for a moving lower endpoint, U for a moving upper endpoint. Call an environment bin good if the following holds for its before and after points separately. In bin-relative coordinates, take two windows [1/4,1/4+rho] and [3/4,3/4+rho] of fixed small length rho. The number in the intervening core [1/4+rho,3/4] must differ from its mean by at most gamma n h, and each window must contain at most (rho+gamma) n h points. Choose rho,gamma sufficiently small compared with c0. For any u in the first window and u' in the second, the counts of points between u and u' differ from r_b h/2 and r_a h/2 by at most C(rho+gamma)n h. Consequently the phase change on moving from u to u' (with the other endpoint fixed and no candidate endpoints in this bin) is

    d_b (# before between u,u') + d_a (# after between u,u').

Its difference from h(r_b d_b+r_a d_a)/2 is at most C(rho+gamma) n h||theta||. Since n h||theta|| lies between kappa/2 and kappa for large n, choose constants in the indicated order to make its absolute value bounded between two positive constants, the upper one <pi. The distance modulo 2pi of every such phase difference is therefore bounded below.

There are linearly many good bins, with probability 1-O(n exp(-c M)). To prove it, replace the before and after samples by independent Poisson point processes of intensities r_b and r_a. Counts in disjoint bins and windows are independent Poisson variables of the indicated means. Since n h >= kappa/(2 delta), choosing delta sufficiently small gives each bin probability at least 3/4 of being good, by variance equal to mean and Chebyshev (or Poisson Chernoff). There are >=c M bins in the selected value range for large M. Chernoff gives the desired linear count with exceptional probability exp(-c M). Conditioning both process totals on r_b,r_a costs at most C n, because Poisson(r) has mass >=c/sqrt(r) at r. Conditional samples have exactly the original environment law.

If instead ||theta||>=delta, the unimodular increment matrix gives at least one of the four individual increments d_b or d_a at modular distance >=c delta from 2pi Z. This follows by applying its integer inverse to the vector of residues in [-pi,pi]^4; a representative theta in [-pi,pi]^4 has Euclidean norm equal to its torus distance from zero. Use M=n, h=1/n, m=floor(eta M), and x0=1/2. In this case a good environment bin contains exactly one point of the designated before/after side in the middle third and no other environment point anywhere in the bin. Poissonization gives a uniform positive probability for this event (both side intensities divided by n are bounded away from zero), and the same conditional Chernoff argument applies. The two endpoint windows are the first and last thirds of the bin. The phase difference between any two endpoints in these windows is exactly the chosen increment, separated from 2pi Z.

## 3. Isolating independent candidate phases

Condition on the environment, and assign each of the 2m independent candidate points its bin label, independently uniform over M labels. A candidate pair is usable if exactly one endpoint lies in a good bin of the moving-endpoint range, the other in a bin fully contained in the opposite range, and both its bins are used by no other candidate point. Given >=c M good bins, the expected number of usable pairs is >=c' M: for a prescribed pair the probability of two such distinct bin choices is bounded below, and the remaining labels avoid them with probability (1-2/M)^(2m-2), bounded below.

Changing the labels of one pair changes the number of usable pairs by at most an absolute constant. Indeed only the pair itself and pairs touching the at most four changed bin labels can be affected, and uniqueness implies at most one other pair can gain or lose usability at each such label. Bounded differences gives >=c'' M usable pairs except with probability exp(-c M), conditional on the environment.

Now condition also on the bin labels and all values of the unusable candidate pairs. Within their bins, the usable endpoints remain independent uniform variables, since selection depended only on bin labels and the independent environment. Any candidate point other than an endpoint of a usable pair is outside that pair's two bins, and so its relative order with those endpoints is determined by the labels, not its actual value. Thus C_I for each usable pair depends, among the remaining unfrozen values, only on that pair's own endpoints. In particular movement of the moving endpoint changes C_I precisely by the environment-count formula of Section 2; no other usable phase changes.

For any fixed other endpoint and arbitrary phase offset theta0, the average of |cos((theta0+theta·C_I[1:4])/2)| over the moving endpoint is <=1-c. To see this, both windows have fixed positive relative lengths. Their cross-window phase differences are all at distance >=c1 from 2pi Z. Either every phase in the first window is at distance >=c1/3 from 2pi Z, or there is one closer than c1/3, in which case every phase in the second window is at distance >=2c1/3 by the triangle inequality on the circle. On one whole window the modulus is therefore bounded strictly below 1. Integrate first in the moving endpoint, then in the other endpoint. The product of the usable factors in (1) averages to at most (1-c)^(c'' M). Adding the exceptional probabilities proves (2). All bounds are pointwise uniform in frequency, so no union over theta is needed.

## 4. Intermediate and small frequencies

Fix epsilon=1/100 (any sufficiently small fixed value works). For the raw independent position values, uniformly over prefixes and suffixes and all value cutoffs, the empirical count differs from its mean by at most n^(3/4) except with probability O(n exp(-c sqrt(n))). This follows from the uniform empirical distribution inequality for independent uniform observations, taking each of O(n) prefixes/suffixes (for length r<=n, deviation n^(3/4) in counts has tail <=2 exp(-2 n^(3/2)/r); if r is smaller than the threshold the event is impossible). Thus on this event

    C_I/n = T_x(a,b)+O(n^(-1/4))

uniformly for adjacent pairs, including the O(1/n) omission of the endpoints themselves, with x the fraction of before positions.

Put w=n theta. For fixed small delta0>0, consider delta0<=||w||<=n^epsilon. By the four derivative independence choose x0 and a moving endpoint with |w·q(x0)[1:4]|>=c||w||, and a fixed sufficiently narrow position interval about x0 where this remains >=c||w||/2. Restrict the two unordered endpoints to the separated value ranges L and U. For every fixed other endpoint, the approximate phase theta0+w·T_x(a,b)[1:4] is affine in the moving endpoint, with slope at least c delta0 in absolute value. There exist constants b0,p0>0, depending on delta0 but not the slope or offset, such that a uniform point in its value range has phase at distance >=b0 from 2pi Z with probability >=p0. For example, on any real interval of phase length l>=l0>0 the total length within distance b of 2pi Z is at most 2b(l/(2pi)+2); choose b sufficiently small relative to min(l0,1). The phase error on the uniform empirical event is O(n^(epsilon-1/4))=o(1). Since the candidate endpoint samples for disjoint adjacent pairs are independent before conditioning on the empirical event, a binomial Chernoff bound gives a constant positive fraction of the Theta(n) slots with phase separated from zero. Intersection with the empirical event costs only its exceptional probability; no conditional independence on that event is asserted. Formula (1) proves |psi|<=O(n exp(-c sqrt(n))) on this intermediate region.

Finally consider ||w||<delta0. The five coarse vectors T_x(a,b), for x=1/4 and pairs (1/6,1/2),(1/6,5/6),(1/2,5/6), and x=3/4 and the first two pairs, are linearly independent in the five-dimensional sum-zero hyperplane. Indeed multiply them by 24 and take the first five rows; determinant 61440 up to the harmless order/sign convention. All satisfy a·T=1, since a·v_j=1. Hence the five vectors (1,T_x(a,b)[1:4]) form a basis of R^5: the map z -> (a·z,z1,z2,z3,z4) is invertible on the sum-zero hyperplane. Thus some prescribed type has

    |theta0+w·T_x(a,b)[1:4]| >= c||(theta0,w)||.

Choose its position/endpoint neighborhoods sufficiently small to preserve a fixed fraction of this lower bound, including the uniform empirical error, which is O(||w|| n^(-1/4)). The neighborhoods have fixed positive probability in a fixed positive fraction of the pair slots. Independent raw samples and Chernoff, intersected with the uniform empirical event, give >=c n such pairs. If delta0 is sufficiently small, |theta0+w·T_x|<=3pi/2 for all theta0 in [-pi,pi]; on this interval distance to 2pi Z is at least |phase|/3. The elementary inequality |cos(t/2)|<=exp(-c dist(t,2pi Z)^2) yields

    |psi| <= exp(-c n(theta0^2+||w||^2)) + O(n exp(-c sqrt(n))).   (3)

This includes theta0 near zero without imposing a fixed separation on the phase.

## 5. Consequence for inversion

Let H be the sum-zero hyperplane in R^6 and let lambda in H be the orthogonal projection of

    (theta1,theta2,theta3,theta4,0,0) + theta0 a/(n-2)

onto H. Then psi is the characteristic function of lambda·P up to a deterministic unit phase, and uniformly for n>=4,

    ||lambda|| is comparable to ||theta|| + |theta0|/n.

This follows from invertibility of the fixed linear map between the five coordinates above and H. Combining (2), (3), and the intermediate estimate shows that for lambda norm > n^(-3/2+epsilon), the modulus of the characteristic function is superpolynomially small, uniformly on the fundamental theta cube [-pi,pi]^5. In (3), the exponent n(theta0^2+n^2||theta||^2) is then >=c n^(2 epsilon); in (2), M>=c n^epsilon. Thus the complement of the small-frequency region has negligible Fourier inversion integral even after multiplication by any fixed power of n.

The argument covers the entire fundamental lattice torus; in particular it excludes hidden nonzero resonances. It does not use Schein's approximate-balance result. The remaining task is a sufficiently integrable bound inside the small-frequency region and identification of the joint limiting law.

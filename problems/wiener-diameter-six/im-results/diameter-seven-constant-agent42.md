# Diameter seven: constant-size arithmetic optimization

This strengthens the exact bounded-count theorem in [diameter-seven-agent42.md](diameter-seven-agent42.md). For n >= 400, the branch-count enumeration remains bounded by 486 configurations independently of n. For each configuration, the exact marginal threshold and all optimal central splits can be found with a constant number of rational/integer arithmetic operations. Thus, apart from obtaining the count-window integer square root, the compact optimum/equality description requires O(1) arithmetic operations (not O(1) bit complexity). Expanded tree output is necessarily output-sensitive. The earlier binary-search implementation remains an independent reference.

## Exact marginal order statistics in five trials

For p type-1 branches and q type-2 branches on one side, with p+q>0, the marginal costs per branch are respectively 4s for s>=3 and 3s+(s mod 2) for s>=5. Write K(lambda) for their combined multiplicity count at or below lambda. For real lambda define

    A(lambda)=p max(0,lambda/4-2)+q max(0,lambda/3-4).

For every integer lambda, K(lambda)<=A(lambda). Also K(lambda+4)>=A(lambda): the first count is max(0,floor(lambda/4)-2), and shifting by 4 covers its rounding error. For the second, count the integers s>=5 satisfying 3s+(s mod 2)<=lambda+4; this contains all s<=floor((lambda+3)/3), and hence its count is at least max(0,lambda/3-4). Both inequalities include cases where a type is absent. Let t>=1 and lambda0 be the unique inverse A(lambda0)=t above the first active breakpoint. Explicitly,

    lambda0=8+4t/p                       if p>0 and t<=p;
    lambda0=12(t+2p+4q)/(3p+4q)         otherwise.

(The first type becomes active at lambda=8, the second at lambda=12.) Then the exact t-th marginal lies among ceil(lambda0), ..., ceil(lambda0)+4. In particular its error from lambda0 is nonnegative and strictly less than 5. Five exact count evaluations suffice. Summing all marginals strictly below the threshold and a suitable number of equal-threshold marginals gives both the exact optimal side cost and the compact tie description, as in the original proof.

## Constant-size central split search

Fix counts (p,q) and (P,Q), each side nonempty. Put N=n-2, lo=3p+5q, hi=N-3P-5Q. If lo>hi this configuration is infeasible; if lo=hi the split is fixed. Otherwise the forward difference of the total minimized cost at integer m in [lo,hi-1] is

    D(m)=kth(p,q,m-lo+1)-kth(P,Q,hi-m)+2m-N+1.

Replace each kth by its continuous inverse above to obtain d(m), defined for real m in [lo,hi-1]. This is piecewise affine, increasing with slope at least 2, and has at most two breakpoints: lo+p-1 and hi-P. Since both inverse errors lie in [0,5), |D(m)-d(m)|<5. Obtain the clamped zero r of d by comparing its values at the endpoints and at the at most two internal breakpoints, then solving one affine equation if necessary. If d is already positive at lo, use r=lo; if negative at hi-1, use r=hi-1.

Every integer minimizer of the exact objective lies in [floor(r)-4,ceil(r)+5] intersected with [lo,hi]. Indeed, for interior r, at any integer m<r-5/2 one has d(m)<-5 and therefore D(m)<0; for m>r+5/2 one has D(m)>0. At an endpoint-clamped zero the applicable one-sided inequality is unchanged. An integer minimizer cannot have a negative outgoing difference or positive incoming difference, where these differences are defined. The stated slightly enlarged interval covers all boundary and adjacent-tie cases. Evaluate the exact costs of at most 11 integers and retain all equal minima. No binary search is needed.

## Implementation and evidence

[Constant-size implementation](../sims/wiener_diameter7_constant.py). Exact Fraction and integer arithmetic only; the count window uses isqrt. 50,000 seeded random marginal comparisons and 20,000 fixed-count comparisons agreed with the independently implemented binary-search algorithm, as did full solutions at n=8,13,19,400,401,999,1000,10^6,10^12,10^30. These tests are regression evidence, not the proof. Original novelty and independent review remain pending; this is a companion to the same fixed-diameter research target, not a further verified original-problem count.

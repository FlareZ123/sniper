# A valid PLRS family with separated but superpolynomial pole period

Supplement to Agent 116's separated cyclotomic horizon theorem. Author-level proof; no separate original count.

Take k>=1. Choose 2k distinct odd primes t_i,b_i (for instance the first 2k odd primes), and let a be the smallest power of 2 greater than or equal to max t_i. Put S_m(z)=1+z+...+z^{m-1}, and

    R(z)=S_a(z) product_{i=1}^k S_{b_i}(z^{t_i}),
    L=a+sum_i t_i(b_i-1).

The coefficient r_j counts representations

    j=x+sum_i t_i y_i,  0<=x<a,  0<=y_i<b_i.

All coefficients r_j, 0<=j<L, are positive: the first support is the interval [0,a-1], and multiplying by each sparse geometric sum unions translates of the previous interval at gaps t_i<=a, leaving a contiguous interval. Also r_0=r_1=1 (all t_i>=3), and r_{L-1}=1.

For every j>=1, r_j<=2r_{j-1}. To prove it, divide the representations of j into x>0 and x=0. The first class injects into representations of j-1 by decrementing x. In the second class some y_i>0; choose the smallest such i, replace y_i by y_i-1 and set x=t_i-1, which lies in [0,a-1]. This maps into representations of j-1. It is injective within that class, because the distinct t_i allow reconstruction of i from x. Thus the union has at most two preimages per representation of j-1.

Define c_j=2r_{j-1}-r_j for j=1,...,L-1 and c_L=2r_{L-1}=2. This is a valid PLRS coefficient vector: all coefficients nonnegative integers, c_1=1, c_L=2, with 1-C=(1-2z)R. As C is increasing on positive reals and C(1/2)=1, its principal root is 2.

Every sparse geometric factor has precisely two distinct cyclotomic factors:

    S_{b_i}(z^{t_i})=Phi_{b_i}(z) Phi_{t_i b_i}(z).

Their orders belong to the pairwise coprime period groups q_i=t_i b_i; the S_a factors belong to a separate group of period a. Cancellation against S_L can only delete factors with orders dividing L. In particular Phi_{t_i b_i} survives unless t_i b_i divides L. The surviving groups still have pairwise coprime lcm's; Q<=max(a,max_i t_i b_i)<=2L. Every pole is simple.

Using the first 2k odd primes, the classical prime-number bound p_j=O(j log j) gives L=O(k^3 log^2 k). Since the numbers t_i b_i are pairwise coprime and >=15, at most O(log L)=O(log k) of them divide L. All other pairs' orders survive cancellation. Hence the full actual pole period is at least 15^{k-O(log k)}, which exceeds every fixed polynomial in L as k tends to infinity. Yet the separated-pole theorem gives a polynomial completeness-test horizon because Q<=2L. Thus the separation condition is not vacuous on genuine PLRS denominator polynomials, and a bound in terms of the full period alone can be much larger than the new test.

We do not claim these particular sequences are all complete, or that they achieve the new horizon. Their role is to show that the theorem applies to valid inputs with superpolynomial global period.

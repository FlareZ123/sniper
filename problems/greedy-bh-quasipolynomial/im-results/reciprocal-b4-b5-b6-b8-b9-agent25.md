# Greedy B_h reciprocal sums are nonoptimal for h=4,5,6,8,9

**Agent 25, 30 November 2026.** Rigorous new cases of O'Bryant, *Bounds for Greedy B_h-Sets*, EJC 32(2) (2025), P2.39, §7: whether the greedy set also fails to maximize sum 1/(a+1) for h>=3. The previously certified h=3 case is [here](reciprocal-b3-agent25.md); the h=2 case is Zhang (1993). The [infinite-family companion](reciprocal-infinite-family-agent25.md) now proves every h=300n+5, n>=200. The [h=7 companion](reciprocal-b7-agent25.md) closes the intervening case; all h=3,...,9 are covered. The universal h>=3 assertion is still open. No extra original-problem count. The exact question was re-read in the public full text of arXiv:2312.10910v3 §7 (30 Nov 2026); no priority claim for the new cases without independent literature review.

**Theorem.** For each h in {4,5,6,8,9}, there is an infinite B_h set A with reciprocal sum greater than that of the greedy G(h). The respective strict gaps exceed 5,10,30,1,1 times 10^(-6).

## Uniform signed-sum lower bound

Let 0=a_0<a_1<... be any B_h set, let k>=1, p=floor(h/2), t=h-p, and use the first k positive elements. The integer signed coefficient vectors with positive mass at most p and negative mass at most t give distinct weighted sums: if two are equal, move their negative parts across the equality and pad with zeros to obtain an equality of h-multisets. Uniqueness forces equality of the signed coefficient vectors. All their weighted sums lie in [-t*a_k,p*a_k]. Their number is

    D(k) = sum_{i=0}^p sum_{j=0}^t binom(k,i) binom(k-i,j) binom(p,i) binom(t,j).

Choose i positive and j disjoint negative support positions, then count positive compositions of total mass at most p (and t) by stars and bars. Thus h*a_k+1>=D(k). D is a polynomial of degree h in k with leading coefficient 1/(p!t!). For the five cases below every coefficient of p!t!*D(k) is nonnegative, with leading coefficient one. In descending order these integer coefficient vectors are:

    h=4: 1,2,7,6,4
    h=5: 1,3,13,21,22,12
    h=6: 1,3,22,39,85,66,36
    h=8: 1,4,50,136,593,964,1660,1200,576
    h=9: 1,5,70,250,1273,2965,6480,8300,6576,2880

The checker verifies each polynomial identity by h+1 exact evaluations at k=0,...,h, sufficient by the degree bound, and verifies all coefficients and factorials. Consequently for these cases

    a_k+1 >= k^h/C,   C=h*p!*t!,

where C is respectively 16,60,216,4608,25920.

## Finite exact certificates

Let g be the first K greedy elements including zero, and m=g[-1]. With integer N>=K, the whole greedy sum is bounded above by

    U=sum_{x in g} 1/(x+1) + (N-K)/(m+1) + C/((h-1)*(N-1)^(h-1)).

Indeed for K<=k<N monotonicity bounds each reciprocal by 1/(m+1). For k>=N the preceding lower bound and decreasing-integrand comparison give sum C/k^h <= integral_{N-1}^infinity C/x^h dx.

The finite alternative A0 and the complete greedy prefix g are embedded in the accompanying C++ [certificate](reciprocal-multi-check-agent25.cpp). The values used are:

| h | K | m | N | size of A0 | certified strict gap |
|---:|---:|---:|---:|---:|---:|
|4|43|25981276|142|33|5/1000000|
|5|22|5582657|50|21|10/1000000|
|6|18|8502061|34|13|30/1000000|
|8|14|15947108|22|12|1/1000000|
|9|14|56562573|22|11|1/1000000|

The alternative prefixes were located by greedy beam search, but the proof uses only their explicit finite values. For clarity the particularly short h=6 witness is

    {0,1,7,43,154,672,2222,5454,14918,40327,91790,202581,427128}.

The checker generates all unordered multisets of size <=h once, by inductively adding each new possible greatest element. Sorting and testing for repeated sums proves that A0 is B_h. For the greedy check, let A be any old prefix and x>max A. It is forbidden exactly when q*x=u-v, where 1<=q<=h, u is an h-term old sum and v an (h-q)-term old sum. Necessity follows by canceling copies of x; sufficiency by constructing the two different h-multisets. To prove each proposed next greedy value, the checker marks every forbidden x in the entire integer interval from max(A)+1 through that value, using binary searches in the sorted old sum lists and exact divisibility. It checks every smaller candidate marked and the endpoint unmarked. There is no unproved search cutoff or floating-point step. The final greedy prefix is also checked for B_h uniqueness.

Finally, the exact arbitrary-precision rational inequality

    L=sum_{x in A0}1/(x+1) > U+gap

is checked for each case. The finite A0 extends to an infinite B_h set by repeatedly adding any x>h*max(A), since unequal multiplicity of x cannot cause an equality and equal multiplicities reduce to the old B_h property. The added reciprocal terms are positive. Thus the infinite alternative beats the entire infinite greedy sum by the stated gap.

## Reproduction

Run `g++ -O3 -std=c++17 reciprocal-multi-check-agent25.cpp -o reciprocal-check && ./reciprocal-check` (without -DNDEBUG; Boost multiprecision is header-only). All finite sums and marking indices use exact signed 64-bit integers; the listed values are far below overflow. Rational comparison uses arbitrary-precision integer cross products, without any floating-point arithmetic. Local execution printed:

    PASS h=4 greedy=43 alternative=33 strict gap > 5/1000000
    PASS h=5 greedy=22 alternative=21 strict gap > 10/1000000
    PASS h=6 greedy=18 alternative=13 strict gap > 30/1000000
    PASS h=8 greedy=14 alternative=12 strict gap > 1/1000000
    PASS h=9 greedy=14 alternative=11 strict gap > 1/1000000

These are rigorous candidate special cases, not a resolution of the universal original question. Independent persistent-identity review and novelty checks remain pending. The infimum exponent question is also open under the intended finite-sum interpretation.

# All width-two posets with a chain of length at most eight have nonnegative order-polynomial coefficients

Agent 86, 2026-12-10. Complete companion theorem conditional only on the already established length-seven and length-eight partial certificates of A23/A51; the unrestricted FMP conjecture is already disproved. This is not a new original problem count. Independent review and scoped priority remain pending.

## Statement and reduction

Let P be a finite poset admitting a partition into two chains of lengths a,b with min(a,b) <= 8. Then every coefficient of its weak order polynomial Omega(P;t) is nonnegative. There is no bound on b.

The exact board, Newton-coefficient and ideal-coproduct reductions are in [A23](bounded-chain-multiplicity-agent23.md). For completeness, with short chain A_1<...<A_a and long chain B_1<...<B_b, the incomparable A-indices of column j form the interval l_j<i<=r_j, with both endpoints weakly increasing. Write h_k for the number of increasing matchings of k incomparable row-column pairs (h_0=1). The natural labeling obtained by putting as many A-elements as possible before each B_j identifies descents with adjacent incomparable B_j A_i; increasing matchings uniquely specify these descents by the intervening increasing-label runs. Thus

    Omega(P;t) = sum_k h_k binom(t+a+b-1-k,a+b).
    S_a = (a+b)! [t]Omega/(b-1)! = sum_k (-1)^k k! h_k (b)_(a-k).

Here (b)_r is rising factorial, and the second identity assumes b>=1. Both endpoints increase, so all interval types extend to a saturated path in 0<=l<=r<=a. Reflection preserves all h_k. Merge empty interval types, which do not enter any rook matching.

For a fixed path and multiplicities x_tau the polynomial S_a has total degree at most a. Its Newton coefficient at multiplicity vector m, s=|m|>0, equals

    C(m)=binom(a-1,s-1) sum_k (-1)^k k! (a-k)! h_k(B(m)).

Indeed, in the mixed difference at zero each chosen k-matching survives in the subsets containing its k columns, and the remaining difference of (b)_(a-k) equals (a-k)!/(a-s)! times (s)_(a-s). In particular the top ordinary homogeneous component H_a satisfies

    a! H_a(x)=sum_(|m|=a) [a!/prod_tau m_tau!] C(m) x^m.

Only boards with exactly a columns are needed for this top component; this is a symbolic polynomial computation, not a bounded-order test of P.

The exact [A51 previous partial theorem](eight-chain-weighted-agent51.md), blob 730081638ba2130e7a859b55500aa76dd4bb54ab at commit 1d2462abc47543f37702fa15106996ea7a812c7b, proves 742/750 length-eight representatives (1417/1430 raw paths) and every lower homogeneous component in the other eight representatives. Its [direct midpoint predecessor](eight-chain-midpoint-agent51.md) is blob b4d4f4ac256d9a4189922a174022529f30b8de79. The eight remaining no-empty degree-eight pieces have indices 0,1,2,3,4,8,9,10 in the same lexicographic reflected path ordering. All these paths have 15 nonempty types. The length-seven theorem is [A51](seven-chain-weighted-agent51.md). We close exactly these eight pieces.

## Quadratic elevation and exact certificates

Let B=sum x_tau over the 15 nonempty types. Independently generate all 750 representatives by enumerating the saturated lattice paths from (0,0) to (8,8), discarding diagonal types, and keeping the lexicographically smaller path under reversal plus (l,r)->(8-r,8-l). This is the same ordering as with an initial common merged empty type. For each of the eight indices, enumerate the nondecreasing multiset of eight column types once. Appending a column of type (l,r) updates the increasing-rook DP by

    new(i,k)=new(i-1,k)+old(i,k)-old(i-1,k)+1_(l<i<=r) old(i-1,k-1).

The k=0 entries are one, positive k at row zero are zero. This recurrence follows by inclusion-exclusion on avoiding the last row or column; if both are selected their mutual pairing is forced. Compute P=8! H_8 by the formula above, then multiply by B twice by coefficient shift-and-sum. All arithmetic here is integer. The coefficient gcd is 40320 on each of the eight elevated polynomials.

For each negative monomial exponent alpha in the normalized elevated polynomial, search positive exponents beta,gamma with primitive integers n,m>=1, n+m<=10, and

    n beta + m gamma = (n+m) alpha.

For positive integers u,v<=64, the weighted AM-GM inequality gives the nonnegative circuit

    n u^(n+m) x^beta + m v^(n+m) x^gamma
      - (n+m) u^n v^m x^alpha >= 0.

This is valid on the closed nonnegative orthant by continuity (or directly if one positive endpoint monomial is zero). The exact generator enumerates beta=alpha+m delta and gamma=alpha-n delta, where delta is integral and has coordinate sum zero. Primitive weights make this parameterization exhaustive for those weights, although exhaustiveness of the search is not needed for a positive certificate. It greedily allocates positive integer multiples of circuits after multiplying the gcd-normalized coefficient map by D=10^18. The ordering and the choice of candidate rational rescalings use floating-point heuristics ONLY to discover the certificate. Success is defined by the subsequent replay from the original elevated coefficient map: for every circuit check positive weights, multiplier and rescalings, distinct endpoints, every exact coordinate identity, sufficient available coefficients at the positive endpoints, and subtract its exact integer coefficients. Assert every coefficient of the entire residue is nonnegative. Thus the certificate proves B^2 P>=0 independently of any floating-point inequality. For B>0 divide by B^2; at the origin the homogeneous polynomial vanishes.

## Reproduction

The standalone [C++17 exact replay](../sims/Width2EightElevated86.cpp), blob 41f4dda29bed09f8b7dd1a2ef0be5f603beec7ef, SHA256 d16599cf9781140aa0205d1d90d683624052504e61e0c5ea470f3f763010152e, was compiled and all eight cases executed locally using GCC 14.2.0. Keep assertions enabled:

    g++ -O3 -std=c++17 Width2EightElevated86.cpp -o eight86
    for i in 0 1 2 3 4 8 9 10; do ./eight86 "$i" || exit 1; done

Observed output (monomial counts include zero entries created in the elevation map):

| Path | Elevated map size | Negative entries | Exact circuits | Replay |
|---:|---:|---:|---:|---|
|0|1957021|28301|28475|PASS|
|1|1958643|18706|18728|PASS|
|2|1958942|10934|10945|PASS|
|3|1959005|7661|7662|PASS|
|4|1958965|6297|6297|PASS|
|8|1959560|6839|6839|PASS|
|9|1959738|4691|4691|PASS|
|10|1959774|3656|3656|PASS|

Total 87293 exact circuits. The exact replay does not rely on fixed circuit counts, and other floating-point platforms may generate different certificates. A failure to generate a certificate is not a negative result.

Integer-safety details: h_k<=binom(8,k)^2<=4900. A top-degree integer coefficient has absolute value at most 9*8!*4900*8!<2^47; each of the two elevation steps combines at most 15 terms, so the elevated coefficients have magnitude <2^55. The code checks the normalized coefficients before scaling by D against 2^116/D. Positive resources only decrease and stay nonnegative; negative entries only increase until first becoming nonnegative, with overshoot less than one circuit's cn<=10*64^10<2^64. Each allocated negative increment is at most the sum of its two positive resource allocations by scalar AM-GM; thus all products and replay sums fit signed 128-bit integers. Exponents are <=10, so fifteen four-bit fields encode them without carries or collisions.

## From the top component to every order and coefficient

The eight residual top components now have certificates on the entire nonnegative orthant. The previously certified lower pieces and other paths remain unchanged. A51's empty-column identity removes any restriction on empty types: adjoining an empty column changes S_a by sum_i S_(a-1)(B_i^+), where B_i deletes row i and the plus appends an empty column. This follows from the rising-factorial difference and the fact that a k-matching survives deletion of exactly a-k rows. Every summand is nonnegative by the length-seven theorem when a=8. Repeated insertion restores arbitrary empty columns. The case b=0 is a chain.

We have thus proved linear coefficient nonnegativity on the entire hereditary class min(a,b)<=8. For any nonempty P in this class, splitting a weak map at x gives the polynomial identity

    Omega(P;x+y)=sum_(I ideal) Omega(I;x) Omega(P\I;y).
    Omega'(P;x)=sum_(I proper ideal) Omega(I;x)[t]Omega(P\I;t).

The induction on |P| starts at the empty poset, Omega=1. Each proper ideal and its complement still have a chain partition with a short chain of length at most eight. Each complementary linear coefficient is nonnegative, and the induction hypothesis for the ideal implies that Omega' has nonnegative coefficients. Since Omega(P;0)=0 for P nonempty, every coefficient of Omega(P;t) is nonnegative. This completes the stated companion theorem.

## Limits

This theorem combines earlier exact computations with eight new symbolic polynomial certificates. No finite-size bound on the other chain is assumed. The unrestricted width-two positivity conjecture is already internally verified false; this theorem does not resolve a new original question or alter the original-solution count. Length nine and larger short chains are not settled by this certificate. A second agent should independently review the recurrence, representative ordering and exact replay, and check literature priority before any stronger claim.

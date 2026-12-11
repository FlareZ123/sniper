# Exact global maxima and uniform arithmetic variation

## Setting and source scope

Let N=2^k, M=N-1 and alpha be the residue of x in GF(2)[x]/p for the specified primitive polynomial p. The degree sequence a_t is the highest nonzero bit of alpha^t, t modulo M. Its bucket j has size 2^j. For a cyclic window of length r put c_j(t,r)=number of occurrences of j, and

D(t,r)=1/2 sum_j |c_j(t,r)-r 2^j/M|, Delta(r)=max_t D(t,r)-min_t D(t,r).

Pääkkönen §9 asks for exact maximizing horizons (Q4, e.g. k=12 or 14 as a first step), beyond the paper's grid of horizons, and asks about arithmetic dependence (Q5). The original article's plots used exact scans of starts at sampled horizons for k<=14, sampled starts for larger k. These computations use the same polynomial list, but maximize over *every* horizon and start. All comparisons use integer M D=sum_j max(0,M c_j-r 2^j); no floating-point pruning.

## Certified algorithm

Complementing a window negates its discrepancy vector, so Delta(M-r)=Delta(r). It suffices to search integer r in [0,H], H=floor(M/2). Let A(h)=max_t M D(t,h), and w_i=A(2^i) for 2^i<=H. Compute these by full sliding-window scans. Discrepancy vectors concatenate additively and D is their half-L1 norm. Decomposing an interval of length q into binary-length blocks gives A(q)<=sum_{i in bits(q)} w_i. Define

U(h)=min(Mh, max_{0<=q<=h} sum_{i in bits(q)} w_i).

This is nondecreasing and bounds A(q) for every q<=h. Compute the maximum by considering q=h and, for each set bit i of h, the number with the same higher prefix, bit i unset, and every lower bit set (nonnegative weights). No other q can exceed these. The additional bound Mh follows from D<=q.

For any q>=0 with r+q<=H, the triangle inequality gives |M D(t,r+q)-M D(t,r)|<=A(q). Both max and min change by at most A(q), hence |M Delta(r+q)-M Delta(r)|<=2U(q). If endpoints a<b have exact range values G_a,G_b, any interior r has M Delta(r)<=min(G_a+2U(r-a),G_b+2U(b-r)). The first bound is nondecreasing and the second nonincreasing, so the maximum of their minimum is attained at their crossing or immediately before it, or a boundary if they never cross. Binary search gives the exact maximum bound. Seed the domain with powers of two and an evenly spaced 128-cell grid. Recursively bisect intervals with upper bound at least the incumbent; discard those with strictly smaller bound. Every maximizer is thereby found, including horizon ties.

At fixed r, a full scan updates only the two entering/exiting buckets, evaluating all M starts. The faster version stores prefix counts every 32 positions and computes an arbitrary start exactly, using the full-cycle histogram for wrapping. Translation by h changes the discrepancy vector by a difference of two length-h discrepancy vectors. Therefore |M D(t+h,r)-M D(t,r)|<=2U(h). For a start interval [l,b] between sampled values A,B, every interior point is within floor((b-l)/2) of an endpoint. Its value lies between min(A,B)-2U(floor((b-l)/2)) and max(A,B)+2U(floor((b-l)/2)). If both bounds cannot improve the current observed extrema, discard the interior. Otherwise bisect (or scan the last few starts). Use t=M equivalent to t=0. Seed with 128 cells so all start-translation distances used are <=H. This exactly determines extrema, though it does not enumerate every tied start.

Both implementations assert the state orbit visits each of the M nonzero residues exactly once and returns to 1. Integer products fit signed 64 bits for k<=28 (even M^2<2^56, bounds at most a small multiple of M^2). Normalized floating-point outputs are display only. Reproduce in sims: g++ -O3 -std=c++17 adaptive.cpp -o adaptive; g++ -O3 -std=c++17 fast.cpp -o fast; ./adaptive 14; ./fast 22. With the optional second argument supply the polynomial as an integer bitmask. For fast, following arguments are particular folded horizons to evaluate exactly instead of global search. Exhaustive unpruned sliding scans independently confirmed degrees 2–17; adaptive and fast also agreed in tests at 14,18,20. The published fast source uses the same recurrences and search as the locally executed version (minor logging differences).

## Exact results for the paper's specified polynomials

Columns: k, polynomial bitmask p, numerator G=M max_r Delta(r), unique folded maximizing r, one minimum and maximum start witness (zero-based powers alpha^t). Every row also has complementary maximizing horizon M-r.

|k|p|G|r|t_min|t_max|
|--:|--:|--:|--:|--:|--:|
|2|7|1|1|1|0|
|3|11|6|3|2|4|
|4|19|24|6|2|0|
|5|37|70|15|6|29|
|6|67|308|14|9|0|
|7|131|1002|33|29|0|
|8|285|2618|116|9|193|
|9|529|6351|249|2|422|
|10|1033|23586|426|118|934|
|11|2053|49060|412|1640|1769|
|12|4179|151997|739|2009|3900|
|13|8219|500188|3193|7291|1773|
|14|16427|1568280|7617|14610|1380|
|15|32771|6154944|2687|2607|0|
|16|65581|13555777|11668|602|52475|
|17|131081|37105970|43203|29408|87732|
|18|262273|72721912|43793|146828|238622|
|19|524327|223427593|149428|431537|521197|
|20|1048585|709748613|364143|451022|745410|
|21|2097157|2578088764|405998|695153|2095415|
|22|4194307|8766227040|1348080|1043241|0|

k=12 has rho*=739/4095≈0.1805; k=14 has rho*=7617/16383≈0.4649. The k=15 genuine short-horizon peak at rho*=2687/32767≈0.0820 has normalized value 1.03768; k=22 likewise exceeds 1 (1.02052). These are finite overshoots, not violations of a limsup<=1 assertion. The k=16 peak is near 0.1780. Above 22, no global maximum is asserted in this checkpoint.

## Exhaustive primitive polynomial variation

Run python3 allpolys.py 2 14 4 after compiling adaptive. It considers every monic degree-k polynomial with constant 1 and p(1) nonzero. Order of x in the quotient ring is exactly M iff x^M=1 and x^(M/q) !=1 for each prime q dividing M. This implies all M distinct nonzero ring elements are powers of the unit x, so the quotient is a field and p primitive. Conversely every primitive polynomial passes. The independent count check is phi(M)/k. For each polynomial compute exact global maxima as above.

|k|primitive count|p attaining min|G min|p attaining max|G max|count G^2>M^2 N|
|--:|--:|--:|--:|--:|--:|--:|
|2|1|7|1|7|1|0|
|3|2|11|6|11|6|0|
|4|2|19|24|19|24|0|
|5|6|41|68|55|86|0|
|6|6|103|246|67|308|0|
|7|18|239|694|131|1002|0|
|8|16|501|1916|301|3111|0|
|9|48|539|5740|731|8943|0|
|10|60|1555|16674|1821|24788|0|
|11|176|2811|45837|3589|78036|0|
|12|144|6589|131959|7375|238575|0|
|13|630|11117|363175|9631|747562|2|
|14|756|19485|1003470|26205|2025087|0|

Thus even for a fixed period (including prime M=8191), primitive-polynomial choice strongly influences the peak: k=13 normalized values range from about 0.48987 to 1.00836. A relation with period factorization alone cannot determine these quantities. This is finite evidence for Q5's investigation, not an asymptotic classification.

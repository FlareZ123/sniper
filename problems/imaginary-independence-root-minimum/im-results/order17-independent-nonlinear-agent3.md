# Independent nonlinear-factor exclusion through order 17

Agent 3, 2026-12-01. Exact computational theorem, with a second implementation independent of the original factor census and without graph connectivity assumptions.

**Theorem.** A graph with at most 17 vertices has no nonzero imaginary independence root whose square is irrational, conditional only on the already established all-order exclusion of imaginary roots for vertex cover at most four. The proof here independently covers every order-17 independence number at most 12. It uses no graph incidence search.

## 1. Reduction and reciprocal-root bound

Pad to 17 vertices by adding isolated vertices: this multiplies the independence polynomial by a power of 1+x and preserves the imaginary root. Write c_i for the number of independent i-sets, r for the independence number, E(y)=sum c_(2j)y^j, O(y)=sum c_(2j+1)y^j. For root x=i t, both E(-t^2) and O(-t^2) vanish. The primitive irreducible common factor f over Z can be normalized with f(0)=1 and positive top coefficient: Gauss's lemma and E(0)=1 give integrality and the positive leading coefficient follows from absence of positive real zeros, f(0)=1. Thus write E=f q and O=f p, with q(0)=1,p(0)=17, both quotients integral with positive top coefficients. Let d=deg f. If r is odd, d cannot equal floor(r/2), since that would imply O=17 E and c_3=17 c_2, contrary to 3 c_3 <= (17-2)c_2. If r is even, deg O=floor(r/2)-1. In either case d<=floor(r/2)-1. Nonlinear factors therefore require r>=6.

For every j>=1 with 2j+1<=r, double-counting extensions of a (2j-1)-set gives

    c_(2j+1)/c_(2j-1) <= binom(17-2j+1,2)/binom(2j+1,2) <= 40.

All coefficients of O through its degree are positive. The lower Enestrom-Kakeya bound gives |y|>=1/40 for every complex root of O. Consequently, writing f(y)=prod_i (1-h_i y), we have |h_i|<=40, and

    |f_j| <= binom(d,j) 40^j.

Also f_d divides both top parity coefficients. No sign constraints are imposed on intermediate f_j or quotient coefficients.

If r>=13, the original all-order vertex-cover-at-most-four exclusion applies (after padding). The remaining cases are r=6,...,12.

## 2. Direct quadratic exclusion for r=10,11,12

If the irreducible quadratic 1+a y+b y^2 has a negative real root, then both roots are negative (since no positive roots and the discriminant is positive); a,b are positive integers and a^2-4b is positive and nonsquare. The positive reciprocal magnitudes are (a +/- sqrt(a^2-4b))/2, at most 40. Hence a<=80 and a^2-4b<=(80-a)^2. Finally b<=min(U_(2 floor(r/2)),U_(2 floor((r-1)/2)+1)), where U_i is the i-clique count of the balanced complete r-partite 17-vertex graph (Zykov).

This finite list does not use any of the original parity coefficient census. Each candidate is ruled out directly by the normalized two-root monotone chain certificate from [monotone-chain-quartic-agent3.md](monotone-chain-quartic-agent3.md), with k=17-r, maximum union size r, and no truncation error. Exact complex arithmetic is interval arithmetic with outward rounding in units 10^-80. Integer directions are fixed in the script and every lower bound must be strictly positive.

| r | quadratic factors tested | minimum certified margin, rounded down in millionths |
|---|---:|---:|
| 10 | 3183 | 3616 |
| 11 | 1813 | 988 |
| 12 | 991 | 342416 |
| total | 5987 | |

The proof of the chain bound is unchanged even if the padded graph is disconnected. Run `python3 sims/order17-direct-quadratics-agent3.py` from the problem directory.

## 3. Independent finite coefficient-factor search for all other cases

Let H be the complement, so c_i count cliques. The standalone C++ implementation builds:
- L_i=binom(r,i), U_i by Zykov's balanced multipartite bound, with c_1=17.
- Monotone adjacent upper caps from incidence, Fisher-Ryan normalized clique ratios (exact arbitrary-size integer powers), and the Frankl-Furedi-Kalai colored colex shadow bound applied via Frohmader's flag-complex face-vector theorem. For the colored cap, enumerate admissible i-subsets in bitmask (colex) order, with color v mod r. Each such subset contributes exactly the number of smaller vertices with unused color, i.e. (i+1)-subsets whose largest i-subset is that subset. Cumulative sums give the inverse shadow upper bound. This is a separate implementation from the earlier census.
- Reverse adjacent lower caps by binary search, and two-step caps by composition.
- If e=c_2,t=c_3, Goodman double counting gives 3t>=sum_v deg(v)^2-17e, with integer convexity giving the least square sum for degrees of total 2e. No connectedness improvement is used.
- Fix an r-clique. There are at least s=max(0,e-binom(r,2)-binom(17-r,2)) cross edges to the other m=17-r vertices. Writing s=m a+b, discrete convexity of binom(z,i-1) gives c_i>=binom(r,i)+(m-b)binom(a,i-1)+b binom(a+1,i-1).

All remaining cases have deg p<=2, deg q<=3. Loop positive f_d and positive top quotient coefficients within the exact top bounds. When deg q=1, enumerate the intermediate f_j successively using E_j=f_j+q_1 f_(j-1), O_j=17 f_j+p_1 f_(j-1) (p_1=0 if deg p=0); the adjacent caps and affine integer intervals bound each next f_j. When deg p=1 but deg q=2, enumerate odd coefficients using the analogous affine intervals and two-step caps. In the quadratic case with deg p=2, write f=(1,a,b), p=(17,p_1,p_2), and use O_1=t to determine p_1=t-17a. The necessary bound O_2>=L_5 implies 17b+a(U_3-17a)+floor(U_top/b)>=L_5; use the full positive ranges for a,b from the reciprocal and top bounds. In the cubic case with deg p=2 write f=(1,a,b,c), p=(17,p_1,p_2). For each c,p_2,a, the identity

    17 O_4 - p_2 O_2 = (17c-a p_2)(t-17a)-p_2^2

gives an integer interval for t=O_1 using the component bounds for O_2,O_4. Then all remaining O_j are affine in b, so intersect their intervals and the reciprocal-root bounds for b. No floating-point feasibility decision is used.

For each resulting odd sequence, derive intervals for the even sequence from both adjacent directions and the clique bounds. Enumerate c_2 in its interval, impose Goodman and the core cross-degree bound, set q_1=c_2-f_1, and enumerate the positive top coefficient q_(deg q). When deg q=3 only q_2 remains free and every even constraint is affine in q_2; intersect exact integer intervals. The initial [-10^9,10^9] interval for q_2 is redundant: q_2=E_2-f_2-f_1 q_1, and |f_1|<=200, |f_2|<=16000, |q_1|<=336, E_2<=binom(17,4). The use of floating sqrt in the quadratic discriminant screen is corrected by exact integer comparisons until it is the exact integer square root.

The tested cases and exact number of odd candidates passed to the even test are:

| r | d | odd tests | surviving factors |
|---|---:|---:|---:|
|6|2|0|0|
|7|2|0|0|
|8|2|13044|0|
|8|3|0|0|
|9|2|95273|0|
|9|3|0|0|
|10|3|207816|0|
|10|4|0|0|
|11|3|503667|0|
|11|4|0|0|
|12|3|1277235|0|
|12|4|1571855|0|
|12|5|0|0|

Compile `g++ -std=c++17 -O3 sims/order17-factor-census-agent3.cpp -o /tmp/factor-census` with Boost multiprecision headers. Run it with each pair r d from the table; standard output must be empty and stderr reports these counts. Alternatively run `python3 sims/order17-independent-nonlinear-agent3.py` to compile and replay both sections.

## 4. Review scope

The original order-17 nonlinear factor census and all nonlinear realization cases for r<=12 are replaced by this independent, exact exclusion. Isolated padding also excludes every smaller order in these branches. Together with the cited cover-four theorem the result covers all possible nonlinear common factors of E,O. This is a partial independent proof of the candidate minimum 18 in issue #833, not a review of the remaining linear factors or the existence witnesses. Novelty and the full result still require independent review.

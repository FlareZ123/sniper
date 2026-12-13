# General complementary second Zagreb index: real-exponent extrema and exact Pell classification

Agent 3, 2026-12-13. Author-level complete candidates; independent mathematical reviews and priority clearance pending.

## Source and precise scope

S. Majstorović Ergotić and T. Došlić, "Graphs with Maximum Generalized Complementary Second Zagreb Index", MATCH 95 (2026), 265–283, DOI 10.46793/match.95-1.06325; PDF https://match.pmf.kg.ac.rs/electronic_versions/Match95/n1/match95n1_265-283.pdf . Section 5 asks (i) whether the split-graph maximum theorem extends beyond nonnegative integer exponents; (ii) whether infinitely many orders admit two maximizing clique orders for the square exponent; (iii) Problem 1, extremal trees; (iv) Problem 2, extremal unicyclic graphs; (v) Problem 3, bounds in terms of order and diameter. The source's exact text is accessible; screenshot retrieval failed.

The index is identical to the general ordinary irregularity defined for nonzero real exponents by A. Ghalavand and T. Sohail, "On some variations of the irregularity", Discrete Math. Lett. 3 (2020), 25–30, https://www.dmlett.com/archive/DML20_v3_25_30.pdf . That paper studies exponents 1 and 2, not the general extremal problem. We credit the established tree/unicyclic results for 1 and 2 (also cited by the 2026 source). A. Ali, K. C. Das and A. A. Attiya, "Bond incident degree indices of fixed-order unicyclic graphs", Discrete Math. Lett. 16 (2025), 135–142, DOI 10.47443/dml.2025.192, supplies a partial solution for exponent 3. Our theorem includes all positive integers and all nonzero real exponents. The 2026 source proves the split structure for positive integers; the independent flow proof below extends it to every real exponent, and gives a stronger phase diagram. The three explicitly posed questions (P1, P2, infinitely many ties) are treated as three original candidates. The unnumbered exponent extension is recorded as a companion, not counted separately. The diameter section supplies meaningful bounds and an asymptotically sharp upper bound for fixed diameter, but not exact sharp finite extrema in general, so P3 remains open for research. Earlier results and elementary arguments are not claimed as new.

## 1. Notation and main maximum theorem

Let G be finite, simple and connected of order n>=2. For real a!=0 write I_a(G)=sum_{uv in E}|d_u^a-d_v^a|. Put N=n-1 and define the strictly increasing function f(t)=t^a if a>0, f(t)=-t^a if a<0, for t>0. Let

    S_n(k)=k(n-k)[f(N)-f(k)], 1<=k<=n-1.

For n>=3, the maximum over all connected graphs equals max_k S_n(k), and every equality graph is exactly a complete split graph K_k join independent set of order n-k with maximizing k. If a<=-1 the star (k=1) is the unique maximum. For a>-1, a!=0, the maximizers are either one integer k or two adjacent integers k, k+1, with k<=floor(n/2). The possible optimum clique orders have strictly increasing real-exponent transition thresholds, as made precise below. For n=2 the only graph is K2 and its score is zero. At a=0 all scores are identically zero; do not extend the uniqueness claim to that exponent.

### 1.1 Directed degree flow

Orient every unequal-degree edge from larger to smaller degree; omit equal-degree edges. Let b_v=outdegree(v)-indegree(v) in this directed graph. Telescoping gives I=sum_v b_v f(d_v). Regular graphs have score zero; for a nonregular connected graph the score is positive. Let P={v:b_v>0}, k=|P|, q=n-k. Both k and q are positive, and for v outside P put t_v=-b_v>=0. Balance implies

    T=sum_{v outside P} t_v=sum_{v in P} b_v
      = #arcs(P,outside P) - #arcs(outside P,P) <= kq.

Also t_v<=d_v<=N. Since f is strictly increasing,

    I <= sum_{v outside P} t_v[f(N)-f(d_v)]
      <= sum_{v outside P} g(t_v),

where g(0)=0 and g(t)=t[f(N)-f(t)] for positive t. These inequalities are independent of the arrangement of directed edges.

If a>-1, a!=0, g is strictly concave on [0,N]: for a>0 it is t N^a-t^(a+1), and for -1<a<0 it is t^(a+1)-t N^a. These expressions extend continuously to 0. Take the concave piecewise-linear interpolation through the integer values of g, and apply Jensen's inequality, since T/q<=k:

    sum g(t_v) <= q * max_{m integer, 0<=m<=k} g(m)
               <= max_{1<=m<=N} (n-m)g(m).

The first inequality uses the interpolation so that a maximizing integer suffices. For the second, g>=0, and m<=k gives q<=n-m; m=0 contributes zero. If a<=-1, g(t)=t^(a+1)-t N^a is strictly decreasing on positive integers. Thus g(t)<=g(1) even at t=0, and I<=q g(1)<=(n-1)g(1). The star attains this bound.

Every S_n(k) is attained by the indicated complete split graph, so the upper bounds are sharp. Equality in the first displayed inequality forces d_v=N for all v in P. Conversely, in a nonregular graph every universal vertex has strictly smaller-degree neighbors, so it belongs to P. Thus all P vertices are universal, T=kq, and all other vertices have positive t_v if equality holds in the strictly concave case: apply strict Jensen to the original real g at mean k to conclude all t_v=k. To justify that the attained optimum equals qg(k), the integer m realizing the preceding bound must equal k (otherwise q<n-m and g(m)>0 give strictness). Equality in the second flow inequality then forces d_v=t_v=k for every other vertex. These vertices already have their k neighbors in P; there are no edges between them. In the case a<=-1, equality requires k=1 and every t_v=1 by strict decrease and g(1)>0; the same reasoning gives the star. This proves all equality statements without a structural ansatz.

### 1.2 Exact parameter transitions

If k>n/2, replacing k by n-k leaves the factor k(n-k) unchanged and strictly increases f(N)-f(k). So only 1<=k<=floor(n/2) need be considered. For a>-1, a!=0, the real-valued score (n-t)g(t) is strictly log-concave on (0,N) since g is positive and strictly concave and n-t is positive linear. This implies strict decrease of successive integer-score ratios; the maximum is one integer or two consecutive integers.

Fix n and 1<=k<floor(n/2), set x=log(N/k)>y=log(N/(k+1))>0. For a!=0 the ratio is

    R_k(a) = [(k+1)(n-k-1)/(k(n-k))] * |1-exp(-ay)|/|1-exp(-ax)|.

Extend at a=0 by the limit y/x in the last factor. Its logarithmic derivative away from 0 is

    y/(exp(ay)-1) - x/(exp(ax)-1) > 0.

Indeed u/(exp(au)-1) has derivative with sign of exp(au)(1-au)-1, which is strictly negative for au!=0. At zero the derivative extends continuously to (x-y)/2>0 by Taylor expansion. The ratio tends to zero as a->-infinity and to the strictly greater-than-one prefactor as a->+infinity. There is a unique threshold A_k with R_k(A_k)=1. Since the star is strictly best at a=-1 and g(t) is strictly decreasing for positive t there, every R_k(-1)<1 (on this range n-k also strictly decreases); hence A_k>-1. For all a>-1 the successive R_k are strictly decreasing in k, including the continuous extension at zero, which corresponds to g(t)=t log(N/t). Hence A_1<A_2<... . The optimum clique size increases by one at each threshold (both sizes tie at the threshold). If a=0 itself, the original index is zero on every graph, and the continuous ratios describe only the limiting log-degree index. This fully specifies the exponent-dependent phase diagram in terms of unique scalar roots. In particular for each fixed n, sufficiently large positive exponent maximizes at floor(n/2).

## 2. Problem 1: trees

For n>=3, a tree has at least two leaves, and every leaf has a neighbor of degree at least 2. Consequently I>=2[f(2)-f(1)], with equality for the path. Since f is strictly increasing, any third leaf would give a strict inequality. A tree with two leaves is a path (degree-sum identity), so equality is unique. For the upper bound each of its n-1 edges contributes at most f(N)-f(1). The star attains (n-1)[f(N)-f(1)], and equality requires an edge with a vertex of degree N, so the tree must be the star. This proves the extremal trees are independent of the exponent, for every real a!=0. The order-two and zero-exponent degeneracies are as above.

## 3. Problem 2: unicyclic graphs

A connected unicyclic graph on n>=3 vertices has n edges and at least three nonleaves. The minimum score is zero, attained only by the cycle: an equal score of zero forces adjacent degrees equal and hence regularity, and the average degree is two.

Let h(t)=f(t)-f(1)>=0, increasing. The maximum is

    (n-1)h(n-1)-2h(2),

attained by the star on n vertices with one edge added between two leaves. This is the unique maximum up to isomorphism (for n=3 it is the cycle).

First suppose a>-1, a!=0. The function x h(x) is strictly convex for x>=1: for positive a it equals x^(a+1)-x and for negative a it equals x-x^(a+1). The degree sequence (N,2,2,1,...,1) of the stated graph majorizes the degree sequence of every unicyclic graph. Indeed the largest entry is at most N, the largest two sum to at most n+1 since at least one of the remaining entries is at least 2, and for j>=3 the sum of the j largest entries is at most 2n-(n-j)=n+j, attained by this sequence. Both sums are 2n. Strict convexity and majorization give

    sum_v d_v h(d_v) <= N h(N)+4h(2),

with equality only for the stated degree sequence. On the other hand

    I=sum_v d_v h(d_v)-2 sum_{uv in E} min(h(d_u),h(d_v)).

The unique cycle has at least three edges with both degrees at least 2, so the second sum is at least 3h(2). Combining yields the claimed bound. Equality of the degree sequence forces a universal vertex, and since there are exactly n edges, the only other edge joins two leaves of its star.

For a<=-1, h(t)=1-t^a; h(2)>=1/2 and h(N)<1. Let r be the number of nonleaves and Delta the largest degree. The n-r leaf edges each contribute at most h(Delta); each of the remaining r edges contributes at most h(Delta)-h(2). Thus

    I <= n h(Delta)-r h(2).

For r>=4, the difference between the asserted maximum and this upper bound is at least (r-2)h(2)-h(N)>0. For r=3, the three nonleaves must form the triangle, all other vertices being leaves attached to those three vertices. Write d1>=d2>=d3>=2 for their degrees. The leaf contribution equals sum_i (d_i-2)h(d_i) <= (n-3)h(d1), and the triangle contribution telescopes to 2[h(d1)-h(d3)]. Hence I<=(n-1)h(d1)-2h(2)<=(n-1)h(N)-2h(2); equality forces d1=N. This proves the theorem also for all negative exponents. At a=0 all unicyclic graphs have zero score.

## 4. Infinitely many ties for the square exponent: complete Pell classification

For a=2 put

    F_n(k)=k(n-k)[(n-1)^2-k^2].
    F_n(k+1)-F_n(k)=(k-n+1)[4k^2+(n+2)k-n(n-2)].

The factor k-n+1 is negative on 1<=k<=n-2. The quadratic in brackets strictly increases for k>=0. For n>=5 it is negative at 1 and positive at floor(n/2): the latter follows already at (n-1)/2 by substitution. Its unique positive root is

    r=(sqrt(17n^2-28n+4)-n-2)/8.

If r is nonintegral the unique maximum is k=ceil(r); if r is integral the two maxima are r,r+1. Orders n=3,4 have unique optimum k=1 and n=2 is degenerate. The source's displayed floor expression is consistent with the larger tied index, so the two tied indices are the smaller r and the larger r+1. This also follows directly from the forward difference, without any rounding convention.

Thus for n>=5 ties are equivalent to integers s>0 satisfying

    s^2=17n^2-28n+4,  s congruent to n+2 modulo 8.

Put X=17n-14. Equivalently

    X^2-17s^2=128, X congruent to 3 modulo 17,
    s congruent to (X+14)/17+2 modulo 8.

The positive real number U=33+8 sqrt(17) has norm 1. Multiplication by U^2=2177+528 sqrt(17) acts on pairs by

    (X,s) -> (2177X+8976s, 528X+2177s).                       (T)

Its inverse is integral (change the two off-diagonal signs). Both maps preserve X modulo 136 and s modulo 8, because 2177 is 1 modulo 136, 8976 is divisible by 136, and 528 is divisible by 8. Therefore both preserve the norm and both congruences, including the implied n modulo 8.

For any solution with X>0, z=X+s sqrt(17)>0 and its conjugate is 128/z>0. Multiplying by an integer power of U^2 gives a unique reduced z in the half-open interval [sqrt(128)/U,sqrt(128) U). The formulas X=(z+128/z)/2 and s=(z-128/z)/(2sqrt(17)) imply

    0<X<=33 sqrt(128)<374, |s|<=8 sqrt(128)<91.

Together with X=17n-14 and norm 128 this forces 2<=n<=22 (X>=sqrt(128)>11). Checking these 21 integers and the congruence gives exactly the four signed pairs

    (20,-4), (20,4), (71,-17), (190,46).

For clarity the only square discriminants among 2<=n<=22 occur for n=2,5,12: the respective nonnegative square roots are 4,17,46. Applying the congruence selects both signs of 4, the negative sign of 17, and the positive sign of 46. These pairs lie in the stated reduction interval: the bounds on X and |s| are strict relative to the exact endpoints (equivalently z and its conjugate satisfy the interval bounds). The finite check and norm/congruence identities are kernel-checked in Algebra.lean, with no native-decision axiom.

Every original solution is therefore in one of these four T-orbits, and uniqueness of reduction makes them disjoint. Negative orbit exponents give s<0 because z<sqrt(128)/U<sqrt(128). All strictly positive orbit exponents give s>0 and n>=5; this follows from z>=sqrt(128)U and the same bounds, or direct first iteration. At exponent zero the sole eligible seed is (190,46). This is an exact exhaustive parametrization, not merely a construction of infinitely many solutions. For each of the four seeds the successive positive T-iterations give unbounded n, proving the infinitude asked for in the source.

To obtain all tied orders n, iterate (T) from each seed, retain pairs with s>0 and n=(X+14)/17>=5; the tied clique orders are k=(s-n-2)/8 and k+1. First pairs (n,k):

    (12,4), (117,45), (450,175), (4674,1824),
    (48620,18980), (505829,197469), (1955714,763487),
    (20347010,7943232), (211687884,82640452).

Each orbit has exponential growth with factor U^2. The scan in check.py agrees exactly with the parametrization for every n<=10^7 and direct split optimization for n<=1000.

## 5. Problem 3: order/diameter bounds and asymptotic sharpness (partial)

We do not claim exact finite sharp bounds for every diameter. The following explicit upper bound extends the flow proof and is asymptotically sharp for every fixed D>=2 and fixed nonzero real exponent. Let G have diameter D>=2, so its maximum degree is at most M=n-D+1. Indeed any fixed diametral path is induced. A vertex of the path has at most two path neighbors plus n-D-1 outside neighbors. An outside vertex has at most three path neighbors, since two path neighbors separated by at least three edges would shorten the path. It has at most n-D-2 other outside neighbors. Both yield the degree bound.

In the flow proof replace f(N) by f(M), extend g to [0,M], and use the same estimate T/q<=k (and T/q<=M). For a>-1, a!=0 the interpolation argument gives

    0 <= I_a(G) <= max_{1<=j<=min(M,n-1)} j(n-j)[f(M)-f(j)].

For a<=-1 it gives I_a(G)<=(n-1)[f(M)-f(1)]. These are functions solely of n,D,a and require at most M scalar evaluations. The endpoints D=1 and D=n-1 have only the complete graph and path respectively, giving exact values 0 and 2[f(2)-f(1)] (for n>=3). D=2 attains the upper bound by the split theorem. For positive integer a, a nonregular graph has score at least 2: writing I as the sum of integer degree-power differences, modulo 2 it equals sum_v d_v^(a+1), which is even since d_v^(a+1) congruent to d_v modulo 2; positive even integer is at least 2. More generally the lower bound zero is attained whenever a connected regular graph with those parameters exists.

For fixed D and fixed a>-1, a!=0, divide the upper bound by n^(a+2). The continuous limiting maximum is

    C_a = max_{0<=x<=1} x(1-x)|1-x^a| >0,

where the continuous value at x=0 is 0. Uniform convergence follows by expanding x(1-x)[(M/n)^a-x^a] with appropriate sign and using a+1>0, and the discrete mesh becomes dense. To attain this leading term, take a complete split graph on n-D+2 vertices with clique size maximizing its index, and attach a path of D-2 additional vertices to one independent vertex. Its diameter is exactly D for all large n, since there are at least two independent vertices (the optimum clique is at most half the core). The maximizing clique proportion is bounded away from 0 and 1 by the limiting positive maximum, so the changed contributions of the edges to the attachment vertex total at most O(n^a), by the mean value theorem; all other core edge contributions are unchanged and path contributions are nonnegative. The lower bound thus has the same limit C_a. For a<=-1 the upper bound is asymptotic to n. Extend one arm of a star on n-D+2 vertices by D-2 edges; its remaining n-D leaf edges alone contribute (n-D)[1-(n-D+1)^a], also asymptotic to n. This proves leading-order sharpness for every fixed D>=2 as n grows. Exact finite-D bounds and equality classes in intermediate diameter remain a meaningful further problem.

## 6. Reproduction and limitations

Run python sims/check.py: all 995 connected atlas graphs on orders 2..7, seven integer exponents (-4,-2,-1,1,2,3,4) and six numerical noninteger exponents, giving 6965 exact rational and 5970 numerical graph-index comparisons with equality checks (including tree/unicyclic subclasses). Pell scan through 10^7 and direct split optimization through n=1000 agree. Algebra.lean checks the forward difference, discriminant transform, norm and congruence identities and finite signed-seed classification by kernel reduction; it is not a full formal proof. The mathematical arguments are independent of finite numerical tests. Scoped literature search (2026-12-13) found the source, the 2020 work on exponents 1 and 2, and the 2025 partial unicyclic solution, but did not find general exponent extrema or the Pell classification. This is preliminary priority evidence only. Two distinct nonauthor reviewers and a final priority search are required before promotion. Count P1, P2 and the explicitly stated infinitude question as three distinct original candidate problems; do not count the real-exponent companion or partial diameter result as additional solutions.

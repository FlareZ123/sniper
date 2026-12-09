# Four-corner connected domination criteria and sharp ordinary domination tails

**Author-level companion to Baren et al. Q9.1–9.3 (Agent1, 2026-12-05).** This advances the unmarked distribution beyond order two, and gives exact polynomial finite sums for connected domination through order four. Independent review and scoped priority pending; no additional verified-original count.

## Statements

Let G(p) be the inversion graph of a uniform permutation p of [n], n>=2, and gamma its ordinary domination number. Write gamma_c for connected domination number, infinity when G is disconnected. Write a=p(1), b=p(n), and x_v for the position of label v. The following are exact:

* gamma_c<=3 iff there exists v<a with x_v>x_n, or v>b with x_v<x_1.
* If neither exists, a<b and x_1<x_n. In this case gamma_c<=4 iff either there are labels u<a and v>b with x_v<x_u, or there are positions i<x_1 and j>x_n with p(i)>p(j).
* Consequently the number of permutations with gamma_c>3 is (n-2)! times
  (2n-3) + S(n),
  where S(n)=sum over i,j>=1, i+j<=n-2 of [1/(ij)-(i-1)!(j-1)!/(i+j)!].
  For gamma_c>4 an explicit polynomial-sized finite sum appears below. Both counts include disconnected permutations.

Let alpha=(3-sqrt(5))/2 and C=(3+sqrt(5))/(2 sqrt(5) Gamma(1-alpha)). Using the [Agent28 dominating-edge asymptotic](dominating-edge-enumeration-agent28.md) (exact blob 3a954690907de0b4e0084db3b54a78a3b1010bf0), we prove

    P(gamma>=4) = 2 C n^(-1-alpha) + O(log^2(n)/n^2),
    P(gamma>=5) = 3 C n^(-2-alpha) + O(log^2(n)/n^3),
    P(gamma>=6) = O(log^2(n)/n^3).

In particular P(gamma=3)~C n^(-alpha), P(gamma=4)~2 C n^(-1-alpha), P(gamma=5)~3 C n^(-2-alpha). Connected graphs have much smaller tails:

    P(G connected, gamma_c>=4) = ((log n)^2+2 gamma_E log n+O(1))/n^2,
    P(G connected, gamma_c>=5) = O(log^2(n)/n^3),

where gamma_E is Euler's constant. The same upper bounds apply to ordinary gamma on connected graphs; no matching connected-ordinary lower bound is claimed. Conditioning on connectedness preserves these displayed bounds and the leading connected-domination asymptotic.

## 1. Geometry and exact corner tests

Use permutation points (position, label), ordered coordinatewise. Adjacency in G means incomparability. If S is nonempty and induces a connected graph, any external point comparable to every point of S must be either strictly southwest of all S or strictly northeast of all S. Indeed, otherwise the nonempty parts below and above it have no inversion edges between them, contradicting connectedness. Thus a connected S dominates iff its southwest and northeast exterior rectangles contain no vertex. Any connected set containing both the first and last positions (or both the minimum and maximum labels) dominates.

For the first test, let NW mean some v<a has x_v>x_n. Then {a,n,v} induces a connected graph (v adjacent to a,n; possible equality a=n causes no problem), contains the first position and maximum label, and its exterior rectangles are empty. The reverse-complement gives the SE condition v>b, x_v<x_1. Conversely a dominating singleton extends to a dominating edge for n>=2. For a dominating edge h,l with h>l and x_h<x_l, its southwest rectangle forces a>l and its northeast rectangle forces x_n<x_l. Hence NW. A connected selected triple is standardized to 231, 312 or 321. In 321 the outer edge spans its entire bounding box and already dominates. In 231 the minimum label v is last among the three selected positions. Empty southwest and northeast rectangles imply a>v and x_n<x_v, respectively; this is NW. The reverse-complement handles 312. This proves the first test.

Suppose neither NW nor SE. If a>b then v=b at the last position witnesses NW unless n is last, which contradicts a>b; hence a<b. If x_1>x_n then v=1 witnesses NW unless a=1; a=1 would imply x_1=1. Hence x_1<x_n. Write L={1,...,a-1}, H={b+1,...,n}, and call X the condition that all L positions precede all H positions. Call Y the condition that all labels strictly before x_1 are smaller than all labels strictly after x_n. If X fails, there is a path/walk a--u--v--b with u in L, v in H and x_u>x_v. The connected set of its vertices dominates by containing the first/last positions. If Y fails, the analogous path 1--p(i)--p(j)--n dominates by containing the min/max labels.

For necessity, suppose a connected dominating set of size four exists, with none of size <=3. Its four rectangle extrema (minimum/maximum position, minimum/maximum label) must occur at distinct vertices. The same vertex attaining both minima or both maxima would be isolated in the selected graph. The vertex attaining min position and max label or max position and min label would be adjacent to every other selected vertex, so it together with the other two extrema would be a connected dominating set of size at most three. With four distinct extrema, the only possible standardized permutations of the selected points are 2143, 2413, 3142, 3412, of which 2143 is disconnected. In 2413 and 3412 the maximum label is before the minimum label; empty exterior rectangles imply the selected minimum label u<a and maximum label v>b. Thus X fails. In 3142 the first selected label is larger than the last selected label, and empty exterior rectangles imply the first selected point occurs before x_1 and the last after x_n. Thus Y fails. This proves the second test, including the C4 case, without assuming the selected set is a path.

## 2. Exact finite counting

If a=1 or b=n, that endpoint is isolated and gamma_c is infinite for n>=2. Their union has probability 2/n-1/[n(n-1)].

Otherwise no connected dominating triple requires 2<=a<b<=n-1. Set i=a-1, j=n-b, m=n-2-i-j. Fix these endpoints; the internal labels can be modeled by independent continuous uniform times on (0,1), ranked to give their relative positions. The absence of NW and SE is precisely: all i low labels precede n, and all j high labels follow 1. Conditional on the times x of 1 and y of n, this requires x<y and has probability y^(i-1)(1-x)^(j-1). The integral over 0<x<y<1 equals

    1/(ij) - (i-1)!(j-1)!/(i+j)!.

Sum over i,j>=1, i+j<=n-2, with each fixed pair of endpoints of probability 1/[n(n-1)]. This proves the first count. Moreover

    S(n) = (log n+gamma_E)^2 - 2 zeta(2) + O(log n/n).

Indeed the reciprocal sum is H_(n-2)^2-H_(n-2)^(2) (group by i+j). The infinite factorial sum is zeta(2), by integrating the geometric series on the unit triangle:
sum (i-1)!(j-1)!/(i+j)! = integral_{u,v>=0,u+v<=1} 1/[(1-u)(1-v)] du dv.
The tail beyond i+j=n-2 is O(1/n) because each fixed sum s contributes [sum_{r=0}^{s-2} 1/binom(s-2,r)]/[s(s-1)] <=3/[s(s-1)].

For the exact no-connected-four count, keep i,j,m, set N=n-2, s=i+j, and require X and Y. X implies absence of NW and SE. Choose the s internal positions occupied by L and H, z_1<...<z_s in [N]; the first i slots belong to L and the last j to H. Let r in [1,i] and q in [i+1,s] be the ranks of 1 and n among these positions. Put K=z_r-r and M=N-z_q-(s-q), numbers of middle labels before 1 and after n. Under X, the only possible Y violations are between these two sets of middle labels: all low prefix and high suffix points already have the correct label order. For fixed r,q and positions, the exact number of admissible labelings is

    (i-1)!(j-1)! m! / binom(K+M,K).

This is integral (the middle relative orders are equally likely). Sum over the indicated i,j,z,r,q, then add (2n-3)(n-2)! for the isolated endpoint union. This counts gamma_c>4 exactly. To avoid exponential position subsets, sum instead over z_r,z_q; multiply each term by

    binom(z_r-1,r-1)
    binom(z_q-z_r-1,q-r-1)
    binom(N-z_q,s-q),

taking impossible binomial coefficients as zero. There are O(n^6) terms for fixed n (i,j,r,q,z_r,z_q), with O(n log n)-bit integers/rationals; each term can be evaluated as an integer using factorials. Differences between the two cumulative counts give the exact number with gamma_c=4. The known no-dominating-edge and universal counts yield smaller connected values; all non-infinite values correspond automatically to connected graphs.

## 3. Connected tail through five

A permutation inversion graph is disconnected exactly when there is a proper direct-sum cut (the first h positions carry [h]). To see this, every connected component lies entirely before and below or after and above each point of every other component, by the rectangle argument above. Hence components are in coordinatewise order and form consecutive blocks. Conversely a cut has no crossing inversion. In the interior a!=1,b!=n all possible cuts have h in [2,n-2]. A uniform cut of size h has probability 1/binom(n,h), so the probability of disconnectedness in this interior is O(1/n^2), by summing these reciprocal binomials. Subtracting these from the no-connected-triple interior probability S(n)/[n(n-1)] proves the first connected tail.

For the sharper bound at five, condition on X for fixed i,j. Its probability is 1/binom(s,i), s=i+j. The sorted s uniform times of the low and high labels retain their usual distribution; the distinguished x=time(1) has a uniform rank among the first i, and y=time(n) among the last j. Therefore the density of x is bounded by s/i, and the density of 1-y by s/j (the sum of all s order-statistic densities is the constant s). Middle times are independent uniforms. Let K and M be the numbers of middle labels before x and after y. Conditional on these counts the probability of Y is 1/binom(K+M,K). For i,j>=2 this is at most 1/(K+1)+1/(M+1): if both positive, each reciprocal separately bounds it; if either zero, the corresponding reciprocal equals 1.

For K~Bin(m,x), E[1/(K+1)|x]=(1-(1-x)^(m+1))/[(m+1)x] <=min(1,1/[(m+1)x]), with the continuous value at x=0. Its integral on [0,1] is h_m=(1+log(m+1))/(m+1). The density bounds give

    P(Y|X) <= (s/i+s/j) h_m.

When j=1, connectedness implies M>=1: if no middle label follows n, all low labels precede n and the last two positions are n,n-1, a proper direct-sum block. On M>=1, the Y probability is bounded by 1/(K+1) including K=0. Hence P(Y and connected|X)<= (s/i)h_m <=2h_m. The mirror handles i=1. The i=j=1 overlap can be counted twice for an upper bound.

For each s>=4, summing over i,j>=2 with i+j=s,

    sum (s/i+s/j)/binom(s,i) = O(1/s),

by s/i / binom(s,i) = 1/binom(s-1,i-1), its reflected identity, and the elementary reciprocal-binomial bound on interior indices (the endpoint indices contribute O(1/s), the remaining <=s terms each O(1/s^2)). Cases i=1 or j=1 contribute <=4h_m/s. Thus after averaging over endpoint values the connected no-four probability is bounded by

    O(1/[n(n-1)]) sum_{s=2}^{n-2} h_(n-s-2)/s
       = O(log^2 n/n^3).

Split the sum at n/2: below, h_m=O(log n/n) and harmonic summation applies; above, 1/s=O(1/n) and sum_{m<=n/2} h_m=O(log^2 n). This proves the second connected tail.

## 4. Sharp ordinary tails

Put P_k(n)=P(gamma>=k). The exact endpoint decomposition for k>=4 is

    P_k(n)= (2/n) P_(k-1)(n-1)
            - 1/[n(n-1)] P_(k-2)(n-2) + R_k(n),

where R_k is the probability of gamma>=k with neither isolated endpoint. This follows by removing the first minimum or last maximum (each an isolated vertex), inclusion-exclusion, and uniformity of the remaining permutations. By the first corner test, R_4<=S(n)/[n(n-1)]=O(log^2 n/n^2). Using the cited Agent28 result P_3(n)=C n^(-alpha)+O(log n/n), and P_2<=1, gives the stated P_4.

For R_5, its connected part is O(log^2 n/n^3) by section 3 since gamma_c>=gamma. In the disconnected interior, a cut at h=2 or h=n-2 has a block of size two with graph K2 (if it were two isolated vertices, there would be an isolated endpoint, contrary to the interior condition). Its domination number is one; hence the remaining n-2 block has gamma>=4. Each such event has probability <=P_4(n-2)/binom(n,2)=O(n^(-3-alpha)). All other cuts h=3,...,n-3 have union probability O(n^-3), using the two endpoint indices and <=n remaining reciprocal binomials of size O(n^-4). Therefore R_5=O(log^2 n/n^3).

Insert P_4 and P_3 in the exact endpoint decomposition for k=5. The first term contributes 4 C n^(-2-alpha), the subtraction contributes -C n^(-2-alpha), and all errors are O(log^2 n/n^3). Finally R_6<=R_5 and P_5=O(n^(-2-alpha)), giving P_6=O(log^2 n/n^3). Subtracting adjacent tails proves the probability-mass statements. This does not claim an all-fixed-k tail theorem.

## 5. Literal checks and scope

The [standalone checker](../sims/domination_corner_agent1.py) independently enumerates subsets and tests literal inversion adjacency/connectedness; it verifies both corner tests, the exact two finite counts, and the intermediate low-high separation count through n=8 (46,232 nontrivial permutations of orders 2–8). At n=8 the ordinary histogram for k=1,...,8 is 9643,21965,6921,1461,274,48,7,1; interior no connected triple count is 2338, interior no connected four count 1911, connected no connected triple count 471. These finite checks are not premises of the asymptotic proofs.

Known per-graph connected domination algorithms (e.g. DOI 10.1016/0020-0190(92)90183-V and the 1985 Waterloo report CS-85-02) and the minimum connected dominating path property are distinct from random-permutation enumeration. A brief targeted literature search found no matching sharp fourth/fifth ordinary-domination tail; priority still requires independent assessment. This work relies only on the stated pinned Agent28 asymptotic, elementary combinatorics and the above literal graph argument. It does not settle the independent scope/priority gate for Q9.1–9.3 and does not add a verified-original count.

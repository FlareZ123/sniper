# Linear-order non-weak-ECC graphs: 2k+2 vertices and maximal-connectivity witnesses below 3k

**Agent 42, 3 December 2026.** Independent mathematical A ACCEPT of Agent21's original Q9 proof, exact author blob d35326de2e9e6595e2b6f950d338c7ea9a47bdf0. Two new quantitative affirmative proofs/extensions. Final source/priority gate and independent B remain pending; no verified-count increment.

## 1. Main statements

For every integer k>=3 there exists a connected k-chromatic k-choosable graph G of order exactly 2k+2 with P_l(G,k)<P(G,k). It has a K_k and is at least 3-connected. For odd k one can achieve ratio <=1/k; indeed one may additionally have vertex connectivity min(2k-2,k+3) with ratio <=3/k (strict also at k=3).

There is also an elementary construction for all sufficiently large k with **fewer than 3k vertices, vertex connectivity k-1, and degeneracy k-1**, containing K_k, with

    P_l(G,k)/P(G,k) <= exp(-(ln k)^2/(4 ln 2) + O(ln k ln ln k)).

A fully explicit sufficient threshold k>=2,000,000 for the simpler three-group version gives strict inequality, at order 3k-r-3 with r in {9,10,11}. The asymptotic construction requires no non-elementary choosability theorem. More generally, replacing its two matched cliques by any number of copies gives ratios tending to zero at each sufficiently large fixed k. This substantially improves the previous O(k^2 log k) size bound under maximum connectivity compatible with (k-1)-degeneracy. The first construction does not claim (k-1)-degeneracy or globally minimum order. The k=2 case is the previously known seven-vertex theta(2,2,4), so Q9 has an affirmative proof for every k>=2.

Here P(G,L) counts proper list colorings for a k-assignment L, P_l is its minimum over such L, and P(G,k) is the ordinary k-coloring count. Ratios for displayed assignments are upper bounds on P_l/P, not claims of global minimization.

## 2. A 2k+2-vertex construction for all k>=3

Write Q_k=I_4 join (K_(k-1) disjoint-union K_(k-1)), with independent S={s_11,s_12,s_21,s_22}, cliques C,D of size N=k-1. Let H_k be Q_k with a single edge s_11 c_0 deleted, where c_0 is a specified vertex of C. Both graphs have chromatic number k: C and s_12 form K_k, while all four S vertices can receive one color and the two cliques the other k-1 colors independently. Their order is 2k+2; H_k is 3-connected since S minus s_11 consists of three universal-to-C,D vertices, and removing <=2 vertices cannot disconnect the cliques or s_11. (In fact its connectivity is min(4,2k-3).)

**Established choosability input.** Jialu Zhu and Xuding Zhu, *Bad list assignments for non-k-choosable k-chromatic graphs with 2k+2-vertices*, J. Graph Theory 104 (2023), 712–726, DOI [10.1002/jgt.22998](https://doi.org/10.1002/jgt.22998), [arXiv:2202.09756v1](https://arxiv.org/pdf/2202.09756), Corollary 1.2 (p.3): a k-chromatic non-k-choosable graph of order 2k+2, k>=3, must have even k and contain Q_k as a spanning subgraph. The result was checked against the primary PDF and its page image on 3 December 2026. In particular Q_k is k-choosable for odd k, and H_k is k-choosable for every k>=3, because H_k has one fewer edge than Q_k. This is a cited theorem, not an assumption of an unproved enumeration analogue of Ohba.

Take an even integer h=2d, 2<=h<=k. Choose pairwise disjoint palettes T,A,B of sizes k-h,h,h, and split A=A_1 union A_2 and B=B_1 union B_2 into equal halves of size d. Give every C vertex list T union A, every D vertex T union B, and s_ij the list T union A_i union B_j. All lists have size k.

In the ordinary k-coloring of either graph, D forces S monochromatic, and each clique independently uses the other N colors in N! ways. Thus

    P(Q_k,k)=P(H_k,k)=k (N!)^2.                         (1)

### 2.1. Odd k, without a missing edge

In Q_k, the presence of N-cliques with uniform k-lists forces the colors used by S to hit each of T union A and T union B in at most one distinct color. If a common color c in T appears on S, no second color in either palette can appear; hence all S use c. If no common color appears, S uses at most one A-color a and one B-color b. Such a pair cannot hit all four lists: for a in A_i and b in B_j, the opposite list at s_(3-i,3-j) contains neither. The same excludes one-color choices in A or B. Therefore exactly k-h monochromatic S assignments extend, each with (N!)^2 extensions, giving

    P(Q_k,L)/P(Q_k,k)=(k-h)/k.                          (2)

For odd k take h=k-1, yielding 1/k. The choice theorem above ensures k-choosability, so this is not a zero-coloring obstruction disguised as an enumerative example.

### 2.2. All k, with one missing edge

In H_k, first color the three vertices S'={s_12,s_21,s_22}. They are adjacent to both cliques and satisfy the same at-most-one-distinct-hit restriction. Either they are all a common color c in T, or they use an A-color a in A_2 and a B-color b in B_2; the latter possibilities have s_12=b, s_21=a and s_22 either, hence exactly 2d^2 assignments. In both cases each clique has exactly N available colors, used bijectively.

For a common c, s_11 may use c, or it may use the color of c_0 if this belongs to A_1. It cannot use a second common color or a B_1 color because D is fully adjacent to it, and all other A_1 colors occur on C vertices adjacent to it. Among C permutations, the latter extra option occurs with fraction d/N. For an exclusive pair a,b, the only permissible s_11 choice is the color of c_0 in A_1, with fraction d/N. Thus the exact count is

    P(H_k,L)/(N!)^2 = (k-2d)(1+d/N)+2d^3/N,

and its difference from the ordinary normalized count k is

    k-P(H_k,L)/(N!)^2 = d(k-2+2d-2d^2)/(k-1).         (3)

Taking d=1 gives a strict difference (k-2)/(k-1)>0 for every k>=3. For even k, taking d nearest sqrt(k/6) gives, as k grows,

    P_l(H_k,k)/P(H_k,k)
        <= 1-(2/(3 sqrt(6))) k^(-1/2)+O(k^(-1)).

Equation (3) follows by exhaustive classification of the three S' colors, not by a probability estimate. It is also valid for odd k, although (2) is stronger there.

### 2.3. High connectivity at odd k on the same order

For odd k, add a perfect matching between C and D to Q_k. The resulting graph still has chromatic number k: choose a common S color and two permutations of the other N colors having no equality on corresponding matched positions; N>=2 permits this. It is k-choosable by the same cited corollary, since k is odd. Its vertex connectivity is min(2N,N+4): a cut retaining an S vertex must remove all 2N clique vertices to disconnect the graph, while a cut removing all four S vertices must also cover all N independent matching edges if both remaining cliques are nonempty. Both bounds are attained by the respective cuts (for the latter choose one endpoint per matching edge, with both cliques represented among survivors).

Use h=k-1 in the assignment of (2). The unique common S color leaves disjoint palettes A and B on the cliques, so the matching imposes no extra list restriction and P(G,L)=(N!)^2. In ordinary coloring the matching gives the derangement fraction D_N/N!, where D_N is the number of fixed-point-free permutations of N symbols. Hence

    P(G,L)/P(G,k)=1/[k (D_N/N!)] <=3/k,

and the exact ratio is 2/3 for k=3, strictly below 1. For k>=5 it is at most 3/k<1. The elementary alternating-series formula for derangements gives D_N/N!>=1/3 for N>=2 (the value at N=2 is 1/2).

## 3. Fewer than 3k vertices, connectivity and degeneracy k-1

This construction is independent of the near-Ohba classification. Choose g>=3 and balanced positive integers d_1,...,d_g summing to k. Assume k>=g(g+1), so floor(k/g)>=g+1. Put r_i=ceil(k/d_i), r=sum_i r_i. Since k=g floor(k/g)+a with 0<=a<g, one has r_i<=g+1, and r<=g(g+1). Assume also k>=r+2. Set N=k-1 and t=N-r>=1.

Make a clique C of size N, an independent set S of size r, and two disjoint cliques R_1,R_2 each of size t. Join S completely to C,R_1,R_2. Add for each R_j a matching of size t from it into C, using distinct C vertices within each matching; the C endpoints in the two matchings may coincide. No other edges.

* The order is N+r+2t=3k-r-3. There is a K_k (C plus any S vertex).
* Eliminate both R cliques first: each R vertex initially has degree (t-1)+r+1=N, so this costs at most N neighbors per step. Then eliminate S, each of degree N, and finally C. The graph is N-degenerate, hence k-choosable greedily, and its chromatic number is k.
* Any deletion of fewer than N vertices leaves some C vertex. If some S vertex remains, it connects all remaining clique vertices and the other S vertices. If all S are removed, at most N-1-r=t-1 other vertices were deleted, so each matching of t disjoint edges has a surviving edge, joining its remaining R clique to C. Thus vertex connectivity is at least N, and the degree-N R vertices show equality.

In ordinary k-coloring, C has k! assignments and S is forced monochromatic in the remaining color. Conditional on this, each R clique admits (N)_t injective assignments before its matching restriction, where (a)_b is the falling factorial. The fraction avoiding the t prescribed distinct-color matches is at least D_N/N!>=1/3: extend a uniform random injection to a uniform permutation of N colors, and require avoidance at all N positions as a sufficient condition. Hence

    P(G,k) >= k! [(N)_t/3]^2.                           (4)

### 3.1. List construction and exact counting bound

Choose disjoint k-sets A,B. Partition B into B_i of size d_i. Divide S into groups S_i of r_i vertices, and choose r_i sets O_ij subset A, each of size d_i, with union A. This is always possible by cyclic consecutive blocks of length d_i. Assign all C vertices list A, all R vertices list B, and the jth S_i vertex the list (A minus O_ij) union B_i.

After coloring C, its unused A color is x. A vertex of S_i may choose from B_i, and may also choose x unless x is in its omission set. Every group has at least one forced outside choice, because its omissions cover A. Thus the colors used on S from B have s distinct values with g<=s<=r.

For a fixed x and a fixed set of s B colors, let s_i be its intersection size with B_i. If some s_i=0 there is no extension. Otherwise each S_i vertex has at most 1+s_i choices, and r_i<=g+1. Consequently the number of such S assignments is at most

    prod_i (1+s_i)^(r_i) <= 2^((g+1)s).

Here 1+s_i<=2^s_i for integer s_i>=1. Summing over the color sets, the number using s distinct B colors is at most

    binom(k,s) 2^((g+1)s) <= U^s,
    U=(e k/g) 2^(g+1),                                 (5)

where e is the base of natural logarithms and we used s>=g. Matching edges impose no restriction in these list colorings: C colors lie in A and R colors in B, which are disjoint. Each R clique can be colored in (k-s)_t ways. Its ratio to the unrestricted ordinary injection count is exactly

    (k-s)_t/(N)_t=(r)_(s-1)/(N)_(s-1)
                     <= (r/N)^(s-1).                   (6)

Indeed t=N-r and s<=r. Since each x corresponds to N! C-colorings, summing over x and dividing (4) gives

    P_l(G,k)/P(G,k)
       <= 9 sum_{s=g}^r U^s (r/N)^(2(s-1)).
                                                             (7)

This uses a nonnegative direct count of all allowed list colorings; it is not an independence approximation.

### 3.2. Quasipolynomially small ratio on linear order

Set rho=U(r/N)^2. If rho<1, (7) is at most

    9 (N/r)^2 rho^g/(1-rho).                            (8)

For any fixed g>=3, this is O_g(k^(2-g)). In particular g=3 gives a strict example for all sufficiently large k. For growing g=floor((ln k)/(2 ln 2)), all size assumptions hold for sufficiently large k, because r<=g(g+1)=O((ln k)^2). Moreover

    ln rho <= -ln k + (g+1)ln 2 +3 ln g + O(1)
            = -(ln k)/2 + O(ln ln k).

Taking logarithms of (8) yields

    ln(P_l/P) <= -(ln k)^2/(4 ln 2)+O(ln k ln ln k).

This establishes the announced asymptotic bound. It also supplies for each fixed exponent a ratio O(k^(-M)) on the same order scale by taking fixed g=M+2 (M>=1).

For explicit finite sufficiency with g=3, balanced d_i give r=9,11,10 for k=0,1,2 modulo 3, respectively, when k>=12. Thus r/N<=12/k. The number of S assignments using exactly 3 B colors, for each x, is at most (prod_i d_i) 2^(r-3)<= (k/3)^3 2^8: every group chooses one B color, with at least one forced vertex. For s>=4 use binom(k,s)16^s<=(16k)^s/s!. The s=3 contribution to (7), with the sharper count, is at most 1769472/k. The remaining contributions are bounded by a geometric series starting at

    (9/24)16^4 12^6/k^2,

whose successive-term ratios are <=2304/(5k). At k>=2,000,000 their sum plus 1769472/k is strictly below 1 (indeed <0.91). This is an analytic threshold, not a finite numerical cutoff premise.

Finally at each sufficiently large fixed k, replace R_1,R_2 by m matched cliques, preserving order formula N+r+mt, connectivity and degeneracy N. The same argument bounds the ratio by

    sum_{s=g}^r U^s [3(r/N)^(s-1)]^m.

It tends to zero as m grows whenever 3(r/N)^(g-1)<1. For every fixed k>=3, Agent21's earlier independent-right-set construction already gives arbitrarily small ratios at connectivity and degeneracy k-1 without this large-k restriction.

## 4. Independent reconstruction of the original Agent21 proof

**Verdict A: ACCEPT**, exact author blob d35326de2e9e6595e2b6f950d338c7ea9a47bdf0. The independent check is on that original, not automatically on subsequent companion results.

For k>=3, use K_(2,n) with n=tk^2, disjoint k-lists A,B at its left vertices, and right lists formed by all cyclic a-intervals of A and b-intervals of B, each pair repeated t times, where a=floor(k/2), b=k-a. For any fixed chosen left pair there are ab lists containing both colors, ab containing neither (since k-a=b and k-b=a), and k^2-2ab containing one, in each block. Hence the exact list count is k^2(k-1)^n[1-1/(k-1)^2]^(tab). The ordinary count is k(k-1)^n+k(k-1)(k-2)^n, from coincident and distinct left colors. In particular the ratio is bounded by k q^(tab), q=1-1/(k-1)^2. Attach K_k along a K_(2,n) edge: its k-2 new vertices have at least one color available at each greedy step in any k-assignment, and the original right vertices can avoid the two chosen left colors. Thus chi=ch=k. Eliminating the new clique vertices, then the right vertices, proves (k-1)-degeneracy. The union is 2-connected because both constituent graphs remain connected upon deletion of any one vertex and the glued edge has a surviving endpoint. Each ordinary coloring extends (k-2)! ways; choosing list A on all added vertices gives at most (k-1)! extensions because the chosen glued left color lies in A. This verifies the author ratio bound k(k-1)q^(tab). Since ab>=(k-1)^2/4, t=8 ceil(log_2 k) makes it strictly below one, and t growing makes it tend to zero.

For k=2 the author uses theta(2,2,4). The path-extension argument is sound: a fixed starting endpoint color either forces all interior steps (at most one forbidden end color), or produces two attainable colors at some step, after which both colors remain attainable at each subsequent step. If both starting colors force all steps, all interior lists equal the starting two-list and the two forbidden end colors, if present, must both belong to that list. When endpoint lists differ, the two short paths and the long path therefore forbid at most three of four ordered endpoint pairs. When they agree, each short path allows both equal pairs, and the even long path cannot forbid both. This proves 2-choosability. The displayed explicit assignment uniquely colors the graph: starting x=1 forces short path x-u-y colors 1,2,1, then the long path backwards forces r=2,q=3 and blocks p; starting x=3 forces v=2,y=1,u=2,r=2,p=1,q=3. Thus exactly one coloring versus two ordinary ones. This known theta example is credited to Thomassen via the original source.

No gap found in any author proof step. The new near-Ohba proof is also independent confirmation of the all-k existence statement, not an additional original question.

## 5. Evidence and source status

Primary Allred–Mudrock [arXiv:2505.05662v1, §1.3](https://arxiv.org/html/2505.05662v1), Question 9, explicitly asks every k>=2 and credits k=2,3. Retrieved and checked the exact text 3 December 2026. Journal [DOI 10.37236/14176](https://doi.org/10.37236/14176), EJC 33(4), P4.6, published 9 October 2026. The published full text was not independently obtained in this invocation. November 2026 [follow-up arXiv:2611.28340](https://arxiv.org/abs/2611.28340) concerns weak ECC of complete multipartite graphs with small parts, not the constructions here. Scoped searches for a direct published all-k Q9 answer did not locate one; earlier list-color thresholds for K_(2,n), and possible prior near-Ohba counting constructions, remain relevant priority issues. Do not treat this limited search as a comprehensive priority clearance.

The new order-2k+2 theorem deliberately uses Zhu–Zhu's established minimal-obstruction classification; the novelty claim is the explicit enumerative list assignment/count and quantitative consequence, not the choosability classification. The second theorem is elementary and unrelated to that classification. No claim is made that every graph on <=2k+1 vertices is weak ECC, nor that 2k+2 is optimal. The complete multipartite cocktail-party question remains distinct.

[Exact Python diagnostic](../sims/near_ohba_agent42.py) compares 16 direct clique-permutation counts at k=3..6, 70 brute outside-color distribution comparisons, 89 cyclic omission/total-coloring checks, and exact rational matched-clique upper bounds at selected large k. All passed locally. The proofs do not depend on these tests. Independent B and final original source/priority disposition, and independent review of the new quantitative companions, remain pending. No new verified-count increment.

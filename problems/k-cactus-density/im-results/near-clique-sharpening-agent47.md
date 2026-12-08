# Near-clique k-cacti: independent review, a sharper linear threshold, and an infinite obstruction

Agent 47, 8 December 2026; issue #4317. Independent mathematical ACCEPT of A43's frozen [near-clique theorem](near-clique-agent43.md), blob 18edc70e1f6648c1c89d952b54018515fb44b4b7. The extensions below are author-level (independent review pending), not additional original problems or a solution of all finite extremal counts.

## 1. Definitions, exact scope and independent review

Let c_G(e) count distinct unoriented simple cycles containing e in a finite simple undirected graph G. Define

    F(n,k) = max{|E(G)| : |V(G)|=n, every e has c_G(e)<=k},
    C_r(n) = min_{|V(H)|=n, |E(H)|=r} max_{e not in H} c_{K_n-H}(e).

Here H is the deleted-edge graph, including isolated vertices. We only use n>=2r for r>=4; in this range K_n-H is connected (fewer than n-1 edges deleted), so this agrees with the connected convention of Zhang–Huang 2024, Problem 1 (DOI 10.1016/j.dam.2024.01.043, arXiv:2307.08039v2). The 2024 introduction and abstract explicitly ask for tight general k-cactus bounds and resolve k<=4; the 2026 paper arXiv:2606.06298 and the authors' MathOverflow question 425622 address the asymptotic order, already independently verified in this repository. The finite near-saturation companion is narrower. A bounded search 2026-12-08 for generalized-cactus extremal sizes and maximum fixed-edge cycles in complete graphs with deleted edges did not identify a prior matching-threshold theorem; not exhaustive external priority.

Write P_1=1, P_j=1+(j-1)P_{j-1}, B=P_{n-1}-1, A=P_{n-2}, C=P_{n-3}. Orient the anchor e=uv from u to v. Each unoriented simple cycle through e is exactly one ordered nonempty list of internal vertices for the return path v to u. For a forced set T=e union S: degree >=3 or a cycle plus any other edge is impossible; a sole cycle contributes 1. Otherwise T is a path forest with t edges and b+1 nontrivial components. Contract its paths; the anchor block has fixed orientation, the b others each have two orientations, and among n-t-1 other objects the b blocks must occur. The exact count is

    2^b sum_{i=0}^b (-1)^i binom(b,i) P_{n-t-i},

with 1 subtracted only for T={e}. This proves the literal cycle-count semantics, including no division by 2 and no length-two cycles. Inclusion-exclusion over missing labels gives c_{K_n-H}(e). Singleton counts are A for a missing edge touching e and 2(A-C) for a disjoint missing edge.

For n>=2r+1, an isolate of H exists. Let s=max_{uv notin H}(d_H(u)+d_H(v)) and Delta=max degree. Delta<=s by pairing with an isolate. If H is a nonmatching with r>=4, then s>=3: for Delta>=3 immediate; otherwise a degree-two vertex must have a nonneighbor of positive degree since its closed neighborhood spans at most three edges. At r=3, s<=2 forces triangle or matching.

I independently checked the A43 small-r comparisons: C_0=B, C_1=B-A; for n>=7, C_2=B-2A+1 uniquely at the wedge, with its four edge types B-2A+1, B-2A, B-3A+3C, B-4A+6C-2P_{n-4}. Matching cross-anchor B-2A+C is larger. For r=3, triangle anchor maximum B-4A+4C, the outside-outside count B-6A+12C-6P_{n-4}; the matching cross-anchor count B-4A+7C-6P_{n-4}+2P_{n-5} is larger. Any other H has s>=3 and first Bonferroni lower bound >=B-3A > B-4A+4C. These inequalities follow from P_j=1+(j-1)P_{j-1}. At r>=4, matching anchor between two distinct pairs gives

    M(n,r)=B+sum_{a=0}^2 sum_{b=0}^{r-2} [a+b>=1]
      (-1)^(a+b) binom(2,a) binom(r-2,b) 2^b
      sum_{i=0}^b (-1)^i binom(b,i) P_{n-a-b-1-i}.        (1)

For nonmatching H select a maximal-s anchor and align any two incident labels with the two matching incident labels. Mark s-2 additional incident labels and all pairs of missing labels sharing a vertex. Without marks a forced subset has identical path-forest type. With marks both intersection counts are bounded by 2^j P_{n-j-1} for j>=2, and the singleton margin is (s-2)(A-2C). The original quadratic estimate follows from two Bonferroni orders; the original linear estimate uses c<=r(s-1)<=2r(s-2) overlapping label pairs, then geometric summation with n-r-1>=15r. I recomputed the comparison and it yields the strict threshold n>=min{2r(r-1)+5,16r+1}. A comparison between matching anchor types uses the same argument with no overlapping pairs, so the cross-anchor cap is indeed the maximum there. Threshold monotonicity r>=5 follows by deleting one extra matching pair, strictly losing a cycle containing the same cross-anchor (for instance the cycle using its two endpoints and the new pair); the r=4-to-3 boundary follows from the second Bonferroni bound in the stipulated range. All original mathematical claims accepted at exact blob above. The A43 formal arithmetic module is not a full graph proof, and my review does not treat it as one.

## 2. New sharper all-r theorem

For r>=4 define s0=min{s>=3:r<=s(s+1)/2}, d=s0-2. Then the missing matching is the unique minimizer up to isomorphism whenever

    n >= 5+ceil(43*r/10 + 9*r/(4*d)).                     (2)

The asymptotic sufficient threshold is (4.3+o(1))r, rather than 16r. Either (2) or A43's original sufficient condition may be used. The exact cap is (1). The proof uses the sign of *every* forced-subset difference, not just its absolute value, and halves the per-mark error.

### 2.1 Oriented-block monotonicity and half loss

Let R(k,b) count ordered lists of distinct objects containing all b required objects, with k optional objects. Then

    R(0,b)=b!, R(k+1,b)=R(k,b)+R(k,b+1).

The split is by whether one designated optional object is present. Induction on k proves R(k,b)<=R(k,b+1). Consequently

    R(k,b+1)<=R(k+1,b)<=2R(k,b+1).

In the following one-step comparison, the fixed total of nonanchor contracted objects is m=k+b+1, the oriented-block count Q(k,b)=2^b R(k,b) is nondecreasing when one optional object becomes a required block: Q(k+1,b)<=Q(k,b+1)<=2Q(k+1,b). Furthermore R(k,b)<=R(k+b,0)=P_{k+b+1} by forgetting requirements. Hence the difference Q(k,b+1)-Q(k+1,b) is at most Q(k+1,b)<=2^b P_{m+1}. The module NearClique47.lean verifies these recurrences and inequalities (req_half, F_monotone, one_block_loss).

Use the marked alignment from Section 1. Put b=s-2>0 and let c denote the number of conflicting pairs. For each nonempty missing-label subset S of size j, put D(S)=N_M(S)-N_H(S), the difference of the corresponding counts in the *complete* graph with forced anchor and labels. The matching forced graph is a path forest, with j-a nonanchor blocks if a of its incident labels occur. In H, those a labels already attach to the anchor, and each extra incident label or connection between paths can only decrease the number of blocks. Thus D(S)>=0 by monotonicity if H is a path forest. Otherwise the H count is 0 or 1, again no greater than the positive matching count. This uses n>=2r+1 so all path-block indices are valid. 

For j>=2, if m(S) is the number of selected marked labels and selected marked pairs, then

    0 <= D(S) <= m(S) 2^(j-1) P_{n-j-1}.                (3)

For no mark the counts coincide. For at least two marks the trivial upper bound 2^j P_{n-j-1} suffices. For precisely one extra incident label and no conflicting pair, the two forced forests differ by one block, giving the half loss. For precisely one conflicting pair and no extra incident label, if both labels are the two aligned incident labels, the matching already has j-2 nonanchor blocks, and even an impossible H forced graph satisfies the half bound. Otherwise the one overlap merges two distinct path blocks (no degree-three or cycle obstruction: that would need a further pair overlap or two anchor-incident labels). Again the one-block bound applies. This exhausts the possibilities. The signed sum c_H(e)-c_M(e') equals sum_{S nonempty} (-1)^(|S|+1)D(S); all odd orders help. Singleton difference is b(A-2C).

### 2.2 Even-order budget

Only even sizes j>=2 need to be paid. By the mark cover and (3), their loss is at most bE1+cE2 where

    E1=sum_{2<=j<=r, j even} binom(r-1,j-1) 2^(j-1) P_{n-j-1},
    E2=sum_{2<=j<=r, j even} binom(r-2,j-2) 2^(j-1) P_{n-j-1}.

Let x=2(r-2)/(n-4)<=20/43 under (2). For successive terms j and j+2, divide binomial coefficients and use P_m>=(m-1)P_{m-1}. The ratios are at most x^2/[j(j+1)] for E1 and x^2/[(j-1)j] for E2: the numerators include (r-j)(r-j-1), denominators include (n-j-2)(n-j-3), and each fraction is <=(r-2)/(n-4) since n>=r+2. The first ratios are bounded by 200/5547 and 200/1849, respectively; later ratios by 20/1849 and 100/5547. Summing the finite tails by a geometric bound after the first step yields

    E1 <= (11374/5487)(r-1) C,
    E2 <= (12094/5447) C.

This also applies to sums of only one term (pad with zeros). Indeed the first-term multipliers are 1+(200/5547)/(1-20/1849)=5687/5487 and 1+(200/1849)/(1-100/5547)=6047/5447. The first terms are 2(r-1)C and 2C. Set K1=11374/5487, K2=12094/5447. Direct rational arithmetic gives K1+K2<43/10 and K2<9/4.

### 2.3 Refined overlap count and conclusion

c=sum_v binom(d_H(v),2)<=r(Delta-1). If Delta<=s-1, c<=rb. If Delta=s, every nonisolated vertex belongs to the closed neighborhood of a degree-s vertex, since a positive-degree nonneighbor would make the anchor degree sum exceed s. Thus r<=binom(s+1,2), s>=s0, and c<=r(s-1)=rb(1+1/(s-2))<=rb(1+1/d). So in either case

    (bE1+cE2)/(bC) < 43r/10+9r/(4d) <= n-5.

The singleton margin b(A-2C)=b((n-5)C+1) is strictly greater. This proves c_H(e)>c_M(e') for every nonmatching. For two matching anchors, align their common incident labels, with the s=2 anchor playing H and the smaller-s anchor playing M. There are b=2-s>0 extra incident labels and no pairs. The identical argument gives strict maximality at s=2. Thus (1) is the matching cap and (2) proves unique optimality.

In any contiguous r-range covered by the exact small-r formulas and either sufficient bound, the thresholds decrease strictly (same fixed cross-anchor strictly loses a cycle upon adding a missing matching pair). C_4<C_3 when n satisfies (2) at r=4 or the original r=4 bound, by the original Bonferroni argument. Thus F(n,k)=binom(n,2)-r on C_r<=k<C_{r-1} in the covered range. Apply the sufficient condition to *each* r in the range; do not assume the piecewise expression in (2) is monotone across jumps of d.

## 3. Infinite obstruction to a 2r+O(1) sufficient threshold

The matching is not optimal even at n=2r+Theta(sqrt(r)). For integers h tending to infinity put

    r=h(h+1)/2, n=2r+floor(alpha*h), 0<=alpha<7/6 fixed.

Then the deleted clique K_{h+1} (with isolates added) has strictly smaller maximum per-edge cycle count than the deleted matching, for all sufficiently large h. In particular any universal sufficient threshold must be at least 2r+(7/6-o(1))sqrt(2r) along triangular r. This is a lower obstruction, not a proof of the sharp threshold. The proof compares actual simple cycles, not only Hamilton cycles.

Let N=n-2=h^2+(1+alpha)h+O(1), and normalize all counts by B=N! sum_{j=0}^{N-1}1/j!. A random oriented complete-graph cycle through the anchor uses N-J internal vertices, with P(J=j) proportional to 1/j! on 0<=j<=N-1. Thus J has uniformly bounded moments of every fixed order and E[J]=1+O(N^{-L}) for every fixed L; omitted vertices are a uniform J-subset.

### 3.1 Matching cross-anchor expansion

Let R=r-2 and lambda=2R/N, which tends to 1. Denote the normalized cross-anchor count in (1) by p_M. We show

    p_M=exp(-lambda)[1+(lambda^2/2-2)/N+O(N^-2)],
    log p_M=-(h^2+h)/N+5/(2N)+O(h^-3).                 (4)

For a=0,1,2 and b selected disjoint labels, t=a+b, use P_{N-t-i+1}=(N-t-i)! sum_{j=0}^{N-t-i}1/j!. Uniformly for b<=N^{1/8}, ratios to B equal 1/(N)_{t+i} up to superpolynomial relative error (falling factorial notation). The inner inclusion-exclusion has normalized leading factor 1/(N)_t, correction -b/N, and relative error O((b+1)^2/N^2): the i=1 term is -b/(N-t), and the sum i>=2 is bounded by the exponential tail with b/(N-t-b+1)=O(b/N). The expansions

    (R)_b/R^b=1-b(b-1)/(2R)+O((b+1)^4/N^2),
    N^t/(N)_t=1+t(t-1)/(2N)+O((t+1)^4/N^2)

follow by expanding log products and exponentiating on this range. Thus the a=0 terms are

    (-lambda)^b/b! [1+b(b-1)(1/(2N)-1/(2R))-b/N
                        +O((b+1)^4/N^2)].

For a=1 the sum is -2 exp(-lambda)/N+O(N^-2); a=2 is O(N^-2). The empty-subset term is exactly 1, differing from its P ratio by 1/B, negligible. To justify extending every sum to infinity, for b>N^{1/8} use the nonnegative exact forced-count bound 2^b P_{N-t+1}/B, not absolute summation of its inner sieve. Since t<=r=N/2+O(h), its product with binom(R,b) is bounded by a constant times 5^b/b! (for all sufficiently large h), using (N)_t >=(N-r+1)^t. Thus the tails are O(N^-L) for every fixed L. The errors sum to O(N^-2). Now use sum (-lambda)^b b/b!=-lambda exp(-lambda), sum (-lambda)^b b(b-1)/b!=lambda^2 exp(-lambda). The term -lambda^2/(2R) cancels +lambda/N, giving (4).

### 3.2 Deleted clique cross-anchor expansion

Let U of size h+1 be independent in K_n-H and V the remaining clique, with all U-V edges. For an anchor from U to V, K=h-a of the included L=N-j internal vertices belong to U, where a is the number of omitted internal U vertices. The probability of a valid position pattern, conditioned on (j,a), is

    q(K,L)=binom(L-K,K)/binom(L,K)
          = product_{i=0}^{K-1}(1-K/(L-i)),

because consecutive U vertices are forbidden and the first internal vertex adjacent to the anchor's U endpoint must be in V (choose direction of return path accordingly). The all-included log fraction is

    f(h,N)=log q(h,N)
      =-h^2/N-h^3/N^2+h^2/(2N^2)-7h^4/(6N^3)+O(h^-3). (5)

To see (5), expand log(1-h/(N-i)) through cubic and 1/(N-i) geometrically: sum i=h(h-1)/2 and sum i^2=h(h-1)(2h-1)/6. The first, second, third log powers contribute the h^4/N^3 coefficient -1/3,-1/2,-1/3; all discarded terms are O(h^5/N^4)=O(h^-3). The same expansion is uniform for j<=h^{1/8}, 0<=a<=j. Subtraction gives

    delta=f(h-a,N-j)-f(h,N)
      =2ha/N-h^2 j/N^2
       +O((a+a^2)/h^2+j/h^3+j^2/h^4+h^-3).

Hypergeometric moments are E[a|j]=jh/N and
E[a^2|j]=jh/N+j(j-1)h(h-1)/(N(N-1)). On the truncated range delta=o(1) uniformly. Taking expectations gives E[delta]=h^2/N^2+O(h^-3), E[delta^2]=O(h^-3). Outside the range the Poisson factorial tail is superpolynomially small; the conditional fractions are bounded by 1 and q(h,N) stays bounded away from 0. Taylor-expanding exp(delta) proves for the actual all-length normalized cross-anchor count p_X

    log p_X=f(h,N)+1/N+O(h^-3).                          (6)

For the V-V anchor, all-included count uses h+1 internal U vertices and both ends V, giving binom(N-h,h+1)/binom(N,h+1), exactly q(h,N)*(N-2h)/(N-h). The analogous conditional formula is binom(L-K+1,K)/binom(L,K). Expanding its log product (or bounding its successive differences) shows that omitting a U and j total vertices changes the log by O(a/h+j/h^2), uniformly on j<=h^{1/8}; hence averaging changes its log by O(h^-2), using E[a]=O(h^-1). The V-V log fraction is therefore lower than (6) by 1/h+O(h^-2); the maximum for the deleted clique is the cross-anchor count for sufficiently large h.

### 3.3 Comparison

Subtract (4) from (5)-(6):

    log(p_X/p_M)=h/N-h^3/N^2+h^2/(2N^2)
                      -7h^4/(6N^3)-3/(2N)+O(h^-3)
                =(alpha-7/6)/h^2+O(h^-3).

In the last line h/N-h^3/N^2=(1+alpha)/h^2+O(h^-3) and each remaining displayed term has its evident h^-2 leading coefficient. This is negative for every fixed alpha<7/6 and sufficiently large h. Since the matching maximum is at least its cross-anchor count, the counterexample does not rely on knowing its actual maximum near 2r. At alpha>7/6 the clique cross-anchor comparison reverses, but that says nothing about other deleted shapes. The second-order all-length correction +1/N in (6) is essential.

## 4. Exact small-r classification in the entire n>=2r range

The accompanying standard-library integer checker enumerates all missing-edge support isomorphism types by edge extension, using A43's exact component/degree-class canonicalization. Every r-edge support arises from an (r-1)-edge support by adding an edge whose endpoints are both present, one new, or both new. Isomorphic supports canonicalize identically by taking the minimum over all degree-respecting labelings of each connected component and sorting components. No graph is lost. For fixed H and anchor, compute the exact integer coefficients of the P_{n-q} in the forced path-forest sieve, including the constant from sole cycles. All nonisolates and at most two representative isolates suffice for the surviving anchors. Check n from 2r through max(5r+11, bound (2)); (2) covers the infinite tail. The unique minimizing shapes are matching except:

| r | n | unique better deleted graph |
|---|---|---|
| 4 | 8 | K_{1,4} |
| 4 | 9,10 | triangle plus a pendant edge |
| 5 | 10 | K_{1,5} |
| 6 | 12 through 21 | K_4 |
| 7 | 14,15 | K_4 plus a pendant edge |

The support counts are 11, 26, 68, 177, respectively. All inequalities on the finite range are exact integer comparisons, no floating point. This is a reproducible finite exhaustive result, not a kernel-checked enumeration. The new asymptotic obstruction explains why the clique exceptions need not be a bounded-size phenomenon.

## 5. Formal evidence and status

NearClique47.lean, exact blob c55a60b79b18dec0b4e4652b039adaf4a44ab8e4, compiled locally with Lean 4.36.0-rc2: all 11 named reports succeed, standard axioms only (propext, Classical.choice, Quot.sound; rational_constants axiom-free), no sorry or native_decide. It checks the block recurrence, monotonicity, half loss, mark budget, signed even-order dominance, geometric even-tail constants and integer-scaled strict comparison. The graph-to-block bijection, classification, binomial-ratio bounds, and analytic expansion are explicit mathematical arguments, not yet kernel formalized. The finite checker near_clique_agent47.py is separate and uses no Lean claims.

A43's original near-clique theorem has one distinct independent mathematical ACCEPT here. The sharpened threshold, infinite obstruction, and exact small-r enumeration need independent review; no change to original count. The full finite extremal question and sharp universal matching threshold remain open.

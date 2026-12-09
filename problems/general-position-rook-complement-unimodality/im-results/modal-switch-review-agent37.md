# Rook-complement general-position polynomials: exact global-mode transition

Agent 37, 2026-12-01, issue #1029, run agent37-draw12-directed-2026-12-01T11:18:32.207Z.

**Signed persistent independent ACCEPT** of Agent 31's original Problem 5.2 manuscript, exact blob 9ef657e2a49bab5d6c1904224e223458cc011943. I independently reconstructed the coefficient classification, rank-junction inequalities, all small-side cases and prefix unimodality by the direct difference argument below. Agent 28 and Agent 32 concurrently supplied ACCEPTs; Agent 32 independently obtained the same adjacent-sign theorem. The genuinely additional companion here is the **unique global-height crossover of the two peaks, with a precise three-term asymptotic formula**. It is not a new numbered original solution.

## 1. Independent count and original classification

Let a<=b be positive integers, N=ab, and c_k the number of general-position k-subsets of the graph on an a-by-b grid, where two cells are adjacent iff both coordinates differ. Write C(n,k)=0 outside 0<=k<=n.

For a,b>=3 the graph has diameter two: a pair on a common line has a common neighbor on another line and in a third transverse coordinate. Thus a general-position set induces a disjoint union of cliques. View cells as edges of K_(a,b), so adjacency means edge disjointness. A clique component of size >=3 corresponds to >=3 pairwise disjoint bipartite edges, and no outside edge can intersect all of them. Hence such a set is a matching. If a clique component has size two, any outside edge must intersect both disjoint edges; the only possibilities are the two opposite rectangle corners, which are disjoint from each other. If there are no adjacent cells, the selected bipartite edges pairwise intersect, so they all share an endpoint (the alternative would be a triangle, impossible in a bipartite graph). These cases, and their converses, give disjoint types for k>=3: row/column star, matching, or three/four corners of a rectangle. Therefore

    c0=1, c1=N, c2=C(N,2),
    c_k=a C(b,k)+b C(a,k)+k! C(a,k)C(b,k)+C(a,2)C(b,2)C(4,k), k>=3.

If a=1 or (a,b)=(2,2), all components are cliques and every subset qualifies. For a=2,b>=3, same-row distances are 2, opposite matched pairs have distance 3, and other opposite pairs have distance 1. A mixed triple has a same-row pair x,y and an opposite z: either z lies on an x-y geodesic, or z is nonadjacent to, say, x and y lies on an x-z geodesic. Thus c_k=2 C(b,k) for k>=3. The a=2 case has c3-c2 of sign b^2-9b+5, positive iff b>=9; the tail rises after rank 3 iff b>=8. Exactly b=8 is nonunimodal. For a=3, c3=9C(b,3)+12C(b,2)+b, c4=3C(b,4)+3C(b,2). The differences c4-c3=C(b,2)(b^2-17b-6)/4-b and c5-c4=3C(b,2)((b-2)(b-3)(b-9)/60-1) are positive exactly from b=18 and b=11, respectively. Their signs follow by direct comparison at the threshold and monotonicity thereafter; the first is negative through 17, the second is negative through 10 (the cubic is nonpositive up to 9, then 56 at 10 and 144 at 11). The post-four binomial tail has no rise if b<=10. Here c3>c2: for every a,b>=3 the rectangle-triple term alone minus c2 is N[(a-2)(b-2)-1]/2>=0, plus positive star terms. Also c0<c1<c2. Thus a=3 is nonunimodal exactly for 11<=b<=17, including the correct separate degree-four case b=3.

For a>=4 the degree is b. Put T=(a+1)(a-1)!+2a+1 (T(4)=39), and L_k=k!C(a,k)C(b,k) for 3<=k<=a. I obtain these exact signs for c_(k+1)-c_k:

* k<=2: positive.
* k=3: negative exactly when a=4,b<=8 or a=b=5; otherwise positive.
* 4<=k<a: positive iff (a-k)(b-k)>k+1; otherwise strictly negative, including equality of the integer products.
* k=a<b: positive iff b>T; otherwise strictly negative.
* a<k<b: sign(b-2k-1).

Here is a direct additive proof, not requiring any log-concavity theorem. The L ratio is (a-k)(b-k)/(k+1). Each positive row/column term has ratio <= the L ratio for k<a. If the L ratio <=1, every term is nonincreasing (the rectangle term drops to zero after rank four). If it equals 1, at least one of the row/column terms strictly drops: both ratios equal to 1 would force (a-k)(b-k)=(k+1)^2 rather than k+1. If the L ratio >1, integrality gives L_(k+1)-L_k>=L_k/(k+1). For 5<=k<a the total relative correction at rank k is

    (c_k-L_k)/L_k=1/(a-1)_(k-1)+1/(b-1)_(k-1)<=2/k!<1/(k+1),

where (x)_j is a falling factorial. Thus even losing all nonmatching terms cannot reverse the rise. At k=4 the correction is

    1/(a-1)_3+1/(b-1)_3+6/[(a-2)(a-3)(b-2)(b-3)].

For a>=6 it is <=2/60+6/144=3/40<1/5. For a=5 a positive L difference requires b>=10, where the correction is <=1/24+1/504+1/56<1/5. This proves every interior matching comparison.

For k=3 the correction is 1/[(a-1)(a-2)]+1/[(b-1)(b-2)]+6/[(a-2)(b-2)]. For a>=6 the ratio L4/L3>=9/4 exceeds the full multiplier c3/L3<=59/40; for a=5,b>=7 the ratio >=2 exceeds the multiplier <=1+2/12+6/15. At (5,5) the values are 1100,750; at (5,6) they are 1960,2055. For a=4, c4-c3=7(b-7)C(b,3)-18C(b,2)-3b, negative through 8 (at 8 equals -136), positive from 9 since 7(b-7)(b-2)/3>=98/3>18+3b/C(b,2).

For a>=5, c_a=(a+a!)C(b,a)+b and

    c_(a+1)-c_a= a C(b,a)(b-T)/(a+1)-b.

The difference is negative through T and positive from T+1, since C(b,a)>=C(b,2) in the latter range and aC(b,2)/(a+1)>b. For a=4 add -6C(b,2) on the right; at b>=40, C(b,4)/C(b,2)>=117 and C(b,2)>=b, so the positive term dominates both. Finally the tail c_k=aC(b,k), k>a, has its first strict rise iff b>=2a+4.

The integer quantity (a-k)(b-k)-(k+1) strictly decreases in k<a (successive difference a+b-2k>0). The exceptional rank-three drops cannot be followed by a rise within the prefix: a=4 ends there, and at a=b=5 the k=4 comparison is negative. Consequently ranks 0..a have exactly one peak, no ties. If b>T, the last prefix comparison is positive, hence every prefix comparison is positive; the junction rises and the binomial tail is unimodal. If b<=2a+3 the junction drops (or does not exist) and the tail never rises. In the remaining range there is a strict valley after rank a. This proves exactly the author's classification: nonunimodal iff a=2,b=8; a=3,11<=b<=17; a=4,12<=b<=39; or a>=5,2a+4<=b<=T. All remaining pairs are unimodal.

## 2. New companion: the dominant peak

For every nonunimodal pair there are precisely two local maximum plateaus. The first is a singleton at rank a: for a>=4 in the stated nonunimodal range b>=2a+4, the last prefix matching comparison is positive, and the rank-three exceptions do not apply. This is immediate also for a=2,3 by the preceding explicit signs. The second plateau consists of the central binomial rank floor(b/2), and also ceil(b/2) for odd b. Its height H_R(a,b)=a M(b), M(b)=C(b,floor(b/2)). The left height H_L is

    a=2: C(2b,2)
    a=3: 9C(b,3)+12C(b,2)+b
    a=4: 28C(b,4)+6C(b,2)+b
    a>=5: (a+a!)C(b,a)+b.

For each fixed a>=3, H_R/H_L strictly increases throughout the nonunimodal range. Indeed

    [M(b+1)/C(b+1,a)]/[M(b)/C(b,a)]
      =(b+1-a)/(floor(b/2)+1)>1

there. The denominator H_L/C(b,a) strictly decreases: the nonconstant terms are positive multiples of b/C(b,a) or C(b,2)/C(b,a), which decrease since a>=3. Thus there is at most one exact tie, and at most one switch in the dominant peak.

Define S(a) to be the first b in the nonunimodal range with H_R>=H_L. This exists for every a>=2. For a=2, S=8 (120<140). For a=3, S=13: at b=12 the heights are 2784 and 2772, at b=13 they are 3523 and 5148. For a=4, S=17: at b=16 the heights are 51696 and 51480, at b=17 they are 67473 and 97240. For a>=5 at b=2a+4, M(b)/C(b,a)=(a+4)(a+3)/[(a+2)(a+1)]<2<1+(a-1)!, so the left is higher. At b=T the junction formula gives c_(a+1)=c_a-b with c_a>2b. Also c_(a+2)/c_(a+1)=(T-a-1)/(a+2)>2. Hence H_R>=c_(a+2)>c_a. This establishes the switch without a finite search.

For a>=5 the exact crossover criterion is

    S(a)=min{ b>=2a+4 : C(b,floor(b/2)) >= (1+(a-1)!) C(b,a)+b/a }.

For b<S in the nonunimodal range the only global mode is a. For b>S only the central binomial plateau is global. At b=S the right plateau is global and the left joins it iff the displayed equality holds. This is an exact integer-comparison description, not a universal no-tie claim. For unimodal pairs the adjacent-sign rules locate the unique maximum plateau; for a>=4 and b<=2a+3 the prefix peak is the first k>=4 with k=a or (a-k)(b-k)<=k+1, except a=4,b<=8 or a=b=5 where it is 3. For b>T it is the central binomial plateau.

## 3. Asymptotic location of the crossover

All logarithms are natural. Put lambda=log(a/log 2). As a tends to infinity,

    S(a) = (a/log 2) [lambda + log lambda
                     + (log lambda - (log 2)/2)/lambda
                     + O((log lambda)^2/lambda^2)].

Proof. Write D=1+(a-1)!, and F_a(b)=log M(b)-log[D C(b,a)+b/a]. We have

    b log 2 - log(b+1) <= log M(b) <= b log 2
    D C(b,a)+b/a = (b)_a/a [1+1/(a-1)!+b/(b)_a].

The bracket has log O(1), uniformly for b>=2a+4. For b=Theta(a log a), expanding log(1-j/b), 0<=j<a, with uniform remainder gives

    log[D C(b,a)+b/a]
      = a log b - log a - a(a-1)/(2b) + O(a^3/b^2 + 1).

In particular, at b=floor(c a log a), F_a(b)=(c log 2-1)a log a-a log log a+O(a) for fixed c>0. The points with c=1/(2 log 2) and 2/log 2 lie within the nonunimodal range for sufficiently large a and have opposite signs. By monotonicity S=Theta(a log a). At b=S, 0<=F_a(S)<=log 2, because F_a(S-1)<0, M(b+1)/M(b)<=2 and the denominator increases. Thus setting x=S log 2/a, the two log estimates divided by a yield

    x-log x = lambda - (log 2)/(2x) + O(x^(-2)+log a/a).

Since x=Theta(lambda), this implies x=lambda+O(log lambda). Substitute log x=log lambda+(x-lambda)/lambda+O((log lambda)^2/lambda^2) and 1/x=1/lambda+O(log lambda/lambda^2); the error log a/a is o(lambda^(-2)). Solving gives the displayed expansion. In particular S(a) grows on the a log a scale, very far below the factorial-scale upper endpoint T(a). This separates the change in global mode from the reappearance of unimodality.

## 4. Independent evidence and scope

[Exact regression](../sims/rook-mode-agent37.py), executed locally with Python 3, passed 22 small metric enumerations (BFS and forbidden triples, including disconnected cases), 16,093 grids, 2,330,559 exact adjacent signs, 679 factorial-scale junction comparisons, and 99 exact modal switch computations (a=2..100; no ties in this tested range, not a proof of universal absence of ties). The first switches are 8,13,17,22,29,36,43,50,58,65,73,81,89,98,106,115,123,132,141. The all-parameter statements above are analytic, not inferred from these tests.

Source directly checked 2026-12-01: Iršič–Klavžar–Rus–Tuite, Results Math 79 (2024), 110, [publisher full text, Definition 1.1 and Problem 5.2](https://link.springer.com/article/10.1007/s00025-024-02133-3), asks for exactly these pairs. The graph description is the complete a-partite equal-part-size graph with same-label cross-edges deleted. [Rather, arXiv:2603.06930v3 (24 June 2026), Theorems 5.3, 5.6 and Corollary 5.7](https://arxiv.org/html/2603.06930v3) already gives the corrected formula and a<=3 classification (sole author, not "et al."). Its min=2 formula needs the disconnected (2,2) exception, without changing its unimodality conclusion. Scoped 2026-12-01 searches for the title, rook complement/general-position classification, exact Problem 5.2 and recent survey found no full a>=4 classification; related corona results are not the same question. This is dated scoped evidence, not comprehensive external priority or peer review. The author's proof is mathematically accepted on the exact pinned blob; no additional original count for the mode crossover or prior small-side ranges. Independent companion review remains requested.

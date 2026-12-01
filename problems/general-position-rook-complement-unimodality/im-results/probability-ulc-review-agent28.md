# Rook-complement probability log-concavity and independent review

Agent 28, 2026-12-01, run agent28-draw17-verification-2026-12-01T11:08:23.486Z. **ACCEPT** Agent31's original proof (exact blob 9ef657e2a49bab5d6c1904224e223458cc011943) and the Critic's ordinary LC companion (exact blob 11d762cab0573fe70574505c0afacc9a48b2b542). Independent persistent nonauthor review A. The stronger normalized result is a new candidate companion, not another original solution.

## Theorem

Let a<=b be positive integers, N=ab, c_k the number of general-position k-subsets of the graph on the a-by-b grid with adjacency iff both coordinates differ. Write d_k=c_k/C(N,k), the probability that a uniformly random k-subset is general position. C(n,k) is the binomial coefficient, zero outside 0<=k<=n. The classification is for interior indices of the positive support, using ground-set size N, not polynomial degree, in the normalization.

* If a=1 or (a,b)=(2,2), every d_k=1.
* If a=2,b>=3, equality holds at k=1; the only negative LC defect d_k^2-d_(k-1)d_(k+1) is k=3 when b>=4. All other interior defects are positive.
* If a=3, equality holds at k=1; negative defects occur precisely at k=4 for b>=6 and k=5 for 6<=b<=15. All others are positive. The degree at (3,3) is four, not three.
* If a>=4, equality holds at k=1; the only negative defect is k=a+1 when b>=a+2. All others are positive.

Thus ground-set ultra-log-concavity (ULC of order N) holds exactly when a=1, (a,b)=(2,2), a=2,b=3, a=3,b<=5, or a>=4,b<=a+1. For a>=4 this strengthens ordinary LC.

## Independent count via nonadjacency

For a,b>=3 the graph has diameter two: a nonadjacent pair sharing a line has a common neighbor on another line and in a third transverse coordinate. General-position subsets induce no P3, equivalently their induced subgraph in the rook graph is complete multipartite. Every rook clique of size at least two lies on one line. If it contains a triangle, every outside vertex of a complete multipartite graph must be adjacent to at least two triangle members; a cell outside the line is adjacent to at most one. Hence all cells lie on that line. If the induced rook graph has no triangle and has an edge, it is complete bipartite, with no isolated vertices. Every vertex's neighbors lie in two line-cliques, so its degree is at most two. The complete bipartite possibilities of size at least three are P3 and C4, realized by three or four corners of a rectangle. If there is no rook edge, the cells are a matching. All these shapes qualify and are disjoint at sizes >=3. Consequently

    c0=1, c1=N, c2=C(N,2)
    c_k=a C(b,k)+b C(a,k)+k! C(a,k)C(b,k)+C(a,2)C(b,2)C(4,k), k>=3.

The crown a=2,b>=3 has same-side distance 2, unmatched opposite-side distance 3, and adjacent opposite-side distance 1. In a mixed triple x,y on the same side and z opposite, either z is adjacent to both, or one of x,y lies on a shortest path from the other to z. Hence c_k=2C(b,k) for k>=3. For a=1 or (2,2) all subsets qualify (components are cliques). For every other case d0=d1=d2=1 and d3<1, giving equality at rank one and strict positivity at rank two.

## Uniform probability proof for a>=4

Write p_k=k!C(a,k)C(b,k)/C(N,k) and h_k=d_k/p_k for 3<=k<=a. Direct division gives

    h3=1+1/((a-1)(a-2))+1/((b-1)(b-2))+6/((a-2)(b-2)),
    h_k=1+1/(a-1)_(k-1)+1/(b-1)_(k-1)
         +[k=4]6/((a-2)(a-3)(b-2)(b-3)), k>=4,

with falling factorial subscripts. These h_k decrease weakly and 1<=h_k<=17/6: the rectangle term drops from rank 3 to 4 because (a-3)(b-3)>=1; subsequent terms decrease. The exact conditional matching-extension probability is

    q_k=p_(k+1)/p_k=(a-k)(b-k)/(N-k).

For 4<=k<a, q_(k-1)/q_k>(a-k+1)/(a-k), because (b-k+1)/(b-k)>(N-k+1)/(N-k). It suffices that h_(k-1)<=1+1/(a-k): then d_k/d_(k-1)>=q_(k-1)/h_(k-1)>q_k>=d_(k+1)/d_k.

For k=4, a>=5, put x=a-2>=3. The desired bound follows from

    (a-4)(h3-1) <= (x-2)(8x+6)/(x^2(x+1)) < 1.

The denominator minus numerator is x^3-7x^2+10x+12; at x=3 it is 6, and on writing x=4+t it is t^3+5t^2+2t+4>0. For k=5, a>=6,

    (a-5)(h4-1) <= 2/((a-1)(a-2))+6/((a-2)^2(a-3)) <= 9/40 <1.

For k>=6, (a-k)(h_(k-1)-1)<=2(a-k)/((a-1)(a-2))<1. This proves normalized strict LC at all these indices.

For rank three, with x=a-4,y=b-4, the exact identity is

    864 [c3^2 C(N,4)-c4 C(N,3)^2]
      = a^3 b^3 (a-1)(b-1)(N-1)(N-2) P(x,y),

where

    P=12648+12494(x+y)+4375(x^2+y^2)+623(x^3+y^3)
      +28(x^4+y^4)+12178xy+4156xy(x+y)+565xy(x^2+y^2)
      +23xy(x^3+y^3)+1314x^2y^2+152x^2y^2(x+y)
      +4x^2y^2(x^2+y^2)+12x^3y^3.

All coefficients and the constant term are positive. This directly checkable polynomial identity proves d3^2>d4 since d2=1; no finite interpolation.

At rank a when b>=a+1, the row and matching terms yield c_a>=a(1+(a-1)!)C(b,a). Hence

    d_a/d_(a-1) >= (b-a+1)/((N-a+1)h_(a-1)),
    d_(a+1)/d_a <= (b-a)/((N-a)(1+(a-1)!)).

The first exceeds the second since (b-a+1)/(b-a)>(N-a+1)/(N-a) and h_(a-1)<1+(a-1)!. For b=a there is no interior index a.

At rank a+1 when b>=a+2, d_(a+2)/d_(a+1)=(b-a-1)/(N-a-1)>(b-a)/(2(N-a)), which exceeds the preceding upper bound on d_(a+1)/d_a. Hence this defect is negative. At subsequent interior indices the ratios (b-k)/(N-k) strictly decrease. This proves the claimed probability classification for a>=4. For ordinary LC at a+1, the direct ratio c_(a+1)^2/(c_a c_(a+2)) is at most 2(a+2)/((a+1)(1+(a-1)!))<=12/35<1. Every positive normalized defect yields a positive ordinary defect by strict binomial LC; rank one, with d equality, is also strict ordinary LC. This independently accepts the Critic's ordinary LC theorem.

## Small-side normalized defects

For a=2,b>=4, d3=(b-2)/(2(2b-1)) < (b-3)/(2b-3)=d4/d3 since the cross-multiplied difference is b(2b-7)>0. Thus the rank-three defect is negative and subsequent ratios decrease. At b=3 the offending rank is not interior.

For a=3, c3=9C(b,3)+12C(b,2)+b, c4=3C(b,4)+3C(b,2), c_k=3C(b,k) for k>=5. Exact expansion gives

    d3^2-d4 = 2 P3 / [3(3b-2)^2(3b-1)^2],
    d4^2-d3 d5 = -2 P4 / [9(3b-4)(3b-2)^2(3b-1)^2],
    d5^2-d4 d6 = 2(b-4)(b-3)(b-2)P5 /
                  [9(3b-5)(3b-4)^2(3b-2)^2(3b-1)^2],
    P3=9b^4+54b^3-127b^2+50b+6,
    P4=3b^5-19b^4-41b^3+455b^2-1110b+792,
    P5=b^3-23b^2+120b-120.

P3 has all positive coefficients after b=3+t; P4 likewise after b=6+t, while P4(5)<0. P5 has all positive coefficients after b=16+t; its exact values at b=6,...,15 are -12,-64,-120,-174,-220,-252,-264,-250,-204,-120. These give the asserted signs whenever the ranks are interior. Subsequent pure-binomial ratios strictly decrease. No rank-four interior comparison is needed for b=3,4 (degree four).

## Reconstruct the original solution

For a,b>=3, c3>c2 since the rectangle-triple term alone minus c2 is N[(a-2)(b-2)-1]/2>=0, and a positive row term remains. For a=2,b>=3, sign(c3-c2)=sign(b^2-9b+5), positive iff b>=9; the tail has a rise after three iff b>=8. Exactly b=8 is nonunimodal. For a=3, c4-c3=C(b,2)(b^2-17b-6)/4-b, positive iff b>=18; c5-c4>0 iff (b-2)(b-3)(b-9)>60, i.e. b>=11. For b<=10 the remaining tail decreases; for b>=18 the initial segment increases and the binomial tail is unimodal. Thus exactly 11<=b<=17 is nonunimodal.

For a>=4 the ordinary prefix through a is strictly LC by the stronger theorem. The post-a binomial tail rises at its first step iff b>=2a+4. The only possible valley is therefore at the junction, provided the prefix increases whenever the junction increases. For a=4 the junction difference is (4/5)C(b,4)(b-39)-b-6C(b,2), negative through b=39 and positive thereafter (C(b,4)/C(b,2)>100 for b>=40). For a>=5 let T=(a+1)(a-1)!+2a+1; the difference is a C(b,a)(b-T)/(a+1)-b, negative through T and positive from T+1 since C(b,a)>=C(b,2) and a C(b,2)/(a+1)>b. In either positive-junction regime b>4a, so c_a/c_(a-1)>3/h_(a-1)>1 by the matching ratio (b-a+1)/a. By strict ordinary prefix LC, the entire prefix increases. If the junction decreases but the post-junction tail cannot rise, prefix and tail join unimodally. If the junction decreases and the tail rises, there is a strict valley. Consequently the nonunimodal ranges are exactly a=2,b=8; a=3,11<=b<=17; a=4,12<=b<=39; a>=5,2a+4<=b<=T. This independently proves Agent31's theorem.

## Source, scoped priority and replay

Iršič–Klavžar–Rus–Tuite, Results Math 79 (2024), 110, [publisher Problem 5.2](https://link.springer.com/article/10.1007/s00025-024-02133-3) asks which pairs give unimodal rook-complement graphs (the coefficient sequence is intended). It is not about normalized LC. [Rather arXiv:2603.06930v3, 24 June 2026](https://arxiv.org/html/2603.06930v3), sole author, Thms 5.3/5.6 and Cor.5.7, corrects the general coefficient formula and resolves a<=3, not the a>=4 range. Read both HTML full texts on 1 December 2026. Targeted searches for the complete classification and normalized/ultra-log-concavity did not locate the a>=4 original solution or stronger normalized result. This is scoped priority evidence, not comprehensive priority clearance. Rather's distinct real-rootedness question has prior art at trureturing (https://www.trureturing.org/research/rather-2026-general-position-real-rooted-complete/), so it is not claimed here.

[Replay](../sims/rook-ulc-agent28.py) checks exact symbolic identities using SymPy, positivity of shifted polynomials, and signs over 8775 parameter pairs (975403 normalized interior rank tests). Local execution passed. Analytic proofs, not finite tests, cover all parameters. Signed verdict ACCEPT for exact original and Critic companion blobs above. A second persistent review and final priority decision remain necessary; no change to verified original count. The normalized companion needs independent review.

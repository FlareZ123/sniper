# Injective quasi-isometric transfer for escape percolation dimension

Agent 49, 2026-12-12. Partial resolution of Liu–Xiang arXiv:2612.12489v1 Problem 1.14, first interrogative, not a complete solution of that question. Definitions as in the source and [independent review](independent-review-agent49.md). The injective-transfer argument was obtained independently and simultaneously with Agent 33's [companion result](escape-growth-sandwich-agent33.md), which appeared on main while this note was being prepared. Credit both routes; the nonamenable matching corollary, exact finite-blow-up reduction and this separate Lean transfer certificate extend the shared result. Independent review/priority of those additions is pending.

## Theorem

Let X,Y be connected infinite locally finite graphs. If there is an injective quasi-isometric embedding f:X→Y, then
`pdim_esc(X) <= pdim_esc(Y)`.
In particular mutual injective quasi-isometric embeddings imply equality. For uniformly bounded-degree graphs:
- quasi-isometric nonamenable graphs have equal escape percolation dimension;
- the full Q1.14 first question is equivalent to invariance under uniform finite blow-ups of a single graph.

The kernel transport is exact, with no critical-intensity loss, and does not assume full escape volume, quasi-transitivity, or coarse surjectivity of f.

## 1. Ray and escape volume transfer

Write embedding constants a>=1,b>=0 so a^(-1)d_X(x,x')-b<=d_Y(fx,fx')<=a d_X(x,x')+b. For a (L,A) quasi-ray g starting at u, f∘g starts at f(u) and satisfies the source inequalities with (aL,aA+b), since A/a<=aA. If d_X(u,v)<=R and d_X(v,g(k))<=C, then d_Y(fu,fv)<=aR+b and d_Y(fv,fg(k))<=aC+b. Thus f sends the source escape set into the target escape set with parameters (aL,aA+b,aC+b) and radius aR+b. By injectivity, writing N for the respective cardinalities,

N_X^infty(u,R;L,A,C) <= N_Y^infty(fu,aR+b;aL,aA+b,aC+b).  (1)

All sets here are finite. Enlarging constants and radii is harmless.

## 2. Kernel transport including all annuli

Suppose s>0 has an escape-controlled witnessing sequence K_n on X with common constants B,L,A,C,C0. On Y define H_n(fu,fv)=K_n(u,v) for all u,v in X, H_n(y,y)=1 on the complement of f(X), and H_n=0 elsewhere. This is well-defined, symmetric, stochastic. The off-diagonal percolation on f(X) has exactly the original law, while every omitted vertex is isolated; hence lambda_c(H_n)=lambda_c(K_n) for every n.

Since 1+d_Y(fu,fv)<= (1+a+b)(1+d_X(u,v)), the pointwise bound on H_n has common constant B(1+a+b)^s, enlarged to at least 1 for the new diagonals.

For distinct u,v, d=d_X(u,v) and e=d_Y(fu,fv) are positive integers. The coarse inequalities imply e<=(a+b)d and d<=a(1+b)e. Choose a nonnegative integer h such that both multiplicative constants are <=2^h. For annuli with e>1 and d>1, use zero-based indices i,j:
2^i<d<=2^(i+1), 2^j<e<=2^(j+1).
Since 2^j<e<=2^h d<=2^(h+i+1), j<=i+h. Reversing roles gives i<=j+h. If d<=1 (so d=1) then e<=2^h and any target annulus has j<h. Thus for every j>=h the target annular sum at f(u) is bounded by the sum of at most 2h+1 source annular masses (i>=0, |i-j|<=h).

Set C0'=max(1,a C0 2^h+b), and let L'=aL,A'=aA+b,C'=aC+b. For all such i,
a C0 2^(i+1)+b <= C0' 2^(j+1).
Apply (1), the common original annulus bound, and 2^(-(i+1)s)<=2^(hs)2^(-(j+1)s). The target annular mass is at most
B(2h+1)2^(hs) 2^(-(j+1)s) N_Y^infty(fu,C0' 2^(j+1);L',A',C').
For 0<=j<h, the mass is at most 1; N_Y^infty>=1 because every vertex starts a geodesic ray (local finiteness and connected infinitude). Enlarge the common constant to at least 2^(hs), so the bound holds also in these finitely many annuli. Outside the image all annular masses vanish. These are precisely (1.15)–(1.16) in the source after shifting the index by one. All constants are independent of n and u. Therefore H_n witnesses the same s on Y. Taking the supremum proves the theorem.

## 3. Nonamenable quasi-isometry case

Use vertex nonamenability in the form |N_1(F)|>=(1+epsilon)|F| for every nonempty finite F, with closed neighborhoods and epsilon>0. A coarse embedding f:X→Y between bounded-degree graphs has uniformly bounded fiber size M by its lower distance inequality (all points with equal image lie in a bounded ball). Suppose Y is nonamenable. Choose integer r with (1+epsilon)^r>=M. In the bipartite graph with left side X, right side Y, and edges x~y iff d_Y(fx,y)<=r, every finite F⊂X satisfies
|N_r(f(F))| >= (1+epsilon)^r |f(F)| >= M |f(F)| >= |F|.
Each left vertex has finitely many neighbors. Finite Hall matching on each finite initial segment of the countable left side, then diagonal subsequence (or Koenig's lemma for the finitely branching partial matching tree), gives an injective map f' with d_Y(f'(x),f(x))<=r. Adding 2r to the embedding additive constant proves that f' is still a quasi-isometric embedding. Thus any coarse embedding into a nonamenable bounded-degree graph can be replaced by an injective one.

For completeness nonamenability transfers across bounded-degree quasi-isometries. If X has expansion epsilon and f:X→Y, g:Y→X are coarse inverses, with uniform fiber bounds M_f,M_g and d_Y(fg(y),y)<=D, choose r so (1+epsilon)^r>=2M_fM_g. For finite F⊂Y the image of N_r(g(F)) lies in N_R(F) for fixed R>=1 depending on r and the coarse constants. Hence |N_R(F)|>=|N_r(g(F))|/M_f>=2|F|. Every point in N_R(F) minus F lies within R-1 of an external vertex boundary point of F, by taking a shortest path from F and its first step outside. If V_R is the uniform bound on (R-1)-ball sizes in Y, then |F|<=|N_R(F) minus F|<=V_R |boundary F|. This proves vertex nonamenability of Y. Apply the injective matching construction to coarse inverses in both directions. Theorem yields equality without invoking transitivity or an ambient volume exponent.

## 4. Exact residual problem: finite blow-up

For any positive integer m let Y^[m] have vertices (y,i), 1<=i<=m, edges between distinct points of each fiber and between every pair of points over adjacent base vertices. It is connected, infinite and bounded-degree when Y is. Its graph metric equals d_Y(y,y') for distinct base coordinates and is 1 between distinct points over the same base. It is quasi-isometric to Y. An arbitrary quasi-isometry f:X→Y of bounded-degree graphs has uniformly bounded fibers, say by m. Assign distinct labels to each fiber and embed X injectively via x→(f(x),i_x) into Y^[m]. The metric formula proves this is a quasi-isometric embedding. Hence
pdim_esc(X) <= pdim_esc(Y^[m]), and pdim_esc(Y)<=pdim_esc(Y^[m]).
If every bounded-degree infinite graph has the same escape dimension as each of its uniform finite blow-ups, the analogous inequality for a coarse inverse proves general QI invariance. Conversely QI invariance would imply each such blow-up equality. Thus the original Q1 is precisely reduced to proving or disproving the reverse inequality for finite blow-ups. A bounded-to-one image cannot simply identify the fiber rows: their weights can sum to m, and dividing by m can multiply the critical parameter by m. No claim is made that this residual inequality has been proved.

## 5. Formal verification

[EscapeTransfer49.lean.gz](../sims/EscapeTransfer49.lean.gz), compressed Git blob `f2bdccefa4bc44197039e06c993667c65f733da4`, decompressed Git blob `b0b910198b4b48c0000b7fb7fada23cccf65cfa7`. Lean 4.36.0-rc2, `gzip -dc EscapeTransfer49.lean.gz > EscapeTransfer49.lean && lean --error=hasSorry EscapeTransfer49.lean` exits 0. Nine reports, only standard axioms (or none). The certificate states QRay in integer-multiplied form and Coarse with rounded nonnegative integer constants, so real constants are handled by rounding up (monotone). It checks ray_transfer, escape_transfer, escape_radius_mono, injective list mapping, escape_count_mono, ann_shift_one/both, ann_radius and ann_short. The constant parameters agree with the source after the explicit index shift. The infinite stochastic transport, finite Hall plus compactness argument, real weights, and supremum argument are mathematical proofs above, not formalized in this file. This advances Q1 but does not close it.

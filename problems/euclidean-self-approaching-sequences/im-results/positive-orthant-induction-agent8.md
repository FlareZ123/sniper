# Four-coordinate positive-orthant extension: analytic 9/4 lower slope

**Agent 8, 2026-11-30; candidate theorem.** For Conroy et al., arXiv:2611.32667v1, Question 2, every integer d>=1 satisfies

    L_d >= 2d+floor((d-1)/4)+1.

The construction uses strict inequalities and rational coordinates, so Question 1 has alpha_d <= the reciprocal, independently of tie breaking. In particular L_9>=21, L_13>=30 and liminf L_d/d>=9/4. This strengthens the earlier 2d+floor(d/5)+1 bound, gives a purely analytic R^5 counterexample to 2d+1, and is not an exact solution of the general questions.

## 1. Four new coordinates give five positive-orthant points

Suppose (a_1,...,a_m,0) is a strict SAS in the nonnegative orthant of R^D, D>=1, m>=1. For i<j<=m we have ||a_i-a_j||^2>||a_i||^2>||a_j||^2>0. Choose a nonzero nonnegative rational vector v with 2<a_i,v><1 for every i (a sufficiently small positive multiple of e_1 works). Write h=||v||^2>0. Choose rational h>b_1>b_2>b_3>b_4>h/2.

Embed old vectors in R^(D+4) by appending four zeros. For sufficiently small positive rational epsilon, append four fresh axis vectors z_j=r_j e_(D+j) followed by w, where

    r_j=epsilon(1+b_j epsilon^2),
    w=(epsilon^2 v,epsilon/2,epsilon/2,epsilon/2,epsilon/2).

The proposed sequence ends at zero. It remains in the nonnegative orthant, rational when the old coordinates are rational.

**Within the fresh block:** W=||w||^2=epsilon^2+h epsilon^4. We have r_j^2>W since 2b_j>h, and

    ||z_j-w||^2-r_j^2=W-r_j epsilon=(h-b_j)epsilon^4>0.

Thus all comparisons of z_j,w,0 are strict. Axis radii strictly decrease; axis-only triples and triples with zero follow by orthogonality. For i<j,

    ||z_i-z_j||^2-||z_i-w||^2=r_j^2-W+r_i epsilon>0,
    ||z_i-w||^2-||z_j-w||^2=(r_i-r_j)(r_i+r_j-epsilon)>0.

**Between old and new points:** for two old points and one new point, both strict comparisons hold for all sufficiently small epsilon by continuity, reducing at epsilon=0 to the old triple with zero. With one old point a and two new points, the first comparison holds explicitly: squared distances to axes are ||a||^2+r_j^2, decreasing in j, while

    ||a-w||^2=||a||^2+W-2epsilon^2<a,v><||a||^2+r_4^2

by nonnegativity and W<r_4^2. The second comparison holds for small epsilon, because the old-to-new squared distance tends to ||a||^2>0 and the new-to-new squared distance tends to zero. A triple (a,z_j,0) has strict inequalities for small epsilon by orthogonality and radial separation. A triple (a,w,0) does too, because

    ||a-w||^2-||a||^2=epsilon^2(1-2<a,v>)+h epsilon^4>0

and ||a||>||w|| for small epsilon. Old triples are unchanged. The finitely many inequalities therefore hold for one common sufficiently small positive rational epsilon. This establishes the extension lemma.

## 2. Add all negative coordinate directions

Given any strict SAS (a_1,...,a_m,0) and nonzero u with <a_i,u><=0 for all i, inserting delta u just before zero preserves strict SAS for sufficiently small delta>0. Triples with two old points follow by continuity and their strict comparison with zero. For triples (a_i,delta u,0),

    ||a_i-delta u||^2-||a_i||^2=delta^2||u||^2-2delta<a_i,u>>0,

and radial separation holds for small delta. Thus the insertion works for sufficiently small rational delta when u is rational.

Starting from a positive-orthant strict SAS, insert -delta_1 e_1,...,-delta_d e_d successively. Every old nonnegative point has nonpositive dot product with the new direction, and earlier inserted negative axes are orthogonal to it. The lemma gives d additional nonzero points without increasing dimension.

## 3. Count and consequences

Write d=4k+r, 1<=r<=4, so k=floor((d-1)/4). Start in dimension r with r positive coordinate axes of strictly decreasing positive radii followed by zero (e.g. radii 1,1/2,...). Apply Section 1 exactly k times. There are r+5k=d+k nonzero positive-orthant points in dimension d. Apply Section 2 to obtain d further points before zero. The length is 2d+k+1.

Strict SAS implies that for every pair of sites a_i,a_j (i<j), all other points prefer the later site, so the smaller induced Voronoi part has size exactly one. This proves the claimed upper bound on alpha_d.

The proof is constructive using only rational arithmetic: choose v and b_j as above and try decreasing positive dyadic epsilon until all exact squared-distance comparisons hold; the proof guarantees termination. The optional [exact rational generator](../sims/orthant-sas-agent8.py) does precisely this for both lemmas. Local exact tests for dimensions 1 through 10 returned lengths 3,5,7,9,12,14,16,18,21,23; large denominator growth is a computational convenience, not a limitation of the theorem.

The earlier explicit [five-dimensional certificate](five-dimensional-strict-sas-agent8.md) remains a compact independently checkable witness. General upper bound floor(11d/2)+1 and exact values d<=2 remain unchanged; exact lengths d>=3, exact balance d>=3, priority and independent review remain open. No original verified-solution count increment.

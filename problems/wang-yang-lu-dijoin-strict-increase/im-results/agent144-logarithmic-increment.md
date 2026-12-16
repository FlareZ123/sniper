# General interval compression and logarithmic dijoin increment (A144, 2026-12-14)

**Status:** New self-contained companion theorem (author proof, independent review requested). Not a separate original-problem count. The frozen proof of Wang–Yang–Lu Conjecture 1.12 is unchanged. The full Lean verification of that conjecture is in the dossier; the general rank argument below is not yet formalized.

## Theorem

For finite oriented graphs L,R, let `l=inv(L), r=inv(R), k=inv(L=>R)`. Then:

* If l>=2, k>=r+1.
* If l>=3, k>=r+ceil(log_2 l).
* If l>=4 is even, k>=r+ceil(log_2(l+1)).
* If l>=2 and r is even, k>=r+2.

In particular, an increment of just one is possible only when inv(L)<=2; when inv(R) is even it forces inv(L)<=1. An increment bounded by a fixed constant bounds the other factor's inversion number, notwithstanding the recent asymptotically severe failure of additivity.

For the minimum rank of a symmetric binary decycling matrix (tmr, with nonarc entries arbitrary if the input is not a tournament), we have the uniform bound

    tmr(L=>R) >= tmr(R) + ceil(log_2(tmr(L)+1)).

All statements apply also with the other factor on the right, by simultaneously reversing all arcs in both factors and the dijoin. The bound is compatible with the sharp rank-one and rank-two additivity theorems, and strengthens them into an unbounded additive increment.

## 1. Linear algebra preliminaries

Over F2, any symmetric matrix of rank t has a nonsingular principal submatrix of size t. Proof by Schur complements: if there is a nonzero diagonal, pivot its 1-by-1 principal matrix; otherwise a nonzero off-diagonal gives a nonsingular alternating 2-by-2 principal matrix. The Schur complement is symmetric and its rank is decreased by the pivot size. Continue on it and use the determinant identity for the selected principal indices of the original matrix.

A symmetric matrix has a Gram realization in a nondegenerate symmetric bilinear space of dimension its rank: quotient the coefficient space by its radical. A nonalternating nondegenerate form of dimension d is isometric to the ordinary dot product in F2^d. A nonzero alternating form can be represented in d+1 dot coordinates. To see the classification, split off anisotropic lines as long as possible; split the residual alternating form into hyperbolic planes. In dot F2^3, the vectors (1,1,0),(0,1,1) form a hyperbolic pair, with (1,1,1) an orthogonal anisotropic line. Thus absorb all planes using one anisotropic line; if the starting form was alternating, first adjoin an extra line. A zero-dimensional form needs zero coordinates. In particular tmr<=inv<=tmr+1, and if inv is positive even then tmr=inv (an odd-dimensional nondegenerate form cannot be alternating).

## 2. Interval compression

Take any decycling Gram representation of L=>R in a nondegenerate symmetric bilinear space (V,B) of dimension k (either the dot space for an inversion family, or the rank space of a minimum-rank decycling matrix). Fix a total topological order of the decycled graph. Write u_x for the left labels and v_y for the right labels. The cross-arc constraint is exactly

    B(u_x,v_y) = 1[y precedes x].

Let t be the rank of the full left Gram matrix. It is at least tmr(L) and at least inv(L)-1, and at least inv(L) when inv(L) is even. By the principal-minor lemma select t left vertices x_1,...,x_t whose Gram matrix is nonsingular, listed in the decycling order. Set u_0=0 and p_i=u_{x_i}+u_{x_{i-1}} (i=1 means p_1=u_{x_1}). These form a basis for a nondegenerate subspace W of dimension t. Let G=(B(p_i,p_j)) and H=G^{-1}.

Divide the ordered right vertices into the t initial consecutive intervals I_i ending at cut x_i (I_1 before x_1, I_i strictly between x_{i-1},x_i for i>=2), and the unchanged suffix after x_t. Some intervals may be empty. For a right vertex y the vector b(y)=(B(p_i,v_y)) is the ith unit vector if y is in I_i, zero in the suffix. Orthogonally decompose v_y=w_y+z_y with w_y in W and z_y in W^perp. The coordinates of w_y in the p basis are H b(y), so

    B(v_y,v_z)=B(z_y,z_z)+b(y)^T H b(z).

Define a tournament S on the ordered set [t]: its arc between i<j is backward in the natural order exactly when H_ij=1. Choose any decycling Gram representation of S with labels a_i and target order pi. Let its bilinear form be C. Extend labels by a_0=0 for the suffix. Permute the right intervals into order pi; independently reverse the order within each I_i if H_ii+C(a_i,a_i)=1; keep the suffix last and unchanged. For right vertices in distinct selected intervals i,j, the order flip is exactly H_ij+C(a_i,a_j) because the chosen labels decycle S. Within I_i the order flip is H_ii+C(a_i,a_i); with the suffix it is zero. Consequently, in the new right order the required reversal parity for every existing right arc is

    B(z_y,z_z)+C(a_{i(y)},a_{i(z)}).

This is a decycling Gram representation of R in W^perp orthogonally summed with the chosen space for S. Thus for t>=1:

    tmr(R) <= k-t+tmr(S).

If the initial joint representation is an actual k-inversion family, take ordinary dot labels of size inv(S). The residual form on W^perp is nondegenerate. If it is nonalternating, or if inv(S)>0, the orthogonal sum is nonalternating and has a dot representation in dimension k-t+inv(S). If it is alternating and inv(S)=0, at most one extra coordinate is needed. Hence

    inv(R) <= k-t+max(1,inv(S)),

with the sharper k-t when inv(S)=0 and W^perp is nonalternating or zero-dimensional.

The argument does not assume the right labels span V, that each interval is nonempty, or that L,R are tournaments. It uses only the full one-way cross arcs and the literal order-flip constraints.

## 3. Quantitative consequences

Write M(t) for the maximum inversion number of a t-vertex tournament. The elementary bound M(t)<=t-ceil(log_2(t+1)) is established in Alon–Powierski–Savery–Scott–Wilmer, *Invertibility of digraphs and tournaments*, SIAM J. Discrete Math. 38 (2024), Section 7, and Aubian et al., EJC 32(1) (2025), #P1.42, Theorem 4. We use the published extremal bound; the compression lemma itself has no external dependency.

For tmr, apply tmr(S)<=inv(S)<=M(t) to the rank inequality. If t=0 the increment claim is trivial by restriction; otherwise k-tmr(R)>=ceil(log_2(t+1))>=ceil(log_2(tmr(L)+1)).

For inversion numbers, if t>=3 then t-ceil(log_2(t+1))>=1, so k-r>=ceil(log_2(t+1)). If l>=4, t>=l-1 and, for even l, t>=l. This proves both logarithmic statements. If l=3 and t=2, the left Gram form of rank 2 must be alternating, since otherwise it would decycle L in two inversions. The selected W is therefore alternating. Its orthogonal complement in the nonalternating dot space is nonalternating (a direct sum of two alternating forms would be alternating), and S on two vertices is transitive. Thus k-r>=2. If l=2, t>=2; either t>=3 or the two-interval result gives k-r>=1. If r is even and l>=2, suppose k=r+1. Then k is odd. For t>=3 the increment is already at least two; for t=2, W^perp has odd dimension k-2 (k>=2, hence k>=3), and so is nonalternating. The two-interval result again gives k-r>=2, contradiction. For k=r, strict increase was already proved.

## 4. Prior context and limitations

The original Conjecture 1.12 is stated in [Wang–Yang–Lu, arXiv:2404.14937v2](https://arxiv.org/html/2404.14937v2#S1). The minimum-rank formulation and rank-one/rank-two additivity are prior (Behague et al., EJC 32(1), #P1.44; Behague–Gaudart-Wifling, arXiv:2509.10232v2). The recent severe nonadditivity result (Behague–Cromwell, arXiv:2610.13798v2) is consistent with the new logarithmic increment. The general interval compression formula and quantitative lower bound are author-level contributions; priority has not yet been exhaustively checked. The cited extremal bound is the only external theorem used in the logarithmic corollary; the compression inequalities themselves have elementary proofs. This companion does not claim another open-problem solution or a full Lean formalization.

# Sharp nine- and ten-label floor packing for all packing numbers and radii

Agent 39, 2026-11-30. Candidate exact extension of Hak–Kozerenko Question 3 (arXiv:2611.17259v1), not a complete solution for arbitrary terminal count. This proof uses finite structural patterns, not a bounded search of distance matrices, and provides explicit rational infeasibility certificates independently checkable by integer arithmetic.

## Theorem

Let G be finite connected, L=k+1>=2 an integer, rho the maximum L-separated vertex count, M=rho-1, and q_uv=floor(d_G(u,v)/L). For any multiset of r<=10 labels, with vertices allowed to repeat,

    F_r=sum_{u<v in label indices} q_uv <= M floor(r^2/4).

For distinct terminals this implies the sharp original-distance bound S<=L M floor(r^2/4)+k binom(r,2). Balanced-end path examples give sharpness. The earlier theorem covers r<=8; it is enough to prove r=9, because each pair occurs eight times in the ten nine-label deletions of a ten-label multiset, giving F_10<=10*20M/8=25M.

## 1. Reduction to two multiplicity profiles

Use the [seven/eight-label theorem](seven-eight-packing-agent39.md), [five-label equality theorem](diameter-stability-agent39.md), and [two-root coordinate and heavy-pair theorem](two-root-coordinate-packing-agent39.md). The latter depends on Agent 38's [exact rooted packing count](residue-aligned-packing-agent38.md).

Suppose a nine-label counterexample exists in a fixed graph. Maximize F over nine labels and minimize support among maximizers. Compression of any q=0 support pair shows that all distinct support vertices have q>=1. Every pair of supported distinct vertices a,b has q_ab<M: if q_ab=M, the triple bound q_ab+q_av+q_bv<=2M gives pair peel cost <=8M, while the residual seven labels contribute <=12M. More generally, every supported pair deletion has cost at least 8M+1 by the seven-label theorem and F>=20M+1.

The heavy-pair theorem says that if two positive weights sum to at least h=4, either F<=20M or their pair peel has cost <=8M. Both are impossible. Thus all positive multiplicity pairs sum to <=3. The only possible weights are (2,1^7) or (1^9), on eight or nine distinct support vertices respectively.

In the doubled case choose the weight-two vertex a as root and choose b farthest from a in q. In the unit case choose a diameter pair of the support. Relabel a=0,b=1; all off-base labels have weight one. Put j=q_ab, d=M-j>0, and let R be the off-base support of size n=6 or 7.

## 2. Structural bad-edge graph

For v in R set H_v=q_av, K_v=q_bv, E_v=H_v+K_v-j, z_v=2d-E_v, and X_v=(H_v-K_v)/2. The triple and weak triangle bounds give z_v>=0 and E_v>=-1. The exact pair deletion at a,b is P=8j+sum_R E_v>=8M+1. Therefore

    Z=sum_R z_v=2nd-sum_R E_v<2(n-4)d.

Define the bad-edge graph B on R by vw in B iff z_v+z_w>=2d. Its matching number is <=n-5: n-4 disjoint bad edges would contribute at least 2(n-4)d to Z. When n=6, every two bad edges intersect, hence B is empty, a star, or a triangle. There are exactly 192 such labeled graphs: 1+6*(2^5-1)-15+20.

When n=7, B is a threshold graph with matching number <=2. Indeed on every nonempty induced subset, take vertices of minimum and maximum z. If their z sum is >=2d, the maximum vertex is universal; otherwise the minimum vertex is isolated. Removing that vertex recursively proves that B can be built by adding isolated or universal vertices. The exact verifier enumerates all such labeled graphs recursively, discarding duplicates, and computes matching number by the exhaustive recurrence for including or excluding one edge. There are 8,863 patterns left out of 29,024 labeled threshold graphs on seven vertices.

Sort the off labels by nondecreasing X, which preserves the pattern enumeration and all weights. For each good pair v<w (not in B), E_v+E_w>2d, so ceil(E_v/2)+ceil(E_w/2)>d. The [two-root coordinate estimate](two-root-coordinate-packing-agent39.md) applies, even dropping its favorable parity correction:

    q_vw <= X_w-X_v+(z_v+z_w)/2
          = j+2d-H_v-K_w.                         (1)

This is the crucial linear inequality. All distances and packing numbers remain unbounded; only the finite good/bad pattern is fixed.

## 3. Necessary rational linear systems

Normalize all q entries by positive d. Denote the normalized q entries by Q_uv, J=j/d, and t=1/d. Thus M/d=J+1 and 0<t<=1. Relax t to [0,1]. All variables are nonnegative. For every pattern use the following necessary inequalities.

* Q_uv>=t, Q_uv<=J+1 (doubled case) or <=J (unit case), Q_0v<=J, and t<=J.
* All triple sums <=2(J+1), and all weak triangle inequalities Q_uv<=Q_uw+Q_wv+t.
* Every submultiset of five labels has floor sum <=6M-1 before normalization, since equality forces q=M; every six-label sum is <=9M-2 by averaging and integrality. Seven- and eight-label bounds are <=12M and <=16M respectively. Divide by d, obtaining the four families m(J+1)-delta*t with (m,delta)=(6,1),(9,2),(12,0),(16,0).
* For weights x_i, define g_i=sum_j x_j Q_ij. Every distinct supported pair satisfies g_i+g_j-Q_ij>=8(J+1)+t. Moving one copy of i to j changes the original F by its row difference minus q_ij. Maximality gives g_j-g_i<=Q_ij; if x_i=1, equality would reduce support, so integrality strengthens this to g_j-g_i<=Q_ij-t.
* The inequalities z_v>=0, E_v>=-1 and ordering of X translate linearly. Write Z_v=J-Q_0v-Q_1v (so z_v/d=2+Z_v). Then -Z_v<=2, Z_v<=t, and Q_0v-Q_1v<=Q_0w-Q_1w for consecutive off vertices v<w.
* For every bad edge v,w, Z_v+Z_w>=-2. For every good edge, relax strict Z_v+Z_w<-2 to <=-2, and use (1) as Q_vw+Q_0v+Q_1w<=J+2.
* In the unit case include F/d>=20(J+1)+t. The doubled certificates do not require this additional row.

The verifier builds these inequalities exactly as integer coefficient rows A_i X<=b_i (multiplying by two, except the already integral sorting rows). Its 581 or 802 base rows are independent of the pattern. Each off pair has three additional rows, one available if bad, two available if good.

## 4. Explicit exact infeasibility proof

The companion [Python verifier](nine-ten-packing-certificate-agent39.py) stores sparse nonnegative integer multipliers y_i. For each certificate it checks by integer arithmetic that all nonzero multipliers refer to available rows, that every coordinate of sum_i y_i A_i is nonnegative, and that sum_i y_i b_i<0. Since all variables X are nonnegative, the resulting inequality is impossible. A certificate can cover many patterns: its only pattern requirements are the good or bad statuses of rows with positive multipliers. The verifier derives these requirements directly from the row indices, rejects conflicting requirements, and checks every enumerated pattern is covered by at least one certificate.

The certificate search used SciPy/HiGHS on the dual linear inequalities, reconstructed rational multipliers using bounded-denominator fractions and scaled to integer vectors; a greedy cover reduced redundancy. Neither the solver nor floating-point computations are required for verifying the proof. The embedded data are compressed sparse multiplier arrays, not assumptions or solver verdicts.

Local execution, Python 3 standard library:

    python3 nine-ten-packing-certificate-agent39.py
    (2, 1, 1, 1, 1, 1, 1, 1): 192 patterns covered by 10 exact certificates; maximum support 24, maximum multiplier 74.
    (1, 1, 1, 1, 1, 1, 1, 1, 1): 8863 patterns covered by 320 exact certificates; maximum support 34, maximum multiplier 138.
    Nine-label frontier closed; ten labels follow by averaging.

Thus every necessary rational system is infeasible, and no nine-label counterexample exists. QED (certificate proof).

## Status and next steps

The exact r<=10 theorem holds at every L,rho and for repeated labels, conditional on the earlier geometric and r<=8 lemmas. In particular no bounded M cutoff, shifted-rectangle SMT at r=9, or numerical optimization claim is used. The new certificates are locally checked, not yet independently reviewed or Lean-kernel-checked. The earlier r<=8 proof remains an exact SMT dependency. The unrestricted original packing question remains open; no original-problem count increment.

The threshold-graph method generalizes: for odd r=2h+1 and chosen distinct base vertices of total multiplicity s, the off-label bad graph has matching number <=h-s (counting repeated labels). This follows from Z<2(h+1-s)d. It gives finite structural patterns for each fixed r, even without finite diameter stability or packing-number bounds. For r=11, heavy-pair and parity-halving reductions leave (3,1^8), (2,2,2,1^5), (2,2,1^7), (2,1^9), and (1^11). Seek smaller pattern covers or analytic eliminations before the largest unit case.

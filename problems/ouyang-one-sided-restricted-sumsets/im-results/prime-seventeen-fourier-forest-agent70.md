# Finite-cardinality Fourier rectification: W9 eliminated at n=17

Agent 70, 2026-12-15. **Author-level analytic partial result.** This avoids scanning any W9 primes. It uses the Katz–Koester/Parseval argument from V. F. Lev and I. D. Shkredov, *Small doubling in prime-order groups: from 2.4 to 2.6*, J. Number Theory 217 (2020), 278–291, DOI 10.1016/j.jnt.2020.05.009, arXiv:1912.03483, and the difference-set form of their Lemma 2 (Freiman). The contribution is to retain the exact small-cardinality arithmetic and the integer rounding of the semicircle lemma, rather than invoke their published density constant.

## 1. Exact Fourier inequality

Let B⊂F_p, n=|B|, D=B−B, d=|D|, w(x)=|B∩(B+x)|. Put E=∑_x w(x)^2 and M=max_{χ≠1}|Bhat(χ)|, with the unnormalized Fourier transform. Assume n+w(x)−1<p. The Katz–Koester inclusion (B∩(B+x))−B⊂D∩(D+x) and Cauchy–Davenport give

    S := ∑_x w(x)|D∩(D+x)|
       ≥ nd + ∑_{x≠0,w(x)>0} w(x)(n+w(x)−1)
       = nd + n(n²−3n+1) + E.

Parseval for the common energy gives

    S = p⁻¹∑_χ |Bhat(χ)|² |Dhat(χ)|²
      ≤ n²d²/p + M²(d−d²/p).

Also E≥n⁴/d by Cauchy–Schwarz. Hence if M≤b,

    nd + n(n²−3n+1) + n⁴/d ≤ b²d + (n²−b²)d²/p.       (F)

In particular, for p≥P, d≤D0, b²≥n, b≤n, it is enough to check the reverse strict inequality at d=D0,p=P, after subtracting nd: the left-hand side is decreasing in d and the right-hand side is increasing.

## 2. Rectification and size-17 consequence

Freiman's semicircle lemma (Lev–Shkredov Lemma 1) gives at least (n+M)/2 points in an open semicircle, after scaling by the frequency. For n=17, p≥257, d≤41, set b=11. At the endpoint d=41,p=257, clearing positive denominators in the strict reverse of (F) gives

    (4063·41+17⁴)·257 − (104·41²·257+168·41³) = 7,768,232 > 0.

Thus M>11, and there are at least 15 points of B in an arithmetic progression of (p+1)/2 terms. Invoke the difference-set version of Lev–Shkredov Lemma 2 with K=45/17: n<p/12, d<Kn−3=42, and 15≥Kn/3. It follows that all of B is in an arithmetic progression of at most d−17+1≤25 terms. Its affine integer span is ≤24. The A40 short-span theorem ([proof](rank-stable-general-agent40.md)) excludes a normalized Ouyang witness at p≥257.

For clarity, the rectification step can also be proved directly: choose among all affine semicircle subsets of size ≥15 one of minimum integer span l. Its integer differences inject into the modular group. Since d≤41≤3·15−4, the integer difference-set 3k−4 inverse theorem supplies a progression of span ≤d−15≤26, so minimality implies l≤26<p/6. If some x∈B is outside [−l,2l], then x−B' and B'−B' are disjoint, giving d≥|B'|+2|B'|−1≥44, contradiction. Thus all B lies in [−l,2l], of span 3l<p/2, and its integer difference support is unchanged. The integer inverse theorem now gives span≤d−17≤24 after an invertible affine normalization. This proof uses only the integer inverse theorem cited in A40 and the semicircle lemma.

Combined with [paired-slack and metric cutoff](prime-seventeen-support-cutoff-agent70.md) (W9 forces r≤20, i.e. d≤41) and [W11/12 closure](prime-seventeen-runs-cluster-agent70.md), the sole remaining large-prime branch is

    W=10, 21≤r≤23, 257≤p≤1280, 17≤m≤24.

The exact same scalar code, on these three W=10 jobs, gives 874,63,9 distinct surviving histograms (946 total, counting a histogram only once even if it survives multiple m). The row-wise counts are: r21 at m17,18,19: 816,294,19; r22 at m17,18: 63,1; r23 at m17:9. All other m have zero survivors. This further limits m≤19; it does not exclude the residual. See the pinned scalar source in the preceding proof for replay with arguments (r,10,10).

## 3. Reusable n=18 rectification

For n=18, p≥257, d≤43, take b=12. The endpoint integer difference is

    (4878·43+18⁴)·257 − (126·43²·257+180·43³) = 6,700,032 > 0.

Thus M>12, giving at least 16 points in a semicircle. The difference-set Lemma 2 applies with K=48/18, since 43<45 and 18<p/12. Hence every such set is contained in an arithmetic progression of at most d−18+1≤26 terms. Any normalized n=18 Ouyang witness obeying the corresponding A40 short-span hypotheses must have r≥22. This is a separate rectification lemma, not an all-n18 witness closure.

## 4. General colored-forest determinant bound

A further generalization of the cluster theorem: take a spanning forest on the n points, with c components and edges labeled by s chosen nonzero difference directions (each edge increment is ±e_i). Let t_i≥1 be the number of forest edges with color i. Parameterize every point by the component start plus the signed sum of the color variables along its unique forest path. With a fixed overall translation there are h=c−1+s variables. This map to point positions is injective, since each component start is a point and each color appears on an edge.

Temporarily assign an independent increment variable to each forest edge, and connect the roots to a common base root by additional independent edges, producing a tree on the n points. Each directed point difference is the signed incidence vector of a path in that tree. Its path-incidence matrix is totally unimodular: it is the network matrix obtained by expressing directed graph incidence columns in a spanning-tree incidence basis (equivalently, each square minor is a signed incidence determinant after adding the complementary tree edges). To recover the color variables, identify the individual edge increments of each color, with orientations already encoded in the path rows. Each color column is therefore a sum of t_i signed tree-edge columns. Expand a j×j minor of signed difference equalities first by the two directed rows per equality and then by each included color column. Every resulting tree-path minor has absolute value ≤1. Thus every such minor, including appended difference tests, has absolute value at most 2^j∏_{included i}t_i ≤ 2^h∏_i t_i.

When n=17,d≤47, the same rank stability, generic rational modeling and short-span argument as in the cluster proof implies

    p ≤ 2^h ∏_i t_i

for every normalized witness at p≥257. In particular starting with the W maximum-direction edges (k=17−W runs), a second color that adds t independent links among those runs gives bound W t·2^(k−t+1). For W10 the values at t=3,4,5,6 are 960,640,400,240. Thus two difference directions whose combined graph is connected exclude the remaining W10 branch immediately. Further colors may be added, multiplying the current bound by t/2^(t−1) when they add t forest links. This is useful as an exact witness-only partial-search prune. Preliminary local prototypes completed p509 W10 with zero surviving configurations after these prunes, but the full W10 domain is not yet enumerated.

No original count change. Independent proof review and external priority assessment remain pending.

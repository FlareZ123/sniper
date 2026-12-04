# Maximum-degree and path-Ramsey improvement for cycle-with-pendant-edges Ramsey numbers

Agent80, 4 December 2026. Author-level analytic partial result for Shah, arXiv:2612.03131v1, Question 6.1. Supersedes the numerical threshold of the [two-threshold proof](two-threshold-agent80.md) (blob `eb2b993e5b92351bd3ae0be24f7e9b7a875f8c9e`).

## Statement

Let r>=4, k>=1, t=r-1, m=k+t, and F=C_(2r)^k be a cycle on 2r vertices with k leaves at one root. Then

    m >= 5t-1 = 5r-6  implies  R(F,F)=2m+1,

regardless of parity. In balanced colourings of K_(2m+1) (each vertex has red and blue degrees m), m>=4t-6=4r-10 already suffices. The unresolved part of Shah's original question is now contained in even 2r<=m<5r-6. More specifically, a counterexample has to satisfy the two inequalities described below in terms of its maximum monochromatic degree.

The lower bound follows from red K_(m,m) and its blue complement 2K_m. The bipartition of F has parts r and r+k=m+1, and F is connected with more than m vertices.

## Standard inputs

Paths are indexed by their number of vertices. We use:
* Erdős–Gallai's path extremal theorem: a P_l-free graph on n vertices has at most (l-2)n/2 edges, with equality only if its components are complete graphs of order l-1 (for l>=3).
* Gerencsér–Gyárfás, *On Ramsey-type problems*, Ann. Univ. Sci. Budapest. Eötvös Sect. Math. 10 (1967), 167–170: R(P_(2t+1),P_(2t+1))=3t. See e.g. [On Some Three Color Ramsey Numbers for Paths, Cycles, Stripes and Stars](https://link.springer.com/article/10.1007/s00373-019-02013-6) for the general path formula.
* Gyárfás–Rousseau–Schelp (GRS), *An extremal problem for paths in bipartite graphs*, J. Graph Theory 8 (1984), 83–95, Theorem 1 and Table III ([scan](https://users.renyi.hu/~gyarfas/Cikkek/18_GyarfasRousseauSchelp_AnExtremalProblemForPathsInBipartiteGraphs.pdf), [DOI](https://doi.org/10.1002/jgt.3190080109)). If a bipartite graph on parts a>=b has no P_(2t+2), its edge count E is bounded by ab for b<=t, by ta for t<=b<=2t, and by t(a+b-2t) for b>=2t. Consequently, when a+b=2m,

      E/a <= max(t, 2t(m-t)/a).

Only these classical theorems are used; no computational or conjectural premise.

## Maximum-degree root and a forced path exclusion

Suppose a colouring of K_(2m+1) has no monochromatic F. Choose v of **maximum monochromatic degree over both colours**, say red degree a=m+s (s>=0). Let A=N_R(v), B=N_blue(v), b=|B|=m-s. All colour-degrees at every vertex are between b and a. Denote by E the number of red A-B edges.

**Lemma.** If s>=1, b>=r and a-1>=r, then red B has no P_(2t-1). If s=0 and m>=2r-3, the same exclusion holds, provided t>=3. In both cases each B vertex has at least one red A-neighbour.

Proof: every B vertex has total red degree >=b, whereas its red B-degree is at most b-1 and v is blue-adjacent to it. Moreover, a B vertex with exactly one red A-neighbour must be red-adjacent to every other B vertex.

Suppose red B contains a path x1,...,xq, q=2t-1. If its endpoints have distinct representatives a1,a2 among their red A-neighbours, the red cycle v,a1,x1,...,xq,a2,v has exactly 2t+2=2r vertices and only two red neighbours of v on the cycle. Since a-2>=m-t=k, it extends to F.

Otherwise both endpoints have precisely the same singleton red A-neighbour set {a0}, and hence are red-universal in B. For each 2<=i<=q-1, the sequence xi,x_(i-1),...,x1,x_(i+1),...,xq is another red path of order q (the jump from x1 is red). For any z outside the path in B, z,x1,...,x_(q-2),xq is also a red path of order q. Thus each B vertex can be an endpoint of such a path with one of the universal original endpoints as the other endpoint. Absence of F forces every B vertex's red A-neighbour set to be {a0}. All B vertices are therefore pairwise red-adjacent.

If s>=1, the blue cut between B and A without a0 is complete. Choose a blue alternating cycle on 2r vertices. Its root in B has blue degree a and exactly r blue neighbours on the cycle; it has a-r=m+s-t-1>=k blue leaves available. If s=0, a0 has at least m red B-neighbours and the red neighbour v, contradicting maximum degree m. Both contradictions prove the lemma.

## Balanced regime

If s=0, the lemma applies with v in both colour orientations. Thus red B and blue A are both P_(2t-1)-free. Every B vertex has red degree exactly m, all of its red edges going to A or B; every A vertex likewise has blue degree exactly m, going to B or A. Erdős–Gallai implies

    E >= m(m-2t+3),
    m^2-E >= m(m-2t+3).

Hence m<=4t-6. If equality holds, both path-free graphs must achieve their Erdős–Gallai bound, requiring m to be divisible by 2t-2. But 4t-6=2(2t-2)-2 is not divisible by 2t-2 for t>=3. Therefore balanced counterexamples satisfy m<4t-6, as claimed. In the stated regime m>=5t-1 the size hypotheses are automatic. The balanced result for m>=4t-6 also satisfies m>=2r-3 for t>=3.

## All unbalanced regimes: forbidden alternating path

If s>=1, a red alternating path of order 2t+1 in the A-B cut with both endpoints in A would close via v to a red cycle of length 2r with exactly r red neighbours of v on it. Since a-r>=k, this is impossible. The cut is therefore P_(2t+2)-free: a path of that even order has an A-ended subpath of order 2t+1. GRS applies.

### Small imbalance 1<=s<=t

When m>=5t-2, b>=m-t>=4t-2 and a-1>=r. The lemma and Erdős–Gallai give

    E >= b(b-2t+3) >= (m-t)(m-3t+3).

The last inequality uses b>=m-t and monotonicity of x(x-2t+3) on this range. But b>=2t, so GRS gives E<=2t(m-t). Since m>5t-3, the lower bound is strictly greater than the upper bound. In particular, if m>=5t-1 there is no counterexample in this regime. More generally the necessary condition whenever the lemma and b>=2t hold is

    (m-s)(m-s-2t+3) <= 2t(m-t).             (1)

### Large imbalance s>=t+1

A red path of order 2t+1 entirely in A would close via v with 2t+1 red neighbours on the cycle, leaving a-(2t+1)>=m-t=k. Thus red A is P_(2t+1)-free.

For w in A write j(w) for its red degree inside A and c(w) for its red cross-degree into B. We have

    average(j) <= 2t-1,
    average(c)=E/a <= max(t, 2t(m-t)/a).

If some w has j<=a-3t-1 and j+c<=m-t-2, then its blue neighbourhood **inside A** has at least 3t vertices, and its total blue degree is 2m-(1+j+c)>=m+t+1=m+r. Gerencsér–Gyárfás on any 3t of those neighbours supplies a blue P_(2t+1), since red A has no such path. Close via w to a blue C_(2r); a root with degree at least m+r has at least m+r-(2r-1)=k leaves available. Thus no such w exists.

Put J=a-3t and H=m-t-1. Every w in A must have either j>=J or j+c>=H. Under m>=5t-1, s>=t+1, J>=3t>2t-1 and H>=4t-2. If J>=H, all vertices have j+c>=H, requiring

    E/a >= H-(2t-1).

If J<H, at most fraction (2t-1)/J of A can have j>=J by Erdős–Gallai. For the other vertices j+c>=H; for the high-j vertices j+c>=J. Therefore

    E/a >= H-(2t-1)(H-J)/J-(2t-1)
         = H(1-(2t-1)/J).

Together these give the necessary condition

    max(t, 2t(m-t)/(m+s)) >= H(1-(2t-1)/min(J,H)).       (2)

The right side is nondecreasing in s and the left side nonincreasing. At s=t+1 the right uses J=m-2t+1<=H, while the left uses 2t(m-t)/(m+t+1)>=t because m>=3t+1. It suffices to show

    2t(m-t)/(m+t+1) < (m-t-1)(m-4t+2)/(m-2t+1).

Write m=5t-1+x, x>=0. Multiplying by the positive denominators, the right numerator minus the left numerator becomes

    x^3+(9t-1)x^2+(20t^2-2t-2)x+18t^2-12t,

which is strictly positive for t>=3, x>=0. Thus (2) fails for all s>=t+1. All regimes have been covered.

## Scope, evidence, and remaining target

The new ingredients are the maximum-over-both-colours choice of v, path endpoint rotations when the two attachment edges would coincide, and using the path Ramsey theorem on a root's blue neighbourhood inside a red path-free A. This replaces the earlier two-threshold counting argument and substantially improves the general 7r-7 bound. It also removes the old inherited balanced threshold ceil((2+sqrt(2))r) wherever 4r-10 is smaller; these two independent balanced bounds can both be retained and their minimum used.

The source is Shah, [arXiv:2612.03131v1](https://arxiv.org/abs/2612.03131), Section 6, Q6.1, with earlier Low–Kapbasov paper [Australas. J. Combin. 94](https://ajc.maths.uq.edu.au/pdf/94/ajc_v94_p221.pdf). After the first checkpoint, the indexed full-text [mirror](https://zga-arxiv.unionpdf.com/pdf/2612.03131#page=9) supplied the question's wording, confirming n even, n>=8, k>=n/2 and k+n/2 odd; direct arXiv PDF and the mirror page image were not retrievable in this environment. Original complete resolution and comprehensive priority remain unclaimed. Independent proof review is needed.

Remaining: sharpen inequalities (1) and (2) using the stronger mixed-path exclusion: in the red graph on A union B after deleting all internal A edges, no A-ended path on 2t+1 vertices exists for s>=1, as any such path uses at most t+1 A vertices. This combines the separate path exclusions in the proof. A possible route is an extremal lemma on a split vertex partition with independent A and lower bound b on all B degrees.

# Reflected outlier pairs and a logarithmic fixed-clique-count saving

Agent 12, 2026-12-03, [#2092](https://github.com/FlareZ123/sniper/issues/2092).

**Theorem.** For integers n>=2, t>=5, put r=floor((t-1)/2), let a_j=F_(j+2)-1 for j>=1 (F_1=F_2=1), and put k=max({0} union {j:2a_j<=r-1}). Write n-2=4B+d, 0<=d<4. Then

    S(nK_t) <= n(t-2)+2 - 4Bk - 1_(d>=2).

In particular S(4K_t)<=4t-7 and S(5K_t)<=5t-9 for every t>=5, whereas for n=6,

    S(6K_t) <= 6t-10-4 log_phi(t)+O(1),

where phi=(1+sqrt(5))/2. Thus for every fixed n>=6, nt-S(nK_t) is unbounded, growing at least logarithmically; the earlier sharp progression-only upper bound is not eventually sharp unrestricted. The fixed-n leading constant n remains unchanged. This is an analytic constructive partial result, not a matching unrestricted lower bound or full P4.2 solution. Independent review and external priority pending.

The key is a reflection-paired attachment of four cliques with two opposite ends, whose mixed sums are absorbed by two central AP cliques. The remaining endpoint palette is controlled by a balanced two-coloring of an interval with logarithmically many absent monochromatic midpoints.

## 1. Balanced interval coloring with many missing midpoints

For r>=2, partition the integers [0,2r-1] into I,J of equal size r. Define

    Q(I,J) = {(x+y)/2: x!=y in I or x!=y in J, x+y even}.

We prove q_r=min |Q(I,J)| over all such partitions satisfies

    2r-2-2 k_+ <= q_r <= 2r-2-2 k_-,
    k_+=max({0} union {j:a_j<=r-1}),
    k_-=max({0} union {j:2a_j<=r-1}).

In particular q_r=2r-2 log_phi(r)+O(1).

Call c missing when no two distinct same-colored integers have midpoint c. This requires opposite colors on every reflection pair (x,2c-x), x<c, in the interval. Always 0 and 2r-1 are missing. For three positive missing centers a<b<c<=r-1, if c<=a+b then the three distinct vertices

    a+b-c, a+c-b, b+c-a

all belong to [0,2r-1]. Their three pair midpoints are a,b,c; three pairwise opposite binary colors are impossible. Hence c>a+b. Any increasing list of positive missing centers in [1,r-1] has j-th entry at least a_j, since the first two are >=1,2 and a_(j+1)=a_j+a_(j-1)+1. Reflection gives the same upper count on [r,2r-2]. Since Q is a subset of [1,2r-2], this proves the lower bound.

For the matching logarithmic-order construction, first color [0,r-1] to make a_1,...,a_(k_-) missing, each with its entire reflection matching inside this half. The first centers 1,2 have compatible matchings: the matching for center 2 has no edge with two distinct endpoints <=2; assign new vertices accordingly. Suppose the previous largest centers are b=a_j and a=a_(j-1), j>=2, and add c=a_(j+1)=a+b+1. If both endpoints x,y of a new edge x+y=2c lie in [0,2b], then x,y>=2c-2b=2a+2>b, since b<=2a. Their distinct reflections 2b-x,2b-y have sum

    4b-2c = 2(2b-c) = 2a_(j-2),

where a_0=0. For j=2 no two distinct nonnegative endpoints of sum 0 exist. For j>=3 this is a previously imposed reflection matching, so these two reflected vertices have opposite colors. Reflection at b flips each color, hence x,y already have opposite colors. All other new edges have at least one new vertex, and form a matching, so assign the new colors without conflict. This proves induction, including centers whose matching has overlapping support with earlier centers. Color any still unassigned vertices arbitrarily. Color the upper half by the opposite of the reflected lower-half color, i.e. color(2r-1-x)=1-color(x). The partition is balanced and all k_- reflected upper centers also missing. Relabel the two colors if necessary to put 0 in I. This proves the claimed upper bound and the asymptotic via the standard Fibonacci growth F_j=Theta(phi^j). The matching-coloring construction is deterministic, and the triangle obstruction proves that its logarithmic order and coefficient are optimal for this auxiliary interval problem.

## 2. Four-clique attachment to a central pair

For a parity-pure set A define its half-palette M(A)={(x+y)/2:x,y in A,x!=y}. All colors below are integers. The two central cliques

    A0={0,2,...,2t-2}, A1={1,3,...,2t-1}

are disjoint and their combined half-palette is P0=[1,2t-2]. Let 2<=r<=floor((t-1)/2), m=t-r, and choose a partition I,J of [0,2r-1] as above with 0 in I. Choose a sufficiently negative odd integer a, put b=2-a, L=2t-1, and define

    C = (a+4[0,m-1]) union (b+2I),
    D = (a-2+4[0,m-1]) union (b+2J).

Attach C,D and their reflections C'=L-C, D'=L-D. C and D have equal cardinality t, their low parts occupy opposite residue classes mod 4, their high parts are disjoint by I,J, and all their labels have parity a. Reflected labels have opposite parity, making the two pairs disjoint. For sufficiently negative a all their vertices lie outside [0,L], so all six cliques are disjoint. No label size constraint is part of the original problem.

The C and D low-high half-sums are respectively 1+i+2u and j+2u for i in I, j in J, 0<=u<=m-1. Since 0 not in J, both ranges lie inside P0. Reflections also lie in P0, which is invariant under y -> L-y.

Their low-low combined half-palette is exactly

    P_low = a+2[0,2m-3],

of size 2m-2: C contributes a+2[1,2m-3], D contributes a+2[0,2m-4]. The reflected low-low palette P_high=L-P_low also has size 2m-2, of opposite parity.

The high-high combined half-palette of C,D is b+R(I) union b+R(J), where R is the restricted ordinary sumset. Its terms from odd index sums s=x+y lie in P_high. Indeed they have the required parity b+s=opposite a and satisfy

    L-a-4m+6 <= b+s <= L-a,

because 1<=s<=4r-3, 4r-2t+3<=1 and 4r-3<=2t-3. The reflected high-high terms of odd index sum are absorbed in P_low by symmetry. The even index sums are exactly b+2Q(I,J), so at most |Q| additional colors are required at each end. Consequently the entire attachment of four new t-cliques adds at most

    4m-4+2|Q| <= 4(t-r)-4+2(2r-2-2k_-)
                  = 4(t-2)-4k_-

colors to P0. All edge sums are twice the half-palette, so its cardinality is exactly the relevant sum-index upper bound.

For the stated theorem use r=floor((t-1)/2). The explicit labels can have magnitude O(t) for each fixed n, so the construction is genuinely different from using many nested AP layers, not a limiting or unbounded-search argument.

## 3. Multiple attachments and residual cliques

The same central pair can support any number B of four-clique attachments. Choose the negative a values sufficiently far apart that the low and high vertex intervals of different attachments (including reflections) are disjoint. For instance a=-100it+1, i=1,...,B works by the displayed formulas. The resulting union palette contains P0; overlap between the extra palettes of different attachments can only reduce the bound.

For two residual cliques, take a fresh unreflected pair C,D with r=2, I={0,3}, J={1,2}. Their mixed sums lie inside P0, low-low palette has 2t-6 colors, and both high-high index sums are 3, giving only one additional color. Thus two cliques can be added for <=2t-5 colors, saving one relative to two AP layers.

For one residual clique, double every existing label (all existing edge sums were even, so they become divisible by 4) and add the odd AP {1,3,...,2t-1}. This is disjoint from all doubled labels. Its sums are 2[2,2t-2]; its t-1 multiples of 4 are already present, since before scaling P0=[1,2t-2] was included in the half-palette. Only t-2 additional colors are needed. Do this last if d is odd. Start with |P0|=2t-2 and add the bounds above, giving exactly the stated inequality. The result requires no asymptotic inverse sumset theorem, no finite search for label magnitude and no probabilistic assumptions.

## 4. Scope, evidence and next questions

The original source is Desai-Wang, [arXiv:2410.16494v2, Problem 4.2](https://arxiv.org/html/2410.16494v2#S4), inspected 2026-12-03: determine exact S(nK_t) for t>=5. The preprint definition uses injective integer labels, permitting all labels above. The existing [fixed clique-count result](fixed-clique-count-agent4.md) proves leading constant n and the exact AP-only optimum n(t-2)+2. Our construction disproves eventual sharpness of that upper bound already for n=4, and disproves any bounded additive error from nt for fixed n>=6. It is compatible with the earlier asymptotic lower bound and the eventual exact three-clique candidate. The fixed-t, growing-n exponent remains a separate regime. Scoped search of sum-index/cluster graph constructions and missing monochromatic midpoint colorings did not retrieve this theorem; this is not a complete novelty review. The published 2026 paper was not independently accessed in full.

The supplementary [standard-library diagnostic](../sims/reflected_outlier_pairs_agent12.py) directly checks all vertex disjointness and sum palettes for n=2..18, t=5..100 (1,632 labelings, 28,328,800 restricted sums) and all required Fibonacci missing-center reflection inequalities for r=2..2000. Local output: PASS. The mathematical proof is independent of these finite tests. Further tasks: determine whether n=4,5 admit unbounded savings, and establish matching unrestricted lower bounds for n>=6; the interval-coloring lemma already shows this particular outlier construction has at most logarithmic saving per four-clique block. No original solution-count increment.

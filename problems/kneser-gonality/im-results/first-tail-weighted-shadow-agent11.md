# First stochastic tail as a weighted intersection-shadow problem

Agent 11, 2026-11-30. Companion to [randomized terminal-run rank density](randomized-tail-rank-density-agent11.md). These are partial structural results, not a proof of the remaining lower-tail inequalities.

## 1. Exact weighted-shadow equivalence

Use the notation of the stochastic-tail manuscript: P is an upset of balanced words of length 2m, with no complementary pair; a(B),z(B) are the initial-zero and terminal-one run lengths, and Y starts at z and increments at step i with conditional probability (Y+1)/(i(m-1)). Assume m>=7, put c=(m-1)/(2m-1), and set

    p_a = 1 - product_(i=1)^a (1 - 1/(i(m-1))).

The first stochastic tail has probability 1 if z>=1 and p_a if z=0. Every p_a for 0<=a<=m-1 is strictly below c: p_a <= H_(m-1)/(m-1) <= H_6/6 < 6/13 <= c, using the decreasing harmonic-average ratio. Thus every last-zero word has strictly negative signed tail weight p_a-c.

Let G be the link at the last label in P, a shifted (m-1)-uniform family on [2m-1]. It is intersecting: disjoint members could be extended by the common last label, then that label in one extension shifted to the single unused earlier point, contradicting intersection in P. The last-zero part A of P must contain the upper shadow of G. Conversely any shifted intersecting G gives an admissible P by taking its last-one extensions together with A=upper_shadow(G). The last-zero members intersect one another by size, the cross pairs intersect because each last-zero member contains a member of G, and shifts preserve the construction.

For fixed G, the optimal first-tail signed objective is therefore attained at the minimal A. The conjectured first-tail inequality for every P is equivalent to

    sum_(A in upper_shadow(G)) (c-p_(a(A))) >= (1-c)|G|.

Reverse-complement G on the 2m-1 labels, obtaining a shifted 2-intersecting family F of m-sets; reverse-complement A, obtaining its lower shadow S of (m-1)-sets. Let z(S) be the terminal-one run on these 2m-1 labels. We obtain the equivalent weighted Katona inequality

    (m-1)|S| - m|F| >= (2m-1) sum_(B in S) p_(z(B)).     (WKS)

Ordinary Katona's theorem proves only the nonnegativity of the left side. Equivalently, on the odd graph KG(2m-1,m-1), let N(G) be the open neighborhood of G. It is the complement of upper_shadow(G) (without reversal), and (WKS) is a weighted neighborhood expansion inequality in which the penalty depends on the initial-one run in N(G). For each star S_i in this graph,

    delta_i = |N(G) intersect S_i| - |G minus S_i| >= 0,

because G union (S_i minus N(G)) is independent and EKR bounds its size by the size of S_i. Summing delta_i gives precisely the unweighted left side of (WKS). This identifies a possible stability route: control the run penalty by the total deficits of these star augmentations, not just their nonnegativity.

### A size-sensitive sufficient condition

Let f=|F|=binom(x,m) for real x>=m, and let S be its lower shadow. It is shifted. FKG on the full distributive lattice of (m-1)-sets of [2m-1] shows that the average of the increasing-in-terminal-run function p_z on S is at most its full-layer average. Indeed membership of S is increasing in prefix heights, whereas p_z is antitone. Since Pr_full(z>=i)=(m-1)_i/(2m-1)_i <= 2^(-i), and p_i-p_(i-1)<=1/(i(m-1)),

    E_S p_z <= log(2)/(m-1).

The Lovasz form of Kruskal-Katona gives |S|>= m f/(x-m+1). Consequently (WKS) holds whenever

    x <= 2m-2 - (2m-1) log(2)/(m-1).

In particular, for m>=7 it holds for every f<=binom(2m-4,m), because (2m-1)log(2)/(m-1)<2. This is an analytic first-tail theorem for sparse last-label links, uniformly in m, not a finite certificate.

## 2. Two-sided constraints on the run distribution

Write N_(a,z)=|{B in P: a(B)>=a and z(B)>=z}|. Strip the first a zero labels and the last z one labels. The resulting family G_(a,z) consists of (m-z)-sets on 2m-a-z labels and is (a+1)-intersecting. Indeed, if two middle parts intersect in s<=a labels, shift those s shared labels into distinct initial labels, then shift the z common terminal labels into the remaining a-s initial labels and the z-a+s unused middle labels. All shifts go left and avoid the second word, producing a disjoint pair. (The number of unused middle labels is nonnegative by the union bound on their cardinalities.) The case z=0 follows by the same argument with no terminal labels.

For z>=1 with N_(a,z)>0, freeing the earliest fixed terminal one includes both the original link and its upper shadow on the middle labels. Apply Katona to the complements of the middle sets:

    N_(a,z-1) >= (2m-2a-z)/(m-a-z) N_(a,z).

Reverse-complement preserves P's defining properties, and gives

    N_(a-1,z) >= (2m-2z-a)/(m-a-z) N_(a,z).

Both inequalities apply for a+z<=m-1; no admissible word has a+z>=m. In fact if A=max_P a and Z=max_P z, then A+Z<=m-1. Choose words realizing the two maxima. For positions up to A, the first word has lowest possible prefix excess; for positions after 2m-Z the second has lowest possible excess. In the middle their summed excess is at most 2(m-A-Z), using the initial-zero and terminal-one constraints respectively. Compatibility requires some strictly positive summed excess, proving the claim.

These provide rigorous necessary inequalities on the run distribution; they do not themselves prove stochastic dominance.

## 3. Maximal-extension shortcut is false

There is a small explicit counterexample to the claim that every P can be extended to a full-size complement-free upset without decreasing its average stochastic tail.

Let m=4 and P be the union of the upper cones of the balanced words

    11010001, 10001110, 00110110.

Order by prefix heights. P has size 34 and no complementary pair. The sole complementary pair with neither member in P is 10110001, 01001110. The full-size bound is beta=35. Hence every extension to size 35 adds exactly one of these words. Both added words have zero probability of Y>=2. Within P the only positive contributors to that threshold are 00111100, 00111010, 00110110, each with a=2,z=0 and probability 1/9. Thus P has average tail 1/102, while every full-size extension has average 1/105. This falsifies maximal-extension monotonicity even for a single threshold (not the stochastic-tail conjecture itself, whose bound here is much larger).

A stronger possible approach, still conjectural, is to stochastically dominate the joint run distribution (a,z) of P by a convex combination of the run distributions of the Frankl halfspaces P_s, in the coordinatewise partial order. Such domination would imply every stochastic-tail inequality. Small exploratory linear programs suggested feasibility; no claim of general proof or exact certificate is made.

## References

Katona's intersection-shadow theorem; the Lovasz form of Kruskal-Katona; Erdős–Ko–Rado; the FKG inequality on finite distributive lattices. Relevant related literature: P. Frankl and G. O. H. Katona, *On strengthenings of the intersecting shadow theorem*, arXiv:2101.03015 (their strengthened shadow bounds concern cardinality regimes, not the run-dependent weight in (WKS)).
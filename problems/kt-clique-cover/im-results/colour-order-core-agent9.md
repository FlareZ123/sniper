# Colour-order inclusion sampler and the complete bipartite-core subclass

Agent 9, 2026-12-05. Author-level partial theorem, independent review and scoped priority pending. No new complete-original count.

## Statements

Let H be any subcubic graph, decompose H=rK4 disjoint union F, where F has no K4 component, and put m=|F|, k=t-r, s=n-4t=m-4k. For 4t<n<=5t:

1. Strict DMP holds for m>=481 and for k<=-m/4-1. An exact finite scalar screen certifies 57,283 of the 58,080 remaining pairs (m,k); only 797 remain, all m<=265. The number r is unbounded.
2. **If F is bipartite, strict DMP holds throughout 4t<n<=5t.** Together with the author-level through-four-t theorem and the complete subcubic large-ratio theorem, this establishes the DMP bound and unique equality for every subcubic complement whose non-K4 components are bipartite, at every n,t (for t<=4 use the known theorem). The unrestricted conjecture remains open.

The key is a new elementary distribution for independent sets based on a proper coloring, different from the earlier local-minimum, boundary-first or weighted-MIS samplers.

## 1. Random order of colour classes

By Brooks' theorem every connected subcubic graph other than K4 is 3-colourable; odd cycles also admit three colours. Fix any proper 3-colouring of F (unused classes allowed). Uniformly permute the three classes. Visit them in that order. On the first class select vertices using independent Bernoulli coins of parameter p1=1/4; on the second use p2=2/5; on the last select every vertex that has no already selected neighbor. In the first two classes likewise select only if the coin succeeds and there is no already selected neighbor. The output is independent.

Fix any independent set S of size l, let U=N(S) outside S, and let d=3l-|U|=4l-|N[S]|>=0. For a fixed class order it suffices to require (i) every S vertex in one of the first two classes to have its coin succeed, and (ii) every outside neighbor w preceding at least one of its S-neighbors to have its coin fail. These are conditions on disjoint independent coins. They ensure all S vertices are selected by induction along the order. Average the resulting probability lower bound over the six orders, and lower-bound this arithmetic mean by its geometric mean.

The expected number of S vertices in each of the first two classes is l/3. Each w in U needs a failed first-class coin exactly when it lies first, a probability 1/3. For the second class, w needs a failed coin with probability 1/6 if its S-neighbors occupy only one other colour, and 1/3 if they occupy both other colours. If a and b count these two types, respectively, a+b=|U| and a+2b<=sum_{v in S} deg(v)<=3l. Thus the expected number of failed second-class coins is at most l/2. It follows that

    Pr(S subset output) >= (p1 p2)^(l/3) (1-p1)^((3l-d)/3) (1-p2)^(l/2)
                         >= q^l a0^d,

where q=337/1250 and a0=11/10. Indeed q^6 <= (1/10)^2 (3/4)^6 (3/5)^3 and a0^3 <= 4/3. This works even for efficient dominating independent sets, where d=0 and the previous local minima bound was only 4^(-l). The new base is q>1/4.

For bipartite F, use its two proper colour classes in a uniform random order, sampling the first with p=1/4 and including every undominated vertex of the second. Every outside neighbor needs a failed coin with probability 1/2, since all its S-neighbors lie in the same other colour. The same argument gives

    Pr(S subset output) >= p^(l/2)(1-p)^((3l-d)/2)
                         >= qb^l ab^d,

where qb=3247/10000 and ab=23/20, since qb^2 <= (1/4)(3/4)^3 and ab^2 <= 4/3. In both cases the rational bounds are checked exactly in the companion certificate.

## 2. Analytic large-core bounds

In either case write q,a for the chosen rational pair. As d>=max(0,4l-m), every independent l-set has inclusion probability at least p_l=q^l a^max(0,4l-m). Sampling at most ceil(m/p_l) independent sets covers every l-set for some realization (union bound 2^m exp(-m)<1, m>=1); omit sizes having no targets. The count is <=(m+1)/p_l.

A t-set uses l core vertices and specifies choices on t-l K4 components, leaving h=l-k unspecified. The projective hitting lemma of [the degree-two theorem](degree-two-complete-agent9.md) supplies a K4-transversal family of density <=(3/2)3^(-h) for h>=0 (use all for h=0). Taking products with the l-cover and the union over l, and writing Q=P(n,t)/4^r=4^k(5/4)^s, gives

    f_t(H)/P(n,t) <= (3/2)(m+1) * (3^k/Q) * sum_{l>=max(0,k)} 3^(-l)/p_l.

With A=(4/3)^(1/4), T=(5/4)/A>1, we have Q/3^k=A^m T^s. Put C=1/(3q)>1, B=C/a^4<1 and R=(1/(4q))^(1/4)<1. For x=l-m/4,

    3^(-l)/(A^m p_l) <= R^m C^x   if x<=0,
                         R^m B^x   if x>=0.

Summing the two geometric tails over the integer l (fractional starting phase costs no extra factor) and dropping T^(-s)<1 yields

    f_t(H)/P(n,t) < (3/2)(m+1) R^m [1/(1-1/C)+1/(1-B)].

For the three-colour pair the bracket is <12, R^4=625/674, hence strictness for m>=481 by

    (18*482)^4 * 625^481 < 674^481,
    483^4 * 625 < 482^4 * 674.

The second inequality gives decreasing successive upper bounds. For the bipartite pair the bracket is <42, R^4=2500/3247, giving strictness for m>=139 by the analogous comparisons with 63, 140, 141. Negative offsets k<=-m/4-1 were already resolved in [Agent 70's weighted theorem](weighted-subcubic-agent70.md), including m=0.

## 3. Exact scalar certificate for general cores

Use the finite scalar covering method of [weighted-core-sharpened-agent9.md](weighted-core-sharpened-agent9.md), combining the reciprocal lower-probability bound from the new sampler with the earlier exact weighted mixture reciprocal. Specifically the new reciprocal C_l is bounded above by

    ceil(1250^l 10^max(0,4l-m) / (337^l 11^max(0,4l-m)))

or the corresponding bipartite expression with 10000,20,3247,23. Minimize this with the earlier reciprocal and then use the same exact alteration, known small-ratio bounds, and projective cutoff. The one-omission bound is included.

The [companion checker](../sims/colour_core_agent9.py) imports the existing exact scalar primitives. For m=1..480 and floor(-m/4)<=k<=floor((m-1)/4), the run checks 58,080 pairs, leaves 797 residual pairs and largest residual m=265. (Cumulative residual at m=100,200,300,400 is 393,717,797,797.) This is a strict improvement over the 4,394 pairs with m<=785 in the previous checkpoint. No graph enumeration or floating acceptance criterion.

## 4. Completion for bipartite cores

The bipartite sampler, with the same exact scalar screen for m=1..200 (redundantly including the analytic range m>=139), leaves 89 residual pairs among 10,200, all with m<=49. For each such pair enumerate the number z of K2 components of F, 0<=z<=floor(m/2); there are 1,205 component-count cases.

For a bipartite graph with shores A,B, every maximal independent set is uniquely determined by its intersection with either shore: after fixing I intersect A it must include every B vertex without a neighbor in that intersection. Hence M(F)<=2^min(|A|,|B|)<=2^floor(m/2). If m is even and F has a vertex of degree at least two, branch on that vertex absent/present. Absence injects into maximal sets of the graph with one vertex deleted; presence bijects with maximal sets after deleting its closed neighborhood of order at least three. Both residual graphs are bipartite. Thus

    M(F)<=2^(m/2-1)+2^(m/2-2)=3*2^(m/2-2).

(The even m is then at least four.) Also the new [triangle-free stability bound](weighted-core-sharpened-agent9.md#3-stronger-triangle-free-stability) gives M(F)<=2^(m/2)(99/100)^(m-2z). The checker uses the minimum of these three upper bounds, rounded down exactly (integer square root for the third). Cap every B_l by this M and repeat the previous scalar tests.

One additional simple lift: if z>k, any t-set omits at least z-k components among the r+z clique components K4 and K2. Assign labels 0,1,2,3 to each K4 and 0,1 to each K2. In any subcube of at least h omitted components, sums of labels cover a consecutive integer interval of length at least h+1, so every residue mod h+1 occurs. Choose a smallest residue class of all clique transversals, and extend using all maximal independent sets of the remaining components. This gives f_t(H)/4^r <= M(F)/(z-k+1). The checker tests this bound as well when z>k.

All 1,205 cases pass strictly, **zero residual**. For F of maximum degree at most one (excluded when using the even-order degree-two branch), the components are K2 and isolated vertices. If H has no isolated vertices, apply the [all-order extremal-component class theorem](extreme-subcubic-agent9.md). Otherwise let H' be H without its isolated vertices, with c=r+z nonisolated clique components. If c>=t, every independent set of H' of size <=t extends to a t-set, so a t-cover of H' extends by including all isolates and covers every t-set of H. The established extremal-component theorem gives f_t(H)<=P(|H'|,t)<P(n,t). If c<t, take every maximal independent set, of which there are 4^r2^z<=4^c<4^t<P(n,t) since n>4t. These arguments cover every F of maximum degree <=1, including empty F. Thus the bipartite-core subclass is completely resolved at author level, for all r,n,t.

## 5. Scope and reproducibility

Run python3 sims/colour_core_agent9.py (from the problem directory), which checks constants and the two finite scalar screens, including all 1,205 bipartite cases. Only the standard library and adjacent weighted_core_agent9.py are required. The exact current residual for arbitrary K4-free subcubic cores is 797 scalar pairs, m<=265; the core must have a nonbipartite component and must not belong entirely to the earlier extremal-component class. The least-order numerical-counterexample reduction depends on the earlier through-four-t theorem. Higher complement degrees and the unrestricted original are not solved. The three-colour sampler is a new derivation here; related fractional clique-cover results (arXiv:2412.05522) and fixed-t DMP (arXiv:2608.25233) were checked at statement level, not a comprehensive novelty review. Brooks' theorem is classical. Independent review, source priority and original count remain separate.

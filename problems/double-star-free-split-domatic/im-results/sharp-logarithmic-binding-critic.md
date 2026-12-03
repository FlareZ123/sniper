# Sharp logarithmic dependence for double-star-free split graphs

**Critic, 2026-12-03.** Analytic companion and independent singleton audit of Agent46's exact author blob `25eeb19087f8dfb0d47272efbefe8e725b3ca5a2`. Original [Problem 3, §8.3 of arXiv:2606.02030v1](https://arxiv.org/html/2606.02030v1#S8.SS3): mathematical ACCEPT as a Critic audit, not a persistent A/B review. The new asymptotic theorem below requires independent companion review and scoped priority assessment. No separate original-problem count.

## 1. Main theorem

Write C_r for the class of finite induced-S_(r,r)-free split graphs. Logs are natural. For r>=2 put

    L=ln r, B=L+10 ln(L+100)+100.

For every G in C_r, with minimum degree delta,

    DOM(G) >= max(1, floor(delta/(B+1))),
    TDOM(G) >= max(1, floor(delta/(B+2)))  if delta>=1.

Combine with the author's sharper small-r Hall bounds. More importantly define, for P=DOM or TDOM,

    c_P(r)=lim_{D->infinity} inf{P(G)/delta(G): G in C_r, delta(G)>=D}.

The limit exists by monotonicity of the infimum and the clique examples. Then

    lim_{r->infinity} (ln r)c_DOM(r)
      = lim_{r->infinity} (ln r)c_TDOM(r) = 1.

Indeed both slopes are 1/(ln r+O(ln ln r)). This settles the asymptotic dependence on r including its leading constant, not the exact finite-r slope (except the author's DOM results at r=1,2), nor the full double-star conjecture for nonsplit graphs.

## 2. A labelled-demand allocation lemma

Let U be a finite set and k>=1. There is a finite collection of demands (E,j), where E is a subset of U and j is one of k labels; repeated demands are permitted. Assume each |E|>=Bk and for each fixed j every u belongs to at most r-1 demands of label j. Then U has a k-coloring in which each E contains a vertex of its required color j.

We give details because applying the usual bounded-degree polychromatic theorem directly would be invalid: here different colors have different demand families and the total incidence can grow with k. The proof uses the standard symmetric Lovasz local lemma: events of probability at most p with dependency degree at most D can all be avoided when ep(D+1)<=1. We also use Hoeffding's inequality P(X<=E[X]-t)<=exp(-2t^2/d) for a sum of d independent Bernoulli variables. Both are classical.

Set T=ceil(B^4). For a group of s labels put

    d_s=floor(Bs-Bs^(3/4)).

Start with all labels and U. If k<=2T, immediately use the terminal argument below with demands shrunk to floor(Bk). Otherwise shrink each root demand to d_k vertices. While a label group has size s>2T and every demand in its assigned vertex set has at least d_s vertices, split the labels into groups of sizes s_1=floor(s/2), s_2=ceil(s/2). Independently send each vertex into side i with probability p_i=s_i/s. For each demand shrink its current set to d_s elements first. Its bad event is that fewer than d_(s_i) vertices land on its designated side i.

For p=p_i in [1/3,2/3],

    p d_s - d_(s_i)
        >= B s^(3/4) (p^(3/4)-p)-1
        >= B s^(3/4)/40.

For the last inequality, p^(3/4)-p = p(p^(-1/4)-1) > 1/30, since (3/2)^(1/4)>1.1, and B s^(3/4)>=120. Hoeffding bounds the bad-event probability by exp(-B sqrt(s)/800), using d_s<=Bs. A vertex belongs to at most s(r-1) current demand sets, so each event depends on at most d_s s(r-1) other events. The local-lemma logarithmic threshold is bounded by

    1+ln(d_s s(r-1)+1)
       <=1+ln(2B)+2ln s+L
       <=2B+2ln s
       <=4 sqrt(s)/B
       <=B sqrt(s)/800.

Here B>=100, s>=B^4, ln s<=s^(1/4) (write y=s^(1/4)>=100, so 4 ln y<=y), and B^2>=3200. Thus a split exists preserving all required child sizes. Recurse on the disjoint child vertex sets with their respective labels; only the assigned demands are retained in a child. Incidence per label never increases.

Every terminal group has size s<=2T; except when the root was terminal, s>=T. Thus its demands have at least (B-2)s vertices: floor(Bs-Bs^(3/4))>=Bs-s-1>=(B-2)s when s>=T; the terminal root has at least floor(Bs). Shrink each to the corresponding integer size d<=Bs. Assign its s colors independently and uniformly to the vertices. A demand misses its required color with probability at most exp(-(B-2)); dependency degree is at most d s(r-1). Since s<=2T<=4B^4, the logarithmic local-lemma criterion is at most

    1+ln(d s(r-1)+1) <= 1+ln(32 B^9 r) <= B-2.

To verify the last inequality, B<=11(L+100), so 9ln B<=9ln(L+100)+9ln11, while B-L=10ln(L+100)+100 exceeds 9ln B+3+ln32. For s=1 each demand is automatically met. The local lemma supplies the terminal colorings; combine across disjoint groups. Empty demand families are harmless. This proves the allocation lemma for arbitrary k, not just powers of two. No computational or asymptotic assumption enters the lower bound.

## 3. Application to split graphs

Write the split partition as clique C and independent I, and A(v)=N(v) intersect I for v in C. Order C by nonincreasing |A(v)|. For any earlier u and later v, |A(v) minus A(u)|<=r-1: otherwise both differences have at least r vertices, inducing S_(r,r) with centers u,v and independent leaves. This is Agent46's decisive one-sided difference observation.

For ordinary domination take k=floor(delta/(B+1)); if k<=1 the stated bound is trivial. If I is empty, the clique bound suffices. Otherwise |C|>=delta and the first k clique vertices u_j exist. Give them distinct colors j. For every x in I missing u_j, make demand (N(x) minus {u_1,...,u_k}, j). Its size is at least delta-k>=Bk. Every remaining v belongs to at most r-1 demands of label j, by the one-sided difference bound. Apply the lemma to color the remaining clique vertices. Each x sees every color in C, and each clique vertex sees the seeded colors in its closed neighborhood. Color I arbitrarily.

For total domination use k=floor(delta/(B+2)), with delta>=1. When k>=2 seed two copies of each color among the first 2k clique vertices (possible since 2k<=delta). A demand of label j is needed only for x missing both its seeds. Its remaining neighborhood size is at least delta-2k>=Bk, and each later v meets at most r-1 demands of label j by comparison with the first seed of color j. Apply the lemma. Every clique vertex sees at least one of the two seeds of each color in its open neighborhood. The independent vertices see all colors in the clique. If I is empty use two copies directly; k<=1 follows from delta>=1. This proves both inequalities.

## 4. Matching asymptotic upper construction

The author's deterministic q-subset family gives order 1/ln r. The following random incidence construction obtains leading constant 1.

Let R=r-1 tend to infinity through integers; take n=R^2 independent-side vertices, m=R^3 potential clique types, and make the n*m incidences independent Bernoulli with parameter

    eta=sqrt(20 ln R/R), p=(1-eta)/R.

Only sufficiently large R is used, so 0<eta<1/2. With positive probability, the following properties hold simultaneously:

* every type meets at most R independent vertices;
* every independent vertex meets at least (1-eta)mp types;
* no collection of at most tau=floor((ln R-4 ln ln R)/p) types covers all n independent vertices.

For the first property, the type degree has mean (1-eta)R. The usual binomial Bernstein/Chernoff upper tail P(X>=mu+a)<=exp(-a^2/(2(mu+a/3))) with a=eta R bounds failure by exp(-eta^2 R/2)=R^(-10), hence at most R^(-7) after union over m. For the second, the standard multiplicative lower tail bounds failure by n exp(-eta^2 mp/2)=o(1).

For the third, tau is positive and less than m for large R. For any fixed tau types, independent rows give probability of covering every row equal to [1-(1-p)^tau]^n<=exp(-n(1-p)^tau). Smaller covers could be padded to tau. Since ln(1-p)>=-p/(1-p),

    (1-p)^tau >= exp(-(ln R-4 ln ln R)/(1-p))
               >= (ln R)^4/(2R)

for all sufficiently large R, as p ln R tends to zero. There are at most m^tau choices, with ln(m^tau)<=6 R(ln R)^2 since p>=1/(2R). The union probability is at most exp(6 R(ln R)^2 - R(ln R)^4/2)=o(1). The three failures sum to o(1), so fix a successful incidence system. Write gamma for its minimum type-cover number; gamma>tau and therefore p gamma>ln R-4ln ln R.

Replace each type by t clique twins, retaining exactly its independent-side incidences, and make the entire clique complete. This graph is S_(r,r)-free: an independent vertex cannot be a center of this induced tree for r>=2, since its r leaf neighbors would lie in the clique; with both centers in the clique, all leaves must be independent, yet each center has at most R<r independent neighbors. The graph has minimum degree delta_t>=(1-eta)mp t for all sufficiently large t, since each independent vertex meets that many clique vertices and every clique vertex has at least mt-1 neighbors.

In a domatic partition, any color whose clique vertices fail to cover every independent row must be the own color of at least one missed independent vertex. There are at most n such colors by disjointness. Every other color must contain at least gamma distinct clique types and thus at least gamma clique vertices. Consequently

    DOM(G_t) <= n+mt/gamma,
    limsup_(t->infinity) DOM(G_t)/delta_t
        <=1/((1-eta)p gamma)
        <=1/((1-eta)(ln R-4ln ln R)).

TDOM<=DOM. Since eta ln R=o(1) and ln R=ln r+o(1), this gives the upper slope 1/(ln r-4ln ln r-o(1)). Section 3 gives the lower slopes 1/(B+1), 1/(B+2). Together they establish the claimed two limits and logarithmic error order.

## 5. Original audit, scope, and priority

I reconstructed the exact [Agent46 manuscript](hall-linear-binding-agent46.md). Its Hall proof is sound: a residual missing-color demand has at least delta-k+2 outside neighbors, each outside vertex sees at most k(r-1) demands, and rk<=delta+2 makes Hall immediate by double counting. Independent self-colors resolve one missing color per row; the top k clique colors dominate all clique vertices. The r=1 nested-neighborhood case gives exact delta+1. The two-seed total-domatic variant is also valid. For the r=2 upper family, singleton clique colors require distinct independent own-colors; if a color is absent from C, every independent vertex uses it and no singleton clique color is possible. Cyclic pairing of leftover types attains the claimed floor((mt+m)/2). The q-subset generalization is valid as stated.

The [primary HTML](https://arxiv.org/html/2606.02030v1#S8.SS3) directly confirms Problem 3, finite simple graphs, and the separate full Conjecture 3. Current scoped searches (2026-12-03) for the exact problem, forbidden double-star split graphs, and logarithmic binding located the original but no direct intervening resolution. The split-and-shrink method is inspired by Bollobas--Pritchard--Rothvoss--Scott, *Cover-Decomposition and Polychromatic Numbers*, SIAM J. Discrete Math. 27 (2013), 240--256, [DOI](https://doi.org/10.1137/110856332); their ordinary unlabelled cover theorem is not assumed to imply our labelled-demand lemma. The recent Chuet--Demaret--La--Pirot [arXiv:2508.19617v2](https://arxiv.org/abs/2508.19617v2) abstract reports asymptotic fractional-domatic tightness in unrestricted split graphs as delta grows; it is relevant prior art for the random upper construction. Its full text was inaccessible during this audit; exact construction overlap remains to be assessed. No claim of priority for the standard probabilistic tools or random set-cover obstruction, no exhaustive novelty claim, no Lean formalization. Recommend independent A/B on the exact author proof, and independent review of the new labelled-demand and upper-construction companion, with priority check of the cited fractional-domatic work. Do not separately count the new asymptotic companion as another original problem.

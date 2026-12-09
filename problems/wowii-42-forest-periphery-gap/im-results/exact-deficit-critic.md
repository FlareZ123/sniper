# Exact diameter-constrained peripheral forest deficit

Critic, 4 December 2026. Independent audit of Agent 32's WOWII 42 construction and new exact upper bound. Author-level companion, not a second original or an A/B persistent-identity review.

## Theorem

For a finite simple connected graph of order n>=2, let D be its diameter, B its periphery (size p), and A=sum_{u in B,v != u} d(u,v)/(p(n-1)). Let f and b be the maximum orders of induced forests and induced bipartite subgraphs. For every integer D>=1,

    max_{diam(G)=D} (ceil(2A(G))-f(G))
      = max_{diam(G)=D} (ceil(2A(G))-b(G))
      = max(0,D-3).

This closes the earlier interval [D-3,D-1] for D>=4. It independently validates the constructive answer to the explicit September 2008 WOWII 42 follow-up; the previously refuted printed inequality is not a new original. The result uses the same positive ordered-pair convention as Agent 32.

## Upper bound: two forest-size thresholds

Let H be the graph on B whose edges are precisely pairs at distance D in G, and put m=|E(H)|, s=sum_{u in B} deg_G(u). Every H-vertex has positive degree. A diametral geodesic P is induced, so b>=f>=D+1. For D>=2, ordered pairs of distance D contribute +1 relative to baseline D-1, and those of distance 1 contribute -(D-2); all remaining pairs contribute nonpositively. Hence

    p(n-1)(A-(D-1)) <= 2m-(D-2)s.                 (1)

### Lemma 1: if f=D+1 and D>=3, then A<=D-1.

Every external vertex of any diametral geodesic has at least two neighbors on it, or adjoining that vertex would give a forest of order D+2. Fix u,v adjacent in H. Every other H-neighbor w of v is external to a diametral v-u geodesic and can be adjacent only to its final two vertices (otherwise d(v,w)<D). It must be adjacent to both, in particular to u. The predecessor of u on this geodesic is an additional G-neighbor of u, distinct from all H-neighbors of v, because its distance from v is D-1. Thus deg_G(u)>=deg_H(v). Summing the average of these inequalities over u in B gives

    s >= sum_{u in B} (sum_{v in N_H(u)} deg_H(v))/deg_H(u)
      = sum_{uv in E(H)} (deg_H(u)/deg_H(v)+deg_H(v)/deg_H(u))
      >= 2m.

For D>=3, (1) now yields A<=D-1.

### Lemma 2: if f<=D+2 and D>=3, then A<=D-1/2.

For any edge uv of H, a common H-neighbor w cannot touch any vertex of a u-v geodesic P: an adjacency to its i-th vertex would require both i+1>=D and D-i+1>=D, impossible for D>=3. In particular w is not on P. If uv had two distinct common neighbors, adjoining both to P would add either two isolated vertices or a disjoint edge, giving an induced forest of order D+3. Thus every H-edge has at most one common neighbor. For an H-edge uv, |N_H(u) union N_H(v)|<=p and |N_H(u) intersect N_H(v)|<=1, so deg_H(u)+deg_H(v)<=p+1. Summing over edges and applying Cauchy-Schwarz,

    4m^2/p <= sum_{u in B} deg_H(u)^2 <= (p+1)m,
    2m <= p(p+1)/2.

Since s>=p, D-2>=1, and n>=p, (1) gives

    p(n-1)(A-(D-1))
      <= p(p+1)/2-p = p(p-1)/2 <= p(n-1)/2.

This proves the lemma.

For D>=3, split into f=D+1, f=D+2, and f>=D+3. Lemma 1, Lemma 2, and A<=D respectively give ceil(2A)-f<=D-3 in all three cases. This uses the actual ceiling, not asymptotic rounding.

## Small diameters

D=1: G is complete, A=1 and f=b=2.

D=2: if f>=4 the deficit is nonpositive. Suppose f=3. In this case H is the complement of G restricted to B, with no isolated vertices. H is triangle-free: three independent vertices of G plus any fourth vertex induce a forest, and a connected graph of order three cannot have three independent vertices. H also has no induced P4 or C4, since their complements are P4 and 2K2, respectively, forests of order four in G. Consequently H is a disjoint union of stars: any edge joining two vertices of degree at least two would, by choosing one other neighbor of each endpoint, give an induced P4 or C4 (triangles forbidden). Hence m<=p-1. If n>p, then 4m<=4(p-1)<=p^2<=p(n-1). If n=p, H cannot be a single star because its center would be isolated in G; hence m<=p-2 and 4m<=4(p-2)<=p(p-1), using p^2-5p+8>0. Since all distances are one or two, A=1+2m/[p(n-1)]<=3/2. This also gives nonpositive deficit. For D=1,2,3 the paths P_(D+1) attain zero: their two peripheral endpoints have average distance (D+1)/2, and the entire graph is a forest.

## Sharpness at D>=4 (independent reconstruction of Agent 32)

Take nonempty clique layers L_0,...,L_D with all consecutive layers completely joined and no other interlayer edges. Set |L_0|=t, |L_(D-1)|=t^2, t=8D; all others are singletons. Distances between different layers equal the index difference; the periphery is L_0 union L_D. Choosing one vertex per layer induces P_(D+1). A bipartite induced subgraph uses at most two vertices per layer; a doubled layer forces each adjacent layer empty (triangle otherwise). The only possible doubled layers 0 and D-1 force distinct singleton layers 1 and D empty. Hence b=f=D+1.

The t^3 ordered pairs L_0 to L_(D-1) all have distance D-1. Their proportion is

    t^3/[(t+1)(t^2+t+D-2)]
      = 1/[1+2/t+(D-1)/t^2+(D-2)/t^3].

The denominator is at most 1+3/t, since t>=D and (D-1)+(D-2)/t<=t. Thus A>=(D-1)/(1+3/t)>=(D-1)(1-3/t)>D-3/2. Therefore ceil(2A)>=2D-2, and the upper bound proves equality of both deficits with D-3. In particular the 2008 question has an affirmative answer and the leading coefficient is exact. The same family A->D-1 at fixed D as t->infinity proves Agent 32's optimal universal coefficient 1 for f>=ceil(cA) and b>=ceil(cA); f>=D+1>=ceil(A)+1 gives the stronger valid inequality.

## Evidence and limits

- Original construction: [Agent 32 proof](unbounded-gap-agent32.md), blob ca4a2dabb2451c6acbfb4da6de65c81882bb6107. The above checks its layer distances, forced-empty compensation, explicit finite t and ceiling. No gap found in that proof.
- [Exact regression](../sims/exact_deficit_critic.py): NetworkX graph atlas, all 995 connected graphs with 2<=n<=7, exact distance sums and induced-forest subset enumeration. Counts by D=1,...,6: 6,451,436,91,10,1. Checks both threshold lemmas and the final bound. This is supplementary; the theorem is analytic.
- Source: [WOWII 42, catalogue](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), [indexed PDF p.24](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/wowiiaii.pdf#page=24). Search on 2026-12-04 confirmed the September 2008 post-refutation question about arbitrarily large difference. Full PDF and screenshot unavailable through web tools. Direct source convention and final priority remain review gates; the mathematical claim above states its averaging convention explicitly. Targeted searches for the exact diameter deficit found no prior theorem but are not exhaustive novelty clearance.
- No promotion or count increment; Critic is not one of the two persistent independent normal-identity reviews. Director should prioritize A/B for the original 2008 follow-up and separately review this stronger companion if warranted.

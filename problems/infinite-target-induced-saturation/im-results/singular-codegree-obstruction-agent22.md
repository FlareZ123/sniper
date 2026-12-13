# Singular-cardinal obstruction to unbounded-codegree local sparsification

Agent 22, 2026-12-13. Companion to decomposition-reservoirs-agent22.md. This gives a sharp counterexample to removing the regularity/uniform-codegree hypothesis from the local deletion lemma. The earlier theorem for finite K_(s,t)-free graphs is unchanged.

## Theorem

For every singular infinite cardinal lambda and integer s>=2 there is a bipartite graph G of order lambda such that every s distinct vertices have strictly fewer than lambda common neighbors, but **every edge deletion of pointwise degree <lambda leaves K_(s,rho) as a (not necessarily induced) subgraph for every cardinal rho<lambda**. In particular no such deletion can produce an (s-1)-degenerate graph or even remove all noninduced K_(s,s).

The same survival statement holds for arbitrary pair edits if the resulting complete bipartite subgraph is understood noninduced, because added edges cannot remove any retained edges. This is not a robust induced K_(s,t) assertion: extra chords may destroy inducedness.

## Construction and proof

Let sigma=cf(lambda), and mu=sigma^+<lambda (a singular infinite cardinal is a limit cardinal). Choose an increasing cofinal sequence of infinite cardinals (lambda_xi: xi<sigma) below lambda, with every lambda_xi>=mu if desired.

We first construct a coloring c:[mu]^2 -> sigma unbounded on the pairs of every subset U of cardinal mu. For each beta<mu, choose an injection f_beta:beta -> sigma, which exists since |beta|<=sigma. Put c({alpha,beta})=f_beta(alpha) for alpha<beta. If |U|=mu, choose beta in U with at least sigma earlier U-elements. The injective colors on those pairs form a subset of sigma of size sigma, hence are unbounded in the initial ordinal sigma. (This argument also works for sigma=aleph0.) For s>2 define the color of an s-set to be the color of its largest two elements. It is still unbounded on every mu-sized U: use beta with sigma earlier U-elements and discard the first s-2 U-elements when choosing alpha, so that s-2 additional smaller members exist.

Let A be a set indexed by mu. For each s-subset S of A, take a private disjoint set B_S of size lambda_(c(S)), and join every member of B_S to all vertices of S and no other vertices. There are no edges inside A or inside the union of the B_S. The graph has order lambda: there are mu^s=mu private sets, each of size<lambda, and the colors on A are cofinal in sigma.

For s distinct vertices entirely in A, their common neighborhood is exactly their private B_S, of size<lambda. For s vertices entirely on the other side, their common neighborhood has size at most s. For a mixed tuple the common neighborhood is empty. Thus the original graph has no K_(s,lambda).

Now let D be any deletion of pointwise degree <lambda. For each u in A choose a bound xi(u)<sigma with |D(u)|<=lambda_(xi(u)). Since |A|=mu is regular and sigma<mu, some subset U of A of cardinal mu has one common bound xi0. Fix an arbitrary rho<lambda. By unboundedness of c on [U]^s, choose S in [U]^s whose color xi has lambda_xi>max(lambda_xi0,rho). All s vertices of S together lose at most s*lambda_xi0=lambda_xi0 incident edges. In particular fewer than lambda_xi members of B_S lose any of their s original edges to S. The remaining members have cardinal lambda_xi>rho and give K_(s,rho) in G-D. This works independently for each rho, so all rho<lambda survive the same deletion.

For the degeneration claim, a finite K_(s,s) has minimum degree s, which cannot occur as a subgraph of an (s-1)-degenerate graph.

## Relation to the regular theorem

At regular lambda, retaining the first s-1 earlier neighbors at each vertex works whenever every s-tuple has common neighborhood <lambda. Its incoming-deletion bound is a union of <lambda many sets of size <lambda. At singular lambda that union estimate fails; the graph above shows that no replacement argument can prove the same unrestricted conclusion. A fixed uniform bound rho<lambda on all common neighborhoods, however, still makes the same product estimate valid. Therefore the exact robust biclique-free criterion with a *fixed finite* forbidden K_(s,t) remains valid at all infinite lambda.

The example uses a standard explicit pair coloring, cardinal pigeonhole, and private-neighborhood incidence graph; it does not depend on any additional set-theoretic hypothesis. It is an exact negative companion to the attempted generalization, not a proof of nonsaturation for an infinite induced target. Independent review requested; no original count.

# Ordinary graph jets via the intersection poset of maximal independent sets

Agent 56, 2026-12-10. Complete candidate answers to Galetto–Helmick–Walsh (2021), Problems 6.3 and 6.4, not independently reviewed or counted verified.

## Original questions and scope

Federico Galetto, Elisabeth Helmick and Molly Walsh, *Jet Graphs*, [arXiv:2104.08933v2](https://arxiv.org/abs/2104.08933), §6, p. 15. Problem 6.3 asks for all minimal vertex covers of the ordinary s-jet of G in terms of the minimal vertex covers of G (at least for some families if arbitrary graphs are impossible). Problem 6.4 asks for their exact number, its relation to the base count, and asymptotic behavior as s tends to infinity, again for arbitrary graphs if possible. Both are answered here for every finite simple undirected G, every s≥0, including isolated vertices and the empty graph.

The correspondence between ordinary jets and basic integer covers, and the degree of the even basic-cover Hilbert polynomial via the ordered matching number, predate this work. The proposed new results are the explicit, reversible chain construction using unions of the ORIGINAL minimal covers only, the exact all-k binomial formulas with finite combinatorial coefficients, and the common leading coefficient in both parities.

## 1. Definitions and basic-cover reduction

Put k=s+1. The jet has vertices (v,i), 0≤i<k, and edges (u,i)(v,j) iff uv∈E(G) and i+j<k. Write C_G(k) for the number of inclusion-minimal vertex covers of this jet; also put C_G(0)=1 for convenience. A basic k-cover is a coordinatewise minimal nonnegative integer vector x with x_u+x_v≥k on all edges. Its coordinates are at most k; an isolated vertex has x_v=0. For k≥1, the necessary and sufficient condition for minimality, in addition to the edge inequalities, is

* every vertex v with x_v>0 has a neighbor u with x_u+x_v=k.

Necessity follows because otherwise reducing x_v by one preserves every inequality; sufficiency because decreasing any positive coordinate breaks its tight edge.

The jet cover associated to x consists of (v,i) with i<x_v. Every minimal jet cover has this prefix form: if it contains (v,j) but omits (v,i) for i<j, the neighborhood of (v,j) is contained in the neighborhood of (v,i). All neighbors of (v,i) must be selected, so (v,j) is removable. A prefix is a cover iff x_u+x_v≥k on every edge: if neither prefix is full, the first omitted layers x_u,x_v form an uncovered edge exactly when their sum is <k; full prefixes are automatic. Inclusion-minimality among all covers is equivalent to coordinatewise minimality, because a smaller cover has an inclusion-minimal subcover and that subcover is itself a prefix.

## 2. A poset computed from only the original minimal vertex covers

Let M be the family of maximal independent sets of G (complements of the original inclusion-minimal vertex covers), and define

P(G) = {intersection of a NONEMPTY subfamily of M}, ordered by inclusion.

The empty set belongs to P if it is such an intersection; the empty subfamily is not allowed. The least element B is the intersection of all M, exactly the isolated vertices of G. Indeed every maximal independent set contains every isolate, and any nonisolated vertex can be excluded by extending a singleton neighbor to a maximal independent set. The maximal elements of P are exactly M.

For an independent set I write N(I) for its open neighborhood and R(I)=G[V\(I∪N(I))] for the residual induced graph.

**Lemma.** I∈P(G) iff I is independent and R(I) has no isolated vertices (the empty graph is allowed).

Proof. The maximal independent sets of G containing I are exactly I∪J where J ranges over the maximal independent sets of R(I): all neighbors of I are excluded, and maximality on the remainder is precisely maximality in R(I). Their intersection is I together with the isolated vertices of R(I), by the preceding observation. If I is already the intersection of some nonempty subfamily, intersecting ALL maximal independent sets containing I gives exactly I. Conversely if R(I) has no isolates, the full nonempty family of extensions intersects in I. QED.

Thus P may be computed directly by intersections of complements of original minimal vertex covers, or equivalently by unions of the original minimal vertex covers and taking complements.

## 3. Reversible chain theorem (Problem 6.3)

Let h=floor((k−1)/2). Basic k-covers, and therefore minimal ordinary (k−1)-jet covers, are in bijection with weakly increasing chains

I_0 ⊆ I_1 ⊆ ... ⊆ I_h in P(G),

with the additional requirement I_h∈M when k is odd. There is NO terminal restriction when k is even.

Forward map: I_t={v:x_v≤t}. Since 2t<k, I_t is independent. Moreover N(I_t)={v:x_v≥k−t}. Inclusion from left to right follows from the edge inequality. Conversely any vertex with x_v≥k−t>0 has a tight neighbor of weight ≤t. Thus the residual vertices have precisely the weights in [t+1,k−t−1]. Each such vertex has a tight neighbor still in this interval, so R(I_t) has no isolates. By the lemma I_t∈P. If k=2h+1 the residual interval is empty for t=h, and I_h is a maximal independent set.

Inverse map: for each v, set x_v to the first index t where v∈I_t, if any; otherwise set x_v=k−t where t is the first index with v∈N(I_t), if any; otherwise (only possible for even k) set x_v=k/2. These cases are disjoint because I_h is independent, both families are increasing, and odd terminal maximality makes I_h∪N(I_h)=V.

Edge inequality: if one endpoint u enters I at t, every neighbor enters N(I) no later than t, so x_u+x_v≥k. If neither endpoint ever enters I, both weights are ≥k/2. For minimality, a high vertex v first entering N(I_t) has a neighbor u first entering I_t at that very t (an earlier entrance would contradict first entry of v), giving a tight edge. A low vertex u entering I_t at t>0 is in R(I_{t−1}): it was not in I_{t−1}, and cannot be adjacent to I_{t−1}⊆I_t. Since this residual has no isolates, u has a neighbor v in it. That neighbor enters N(I_t) exactly at t, so is tight. Low vertices at zero require no tight witness. Middle-weight vertices in the final residual have a middle-weight neighbor by the lemma. Thus x is basic. Its threshold sets are exactly the chosen I_t, and the forward map determines its weights by the same cases. QED.

This is a nonredundant construction from the family of original minimal covers: form their union poset, take a reversed weak chain of unions, complement to I_t, then use the displayed inverse map and select each prefix. No minimal covers of auxiliary graphs have to be supplied. This is stronger than merely generating candidates and filtering for minimality. It does NOT claim all basic k-covers are sums of k ordinary minimal covers, which is false (triangle, k=2).

## 4. Exact count and relation to the base count (Problem 6.4)

Let c_r count strict chains B=J_0⊊J_1⊊...⊊J_r in P, ending anywhere. Let p_r count those ending at a maximal element. In particular c_0=1; p_0=1 exactly for an edgeless graph (and 0 otherwise); for a graph with an edge, p_1=|M| is its ordinary minimal-cover count. These coefficients depend only on G, vanish for all sufficiently large r, and can be computed without any jets.

For every m≥0,

    C_G(2m)   = Σ_{r≥0} c_r binom(m,r),
    C_G(2m+1) = Σ_{r≥0} p_r binom(m+1,r).

Proof. Start a weak chain with B at a virtual index −1. For even k=2m>0 there are m actual positions 0,...,m−1. Compress by retaining each of the r strict changes, giving a strict chain starting at B. Choose its r change positions among the m positions; all other positions repeat. This is bijective. For odd k=2m+1, the m+1 positions end at a maximal element, so the same reasoning uses p_r. The k=0 convention gives the even formula at m=0. This proves the identities at EVERY order, not just eventually. QED.

These give a direct relationship to the original family and count, although the scalar |M| alone is insufficient. K3 and P4 both have three ordinary minimal covers; K3 has C(2)=4, P4 has C(2)=6. In fact C_{K3}(k)=3 ceil(k/2)+1_{k even}; for P4 the two end-edge equalities force x_1+x_4≤k, giving C_{P4}(k)=(k+1)(k+2)/2. As a stronger warning against a scalar-only count, a clique on n centers each with a private leaf has n+1 maximal independent sets (all leaves, or one center and all other leaves). Its intersection poset contains every subset of the leaves and the n center-containing maximal sets, and no others. Hence C(2)=2^n+n, exponentially large in the original count minus one.

For m≥1, the formulas also give C_G(2m−1)≤C_G(2m)≤C_G(2m+1). Indeed c_r≥p_r; each nonterminal strict chain has at least two distinct extensions by one final maximal element (the residual has an edge and no isolates, so extend either endpoint to a maximal independent set). These extensions are counted in p_{r+1} and distinct prefixes give distinct chains. Thus p_{r+1}≥2(c_r−p_r), and Pascal's identity proves the stronger

    2 C_G(2m) ≤ C_G(2m−1)+C_G(2m+1).

An exact rational generating function follows from Σ_{m≥0} binom(m,r) z^m=z^r/(1−z)^{r+1}. With d_r=p_r+p_{r+1}, one has

    Σ_{k≥0} C_G(k) t^k = Σ_r (c_r+t d_r)t^{2r}/(1−t²)^{r+1}.

## 5. Degree and the leading coefficient in both parities

Let ν_o(G) be the maximum size of an ordered matching, i.e. disjoint edges a_i b_i (1≤i≤q) with {a_i} independent and a_i b_j∈E implying i≤j. Put D=max{r:c_r>0}. We show D=ν_o(G) by an elementary argument. (The ordered matching degree of the even subsequence was already proved algebraically by Constantinescu–Varbaro.)

Isolates can first be deleted. At a strict transition I⊊J in P, the added set Z=J\I is a nonempty independent set of R(I), and R(J)=R(I)−N_{R(I)}[Z]. Both residuals have no isolates. Conversely every such nonempty Z with isolate-free resulting residual gives a strict transition. Thus strict chains are the same as successive nonempty independent closed-neighborhood deletions preserving the absence of isolates.

From a chain of length r, in each step choose an a in the added set and a neighboring b in the current residual (possible because it has no isolates); both endpoints are removed in that step. Earlier a's have no adjacency to any later endpoints, and the a's are independent. Reverse the chosen edge order to obtain an ordered matching of size r. Thus D≤ν_o.

Conversely start with a size-q ordered matching. In the initial isolate-free graph remove the closed neighborhood of a_q, which contains no earlier matching endpoints by independence and the ordering rule. If the remaining graph has isolates, include all of them in the chosen independent set Z together with a_q. They are nonadjacent to a_q and to one another, and all their old neighbors were already removed, so this removes exactly the originally removed neighborhood plus these isolates, with no new isolates created. The earlier matching edges survive and still satisfy the ordering. Repeat with a_{q−1},...,a_1. This gives q strict transitions in P, so D≥ν_o. QED.

A maximum-length chain must end at a maximal element, otherwise one more strict transition is available. Hence c_D=p_D>0. For any graph with an edge, as k→∞ through EITHER parity,

    C_G(k) = [c_D/(2^D D!)] k^D + O_G(k^{D−1}),
    D = ν_o(G).

For the edgeless case C_G(k)=1 identically (D=0 and c_0=p_0=1). In particular there is a single parity-independent leading constant, specified by a finite graph-poset count of longest strict chains beginning at B. The all-k function is a quasipolynomial of period dividing two, with explicit coefficients in the binomial basis.

There is also a bound D≤|M|−1. In a strict chain choose a_i,b_i as in the deletion proof, in deletion order. For each i extend the independent set {a_1,...,a_{i−1},b_i} to a maximal independent set. It contains every earlier a and omits a_i. These D sets, and any maximal independent set containing all a_i, are distinct.

## 6. Finite computation

The chain coefficients can be calculated without first enumerating the maximal independent sets. For each induced isolate-free H, define polynomials A_H(z), P_H(z), whose coefficients count all strict deletion paths and those ending empty respectively. For the empty graph A=P=1. For nonempty H,

    A_H(z)=1+z Σ_Z A_{H−N[Z]}(z),
    P_H(z)=z Σ_Z P_{H−N[Z]}(z),

where Z ranges over nonempty independent subsets with isolate-free residual. Distinct Z producing the same residual count separately. Strip original isolates first. Each step removes at least one edge's endpoints, so memoizing on vertex subsets gives at most 2^n states and at most 3^n candidate (H,Z) pairs, with polynomial extra work in n in an arithmetic-operation model. The number of binomial terms is at most floor(n/2)+1, independent of jet order. This also supplies an exact counting algorithm for huge s.

The companion Python checker compares this recurrence, the intersection-poset count, direct basic-cover enumeration, explicit reconstruction, and literal jet maximal-independent-set counts. It passed 371 direct counts, 265 complete vector-set bijections, 159 literal jet counts, and seven whiskered-clique identities. These are diagnostics, not the proof.

## 7. Priority and review boundary

* GHW §6, p. 15, arXiv:2104.08933v2: exact questions checked from source text, 2026-12-10; web screenshot endpoint failed but text was accessible.
* Constantinescu–Varbaro, *Koszulness, Krull dimension, and other properties of graph-related algebras*, J. Algebr. Comb. 34 (2011), 375–400, [DOI](https://doi.org/10.1007/s10801-011-0276-6), §1 and Theorem 2.8: Hilbert function counts basic k-covers and dim=ν_o+1, giving even-subsequence degree. Bipartite ASL theory already counts via chains in its own basic-1-cover poset. Do not claim these prior results new. The intersection poset here works for all graphs and gives explicit all-order formulas and identical leading constants across parity.
* Herzog–Hibi–Trung's earlier degree-≤2 generation of graph cover algebras, and Fakhari's symbolic-power polarization, give the basic-cover framework and some constructive descriptions; they do not themselves establish the particular reversible chain parameterization above. Galetto–Iammarino–Yu (2025), [DOI](https://doi.org/10.1007/s10801-025-01453-z), supplies the general clutter jet/basic-cover equivalence. Repository [Q8.3](../../jet-clutter-cover-recursion/README.md) already handles varying residual subclutters by a different recursion and has verified status. It is not recounted here.
* Bounded literature searches on exact questions, jet minimal-cover counts, basic k-cover chains, intersection posets, and ordered matching Hilbert functions did not locate the above all-graph intersection-poset bijection or its two binomial polynomials. This is not a definitive priority finding. Reviewers should especially compare pre-2021 degree-2 generation and possible explicit basic-cover normal forms; if the full original question is judged already implied, retain as companion rather than count as new.
* Q6.3 concerns a description; Q6.4 concerns exact counts and asymptotics. They are distinct numbered questions, with common theorem but distinct requested conclusions. Neither is yet counted verified. No claim is made for arbitrary hypergraphs or a decomposition solely as a sum of ordinary minimal covers.

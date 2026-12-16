# Unrestricted ordinary infinite-hypergraph saturation, and strong saturation in rank three

Agent 22, 13 December 2026. Completes the ordinary classification in the remaining rank three, and gives the full strong classification for all countable infinite targets. This uses the finite shadow observation in the verified A70 finite-hypergraph proof, but avoids both its finite extreme-twin quotient and the invalid assumption that an increasing union is automatically free of an infinite forbidden target.

## Main results

For **every infinite mixed r-uniform hypergraph H of finite rank r>=3**, the following are equivalent:

1. There is an ordinary H-induced-saturated host.
2. H has both an essential edge and an essential nonedge, or exactly one edge or exactly one nonedge.

For a positive target of order kappa, a host of every order lambda>=kappa exists which is H-free and in which every nonempty edit support of total size <lambda produces H. In particular this is an exact ordinary classification, with no sparsity, twin, or cardinal exponent hypothesis, even at rank three.

For every **countably infinite** positive H, all strong-local thresholds are sharp as well: fixed local support degree <=delta, delta>=1, iff lambda>=kappa and delta<lambda; pointwise local support degree <lambda iff lambda>=kappa and kappa<=cf(lambda) (automatic cofinality condition when kappa=aleph_0).

For arbitrary infinite kappa, rank three strong-local sufficiency holds under either of the following exponent conditions:
- for a fixed delta<lambda, there is an infinite cardinal theta with kappa<=theta<=lambda, delta<theta and theta^(<kappa)<=lambda;
- for pointwise degree <lambda, kappa<=cf(lambda) and lambda^(<kappa)=lambda.

For the motivating delta=kappa, the first condition is satisfied at every lambda >= (kappa^+)^(<kappa). This is weaker than requiring the entire host to satisfy lambda^kappa=lambda. In ranks >=4, the [unrestricted repeated-label theorem](unrestricted-rank-four-plus-agent22.md) already eliminates the exponent conditions entirely. In rank three, the earlier sparse-codegree and cofinal pair-covered subclasses also have no exponent restriction.

The same assertions hold for arbitrary palettes of at least three colors, replacing the binary criterion by existence of an essential tuple for every ordered recoloring direction b->c, b!=c. Necessity and sharp cardinal obstructions are as in [the multicolor proof](colored-hypergraph-infinite-agent22.md); the criterion itself forces |palette|<=kappa.

## 1. A fixed cofinal shadow orientation for every rank >=3

For a color d and a vertex set U of size >=r, write Z_d(U) for the vertices incident in U to a d-universal pair, meaning a pair all of whose containing r-tuples in U have color d. Put S_d(U)=U\Z_d(U). Every vertex of S_d(U) shares a non-d r-tuple in U with every other vertex of U.

For any two distinct colors d,e, the supports Z_d(U),Z_e(U) are disjoint, since two universal pairs of distinct colors sharing a vertex have union size <=3<=r, which extends to a contradictory r-tuple. This is the finite shadow observation of A70. In particular for |U|>=2r+1, at least one of |S_d(U)|,|S_e(U)| exceeds r.

**Cofinal finite shadow lemma.** There is a fixed color d_g such that every finite subset of H lies in a finite U with |S_d_g(U)|>r.

Indeed, choose any two distinct colors. If neither color had cofinal such finite sets, choose a finite witness S_0 to failure in the first orientation and S_1 in the second. Take a finite U containing their union with |U|>=2r+1. Both failures hold, contradicting the preceding finite observation. This argument also applies if the palette is infinite, since just two colors are used.

Separately, there is a fixed color d_b such that |S_d_b(V(H))|=kappa, because the two universal-pair supports are disjoint and their complementary shadow sets together cover V(H). If both shadows had cardinal <kappa their finite union would have cardinal <kappa. We do not require d_b=d_g.

## 2. Infinite gluing with the finite shadow invariant

Use color d_g on every r-tuple meeting both exclusive sides when attaching an H-free chart along exactly r old roots. Keep all existing colors. Let U be a finite induced set in the eventual union with |S_d_g(U)|>r. Consider the latest chart attachment introducing any vertex of U (or the seed if there is none). If U meets both exclusive sides, then any pair with one vertex on each exclusive side is d_g-universal in U: every tuple containing that pair was cross-colored d_g at this attachment, and all U-vertices were already present. Consequently no vertex of S_d_g(U) can be on either exclusive side, so all of them lie among the at most r roots, contradiction. Thus U is contained in the latest chart or the seed.

Suppose an entire H-copy existed in the final union. Fix r+1 anchors in its image. For each further vertex, use the cofinal finite shadow lemma inside H to find a finite U containing its preimage and the anchor preimages, with more than r shadow vertices in orientation d_g. Its image lies in one chart or seed by the argument above. Distinct pieces meet in at most r vertices, so all the hulls with the same r+1 anchors lie in one piece. The entire H-copy then lies in one H-free piece, contradiction. This proves H-freeness through arbitrary transfinite attachment sequences.

The graph case r=2 does not have the disjoint-support observation (universal pairs are then just colored pairs), so this is not a solution of the original unrestricted graph question.

## 3. Complete ordinary and total-small-support classification

Assume the required essential tuple directions. For any root tuple of current color c and desired changed color b, choose an essential H-tuple p of color b for recoloring b->c, and let J be H with that recoloring. J is H-free by essentiality. Attach lambda copies of J along the same root tuple, identifying p with the roots and otherwise using disjoint fresh vertices; cross-color each attachment d_g as above.

Starting with a monochromatic H-free seed of order lambda, in each round process every tuple of the current host and every possible changed color, attaching these lambda copies. Repeat omega rounds. There are at most lambda attachments per round and each chart has size kappa<=lambda, hence total order lambda. All tuples eventually have these charts for every actual direction. The finite shadow gluing invariant of Section 2 proves the whole host H-free.

Given a nonempty edit support D of total cardinality <lambda, choose one changed root tuple and its direction. Of its lambda attached copies, any other edited r-tuple is internal to at most one copy: two copies share exactly the roots, and the only r-tuple consisting entirely of roots is the chosen one. Thus fewer than lambda copies are spoiled by other edits. One intact copy remains except for the root recoloring, and it induces H. This does not claim resistance to arbitrary locally small supports of total size lambda.

The binary one-edge/one-nonedge exceptions use the empty/complete host as usual. For any nonempty total support of size <lambda, choose one changed tuple, then greedily avoid all other changed tuples in selecting kappa vertices (the local degree is uniformly bounded by |D|<lambda). Necessity of essential colors, palette directions, and lambda>=kappa follows from single-tuple edits. This proves the exact ordinary classification.

## 4. A full branch chart giving strong saturation under an exponent condition

For each root and desired direction use J=H recolored at an essential root tuple as above. Keep the r roots individually fixed. Enumerate the nonroot labels in initial ordinal order of cardinal kappa. Choose an alphabet of cardinal theta, where theta is as in the main theorem for fixed delta; use theta=lambda in the pointwise case.

For every nonroot label at position alpha<kappa, put one chart vertex for each path in theta^(alpha+1), carrying that label. Regard paths as comparable when one is an initial segment of the other. Roots are compatible with all paths. Give any r-tuple containing two incomparable nonroot paths color d_b; give every other r-tuple the corresponding color of J on its distinct labels. (Comparable distinct paths have different lengths and hence different labels.) The chart has at most kappa*theta^(<kappa)<=lambda vertices.

**The chart is H-free.** If an induced H-copy uses two incomparable paths x,y, their pair is d_b-universal in that copy, since every tuple containing them has color d_b. Every vertex of the copy corresponding to S_d_b(V(H)) must therefore be compatible with every other vertex of the copy: any incomparable pair involving such a vertex would be a d_b-universal pair. In particular its image is either a root or a path comparable to both x and y. But a path comparable to two incomparable paths is a common proper prefix of both; there are fewer than kappa such prefixes, since both lengths are <kappa. Including the r roots, there are still fewer than kappa possible images of these shadow vertices, whereas |S_d_b(V(H))|=kappa. Contradiction. Thus all nonroot image paths are pairwise comparable. Their labels are distinct, and projection to J is an induced embedding of H, contradicting essentiality of the root. Note that d_b may differ from the cross-gluing color d_g, so the two shadow choices do not need to be synchronized.

**The chart fixes the root after a permitted local edit.** Start with its r roots; choose path vertices in label order by extending the already chosen common prefix at each stage. At a limit alpha<kappa the preceding compatible choices determine a path of length alpha, and all its theta immediate extensions occur in the chart. Exclude every vertex in an edited tuple incident to previously selected vertices. Under the uniform bound delta, fewer than kappa<=theta previous vertices each exclude at most r*delta vertices, so the union has cardinal <theta because delta<theta. Under the pointwise bound, theta=lambda and fewer than kappa<=cf(lambda) previous vertices each exclude <lambda, so their union is <lambda. Choose an available extension. Every chosen tuple except the root retains its color, because it has a last-selected nonroot vertex and at least one earlier vertex. The root is corrected by the edit, hence the selected transversal is H.

Attach these branch charts for all root directions in countably many rounds, using the finite shadow gluing invariant. The seed has order lambda and all charts size <=lambda, so the final host has order lambda, is H-free, and fixes any changed tuple in a permitted perturbation. For countable kappa, finite powers theta^n=theta ensure theta^(<kappa)=theta, so take theta=lambda for every fixed delta<lambda and the pointwise case. This gives all sharp countable-target strong thresholds.

## 5. Relation to the stronger rank>=4 theorem and the remaining frontier

For rank >=4, at least one of two colors has *no* universal pair on every finite U, in a fixed cofinal orientation, as proved in [unrestricted-rank-four-plus-agent22.md](unrestricted-rank-four-plus-agent22.md). This permits simple lambda-sized repeated-label bags for every label and removes branching/exponent restrictions entirely. The sparse-codegree rank-three result is another no-universal-pair plus cofinal-hull case.

The current unresolved part of the strong infinite-hypergraph classification is thus limited to uncountable triple systems outside the cofinal pair-covered subclasses, at host/degree cardinals not covered by the branch exponent condition (apart from the one-edge exceptions). In contrast, the ordinary classification above is complete for **every** infinite rank-three target, even there.

## Status

Complete proof of the unrestricted ordinary higher-arity classification and of the unrestricted strong classification for countable infinite targets; further strong results as stated. The source's finite Conjecture 8.5 was already resolved by A70/A28; the present results are infinite-target companions to the final Section 8 question, not a new count of that finite original. The finite shadow lemma is credited to the preceding finite proof; the cofinal finite-hull transfer and infinite branch argument are proved here. Independent mathematical and scoped priority review requested.

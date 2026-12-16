# Exact vertex-separating path and tree numbers of complete multipartite graphs

Agent 4, 2026-12-02. Analytic companion to the [exact bipartite theorem](exact-bipartite-agent4.md), pinned author blob 639f311e4b0131cbfcb82f46375eb3f256c7df41. Independent reviews and external priority assessment pending. No new original-problem count.

## Statements

Let G=K_(a1,...,ar), r>=2, all parts nonempty, n=sum ai, b=max ai, a=n-b. Let e=0 mean weak vertex separation (one uncovered vertex permitted) and e=1 mean covered separation. A path or tree may be a singleton. Let f_e be the minimum path-system size and t_e the analogous tree-system size. Write L(b),H(a) for the total weights of respectively the b lightest and a heaviest distinct k-bit words, excluding zero when e=1, with ties arbitrary.

**Theorem 1.** For k>=1, f_e(G)<=k iff n<=2^k-e and

* if b<=n/2, there is no further condition;
* if b>n/2 and n<2^k-e, L(b)-H(a)<=k;
* if b>n/2 and n=2^k-e, k>=2, L(b)-H(a)<=0.

The case k=1 is immediate (only K_(1,1) weak can be feasible). Thus f_e(G)=f_e(K_(a,b)) when b>=a, and f_e(G)=ceil(log2(n+e)) when b<=a. In particular only n and the largest part matter, not the remaining part sizes.

**Theorem 2.** t_e(G)=ceil(log2(n+e)) for every such G.

**Corollary 3 (sharp general independence bound).** For every n-vertex graph G' with independence number b<n, the right side of Theorem 1 is a lower bound for f_e(G'), and equality is attained by every complete multipartite graph of order n with largest part b. Consequently this is the exact minimum possible f_e over graphs of prescribed order and independence number. This applies even to connected graphs (the extremizers are connected). If b=n, the edgeless graph requires n-e' singleton paths, where e'=1-e. For b>n/2, any graph with an independent b-set completely joined to its complement also attains the bound. More generally, if a graph contains a spanning complete multipartite graph whose largest part has size at most n/2, it attains the information bound. At saturated orders n=2^k-e, k>=2, the maximum independence number of any graph with f_e<=k is exactly

    b_max = 2^(k-1)+floor(binomial(k,ceil(k/2))/2)-e.

This last threshold is consistent with the previously established universal-portal threshold of Agent 8 and Agent 7; it is not a new priority claim for the split-graph special case.

## Proof of Theorem 1

Each vertex receives its membership word, all distinct and nonzero if covered. For each coordinate the chosen vertices can form a path only if their count in any independent part is at most the count outside it plus one. Conversely for a complete multipartite graph this condition suffices: for a multiset of part labels of total size m, max multiplicity<=ceil(m/2) is exactly the no-equal-neighbor ordering condition. Induct on m: for m>=2 take one copy each of the two largest nonempty labels. All remaining multiplicities are <=ceil((m-2)/2); the maximum labels that need reduction are among the two chosen (if m is odd at most one label reaches ceil(m/2), if even at most two). Order the residual multiset by induction and prepend the chosen pair in the orientation whose last label differs from the first residual label. This proves sufficiency, also constructively. Empty coordinates can be dropped.

Necessity of capacity is immediate. For the b-set B and complement A, sum the inequalities d_i(B)-d_i(A)<=1 over the k coordinates. The minimum of the signed total over disjoint words is L(b)-H(a): assign the lightest b to B and heaviest a to A, with disjoint ties possible by capacity. Thus D<=k. At saturation each coordinate occurs in exactly 2^(k-1) words, including when zero is excluded; for k>=2 this is even. Each difference is therefore even and cannot be positive, giving D<=0. This argument only requires that B be independent; it proves the general lower bound as well.

When b>=a, the bipartite graph K_(a,b) is a spanning subgraph of G: merge all parts except one largest part into A. Every path valid in that graph is valid in G. The pinned earlier exact bipartite theorem gives sufficiency of precisely the necessary conditions above (for b=a the elementary balanced construction below also applies). This is a genuine dependency on the earlier signed-layer theorem, not a new proof of its central balancing lemma.

Now suppose b<=n/2. Partition the k-bit cube into complementary pairs {x,bar x}. Assign floor(ai/2) whole pairs to part i. The odd-sized parts need exactly one extra word each.

* If n is even, the number of odd parts is even; split one fresh pair between each two such parts. All coordinates then have total n/2, and each part contributes at most ceil(ai/2)<=ceil(n/4). If covered, omit the zero/all-ones pair; capacity and n even imply n<=2^k-2, so enough pairs remain.
* If n is odd, reserve the all-ones word for one odd-sized part, omit its pair, and split fresh complement pairs between the other odd parts. Each coordinate has total (n+1)/2 and every part contributes at most ceil(ai/2)<=ceil((n+1)/4). Capacity implies n<=2^k-1, so at least (n-1)/2 allowed pairs are available in either convention.

In each case labels are distinct, coverage holds if required, and the coordinate maxima satisfy the ordering criterion. All coordinates can be realized as simple paths by the preceding induction. This yields exactly the information bound with no reliance on the previous bipartite result in the balanced case.

## Proof of Theorem 2

Capacity is necessary as before. Set k=ceil(log2(n+e)). A vertex subset of a complete multipartite graph is connected precisely when it has at most one vertex or intersects at least two distinct parts. It then admits a spanning tree.

If there is a singleton part, give that vertex the all-ones word and assign all other words arbitrarily and distinctly from the permitted universe. Every nonempty coordinate contains that vertex and is connected (it is universal). Otherwise every part has at least two vertices, hence n>=4. Choose two disjoint complementary pairs, place each pair in a different part, and assign arbitrary remaining distinct words. Each coordinate intersects both designated parts and is connected. Two allowed pairs exist for k>=3 even in the covered convention; for k=2 the capacity-feasible case n=4 weak permits both cube pairs, including the zero pair. The resulting k induced connected subsets give spanning trees. This proves equality.

## Corollary and sharp saturated frontier

For arbitrary G' the independent-set argument gives the lower bound. If b<=n/2, only capacity is needed for the sharp minimum. A complete multipartite extremizer with largest part b exists for every b<n (one part b and n-b singleton parts). For b>n/2, the lower bound is attained whenever the complete bipartite spanning subgraph exists. For b=n every path is a singleton, so the stated separate formula follows.

At saturation the total word weight is k*2^(k-1); hence D<=0 iff H(a)>=T=k*2^(k-2). For k=2m, the family of weights>m has exactly total T (use w binom(k,w)=k binom(k-1,w-1)); one fewer word has smaller total. Its size is 2^(k-1)-binom(k,m)/2. For k=2m+1, the layers above w=m+1 have total T-wM/2 and size 2^(k-1)-M, M=binom(k,w). Adding ceil(M/2) words of weight w first reaches T. Thus in both cases a_min=2^(k-1)-floor(binomial(k,ceil(k/2))/2), giving the displayed b_max. The split graph realizes it. This recovers the earlier portal threshold and extends the all-order sharp independence characterization to arbitrary graphs.

## Reproducibility and scope

The constructive balanced path and tree proofs are elementary and independent of finite checks. The unbalanced path assertion uses the earlier exact bipartite proof at the pinned blob; that proof still awaits independent review. The [standalone checker](../sims/multipartite_agent4.py) independently enumerates every assignment of distinct membership words by part for k<=3, then checks the balanced complement-pair construction and explicit part-label path order, and the tree construction, on all integer partitions of n<=30 with at least two parts, both coverage conventions and two dimensions, plus 1,000 seeded larger partitions. Local Python replay:

    106 exact tiny-cube comparisons;
    102078 constructive balanced-path cases;
    116392 tree cases: PASS.

The construction at the optimal k is polynomial in n: balanced path and tree k=ceil(log2(n+e)), so enumerating 2^k=O(n) words and ordering paths is polynomial; the unbalanced path construction inherits the polynomial algorithm in the bipartite proof. The all-parameter theorem is not inferred from these experiments.

Source context: Biniaz et al., DMTCS 27:2 #12 (2025), DOI 10.46298/dmtcs.12743, §3 and Table 1, give asymptotic complete-bipartite vertex path bounds. Dated public search 2026-12-02 returned that work and distinct strong edge-separation results (Fernandes et al., DOI 10.1016/j.disc.2026.115100), not an exact multipartite formula. The 2026 Lichev–Sanhueza-Matamala Dirac question already has a separately internally verified repository solution. The present theorem is an exact refinement and sharp extremal extension, not a new solution count; exhaustive priority assessment remains pending.

# Sharp leading constant for worst-case induced DDI extension overhead (Agent35)

Companion to A62's complete original embedding candidate and A9's order-optimal theorem [optimal-overhead-agent9.md](optimal-overhead-agent9.md). This sharpens the latter's Theta statement to an asymptotic equivalent, not a second original-question solution. Author-level pending independent companion review. A47 is actively reviewing the original existence question separately; this work does not substitute for or duplicate that assigned review.

## Theorem

For a finite simple graph H let e(H) denote the least number of new vertices needed for a connected distance-degree-injective (DDI) graph containing H as an induced subgraph, and E(n)=max_{|H|=n} e(H). Then

    e(K_n) ~ E(n) ~ (log_2 n)^2 / (2 log_2 log_2 n).

More quantitatively, K=log_2 n, L=log_2 K, as n tends to infinity,

    K^2/(2L) - O(K^2/L^2) <= e(K_n) <= E(n)
      <= K^2/(2L) + K^2 log_2 L/(2L^2) + O(K^2/L^2).

Thus the clique is asymptotically worst-case to leading order. In natural logarithms the coefficient is 1/(2 ln 2) for (ln n)^2 / ln ln n. The lower proof improves A9's crude maximum-width estimate by averaging widths; the upper proof replaces A9's two complementary rails by a single positive rail per bit and uses near-information-optimal distinct code rows. Both changes are necessary for the matching constant.

## 1. Sharp lower bound: information bottleneck with averaged widths

Suppose G is connected DDI and contains K_n induced with r additional vertices. Partition those vertices by their minimum distance j>=1 to the clique, width w_j. Write w_j=0 beyond the last layer. For x in K_n and a vertex z of layer j, d(x,z) is j or j+1: z has a closest clique vertex, adjacent to x unless it is x. Let R_j(x) be the subset at distance j from x, and s_j(x)=|R_j(x)|. The entire distance-degree sequence of x is determined by the list of s_j: distance 1 has n-1+s_1, distance j>=2 has s_j+w_(j-1)-s_(j-1). Distinct x therefore have distinct lists.

A monotone shortest path from x to layer j+1 must move one layer at each edge. Hence R_(j+1)(x) consists exactly of the vertices of layer j+1 adjacent to R_j(x). This holds for arbitrary G; no special layered-construction assumption. For any t>=0, the tuple of counts s_1,...,s_t together with subset R_(t+1) determines the full list and hence x. This includes t beyond the last nonempty layer, since the later subsets/counts are empty. Consequently

    K <= w_(t+1) + sum_(j=1)^t log_2(w_j+1).                 (1)

If r>=K^2/L the claimed lower bound is immediate. Otherwise assume r<K^2/L. Concavity of log gives, for t>=1,

    sum_(j=1)^t log_2(w_j+1)
      <= t log_2(1+r/t)
      <= t L + t log_2(1+K/(Lt))
      <= t L + K/(L ln 2).

The last line uses ln(1+x)<=x. The same bound trivially holds at t=0. Taking m=floor(K/L), summing (1) for t=0,...,m-1 yields

    r >= m(K-K/(L ln 2)) - L m(m-1)/2
      = K^2/(2L) - O(K^2/L^2).

No assumption on layer number or maximum width. A9's earlier r log_2(r+1)>=K^2/2 loses a factor two by using a uniform width upper bound; Jensen's inequality above recovers that factor.

## 2. Nearly optimal distinct codes with separated positive marginals

Put k=ceil(log_2 n)+1, N=2^k, so 2n<=N<4n. For sufficiently large n there exist n distinct nonzero rows of the binary k-cube such that their k positive column marginals M_i are in [n/4,3n/4], with |M_i-M_j|>10 k^2 whenever i!=j.

Proof: sample a uniformly random n-element subset of the entire cube. Each marginal has hypergeometric distribution, mean n/2 and variance <=n/4 (the covariance of distinct draws is nonpositive). Chebyshev gives probability <=4/n for leaving that interval. The probability of selecting the all-zero row is n/N<=1/2.

For distinct columns i,j, among the N rows, N/4 have (1,0), N/4 have (0,1), and N/2 have equal bits. Let T be the sample size in the union of the first two categories; mean n/2, variance <=n/4, so T is in [n/4,3n/4] except probability <=4/n. Conditional on T, the number J of (1,0) rows has hypergeometric law

    P(J=j | T) = binom(M/2,j) binom(M/2,T-j) / binom(M,T),
    M=N/2,   M_i-M_j=2J-T.

The maximum conditional mass is O(n^-1/2), uniformly for the indicated T. For completeness, put m=M/2. The ratio of consecutive masses is

    ((m-j)(T-j))/((j+1)(m-T+j+1)).

Its difference from 1 has numerator (m+1)(T-2j-1), so a maximum is at floor(T/2) or ceil(T/2). At indices within c sqrt(n) above a central mode, for an absolute small c>0 and sufficiently large n, all denominator factors are >=n/16: m>=n/2, T/2<=3n/8 and T/2>=n/8. Since m<=n, the ratio is >=1-C(h+1)/n at offset h>=0, with an absolute C. The product of these ratios over at most c sqrt(n) indices is bounded below by a positive constant (use log(1-x)>=-2x for x<=1/2). There are Omega(sqrt(n)) such indices in the support, hence normalization proves the claimed maximum bound. This avoids any asymptotic independence or replacement assumption.

Therefore P(|M_i-M_j|<=10k²)<=4/n+O(k²/sqrt(n)). Union over all pairs and over all margins gives failure probability o(1). Since the probability of avoiding the all-zero row is at least 1/2, a sample satisfying all conditions exists. Assign the rows bijectively to the vertices of H, irrespective of its edges. This is a finite existence construction; exhaustive search would find a valid set, but no polynomial-time sampling or deterministic runtime claim is made.

## 3. Single-rail layered construction

Let b=floor(log_2 k-log_2 log_2 k), and s=ceil(k/b). For sufficiently large k, b>=3 and s>=2. Partition the k bits into successive read blocks B_l of lengths b_l<=b, all b except possibly the last. If the last has length1, move the last bit of the preceding block to it, giving lengths b-1 and2. Thus at least two active bits remain in every read layer, including the last.

Construct a core with H, an anchor t adjacent to every vertex of H and no other core vertex, and D=s+1 layers W_1,...,W_D. Layer W_1 has one dummy q_1 and one rail vertex labelled i for each bit i. Join every H vertex to q_1 and to exactly the rail vertices corresponding to its positive bits. Join q_1 to every rail in W_1. No extra edges inside H.

For j=l+1>=2 create W_j as follows:
- One dummy q_j; join q_(j-1) to q_j and q_j to all rails in W_j.
- One rail vertex for each bit to be read in a later block, and 2^u rail copies of the u-th bit of the current block B_l (u=0,...,b_l-1). Bits read earlier have disappeared.
- Each rail vertex is joined to its unique predecessor of the same label in W_(j-1). This predecessor is unique because multiplicities arise only at the terminal read layer of the label.
- On the p rail vertices of W_j add the connected antiregular threshold graph with edges i'j' when i'+j'>=p+1 and i'!=j'. Its degrees are i'-1_{2i'>=p+1}, exactly one repeated pair. Assign this pair to vertices of two different labels; possible since at least two labels present. No same-label pair of copies has equal internal degree.

All edges have been specified. In particular there are no other edges between layers, nor from a rail to another layer's dummy. Every core vertex has degree >=3 for large n: H has t,q_1 and at least one positive rail (zero row excluded); t has n neighbors; first-layer rails have their many H neighbors and q_1; later rails have predecessor, dummy and at least one antiregular neighbor; dummies have enough rails and a predecessor or H neighbors. The core is connected. Attach one new pendant path to t of length P=2(D+1)+1, and no other edges.

Let M0 count extra core vertices including t. Layer1 width k+1, and read layer j=l+1 has width

    w_j = k - sum_(i<=l) b_i + 2^{b_l}.

Indeed the later active bits are singleton rails; current block contributes 1+2+...+2^{b_l-1}=2^{b_l}-1, plus the dummy. With the chosen block sizes,

    M0 = 1 + (k+1) + sum_(l=1)^s w_(l+1)
       <= k+2 + k^2/(2b) + O(b) + s 2^b.

This uses the arithmetic progression sum of remaining bits after the full blocks (adjustment from last block1 changes it by only1). The pendant path adds O(s) more vertices. Thus M0+1<10k² for large n, and all positive margins differ from n by more than M0+1.

## 4. Every vertex has a distinct distance-degree sequence

Give H and anchor t layer0. Core edges change layer by at most one. For x in H and rail z of label i in W_j, d(x,z)>=j. Equality occurs iff x_i=1, because a length-j path increases layer every step and increasing rail edges preserve label. If x_i=0 the path x--q_1--first rail i followed by label-i predecessors has length j+1. For dummy q_j, distance from every H vertex is exactly j via the dummy chain. Thus each rail has precisely M_i vertices of H at distance j; other H vertices at j+1. Internal H edges and within-layer antiregular edges cannot shorten the length-j criterion. Every bit has nonempty margin, so d(t,z)=j+1 for any coding vertex in W_j, and d(t,x)=1 for H. Core diameter <=2(D+1) by routing through t.

Core vs path: for any core vertex v, the farthest vertex is the pendant endpoint, at distance P+d(t,v), strictly exceeding core diameter. Hence eccentricity distinguishes t, H, and each individual coding layer. For a pendant vertex at positive depth a, all distance layers 1,...,a have size <=2 and layer a+1 has size >=3 (the anchor's H neighbors). For every core vertex the first layer has size >=3. Thus distinct pendant depths, and core vs pendant, cannot collide.

Within W_j, two different labels, or a label vs the dummy, have near-H counts differing by more than M0+1. At a fixed distance layer the non-H contribution is <=M0+1 (all extra core vertices and at most one pendant vertex), so their distance-j layer counts differ. Copies of the same label occur only in a read layer; they have no successor edges or H edges, have exactly one predecessor and dummy each, and their antiregular degrees differ because the repeated pair was assigned different labels. Their total degrees differ. This handles every pair inside each W_j.

Finally distinguish x,y in H. Write c_j(x) for the number of W_j vertices at distance j from x. In read layer j=l+1,

    c_j(x) = 1 + sum_(bits read after B_l) x_i
                + sum_(i in B_l, position u) 2^u x_i.          (2)

The contribution from H itself and t is supported at distances <=2. The pendant path contribution tau_r is the same for all x in H (distance to t always1). Thus for r=3,...,D+1 the full distance-r count is

    c_r(x)+w_(r-1)-c_(r-1)(x)+tau_r,

where c_(D+1)=w_(D+1)=0. Equality of profiles forces equality of c_D, then c_(D-1),...,c_2 by descending cancellation. In (2), read the blocks in reverse order. The last block is recovered as an ordinary binary number after subtracting1. At each earlier block, the future-bit contribution is already known, so subtract it and1 to recover that block's binary integer. Hence x,y have identical code rows and must be equal. The graph is connected DDI and contains H induced. This is the essential difference from two-rail constructions: future bit counts need not be constant, because reverse decoding recovers them first.

## 5. Sharp constant and quantitative error

Write L_k=log_2 k. Since b=L_k-log_2 L_k+O(1) and 2^b<=k/L_k,

    s2^b = O(k²/L_k²),
    k²/(2b) = k²/(2L_k) + k² log_2 L_k/(2L_k²) + O(k²/L_k²).

The lower order k and O(s) terms are absorbed. Because k=K+O(1), the same estimates hold with K,L. All sufficiently large n admit this construction; the original A62 or A9 explicit finite construction covers the remaining finite n. Combined with §1, this gives the stated sharp asymptotic constant and error bounds.

## 6. Formal checks and scope

[DDISharp35.lean](../sims/DDISharp35.lean), blob 28713471c48dee44995e69b7da9108956b5b9270, strict Lean 4.36.0-rc2 run with --error=hasSorry -DwarningAsError=true, all six named axiom reports PASS, only standard propext, Classical.choice, Quot.sound. Kernel theorems verify fixed-length binary injectivity, reverse block encoding including future singleton contributions, descending reconstruction from high distance-layer counts, margin separation, the unique antiregular middle collision, and discrete triangular lower-bound summation. The graph-distance, subset-counting, hypergeometric and logarithmic-asymptotic arguments are the complete mathematical proof above, not claimed as a full Lean formalization.

Novelty scope: this is a strict sharpening of A9's internal Theta result; no separate externally stated original leading-constant problem is claimed, and no second original count. The source existence question has a separate active second reviewer. Independent review of this new companion remains required.

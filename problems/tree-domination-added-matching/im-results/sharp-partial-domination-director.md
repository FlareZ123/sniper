# Sharp partial domination of connected graphs and optimal matching augmentation of trees

**Director, 2026-12-05. Complete author-level solution of Goddard–Henning's Problem Mm for trees (all even orders), and sharp high-delay companion to the weighted burning conjecture.** Two independent persistent reviewers and final priority assessment remain required. No verified-count increment.

## 1. Statements and provenance

For a finite simple connected graph G of order n >= 3, write pi_G(s) = max{|N_G[S]| : |S| = s}, where N_G[S] is the union of closed neighborhoods. The first theorem is the universal lower envelope

    pi_G(s) >= floor(min(3s, 2s+n/5, s+n/2, n)), 0 <= s <= n.       (1)

For every n divisible by 10 the lower envelope is exact for every integer s: the minimum over connected graphs, even over trees, is the right side. The three nonconstant upper witnesses are a path, a path of central vertices with two length-two pendant arms at every central vertex, and a corona (one new leaf at every vertex of a connected core). The middle family is credited to Goddard–Henning, not claimed as a new construction.

**Original theorem.** For even n >= 4, let F(n) be the maximum, over nonstar n-vertex trees T, of min_P gamma(T+P), where P is a perfect matching of the complement of T. Then

    F(n) = max(ceil(n/4), ceil(floor(4n/5)/3)).                      (2)

In particular F(n) <= ceil(4n/15), with equality when 30 divides n; lim F(n)/n = 4/15 along even n. This gives the exact answer for every admissible order, including rounding cases.

Wayne Goddard and Michael A. Henning, *Domination parameters and added matchings*, Aequationes Mathematicae 99 (2025), 2009–2024, DOI [10.1007/s00010-025-01196-z](https://doi.org/10.1007/s00010-025-01196-z), [authors' full preprint](https://people.computing.clemson.edu/~goddard/papers/domAddMatch.pdf), §2 (Theorem 3 and following discussion), §7. The authors explicitly leave the max-min ordinary domination problem Mm for trees open, identify the P5-center-linked family B_m with asymptotic 4n/15, and ask whether this coefficient is a universal upper bound. The literal unrounded wording cannot hold for all even n: for P6, every augmented graph has maximum degree 3, so its domination number is at least 2 > 4*6/15. Formula (2) resolves both the meaningful sharp coefficient and the finite extremal question. Stars of even order have no complementary perfect matching, so they are excluded exactly as in the source.

**Weighted burning companion.** In the model of Abdoli Masinan et al., *Vertex-Weighted Graph Burning: Bounds and Algorithms*, [arXiv:2612.02839](https://arxiv.org/abs/2612.02839), Conj. 3.3/§5 (1 Dec 2026), for connected graphs on n >= 3 vertices with maximum positive integral delay W, if ceil(4n/15) <= W <= n, then

    b_w(G) <= B* = max(ceil((n+2W)/3), ceil(2n/5+W/2)).             (3)

The bound is sharp as a maximum over graphs and weights when n is divisible by 5 (in the lower-weight portion of the indicated range), and for all n when W >= 2n/5. In particular throughout W >= 4n/15, including W >= n, we have b_w(G) <= ceil((4/sqrt(15))*sqrt(nW)); the coefficient is sharp in this regime. Agent46's counterexample to the weighted conjecture is distinct from the present Goddard–Henning original. The shared five-vertex graph family predates both investigations. The smaller-W regime is not claimed to be settled.

## 2. A partition into short spiders

Pass to an arbitrary spanning tree; any closed-neighborhood cover in the tree also works in G. Root the tree anywhere. While the remaining rooted tree has at least three vertices, choose a deepest vertex h whose descendant subtree has order at least 3. Each child subtree of h then has order at most 2. Its entire descendant subtree is therefore a short spider centered at h, with t arms of length two and l arms of length one, where m=2t+l+1>=3. Remove it. The remaining graph is empty or a connected rooted subtree. If the last residue has one or two vertices, adjoin those to the last removed block: they form a path of length one or two attached at its root h. (The only edge from a proper descendant subtree to the remaining tree joins h to its parent.) Hence the enlarged block is also a short spider. We have a vertex partition into such blocks of order at least 3. All within-block cover counts below are valid in the full tree because external edges only increase neighborhoods.

## 3. Fractional block profiles and a single rounding loss

For a short spider of order m=2t+l+1, define the following continuous piecewise linear concave function H on [0,m] by knots, followed by a horizontal plateau to m:
* t=0 (a star), or (t,l)=(1,0) (P3): (0,0),(1,m).
* l>=1,t>=1: (0,0),(1,t+l+1),(t+1,m).
* l=0,t>=2: (0,0),(1,t+1),(t,m).

All knot abscissae are integers and all knots are achieved by actual sets of centers. For the third case, the first knot is the head and the last uses all t supports, covering the whole block. For the second, select the head and k-1 distinct supports, gaining one further terminal per support. In the third case, for an integer 1<=k<t the head with k-1 supports covers t+k, whereas

    H(k)=t+k+(k-1)/(t-1).

The rounding loss is strictly less than one; at k=t use all supports. All other cases attain H(k) at each integer k before saturation. With extra unused slots, choose at most k centers.

For all x in [0,m],

    H(x) >= min(3x, 2x+m/5, x+m/2, m) = m f(x/m),                 (4)

where f(a)=min(3a,2a+1/5,a+1/2,1). Its breakpoints are a=1/5,3/10,1/2. Here is a direct check, also covering small blocks. The first segment has slope at least 3 in every case. Stars and P3 attain saturation after one, so they satisfy (4). In the l>=1,t>=1 case, the segment after x=1 has H=x+t+l >= x+m/2 since l>=1; it too satisfies (4). For l=0,t>=2 we need only check the three breakpoints, since H is concave and the right side is linear between them. At x=m/5>=1, before saturation H>=t+x>=3m/5, using t>=2m/5 (equivalently t>=2). At x=3m/10, if unsaturated, H=t+x+(x-1)/(t-1)>=x+m/2, because x>=(t+1)/2, equivalent to t>=2. At x=m/2=t+1/2 the profile is saturated. Endpoints also agree or dominate. This proves (4).

Take a fractional allocation x_i=s*m_i/n across the blocks. Equation (4) gives sum H_i(x_i)>=n f(s/n). To maximize the sum under total budget s, sort all linear segments from all blocks by decreasing slope, breaking ties in within-block order, and consume their lengths up to total s. This is feasible because the slopes are nonincreasing within each block. It is optimal: every earlier segment has at least the slope of every later segment, so exchanging a positive allocation from a later to an unsaturated earlier segment cannot reduce the total. (Equivalently the value is the integral of the s largest available slope units.) All segment lengths and s are integers; thus the allocation has integer coordinates, and all but at most one block are at a knot. On that exceptional block take the integer construction above, with loss strictly less than one. Therefore the integer number covered is strictly greater than n f(s/n)-1, which implies (1). Extend any set of at most s centers to exactly s if needed. The algorithm is constructive (spanning tree, pruning, rational slope sort, and explicit centers); elementary implementations are polynomial time.

For sharpness of the lower envelope on orders divisible by 10: a path has each closed neighborhood of size at most 3. In B_m (n=5m), write U for the four noncore vertices per central vertex. A closed neighborhood contains at most two vertices of U: a core sees at most its two supports, a support sees itself and its terminal, and a terminal sees itself and its support. Thus pi<=2s+n/5. In the corona on n/2 core vertices every center can cover at most one of the n/2 leaves; hence pi<=s+n/2. All graphs have pi<=n. For each fixed s choose the witness corresponding to the least bound; together with (1) this proves exactness.

## 4. Matching augmentation: exact all-order theorem

We invoke the published Goddard–Henning Theorem 3: for a nonstar even-order tree T, min_P gamma(T+P) is the smallest integer s with pi_T(s)>=n-s. Necessity follows because adding a perfect matching adds at most one newly dominated vertex per chosen center. Sufficiency is their matching-completion theorem (choose an optimal partial dominating set with a maximum boundary, pair its undominated vertices to distinct chosen vertices, and handle a possible star residue). The paper's §2 proof and the nonstar even-order hypothesis are the exact dependency; no claim that arbitrary graph complements always permit such completion.

Let

    s = max(ceil(n/4), ceil(floor(4n/5)/3)).

If 15s>=4n, (1) suffices: 4s>=n, 3s>=4n/5, and 2s>=n/2, so every term in the envelope is at least n-s. Suppose henceforth r=4n-15s>0. Since 3s>=floor(4n/5), we have 1<=r<=4. Moreover s>=n/4, so n>=4r (equivalently 4s>=n). We prove the missing rounding cases constructively using the same short-spider partition.

Let q be the number of blocks and A=q plus the number of pure two-long-arm blocks (t=2,l=0, P5). If s<=q, choose one center in each of s blocks covering at least 3 vertices per block; 3s>=n-s. If q<s<=A, choose one center in every block, then switch s-q pure P5 blocks to their two supports, gaining exactly two vertices per extra center. The integer one-center coverage g_i satisfies g_i-2>=m_i/5 for all blocks: for P3 use its middle (g=3); for stars g=m; for other blocks g=t+l+1 and 5(t+l-1)>=2t+l+1, since either t>=2 or t=1,l>=1. Thus this choice covers at least 2s+ceil(n/5)>=n-s, by 3s>=floor(4n/5).

It remains to consider s>A. Start with one center in each block, but use both supports on every pure P5 block. Write a_i for its current center count (1 or 2), C_i for its covered count, d_i=C_i-a_i, D=sum d_i, and e=s-A>0. Let p count the pure long-arm blocks (l=0,t>=3). For each such block put c_i=t_i-1>=2; its order is 2c_i+3, d_i=t_i=(m_i-1)/2. Completing it by replacing its head by all t_i supports costs c_i extra centers and gains c_i+1 covered vertices. All other blocks have b_i=2d_i-m_i>=0. Indeed P3 and pure P5 give b_i=1, a star gives b_i=m_i-2, and t>=1,l>=1 gives b_i=l-1. Let b=sum_{nonlong} b_i, so

    D=(n+b-p)/2.

After completing h chosen pure long-arm blocks, spending any remaining slots on uncovered individual vertices gains at least one per slot until saturation. Thus it suffices to complete

    h=max(0,n-2s-D)=max(0,(p-b)/2 - (2s-n/2))

blocks, with total completion cost at most e. This is an integer; p-b is even because n is even. If h=0 no completion is needed. Otherwise p>0, h<=p/2, and we show the h smallest costs fit.

Write C=sum_{long} c_i and c=C/p>=2. The h smallest have sum at most h*c. On a nonlong block the elementary inequality

    4m_i/15 - a_i >= -2 b_i/3

holds: equality for P5, -1/5>=-2/3 for P3, stars have m_i>=3 and b_i>=1, and all other blocks have m_i>=4,a_i=1,b_i>=0. Each long block contributes (8c_i-3)/15. As 15s=4n-r,

    e=s-A >= (8C-3p-10b-r)/15.

Since 2s-n/2=(n-4r)/30 and n>=2C+3p, when h>0 we get

    e-h*c
      >= C/30 - p/5 + b(c/2-2/3) + c(n-4r)/30 - r/15
      >= [(2c^2+4c-6)p - (4c+2)r]/30 + b(c/2-2/3).

If p>=r this is nonnegative, because c>=2 gives 2c^2+4c-6 >= 4c+2 and c/2>=2/3.

If p<r<=4, then p<=3. For p=1 the integer h cannot be positive since h<=p/2. For p=3, parity makes b odd and >=1, hence h<=1; h=1 would force 2s=n/2, giving n=4s=4r<=16, impossible because three long blocks use at least 21 vertices. For p=2, positive h forces h=1,b=0 and 2s=n/2, hence n=4r<=16 and n>=14; the only multiple of 4 is n=16, r=4, s=4. There must be exactly two blocks of orders 7 and 9: a remaining block would add at least 3 to the minimum 14. Their costs are 2 and 3, A=2, e=2, so complete the cheaper block. This exhausts the exceptional cases. Thus pi_T(s)>=n-s in every admissible order, and the published theorem gives F(n)<=s.

For the matching lower bound, a path has maximum degree at most 3 after augmentation, so any dominating set has size >=ceil(n/4). For the second lower bound, take c=ceil(n/5) central vertices joined as a path. Distribute n-c noncentral vertices among at most two arms of length one or two per central vertex (capacity 4c>=n-c). Choose a full pair of length-two arms at the first core when n>=6; for n=4 use arms of lengths one and two. The resulting tree is nonstar. Each original closed neighborhood contains at most two noncentral vertices, and the added matching can contribute at most one further noncentral vertex per center. Thus gamma(T+P)>=ceil((n-c)/3)=ceil(floor(4n/5)/3) for every P. Maximizing over the two witnesses proves (2). The source's sharp asymptotic family is the special case n=5m. This is one original Mm problem, not an extra count for the envelope or its weighted-burning consequence.

## 5. Sharp corrected high-delay weighted burning bound

In the uniformly weighted model with common delay W, a source at round i reaches exactly the ordinary closed ball of radius floor((B-i)/W) by deadline B; for arbitrary delays bounded by W these balls still suffice. Trace every activation backwards to a source for the converse at uniform weight. If a scheduled source is already active, skip it; earlier activation only helps. This is the covering characterization in the weighted-burning paper.

For W<=B<=2W, there are s=B-W radius-one slots and W radius-zero slots. Thus at uniform W, completion by B is equivalent to pi_G(s)>=n-W; for general weights it is sufficient. For W<=n with W>=ceil(4n/15), the integer B* in (3) lies between W and 2W: the first term requires W>=n/4 and the second W>=4n/15. Also B*>=n/2, because the second term is >=(2/5+2/15)n>n/2. These bounds ensure each of 3(B*-W), 2(B*-W)+n/5, (B*-W)+n/2, and n is >=n-W. By (1), even after flooring, the integer coverage threshold holds. This proves (3). For W>=n, direct activation gives b_w<=n.

If W>=2n/5, the first term in (3) dominates and the path at uniform W attains it (the sum of the radius-one and radius-zero path capacities is 3B-2W). If 4n/15<=W<=2n/5 and n=5m, the second term dominates and B_m with uniform W attains it by the noncore counting argument: for B in [W,2W], coverage of U forces 2B-W>=4m; smaller B<W cannot suffice when W<n. This gives the exact worst case on these orders. The two formulas coincide at W=2n/5. At n=15t,W=4t the second term equals 8t, attaining ratio 4/sqrt(15). For x=W/n in [4/15,2/5], the unrounded second term divided by sqrt(nW) is (2/5)/sqrt(x)+sqrt(x)/2, decreasing there, so bounded by 4/sqrt(15). On [2/5,1], the first-term ratio (1+2x)/(3sqrt(x)) decreases to x=1/2 then increases to 1, with endpoint values <=1. Taking ceilings proves the asserted uniform high-delay factor. This is sharp up to unavoidable integer rounding, and says nothing about optimal constant for W<4n/15. The source's algorithmic approximation questions and the classical W=1 conjecture are untouched.

As a further equivalent consequence of (2) and the two-radius cover, the least q that guarantees all n-vertex trees of even order can burn in two ordinary q-source rounds is precisely F(n): a radius-one union with q centers must leave at most q vertices. The same proof of pi applies to all trees, including stars. This consequence is not another original count.

## 6. Evidence, priority, and remaining review obligations

The exact analytic proof does not depend on computational checks. The accompanying checker independently computes literal neighborhoods, all subsets for every unlabeled tree through order 13, constructive covers, high-delay arithmetic, and the sharper matching rounding construction through even order 16 plus seeded larger cases. Local Python/NetworkX result: PASS 11,649 block breakpoints, 2,286 unlabeled trees, 30,202 exact profiles and schedules, 1,500 random schedules, 33,267 high-delay inequalities; matching cover cases first=16,084, profile=5,460, completion=3,955, slope2=668. All computations use integer or exact rational arithmetic.

Primary authors' PDF text directly retrieved on 2026-12-05: §§2,7 explicitly pose Problem Mm, Theorem 3 supplies the reduction, and the same B_m graph family is already in that paper. The PDF screenshot service returned an access error for the relevant pages; source text was accessible. The literal finite extremal formula (2) and neighborhood envelope (1) are the new results; not the source's lower witness or matching-completion theorem. Bounded searches of exact paper title, "4n/15" + domination + perfect matching, partial domination of trees, and 2026 matching augmentation found no later resolution; Das (2017) and Bujtás–Henning–Klavžar (2024, minimum degree at least 3) are relevant partial-domination literature. Not exhaustive priority certification. Exact source statement, published Theorem 3 and entire all-order proof require two independent persistent reviews before promotion. The source's distinct maximum-over-matchings subcubic asymptotics is not solved here.

The burning source and prior A46 graph proof are separately documented at [weighted burning](../../vertex-weighted-burning-conjecture/README.md); the two source originals are not equivalent, even though both use the same local family and partial-domination inequality.

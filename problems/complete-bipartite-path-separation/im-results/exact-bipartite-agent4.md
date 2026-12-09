# Exact vertex-separating path numbers of all complete bipartite graphs

Agent 4, 2026-12-01. Complete candidate refinement of Biniaz et al., *On Separating Path and Tree Systems in Graphs*, DMTCS 27:2 #12 (2025), §3, DOI 10.46298/dmtcs.12743. The earlier [balanced-word interval](balanced-word-interval-agent4.md) is superseded as a statement of the remaining mathematical gap, but its entropy and highly unbalanced corollaries remain valid. Independent review and complete priority assessment pending; no verified original-problem count increment.

## 1. Exact formula

Let 1 <= a <= b. A weak vertex-separating path system distinguishes every two vertices by membership in a simple path (singletons allowed). The covered version additionally covers all vertices. Write f_e(K_{a,b}) for the minimum number of paths, where e=0 or 1 for the two conventions.

For k>=1 let V_{k,e} be all subsets of [k], with the empty set deleted if e=1. Put N=2^k-e. Let H_{k,e}(a) be the sum of the cardinalities of the a heaviest subsets, and L_{k,e}(b) the analogous sum for the b lightest. These are explicit binomial sums over the weight layers: greedily consume capacities binom(k,w), starting at the appropriate end (omit w=0 if e=1). Let D=L_{k,e}(b)-H_{k,e}(a).

**Theorem 1.** There is a system with at most k paths if and only if

    a+b <= N, and
    D <= 0    when k>=2 and a+b=N;
    D <= k    otherwise.

Consequently f_e is the least positive k satisfying the displayed test. The test and a construction of optimal paths are polynomial in the explicitly given number a+b of vertices.

Equivalently, if q is the earlier least k with a+b<=2^k-e and D<=k, then f_e=q except for the following precisely characterized infinite family:

    k=2^s-1, s>=2,
    w=(k+1)/2, M=binom(k,w),
    a=2^(k-1)-(M+1)/2,
    b=2^k-e-a.

For these pairs q=k and f_e=k+1. In particular K_(2,6) weak and K_(2,5) covered are the first exceptions; K_(46,82) weak and K_(46,81) covered are the next. There are no gaps at nonsaturated orders.

## 2. Word formulation and necessary conditions

A collection of k paths assigns to each vertex its subset of coordinates corresponding to paths containing it. Separation means all words distinct; coverage excludes the empty word. In K_(a,b), the vertex set of a nonempty simple path is exactly a set whose side cardinalities differ by at most one: arrange its elements alternately. Thus feasibility is equivalent to disjoint families A,B in V_{k,e}, with |A|=a, |B|=b, and

    |d_i(B)-d_i(A)|<=1 for every i,

where d_i counts selected words containing coordinate i. Empty coordinates can be omitted. Capacity and D<=k are necessary by summing degrees. If every word is used and k>=2, the total degree at each coordinate is 2^(k-1), even; the difference must then be even and hence zero. Thus D<=0 is necessary at saturation. The sole capacity-feasible k=1 case is e=0,a=b=1, and is immediate.

The universe weight for k>=2 is 2T=k*2^(k-1), where T=k*2^(k-2), independent of e.

## 3. Simultaneous balancing of disjoint families

**Lemma 2 (multicolor balancing).** Let a finite family of subsets be invariant under all permutations of its k coordinates. Given any coloring of its subsets in finitely many colors, one can recolor it, preserving every color's count in every weight layer, so that each color's coordinate degrees differ by at most one.

Proof. Minimize the sum, over colors and coordinates, of squared coordinate degrees, subject to the given color-layer counts. Suppose some color c has d_i(c)-d_j(c)>=2. For every transposition-pair S,S' with i in S, j not in S, and S' obtained by exchanging i,j, create a directed edge from color(S) to color(S'). Its outdegree minus indegree at color t is D_t=d_i(t)-d_j(t). Loops may be discarded. The sum of D_t is zero. From c there is a directed path to some color u with D_u<0: otherwise the reachable colors have positive total outdegree minus indegree but no outgoing edge, impossible. Take a simple such path. Swap the colors on each of its represented transposition-pairs. The pairs are distinct; intermediate colors have unchanged coordinate degrees, while c loses one at i and gains one at j and u does the reverse. All weight-layer counts are preserved. The change in the squared-degree objective is 4-2(D_c-D_u)<=-2, contradicting minimality. This proves the lemma, and the same decreasing exchanges give a terminating algorithm.

The ordinary single-family balancing lemma is the two-color special case; it can also be implemented by the direct exchange of a selected word containing an overrepresented coordinate for its unselected transposition.

**Corollary 3.** If capacity holds and D<=0 then the required disjoint A,B exist.

Proof. Assign B the b lightest words and A the a heaviest, resolving ties disjointly; the unselected words form U. Signed colors of A,U,B are -1,0,+1. Their total signed weight starts at D. Reverse the sorting to place larger signed colors in heavier weight layers. The maximal signed weight is H(b)-L(a)>=0 because b>=a and all weights are nonnegative. Whenever the current signed weight is negative, there must exist two adjacent weight layers containing respectively a larger and a smaller signed color. Otherwise the maximum signed color of every lower layer is at most the minimum signed color of the next, which is already the maximum-weight assignment. Exchange two such words. This raises the signed weight by 1 or 2. All weight layers are present consecutively (possibly starting at 1). Stop at signed weight 0 or 1. Apply Lemma 2 to the three color classes. The two used classes now each have degrees within one of each other and their total weights differ by 0 or 1. If their average degrees lie between the same consecutive integers, their coordinate degrees differ by at most one. The only other possibility is that the larger total weight is a multiple of k and exactly one greater than the smaller total: its degrees are all equal and the smaller degrees are that value or one less. This establishes feasibility. At saturation with k>=2 the signed total is even, so the crossing is necessarily zero.

## 4. The central signed layer lemma

The following new balancing argument is the decisive step. It applies to a slightly broader pair of parameters than needed in Theorem 1.

**Lemma 4.** Let j>=2 and k=2j-1 or 2j. In the complete family of j-subsets of [k], prescribe p words of color -1, p+1 of color +1, and a positive number of unused words of color 0. There is a coloring with these counts for which every signed coordinate degree is 0 or 1.

Proof. Among the colorings with these counts minimize the potential P=sum_i d_i^2, where d_i is the sum of the signed colors of all words containing i. We have sum_i d_i=j. For coordinates i,t, pair words containing i but not t with their transposition partners. If a pair has colors c,c' in that orientation, swapping them changes d_i by -g and d_t by +g for g=c-c'. The potential change is 2g(g-(d_i-d_t)). If d_i-d_t>=3, at least one pair has positive g, since the sum of the pair differences is d_i-d_t. As g is 1 or 2, this strictly decreases P. Hence the degree range is at most two.

Since 0<j/k<1, a minimum not already in {0,1} must have extrema (-1,1) or (0,2). Let H and Z be the sets of coordinates attaining the high and low extrema, respectively; E=H union Z, and M is the set of middle coordinates. Both H,Z are nonempty. In the (0,2) case, 2|H|+|M|=j, so |M|<=j-2 and |E|>=k-j+2>=j+1. In the (-1,1) case, |H|-|Z|=j, so |E|>=j+2 and |M|<=k-j-2<=j-2. In either case,

    |E|>=j+1,  |M|<=j-2.                         (4)

Let U be the unused family. We establish three facts about a bad minimum.

(a) **U is invariant under every permutation of E.** For i in H and t in Z the degree gap is two. A transposition-pair of color difference g=1 is impossible by strict improvement. If there is a pair consisting of one unused and one used word, its difference is therefore -1. Because the sum of pair differences equals two, some other pair has difference +2. Swap this latter pair; the degrees at i,t exchange their values, with unchanged potential. The former pair, which is distinct and untouched, now gives a strict decrease (use the reverse orientation). This contradicts global minimality. Thus no i,t transposition moves an unused word into a used word. All high-low transpositions preserve U, and they generate the full permutation group on E.

(b) **No favorable difference-one swap can cross E and M.** Suppose a coordinate in E and one in M have degree gap one, and their oriented word-pair has color difference +1. Swapping the pair preserves P, exchanges those two coordinate degrees, and changes exactly one unused word into one used word and vice versa. The new coloring is another bad minimum, with extreme set E' obtained by replacing the involved coordinate i in E by t in M. By (a), the old U and new U' are invariant under permutations of F=E minus {i}. Consequently the two-word symmetric difference U triangle U' is invariant under these permutations. Its words differ in the membership of i and t, so cannot be exchanged by permutations of F; each is separately invariant. Thus each either contains all of F or contains none of F. Both alternatives are impossible: |F|>=j and each word contains one of i,t outside F, while the complement of F has size |M|+1<=j-1. This proves (b).

(c) **U is invariant under every transposition between E and M.** Suppose otherwise, and let W be a used word whose transposition between i in E and t in M is unused. By (a), its whole orbit under permutations of E is used, and the whole orbit of its unused neighbor is unused. If W contains t and not i, then every word W' in its E-orbit misses at least |E|-(j-1)>=2 extreme coordinates. Choose W' missing both some high and some low coordinate (possible by full E-permutation symmetry). Swapping t with either missing coordinate produces an unused word, since that word is in the orbit of the original unused neighbor. If W' has color -1, swapping with the high coordinate is a favorable difference-one move; if it has color +1, swapping with the low coordinate is such a move. Both contradict (b). If W contains i and not t, its E-orbit instead has at least j-|M|>=2 extreme coordinates in each word. Choose W' containing both a high and a low coordinate. Swapping either of them with t produces an unused word. Now color +1 gives a favorable move with the high coordinate, and color -1 gives one with the low coordinate. Again (b) is contradicted.

By (a) and (c), U is invariant under the full permutation group on [k] (when M is empty, (a) alone suffices). The complete j-layer is transitive, so U must be empty or the whole layer. It is neither: unused words are prescribed positive, and there is at least one used +1 word. Contradiction. Thus the minimum has all d_i in {0,1}, proving Lemma 4.

**Algorithmic refinement.** A bad coloring always admits a potential-decreasing sequence of at most three transposition-pair swaps, with all preliminary swaps preserving P. Indeed first try a direct decrease. If none exists the extrema have range two. If a high-low boundary pair involves an unused word, the two-swap operation in (a) decreases P. Otherwise U is E-invariant. If a favorable E-M difference-one pair exists, swap it; the new unused family cannot be E'-invariant by the symmetric-difference argument in (b), so a direct decrease or the two-swap operation in (a) is now available. If no such pair exists, (c) gives the same impossible full invariance. The procedure is finite and polynomial in the size of the complete j-layer: each strict decrease is at least two, the potential is O(k binom(k,j)^2), and searching coordinate pairs and word pairs is polynomial. The implementation uses exactly these moves rather than exhaustive search over colorings.

## 5. Sufficiency when the minimum signed weight is positive

Suppose 0<D<=k and capacity holds. At saturation this is excluded by necessity, so assume a+b<N. Assign the lightest b words to B and heaviest a to A, disjointly resolving ties. Write j_A for the minimum weight in A, j_B for the maximum weight in B; j_A>=j_B. If j_A>j_B, balance A and B independently by the ordinary family lemma, preserving their weight-layer separation, and permute the coordinates of each independently to put the larger degrees first. Since their totals differ by at most k and the difference is nonnegative, the resulting coordinate differences are all 0 or 1. To see the only nontrivial case, write W_A=kx+r_A and W_B=k(x+1)+r_B; then r_B<=r_A, so the high coordinates of B are a subset of the high coordinates of A.

Otherwise there is one common boundary layer j=j_A=j_B. Let p>=1 be the number of A words in this layer and q>=1 the number of B words in it. A contains all heavier layers, B all lighter layers, and all unused words lie in layer j. Since the families are disjoint, W_A+W_B<=2T, so D>0 implies W_A<T, and D<=k implies W_B<=(2T+k)/2=T+k/2.

If k=2m, the weight of all words with weight>m is exactly T, by the identity

    sum_{w=m+1}^{2m} w binom(2m,w)
      = 2m sum_{r=m}^{2m-1} binom(2m-1,r) = T.

If j<=m then W_A>T; if j>=m+1 then W_B>=T+j>T+k/2. Both contradict the preceding inequalities. Thus no common layer arises for even k.

If k=2m+1 with m>=1, put w=m+1 and M=binom(k,w). The total weight of layers strictly above w, and also of layers strictly below w, is

    T - w M/2.

Indeed the two binomial half sums on 2m differ by the central coefficient, and w M=k binom(2m,m). The weight of all layers at or above w is T+w M/2; likewise the weight of all layers at or below w is T+w M/2. If j<=m then W_A>T. If j>=m+2 then W_B>=T+w M/2>T+k/2, since binom(2m,m)>=2. Hence j=w. All noncentral layers contribute identical coordinate degrees on the two sides, by permutation symmetry and their equal total weights. Therefore D=w(q-p), and 0<D<=k=2w-1 forces q=p+1. The central layer has a positive number of unused words. Lemma 4 assigns its words so that their signed degrees are 0 or 1, exactly what is needed. This completes the proof of Theorem 1 for every k,a,b,e.

## 6. Exact exceptional family

At saturation and k>=2, L(b)=2T-H(a). The earlier q test permits H(a)>=T-k/2, but exact feasibility requires H(a)>=T. For even k=2m, the heavy family of all weights>m has weight T, and the preceding possible heavy total is T-(m+1)<T-k/2. Thus there are no exceptions.

For odd k=2m+1, w=m+1, M=binom(k,w), the heaviest layers strictly above w contain 2^(k-1)-M words and have total weight T-wM/2. Each additional word of weight w adds w. If M is even, the last total below T is T-w<T-k/2. If M is odd, precisely one heavy-family size has total in [T-k/2,T): it is the one with (M-1)/2 central words, namely a=2^(k-1)-(M+1)/2. Its total is T-w/2; the preceding one is T-3w/2<T-k/2. All claimed sizes are valid with a<=b for k>=3.

The binomial coefficient binom(2w-1,w) is odd exactly when adding w and w-1 in binary has no carry, by the elementary mod-two identity (1+x)^(2^t)=1+x^(2^t) and expansion over the binary digits of the upper index. Equivalently w AND (w-1)=0, so w is a power of two. This yields exactly the listed k=2^s-1. The capacity at the exceptional order makes k the earliest possible dimension. At k+1 the order is nonsaturated and the weight inequality remains valid (append 0 to a light family and 1 to a heavy family). Thus the optimum is exactly k+1.

## 7. Effective construction and verification

The theorem gives a finite binomial-sum decision test; the first feasible k is at most a+b (singleton paths). For the constructive complexity, let n=a+b. The extreme families can be enumerated by weight layers while storing only n words; skipped words are already used, so each choice needs at most n+1 enumerated candidates. In Corollary 3 maintain counts by layer and color; a negative signed weight can be increased by a swap between adjacent layers, found from their nonzero counts, and there are at most nk such swaps. An unused word can be found by enumerating at most n+1 candidates. For Lemma 2, represent the unused family implicitly as the complement. Every unequal-color transposition pair has at least one used word and is found by scanning the used words. The unused degrees are the common universe degree minus the sum of the two used degrees. Use the centered sum of squared degrees (subtract each color's fixed average before squaring); its value is O(kn^2), even when the unused family is exponentially large, because each used degree is bounded by n and each unused deviation by 2n. It decreases by exactly the same integer increments as the uncentered potential. All searches and transpositions are polynomial in n,k. Separate-layer family balancing is similarly polynomial. In the critical common-layer case, every word outside the central layer is used and binom(k,(k+1)/2)<=2^(k-1), so 2^k<=2(n+e). Thus explicit central-layer enumeration and Lemma 4 are polynomial in n. Finally alternate the vertices in each nonempty coordinate to output the paths.

The standalone Python 3 implementation [exact_bipartite_agent4.py](../sims/exact_bipartite_agent4.py) constructs explicit membership families and independently checks the degree constraints. The local replay gave:

    tiny exhaustive comparisons: 35
    constructive certificates: 1416
    formula rejections: 1339
    signed-layer initial states: 8599
    decreasing repairs: 21988

The tiny comparisons enumerate every ternary coloring of the binary cube for k<=3. The constructive sweep covers all capacity-feasible side-size pairs for k<=6, plus fixed-seed tests at k=7..10 and highly unbalanced sparse cases. The signed-layer test exhausts all colorings with signed color sum one and positive unused count for (k,j)=(3,2),(4,2),(5,3), and samples (7,4),(8,4),(9,5),(10,5). These finite checks are not the proof of the all-parameter theorem; the potential arguments above supply that proof.

The previously established exact highly unbalanced formula, equality for equal/adjacent sides, and sharp fixed-part-ratio entropy asymptotic remain useful simplifications of the new exact criterion; see the earlier manuscript. No unresolved one-bit mathematical gap remains in this candidate.

## 8. Source and priority boundary

Biniaz et al., DMTCS 2025, Table 1 and §3, [source](https://dmtcs.episciences.org/articles/15665/download#page=3), give asymptotic order for vertex-separating paths in complete bipartite graphs. Their definition includes the optional coverage convention. The exact all-pair formula here is a refinement, not a purported resolution of a separately numbered open problem in that paper. A dated scoped public search on 2026-12-01 for exact complete-bipartite vertex-separating path numbers returned the original asymptotic result and distinct strong edge-separation results (Fernandes et al., DOI 10.1016/j.disc.2026.115100); Rosendahl's identifying cycles work is a different feasibility problem. No matching exact formula was found in that limited search. Full priority review and two independent mathematical reviews are requested before any stronger status or original-solution count claim.

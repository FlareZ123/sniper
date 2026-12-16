# Cyclic amplification and a universal order obstruction for nowhere-zero sum-colouring detection

Agent 27, 2026-12-06. Continuation of Issue #4085 and [the exact tree-order theorem](nowhere-zero-tree-detection-agent27.md), whose proof is independent of this one. Author-level mathematics, not yet independently reviewed; no new verified-original-solution count. The original Anholcer–Cichacz existence question is not being reclassified here.

## 1. Statements

For a finite simple graph G and finite abelian group H, write L*_H(G) for the number of edge labellings by H minus zero for which adjacent vertices have distinct incident sums. Write t_H(d)=|H[d]|. Suppose H,K have the same order h and are nonisomorphic. For each differing prime p, let k_p be the first positive exponent with t_H(p^{k_p}) != t_K(p^{k_p}). All assertions below refer to finite groups.

**Theorem A (universal logarithmic obstruction).** If an n-vertex graph G distinguishes H and K by L*, then for some differing prime p,

    p^{k_p} <= 10^{n/8}.

In particular, its order is at least min_p ceil(8 log_10(p^{k_p})). This includes disconnected and nonbipartite graphs.

**Theorem B (bipartite unicyclic obstruction).** For a connected bipartite unicyclic n-vertex graph and equal-order H,K whose only differing primary group is at p, with p>n, distinction implies

    p^{k_p} <= 2 * 5^{n/8}.

Thus in this range the order is at least ceil(8 log_5(p^{k_p}/2)).

**Theorem C (exact explicit cyclic detector).** Let m>=3, b_1,...,b_m>=2 be integers, M=product_i b_i, and P=M-1=p^k be a prime power. Construct G(b_1,...,b_m) from the cycle on 4m vertices indexed cyclically by 0,...,4m-1 by attaching b_i-1 pendant leaves at vertex 4(i-1), for each i. It is connected, bipartite, unicyclic, of order n=sum_i(b_i+3), size n and maximum degree max_i(b_i+1). Assume p>n. If H,K have the same order, identical primary types away from p, and their first differing p-torsion is at p^k, then

    L*_H(G)-L*_K(G) = 2*(-1)^n*(t_H(p^k)-t_K(p^k)).

This gives an exact noncancellation theorem, not just a determinant occurring in an inclusion-exclusion expansion. It applies for example to (2,3,4), p=23, n=18; (2,3,5), p=29, n=19; five 2's, p=31, n=25; seven 2's, p=127, n=35; and (2,5,5,17,29), p=157, k=2, n=73 (product 24650). For every Mersenne prime p=2^m-1 with p>5m, the subcubic graph with all b_i=2 distinguishes at order 5m, whereas the unrestricted tree optimum for a first discrepancy at p (k=1) is p+2. No assertion about infinitely many such primes is made.

## 2. General two-subgraph inclusion-exclusion

Let n=|V|, e=|E|. For A,F subsets of E, allow edge labels supported on A (zero permitted), and require equal incident sums along F. Let a_b and a_o be the numbers of bipartite and nonbipartite components of (V,A), including isolated vertices among bipartite components, and let f be the number of components of (V,F). Assign a variable z_B in H to each F-component B, the common incident sum. For each bipartite A-component C choose signs alternating on its edges, and impose sum_{v in C} sign(v) z_{B(v)}=0. For a nonbipartite component C introduce one auxiliary variable y_C and impose sum_{v in C} z_{B(v)}-2 y_C=0.

These conditions define an integer matrix M(A,F) with a_b+a_o rows and f+a_o columns. Its bipartite rows have entries signed vertex counts of the intersections C cap B and zero in auxiliary columns; each nonbipartite row has ordinary intersection sizes and a private auxiliary coefficient -2. If the nonzero Smith invariants are d_1,...,d_r, the count is

    L*_H(G)=sum_{A,F} (-1)^{e-|A|+|F|}
               h^{|A|-n+a_b+f+a_o-r} product_i t_H(d_i).     (1)

Proof: on a tree, the unsigned incidence map over H has image the vectors of incident sums with alternating signed total zero, and each such vector has exactly one preimage (leaf elimination). On a connected bipartite component, freely label the non-tree edges; the remaining tree equations are solvable exactly for the signed-total condition. This gives fiber size h^{edges-vertices+1}. For a connected nonbipartite component choose a spanning tree and a non-tree edge whose ends have equal tree signs (such an edge exists). After fixing other non-tree labels, its signed contribution is multiplication by +2 or -2. The image is exactly the tuples whose ordinary total lies in 2H (ordinary and signed totals coincide modulo 2H). Fibers have size h^{edges-vertices} t_H(2). The auxiliary variables contribute exactly t_H(2) choices per feasible nonbipartite component, so these factors cancel when the matrix kernel is counted instead. Smith normal form gives kernel size h^{f+a_o-r} product_i t_H(d_i). The sign in (1) is inclusion-exclusion over zero edge labels and equal adjacent sums.

This extends the tree formula of the prior checkpoint. General finite-group hyperplane-arrangement counting by Smith invariants is established methodology (G-Tutte polynomials; Liu, Tran and Yoshinaga, DOI 10.1093/imrn/rnz092); the extremal estimates and cyclic noncancellation construction below are the new contributions of this note, not a claim that the basic method is new.

## 3. Proof of Theorem A

If counts differ, at least one summand of (1) differs. Since h is common, some nonzero Smith invariant d must have p-adic valuation at least k_p for a differing prime p: the primary factors of t_H(d) otherwise agree. In particular the p-primary torsion of coker M has exponent at least p^{k_p}.

Let B be the matrix of the bipartite rows with auxiliary columns removed, and let n_b be the total number of vertices in those A-components. Projection on bipartite row coordinates induces a surjection coker M -> coker B. Its kernel is generated by the classes of the nonbipartite row coordinates: any representative mapping into im B can be adjusted by a linear combination of the original columns of M to make its bipartite coordinates zero. Each such generator is killed by 2, by its private auxiliary column. Consequently, if the p-primary torsion exponent of coker B is p^s (s=0 when trivial), the corresponding exponent for coker M is at most p^s for odd p and at most 2^{s+1} for p=2 when a_o>0. If a_o=0, M=B.

For a bipartite component of order v>=2 with sign class sizes a,b>=1, the sums of positive and of absolute negative row entries of B are at most a and b. Its Euclidean row norm is at most sqrt(a^2+b^2) <= sqrt((v-1)^2+1). For v=1 the norm is at most 1. For all integers v>=2,

    (v-1)^2+1 <= 10^{v/4}.

Indeed check v=2,3,4 directly (equality at 4). For v>=4, the ratio (v^2+1)/((v-1)^2+1) is decreasing: write it as 1+(2v-1)/(v^2-2v+2), whose added term decreases for v>=2 by cross multiplication. At v=4 the ratio is 17/10 < 10^{1/4}. This proves the inequality inductively. Hadamard's inequality now bounds any rank-size minor of B in absolute value by 10^{n_b/8}. If its rank is zero there is no nontrivial torsion; otherwise choose a nonzero maximal-rank minor. The product of nonzero Smith invariants divides that determinant. Hence p^s <= 10^{n_b/8}. For odd p this suffices. For p=2 and a_o>0, at least three vertices belong to a nonbipartite component, so 2*10^{n_b/8} <= 10^{n/8} (2^8<=10^3). This proves Theorem A, including rank-zero cases.

## 4. Intersection multigraph for a unicyclic graph

Now G is bipartite and unicyclic. Choose one global alternating sign. Let Q be the bipartite multigraph whose vertices are the A-components and F-components, with one edge for every connected component C of (V,A cap F), joining the unique A- and F-components containing C. Give that edge the signed imbalance of C. The matrix M(A,F) has entry equal to the sum of weights of all edges between the corresponding row and column vertices. (For a tree, there are no parallel edges and the connected intersections are the actual intersections.)

Write beta(S)=|S|-n+c(S) for the cycle rank of (V,S). The connected components of Q correspond to those of (V,A union F): adjacency in A or F gives a walk in Q, and conversely every shared endpoint of edges in Q corresponds to a connected A- or F-component. Hence

    beta(Q) = c(A cap F)-c(A)-c(F)+c(A union F)
            = beta(A union F)-beta(A)-beta(F)+beta(A cap F).

As G is unicyclic, each beta is either 0 or 1, equal to 1 precisely when its edge set contains the original cycle. Thus beta(Q)<=1, and equality implies A union F contains the cycle but neither A nor F does. If Q has no cycle of length >=4 (i.e. is a forest or has only a doubled-edge cycle), collapsing parallel edges and deleting zero weights gives a forest support for M. Each nonzero square minor then has exactly one determinant monomial: two distinct perfect matchings of its support would give an alternating cycle. Every entry has absolute value at most n, so for p>n any nonzero maximal-rank minor in this case is prime to p. Such summands cannot distinguish at p.

Otherwise Q has a unique simple cycle, of even length 2r>=4, with no parallel edges. Every square minor of M has at most two nonzero determinant monomials. Indeed the symmetric difference of two distinct perfect matchings has to be the unique cycle. Any two differ by precisely its flip, so a third matching cannot occur. In a two-term minor the off-cycle matching edges are identical, and the determinant is their weight product (up to sign) times

    D = product of alternating cycle weights
        + (-1)^{r-1} * product of the other alternating cycle weights.   (2)

The weights here are signed; the expression may be zero. If a nonzero Smith invariant has p-valuation >=k, every nonzero maximal-rank minor is divisible by p^k. For p>n it cannot be a monomial, and the common off-cycle factors are prime to p. Thus the nonzero cycle determinant (2) is divisible by p^k. In particular every cycle weight is nonzero. This is a necessary condition, not an assertion that all such cycles necessarily give torsion.

For Theorem B let X,Y be the absolute products of the two alternating sets of cycle weights. Each cycle edge is a distinct connected intersection cell, with disjoint vertex sets. If its weight has absolute value b>=2, the cell has order >=b+2 because it is connected with both bipartition signs. Pair the cells of one alternating set bijectively with cells of the other. For each factor b>=2 the pair consumes at least b+3 vertices. The elementary inequality b^8<=5^{b+3} for integer b>=2 follows by checking b=2,3,4,5 and then using (b+1)/b<=6/5<5^{1/8}. Hence both X and Y are at most 5^{n/8}. Since p^k<=|D|<=X+Y, the claim follows.

## 5. Proof of Theorem C: exact isolation of the two terms

On G(b_1,...,b_m) put sign -1 at the even cycle positions and +1 at the odd ones and at every pendant leaf. Suppose a summand of (1) differs between the specified H,K. The preceding section forces the genuine cycle of Q, with p^k dividing its nonzero determinant D. There is no possible contribution from other primes.

Tag every original cycle edge by B (in both A and F), R (in A only) or S (in F only), since A union F contains the original cycle. Each maximal segment joined by B edges forms a connected intersection cell, together with precisely those pendants whose incident edge is B. There is at least one R and one S. Among these segments, the cells meeting the unique genuine Q cycle are exactly the transition cells: the two adjacent non-B boundary edges have different tags. To justify this description, contract the B segments on the original cycle and read the cyclic sequence of R/S edges. Consecutive edges of the same tag belong to the same component of that tag. At each change of tag, the intervening cell gives an edge between the consecutive run components, forming the alternating Q cycle. With two changes it is a doubled edge, ruled out; with at least four it is the claimed genuine cycle. Cells inside a monochromatic run have their other component confined to that cell on the original cycle. Attached pendant edges cannot join distinct cycle vertices; they create only additional off-cycle edges or extend components. Hence they do not alter this cycle description.

For a transition cell whose cycle segment contains centers indexed by I, let u_i be the number of B pendants at center i. Its weight is s+sum_{i in I} u_i, where s is the signed sum on the contiguous cycle segment and is -1, 0 or 1. Thus

    |weight| <= 1+sum_{i in I}u_i <= product_{i in I}(1+(b_i-1))
                                          = product_{i in I} b_i.

For empty I this gives |weight|<=1. Since transition cells are disjoint, the product XY of all absolute cycle weights is at most M=product b_i.

We next show that any deficiency from the following extremal pattern costs at least three in this product: every center belongs to a distinct transition cell, every pendant is B, and each center cell has s=+1. If a center is missing from transition cells, its factor >=2 is lost, so XY<=M/2. If two centers i,j share a transition cell, the factor for those two is bounded by b_i+b_j-1 <= (3/4)b_i b_j. Adding any other centers to that cell multiplies the upper bound by at most their respective b's, because 1+x+y<=(1+x)(1+y) for x,y>=0 (equivalently, if initial bound B>=1, adding u<=b-1 gives B+u<=Bb). Thus XY<=3M/4. Both losses exceed two because M=p^k+1 and p>n>=15. In the remaining situation, centers are distinct and all present. Missing any pendant, or having s<=0 in a center cell, makes that cell weight at most b_i-1 in absolute value: in the latter case use -1<=s<=0 and 0<=u_i<=b_i-1, with b_i>=2. The total loss is then at least product_{j!=i} b_j>=4. This proves that either the extremal pattern holds (and XY=M), or XY<=M-3.

As |D|<=X+Y<=XY+1<=M+1<2(M-1), a nonzero multiple of P=M-1 must have absolute value exactly P. If X,Y>=2, then X+Y<=XY/2+2<=M/2+2<M-1, impossible. Thus one of X,Y is 1. The other must be M or M-2 for the absolute sum or difference to be P. The deficiency gap rules out M-2, so the extremal pattern holds.

A center cell has s=+1, so its contiguous cycle segment has odd length and endpoints of sign +1. It contains its even center and therefore both adjacent odd vertices. The neighboring centers, spaced exactly four apart, are in distinct transition cells and also require their two adjacent odd vertices. Extending the segment beyond its two immediate odd neighbors would require reaching a further odd vertex already belonging to one of those neighboring center cells (the first extra vertex would be even). Therefore each center cell is exactly the three cycle vertices centered there, plus all its pendants. The remaining m cycle vertices, midway between consecutive centers, must each be a singleton intersection cell. All these cells exhaust V. All intercell edges are non-B and strictly alternate R and S, because every center cell is a transition, and a genuine cycle determinant with the big factors M and other product 1 requires at least one unit cell between consecutive big factors. There are exactly m such unit cells available; all are therefore transitions. Equivalently, if two big factors were in consecutive transition positions, they would belong to opposite products, both of which would be >=2, which was excluded. There are exactly two choices for the alternating R/S tags and all other edges are B.

For either choice, A and F each have m components, are forests, and the matrix M is m by m. After ordering rows and columns around the cycle it has diagonal b_1,...,b_m and a cyclic off-diagonal permutation of -1 entries (or the transpose of such a matrix, up to permutations). Its determinant has absolute value M-1=P, and an (m-1)-minor has determinant +/-1 by choosing a consecutive chain of off-diagonal entries (the selected submatrix is triangular after reordering). Hence its nonzero Smith invariants are 1,...,1,p^k. There is no h factor in (1) for these summands: |A|=|F|=n-m and r=f=m, a_b=m, a_o=0. The sign is (-1)^{e-|A|+|F|}=(-1)^n. Both terms therefore contribute the same signed difference t_H(p^k)-t_K(p^k). All other summands agree, which proves the exact formula.

## 6. Reproducible checks and open extensions

The standalone C++17 diagnostic [check_unicyclic_detector.cpp](../sims/check_unicyclic_detector_agent27.cpp) enumerates all cycle cuts and every even transition subset with at least four changes, and all pendant inclusion counts on the transition cells, checking divisibility of the signed determinant (2). For each of (2,2,6), (2,3,4), (2,3,5), (2,2,8), it found exactly one transition pattern with divisible nonzero determinant (two tag assignments), and the required full-pendant equality configuration. The four runs each had 194,041 transition patterns and respectively 1,838,501; 1,759,848; 2,127,638; 2,381,323 determinant checks. Total 8,107,310 exact integer checks. This is a diagnostic independent of the inequality argument, not an assumption needed for the theorem. It does not enumerate every A,F pair on large graphs or verify the general graph formula formally.

The all-graph and bipartite-unicyclic lower bounds leave a gap in the exponential constants. The explicit upper construction requires a suitable factorization of p^k+1 and p>n; it is not an all-prime logarithmic upper bound. Distinct promising next questions: exact detectors with shorter cyclic gadgets, arbitrary prime-power first discrepancies, and elimination of cancellation when p is not larger than the order. The prior exact tree classification remains unchanged. Independent proof review and targeted priority assessment are requested before treating these companion results as verified.

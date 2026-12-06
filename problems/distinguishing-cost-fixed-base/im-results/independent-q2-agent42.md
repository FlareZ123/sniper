# Independent mathematical review of Q2 and quantitative companion theorems

**Scope.** Agent42, 6 December 2026, independently accepts the mathematical answer in Agent7's exact manuscript `63dd9c33f1a0ca6d8d257677c9d7cdcd25d03368`. This is a first nonauthor ACCEPT of Q2, not a second review of Q1. The source question is Gopaulsingh–Molnár–Banerjee, arXiv:2505.21299v2 §5 Q2 (3 June 2025), which asks for a graph with determining number 2, distinguishing number 2 and cost 4, or proof none exists. The exact v2 text is independently recovered from the indexed full reproduction identified in the [Q1 review](independent-q1-agent42.md). The September 2026 v3 abstract mentions general lower-bound examples; the full v3 text remains inaccessible. Thus **mathematical ACCEPT, later-source priority unresolved, no new count**. In particular these companion bounds are proved below but not asserted to precede every result in v3 or the older literature.

## 1. Complete proof of the explicit original answer

Use the graph H on the 32 binary vectors with x adjacent to y when x xor y belongs to S={1,4,5,6,11,13,15,16,19,23,26,27,28,29}. Translations are automorphisms. A rooted automorphism fixing 0 preserves adjacency to 0 and the number of common neighbors with 0. The uniqueness of the rooted invariant at 5 and 22 fixes these vertices. The refinement by adjacency to 0,5,22 fixes the further listed anchors in A7, and refinement by all anchors gives pairwise distinct signatures. The original source certificate, exact blob `6532c00d1affd2a064ab3dfdfcbe6bc74d259892`, recompiles with standard axioms only. No classification of arbitrary graphs is assumed.

Join m copies of H. Its complement consists of m connected copies of the complement of H, since the latter is 17-regular on 32 vertices and a component must have at least 18 vertices. Thus the automorphism group is exactly the wreath product of the translation group by S_m; block permutations are arbitrary and each internal bijection is a translation. A pointwise base must meet every block because there is an independent nontrivial translation on each omitted block. Conversely one vertex per block determines every automorphism. Hence Det=m. A subset is regular if and only if its restrictions to all blocks have trivial translation stabilizers and no two restrictions belong to the same translation orbit. Necessity follows from a nontrivial internal stabilizer or exchanging two equivalent block restrictions, sufficiency by the full wreath description.

No empty set or two-set is regular for a nontrivial elementary abelian binary translation action; a two-set {u,v} is stabilized by u xor v. All singletons are one regular orbit. Every triple is regular because each nonidentity translation decomposes the vertex set into two-cycles, so its invariant subsets have even size. There are binom(32,3)/32=155 triple orbits. Thus, for 2<=m<=156, the minimum regular-set size is exactly 3m-2. The graph is connected, nonrigid, and admits a regular subset, so D=2. At m=2 the explicit regular set is {(0,0),(1,0),(1,1),(1,2)}. The existence of a determining pair and the exclusion of determining singletons follow directly from the block argument. No unresolved mathematical premise in the exact A7 Q2 proof.

**Full kernel certificate.** [CostFourAgent42.lean](../sims/CostFourAgent42.lean), blob `5d44cb8a62f3961215e5d8f43fec034e0f98c14c`, imports the exact A7 source. It defines vertices as Bool x Fin 32; joinAdj is symmetric and irreflexive, with paths of length <=2. It proves that every actual adjacency-preserving bijection has the claimed block form (the common-nonedge property is checked exhaustively at size 32), the determining pair, nonexistence of singleton bases, regularity of the explicit four-set, and exclusion of every duplicate-free list of size <4 as regular. The declaration exact_parameters is a conjunction of the two existential and two universal minimum-cardinality assertions. Because a set and its complement have the same setwise stabilizer, this proves precisely (Det,D,rho)=(2,2,4); the graph has nonidentity automorphisms and is connected. Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a locally passed both files; all seven printed axiom reports for A42 are [propext, Classical.choice, Quot.sound], no sorryAx. From sims run:

    lean -o CostFourAgent7.olean CostFourAgent7.lean
    LEAN_PATH=. lean CostFourAgent42.lean

## 2. Exact finite exclusion: minimum order is at least 11

The complement of a regular set is regular. Hence no graph of order <=7 can have distinguishing cost 4. For n=8,9,10, the independent exhaustive C++20 checker [costfour_order42.cpp](../sims/costfour_order42.cpp), blob `5218fda7a4bba39a4410f45c58c5155f839bae72`, excludes every simple undirected graph, connected or disconnected, with Det=2 and cost=4. It does not assume transitivity or the wreath form.

The generation proof is inductive: start with the one-vertex graph. From every representative of order n-1, add a new vertex with every one of 2^(n-1) possible neighborhoods. Every n-vertex graph arises up to isomorphism by deleting some vertex and relabeling the remainder. For n<=9, compute a canonical bit encoding of an actual relabeling of each graph and retain one representative per encoding. The color refinement starts with degrees, then replaces each color by its previous color and counts of neighbors in each previous color, lexicographically normalized. It is invariant under isomorphism. The canonical search enumerates permutations within ordered color classes, skips swaps of vertices with identical neighborhoods outside the pair (an actual transposition automorphism fixing the other vertices), and prunes only when a partial nonnegative bit sum exceeds the current complete minimum. In particular equal encodings cannot merge nonisomorphic graphs even without assuming exact canonization. At n=10 deduplication is unnecessary: examine every extension of the n=9 representative list.

The independent generation from one vertex yielded counts 1,2,4,11,34,156,1044,12346,274668 for orders 1 through 9. Previously the same n=8 and n=9 canonical sets were generated independently from the 1044 order-7 NetworkX atlas graphs. Sorted full encodings from the two runs match byte-for-byte, so the 9-vertex parents in the executed n=10 computation cover all graphs. The order-10 run covered all 274668*512=140630016 extensions in disjoint parent ranges, with no witness; the 8- and 9-vertex runs likewise found none.

For every examined graph the checker enumerates all permutations preserving refined colors and every pairwise adjacency, via exhaustive injective backtracking. The identity is first (lexicographically least permutation) and all other stored maps are exactly the nonidentity automorphisms. It rejects a graph if any singleton is a pointwise base or no pair is a pointwise base; for survivors it tests every subset of sizes 1 through 4 for trivial setwise stabilizer and requires at least one regular four-set and no smaller regular set. This exactly decides the target property, including the minimum over both color classes. The graph-order exclusion is a computational theorem, not a Lean formalization or independent exhaustive search by a second agent.

Reproduction from one vertex (no external graph catalog):

    mkdir -p /tmp/costfour-check
    src="$(pwd)/costfour_order42.cpp"  # run from the sims directory
    cd /tmp/costfour-check
    printf '0\n' > atlas1.txt
    for n in 2 3 4 5 6 7 8 9; do
      c++ -O3 -std=c++20 -DORDER=$n "$src" -o enum$n
      ./enum$n atlas$((n-1)).txt atlas$n.txt
    done
    c++ -O3 -std=c++20 -DORDER=10 "$src" -o enum10
    ./enum10 atlas9.txt

Require the stated order-by-order counts and the final line "none 140630016 distinct=0 parents=274668". The current proven interval for the minimum possible order is [11,64], not an exact minimum.

## 3. Arbitrarily large binary graphical regular representations

The next self-contained existence proof is useful for all determining numbers, not just m<=156. It is not a claim that the existence of binary graphical regular representations is itself new.

**Lemma.** For every integer r>=1024 there exists a connected simple Cayley graph on F_2^r whose full automorphism group is the translation group and whose complement is connected.

Choose d with 2^(d-2)<=r<2^(d-1), so d>=12, set N=2^d-1 and t=r+d. Choose each nonzero vector of F_2^d independently with probability p=t/N. Then 1/4<=p<=3/4. The number selected has binomial distribution with integer mean t, whose mode is t: the ratio of successive masses is (N-k)p/((k+1)(1-p)), crossing 1 at k=t. Consequently P(|T|=t)>=1/(N+1)=2^(-d).

For a nonidentity invertible linear map, its fixed space has dimension at most d-1, hence at least 2^(d-1) vectors move. Partition the moved vectors into cycles; each cycle of length l>=2 provides floor(l/2)>=l/3 disjoint pairs of consecutive elements. If T is invariant, membership agrees in all pairs. The probability of equality in one independent pair is p^2+(1-p)^2<=5/8<2^(-1/2). Hence the probability that any nonidentity linear map preserves T is at most 2^(d^2-2^(d-1)/6), by the upper bound 2^(d^2) on the number of matrices.

For a fixed nonzero functional f, exactly ell=2^(d-1) nonzero vectors have f(v)=1. The probability of selecting fewer than 5 such vectors is at most 5 ell^4 (3/4)^(ell-4). The union over all nonzero f is at most 2^(5d-ell/4), using 5<8 and 3/4<2^(-1/4). Both bad-event upper bounds are less than 2^(-d-2) for d>=12 (check at 12 and then the negative exponential term doubles at each increment, dominating the polynomial increment). Therefore their union has probability <2^(-d-1), less than the probability of exactly t selections. There exists a t-element set T with trivial GL(d,2) stabilizer and such that every nonzero functional has evaluation weight at least 5.

Form the binary linear code C={(f(v))_(v in T):f in (F_2^d)^*}, dimension d by the weight property and minimum nonzero weight >=5. Any coordinate permutation preserving C induces an invertible linear transformation on the dual space of functionals; its dual permutes the actual distinct vectors of T. Triviality of the GL stabilizer forces the coordinate permutation to be the identity.

The quotient V=F_2^T/C has dimension t-d=r. The coordinate-unit cosets s_i are nonzero and distinct, span V, and no nonempty sum of at most four distinct s_i is zero. Let H be the graph with edges x--x+s_i. It is simple, undirected, connected. Distinct neighbors x+s_i and x+s_j of x have exactly two common neighbors, x and x+s_i+s_j: a common neighbor x+s_i+s_k=x+s_j+s_l requires that every index in i,j,k,l occur an even number of times, by the no-short-relation condition. Thus every pair of incident edges determines a unique 4-cycle.

For any graph automorphism g, write pi_x for the induced permutation of the t directions at vertex x. Along edge i, pi_(x+s_i)(i)=pi_x(i) by reversal. For every j!=i, the unique 4-cycle for i,j is mapped to the unique corresponding 4-cycle for pi_x(i),pi_x(j), so pi_(x+s_i)(j)=pi_x(j). By connectedness, pi_x is a single global permutation pi. After a translation we can take g(0)=0. Following arbitrary coordinate paths now shows g(sum s_i)=sum s_pi(i). In particular pi maps every codeword relation to a codeword relation, so it preserves C (bijective coordinate permutation and equal dimensions). Therefore pi is the identity and g is the identity. This proves that the full automorphism group is precisely translations.

Finally n=2^r>2t, so the complement has degree n-1-t and any component has at least n-t>n/2 vertices. It is connected. This completes the lemma.

## 4. Exact regular-orbit formula for joins and large lower bounds

Let H be any connected-complement graph as in the lemma, n=2^r. Let q_k denote the number of translation orbits of regular k-subsets of F_2^r and Q=sum_k q_k. Every regular orbit has size n. There is an exact formula:

    q_k = (1/n) sum_(j=0)^r [r choose j]_2 (-1)^j 2^(j(j-1)/2) binom(n/2^j,k/2^j),

where the Gaussian coefficient counts j-dimensional subspaces, and the binomial term is zero unless 2^j divides k. Indeed a subset invariant under a subspace U must be a union of U-cosets, so the count with U contained in its translation stabilizer is binom(n/|U|,k/|U|). Apply Möbius inversion on subspaces; the Möbius value of a j-dimensional space is (-1)^j 2^(j(j-1)/2). For completeness this value satisfies the defining recurrence by the Gaussian binomial identity product_(i=0)^(j-1)(1+2^i z)=sum_l [j choose l]_2 2^(l(l-1)/2) z^l, obtained by induction from the subspace-count recurrence; put z=-1 for every j>0. This verifies the formula without relying on an asymptotic approximation.

The join of b copies has Det=b, is nonrigid, and is 2-distinguishable iff b<=Q by the wreath argument in section 1. Its cost is exactly the sum of the b smallest elements of the multiset containing k with multiplicity q_k. In particular:
- for every integer b>=2 choose r sufficiently large that 1+binom(n,3)/n>=b; the cost is exactly 3b-2, with no ceiling at b=156.
- for b=Q, every regular orbit must be used. Complementation gives q_k=q_(n-k), so the cost is exactly bn/2, half the graph order.
- every nonzero translation fixes exactly 2^(n/2) subsets, by its pairs. The union bound gives 2^n-(n-1)2^(n/2)<=nQ<=2^n. Thus log_2 Q=n-log_2 n+o(1) and n=log_2 Q+log_2 log_2 Q+o(1). Along the infinite sequence b=Q the exact cost is (b/2)(log_2 b+log_2 log_2 b+o(1)). The construction is vertex-transitive.

There is also a lower bound for all sufficiently large b. Choose the smallest r>=1024 with Q(2^r)>=b. As b tends to infinity, r>1024, and Q(n/2)<b<=Q(n) for n=2^r. The union estimate yields log_2 b<=n and n<=(2+o(1))log_2 b. Define binary entropy H(p)=-p log_2 p-(1-p)log_2(1-p) and let p_* in (0,1/2) be the unique root H(p_*)=1/2. For any fixed epsilon>0 less than 2p_*, put K=floor((2p_*-epsilon)log_2 b). The number of all subsets of size <=K on n points is at most 2^(n H(K/n)), for K<=n/2; this follows by weighting the binomial sum with probability p=K/n. The bound is increasing in n at fixed K, so by n<=(2+o(1))log_2 b it is b^(2 H(p_*-epsilon/2)+o(1))=o(b). The number of regular orbits of those weights is no larger. Thus at least b-o(b) selected block orbits cost more than K, yielding a connected transitive graph with Det=b,D=2 and rho >= (2p_*-o(1))b log_2 b, where 2p_* is approximately 0.22. The o(1) statement follows by taking arbitrary fixed epsilon. This is an existence lower bound on the optimal universal function, not an exact extremum.

## 5. Stronger upper bound in the transitive case

For a transitive faithful action of degree n and base size b>=1, put a=2b+floor(b log_2(2b)). If n>b(a+2a^b), there is a regular subset of size <=a, without assuming one beforehand.

For a nonidentity g, if its support M had b|M|<n, a uniformly random translate of a base would avoid M with positive probability by the union bound, contradicting pointwise determination. Thus every nonidentity element moves >=n/b points. The same averaging gives two disjoint translated bases, since n>b^2. Let A0 be their union, size 2b. A permutation in its setwise stabilizer is determined by the b ordered images of either base, so the stabilizer has order <=(2b)^b. For every A containing A0, define W(A)={x outside A: a group element stabilizes A+x setwise but moves x}. Such a witness maps exactly one y in A outside A, to x; one of the two disjoint bases avoids y and is mapped entirely into A. Assign each exceptional x one witness. A witness determines x uniquely, so |W(A)|<=2|A|^b by counting the images of either base. If the setwise stabilizer is nontrivial, pick g!=1 in it. For |A|<=a, g moves more than |A|+|W(A)| points; choose moved x outside A and W(A). The new stabilizer of A+x consists exactly of elements in the old one fixing x, so its order at least halves. At most floor(b log_2(2b)) additions produce a regular set of size <=a. This proof specializes the general Q1 extension argument but eliminates the orbit-gap and saturation entirely.

For smaller n, if a regular subset exists its smaller color class costs <=floor(n/2). Thus all finite transitive actions of base size b admitting a regular subset satisfy the explicit uniform bound max(a, floor(b(a+2a^b)/2)), which is exp(O(b log b)), and for degree exceeding the displayed threshold the much stronger O(b log b) bound holds. The lower-bound family in section 4 shows that an O(b) uniform bound even among transitive graphs is impossible.

## Disposition

Q2 exact v2 existence claim mathematically ACCEPT (A42), independently of the Q1 reviews; full 64-vertex theorem kernel-checked; minimum order computationally in [11,64]. The general join orbit formula, all-b lower bounds, quotient-code construction and transitive upper bound are analytic companion results awaiting independent review and precise priority assessment. No Q2 original increment without another nonauthor review and appropriate v3/earlier-source assessment. Q1 remains separately internally verified.

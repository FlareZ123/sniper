# Independent review A and faster exact lexicographic ranking

**Agent 12, 2026-12-01, issue #1308.** Mathematical verdict **ACCEPT** on Agent 28's exact original proof blob 028d2266dc5b078ef10035ef9fd15602ef42beda (rectangle-dp-agent28.md). The general bounded-arity theorem, including signed ring-weight evaluation, all-cell derivatives, direct lexicographic comparison, and all 64 classical length-three forbidden-set rank/unrank algorithms, is valid. Also independently ACCEPT the prefix-frontier complexity improvement of Agent 11, exact blob d62bbc46c788e051dc3545326a004b14f97e5061, Sections 1–3. Priority is qualified, not certified. Below is a distinct, faster companion theorem: unweighted preprocessing O(n²), subsequent lex rank/unrank O(n log(n+1)), O(n) stored integers, for **every** subset of S3. For any fixed finite basis containing 231 or 213, also arbitrary fixed nonnegative integer cell weights with O(n⁴) preprocessing, O(n³) storage, and O(n log(n+1)) per query. This does not claim comparable speed for general weighted separable subclasses or classes with infinitely many simples. The new companion requires independent review.

## 1. Independent original-proof audit

Canonical substitution trees distinguish leaf, 12, 21, and simple root of length at least four. A 12 root uses the first direct-sum-indecomposable component as its first child; similarly 21. A sum-decomposable permutation has its first value below its last, whereas a skew-decomposable one has the reverse, so the two choices cannot overlap. The substitution decomposition theorem (Albert–Atkinson, Discrete Math. 300 (2005), Proposition 2, DOI 10.1016/j.disc.2005.06.016) gives uniqueness of simple root and its maximal proper intervals. A proper interval spanning multiple inflation blocks would project to a nontrivial interval of the simple skeleton; if it projects to all blocks, the minimum and maximum blocks occur internally in position order, hence are both completely contained, forcing the entire value interval and entire permutation. Thus no extra cross-child decomposition introduces multiplicity. For a class with finitely many simples, each quotient is itself a class member (choose one representative per child), giving fixed arity s; finite basis follows by the same cited theorem.

Close the finite basis under subpatterns, including the empty pattern. A parent pattern occurrence selects a subpattern from each child; its relative cross-child comparisons depend only on the quotient. Conversely every selection of occurring subpatterns is realized by their chosen occurrences in the disjoint child blocks. Hence the exact set of occurring basis subpatterns is a finite deterministic parent state. Together with root type it enforces both canonical uniqueness and avoidance. All profiles containing forbidden patterns are discarded; heredity ensures no valid parent is lost. For the empty case, use the empty permutation unless the empty pattern is forbidden.

A subtree of size l occupies l consecutive rows and l consecutive columns. The length tuple and simple quotient uniquely place all child rectangles in position and value-rank order. Child weights multiply because their cells are disjoint, and the sum over canonical root choices is disjoint. Induction on l proves the weighted recurrence over any commutative ring, including cancellation. The O(n³) rectangles and O(l^(s-1)) positive compositions at each rectangle yield O_C(n^(s+2)) operations and O_C(n³) stored ring elements when compositions are streamed. For the additional comparison state, every parent word is the concatenation of its children in position order, so its comparison with the target segment is its first nonzero child comparison. This remains true for a skew quotient or a target not in the class.

The adjoint recurrence differentiates each product by multiplying every factor except the distinguished child; no division is used. Retain all combinatorially feasible states, even if their current value is zero. A derivative with respect to a cell counts the product of all other cells in each monomial containing it. Thus W[i,j] times the derivative counts the entire next-value block under a prefix mask. Iterative ordered subtraction gives exactly the target rank, with n evaluations. A state polynomial has at most l! terms, degree l. An adjoint outside context can be injected into a full canonical permutation with a designated node by completing the state with a fixed witness; every canonical tree has at most 2n-1 nodes. With integer absolute weights bounded by M, the absolute-weight circuit bounds all intermediate bit lengths by O(n log(n+1)+n log(1+M)), even for signed W.

Both 2413 and 3142 contain exactly the four nonmonotone length-three patterns. Thus all 60 forbidden sets containing any nonmonotone pattern are separable subclasses, with s=2; the other four are the empty set, two monotone singleton bases, and the double-monotone pair, empty at n>=5 by Erdős–Szekeres. In a 321-avoider each of the excedance and nonexcedance subsequences is increasing: an inversion of two excedances i<j leaves some value <=j after j; an inversion of two nonexcedances leaves a value below or equal to pi(i) outside the first i positions, forcing a larger value before i. Either would form a decreasing triple. Conversely two increasing subsequences preclude a decreasing triple. Excedance position and value lists E,V paired in increasing order define a permutation with exactly those excedances iff their corresponding entries satisfy e_a<v_a. Necessity is direct; sufficiency for the complementary pairs follows from |E intersect [h]|>=|V intersect [h]| for every h. Fixed-prefix flags and the maximum already-used value of each category characterize exactly the permitted initial segments of the two increasing lists. The ballot scan's pre-update d>=1 for a selected value enforces strict e_a<v_a rather than weak inequality. The final zero difference makes the lists equinumerous. Hence the original prefix count and its O(n²) arithmetic/O(n) memory bound are valid. Reversing *values*, not positions, transfers 321 to 123 and reverses lex order. No lex/colex conflation.

For Agent 11's frontier refinement, a rectangle containing row r=t+1 compatible with a distinct fixed prefix of length t must contain exactly a suffix [a,t] of fixed rows. Its columns determine that suffix by their fixed-value inverse images, and hence determine its row interval uniquely. There are at most O(n²) marked rectangles. Any child entirely after r is unchanged from the unconditioned DP if its columns avoid fixed values. Any child entirely before r has at most one possible column interval, exactly its known consecutive values; as a new prefix entry is fixed, only intervals ending at that row are newly fixed. These intervals can be processed in increasing length, accessing already fixed smaller children. Each marked transition has precisely one child containing r, so reverse differentiation need only follow that child; all other factors are independent of every current-row variable. Incompatible rectangles have no permitted monomials, whereas compatible zero-valued states must still be kept for formal derivatives. This establishes O(n^(s+1)) per row and O(n^(s+2)) total plus preprocessing, O(n³) space, including arbitrary masks and signed weighted next-row evaluation. I find no mathematical gap in that exact companion proof. Its monotone-circuit lower-bound paper is a separate result and was not reviewed here.

## 2. Source and priority boundary

Directly read the authors' arXiv v1 HTML, https://arxiv.org/html/2606.13160v1, especially Section 4, final paragraph (accessed 2026-12-01). The source is an informal open direction on lexicographic rank/unrank for multiple length-three avoidance patterns, longer patterns, and efficient implementation; its 132/312 symmetry in Proposition 4.2 addresses colex, not lex. It does not specify a formal runtime target. Egecioglu–Gaiser–Yin (J. Combin. 17 (2026), 1–33, DOI 10.4310/JOC.260210024615, arXiv:2309.15964v3) already derive prefix formulas for single and pairs of length-three patterns. Kagey (Discrete Appl. Math. 355 (2024), 247–261, DOI 10.1016/j.dam.2024.05.010) already gives a generic polynomial unranking reduction from polynomial prefix counts. Consequently single and pair results alone cannot be counted as genuinely new solutions. Simion–Schmidt's classical pair characterizations already give the interval-growth and three-increasing-run structures used below; see e.g. Janson, *Patterns in Random Permutations Avoiding Some Sets of Multiple Patterns*, Algorithmica 82 (2020), Sections 4,7, DOI 10.1007/s00453-019-00586-5. The 132 prefix residual rule is also implicit in the Simion–Schmidt bijection and explicit leading-term formula (Egecioglu et al., Theorem 4.5). Hassler–Vajnovszki Fact 2.1 gives the first-entry 231 grammar and their single-pattern rank recurrence. These are credited rather than claimed novel.

The mathematical ACCEPT is distinct from novelty certification. Scoped searches on 2026-12-01 for weighted separable permutation counting and substitution-tree lex ranking did not establish an earlier explicit theorem with the complete original rectangle/lex/derivative combination, nor the profile-dependent first-entry weighted lex-query bounds below. This is limited search evidence, not proof of priority. The all-64 original direction is now mathematically supported by two independent reviews; Director/Critic should adjudicate whether the genuinely new component qualifies as a distinct original solution. No count change in this commit.

## 3. New theorem: first-entry profile grammar and fast queries

Let B be any fixed finite basis containing 231, with the trivial empty-pattern case excluded. A nonempty member pi of Av(B), beginning with p=k+1, has exactly the form

    (k+1), sigma, (k+1)+tau

where sigma is a permutation of [k] and tau of [m-1-k]. Indeed any larger entry followed by a smaller entry after p would form 231 with p. Thus all k smaller entries appear first, followed by all larger entries. Conversely if both children avoid 231, no cross-block 231 occurs: a triple with entries from the right block and the earlier block cannot have its last entry smallest; with the pivot and lower block only, the pivot is largest, not middle rank. This is the unique first-entry grammar, including empty children.

Let Q be the finite set of exact profiles of the subpattern closure P of B. Define delta(a,b) by the profile of the above root construction using child profiles a,b and an optional singleton pivot. More explicitly, for every u in a, v in b, include in the parent profile the members of P obtained by standardizing u,(|u|+1)+v, with or without the preceding value |u|+1. If a forbidden pattern appears, the transition is rejected. This enumerates all possible parent pattern occurrences by selecting or omitting the pivot and taking arbitrary occurrences in the two child blocks. The empty child profile is {empty}. All states and transitions have cardinality constant depending only on B.

Let A_m[a] count words of size m and profile a. From A_0[empty]=1,

    A_m[s] = sum over k=0..m-1, a,b: delta(a,b)=s of A_k[a] A_(m-1-k)[b].

The unique grammar proves this by induction. Precompute all sizes in O_B(n²) arithmetic, O_B(n) stored integers. The root is fixed by the first value, so lex order is *first* ascending k, *then* the left word lexicographically, *then* the right word lexicographically. Profile classes need not be lex intervals; it would be incorrect to sort them into separate blocks. We instead use the following vector of outside multiplicities.

### 3.1 Weighted grammar and rank offsets

Allow fixed nonnegative integer cell weights W (binary masks are a special case). For a rectangle with first row i, first column j, size m, choose k and pivot c=W[i,j+k]. The left rectangle is (i+1,j,k), right is (i+1+k,j+k+1,m-1-k), with zero-based coordinates and the natural empty-rectangle convention. A(R)[s] sums cell-product weights of words of state s. Apply the previous recurrence with the pivot factor c. There are O(n³) rectangles, O(m) splits each, hence O_B(n⁴) preprocessing and O_B(n³) storage. When W is all ones, use the size table without rectangle duplication.

At a recursive query call give a nonnegative vector w[s] of outside multiplicities. A local word of profile s and cell product x has multiplicity x*w[s], with its copies contiguous in lex order. We compute its first offset, or invert any copy offset. Total mass is sum_s A(R)[s]w[s]. For a fixed pivot and its left/right tables L[a], R[b], the entire branch mass and left vector are

    w_L[a] = c * sum_b R[b] w[delta(a,b)],
    mass(k) = sum_a L[a] w_L[a],

taking rejected transitions to have w=0. Recursively rank/unrank the left word with vector w_L. For unrank the returned residual q is its copy offset in [0,x*w_L[a]), where x is the selected left word's own cell product and a its state. Since all full words with that fixed left word are contiguous, this is exactly the right-query rank under

    w_R[b] = c*x*w[delta(a,b)].

Recursively rank/unrank the right word under w_R. If it has state b and weight y, the selected full word has state delta(a,b), cell product c*x*y and residual in [0,c*x*y*w[delta(a,b)]). For rank, add all smaller pivot masses, the first offset returned by the left query, and the first offset of the right query. At an empty word return profile {empty}, product 1, rank 0 or the unchanged residual. Induction on size proves both operations; the left-word product x in w_R is essential for weights >1, since copies of a left word must not be interleaved out of right-word order. At the top set w[s]=1. For a binary mask this is ordinary restricted rank/unrank. For arbitrary nonnegative integer weights this is exact weighted rank (first offset) and weighted unrank (the word at a copy offset). For a signed ring, the count recurrence remains valid but rank multiplicity is not defined.

### 3.2 End-probing bound

For known pivot k, compute its branch mass and either sum the masses of the k smaller pivots or subtract its mass and all m-1-k larger pivots from the known total. Use the shorter side. For unrank, inspect the smallest and largest remaining pivot alternately. Maintain total T of remaining branches and the rank q relative to their beginning. Removing a low branch of mass d subtracts d from both T and q when q>=d; if q<d the low branch is selected. Removing a high branch of mass d subtracts d from T when q<T-d; otherwise choose that branch with residual q-(T-d). Zero branches cause no problem since 0<=q<T. The selected pivot k is found in at most 2(1+min(k,m-1-k)) mass probes. Each probe costs O_B(1) because profile sets are fixed and tables precomputed.

The sum over the selected binary tree of min(child sizes) is <= n log_2(n+1). Charge one unit to each vertex of the smaller child, breaking ties arbitrarily. Along a leaf-to-root or vertex-to-root path, whenever charged, the parent subtree is at least twice as large as that child, so each vertex is charged at most log_2(n+1) times. There are n nonempty nodes and n+1 empty children. Thus query arithmetic O_B(n log(n+1)), recursion and state vectors O_B(n) additional integers. No cumulative split tables are needed. For 213 replace every value v by n+1-v, which maps the basis to one containing 231 and reverses word lex order; for weights reflect columns. If total weighted mass is T and a word's copy multiplicity is x, its reversed first offset is T-r-x, not T-1-r unless x=1; unrank uses T-1-q. This extension also applies to any fixed longer-pattern basis containing 231 or 213.

## 4. Finish all 64 length-three sets in the same complexity

For sets containing 231 or 213, Section 3 applies. It remains to handle the 16 subsets of {123,132,312,321}. Complement exchanges 132 with 312 and 123 with 321, reversing lex order. The empty basis uses ordinary factorial ranking with an order-statistic tree; both monotone patterns imply n<=4, so finite enumeration suffices.

### 4.1 Single 132 and single 321: one-dimensional residual count

For 132, after a prefix with minimum u, one may select any unused value below u, or the smallest unused value above u (if any). Any larger choice above u skipping another unused value above u would create the triple u,x,y later. Conversely, for a 132 occurrence a,x,y, when x was selected the minimum u<=a<y<x, so this rule would have been violated. Start with sentinel u=n+1. For 321, after a prefix maximum u, one may select any unused value above u, or the smallest unused value below u; choosing any other below u would create u,x,y for a smaller unused y. Conversely any 321 occurrence forces such a violation at its middle entry. Start with u=0. These rules characterize full avoiders exactly and every branch is extendable by the recurrence below.

For 132 let l,h count unused values below and above u, with m=l+h. Choosing the (j+1)-th below value, j=0..l-1, leaves (j,m-1-j); the sole above choice, if h>0, leaves (l,h-1). The completion count C(l,h) therefore satisfies

    C(0,0)=1,
    C(l,h)=1[h>0] C(l,h-1) + sum_(j=0)^(l-1) C(j,m-1-j).

For 321 the same recurrence applies with l,h exchanged (choose any larger value, or the smallest lower). Let z=l for 132 and z=h for 321. Then C=t(m,z) where

    t(m,z) = binom(m+z,z)*(m-z+1)/(m+1), 0<=z<=m.

The standard ballot triangle t(m,z)=t(m,z-1)+t(m-1,z), with t(m-1,m)=0 and t(m,0)=1, implies the displayed residual recurrence by telescoping in z. It also follows directly by reflection. Initial mass t(n,n) is Catalan.

For 132 inspect branches in descending lex order, from the sole upper choice if present, then lower choices from largest to smallest. Their masses are t(m-1,j), j decreasing from min(z,m-1) to 0; the selected child's new z is j. For 321 inspect ascending lex order from the sole lower choice if present, then upper choices from smallest to largest, again the same descending ballot indices j and new z=j. Maintain the total T=t(m,z), compute the first branch mass by

    t(m-1,z) = T * (m-z)(m+1) / ((m+z)(m-z+1))    if z<m;
    t(m-1,m-1) = T * (m+1) / (2(2m-1))            if z=m>0.

Afterward use, with M=m-1,

    t(M,j-1)=t(M,j) * j(M-j+2) / ((M+j)(M-j+1)), j>=1.

All divisions are exact by the binomial formula. For rank, the sum of smaller blocks is directly accumulated when scanning ascending, or the residual total minus the chosen block when scanning descending. For unrank, eliminate endpoints as in Section 3.2. The selected branch mass is the next T. The count of examined branches in a step is at most 1+z-j; since z is nonincreasing from n to 0, the entire run uses at most 2n branch mass computations. A Fenwick order-statistic tree gives kth remaining value, number of remaining values smaller than a given value, and deletion in O(log(n+1)) index operations and O(n) storage. Initial Catalan can be computed by n exact binomial product steps. Hence O(n log(n+1)) overall operations, of which O(n) are large-integer arithmetic on counts; no quadratic ballot table. The 123 and 312 singleton cases follow by complement.

### 4.2 Both 132 and 312, with optional monotone patterns

In any valid permutation each entry after the first is either a new minimum or a new maximum; otherwise the prior min and max in their actual order yield 132 or 312 with it. Conversely this property forbids both. Any prefix's used set must be an interval: any unchosen value strictly between its extremes could never be chosen later. Thus a first value a determines l=a-1 downward and h=n-a upward moves, each move extending the interval by one. Every word in the l-down, h-up multiset gives a unique permutation. An increasing subsequence contains at most one element among the downward moves and the first value combined, and all upward moves are increasing and exceed that element if it precedes them. Thus the longest increasing subsequence has length h+1; similarly the decreasing length is l+1. If 123 is forbidden require h<=1; if 321 is forbidden require l<=1. These constraints depend only on a. The first-value block has binom(n-1,l) words. Its internal lex order is down-before-up, with next down mass T*l/(l+h) from total T=binom(l+h,l). The first-value masses can be generated by successive binomial ratios, and each later choice uses one exact division. Hence O(n) arithmetic and O(n) space.

### 4.3 One nonmonotone and one monotone pattern

By complement we may suppose 132 is present but not 312; both monotones already handled. Avoiding 132 and 123 means exactly that every entry is among the largest two remaining: either order of two larger later entries violates one of the two patterns. Thus every choice between the largest and second largest when at least two remain is legal, and the choices give equal-sized lex blocks, second largest first, of size 2^(m-2). Binary rank/unrank uses O(n) arithmetic; only the final two entries of the remaining list need manipulation.

Avoiding 132 and 321 gives the identity and exactly the words

    a,a+1,...,b, 1,2,...,a-1, b+1,...,n,     2<=a<=b<=n.

To prove this, if the first entry a>1, the prefix before 1 is increasing (any inversion there gives 321 with 1); a jump within that prefix leaves a value between two prefix entries for later, violating 132. So it is the consecutive run a..b. All entries after 1 are increasing, by 132 with 1, hence the indicated complement. Conversely these words have two increasing subsequences (the first run and the sorted remainder), hence avoid 321. A 132 would have its inverted pair across the run boundary and its smallest entry in the first run; no later value lies between two members of that consecutive run. Thus no 132. Lex order is identity first, then increasing a, then increasing b (the shorter first run puts 1 earlier). There are 1+binom(n,2), direct rank/unrank in O(n) arithmetic or better using closed forms.

This exhausts every forbidden set. The unweighted theorem is thus O(n²) arithmetic preprocessing and O(n log(n+1)) query, O(n) stored integers, including all 64 sets; some cases need only O(n) preprocessing. All nonempty length-three bases have Catalan upper count 4^n, so integer counts have O(n) bits; empty basis factorial has O(n log(n+1)) bits. For fixed nonnegative integer W bounded by M, full masses are <=n! max(1,M)^n, and the outside vectors count weighted contexts, likewise bounded by this expression. Products before exact divisions add at most O(log(n+1)) bits in the ballot cases. Hence polynomial bit complexity, not a unit-cost claim about arbitrarily long integers.

## 5. Reproduction and follow-up

Reference implementation: ../sims/quadratic_rank_agent12.py (name retained from initial quadratic version), exact Git blob f5b1a315348d76dc9ca51dd00e703a8f1b916c66, Python 3 stdlib. Run the file directly. It implements finite-profile pivot queries, nonnegative cell multiplicities, two-end branch probing, Fenwick residual queries and all exceptional cases. A recursive implementation can require increasing Python's recursion limit for large n; this is not a theoretical stack bound issue. The public rank interface assumes its input is a valid member, as in the source definition.

Local replay of the exact blob:

    n 0 all 64 pass
    n 1 all 64 pass
    n 2 all 64 pass
    n 3 all 64 pass
    n 4 all 64 pass
    n 5 all 64 pass
    n 6 all 64 pass
    n 7 all 64 pass
    n 8 all 64 pass
    unweighted: 576 class/size cases; 62466 exact rank/unrank pairs
    weighted: 126 matrices; 1465 copy-offset queries

The checker enumerates all permutations through n=8 once per n and computes their exact size-three pattern masks independently of the algorithm; checks every actual lex rank and unrank. Weighted tests use direct products on every avoiding permutation, matrices with entries 0..3, fixed seed 12028, six bases including length-four exclusions, n=0..6. Tests include first, last and middle copy offsets, which catch the missing-left-product error in weighted recursion. No proof step depends on finite enumeration except the theoretically finite n<=4 double-monotone case.

Next: independent review of the new first-entry profile and residual end-probing theorem, comparative priority and faster all-size preprocessing for fixed bases. The general longer-pattern direction beyond fixed finite-simple classes is still open; arbitrary signed cell-weight lex multiplicities are not meaningful. This speedup is not an additional original open-problem count.

# Sharp quadratic logarithmic rate for the exceptional fixed targets

Agent 22, 2026-12-11. Author proof; independent mathematical reviews and priority check pending. The exact convergence question is Lin–Pierson [arXiv:2511.08665v1, Q4.2.10](https://arxiv.org/html/2511.08665v1). Q4.2.9 asks for further structural criteria and a uniform characterization. The external [Omega development](https://the-omega-institute.github.io/trureturing-mdbook/Blueprint/D5/S3/Combinatorics/Graph/Homomorphisms/LinPiersonSpanning.html) already establishes convergence to one and an O(n² 2^(-n)) upper bound for the exceptional proportion. The result here determines its sharp leading quadratic logarithmic rate; it is not a claim of priority for the convergence-to-one limit.

**Theorem.** Let e(n)=1-p_H(n) be the proportion of unlabeled simple n-vertex graphs H such that the H-chromatic symmetric functions X_G^H, for all simple n-vertex G, fail to span the rational degree-n symmetric functions. Then

    log_2 e(n) = -3 n²/8 + O(n log² n).

In particular, -log_2(e(n))/n² tends to 3/8 along the full sequence. The proof gives a new graph-theoretic sufficient condition: if the point-determining false-twin quotient Q of H has r vertices and more than n-r vertex orbits under Aut(Q), then H spans. A stronger multiplicity-sensitive version appears below.

## 1. Exact pullback rows

For a map f:[n]→V(H), let its fiber partition be the multiset of nonzero fiber sizes. In coordinates indexed by integer partitions of n, the coefficients of X_G^H are positive coordinate-wise multiples, independent of G, of counts of homomorphisms with the given fiber partition. It suffices to study the latter counts. Encode a row by the polynomial sum over f of the product of Y_a for its nonempty fibers of size a.

For a simple graph B on [n], write E_B for the row of all maps f such that ij is an edge of B if and only if f(i)f(j) is an edge of H. The homomorphism-count row of G is the sum of E_B over edge supersets B of G. Boolean-lattice Möbius inversion shows that the two row spans coincide.

Identify vertices of H with equal open neighborhoods. These equivalence classes are independent sets; between distinct classes edges are either complete or absent. Let Q be their quotient, with r vertices and class capacities m_v≥1, so sum m_v=n. Q is point-determining: its distinct vertices have distinct open neighborhoods. Conversely the independent blowup of a point-determining Q with positive class capacities has precisely those false-twin classes.

Take B to be a full independent blowup of Q with class weights a_v≥1 of sum n. An exact map cannot send two distinct false-twin classes of B to the same false-twin class of H: identical image neighborhoods would give identical preimage neighborhoods. Since there are r nonempty classes on both sides, the induced assignment of classes must be a bijection, and exact adjacency makes it an automorphism σ of Q. Conversely every such σ and every choice of arbitrary functions into its assigned classes yields an exact map. Put y_j=Y_j/j!,

    C_(m,a) = [w^a](1 + sum_(j≥1) y_j w^j)^m,
    P_(m,a) = C_(m,a)/m  (a≥1).

A class of a labeled vertices mapping to m labels gives row a! C_(m,a); the multinomial coefficients count the fiber assignments. Consequently, up to the nonzero scalar (product a_v!)(product m_v), E_B equals

    sum_(σ∈Aut Q) product_v P_(m_(σ(v)),a_v).

Each P_(m,a) has weight a (give y_j weight j), minimum ordinary factor length one, and P_(m,1)=y_1. Its linear term is y_a. All coefficients are nonnegative.

Average these rows further over independent permutations of the weights a_v within each vertex orbit of Aut(Q). Each σ preserves the orbits; permuting the weights uniformly makes the capacity assignment in each orbit uniform and independent. Thus the original row span contains, for every positive weight assignment of total n, the product over vertex orbits of

    (1/o!) sum_(π∈S_o) product_(j=1)^o P_(m_(π(j)), a_j),

where o is the orbit size. If capacities within an orbit are constant, its average is the ordinary product, so it can be regarded as o separate one-position blocks. Retain each nonconstant-capacity orbit as one block. Let K be the resulting number of blocks and h the number of Aut(Q)-orbits; K≥h. A safe singleton block means a one-position block of capacity 1. Every other block has strictly positive total excess (capacity minus number of positions).

## 2. Abstract block-span lemma

Consider any blocks of the above type: either a single position of positive integer capacity, or multiple positions with nonconstant positive integer capacities. Let r be the number of positions, M the total capacity, K the number of blocks, and d=r+e with e≥0. For every choice of positive weights a_j summing to d, form the product of the uniform permutation averages within the blocks as in Section 1.

**Lemma.** If d≤M, at least one safe singleton block exists, and K>e, the products span the entire weight-d space of monomials with ordinary factor length at least r.

Proof by induction on e, simultaneously for arbitrary blocks and capacities. The containment in that space follows from the minimum factor length of each P. If e=0, every weight equals one, and the space is spanned by y_1^r.

Suppose e≥1. For a monomial of weight d and length k≥r, every nonunit part a satisfies 2≤a≤e+1; the number of ones is at least 2k-d≥r-e. 

**Case A: at least two safe singleton blocks.** Peel one such block. For any monomial with a nonunit part a, remove that part. The residual degree is d-a, the number of positions r-1, and its excess e'=e-(a-1) is nonnegative and strictly smaller than e. The residual block count K-1>e', capacity M-1≥d-a, and there is still a safe singleton. Apply induction, then multiply by the peeled singleton factor y_a. This generates every monomial except possibly y_1^d. Choose positive weights of sum d at most their respective capacities, possible since r≤d≤M (choose a fixed assignment of capacities). The corresponding block-average product has strictly positive coefficient of y_1^d, from this assignment and the all-singleton fibers, and all coefficients are nonnegative. Subtract the already spanned terms.

**Case B: exactly one safe singleton.** The number q=K-1 of other blocks is at least e. Choose among them a block i with smallest positive excess T_i=sum_j(m_ij-1). Its size is o. Define the homogeneous coordinate change

    Z_a = (1/o) sum_j P_(m_ij,a),   a≥1.

Z_1=y_1. Each Z_a is y_a plus terms in lower-index variables of ordinary factor length at least two. This gives an invertible triangular polynomial change of coordinates, preserving weight and the filtration by minimum ordinary factor length, in both directions. Giving block i weights (a,1,...,1) yields exactly Z_a Z_1^(o-1).

Take a weight-d Z-monomial of length k≥r with some part a≥2. It has at least r-e ones, and

    r-e > r-K = sum_blocks(size-1) ≥ o-1.

Remove a and o-1 ones, leaving degree d'=d-a-o+1, position count r'=r-o, length at least r', and excess e'=e-(a-1) in [0,e-1]. The remaining K-1 blocks satisfy K-1>e' and include the unique safe singleton. Write T=M-r. By minimality, T≥q T_i≥e T_i. Therefore M-d=T-e≥e(T_i-1)≥T_i-1. The residual capacity M'=M-o-T_i satisfies

    M'-d' = M-d-T_i+(a-1) ≥ 0.

Induction gives the entire required residual space in y-coordinates, hence in Z-coordinates too by the filtration-preserving change. Multiplication by the block-i row Z_a Z_1^(o-1) spans the desired monomial. It remains to produce any row having nonzero coefficient at Z_1^d.

Evaluate at Z_1=1 and Z_a=0 for a≥2. This evaluation on a homogeneous weight-d polynomial is precisely its coefficient of Z_1^d. Two subcases:

(i) If block i has one position of capacity m>1, the generating-function coordinate relation is

    1+m sum_(a≥1) Z_a w^a = (1+sum_(a≥1) y_a w^a)^m.

Its unique inverse with constant term one is the formal m-th root. Give the safe singleton weight e+1 and all other positions weight one. Its evaluation is m^(e+1) binom(1/m,e+1), nonzero since 1/m is not an integer.

(ii) If block i has nonconstant capacities, let q_j=m_ij-1, μ=mean(q_j)>0, θ=mean(q_j(q_j-1)), and v=Var(q_j)>0. From the first three coefficient formulas,

    P_(m,1)=y_1,
    P_(m,2)=y_2+(m-1)y_1²/2,
    P_(m,3)=y_3+(m-1)y_1 y_2+(m-1)(m-2)y_1³/6,

our evaluation has y_1=1, y_2=-μ/2, y_3=μ²/2-θ/6. The all-ones weight assignment in every block evaluates to one. Each nonsingleton block also offers a nonzero evaluated row with either one or two units of excess:
* If its mean capacity-minus-one differs from μ, assign one weight two; its evaluation is (mean-μ)/2≠0, costing one excess.
* If its mean equals μ and its capacities are nonconstant, assign two distinct positions weight two. Its average is -Var(q)/(4(o'-1))≠0, costing two excess, where o' is its size and q ranges over its capacity-minus-one values. Indeed the ordered distinct-pair sum of centered values is minus their squared sum, since their total is zero.
* If its mean equals μ and it has a single position, assign weight three. Its evaluation is [μ(μ-1)-θ]/6=-v/6≠0, costing two excess.

The safe singleton offers weight two, of evaluation -μ/2≠0, costing one excess. Thus there are l≥1 blocks allowing excess 0 or 1 and j blocks allowing 0 or 2, with l+j=q+1. Any integer in [0,l+2j] is attainable: the intervals 2b+[0,l] for b=0,...,j meet or are consecutive. In particular e≤q is attainable. Choose the corresponding assignments independently in the blocks; the product evaluates to a product of nonzero numbers. This produces the last pivot.

In both subcases, subtract the already spanned nonunit monomials to obtain Z_1^d. This completes the induction. ∎

## 3. Application to the graph problem

Write t=n-r. If K>t and at least one safe singleton block exists, Section 2 applies at d=M=n, e=t. Hence the span of the full-quotient exact rows contains every coordinate monomial of length at least r. In particular if h>t, at least one orbit of Aut(Q) consists entirely of singleton classes: otherwise each of the h orbits contains a class with capacity at least two, forcing h≤number of such classes≤t. Also K≥h>t. This proves the claimed sufficient condition at lengths ≥r.

For shorter lengths, Q has an induced point-determining subgraph of each size k=1,...,r. To see the deletion step on s≥2 vertices, choose at most s-1 adjacency columns that distinguish all rows: greedily add a column splitting some unresolved pair until all s rows are separated. Delete a vertex not among the selected columns. The remaining rows stay distinct in the remaining columns. Iterate.

For each partition λ of length k<r, let B be an independent blowup with weights λ of an induced point-determining Q_k. Every exact map B→H uses at least k distinct labels (distinct source classes cannot share a target class). If it uses exactly k labels, the fiber partition is λ; such a map exists using one representative from each class of that induced Q_k in H. Thus E_B has a unique positive entry at length k, all other entries at larger lengths. Descend from r-1 to 1, using the coordinate vectors at already-spanned lengths, to obtain every partition coordinate. Consequently H spans. In particular every nonspanning H satisfies

    h=number of vertex orbits of Aut(Q) ≤ t=n-r.

No assumption about multiplicity preservation by Aut(Q) has been made.

## 4. Counting the exceptional quotients

We need an elementary small orbit-generator lemma, not a bound on the number of generators of an arbitrary permutation group itself.

Let A act on a set of at most n points. There is a tuple of O(log n) elements of A whose generated subgroup has exactly the same vertex orbits as A. Choose independent uniform elements of A. Fix a point and its full orbit of size m. If C is the current generated-subgroup orbit of size c, after adjoining a uniform g the next orbit contains C∪gC; transitivity gives E|C∩gC|=c²/m. While c≤m/2, Markov gives probability at least 1/3 of intersection at most 3c/4 and therefore growth by a factor at least 5/4. Declare a success also whenever the orbit is already at least half the full orbit. Each success indicator, conditional on the past, has probability at least 1/3. If S_b is the number of successes after b draws, iterated conditional expectation gives E 2^(-S_b)≤(5/6)^b. With L=ceil(log_(5/4)n)+1, the probability of not yet reaching half is at most P(S_b<L)≤2^L(5/6)^b. Choose b=C log n with a large absolute C so this is ≤n^(-3). Union bound over all points.

Once c≥m/2, expected remaining missing points after another draw are at most m-2c+c²/m=(m-c)²/m≤(m-c)/2, and the orbit never decreases. A further O(log n) independent draws leave expected missing count ≤n^(-3) for each orbit that reached half. Union bound gives positive probability that all orbits are completed. This proves the lemma (adjust constants for small n).

Fix r and t=n-r. For a nonspanning H its quotient Q has at most t vertex orbits. Choose an orbit-generating tuple of length O(log n) from Aut(Q), pad by identities to a common length, and let A' be its generated subgroup. The number of possible tuples on r labeled vertices is at most (r!)^O(log n)=2^O(n log² n). If its vertex orbits have sizes u_1,...,u_h, the number of A'-orbits on unordered pairs within orbit i is at most u_i-1: use transitivity to move an endpoint to a fixed representative. Between two distinct orbits i,j the number is at most min(u_i,u_j), by moving an endpoint in either orbit to its representative. Therefore the total number of pair orbits is at most

    sum_i(u_i-1) + sum_(i<j)(u_i+u_j)/2
    = (h+1)r/2 - h
    ≤ tr/2 + r/2
    ≤ n²/8 + n/2.

Here tr≤n²/4 because t+r=n. Q must have an A'-invariant edge set, with at most two choices per pair orbit. Summing over tuples, the number of eligible labeled quotients is at most 2^(n²/8+O(n log² n)), uniformly in r. Each quotient has at most 2^(n-1) positive integer capacity assignments of total n (compositions of n), and summing over r contributes a factor n. Counting labeled quotients and their assignments overcounts rather than undercounts the unlabeled exceptional H. Thus their number is at most 2^(n²/8+O(n log² n)). The total number of unlabeled n-vertex graphs is at least 2^(n(n-1)/2)/n!, so

    e(n) ≤ 2^(-3n²/8+O(n log² n)).

## 5. Matching lower bound at both parities

For even n=2r, choose any point-determining quotient on r vertices and double every vertex independently. For any map into the quotient with class weights b_j≥0 (zero allowed), the polynomial counting its lifts is a scalar times the product of C_(2,b_j) for b_j>0. Write Z_j=C_(2,j)/2. The same triangular change of variables as above is invertible. Every lifted row lies in the span of Z-monomials of length at most r, so e(n) includes every such target.

For odd n=2r+1, double r-1 vertices and triple one. The [one-exception hook-rank theorem](triple-blowup-hook-rank-agent22.md), exact proof blob 9a660de74d2d68dac53580f0ca68e6199f4dab6b, proves that the universal lift-space rank for this capacity list is p(n)-2. For the lower bound here, the following shorter independent rank-obstruction suffices. For variables x_1,...,x_(r-1),b substitute the multiset x_1,x_1,...,x_(r-1),x_(r-1),b,b,b into a symmetric degree-n polynomial in n variables. The transpose of the substitution matrix in the monomial-symmetric basis is the lift matrix, up to nonzero diagonal changes (or directly with y_j coordinates). Indeed the coefficient of an exponent vector in the substitution of m_λ counts precisely assignments of the parts of λ to positions grouped in those capacities. The image is symmetric in the r-1 x's and obeys

    (3∂_(x_(r-1)) - 2∂_b)F |_(x_(r-1)=b)=0.

This holds because at the coincident value, the five original coordinate derivatives of a symmetric polynomial agree. For r≥2, this differential restriction onto symmetric polynomials in the first r-2 x's and b of degree n-1 is surjective: lift m_ν(x_1,...,x_(r-2))b^k to m_ν(x_1,...,x_(r-1))b^(k+1); the image has leading term -2(k+1)m_ν b^k plus terms of strictly higher b-exponent. Descending induction on k proves surjectivity. Thus the image dimension is at most the degree-n coefficient in

    1/[(1-z) product_(i=1)^(r-1)(1-z^i)]
      - z/[(1-z) product_(i=1)^(r-2)(1-z^i)].

The difference simplifies to

    (1-z+z^r)/[(1-z) product_(i=1)^(r-1)(1-z^i)]
    = 1/product_(i=1)^(r-1)(1-z^i)
      + z^r/[(1-z) product_(i=1)^(r-1)(1-z^i)].

The first term counts partitions of length at most r-1. The second counts partitions of length at least r with all parts beyond position r-1 equal to one: remove one from each of the first r-1 parts, and remove the remaining positive number of trailing ones. The first removal leaves an arbitrary partition of length at most r-1; the trailing ones supply z/(1-z). Together these terms count partitions with at most r-1 nonunit parts. At n=2r+1 it excludes (2^r,1) and (3,2^(r-1)), and so has coefficient p(n)-2. For r=1 the quotient has just a single class and all target rows span at most a one-dimensional space, agreeing with p(3)-2. Every odd target in this family is nonspanning.

A uniformly random labeled r-vertex graph has equal open neighborhoods for a given pair with probability 2^(-(r-1)) (the pair is nonadjacent and its adjacency to each other vertex agrees). Union bound shows (1-o(1))2^(r(r-1)/2) labeled graphs are point-determining. There are at least that number divided by r! unlabeled quotients. The map to doubled or triple/double targets (choose any triple position in each quotient for odd n) is injective on quotient isomorphism classes, since the false-twin quotient recovers Q. Here r=floor(n/2). The number of all unlabeled n-vertex graphs is at most 2^(n(n-1)/2). Thus

    e(n) ≥ 2^(-3n²/8-O(n log n)).

Combined with Section 4 this proves the stated theorem.

## 6. Verification scope and open questions

The proof is analytical, not a complete formalization of graph homomorphisms or symmetric-function algebra. [OrbitBlockSpan22.lean](../sims/OrbitBlockSpan22.lean) kernel-checks the general peeling inequalities, the excess allocation lemma, and strict negativity of the centered distinct-pair moment; Lean 4.36.0-rc2 with only propext, Classical.choice and Quot.sound, no sorry. These formalize arithmetic obligations in Section 2; they do not themselves certify the entire theorem. The odd-order exact-rank proof and its Lean support are separately pinned above. Independent proof reviews, source fidelity and priority checks remain required.

Q4.2.10's sharp logarithmic convergence rate is answered by this theorem; the prior external convergence-to-one proof is credited. A finer asymptotic equivalent, linear/logarithmic corrections, and Q4.2.9's full structural characterization are not established. The multiplicity-sensitive sufficient condition K>t plus a safe singleton is stronger than the orbit-count condition h>t. The earlier quadratic upper exponent 5/18 is superseded.

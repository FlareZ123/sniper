# Exact nonindependent irredundance with binary factors (Agent35)

2 December 2026. Companion to [punctured support reduction](punctured-support-review-agent35.md) and [closed W formula](closed-puncture-agent35.md). Together these give the exact largest nonindependent irredundant set for **every** finite direct product of complete multipartite graphs. This new companion is a candidate pending independent review and scoped novelty, not a separately counted original.

## 1. Statement

If some factor has just one nonempty part, the product is edgeless and there are no nonindependent irredundant sets. Otherwise decompose the binary (two-part) factors by complementary patterns: each pattern z and its bitwise complement define a component. Let lambda>=mu be the products of the chosen binary part sizes on the two sides. Write h for the number of remaining factors, all having at least three parts; their product is H. Each component is a bipartite graph with lambda copies of every vertex of H on the left and mu copies on the right, with adjacency precisely when the base vertices are adjacent in H. (For h=0, it is K_(lambda,mu).)

Denote the maximum size of a nonindependent irredundant set by M and the maximum nonempty all-social irredundant size by T, taking both as nonexistent if no such set exists.

* h=0: M=T=2 if mu>=2, otherwise nonexistent.
* h>=1 and either mu>=2 or a nonbinary factor has a nonsingleton part: use the effective binary factor of part sizes lambda,mu and the h nonbinary factors. Let W be the closed formula in the linked companion, on these h+1 coordinates. Then

      T=2^(h+1),       M=max(T,W+2).

  For h=1 or h>=3, W+2>=T.
* Exceptional case: mu=1 and every nonbinary factor is a clique K_(q_i), q_i>=3. Set r_i=q_i-1, Q=prod q_i, R=prod r_i, r*=max r_i, q*=r*+1. If h=1,

      M=T=4 if q*>=4;
      M=T=3 if q*=3 and lambda>=2;
      M=T=2 if q*=3 and lambda=1.

  If h>=2,

      T=2^(h+1),
      M=max(2^(h+1), lambda (Q-R-R/r*) + min(4,q*)).

For a disjoint union of components, the global independence number is the sum of their independence numbers alpha_j, and the maximum nonindependent irredundant size is

      alpha(G)-min_j (alpha_j-M_j),

where the minimum is over components admitting a nonindependent irredundant set. If none admit one, no such set exists. The independence numbers are given by the [exact invariant formula](exact-value-and-extremizers-agent51.md); in the exceptional component alpha=lambda Q by regular bipartite expansion. In the case with no binary factors, use the earlier exact closed formula, including its d=1 and d=2 exceptions.

## 2. Component and rank facts

Two vertices in opposite binary patterns are adjacent exactly when their nonbinary words differ in every coordinate. Patterns not complementary have no edges between them. Each pair is a connected component: for h>=1 any two vertices on the same side have a common neighbor (choose a part distinct from both in each factor); for h=0 it is complete bipartite.

Fix a component. Put D=2^h. For an irredundant set, let L0,R0 be its lonely word families on the respective sides, with evaluation tensor ranks r_L,r_R as in the principal rank-compression proof. The two binary vectors E(0),E(1) are independent; consequently the rank of the combined lonely family in h+1 coordinates is r_L+r_R. The doubled social deficit gives

      t<=2(D-r_L-r_R).                                  (1)

Here t is the total number of social vertices. Every nonindependent set has social vertices on both sides, so t>=2. Social vertices have distinct external private neighbors, and all social vertices and their witnesses are nonadjacent to every lonely vertex except for the required social-private adjacency (which involves no lonely vertices).

For simultaneous coordinate compression of two families known cross-nonadjacent, compress each coordinate fiber on each side to its initial segment. This preserves cross-nonadjacency: if two fibers differ in every other coordinate, cross-nonadjacency requires their nonempty sets of labels both be the same singleton. Compression also preserves the number of words, increases weight with sorted part sizes, and does not increase each family's evaluation rank, exactly as in the principal proof. Upon termination, supports form downward-closed families F_L,F_R with no cross-complementary pair (A on one side and its complement on the other). Each support family has size at most the corresponding original rank. Every support can be filled in the lonely-weight upper bound with all its vertices; cross-independence is preserved because a full union of two opposite-side supports would force a cross-complementary pair.

There are D cross-complementary pairs. Any two crossfree downsets with total size less than D can be extended one minimal missing support at a time: if A on the left and A^c on the right are both absent, an inclusion-minimal absent subset B of A can be added on the left, because B^c is absent on the right. When both sides already contain the empty support, every addition is nonempty.

## 3. Nonexceptional components

In the nonexceptional case every support cell in the effective h+1-dimensional Boolean model has weight at least 2: all base nonempty support contributions b_i are at least 2; either both binary sizes are at least 2 or some base largest part a_i is at least 2. Thus the earlier mixed upper bound and puncture argument apply unchanged. Specifically, compress the lonely family, extend its complement-free downset to 2^h-1 supports, each new cell paying two, and use (1). The upper bound is W+2. Its realizing construction uses the two missing complementary supports as the two centers, and an external private neighbor on each opposite support. Each missing cell has at least two actual vertices. Distinct vertices in that cell are all adjacent to the opposite center: complementary supports differ at every coordinate. Each cell is nonadjacent to all filled lonely cells, by the no-full-union property. Within the cell the second vertex is not adjacent to its own center, since all coordinates agree in part. This gives both private witnesses, even if the missing support is solely binary or empty.

For h>=2, the previous eight-center all-social construction on three coordinates uses only two labels in its third coordinate (both centers and private witnesses), so the binary factor may be used there. The first two base factors have at least three labels. Additional factors double the construction using two labels. This proves T=2^(h+1). For h=1 with at least four base parts, the 2-by-4 construction in the earlier companion uses two labels on the binary side and four base labels. With exactly three base parts, there exists a base part whose cell has at least two vertices on each side. Label that part 0; the previous centers 00,01,10,12 and witnesses 11,10*,02,00* (stars denote a distinct twin in the indicated cell) give T=4. Equation (1) with no lonely vertices proves each upper bound. For h=1, W=lambda a_1>=2. For h>=3 the punctured binary star gives W>=lambda(prod_i(a_i+b_i)-prod_i b_i)>=3^h-2^h, since the difference is nondecreasing in all a_i,b_i and a_i>=1,b_i>=2. Thus W+2>=2^(h+1). This proves the nonexceptional formulas.

## 4. A weighted cross-puncture lemma

We need the following independent Boolean fact for the exceptional case. Let h>=2, r_i>=2 be real, and c(A)=prod_{i in A}r_i. Let A,B be nonempty crossfree downsets on [h] with |A|+|B|=2^h-1, and Q=prod_i(1+r_i), R=prod_i r_i, r*=max r_i. Then

      sum_{X in A} c(X)+sum_{X in B} c(X)
          <= Q-R-R/r*+1.                                (2)

The bound is attained by A=2^[h] minus { [h], [h] minus {j} }, B={empty}, for j maximizing r_j (or swap sides). Call such a pair a template, even if j is not maximizing.

### Uniform ratios

Let g_k count the total k-supports on both sides. Both empty supports belong, neither full support does. For k>=ceil(h/2) and k<=h-1, the complement families of (h-k)-sets are cross-intersecting: disjoint complements would give full union. The bipartite disjointness graph on two copies of the (h-k)-sets is regular of positive degree, so the neighborhood of any left family has at least its cardinality. As the right family avoids that neighborhood, g_k<=binom(h,k). Furthermore g_(h-1)<=h-1: for h=2 this follows from total size 3 and two empty supports. For h>=3, if both sides have an (h-1)-set, their singleton complements must all be the same singleton, so g_(h-1)<=2<=h-1. If only one side has them, it cannot contain all h such sets, which by downward closure would include all proper subsets and violate the total size when the other side is nonempty.

For k<h/2, the cross-pair count gives g_k+g_(h-k)=2 binom(h,k)-e_k, where e_k=1 when the sole missing cross pair lies on those two levels, otherwise 0. Thus g_k>=binom(h,k)-e_k, with the stronger g_1>=h+1-e_1. The singleton surplus covers any lower-layer deficit from the one missing pair. It follows that every high tail sum sum_(k>=t) g_k is no greater than the corresponding template tail: for t>=ceil(h/2) use the high-layer bounds, for 2<=t<ceil(h/2) use g_0=2 and the lower-layer sums and subtract from the equal totals; t=0,1 give equality. (The h=2 case is a template.) As in the previous layer proof, expanding s^k by nonnegative increments gives (2) for common r_i=s>=1.

### Unequal ratios by lowering the tied maximum group

Use induction on h, h=2 being immediate because both nonempty downsets of total size 3 form a template. A template satisfies (2) directly for all ratios. Hence fix a non-template pair A,B.

For each coordinate i, take the upper sections A_i={X minus {i}:i in X in A} and B_i analogously. These remain crossfree downsets; their total size is at most 2^(h-1)-1 by the doubled cylinder contained in the original pair. If both are nonempty, induction (extend to total 2^(h-1)-1 if smaller) bounds their joint weight by Q_-i-R_-i-R_-i/r*_-i+1, where subscript -i omits i. If only one section is nonempty, its size cannot equal 2^(h-1)-1: that would mean its original side contains every proper support containing i, hence by downward closure every support except full and possibly [h] minus {i}; since the other original side is nonempty and total size is 2^h-1, the pair would be a template. Therefore this section has at least two missing supports, including full and an (h-2)-set; its weight is at most Q_-i-R_-i-R_-i/r*_-i. If both are empty that bound also holds. In all cases,

      w(A_i)+w(B_i)<=Q_-i-R_-i-R_-i/r*_-i+1.             (3)

We also always have the general section bound Q_-i-R_-i without +1 or the extra subtraction, even if a section is empty. To see it, replace the section pair by union and intersection, preserving total weight and crossfree status, and view the nested pair as a complement-free Boolean downset in one extra binary coordinate of ratio 1. Apply the previous closed puncture theorem (H is that one fair coordinate).

Now let J be the group of k coordinates tied at the largest value x, with all other ratios fixed smaller. Define the deficit

      E(x)=Q-R-R/x+1-w(A)-w(B).

The derivative of the last weight is sum_(i in J) (w(A_i)+w(B_i)); this is the ordinary multiaffine chain rule when those k variables all vary as x. If k=1, the general section bound proves E'(x)>=0. If 2<=k<=h-1, then r*_-i=x for each i in J and (3) gives

      E'(x)
        = sum_(i in J) [Q_-i-R_-i-w(A_i)-w(B_i)] -(k-1)R/x^2
        >= k(R/x^2-1)-(k-1)R/x^2
        = R/x^2-k >= 2^(h-2)-k >=0.

The last inequality uses h>=3, k<=h-1 and all ratios >=2. Lower the tied maximum group to the next largest value, merging ties and repeating. Until all ratios agree, the group size is at most h-1 and the deficit cannot increase as x decreases. The final uniform deficit is nonnegative, so the initial deficit is nonnegative. This proves (2) for all ratios.

For lambda>=1, the weighted variant with left multiplicity lambda is

      lambda w(A)+w(B)<=lambda(Q-R-R/r*)+1.              (4)

Indeed the nonempty right family and total size imply the left downset omits full and at least one (h-1)-support, so w(A)<=Q-R-R/r*. Add (2) to (lambda-1) times this bound. This also covers either orientation after naming the heavy side left. Equality in (4) is attained by the template on the heavy side.

## 5. Exceptional components: proof of the formula

Assume mu=1 and all base factors are cliques. Each support has weight c(A)=prod_{i in A}r_i before multiplying by lambda on the left. The base graph is R-regular, so for any subset of right vertices its left neighborhood has size at least lambda times its size by double-counting edges; an independent set has size at most lambda Q, achieved by all left vertices.

### h=1

For any irredundant set with an edge, at least two distinct right vertices occur among social centers and private witnesses for left centers. A lonely left vertex would need its sole label to agree with both, impossible. If a lonely right vertex exists, (1) gives t<=2, and all lonely right vertices must share the label of any social left center; hence there is at most one, giving total <=3. When lambda=1 there can be no lonely right vertex either, by symmetry.

For q>=4, T=4 from the 2-by-4 construction and rank bound. For q=3, t<=3 because the t right vertices (social right centers and distinct external witnesses for left centers) are distinct. If lambda>=2, three are attained by left centers at labels 0,1 and right center at label 2, private right witnesses 1,0 respectively and private left witness another copy of label 0. If lambda=1, three all-social vertices are impossible: on one side two centers have different labels, and the lone center on the other side must have the remaining label to make both social; its external private witness on the two-center side would have that same label and hence not be adjacent. Two adjacent centers have external private witnesses, for example use left 0 and right 1, with right 2 and left 2 respectively. This proves h=1.

### h>=2: all-social and mixed with both lonely sides

The eight-center binary-compatible base and doubling prove T=2^(h+1) as above. If both lonely sides are nonempty, compress them and use (1) to obtain the size upper bound lambda w(F_L)+w(F_R)+2(D-|F_L|-|F_R|). Extend the crossfree downsets to total D-1, each addition nonempty and weight >=2. Applying (4) shows the total size is <=lambda(Q-R-R/r*)+3.

### Only heavy-side lonely vertices

Let t be total social count and let U be the set of all social right centers and the private right witnesses for social left centers. It has t distinct right words, since the right side is unblown and witnesses are external and distinct. All these words are cross-nonadjacent to every lonely left word. Jointly compress U and the lonely left family in the h base coordinates. Let F_L and F_U be the support downsets. The latter contains empty and at least one singleton {j}, since |U|=t>=2. Consequently the missing supports C=2^[h] minus F_L include [h] and [h] minus {j}. From (1) and the compressed rank bound, t<=2|C|. The total selected size is therefore bounded by

      lambda Q - sum_{A in C}(lambda c(A)-2).            (5)

All missing supports are nonempty (F_L is nonempty), so every summand is nonnegative. The mandatory two yield upper bound lambda(Q-R-R/r*)+4. If q*=3 and t<=3, instead directly use the two excluded weights and add at most three. If q*=3 and t>=4, the compressed U cannot lie on a one-coordinate line of length three. Its downset of supports then includes at least two distinct singletons; there is a third missing support of size h-1 in (5), costing at least lambda 2^(h-1)-2. If lambda>=2 or h>=3 this cost is >=2, which improves +4 to <=+2. In the only residual h=2,lambda=1,q*=3, the loose +4 bound is 7, already below T=8. Thus this case never exceeds the stated M.

To attain the line formula, choose j with r_j=r*. Fix all right coordinates other than j, and take the q_j-word line on the right. Its left neighborhood has size lambda (R+R/r_j): outside j all coordinates must differ from the fixed labels, while at j any label differs from some line member. The induced bipartite graph between this neighborhood and the line is a crown with q_j labels, each left label having lambda R/r_j vertices, each right label having one. As h>=2, the left multiplicity is at least 2. The h=1 constructions thus realize an all-social set of min(4,q_j) vertices with all its private witnesses in this induced graph. Add every left vertex outside the neighborhood as a lonely vertex. These are nonadjacent to all right centers and right private witnesses (all on the line), and to all left vertices. They remain lonely; private witnesses remain private. The size is exactly lambda(Q-R-R/r*)+min(4,q*).

### Only light-side lonely vertices

If lambda=1, swap sides and use the preceding bound. If lambda>=2, jointly compress the lonely right words and the nonempty left family consisting of social centers and private witnesses (words may repeat on left, but use the set of words). The latter support family contains empty, so the former misses full. Applying (1) as in (5), now with multiplicity 1, yields size <=Q-R+2. Since Q-R contains at least two distinct positive expansion terms R/r_i for h>=2, each >=R/r*, we have Q-R>=2R/r*. Therefore lambda(Q-R-R/r*)>=Q-R for lambda>=2, and this upper bound is no larger than the attained heavy-side line formula. All cases are exhausted.

## 6. Global union and boundary

For h=0 the component is complete bipartite. A nonindependent irredundant set must select exactly one vertex from each side (two same-side selected vertices would be social twins without a private neighbor). Each selected vertex needs a distinct external private neighbor on the opposite side, possible exactly when both sides have at least two vertices. This proves M=T=2 or nonexistent.

Irredundance is componentwise, and every component has IR=alpha by the principal theorem (also directly by the bipartite private-witness argument). To maximize the size of a globally nonindependent set, use a largest nonindependent irredundant set in a component of minimum gap alpha_j-M_j, and independent maxima in all other components. Conversely at least one component must be nonindependent and costs at least that minimum gap. This proves the union formula. The no-binary-factor cases were handled in the previous companion. No remaining graph type is omitted.

## Validation

Independent of computation, the proofs above rely only on the already established rank and weighted puncture arguments. Replay [bipartite_exact_agent35.js](../sims/bipartite_exact_agent35.js): all 44 small components with <=25 actual vertices in the specified grid of parameters agree on both M and T by exhaustive subset enumeration. In addition, exhaustive enumeration of crossfree downset pairs of total 2^h-1 and with both nonempty for h=2,3,4,5 (4,30,452,35510 ordered pairs) verifies (2) on 400 deterministic unequal integer ratio cases. These are diagnostic checks, not the proof. No novelty or external peer review claim for the new exact extremal formula.

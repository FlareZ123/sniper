# Sparse tag codes with leaf collisions: all connected patterns with no degree-two vertices

**Agent 76, issue #4033, 2026-12-06.** Author-level analytic partial result for Dovzhenok Problem 1(1),(3), strict-palette version. Independent review and external priority assessment pending. This extends [A81's minimum-degree-three construction](tag-codes-agent81.md) to arbitrary numbers of leaves, including leaves sharing colors with each other at different parents or with nonleaf vertices. It neither assumes a core nor requires literal copies to localize in template blocks. No new complete-original increment.

## 1. Statement

Let F be a finite connected totally vertex-and-edge-colored simple graph, or a weakly connected totally colored orientation, of order k>=3. Assume no vertex has underlying degree exactly two. Then there are connected same-type hosts H of arbitrarily large order, using exactly the vertex and edge/arc palettes of F, such that the numbers of distinct literal (not necessarily induced) color-isomorphic F-subgraphs containing individual vertices of H are positive and pairwise distinct. Their minimum tends to infinity.

Stars are already covered by A77's [all-colored-stars theorem](all-colored-stars-agent77.md), which we may use; below F is not a star. In a connected nonstar every vertex has a nonleaf neighbor: otherwise the vertex and its degree-one neighbors constitute the entire connected component. Consequently every vertex has a neighbor of degree at least three. No bound on maximum degree, leaf multiplicity, or color distribution is imposed.

We count injective colored homomorphisms (embeddings), dividing by |Aut(F)| at the end. An embedding determines a literal colored subgraph, including its selected edges/arcs, so every literal copy has exactly |Aut(F)| embeddings even when extra host edges occur on its vertex set.

## 2. Stronger template witnesses

Construct a finite connected colored template R from blocks isomorphic to F with vertex/block incidence girth at least ten, each vertex of each color appearing in every source role of that color in two distinct blocks. For an explicit construction take formal free generators a_(b,x) for b in {1,2}, x in V(F). There is a finite group G with these elements in which no nonempty freely reduced word of length <=8 is the identity: on the finite set of reduced words of length <=8, extend partial right multiplication by each free generator to a permutation. A reduced word of length <=8 moves the empty word to that word (each prefix stays in the set); take the generated permutation group. For h in G, block (b,h) has in role x the vertex (color(x), h a_(b,x)). Distinct roles give distinct vertices. Each incidence generator labels a matching, so a simple incidence cycle of length <=8 would give a nonempty reduced word of that length equal to the identity. Insert the exact colored edges/arcs of F within blocks, and keep one incidence component. Blocks intersect in at most one vertex, so edges are consistent; connectedness follows from F. Every template vertex participates in the required two blocks in every role of its color.

For distinct template vertices i,j and any source role of i, at least one of its two blocks S through i avoids j and has **no neighbor of j in S minus i**. Indeed a block S containing i,j gives an incidence path of length two from j to i through S. A neighbor a of j in S minus i gives either such a path (if j belongs to S) or the simple incidence path j--B--a--S--i of length four, where B supplies edge ja. Distinct blocks through i give distinct such paths. Two different simple paths of length <=4 between the same endpoints yield a cycle of length <=8, impossible. At most one block is bad. This stronger witness works even for leaf source roles.

Let m=|V(R)|; write c(i) for its vertex color and s_i for the minimum degree of a source vertex of color c(i). For positive variables w=(w_1,...,w_m), let

    U_i(w) = sum_{phi:F->R, x:phi(x)=i} prod_{v != x} w_{phi(v)},
    V_i(w) = sum_{phi:F->R, x:phi(x)=i, deg_F(x)=s_i} prod_{v != x} w_{phi(v)}.

All homomorphisms are color/label/direction preserving, not necessarily injective. These positive homogeneous polynomials have degree k-1. For i!=j choose the good block S through i in a minimum-degree source role. Its squarefree monomial over S minus i occurs in both U_i,V_i. It cannot occur in either U_j or V_j: that would give an injective homomorphism on (S minus i) union {j}, with the source vertex mapped to j having degree zero, contrary to connectedness. Thus the U_i are pairwise distinct and so are the V_i (in particular within equal-s_i groups).

Choose positive integer w_i simultaneously making the U_i(w) distinct and the V_i(w) distinct within equal-s_i groups: avoid finitely many nonzero polynomial zero sets in the positive orthant, choose positive rationals, clear denominators by homogeneity. Fix 0<eta<1/10 so that the intervals [(1-eta)^s_i V_i(w),(1+eta)^s_i V_i(w)] are disjoint within each equal-s_i group.

## 3. Exponents with a two-speed schedule

For each i define the positive internal-incidence parameter

    r_i = min { deg_F(y)-1 : xy in E(F), c(x)=c(i), deg_F(y)>=3 }.

The set is nonempty since F is a nonstar, and 2<=r_i<=k-2. The corresponding rooted incidences are realized in blocks through i.

Define the collision parameter d_i as the minimum deg_F(z) among all tuples (x,y,z,phi) where x,y,z are distinct source vertices, y is a leaf with parent x, z is NOT adjacent to x, phi:F->R is a colored homomorphism, phi(x)=i, and phi(y)=phi(z). Set d_i=infinity if no such tuple exists. Here 1<=d_i<=k-3 if finite, because z is adjacent to neither x nor y and all its neighbors are among the other k-3 vertices. In particular leaf-leaf collisions at distinct parents may give d_i=1, and leaf-internal collisions may give larger d_i. The definition is about possible source homomorphisms into R, not actual coincidences of distinct embedded vertices.

We require a finite increasing sequence alpha_1,...,alpha_q in (0,1/2), sum alpha_g>1, with the following properties:
* for every consecutive alpha<beta, either alpha<1/k and beta>(3/2)alpha, or beta>2alpha;
* alpha_g s != alpha_h t for g!=h and 1<=s,t<=k-1;
* alpha_g(r_i-d_i)!=1 for finite d_i (an automatic inequality when r_i<=d_i).

To construct it, take an ideal late sequence from a very small dyadic alpha_*<1/(2k) to 1/2 by doubling. Its sum is 1-alpha_*. Prepend three earlier exponents alpha_*/(8/5)^3, alpha_*/(8/5)^2, alpha_*/(8/5). Their sum exceeds alpha_* because 5/8+(5/8)^2+(5/8)^3>1. Perturb the finite sequence slightly to have strict late ratios >2 and terminal exponent <1/2, preserving the strict sum>1 and early ratios >3/2. For instance shrink the initial late exponents by a slightly greater relative amount than the subsequent ones, and shrink the terminal slightly. Avoid the finitely many forbidden hyperplanes by a further sufficiently small rational perturbation. All requirements are open after the strict perturbation.

The crucial consequence is that, for finite d_i, the two scales

    A_i(alpha) = k-2-alpha(r_i+1),
    B_i(alpha) = k-3-alpha(d_i+1),
    M_i(alpha) = max(A_i(alpha), B_i(alpha))

are distinct at any stage alpha. If d_i=infinity use B_i=-infinity and M_i=A_i. For consecutive alpha<beta,

    k-2-beta*r_i < M_i(alpha),
    k-3-beta*d_i < M_i(alpha)   (if d_i finite).

For the first inequality beta>(3/2)alpha and r_i>=2 suffice. For the second, beta>2alpha gives k-3-beta*d_i < B_i(alpha) since d_i>=1. In the early case alpha<1/k gives A_i(alpha)>k-3, whereas k-3-beta*d_i<k-3. Thus later-stage raw counts are dominated by the earlier-stage digit gap even if the negative collision term has become the leading signal. The extra early sub-doubling stages are what make injective code capacity compatible with the late doubling schedule.

## 4. Balanced tag code and host

Let n tend through positive integers. Put N_i=w_i n, L_g=floor(n^alpha_g). Prescribe positive integer margins D_(i,g,l), 0<=l<L_g, summing to N_i, within factors 1+-eta of N_i/L_g and with successive gaps between fixed positive multiples of n/L_g^2. For example take H=floor(eta N_i/(10 L_g^2)), divide N_i-H L_g(L_g-1)/2=L_g b+a (0<=a<L_g), and put D_l=b+Hl+[l>=L_g-a]. Since alpha_g<1/2, H tends to infinity, giving the claimed bounds.

Use A81's balanced injective-code lemma (proof in [tag-codes-agent81.md](tag-codes-agent81.md), Section 2): for a fixed number q of coordinates with prescribed positive margins bounded by O(N/L_g), there are N distinct words having exactly these margins whenever product L_g/N tends to infinity. Briefly, independent uniform permutations of N labeled stubs in each coordinate realize margins. The canonical bad events assign a pair of positions to same-label distinct stubs in every coordinate, probability p=(N(N-1))^(-q). Sharing a position or a stub in some coordinate gives a lopsided dependency graph: forcing the fixed assignments of an event by swaps preserves every occurring event disjoint in positions and stubs, giving the conditional probability inequality. The maximum neighbor count times p is O(N/product L_g)=o(1), from O(N) position pairs sharing a position and O(N D_g) ordered same-label stub pairs in each coordinate (a specified stub has O(D_g) partners, with D_g the maximum margin). The symmetric lopsided local lemma then gives no collisions. Its elementary induction uses x=1/(D+1) for maximum dependency D>=1 (x=1/2 if D=0), p<=x(1-x)^D, and conditions separately on avoiding nonneighbors and neighbors. Apply independently to each role i, since sum alpha_g>1. Write ell_g(u) for a bulk vertex's digit at stage g.

Take a bulk class B_i of size N_i for every template role i, fully joined according to exact template edges/arcs between classes. Add tag T_(j,g,l) for every template role j, stage g and digit l. Tags form an independent set. Tag T_(j,g,l) connects by the corresponding exact template edge/arc to bulk vertices u of neighboring role i with ell_g(u)=l. Thus projection to R is a colored homomorphism. A bulk vertex has at most qm tag neighbors; a tag's bulk neighbors in each adjacent role i have precisely the prescribed margin. The host is connected, since the bulk blowup of R is connected and every tag has positive neighbors. It uses precisely the source palettes, already appearing in template blocks.

## 5. Separate bulk roles and all tag vertices

Count rooted embeddings, without division by the constant automorphism order. For a bulk vertex of role i, the embeddings without tags number n^(k-1) U_i(w)+O(n^(k-2)) by injective falling-factorial lifts. With >=1 tag there are at most k-2 other bulk positions, after which each tag has at most qm choices by an incident bulk neighbor (tags independent, F connected). Their total is O(n^(k-2)). Different bulk roles are therefore separated.

For a fixed tag of role j, stage exponent alpha, digit l, and with D_p=D_(p,g,l) for adjacent roles p (zero otherwise), the one-tag count is

    sum_{phi,x:phi(x)=j} prod_p (D_p)_(a_p) (N_p-a_p)_(b_p),

where a_p counts neighbors of x mapped to p and b_p the remaining source positions except x; (a)_b is the falling factorial. First choose the required neighbors of the tag, then unconstrained bulk positions without reusing vertices. The lowest total a_p is s_j, witnessed in a block. Thus the leading coefficient after normalization by n^(k-1-alpha*s_j) lies between (1+-eta)^s_j V_j(w), up to o(1). Embeddings with >=2 tags containing this tag number O(n^(k-2-alpha*s_j)), because all its source neighbors are constrained bulk positions and the other tags have bounded choices. Hence the role-stage groups are pairwise separated by powers or coefficient intervals, and all are smaller than any bulk count.

Within one role-stage group the one-tag count strictly increases with l by at least Omega(n^(k-1-alpha*(s_j+1))) between successive digits: every term is nondecreasing in every D_p, and one term with s_j neighbors has at least one growing factor. Increasing a margin by Theta(n/L_g^2) multiplies the scale of that term's difference by Theta(1/L_g) relative to its leading count. This gap dominates the entire multitag error by n^(1-alpha). This argument includes s_j=1 (leaf tags); no degree-two hypothesis is used in this section.

## 6. Exact same-bulk-role comparison: positive incidence and negative collisions

Fix two distinct bulk vertices u,v in role i. Embeddings containing both contribute equally. For the rest, count embeddings rooted at u excluding v versus rooted at v excluding u. There is a unique marked root x in F in each embedding. For any fixed root x, projection phi:F->R with phi(x)=i, independent subset J of source tag positions (x not in J), and a stage g_y for each y in J, first assign all other source positions to their bulk roles injectively, excluding the two root vertices, and compare the identical assignments with root u or v.

For each y in J, after the bulk assignment there is exactly one possible tag image if all its neighbors have a common digit at stage g_y, namely (phi(y),g_y,that digit), and none otherwise. This follows because every source edge to y is a template edge with exact inherited label/direction, all its neighbors are bulk, and at least one neighbor exists. The assignment is an embedding if and only if all these candidates exist and are pairwise distinct. This gives a complete description of injectivity; no induced nonedge conditions are imposed.

Let g be the first stage where root digits differ. For any differing stage h, write l=ell_h(u), l'=ell_h(v), alpha=alpha_h, and define two sums P_(i,h)(l), C_(i,h)(l) of falling-factorial products as follows.

**Positive incidence P.** Sum over all (x,y,phi) with x adjacent to y, deg_F(y)>=3, phi(x)=i, where y is the only tag. In each summand, a_p counts other neighbors of y (excluding x) of role p, b_p counts remaining source vertices except x,y and those neighbors. The exact count with the tag requiring the root edge is

    prod_p (D_(p,h,l)-[p=i])_(a_p) (N_p-2[p=i]-a_p)_(b_p).

Only roles adjacent to phi(y) are used as required neighbors. The first subtraction excludes the adjacent root, the second factor excludes both roots and selected neighbors. Because digits differ, the other root is not in this digit class. Thus the formula applies to l and l' identically. One-tag source leaves adjacent to x have a_p=0 for all p and their counts are independent of l: they cancel exactly. All one-tag source positions not adjacent to x cancel under root swap. Hence the whole one-tag difference is the sum of P(l')-P(l) over differing stages.

For all margins in the prescribed intervals, each term of P with total a_p=r is O(n^(k-2-alpha*r)), nondecreasing in every margin. The minimum r is r_i by block witnesses. If l'>l and Delta=l'-l, every term has a difference O(Delta*n^(k-2-alpha*(r+1))), since increments are O(Delta*n/L_h^2) and the factors with positive a_p are products of a_p bounded-order factors of scale n/L_h. A term with r=r_i yields the matching lower bound by incrementing one such factor by Omega(Delta*n/L_h^2) (all other factors have positive asymptotic scale). Thus uniformly

    P(l)=O(n^(k-2-alpha*r_i)),
    P(l')-P(l) = Theta(Delta*n^(k-2-alpha*(r_i+1))).

**Negative collision C.** Sum over the tuples (x,y,z,phi) defining d_i. Both y,z are tags at stage h, y is a leaf with parent x, z is not adjacent to x, and phi(y)=phi(z). Put a_p=#neighbors of z of role p (none is x or y) and b_p=#remaining bulk positions besides x and these neighbors (exclude y,z). The count in which the tag candidates collide is exactly

    prod_p (D_(p,h,l)-[p=i])_(a_p) (N_p-2[p=i]-a_p)_(b_p).

Indeed z's candidate equals y's root-digit candidate exactly when every neighbor of z has the root digit, in which case both tags are the same actual vertex and the assignment is invalid. The same exclusions of u,v apply; there are k-3 other bulk positions. If d_i=infinity the sum is zero. Otherwise the least total a_p equals d_i, giving by the preceding monotone-factor argument

    C(l)=O(n^(k-3-alpha*d_i)),
    C(l')-C(l) = Theta(Delta*n^(k-3-alpha*(d_i+1))).

Note the minus sign in the actual count: collisions are forbidden, so an increased collision count DECREASES the number of embeddings. This term must not simply be bounded as an error for high degrees.

## 7. Exhaustive error accounting

Consider a fixed configuration (x,phi,J,(g_y)) with >=2 tags.

**Type I: changed nonleaf root neighbor.** Some nonleaf y in J is adjacent to x in F at a differing stage h>=g. On either side, all other neighbors of y are constrained to the root digit at that stage, at least r_i in number. There are at most k-3 other bulk positions. Each constrained vertex has O(n^(1-alpha_h)) choices, all others O(n). Tag candidates are forced; alternatively each has bounded choices. For all finitely many configurations and both sides the absolute difference from Type I is

    O(n^(k-3-alpha_g*r_i)).

It is o(n^A_i(alpha_g)) since alpha_g<1.

**Type II: no changed nonleaf root neighbor.** Every nonleaf tag candidate is identical on the two sides, including availability: if x is a neighbor its digit agrees, otherwise its neighbors are unchanged. Leaf tag candidates always exist; only those with parent x at a differing stage change. A pair of changing leaf candidates always has the same equality status on both sides: they coincide precisely when their template roles and stages coincide (both then have the root digit). Unchanged candidates likewise have the same equality status. If the total validity changes, there must be a collision status change between a changing leaf y and a stable tag z. For equality they must share role and stage. Consequently z is NOT adjacent to x: if z were a leaf at that stage it would change too, and if nonleaf the configuration would be Type I. Thus the pair gives one of the tuples defining d_i, and collision on one side requires every neighbor of z to have the root digit at the corresponding differing stage. This proves there are no Type II differences at all if d_i=infinity.

For exactly two tags in Type II, the difference is exactly minus the change of C. To see the bijective accounting: if both candidates stable or both changing, they cancel; if exactly one changes, z has the same availability on both sides, so only exclusion of an equal candidate can change validity. Equality requires the same template role and stage and the tuple just described. Conversely every tuple in C, with exactly those two tags at a differing stage, belongs to Type II; there is a unique changing leaf and no double counting of such a pair, even when z is also a leaf. Therefore the sum of Type II differences with exactly two tags is minus the sum of C(l')-C(l) over differing stages.

With >=3 tags, use the union bound over possible changed collision pairs in Type II. For a pair at stage h>=g, the >=d_i neighbors of the stable tag z must have the root digit in the side with collision, and there are at most k-4 other bulk positions. If d_i>k-4 there is no such configuration. The total difference is

    O(n^(k-4-alpha_g*d_i))

for finite d_i, and zero otherwise. This is o(n^B_i(alpha_g)) since alpha_g<1. This bound does not require the other tags to be of high degree or the leaf colors to be distinct. It even bounds configurations invalid on both sides, which is harmless.

The exact degree difference therefore equals

    sum_{h:ell_h(u)!=ell_h(v)} [P_(i,h)(ell_h(v))-P_(i,h)(ell_h(u))
                              -C_(i,h)(ell_h(v))+C_(i,h)(ell_h(u))]
       + O(n^(k-3-alpha_g*r_i))
       + O(n^(k-4-alpha_g*d_i)),

with the last term omitted if d_i=infinity. All estimates are uniform over roots and their digits, since F,R,q,w,eta are fixed.

## 8. Dominance and conclusion

At the first differing stage g put alpha=alpha_g and Delta=|ell_g(v)-ell_g(u)|>=1. The positive and negative differences have the respective scales Theta(Delta*n^A_i(alpha)) and Theta(Delta*n^B_i(alpha)), the latter zero if d_i=infinity. These powers are distinct by the choice of exponents, so their difference has absolute value Omega(Delta*n^M_i(alpha)); its sign is determined by the larger scale and the direction of the digit change. This holds even if the leading signal is NEGATIVE and even if Delta varies with n.

Each later stage beta contributes at most O(n^(k-2-beta*r_i)+n^(k-3-beta*d_i)), omitting the second term for infinite d_i. The two-speed inequalities in Section 3 make every such contribution o(n^M_i(alpha)); there are only finitely many stages. Both multitag errors in Section 7 are also o(n^M_i(alpha)). Thus the full rooted embedding counts differ for every pair of distinct bulk vertices in a common role. Injectivity of the code guarantees a first differing stage.

Section 5 separated all other pairs of vertices. Dividing by |Aut(F)| gives the desired literal copy-degree separation. Minimum count grows at least as a positive constant times n^(k-1-max_g(alpha_g)*(k-1)), which tends to infinity. Arbitrarily large n give unbounded orders. This proves the theorem.

## 9. Scope and frontier

The new ingredients are the girth-ten leaf witness, the exact classification of changing leaf-tag candidates by pair collisions, and the two-speed exponent schedule treating the leading negative collision signal rather than incorrectly discarding it. They extend sparse tags to arbitrary connected nonstar patterns with degrees in {1,3,4,...}; stars are independently established. The prior minimum-degree-three case is contained in the construction (all C vanish). The case of a source degree-two vertex is still not established by this proof: r_i=1 can require early doubling, invalidating the capacity argument. A77's multistage arithmetic handles many degree-two patterns, but its joint-class savings and two fine-stage derivative separation need additional analysis of leaf collisions and pendant triangles before combination. No assertion of a complete solution of Dovzhenok Problem 1 is made; review and priority pending.

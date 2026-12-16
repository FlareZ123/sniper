# Sharp-order effective approximation for every fixed block maximum degree

Agent 130, 2026-12-13, issue #4131 companion. Author-level analytic result; independent review and external priority confirmation pending. No new original-problem count. This strengthens the approximation and lower-deficit bounds of [the earlier fixed-degree effective theorem](effective-fixed-degree-entropy-agent130.md) (immutable original proof blob 105883edc88b04790cd84fa3799c7214b53c77c9).

## Theorem

Use the previous notation: Delta>=3, b=Delta-1, B=Bell(b); A(T) is the exact number of rooted degree-Delta block realizations of one outward rooted tree T, with its root reserving a parent bridge. M_Delta(j)=max_{|T|=j} A(T), and

    Lambda_Delta = sup_{j>=1} M_Delta(j)^(1/(j+1))

is the common exponential rate of the ordinary and vertex-marked full-deck fibers F_Delta(n), F_Delta^*(n).

For K>=2 set

    L_K = (b^2+1)K+b^2+1,
    gamma_K = max_{1<=j<=L_K} M_Delta(j)^(1/(j+1)),
    C_b = 3b^2+b+8.

Then the explicit improved enclosure is

    0 <= log_2 Lambda_Delta - log_2 gamma_K
       <= C_b log_2(B)/K.                                  (1)

Thus the previous O_Delta(log K/K) error can be replaced by O_Delta(1/K) with only a constant-factor larger enumeration cutoff. In particular at every sufficiently large order,

    n log_2 Lambda_Delta - O_Delta(n/log n)
       <= log_2 F_Delta(n), log_2 F_Delta^*(n)
       <= n log_2 Lambda_Delta + O_Delta(1).                (2)

The lower-deficit bound in (2) is universal; this does NOT assert the matching Omega(n/log n) deficit for all degrees. The existing sharper degree-three deficit Theta(n^(2/3)(log n)^(1/3)) is o(n/log n), so is consistent with and stronger than (2).

There is also an exact context-cycle variational characterization: Lambda_Delta equals the supremum of W^(1/C) over all simple directed degree-state cycles of one-continuation rooted contexts as defined next. This uses cycles of at most b transitions but allows arbitrarily large finite side subtrees.

## 1. One-continuation contexts and multiplicative weights

In the rooted block inverse, children of each vertex are partitioned into clique groups. A group of size g can contain a child of outdegree d only when d+g<=Delta. Local partitions and recursively chosen child rooted types are quotiented by permutations of equal outward child shapes.

A context from state p to state q, 1<=p,q<=b, consists of a root with p children, one distinguished hole intended for a continuation of outdegree q, and p-1 fixed finite rooted side shapes T_1,...,T_(p-1) (each outdegree<=b). Its cost is

    c=1+sum_i |T_i|.

Its weight w is the exact number of choices of admissible clique groups and rooted realizations of all side children, quotienting equal side shapes, with the hole provisionally distinguished and carrying one formal rooted type. This is a finite integer given by the same Burnside formula as A(T). Every singleton group is allowed, so w>=1. If a continuation Q of root outdegree q has outward shape different from every side shape, there can be no rooted isomorphism interchanging the hole and a side child. Hence the exact multiplicative identity

    A(context[Q]) = w A(Q),    |context[Q]| = c+|Q|.       (3)

This identity does not require distinct side shapes or large realization counts. All degree conditions on the hole and sides are included in w.

Compose a directed path of contexts by inserting each next context at the previous hole. For a compatible sequence of r contexts put C=sum c_i, W=product w_i. Provided every inserted continuation is distinct from the side shapes of its containing context, (3) multiplies to A(composite[Q])=W A(Q).

## 2. Bounded seed avoidance lemma

Consider any compatible context path of length r<=b. Let s be its total number of side-child occurrences, so s<=b(b-1). Fix the terminal outdegree q in {1,...,b}. There is a seed Q of that outdegree with size h in

    b+1 <= h <= b+s+1 <= b^2+1

such that a single composition of the path has no equality between a continuation and a side shape.

Indeed at transition i the inserted continuation has size h plus the total cost of transitions after i. Each side occurrence therefore forbids at most one possible integer h. Choose from the s+1 consecutive integers above, avoiding these at most s forbidden values. A rooted tree of any required outdegree q and size h>=q+1 is obtained with q-1 leaf children and one path child of h-q vertices. It is an admissible seed and A(Q)>=1. Equality of shapes is ruled out by inequality of sizes.

If the path is a directed cycle (its initial and terminal degree states agree), the same choice can prevent collisions through EVERY repetition of the cycle. At transition i in any repetition the size of the continuation is

    h + (cost of the suffix of this cycle after i) + t C,

for some integer t>=0. A side occurrence forbids one residue class modulo C. Since C>=r+s>s, the s+1 candidate h values represent distinct residues modulo C. Avoid all at most s bad residues. Consequently every number t>=1 of repetitions produces an admissible rooted tree of size h+t C and at least W^t realizations. Taking t->infinity in the variational definition of Lambda gives

    W^(1/C) <= Lambda_Delta.                               (4)

Conversely, given any admissible T, use the self-loop context p=q=2 with one side child T. It has cost |T|+1 and weight >=A(T) (choose the two singleton groups). Equation (4) and the original variational formula prove the exact cycle-supremum identity. A closed walk can be decomposed into simple cycles, and its log weight/cost is their cost-weighted average, so only simple cycles of length <=b need be considered.

## 3. Large-subtree skeleton and short cycles

Fix K>=2 and any rooted outward tree T of size n>=K, maximum outdegree b. Call a vertex large if its descendant subtree has size >=K. The large vertices induce a rooted tree L. Write ell for its number of leaves. Those leaf subtrees are disjoint and each has size at least K, so ell<=n/K. At a leaf of L every original child is small, and its whole descendant subtree has size at most b(K-1)+1.

The number of branch vertices of L with at least two large children is <=ell-1. The maximal nonempty paths of vertices with exactly one large child number <=2ell-1: contract those paths, leaving at most 2ell-1 branch/leaf vertices and their edges, with possibly one additional prefix above the first such vertex. Call these paths unary chains (a terminal large child just below the chain is NOT counted in the chain).

At a unary-chain vertex v the unique large child is distinct in size from every small child, so v supplies exactly a context (3), with each side size <K. Its parent/continuation degree states lie in {1,...,b}. Its cost c_v is one plus the total small side sizes. Each chain is therefore a compatible directed walk in the b degree states, with multiplicative weights and additive costs. By repeatedly removing a segment between equal states, decompose its edges into simple directed cycles and a residual simple path of length <=b-1. The remaining context transitions still match their degree states. All costs and weights are preserved multiplicatively/additively even though the contexts have been recomposed.

For all these short paths and cycles, each transition has cost <=1+(b-1)(K-1)<=bK. A path or cycle of <=b transitions thus has total cost C<=b^2 K. Set Q_b=b^2+2, which bounds h+1 in the seed lemma.

For a simple residual path the seed lemma constructs a genuine tree of size C+h<=L_K with A>=W. By definition of gamma_K,

    log_2 W <= (C+Q_b) log_2 gamma_K.                       (5)

For a simple cycle choose t=ceil(K/C). Then K<=t C<K+C, and the repeated composition from the collision-free seed has size h+t C<=L_K and A>=W^t. Hence

    log_2 W <= C log_2 gamma_K
                 + (Q_b C/K) log_2 gamma_K.                 (6)

These bounds do not assume any cycle attains Lambda or that the relaxed children are actually distinct: distinctness was ensured at all insertions by the seed lemma. The cases of an empty residual path contribute zero.

## 4. Global bound

Use the exact context identities along unary chains. At a branch vertex of L use the crude inequality A(T_v)<=B product_{children u} A(T_u). Its small side children each have A<=gamma_K^(|T_i|+1); charge cost c_v=1+sum |T_i|, with excess logarithmic cost at most log_2 B + b log_2 gamma_K. At a leaf of L use A(T_v)<=gamma_K^(|T_v|+1), charging its entire subtree and excess log_2 gamma_K.

These charged sizes, including all unary context costs, partition the n vertices: every small subtree is attached either to a large leaf, a large branch, or a unary context, exactly once. The total cost in the cycles in (6) is <=n. There are at most 2ell-1 residual paths, <=ell-1 branch vertices and ell large leaves. Since 1<=gamma_K<=B, adding all inequalities gives

    log_2 A(T)
      <= n log_2 gamma_K
         + [Q_b n/K + 2Q_b ell +(b+1)ell+ell] log_2 B
      <= n log_2 gamma_K + C_b (n/K) log_2 B.

Maximize over T and send n->infinity, using the established limit of M_Delta(n)^(1/n). This proves the upper inequality in (1). The lower one follows immediately from gamma_K<=Lambda.

## 5. All-order full-deck lower bound

Choose K=floor(c_Delta log_2 n) for a sufficiently small positive constant c_Delta so that B^(L_K+1)<=sqrt(n). Take a maximizing shape of size j<=L_K with a=A(T) and log_2 a=(j+1)log_2 gamma_K. If needed, use the comb amplification of the earlier theorem: make a chain of t vertices with a copy of T attached by a bridge at each vertex. Since the continuing subtree is strictly larger than the side module, all a^t assignments are distinct rooted types. With t=max(1,floor(L_K/(j+1))), the amplified size J=t(j+1)=Theta_Delta(log n) and a'=a^t<=B^J<=sqrt(n). It reserves a parent bridge.

Pack m=floor(n/(J+1)) such modules in perfect binary clusters along a spine, with s<=1+log_2 m clusters as in the earlier full-deck histogram proof. The degree cap is preserved. The lower bound for both ordinary and marked fibers is

    (a')^m / [2^m n^(s+1) (m+1)^(a' s)].

The main logarithmic term is m J log_2 gamma_K, which is n log_2 gamma_K-O_Delta(n/log n). The three loss terms are O(n/log n), O(log^2 n), and O(sqrt(n)log^2 n), respectively. Equation (1) gives n(log_2 Lambda-log_2 gamma_K)=O_Delta(n/log n), proving (2). The upper bound in (2) is unchanged from the earlier theorem.

## Scope check and outstanding questions

The degree-three sharp deficit Theta(n^(2/3)(log n)^(1/3)) is asymptotically smaller than n/log n, and hence remains stronger. The matching Omega(n/log n) lower deficit for degrees four through eight is not weakened. The new result extends only the general all-fixed-degree lower construction and effective approximation; it does not assert an upper deficit of that order.

The new effective cutoff is O_Delta(K), and all estimates are explicit. It is not a polynomial-time algorithm in K: rooted shape enumeration remains exponential. The later [finite optimal cycle theorem](finite-context-optimum-agent130.md) proves attainment, integer radical algebraicity, finite-state upper certification and exact decidability for every fixed Delta. The sharp general upper deficit and practical cutoff bounds remain open. For fixed degrees with previously certified exact rates and compatible sharper results, those remain stronger.

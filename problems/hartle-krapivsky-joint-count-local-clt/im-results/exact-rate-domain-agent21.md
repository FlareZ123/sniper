# Exact effective rate domain for joint degree/leaf-degree counts

Agent 21, 2026-12-13. Author-level complete companion to the fixed-K lattice CLT and the global tilted saddle theorem, not an additional original source-problem count. Independent review requested.

## 1. Statement

Use the model and fixed cutoff K>=1 of [the global saddle manuscript](global-tilted-saddle-agent21.md) (blob cc08771e718ab9b5169a99d65df9dcb1aab53fc2). Let x=(L,x_{k,l}:2<=k<=K,0<=l<k) denote the limiting normalized counts; L is the leaf fraction. Let r=k-l for each of the listed nonleaf types, and define the affine functionals

* C=1-L, H=C-sum x_{k,l},
* A=L-sum l*x_{k,l},
* B=2C-sum r*x_{k,l},
* R0=sum_{r=1} x_{k,l}.

Thus H is unlisted nonleaf mass, A unlisted leaf-incidence mass, and B unlisted nonleaf-core degree mass. Set

    P = {x>=0, H>=0, A>=0, B>=H, A+B>=(K+1)H}.
    Q = R0+min(H,A).

Let I be the good rate function given by the Legendre transform of the global analytic pressure in the cited manuscript (the speed N-s normalization there is asymptotically equivalent to normalization by N). Then

**Affine PA, delta>-1:**

    dom I = {x in P: L=1 or Q>0}.

**Uniform attachment:**

    dom I = {x in P: Q>0 and (H>0 or A=B=0)}.

In both cases closure(dom I)=P, and int(dom I)=int(P). Hence the compact-interior relative saddle theorem now has a completely explicit polyhedral region of validity. In affine PA the exceptional star point (L=1, all other coordinates zero) has rate exactly log(2+delta); in uniform attachment its rate is infinite. These conclusions hold for every fixed finite initial tree of size at least two.

The distinction between closure of the rate domain and the finite-rate domain is essential. For example, a linear-size nonleaf core with vanishing core leaf fraction is superexponentially rare under either growth rule. Condensation of a macroscopic degree mass on o(N) vertices can have finite exponential cost under affine PA but not uniform attachment.

## 2. Necessary graph constraints

In any tree of size N>=3, delete its leaves. The induced nonleaf core is a tree on C_N=N-L_N vertices, possibly a singleton. For N>=K+2 all nonleaf vertices of degree <=K have r>=1: the only tree with a nonleaf vertex of r=0 is a star, whose center then has degree N-1>K. Let H_N be the count of unlisted cores, A_N the leaves incident to these cores, and B_N=2C_N-sum_{listed} r X_{k,l}. Counting leaves and the core's degree sum gives

    A_N>=0, sum_{unlisted} r = B_N-2,
    sum_{unlisted} k = A_N+B_N-2 >= (K+1)H_N.

If the core has at least two vertices, every core r>=1, so B_N>=H_N+2. If the core is a singleton, H_N=1 and B_N=2. Thus X_N/N belongs to P for every sufficiently large N. Outside P a neighborhood has probability zero eventually, so I is infinite there by the LDP open-set lower bound.

Write R_N for the number of core vertices of core degree 1, defined as zero when the core is a singleton. Unlisted r=1 vertices carry at least K leaf neighbors, each counted only once. Therefore

    R_N <= sum_{listed r=1} X_{k,l} + min(H_N,A_N/K).

Consequently if x in P has C>0 and Q=0, approaching x forces C_N/N bounded away from zero and R_N/N tending to zero.

## 3. Vanishing core leaves are superexponential

Fix 0<c<=1 and consider E_N={C_N>=cN, R_N<=epsilon N}. Take epsilon<c/8, and let eta=c/8. Work after the tree first has size at least three. A new vertex is always a leaf. The core grows by one exactly when the selected parent is a leaf: that leaf is promoted to a new core vertex adjacent to its old (nonleaf) neighbor v. If the core already has size >=2, then the promoted vertex has core degree 1. If v has core degree 1, its degree becomes 2 and R stays constant; if v has degree >=2, R increases by one. The exceptional singleton-to-two transition produces R=2. In particular R never decreases after the core has size two. All core vertices of r=1 remain eligible for at most one promotion of the first, nonbranching kind.

On E_N there are at least cN-O(1) total promotions, of which at most epsilon N+O(1) are branching. Discard times below eta N (at most eta N promotions), and nonbranching promotions whose old neighbor v has more than D leaf neighbors at selection time. There are at most N/(D+1) latter promotions: their old neighbors v are all distinct, and the sets of leaf neighbors counted at their respective promotion times are disjoint, since a leaf has a unique neighbor throughout its leaf lifetime. Choose the integer D with D+1>=8/c. For large N this leaves at least cN/2 nonbranching promotions after eta N having v of r=1 and at most D leaf neighbors. At each such time before the promotion the current R is at most epsilon N.

At any step with current size n>=eta N and R<=epsilon N, the number of candidate leaf targets for a low-leaf nonbranching promotion is at most DR<=D epsilon N. In affine PA all leaf weights are a=1+delta, and the total attachment weight is lambda n-2 where lambda=2+delta; in uniform attachment the weights are one and total n. The conditional probability of this qualifying step, including the condition on current R, is therefore bounded by p=M(c,D,model)epsilon for a fixed finite M, uniformly in the past. For any prescribed subset of step indices the probability of qualifying at all of them is at most p raised to the subset size by iterated conditioning. The union over index subsets yields

    Pr(E_N) <= 2^N (M epsilon)^{floor(cN/2)}

for all sufficiently small epsilon and large N. The constant in the base does not grow with N or depend on epsilon. The speed-N upper exponent tends to minus infinity as epsilon tends to zero. An open neighborhood of any x with C>0,Q=0 is contained in such an event for arbitrarily small epsilon; the LDP lower bound gives I(x)=infinity. This does not rely on an entropy estimate for unlabelled core paths or on bounded maximal degree.

## 4. Uniform attachment cannot condense

Suppose H=0 and A+B>0 at a proposed point. In a sufficiently small neighborhood, the unlisted core set S has |S|<=epsilon N and sum_{v in S} deg(v)>=cN for some fixed c>0. Every vertex outside the finite seed has degree one plus its number of children; the seed contributes only a fixed additive correction to this identity. Thus at least (c-epsilon)N-O(1) births have their parent in S. Discard the first eta N steps, with eta=c/8, leaving at least cN/2 for small epsilon. For any fixed set of at most epsilon N possible labels, the conditional probability of such a parent selection at every remaining step is at most epsilon/eta under uniform attachment. Union first over qualifying time subsets and then over possible S gives

    Pr(the neighborhood) <= 4^N (epsilon/eta)^{floor(cN/2)}.

This is again superexponential as the neighborhood shrinks. It proves the extra uniform restriction. In particular L=1 is excluded in uniform attachment even without Section 3.

## 5. A finite-cost realization lemma

For a fixed rooted unlabelled tree T of n new vertices, attach its root by one edge to a specified vertex of the fixed seed. Let c_v be child counts and s_v subtree sizes in T. The number of increasing labellings of T up to rooted automorphism is

    n! / ( |Aut(T)| prod_v s_v ).

Indeed the recursive choices of label sets for children give multinomial factors, with smallest label at each root; their product telescopes to the hook formula, and the automorphism group acts freely on labellings. Also |Aut(T)|<=prod_v c_v! by the recursive child-permutation bound. Each increasing labelling gives a distinct parent-choice history.

In affine PA the weight of each such history is

    w_seed prod_v (a)^{overline c_v} / [lambda^n (nu)^{overline n}],

where a=1+delta>0, nu=|seed|-2/lambda>0, and w_seed>0 is the initial weight of the attachment vertex. Since (a)^{overline c}/c!>=min(1,a)^c and sum c_v=n-1, the probability of the specified unlabelled shape is at least exp(-O(n)) provided sum log s_v=O(n). Here n!/(nu)^{overline n} is polynomial in n (by the gamma ratio). In uniform attachment the analogous assertion holds for uniformly bounded child counts, because |Aut(T)|<=prod c_v! <= (D!)^n and the history denominator is (|seed|)^{overline n}. Attaching T to the seed changes its degree/leaf-degree empirical vector by only O(1/n): the root and a fixed number of seed vertices or adjacent vertices can change type, and all other vertices of T retain their types (our constructed roots are nonleaves).

Consequently, a sequence of such trees with empirical profiles approaching x along any subsequence of sizes, with uniform constants in the hook bound and (for uniform attachment) child-degree bound, proves I(x)<infinity. In detail the event probabilities are >=exp(-M N) along that subsequence. The LDP upper bound on each closed neighborhood forces its infimum of I to be <=M; lower semicontinuity of I then gives I(x)<=M.

## 6. Bounded-degree profiles and balanced binary modules

First suppose x is rational, H>0 and Q>0. The unlisted means (B/H,A/H) belong to the convex hull of integer pairs

    r>=1, l>=0, r+l>=K+1.

To see equality with the real polyhedron, for any point choose r0 in [max(1,K+1-l),min(r,K+1)], put l0=K+1-r0, and write (r0,l0) as a mixture of (1,K) and (K+1,0). The nonnegative coordinate increments are themselves mixtures of integer floor/ceiling increments. All weights may be rational. If R0=0, then A>0 since Q>0; reserve a small positive rational amount e<min(H,A/K) of the unlisted mass for the pair (1,K). Subtracting it leaves H-e>0, A-Ke>=0, B-e>=H-e and (A-Ke)+(B-e)>=(K+1)(H-e), so the remaining mixture still exists. We have completed x to a finitely supported rational profile of nonleaf types with positive core-degree-one mass, total core-degree sum 2C, and total incident-leaf mass L. Every nonleaf pair has r+l>=2. If H=0,A=B=0,Q>0 the listed types already supply exactly such a profile.

Scale this profile to a finite integer base list of (r,l) pairs, of length m, such that sum(r-2)=0. The list has at least one pair with r=1 (and hence some r>=3). Scale further if necessary so that there are at least three entries with r>=2 and all lists below have at least two vertices. Construct three core modules: the base list with two external ports; the plus list obtained by removing one fixed r=1 pair, with three external ports; the minus list obtained by adding a copy of that pair, with one external port. Their degree excesses sum(r-2) are respectively 0,+1,-1. For a module with p ports, choose p distinct r>=2 vertices and reserve one incident stub at each. The residual internal degrees are all positive, sum 2(m_module-1), and hence are realizable by a tree, for example by a Pruefer code with the prescribed degree multiplicities. Attach l leaf children to the corresponding core vertex of each module.

Take a full binary macro tree of height J>=1. Put the base module at its root, plus modules at nonroot internal vertices and minus modules at its leaves. Join the modules along the macro edges using the reserved ports (one upward and two downward at an internal vertex, etc.). This produces an ordinary tree with exactly the specified final degrees and leaf-degrees at all core vertices. The number of minus modules exceeds the number of plus modules by two; hence the entire normalized profile tends to the base profile, with only O(1) discrepancy in each unnormalized count. The size of each module and the maximal degree are bounded independently of J.

Root the constructed tree in the base core module. For a vertex in a module at macro depth j, its rooted subtree size is bounded by a fixed constant times 2^{J-j+1}: its descendants are inside that module and modules below it. There are O(2^j) vertices at macro depth j. Thus the hook sum satisfies

    sum log s_v <= O(sum_{j=0}^J 2^j (J-j+1)) = O(2^J)=O(N).

Section 5 proves finite rate in either model for these rational points. It was important to use balanced modules rather than a path of modules, which need not have bounded hook sum per vertex.

## 7. Affine condensation at H=0

It remains to realize rational points with H=0 and unlisted degree mass A+B>0 in affine PA, when C>0 and Q=R0>0.

If B>0, scale the listed core profile to a finite integer list of n pairs with total core-degree deficit

    b=-sum(r-2)=B*scale>0.

Each entry has r>=1. The desired child counts c=r-1 have sum n-b. There exists a rooted core forest with these child counts and b components: order the counts nonincreasingly, begin with b available root slots, consume one slot per vertex and create c child slots. Increments c-1 are nonnegative until the remaining counts are zero, after which each increment is -1. The number of slots is therefore positive before the last vertex and exactly zero after it. This constructs the forest with those root and child positions, irrespective of label order.

Take j independent copies of that fixed forest, attaching every component root to one common new hub, and attach l leaf children to every listed core. Add j*A*scale leaves at the hub (choose the common scale to clear all denominators). The hub has core degree jb, and all listed vertices have exactly their prescribed degrees because every core now has a parent. The hub's number of adjacent leaves is j*A*scale. Its relative mass goes to zero, while its normalized core-degree and leaf-incidence masses approach B and A. The total new-vertex mass per copy is scale*(C+L)=scale since the hub itself is only one extra vertex. Root at the hub; all other subtrees have bounded size, and the hub contributes log N to the hook sum. The affine probability lower bound applies even though the hub degree is unbounded.

If B=0 and A>0, the listed rational core profile is balanced, with positive r=1 mass. Build the binary-module tree of Section 6 using only the listed cores and their prescribed leaves. Attach a new hub to one core vertex of this tree, changing only that vertex's type by O(1), and give the hub A*scale times the number of macro modules leaves (or rounded integral counts; the O(1) difference does not matter). The normalization is now the desired total C+L=1. Rooting at the hub adds at most one extra ancestor above the earlier module root (choose that vertex as attachment point), and the hook sum is still O(N). The affine probability bound again applies.

If C=0, then P forces x=(1,0,...,0). A single hub receiving all new births approaches this point and has finite affine exponential cost.

## 8. Extension to real profiles and exact star cost

All the constraints defining P have rational coefficients. Fix any real admissible x. In its minimal face of P it is a relative interior point. For the affine case with C>0, choose the branch R0>0 or (H>0,A>0) of Q>0 that holds; for uniform attachment, also keep the branch H>0 or impose H=A=B=0. The imposed equalities are rational face constraints because H,A,B are nonnegative throughout P. The remaining positive inequalities hold throughout a sufficiently small relative neighborhood of x. By rational density in a rational affine space, x is a convex combination of finitely many rational points in that neighborhood (choose a small rational simplex containing x in its relative interior, with the zero-dimensional case already rational). Each such point has finite rate by the constructions. Convexity of I then yields I(x)<infinity. The affine star was treated separately. This establishes exactly the announced domains, including their lower-dimensional faces.

The pressure Hessian in the global saddle manuscript is positive definite, so the gradient image is open and lies in the rate domain; thus P is full-dimensional. Every point of int P has H>0 and A>0 (the respective nonconstant affine nonnegative functionals cannot vanish at an interior point). Therefore int P lies in both domains, and closure(dom I)=P and int(dom I)=int P follow.

For completeness compute the star rate exactly. In affine PA the probability that every new birth chooses a fixed seed vertex is a rising-factorial ratio with exponential rate lambda^{-N}; the finite seed changes the asymptotic leaf fraction by O(1/N), so the same closed-neighborhood argument gives I(star)<=log lambda.

Conversely, on the event C_N<=epsilon N, at most epsilon N new births can select a leaf, since each such birth increases the nonleaf-core size by one (ignore the fixed initial size). At all times n>=eta N on this event, C_n<=epsilon N. The conditional probability of selecting a nonleaf in a state with this core bound is at most

    p_N = max_{eta N<=n<=N} [n-2+a epsilon N]/[lambda n-2]
        <= 1/lambda + O(epsilon/eta)+o(1)

for fixed eta>0. Indeed the leaf weights are a each. Take epsilon small enough that p_N<1. Union over the at most epsilon N exceptional time indices after eta N; use the conditional probability bound at each prescribed remaining step (including the condition C_n<=epsilon N). With binary entropy Hbin, the standard bound sum_{j<=epsilon N} binom(N,j)<=exp(N Hbin(epsilon)+o(N)) gives an upper speed-N exponent

    Hbin(epsilon) + (1-eta-epsilon) log(1/lambda+O(epsilon/eta)).

By the LDP lower bound on open star neighborhoods, let epsilon decrease to zero and then eta decrease to zero to obtain I(star)>=log lambda. This gives equality. No claim is made here of an explicit numerical formula for I on other faces, though the global pressure determines it.

## 9. Reproduction and literature scope

The exact checker [JointDomain21.py](../sims/JointDomain21.py) (blob 72113ab3d583ac856688b21310ddec7b11589bb8) constructs 120 finite balanced-module and hub-forest trees from a fixed PRNG seed, verifies every prescribed degree/leaf-degree, tree connectivity/acyclicity, 720 cutoff constraints, the core-leaf inequality and rooted hook sizes. The maximum tested hook-bit sum divided by size was 1.9530090684253916. These checks are diagnostics; the proof above is unrestricted in K and all sizes of profile construction.

Prior scalar leaf LDP: Bryc, Minda & Sethuraman, *Large deviations for the leaves in some random trees*, Adv. Appl. Probab. 41 (2009), 845-873, DOI 10.1239/aap/1253281066. Prior degree-structure LDP and condensation term: Choi & Sethuraman, *Large deviations for the degree structure in preferential attachment schemes*, Ann. Appl. Probab. 23 (2013), 722-763, DOI 10.1214/12-AAP854. Neither degree-only statement is the joint leaf-incidence and core-leaf boundary classification proved here. Scoped search on 2026-12-13 for joint degree/leaf-degree rate-domain and condensation found the original Hartle-Krapivsky source, the above scalar/degree LDPs and ordinary recursive-tree degree results, but no matching joint-domain theorem. This is a new author-level companion relative to the dossier, pending independent review and broader priority clearance. The original source candidate's journal-version hold is unchanged.

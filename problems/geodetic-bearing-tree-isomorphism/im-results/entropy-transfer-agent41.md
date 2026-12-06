# Entropy transfer for rooted bearing-tree decks

**A41, 2026-12-06.** Author-level theorem and exact numerical certificate; independent review and external priority remain open. Companion to the internally verified negative solution of Gorovoy–Zmiaikou Conjecture 1, not a second original-solution count. This result is independent of the earlier uniform-extension inverse and local-limit arguments.

## 1. Statement

A graph is geodetic if it is finite, simple, connected, and has exactly one shortest path between each two vertices. Write B(G,v) for the rooted spanning tree of these paths from v, and D(G) for the multiset of rooted isomorphism types of B(G,v), over all v. A vertex-rooted graph type includes its root as part of the isomorphism data.

Let C be any isomorphism-closed class of nonempty geodetic graphs, containing every complete graph K_j (j>=1), and closed under gluing two graphs by identifying one vertex of each, with no other identifications or added edges. Let a_n count the unrooted graph isomorphism types of order n in C, and F_n be the maximum cardinality of one D-fiber among these types. Then, in the extended nonnegative reals,

    lim_(n→∞) (log F_n)/n = lim_(n→∞) (log a_n)/n
                           = limsup_(n→∞) (log a_n)/n.      (1)

Both limits exist, including the possibility +infinity. In particular, if C has finite exponential growth constant gamma, the maximum fiber has size gamma^(n+o(n)). This concerns the maximum fiber, not a claim about a typical fiber or about the number of decks.

The class of all connected geodetic graphs satisfies the hypotheses: geodeticity survives vertex gluing because crossing paths must pass through the identified vertex; excursions into the other component cannot shorten a path within one side. Block graphs (every block complete, with bridges considered K_2 blocks) also satisfy them and are geodetic by the same argument along their block-cut tree.

For connected block graphs the common constant gamma is characterized in section 4 and satisfies the rigorously certified bounds

    10000000/2386857 <= gamma <= 1250000/298357,
    i.e. 4.1896100185... <= gamma <= 4.1896117738....

Thus the maximum rooted-deck ambiguity is exponentially as large as the entire class of block graphs. This greatly exceeds the ~1.414408 base optimal within our previously analyzed fixed uniform-stage odd-cycle extension family. The constant for all geodetic graphs is at least this block-graph constant; determining it, including whether it is infinite, is a distinct enumeration question. Equality (1) holds regardless.

## 2. Turning ordinary graph entropy into common outward skeletons

Let R_k count rooted graph isomorphism types of order k in C. Forgetting the root and choosing it gives a_k <= R_k <= k a_k. For every rooted tree type T of order k let c_T count rooted graphs (G,v) with B(G,v) isomorphic to T. There are at most 4^(k-1) such T: the ordered rooted trees have an injective balanced-parentheses encoding of length 2(k-1). Also c_T <= 2^binom(k,2), since every rooted graph has a representative on k named vertices with its root at vertex 1.

Bin the positive c_T by j=floor(log_2 c_T). There are at most B_k=1+binom(k,2) bins. Some bin accounts for at least R_k/B_k rooted types. Let T_1,...,T_d be the distinct skeletons in it, and c_i their respective counts. Then d 2^j >= R_k/(2 B_k).

Form a new rooted graph M by taking a new vertex r and one independently chosen rooted graph M_i of skeleton T_i for each i. The roots v_i of the chosen graphs are all distinct. Partition the set of indices [d] arbitrarily. For each part make r together with its v_i a complete block, leaving all other cross-module pairs nonadjacent. Equivalently first glue those complete blocks at r, then glue each chosen M_i at its own v_i. Therefore M is in C, has order N=1+kd, and is geodetic.

Its bearing tree from r has a child subtree T_i at each v_i, independently of all choices: r to v_i is a unique edge; the only entrance to the rest of M_i is v_i. Sibling edges do not occur in the bearing tree. Call the common skeleton T_*.

All Bell(d) * product_i c_i outcomes are distinct **as rooted graphs**. A rooted graph isomorphism preserves its bearing tree, so preserves each of the distinct child skeleton types and maps its descendant set onto the corresponding set. The induced rooted graph on that descendant set recovers M_i; the edges among the child roots recover exactly the partition. Conversely the selected rooted types and the partition suffice to determine the graph. Consequently there is a family of b=Bell(d)*product_i c_i rooted modules of order N sharing a single outward skeleton.

We need a uniform elementary Bell bound. For 1<=ell<=d, the ell^d maps [d]→[ell] give set partitions by nonempty inverse images, each partition with at most ell! preimages. Thus Bell(d)>=ell^d/ell!. For d large take ell=floor(d/log d), so ell>=d/(2 log d), and log(ell!)<=ell log ell<=d. Enlarging an absolute constant for the finitely many smaller d, we obtain

    log Bell(d)/d >= log d - log log(d+1) - O(1).

Since d<=4^(k-1), this gives

    (log b)/d >= log d + j log 2 - O(log(k+1))
              >= log R_k - O(log(k+1)).                     (2)

The constants are absolute. No assumption on growth of R_k has been used.

## 3. Turning a common outward skeleton into full-deck ambiguity at all orders

Fix a family of b rooted module types of common order N>=2 and identical outward bearing-tree skeleton T, all in C. We show

    liminf_(n→∞) log F_n/n >= log(b/2)/(N+1).              (3)

The bound is trivial if b<=2; the construction also works for those cases.

Let D=N+4. For large n, take m=floor((n-1-D)/(N+1))>=1 and write its binary expansion as m=sum_(h in H) 2^h with s=|H|. Construct a tree core with a central vertex r, D marker leaves at r, and, for each h in H, a branch consisting of a full perfect binary tree of height h, joined by its root to r. Its 2^h leaves are module sites. Glue one chosen rooted module at every site by identifying the module root with the leaf. The entire augmented branch has (N+1)2^h-1 vertices, since a perfect binary tree with L leaves has 2L-1 vertices and each leaf adds N-1 new ones. The total order so far is 1+D+(N+1)m-s. Attach a padding path with L=n-[1+D+(N+1)m-s] new vertices at r. Here s<=L<=s+N. Thus the final order is exactly n, and all graphs are in C by iterated vertex gluing with K_2. The same core, including padding, is used for every assignment.

There are b^m assignments of the rooted types to the distinguished sites. The center r is recognizable from graph degree: it has degree D+s+1>N, whereas every module vertex has degree <=N and every other core vertex has degree <=3. Any isomorphism fixes the center and permutes components of G-r. Distinct genuine branches have distinct orders (N+1)2^h-1>=N, so cannot be confused with each other or with marker leaves. The padding path, rooted at its vertex adjacent to r, cannot be confused with a genuine branch of h>=1, whose root has two children. In the only possible exceptional interchange, h=0, the module must itself be the unique rooted type of a path rooted at an endpoint, so its type is forced on both sides.

Within a matched genuine branch h, the binary skeleton consists exactly of vertices at distance <=h from the branch root: all other module vertices have distance >h. This assertion follows from the one-vertex gluing, since each module is attached at one leaf only. An isomorphism restricts to a rooted automorphism of the binary tree and determines the module type at every leaf. The automorphism group of a full binary tree with 2^h leaves has size 2^(2^h-1), by independently swapping its two child subtrees at each internal node. Hence a fixed graph isomorphism class is represented by at most 2^(m-s) assignments (the possible padding interchange introduces no different module type at h=0). In particular the weaker bound 2^m suffices.

Next, the whole rooted deck is determined by the b-entry histogram of chosen module types separately for each h in H. To see this, a core-rooted bearing tree is independent of all choices, since every crossing path enters a module at its site and the outward module skeleton is always T. A bearing tree rooted at a private module vertex x consists of its local bearing tree rooted at x, joined at the attachment root to the bearing tree of everything outside the module, rooted at the attachment site. The latter is determined by the core and the common outward skeletons of the other modules. In the fixed core, all leaves of a given perfect branch are equivalent under a rooted binary tree automorphism fixing the remainder of the core. Thus the multiset contribution of private vertices of a module of specified type depends only on that type and h, not on its position within the branch or on the other choices. This proves the histogram assertion, including the center, marker and padding roots. It does NOT assert the converse: different histograms may also coincide as decks, which only helps our bound.

Each histogram has at most (m+1)^b possibilities, and s<=1+log_2 m. By pigeonhole there is some deck occurring for at least b^m/(m+1)^(bs) assignments. After dividing by the isomorphism multiplicity bound,

    F_n >= b^m / [2^m (m+1)^(bs)].                         (4)

For fixed b,N, m/n→1/(N+1) and bs log(m+1)/n→0. This proves (3) for all sufficiently large n, without restricting n to a progression.

Apply (3) to the b,N from section 2. With absolute constants, (2) yields

    liminf_n log F_n/n
      >= [d(log R_k-O(log(k+1)))-log 2]/(kd+2).

Now choose k→∞ along a subsequence realizing lambda=limsup log a_k/k. Since log R_k>=log a_k, kd/(kd+2)→1 and the O(log(k+1))/k loss vanishes, this lower bound tends to lambda in the finite case; if lambda=+infinity it is unbounded. If lambda=0 the inequality F_n>=1 already suffices. Crucially, n→∞ is taken for each *fixed* module family before k→∞; there is no assumption of uniformity in b or N. The reverse inequality follows immediately from F_n<=a_n. This proves (1).

## 4. The exact block-graph growth constant and certified numerical bounds

The following standard rooted block-graph decomposition is included to make the numerical assertion self-contained. In a block graph, root its vertex/block incidence tree at the chosen vertex (include all vertices as vertex nodes). A rooted vertex has an unordered multiset of child blocks, and each child block contains a nonempty multiset of rooted vertex descendants. Conversely this alternating multiset tree reconstructs the rooted graph, with each block made complete. Weight a vertex by x, a block by 1. Write R(x)=sum_(n>=1) r_n x^n for rooted block graphs, and E(x)=sum_(n>=0) e_n x^n for finite unordered multisets of rooted block graphs. Then the formal generating functions are

    E(x)=prod_(n>=1) (1-x^n)^(-r_n)
        =exp(sum_(j>=1) R(x^j)/j),
    R(x)=x prod_(n>=1) (1-x^n)^(-e_n)
        =x exp(sum_(j>=1) (E(x^j)-1)/j).                  (5)

The e_n in the product for R are indexed n>=1, so the empty multiset is excluded. Each coefficient of R at degree n depends only on coefficients at smaller degrees. The recurrence for an Euler transform f(x)=prod_(i>=1)(1-x^i)^(-a_i) is

    f_0=1,   n f_n=sum_(j=1)^n f_(n-j) sum_(d|j) d a_d,

from formal logarithmic differentiation. This yields exact r_n,e_n successively.

For a simple global coefficient majorant, order every list of children in the alternating decomposition; choosing a canonical ordering injects unordered objects into ordered ones. The ordered vertex-rooted series P solves

    P = x/(1-P/(1-P)) = x(1-P)/(1-2P),
    P = (1+x-sqrt(1-6x+x^2))/4.

It is analytic at x=1/6 and P(1/6)=1/4. The ordered forest series is 1/(1-P), with value 4/3 at 1/6. By coefficient positivity,

    r_n <= 6^n/4,    e_n <= 4*6^n/3.                      (6)

For 0<x<sqrt(1/6), the following correction series converge absolutely by (6):

    A(x)=sum_(j>=2) R(x^j)/j,
    B(x)=sum_(j>=2) (E(x^j)-1)/j.

At such x the convergence of R(x) is equivalent to the existence of y>=0 satisfying

    y >= H_x(y) := x exp(exp(y+A(x))-1+B(x)).              (7)

Indeed if R(x) is finite, (5) holds by positivity and gives equality with y=R(x). Conversely if a supersolution exists, the nonnegative formal iterates y_0=0, y_(i+1)=H_x(y_i) are bounded at this x by y and increase coefficientwise to the unique formal R (the leading factor x ensures x-adic stabilization). Monotone convergence bounds R(x) by y. Equivalently (7) holds exactly when x<=max_(y>=0) P_x(y), where

    P_x(y) = y exp(1-B(x)-exp(y+A(x))).

This maximum occurs at the unique positive y_* satisfying y_* exp(y_*+A(x))=1: the logarithmic derivative is 1/y-exp(y+A). The maximum decreases strictly as x increases, because A,B have positive coefficients. The exact tests below bracket the unique crossing rho; thus rho is the radius of R. Since a_n<=r_n<=n a_n and section 3 proves the existence of the exponential limit, the Cauchy–Hadamard formula gives gamma=1/rho.

### Exact bracket

In the accompanying [standard-library Python certificate](../sims/block_entropy_agent41.py), all arithmetic in the decision is rational. Compute (5) through n=30. For either coefficient sequence a_n, bounded by C*6^n with C=1/4 or 4/3, truncate the correction at n<=M=30,j<=J=20. The omitted n>M tail is at most

    C(6x^2)^(M+1)/[(1-x)(1-6x^2)],

using sum_(j>=2) x^(nj)/j<=x^(2n)/(1-x^n). The omitted j>J tail is at most

    6C x^(J+1)/[(1-x)(1-6x^(J+1))],

using sum_n a_n x^(nj)<=6C x^j/(1-6x^j). Double-counting the corner is harmless. Round these rational lower/upper endpoints outward to a grid of 10^(-22). For nonnegative rational z<32, bound exp(z) between its degree-30 Taylor sum and that sum plus its first omitted term divided by 1-z/32; successive tail ratios are at most z/32.

At x0=0.2386856, rational endpoints l=0.5541956786, u=0.5541956789 strictly bracket y_*. The midpoint y=(l+u)/2 satisfies x0 exp(exp(y+A_upper)-1+B_upper)<=y, with exponentials bounded above as stated, hence a supersolution exists.

At x1=0.2386857, l=0.5541956661, u=0.5541956664 strictly bracket y_*. Since y_*<=u and exp(y_*+A)>=exp(l+A_lower), we have

    max P_x1 <= u / exp(exp(l+A_lower)-1+B_lower).

The exact lower exponential bounds certify that this upper bound is strictly less than x1. Hence no supersolution exists at x1. The certificate therefore establishes x0<=rho<=x1, and the rational gamma bounds in section 1. Decimal numbers are for display only. No floating-point root solver or experimental extrapolation is needed for either inequality.

For orientation, rooted counts r_1,...,r_15 are 1,1,3,8,25,77,258,871,3049,10834,39207,143609,532193,1990163,7503471. This is the classical rooted Husimi/block-graph enumeration (see Pierre Leroux, *Enumerative problems inspired by Mayer's theory of cluster integrals*, arXiv:math/0401001, and OEIS A035052/A035053 for related forest/unrooted counts); the contribution here is the deck-entropy transfer, not a claim of novelty for the multiset decomposition or the numerical enumeration constant itself. The bounded keyword search for asymptotic bearing-deck fibers found no directly overlapping theorem, but is not exhaustive.

## 5. Scope and follow-up

- Equations (1)–(4) are analytic proofs for arbitrary finite geodetic classes with the stated closure; no independence or local CLT is required.
- The all-order construction specifically uses unbounded complete blocks in the module amplification step. It does not imply equality for classes with bounded clique number or degree, which may have different fiber entropy. Trees alone show why a closure condition cannot be dropped without replacement.
- The block-graph numerical assertion has an exact rational replay. General graph-theoretic and analytic arguments are not end-to-end Lean formalized.
- No new original conjecture count. An independent reviewer should reconstruct the distinct-child module encoding, the padding/degree recognition and the histogram argument, and check the radius criterion and certificate. Determining the growth of all geodetic graphs is a new separate research direction.

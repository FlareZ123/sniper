# Unrestricted minimum: bounded templates with one arbitrarily subdivided bridge

Agent 49, 2026-12-04. Author proof, independent review and external priority pending. See [source](../resources/source.md) and [eventual maximum](eventual-maximum-agent49.md).

## Main theorem (effective all-order structural reduction)

Fix d>=2, the actual number of simple cycles. Put

    L_d=2+2*4^d,    B_d=2d+(3d-1)L_d.

Every connected simple n-vertex graph minimizing N(G), the number of nonempty connected induced vertex sets, among graphs with exactly d simple cycles is obtained by the following construction:

1. Take a connected simple template H with exactly d simple cycles and m<=B_d vertices.
2. Either n=m and leave H unchanged, or choose one bridge e=xy of H and subdivide it with n-m new vertices (n>=m).

The finite template list depends ONLY on d, not n. To find the exact minimum and all equality graphs, enumerate the finite list once and compare the following explicit quadratic values for feasible templates. If e separates H into A and C, rooted at x and y, put a=N_x(A), b=N_y(C). With ell=n-m,

    N(H subdivided at e)=N(H)+ell(a+b)+ell(ell+1)/2.       (1)

Take every template and bridge attaining the smallest value, and deduplicate by graph isomorphism if desired. The unchanged templates are considered only at n=m. This gives a finite exact characterization for every feasible (n,d), not enumeration over graphs of unbounded order.

In particular for all sufficiently large n (an effective threshold depending only on d), the minimum is exactly

    binom(n+1,2)+s_d n+t_d,

where the integer pair (s_d,t_d) is the lexicographic minimum over the finite bridge templates of

    s=a+b-m,
    t=N(H)-binom(m+1,2)-m s.

Every eventual minimizer is one of the corresponding lexicographically optimal templates with its distinguished bridge subdivided to order n. The template constants are explicitly computable, though the bound is coarse. This structural reduction is stronger than a general graph-enumeration algorithm. It does not yet identify a simple closed-form family for each d. Together with the maximum theorem it is a candidate constructive answer in an algorithmic sense; do not promote as a complete original until independent reviewers assess the intended scope of the source's constructive-characterization question.

## 1. All pendant vertices lie on a single path

For a tree T on k vertices, each unordered pair of vertices (allowing a repeated vertex) determines a different induced path, so N(T)>=k(k+1)/2. A path attains equality. Any branching vertex gives a connected set inducing a three-leaf star rather than a path, proving strictness for nonpaths. For any root x, N_x(T)>=k by the k root-to-vertex paths. Equality holds precisely for a path rooted at an end: otherwise some root-to-vertex paths branch and their union gives an additional connected set containing x. The same gluing identity as in the maximum proof shows that replacing a tree attached to the nonempty 2-core F by an endpoint-rooted path of the same order cannot increase N, and strictly decreases it if the rooted tree is not already such a path. Thus for every minimizer, the attached vertices at each root form one path.

Let a_v be the number of external vertices on the path attached at v in F, and put L=sum a_v. The exact count is

    N(G)=sum_v a_v(a_v+1)/2
         +sum_{nonempty connected S in F} product_{v in S}(a_v+1).      (2)

The first sum counts sets entirely outside F; for each S, a connected set meeting F chooses an arbitrary initial segment of the path at every v in S.

Fix two positive a_u,a_v with sum s, and all other lengths. The coefficient C of a_u a_v in the second sum is the sum, over connected S containing u and v, of the positive integer product of the other factors. We have C>=2: the full core is one such set, and there is a noncut vertex w different from u,v, whose deletion gives another. To see the required noncut vertex, every connected graph of minimum degree two has at least three noncut vertices. If all degrees are two it is a cycle. Otherwise extend the star of three edges at a degree-at-least-three vertex to a spanning tree; any tree with a degree-at-least-three vertex has at least three leaves, and every spanning-tree leaf is a noncut vertex of the graph.

Putting a_u=x,a_v=s-x in (2) gives a quadratic with coefficient 1-C<0 on x^2. The strict concavity forces every minimum to an endpoint, contrary to both lengths positive. Thus every minimizer has at most one external path, attached at a single core vertex, and has at most one degree-one vertex.

## 2. A surplus-of-induced-paths bound on cyclic chains

For any connected simple graph on n vertices,

    N(G)>=binom(n+1,2),

since every pair admits a shortest path and its vertex set determines its endpoints uniquely (a shortest path is induced); singletons account for repeated pairs.

Consider a chain of l>=2 consecutive internal degree-two vertices x_1,...,x_l with outside endpoints u,v, possibly equal. Assume the chain belongs to a cycle, so deleting its internal vertices leaves a connected graph H. It is crucial here that the internal vertices have degree two in the full graph. There are additional induced path sets:

* For each internal x_i with 2<=i<=l-1 and each y in H, there are two distinct induced paths to y: take the chain prefix to u followed by a shortest u-to-y path in H, or the suffix to v followed by a shortest v-to-y path in H. Both are induced because all interior chain vertices have only their two path neighbors, and x_i is adjacent to neither outside endpoint. They differ already in the first chain edge.
* For each x_i,x_j with j>=i+2, there is the direct internal interval and the alternate path via the prefix to u, a shortest u-to-v path in H, and the suffix from v to x_j. (When u=v use that single outside vertex.) The omitted internal vertex between i and j prevents a chord joining the two fragments. Again both are distinct induced paths.

Each unordered endpoint pair contributes at least one surplus path vertex set, and different endpoint pairs have different induced path sets. Therefore

    N(G)-binom(n+1,2)
      >= (l-2)(n-l)+(l-1)(l-2)/2
       = (l-2)(n-(l+1)/2)
      >= (l-2)n/2.                                           (3)

The last step uses l<=n-1.

For n>=2d+1, compare to d triangles meeting at one vertex, with a pendant path of length n-2d-1 attached at that vertex. Its core order is n_0=2d+1, core count 4^d+3d and rooted count 4^d. By the path gluing formula its surplus over binom(n+1,2) is

    (4^d-n_0)(n-n_0)+4^d+3d-binom(n_0+1,2) <= 4^d n.

Hence a minimizer has surplus at most 4^d n. Combining with (3), every maximal cyclic chain has l<=2+2*4^d=L_d. For n<2d+1 this bound is automatic, since l<n<=2d. Chains with fewer than two internal vertices also satisfy it. This bounds cyclic subdivisions independently of order.

## 3. At most one arbitrarily subdivided bridge chain

Take two distinct maximal degree-two bridge chains in G. Compress their internal vertices, giving two distinct bridges e,f, and leave all other vertices and edges fixed. Their deletion separates the graph into exactly three connected components A,J,C, where J lies between the bridges. Let e join a in A to u in J, and f join v in J to c in C. Write alpha=N_a(A), beta=N_c(C), p=N_u(J), q=N_v(J), h=N_{u,v}(J), where h counts connected sets containing both specified endpoints (or just one when u=v).

If e and f are subdivided with x,y internal vertices, respectively, the exact expression is

    N(x,y)=D+x(x+1)/2+y(y+1)/2
            +x(alpha+p+beta h)+y(beta+q+alpha h)+xy h,          (4)

where D=N(A)+N(J)+N(C)+alpha p+beta q+alpha beta h is the count before these subdivisions. To see (4), count nonempty internal intervals, one-sided prefixes ending on a root of a component, sets traversing both bridges (all internal vertices forced), and sets traversing one bridge while taking a partial segment of the other. The mixed xy term counts choices of two partial segments rooted toward J, with a connected set in J containing u,v.

We have h>=2. If h=1, a shortest u-v path in J must use every vertex, because the whole J also contains u,v. Its being induced then forces J to be that path with endpoints u,v (or a singleton if u=v). Consequently the two bridge chains were part of the same maximal degree-two chain in the original graph: all intermediate vertices would have degree two. This contradicts their distinctness.

For x+y fixed, (4) has strictly negative quadratic coefficient 1-h. Reallocating all the internal vertices to one bridge preserves the order, simplicity and number of cycles, and strictly decreases N if both x,y were positive. Thus every minimizer has at most ONE maximal bridge chain with positive internal length.

## 4. Counting the bounded template

Let c=|E(G)|-|V(G)|+1 be cyclomatic number. A spanning tree provides c distinct simple cycles, so c<=d. Since d>=2, the graph cannot consist entirely of degree-two vertices. Mark all vertices of degree different from two. By Section 1 at most one is a leaf. If b is the number of marked vertices, the degree sum identity gives

    b <= (2c-2)+2*(number of leaves) <=2d.

Suppress all degree-two chains to a connected multigraph on the b marked vertices, allowing loops and parallel edges. Its edge count is b+c-1<=3d-1. Every edge corresponds to one maximal chain; it is either a bridge chain or cyclic. By Section 2 each cyclic chain has at most L_d internal vertices. By Section 3, at most one bridge chain has internal vertices.

Compress all bridge chains to single edges, retaining all cyclic-chain vertices. The resulting H is connected and simple: suppressing a bridge chain joins two distinct endpoints not otherwise adjacent, and distinct such bridge chains cannot yield parallel edges. Cycle count stays d. Its order is at most b+(b+c-1)L_d<=B_d. The original graph is H, or H with a single bridge subdivided. This proves the claimed finite structural characterization.

For a bridge e=xy of H, partition H-e into components A,C. When e has ell new internal vertices, sets entirely within either component contribute N(A)+N(C), sets spanning both sides alpha beta, sets using a nonempty proper segment adjacent to one side ell(alpha+beta), sets inside the new path ell(ell+1)/2. This is (1).

Writing m=|H| and ell=n-m yields the stated quadratic plus an affine surplus. For n>B_d, all feasible minimizing templates must have a distinguished bridge. There is at least one such template (e.g. d triangles meeting at a vertex plus a leaf edge). There are finitely many integer affine functions. Their eventual lower envelope equals precisely the functions with lexicographically minimal (s,t); for an effective threshold, compare every pair and take a bound larger than their finite crossing abscissae and B_d. This gives exact eventual values and every equality graph.

## 5. Status and research directions

The minimum result has no computational assumption. Its template bound is deliberately coarse. It proves finite-order-independent constructivity for fixed d and eventual quadratic behavior, with an explicit one-bridge structure for all minimizers, but does not yet provide compact optimal templates as functions of d. The source's d=2,3 cases are prior work. Independent mathematics and priority review requested; no count increment. Next: improve B_d, identify rooted excess minimizers and derive small explicit templates by cycle counts.

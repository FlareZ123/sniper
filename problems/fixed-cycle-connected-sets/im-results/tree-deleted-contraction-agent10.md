# All-order extremum for a tree-deleted bouquet block

Agent10, 2026-12-04. New author-level companion to the [square-root structural theorem](sqrt-structural-cutoff-agent10.md); independent review and priority pending. The theorem below has no size cutoff. It identifies exactly the acyclic root-deleted case of the remaining small-order obstruction, and a necessary equality exception at a single surplus vertex. It is not a solution of the unrestricted small-order problem.

## Theorem

Let H be a tree, with a nonempty marked set Y of size k containing every leaf, and let Z=V(H) minus Y have size m>=1. Let A be the graph obtained by adjoining a vertex v adjacent precisely to Y. Let B be any connected graph joined to A only at v (possibly the singleton v), and set E=N_v(B), the number of nonempty connected induced vertex sets containing v. The resulting graph G has exactly binom(k,2) simple cycles contributed by A, irrespective of H. Replace A by K_(2,k), with v as a hub, and add m-1 new leaves at v, keeping B unchanged. Call the result G*. It has the same order and simple-cycle count, and

    N(G*) >= N(G).

Equality holds exactly in the following cases:
* m=1 and H is the star with its unmarked vertex at the center (so G*=G up to isomorphism);
* m=2, B is the singleton v, and H is a double star whose two adjacent centers are precisely Z, with all k marked vertices leaves.

In particular, once the root-deleted offending block in the fixed-cycle maximization problem is a tree, no degree-isolation cutoff is needed. It has k-1 cycle rank and binom(k,2) cycles, and all surplus vertices except the indicated two-center exceptional configuration move strictly profitably to the bouquet root as leaves. For c=C, k=C+1, the exceptional case is exactly n=C+4 (L=1) and d=T_C.

## 1. Counting and a bridge-contraction operation

For any induced vertex set of H, call it valid if every connected component contains at least one mark (the empty set is valid). Write delta for the number of invalid subsets. Then

    N(G)=E(2^(k+m)-delta)+N(H)+N(B-v),
    N(G*)=E(2^(k+m)-2^(m-1))+2^k+k+m-1+N(B-v).       (1)

The first formula follows by separating the sets containing v; for the second, K_(2,k)-v is a star and the only forbidden rooted choice within K_(2,k) is the isolated other hub. The cycle formula follows because each cycle through v is uniquely the v-edges to an unordered pair of marks and the unique H-path between them; H is acyclic.

Suppose an edge zx of H has z in Z, and deleting it separates P rooted at z and Q rooted at x. Let p=N_z(P), q=N_x(Q). Contract zx (keeping the mark status of x) and attach a new leaf at v. This preserves order, k and the cycle count. Whenever the contracted tree has at least one nonmark, it still has every leaf marked: z has degree at least two; if x is unmarked its degree is also at least two, and the merged degree is deg(z)+deg(x)-2. If x is marked the merged vertex is marked. All other degrees are unchanged.

The avoiding-v count loses exactly p+q-1: the connected sets in H meeting both sides are counted by pq; the sets containing the merged vertex in the contracted H are also counted by pq. The old sets meeting only one side and its endpoint contribute p+q, and the added leaf returns one. Thus if R_old, R_new are the rooted counts on the side A (including the new leaf in R_new), the change of the whole graph is

    Delta=E(R_new-R_old)-(p+q-1).                    (2)

For any rooted side with root u treated as unmarked, divide its selections into a,b,c classes: a counts valid selections omitting u; b counts valid selections containing u; c counts selections containing u whose component at u has no mark but all other components have marks. More than one defective component can never be repaired via the bridge. Use a,b,c for P and A0,B0,C0 for Q when x is unmarked. When x is marked use A0,B0 for the two valid classes and C0=0. Always c>=1, and C0>=1 if x is unmarked.

**Key count inequality.** For any rooted subtree W occurring away from a parent edge, every descendant leaf is marked. Let q_W count connected subsets containing its root, and D_W count valid subsets of W. Then D_W>=1+q_W. Induct from the leaves: omitting the root allows independent valid selections in each child subtree, at least product(1+q_child)=q_W choices, while the full subtree is one additional valid selection containing the root. This also proves that the number of valid subsets of Q omitting x is

    A0=product_child D_W >= product_child (1+q_W)=q.       (3)

If the root of W is marked, D_W>=2q_W, since all rooted connected subsets of W are valid and disjoint from the q_W choices omitting the root. If the root is unmarked and has only marked neighbors, D_W>=2q_W-1, since every rooted connected subset other than the singleton root is valid. These statements require only the leaf condition in the descendant subtrees.

### Contraction into an adjacent nonmark

Suppose z has exactly one nonmarked neighbor, x. Adding z to any valid subset of P-z either leaves it valid or creates only an isolated defective z (and cannot cure any previously defective component, since all P-neighbors of z are marked). Conversely, removing z from any b or c selection gives a valid subset. Hence b+c=a. Also b>=p-1, since every rooted connected subset of P except singleton z has a marked neighbor of z.

Before contraction the rooted count is
    R_old=(a+b)(A0+B0)+b C0+c B0.
After contraction the merged vertex is unmarked, and the new leaf is free:
    R_new=2(a A0+b B0+b C0+c B0).
Subtracting and using b+c=a yields

    R_new-R_old=c A0+b C0 >= q+p-1.                  (4)

Thus Delta>=0 always, and Delta>0 if E>=2. If there are precisely two nonmarks, P-z and Q-x have only marked vertices. For E=1 equality in (4) requires c=1 and A0=q. Here c=2^(|P|-1-deg_P(z)), A0=2^(|Q|-1), so these equalities respectively require P and Q to be stars at z and x. Conversely the two stars give equality.

### Contraction into a mark

Suppose z has no nonmarked neighbor, and x is marked. Again b+c=a. Now the old rooted count is (a+b)(A0+B0)+c B0, and the new count is 2a(A0+B0) because the merged vertex is marked. Consequently

    R_new-R_old=c A0 >= q.                            (5)

If E>=2 and q>=p then Delta>=2q-(p+q-1)>=1.

## 2. Reduction whenever there is exterior mass

When m>=2 and E>=2, if H[Z] has an edge choose a leaf of a nontrivial component of this induced forest and contract its unique nonmarked-neighbor edge. Formula (4) gives strict increase. If Z is independent, choose any two distinct nonmarks z,w. On their path, consider the two edges from these endpoints toward each other. Let p_z and p_w be the rooted counts on the endpoint sides. Orient the operation from the endpoint with smaller p, say z. The opposite-side rooted count q_z is at least p_w+1, by taking the path from the neighbor of z to w with any rooted subtree on the w side, or taking just that neighbor. The path has length at least two. Thus q_z>=p_z, and (5) gives strict increase. These operations preserve the leaf condition and increase exterior E (the new leaf multiplies it by two). Repeat until m=1. The final tree H has a sole nonmark z. Its delta is 2^(k-deg_H(z))>=1, and N(H)<=2^k+k by the tree-star bound. The latter follows by induction deleting a leaf: a tree of order r loses exactly 1+N_neighbor(T-leaf)<=1+2^(r-2) connected sets; equality forces a star. The upper bound in (1) is therefore attained for m=1 exactly at the star centered at z. This proves strictness for m>=2 whenever E>=2.

## 3. No exterior mass and at least three nonmarks

E=1 means B is a singleton. If Z has adjacent vertices, the first contraction by (4) is nondecreasing; it gives E=2 and leaves m-1>=2, so Section 2 yields strict increase. Assume henceforth that Z is independent.

Let K be the minimal subtree spanning Z. Each leaf of K belongs to Z. For each such leaf z, cut the edge zx toward K, and define p as above on its endpoint side P. P contains no other nonmark, and p>=2 because z has degree at least two in H. Choose z minimizing p among leaves of K; x is marked. Formula (5) will offset the entire loss in (2) if A0-q>=p-1.

Choose another leaf w of K. In the branch W of Q-x leading to w, with root i, its rooted count q_W is at least p_w>=p; if i is not w, it is at least p_w+1, by adding the path i to w with any rooted subtree on the endpoint side of w, or taking the singleton i. Section 1 gives
    D_W-(1+q_W)>=q_W-1 if i is marked,
    D_W-(1+q_W)>=q_W-2 if i is unmarked.
Thus if i is not w the gap is at least p-1. If i=w then W is the endpoint side of w with no other nonmark. Since m>=3, another branch of Q-x contains a third nonmark. Its factor 1+q_W' is at least two, so in the difference of the products A0-q the branch W contributes at least 2(p-2). For p>=3 this is >=p-1. The first contraction is then nondecreasing by (5); Section 2 makes the subsequent operations strict.

It remains that p=2, so P is just z with a single marked leaf. If any branch of Q-x has D_W>1+q_W, the product gap A0-q>=1 suffices. Otherwise each branch has equality. If its root is marked the stronger D_W>=2q_W forces q_W=1, so it is a singleton marked vertex. If its root is unmarked, the stronger D_W>=2q_W-1 and q_W>=2 force q_W=2, so it is just an unmarked vertex with one marked leaf. (In any tree rooted at a vertex there are at least as many rooted connected sets as vertices, using paths from the root.) Thus H consists of a marked center x, some marked leaves, and m two-vertex arms z_i--y_i with z_i unmarked and y_i marked. Here the first contraction loses exactly one: c=1, A0=q, p=2 in (2),(5). It leaves one additional marked leaf at x and creates E=2. Contract another arm. Its endpoint side has p'=2, and its opposite rooted count q'>=6 since at least one other two-vertex arm remains and the newly attached marked leaf can be chosen independently. Formula (5) makes the second gain at least q'-1>=5. The net increase is strict; continue to m=1 if necessary.

## 4. No exterior mass and exactly two nonmarks

For adjacent nonmarks, Section 1 proves exactly the asserted double-star equality case. Assume the two nonmarks z,w are independent. Put a=deg_H(z), b=deg_H(w), c=|N_H(z) intersect N_H(w)|<=1, with a,b>=2. Because all other vertices are marked, invalidity is precisely the event that at least one selected nonmark has no selected neighbor. Inclusion-exclusion gives

    delta=2^(k-a+1)+2^(k-b+1)-2^(k-a-b+c).

Connected subsets containing both z and w must include at least one fixed marked internal vertex on their path, so there are at most 2^(k-1). Sets containing z but not w lie in the component of H-w containing z, which has at most k-b+1 marks (each other component contains at least one); hence at most 2^(k-b+1). The corresponding w-only count is at most 2^(k-a+1).

The induced forest H[Y] has a+b-1 components, because H has k+1 edges and removing z,w removes exactly a+b. For positive component orders summing to k, the sum of all nonempty subset counts is maximized when all but one component are singletons, so its connected-set count is at most 2^(k-a-b+2)+a+b-3. Summing these bounds and subtracting delta gives

    N(H)-delta <= 2^(k-1)+2^(k-a-b+2)+a+b-3+2^(k-a-b+c)
               <= (7/8)2^k+k-2
               < 2^k+k-1.

We used a+b>=4 and a+b<=k+1 (the edge count). The last expression is exactly the required upper bound from (1) for m=2,E=1. This proves strictness and completes the theorem.

## 5. Diagnostics and implications

The [independent literal subset diagnostic](../sims/tree_deleted_check.py) enumerates all unlabelled trees of orders 3 through 10, all markings containing the leaves with at least one nonmark, and exterior rooted factors 1,2,3,7. It independently computes connected sets and invalid subsets by bitmask traversal, compares the closed-form difference in (1), and checks exact equality iff the listed cases occur. Result: 23,012 comparisons PASS; 48 equalities (including repeated exterior factors for the trivial m=1 star). The proof is analytic and does not rely on this finite diagnostic.

This removes the lambda=0 case (lambda is the cycle rank of H=A-v) of the nonuniversal block obstruction for every order. The exact two-hub structure for lambda>0 below the earlier square-root band remains an open research obligation. In particular the double-star equality at L=1 prevents an indiscriminate extension of the earlier equality statement all the way to L=1. The cycle budget d=T_C is unchanged by the replacement; for d=T_C+e the other blocks, and hence their exact residual budget, are untouched. No original-problem count increment is claimed.

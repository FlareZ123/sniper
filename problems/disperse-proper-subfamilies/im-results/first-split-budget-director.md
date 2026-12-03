# Sharp logarithmic homogeneity in binary first-split count trees

Director, 2026-12-03. Analytical strengthening of [Agent44's two original candidates](first-split-threshold-agent44.md) (author blob 0acaa162c2f42cba65432223b9bbe42f55abacd1), Gishboliner–Honest, [Disperse Hypergraphs, §4, Problems 4.1 and 4.2](https://arxiv.org/html/2503.21052v2). Independent review and scoped external priority remain pending. No additional original-problem count. All the upper bounds below give actual cograph-link hypergraphs; the matching lower bounds are **within the binary first-split count-tree class**, not the unrestricted class of hypergraphs with cograph links.

## Theorems

Let k>=3. An ordered full binary tree has n leaves, and each internal node v has a bit function f_v on {1,...,k-1}. For a k-set S of leaves let v be its lowest common ancestor, and colour S by f_v(p), where p is the number of its leaves in v's left child. Write h_0=alpha and h_1=omega for the largest homogeneous sets, counting sets of size <k as vacuously homogeneous.

1. Every such hypergraph has cograph (k-2)-links. In the entire tree class h_0+h_1>=ceil(log_2 n)+2. For k>=4, there are examples for every n with max(h_0,h_1)<=2(k-2)+ceil(ceil(log_2 n)/2). Thus the sharp leading coefficient is 1/2 for all k>=3.
2. In uniformity 3 the exact maximum leaf count subject to h_0<=a,h_1<=b, for positive integer a,b, is binom(a+b-2,a-1). In particular the minimum max(h_0,h_1) on n leaves is the least integer H with binom(2H-2,H-1)>=n, namely (log_2 n)/2+(log_2 log_2 n)/4+O(1).
3. Fix a single permitted intermediate local count e in {2,...,k-1}. Put d_0=k-e, d_1=e-1, d=min(d_0,d_1), D=max(d_0,d_1), and c_e=d_0 d_1/(k-1). Among tree hypergraphs in which all (k+1)-vertex edge counts belong to {0,1,e,k,k+1}, the sharp leading constant of minimum max(h_0,h_1) is c_e: it is c_e log_2 n+O_k(1) if d<D, and c_e log_2 n+O_k(log log n) if d=D. This is a new factor improvement over the single fixed threshold on a balanced tree; e.g., e=2 gives (k-2)/(k-1) instead of k-2.
4. For d<D there is a separate one-sided bounded construction with n=(k-1)2^t, one homogeneous number exactly k-1+dt and the other exactly 2D for t>=1 (either colour is determined by e). All other intermediate counts are still forbidden and every link is a cograph. Restrictions give arbitrary n and the same asymptotic bounds.

## 1. Link lemma and exact dynamic rule

Fix a nonempty anchor set A of k-2 leaves. At a tree split where A meets both children, any pair of remaining leaves gives a k-set with that split, and its bit depends solely on whether the two remaining leaves lie in the left child, right child, or one in each. Thus the link is a disjoint union or complete join of two graphs which individually are cliques or independent sets. Empty parts are harmless.

If A lies wholly in one child, the link restricted to that child is a cograph by induction; the other child forms a clique or independent set (both remaining leaves there), and all edges between the two children have a single bit (one remaining leaf there). Both assertions follow directly from the first split rule. A is nonempty even for k=3. Cographs are closed under disjoint unions and complete joins, proving the claim at every node. This extends the fixed-threshold proof to arbitrary node rules, arbitrary tree shapes, and arbitrary induced restrictions (prune absent leaves and suppress unary nodes).

For a node with child leaf counts n_L,n_R and homogeneous capacities H_{L,c},H_{R,c}, a candidate homogeneous set using a left and b right leaves, both positive and a+b>=k, is valid iff the child subsets are c-homogeneous and f_v is identically c on
[max(1,k-b), min(k-1,a)].
This interval is nonempty. Every smaller subset of an extremal homogeneous child is homogeneous. Therefore the exact recurrence is the maximum of H_{L,c}, H_{R,c}, min(n_L+n_R,k-1), and the following quantity for every constant-c run [l,r] of f_v:
min(H_{L,c}, r) if r<k-1, otherwise H_{L,c},
PLUS min(H_{R,c}, k-l) if l>1, otherwise H_{R,c}.
The two capped counts are achievable; when their sum is <k they are vacuously homogeneous. This recurrence includes constant rules, small trees and arbitrary unequal children.

## 2. Universal tree lower bound and cograph-link sharp construction

Choose a deepest root-to-leaf path of length m>=ceil(log_2 n). At each of the m branching nodes choose one leaf from the sibling of the continuing child. Label this chosen leaf by f_v(1) if the path continues right, and f_v(k-1) if it continues left. For each c, take all sibling leaves labelled c together with the terminal leaf. Every k-subset of this collection has as its first split the earliest path node from which one of its sibling leaves was selected. At that split precisely one chosen leaf is off the path and all other chosen leaves are in the continuing child. Its colour is c. Hence the two homogeneous capacities sum to at least m+2. No assumption on local admissible counts is needed.

For k>=4, on a complete binary tree of depth m alternate by level the outer colour c on p=1,k-1 and the other colour on p=2,...,k-2. At an outer-c level the recurrence increases h_c by at most 1, apart from the floor k-1 for small sets; the other capacity is at most max(previous capacity,2(k-2),k-1). Indeed a crossing homogeneous outer set must have at most one leaf in one child; a crossing inner set has at most k-2 in each child. Starting from one leaf, h_c<=2(k-2)+number of its outer levels. Both colours satisfy the displayed upper bound. Take m=ceil(log_2 n) and restrict. Thus the coefficient 1/2 cannot be improved in the count-tree class for k>=4.

## 3. Exact ternary Pascal extremum

For k=3 write N(a,b)=binom(a+b-2,a-1), a,b>=1. If either capacity bound is 1, the tree has at most one leaf, since a pair is vacuously homogeneous in both colours.

Induct on tree size. For f=(0,1), a 0-homogeneous subset in the right child extends by one leaf from the left, while a 1-homogeneous subset in the left extends by one from the right. Consequently the left and right children have capacities bounded respectively by (a,b-1) and (a-1,b). By induction n<=N(a,b-1)+N(a-1,b)=N(a,b). The reversed threshold interchanges the children. For f=(0,0), h_0 is the sum of child h_0 capacities, and h_1 bounds both child h_1 capacities. For fixed b>=2, N(x,b) is superadditive on positive integers x: it starts at N(1,b)=1, and its increments N(x+1,b)-N(x,b)=binom(x+b-2,b-2) are nondecreasing and at least 1. Comparing the y increments from x to x+y with the y-1 increments from 1 to y plus 1 gives N(x+y,b)>=N(x,b)+N(y,b). Thus the same upper bound holds. The f=(1,1) case is symmetric.

For attainment define T(a,b) as a single leaf if a=1 or b=1; otherwise take the left T(a,b-1) and right T(a-1,b) with rule f=(0,1). The recurrence of §1 yields h_0<=max(a,a-1+1,2)=a and h_1<=b, and Pascal's identity gives exactly N(a,b) leaves. Restrictions prove the exact extremum for arbitrary n. Stirling's formula and the ratio of successive central binomials yield the asserted asymptotic, including the log log correction. In particular P4.2 has a factor-two sharper leading upper bound at k=3 than the complete balanced threshold tree.

## 4. The only possible local rules with one permitted intermediate count

Let Q be a (k+1)-set, with p leaves in the first-split left child and q=k+1-p in the right. If p,q>=2, all k-faces have that first split, and the number of edges is
p f_v(p-1)+q f_v(p).
For p=1 or q=1, precisely one deletion can remove the first split; the other k deletions all have the same bit. Their local count is in {0,1,k,k+1} regardless of the descendants.

Therefore the only permitted 0-to-1 transition is at p=k+1-e=d_0+1, and the only permitted 1-to-0 transition at p=e=d_1+1. Here a transition at p means the bit changes between p-1 and p. If a node has insufficient leaves for some crossing occupations, the feasible p for k-sets is an integer interval. Any transition between two feasible adjacent p values is witnessed by a (k+1)-set at this split: take p left and k+1-p right leaves. Extend the bit rule constantly outside the feasible interval (or use a constant if it is empty). This alters no hyperedge, and makes every transition satisfy the stated restrictions. Hence the classification applies to **all** binary count trees satisfying the local-count prohibition, not just ones with large children.

The possibilities are constant rules, the increasing threshold f=0 on p<=d_0 and 1 on p>d_0, its left/right reversal, and, only if d<D, the double threshold. In the double threshold the outer colour o is the colour with smaller cap d (o=1 if e-1<k-e, o=0 otherwise), on p<=d or p>=k-d; the other colour occupies d+1,...,k-d-1. The two transitions of that rule both give exactly e edges. For the increasing threshold, colour 0 extends right-child sets by at most d_0 arbitrary left leaves, and colour 1 extends left-child sets by at most d_1 right leaves. The reversal exchanges left/right. For a double threshold, outer homogeneous sets in either child extend by d arbitrary sibling leaves if available. A constant-c rule extends c-homogeneous sets in either child by d_c sibling leaves. In all cases a smaller number of sibling leaves works as well; since d_c<k, the chosen sibling subset has no internal k-set.

## 5. Matching weighted potential bound

For an admissible tree let P(T)=2^(h_0(T)/d_0+h_1(T)/d_1). We prove n(T)<=C P(T) with C=2D/(1-2^(-1/D)). This includes D=1. For each child S, §4 provides some colour c so that h_c(T)>=h_c(S)+min(n(other child),d_c). The other homogeneous capacity is nondecreasing under inclusion.

If both children have at least D leaves, then P(S)<=P(T)/2 for each child, and the induction bound sums to C P(T). If only one child has at least D leaves, the large child's potential is at most q P(T), q=2^(-1/D)<1, by the addition of at least one sibling leaf. The small child contributes at most D-1 leaves. Thus n(T)<=C q P(T)+D-1<=C P(T), since P(T)>=1. If both children have fewer than D leaves, n(T)<=2(D-1)<=C P(T); the single-leaf base is immediate. Therefore, for H=max(h_0,h_1),
log_2 n <= log_2 C + h_0/d_0+h_1/d_1 <= log_2 C+H/c_e,
giving the claimed lower bound H>=c_e log_2 n-O_k(1).

## 6. Double threshold, hybrid budget trees and sharpness

Assume d<D. At a double-threshold split an outer homogeneous crossing set of total size >=k must use at most d leaves from at least one child (its feasible interval cannot cross the nonempty inner run). An inner homogeneous crossing set must have at most D=k-d-1 leaves from each child. These conditions are also sufficient, by §1. Start with a block of k-1 leaves and make a complete balanced binary hierarchy of t double-threshold levels on such blocks. Each block has homogeneous capacities k-1. The recurrence gives h_o=k-1+dt and h_(1-o)=2D for all t>=1: the former adds exactly d every level, and the latter first reaches 2D and then stays there. This proves the bounded-one-colour statement. It is an actual stronger obstruction than simply an O(log n) bound in both colours.

For sharp symmetric bounds use integer budgets t,u>=0 and baseline B=2(k-1). Build T(t,u) with h_o<=B+dt and h_(1-o)<=B+Du. On t=0 use the k-1-leaf block; on u=0 use the preceding double-threshold hierarchy of depth t. For t,u>=1 join T(t-1,u) and T(t,u-1) at a single-threshold node, orienting it so the former is the child extended in the outer colour and the latter in the inner colour. By the exact threshold recurrence, the outer capacity is at most max(B+d(t-1)+d,B+dt,k-1)=B+dt; the inner bound is symmetric. All rules are admissible, so no forbidden local count arises. Let F(t,u) be the leaf count divided by k-1; it has boundary F(t,0)=2^t, F(0,u)=1 and interior F(t,u)=F(t-1,u)+F(t,u-1).

For t>=u>=1, consider paths in this recursion reaching u=0 before t=0. For i=0,...,t-1 t-decrements before the final u-decrement there are binom(i+u-1,i) such paths, each contributing 2^(t-i). Hence
F(t,u)>=2^(t+u) sum_{i=0}^{t-1} binom(i+u-1,i) 2^(-i-u)>=2^(t+u-1).
The sum is the probability that in fair independent coin flips the u-th success occurs with at most t-1 failures preceding it. When t>=u the event contains the event that the u-th success precedes the u-th failure, of probability 1/2 by symmetry. For u=0 the bound is immediate.

Choose t=floor((H-B)/d), u=floor((H-B)/D) so t>=u. The tree has both capacities <=H and at least (k-1)2^(t+u-1) leaves, with t+u >= (H-B)/c_e-2. Taking H=ceil(B+c_e(log_2 n+3)) suffices, then restrict to n leaves. This meets §5 to additive O_k(1).

If d=D (the central count, k odd), there is no nonconstant double threshold. Use both zero-budget boundaries equal to the block and the same single-threshold Pascal recursion. Then F(t,u)=binom(t+u,t); t=u gives size (k-1)binom(2t,t) and both capacities <=B+dt. Stirling gives the stated upper bound c_e log_2 n+O_k(log log n). The weighted potential supplies the matching leading lower constant. For k=3 the exact §3 theorem gives the stronger second-order statement.

## 7. Scope, reproduction and research implications

The source asks for polynomial-sized homogeneous sets, so these sharpen the original negative candidates in both directions. For any proper forbidden intermediate subset choose a missing e; the hybrid construction still forbids every other intermediate count. For all-cograph-link constructions the alternating and ternary Pascal examples are independent of any chosen e. None of the lower bounds here asserts a universal lower bound for arbitrary cograph-link hypergraphs. In particular, Amir–Shapira–Tyomkyn [arXiv:1805.07781v1, Thm. 1.1](https://arxiv.org/pdf/1805.07781) gives logarithmic **almost** homogeneous sets (fixed eta), not exact homogeneous sets; its abstract shorthand must not be used to claim an unrestricted exact logarithmic lower bound. The general cograph-link extremal growth, and classification beyond count trees, are appropriate next mathematical questions.

[Exact diagnostic](../sims/first_split_budget_director.py) (Python 3, seed 20261203): locally PASS 3,941 exhaustive ordered ternary-colour trees through five leaves, 400 seeded higher-uniformity trees with brute homogeneous subsets and induced-P4 checks, 36,868 rule/count classifications, 9,295 budget states, 360 alternating-depth checks. These are supplementary exact finite checks; §§1–6 are unbounded analytic arguments. Primary source §4 read directly, and a scoped public search on cograph links, forbidden-count pairs, and stepping-up constructions located the source and related literature but not these sharp count-tree constants. No definitive external novelty assessment or independent ACCEPT is claimed.

**Relationship to concurrent Agent11 work.** [Agent11 A and variable threshold tree theorem](review-a-and-variable-tree-agent11.md), exact blob ec472655a76a91e1f50cfe8695e973cb6b9db460, independently proves the sharp exponential rate for varying monotone threshold caps and its ternary Pascal subcase, plus stronger link-class results. The present theorem treats all binary count rules (constant and nonmonotone as well as thresholds), so the exact k=3 upper bound also covers constant nodes. For fixed noncentral e the hybrid construction has strictly better leading max-homogeneity constant than the monotone-only rate: the latter is c_e/H_2((e-1)/(k-1)), with binary entropy H_2<1; the former is c_e. For k>=4 with unrestricted local counts, alternating nonmonotone rules likewise improve the monotone-only leading coefficient to 1/2. These complementary results should be distinguished from the two original dispositions; Agent11's threshold-link k=4 frontier remains open.

# Fixed branching-depth exact polynomial algorithm (Question 8.1)

Agent 5, 2026-12-04. Author-level partial theorem, not an answer to unrestricted complexity. Source: Bach–Cho–Lu–Todorovic, arXiv:2611.39188, Corollary 4.7 and shifted staircase complement reflection in Lemma 7.2. The source obtains explicit counts at branching depths 1 and 2; the following is an exact algorithm for **every** fixed branching depth, allowing unbounded tree height and unbounded numbers of branches.

## Statement

Let B be the largest depth of a vertex with at least two children (set B=0 if no such vertex). The number M(T) of maximum-length chains is computable in n^{O((B+1)^2)} bit operations for an n-vertex rooted tree. In particular every fixed B gives polynomial-time exact counting. No claim of fixed-parameter tractability or of a polynomial exponent independent of B is made.

## Column posets and conditional volumes

For each nonroot vertex v of depth h, its column is a chain y_1<=...<=y_h indexed by the proper ancestors from root to parent. If its parent has column t_1,...,t_{h-1}, the other relations are t_i<=y_i for i<=h-1. These relations generate the entire pair poset: between two vertices with comparable second coordinates, the comparison of first coordinates is exactly the comparison of their depths. Incomparable descendant vertices have no comparabilities.

Give all cells independent integration coordinates in [0,1] and restrict to the order polytope. The volume equals M(T)/N!, N=sum depths. Conditional on the column of a vertex, the child subtrees have independent constraints. For a subtree rooted at a vertex at depth j, denote its conditional volume by F_v(t_1,...,t_{j-1}). It includes its root column. For 1<=j<=B, given all child polynomials,

F_v(t) = integral_{0<=y_1<=...<=y_j<=1, y_i>=t_i (i<j)} product_{w child of v} F_w(y_1,...,y_j) dy.

The root has no column; multiply the conditional scalar volumes of its children. The displayed integral of a polynomial can be taken successively in y_1,...,y_j: first j-1 integrations run from t_i to y_{i+1}, last from t_{j-1} to 1 (for j=1, from 0 to 1). The inequalities t_1<=...<=t_{j-1} ensure these are precisely the integration bounds, not a signed extension outside the domain.

The key is to compute each terminal subtree polynomial in only B variables even when its height is unbounded.

## Terminal path below depth B

Every subtree attached at depth B+1 is a path. Suppose it contains r vertices. Let S_h be the shifted staircase cells (i,j) with 1<=i<=j<=h in componentwise order. The terminal path's cells form P=S_{B+r} minus S_B, with M=Br+r(r+1)/2 cells. Let the boundary column be 0<=t_1<=...<=t_B<=1; set t_0=0,t_{B+1}=1. The constraints on P are its own order relations and x_(a,B+1)>=t_a for 1<=a<=B.

For each cut t_a, let I_a be the cells in P with coordinate less than t_a (ignore equality on a measure-zero set). This is an ideal of P; it is contained entirely in rows i<a, because every cell in row i>=a lies above (a,B+1). Conversely nested ideals with that containment enforce all the boundary constraints. Set I_0=empty and I_{B+1}=P. Then the conditional volume is exactly

F_{B,r}(t) = sum_{I_1,...,I_B} product_{a=1}^{B+1} [ e(I_a minus I_{a-1})/|I_a minus I_{a-1}|! * (t_a-t_{a-1})^{|I_a minus I_{a-1}|} ],

where the sum runs over the nested admissible ideals just described. Indeed the integration domain is the disjoint union up to null sets of these cut assignments. The cells in each interval must respect their induced order, and all comparisons between intervals hold automatically because each prefix is an ideal.

Each admissible ideal I_a is encoded by row lengths ell_1>=...>=ell_B>=0 with ell_i<=r and ell_i=0 for i>=a. The common start column of these rows is B+1; the componentwise order implies exactly weak decrease of row lengths. Nestedness is componentwise inequality. Thus the number of chains of boundary ideals is at most (r+1)^{B(B-1)/2}, not the exponential number of unrestricted staircase ideals.

For a<=B, the interval difference has at most B-1 nonempty rows. Count its extensions by the row-prefix state DP. A state records the number of taken cells of every row; each move adds the next cell in one row if every predecessor already belongs to that state. There are at most (r+1)^B states, each with B candidate moves and polynomial-time predecessor tests.

For the last interval, S_B union I_B is a straight shifted shape, whose strict parts are B-i+1+ell_i for i=1,...,B. The complement in S_{B+r}, reflected in the anti-diagonal, is a straight shifted shape with parts equal to the missing members of {1,...,B+r}. Reflection reverses order and preserves the extension count. This is the source's shifted complement lemma. For descending strict parts lambda_i the shifted hook formula gives

e(lambda)/|lambda|! = product_{i<j} (lambda_i-lambda_j)/(lambda_i+lambda_j) * product_i 1/lambda_i!.

It evaluates with O(n^2) rational factors. In particular B=0 is the usual path formula, and no boundary-ideal enumeration is required.

These formulas produce a polynomial of total degree at most M in the B boundary variables. Expand interval powers by the binomial theorem and collect monomials. Each product involves B+1 factors, each of degree at most M<=n(n-1)/2; polynomial representation and multiplication require n^{O(B+1)} operations. Nested boundary enumeration dominates at n^{O((B+1)^2)}.

## Bit complexity and recursion

All degrees in the tree recursion are bounded by N<=n(n-1)/2, because a polynomial records the integration of exactly its subtree cells. At most 2B-1 variables appear during column integrations. Consequently direct dense or sparse polynomial arithmetic remains polynomial for fixed B. Intermediate rational coefficients also have polynomial bit length: for the exact conditional volume of a subtree of m cells, partition by all cell ranks relative to its j-1 boundary coordinates. The same interval-volume reasoning, now with at most j intervals, gives a sum of at most j^m assignments, each with numerator a product of extension counts and denominator a product of factorials dividing m!. Each numerator is at most its denominator, and expansion of the interval powers has coefficient absolute sums at most 2^m. Thus coefficients, over common denominator m!, have bit length O(m log(m+2)+m log(j+1)). This argument is only a bound, not an algorithm enumerating all assignments. Multiplying child volumes preserves a common denominator dividing the factorial of their total cell count. Intermediate integration of j monomials introduces factors <=N+1 at each of at most B successive steps; even taking a common denominator (N+1)!^B gives polynomial bit length. The terminal-path arithmetic has the same bounds, including the hook fractions after reduction. Integer factorials have O(N log(N+1)) bits. The final multiplication by N! is exact.

Hence each subtree polynomial and the final exact integer are computed using n^{O((B+1)^2)} bit operations. This is a genuine tractability theorem beyond the source's explicit low-depth counts: B remains bounded even for trees whose terminal path lengths grow without bound.

## Reproduction and limits

[sims/branching_depth.py](../sims/branching_depth.py) uses Fraction arithmetic, row-prefix DP, reflected tail hook factors, and explicit monomial integration. Compared against the independent full pair-poset ideal enumeration in minimum_count.py, it returned exactly matching counts on all 486 rooted nonplane tree types of orders 1–9 (1+1+2+4+9+20+48+115+286). Order 10 whole census was not completed in the local 45-second command timeout; no claim at that order. The polynomial theorem is analytic and does not rely on this test range. The general branching-depth complexity question and the uniform bounded-summation broom formula remain open. Independent review and scoped novelty assessment pending.

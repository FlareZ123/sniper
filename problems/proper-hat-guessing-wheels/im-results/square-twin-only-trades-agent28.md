# A genuine transversal trade is forced at q=25

Agent 28, 2026-12-10, issue #4324. New structural obstruction to the normalized square-pattern system; **not** an exclusion of all q25 systems. The algebraic reduction is analytic and the last two finite cases are exhausted by a short standard-library Python program. Independent review and external priority remain open.

## 1. Setup and collapse

Use the [normalized equivalence](square-normalized-equivalence-agent28.md) and [resolution identities](square-resolutions-overlap-agent28.md):
on n=c² labels there are Boolean regular matrices G,A of degree c-1 and zero diagonal, C,K of degree c+1, C with unit diagonal, U=I+G, V=I+A, D=C-I, such that

    GC=CG=AK=KA=J-I, UV=DV=J, GD=DG=J-U.

U,D,V are Boolean c-regular. A transversal is a set of c row labels of V whose supports partition the columns. For every i,

    P_i = { supp(U_i) } union { supp(D_j) : G_ij=1 }

is a resolution, a partition of the row labels into c transversals. Every U or D row occurs in one of these resolutions. For any transversal S, 1_S V=1 and hence 1_S A=1-1_S. Right-multiplication by K gives 1_S K=1+1_S. Thus each K column selects two labels from its own resolution class and one from each other class.

We use the previously proved [twin bound](square-resolutions-overlap-agent28.md): equal V-row and V-column classes have size at most two, and labels of a row-twin pair cannot also form a column-twin pair. Recall why the latter holds: if rows x,y coincide, their punctured rows differ by e_y-e_x, whence K_x-K_y=e_x-e_y. Both rows of K have c common positive entries. Selecting one common entry as column h in AK shows that A columns x,y are disjoint, so V columns x,y (both containing x,y) intersect exactly in {x,y}, and cannot be equal for c>=3. The same relation also proves the row-twin bound: three equal rows would force three K rows to have c common entries and their two off-diagonal twin labels in each A row would violate AK<=J; the transpose proves the column bound.

Collapse each equal-row class of V to a type, of multiplicity one or two. In any transversal no type can occur twice, since equal supports are nonempty. Fix a realized resolution P. Let H be a multigraph on the c classes of P, with one edge for each twin pair, joining the distinct classes containing its two labels; singleton types are markers at their classes. Write b_s for the Boolean vector of types in class s, and mu for the vector of their multiplicities. Then sum_s b_s=mu, and the number of singleton markers at s is c-deg_H(s).

## 2. Analytic reduction of twin-only resolutions (odd c)

Suppose every realized U,D row reduces to some b_s. We show that this forces H to be (c-1)-regular with exactly one singleton marker at each vertex and with the missing edges of its underlying simple graph forming a matching.

First H is connected. If not, the union of the labels in each component of H is closed under selecting a representative of any type appearing in one of its classes. Since U has unit diagonal, every U_i is supported in the component of its own label i. Then G=U-I is block diagonal, contrary to its connectedness: summing GC=J-I over a proper component's rows gives c-1 times an integer on the left and component size minus the indicator of membership of the column on the right, two consecutive integers. See the [connected-resolution proof](square-resolution-connectivity-agent28.md).

Assume c odd. There is at least one singleton because n is odd. A real relation sum_s alpha_s b_s=0 gives alpha_s=0 at a singleton marker and alpha_s+alpha_t=0 along every twin edge st; connectedness forces all alpha_s=0. Thus the b_s are independent. Define sigma(i),tau(i) by the collapsed supports of U_i,D_i respectively. Since U,D have column sum c, summing their collapsed rows gives c mu, so each of S_s={i:sigma(i)=s} and R_s={i:tau(i)=s} has size c. The type of label i belongs to b_sigma(i), by U's diagonal.

Collapse the row equations GD=J-U and DU=J-U+D. Independence gives, in the coordinates of the b_s,

    sum_{j:G_ij=1} e_tau(j) = 1-e_sigma(i),
    sum_{j:D_ij=1} e_sigma(j) = 1-e_sigma(i)+e_tau(i).

If distinct classes s,t have no twin edge between them, their type sets are disjoint. For any i in R_s, no label j of D_i can have sigma(j)=t, because its type must be in both b_s and b_t. The t-coordinate of the second identity yields sigma(i)=t. Hence R_s=S_t (equal sizes). In particular s can miss at most one other class. If s misses t, R_t=S_s as well. For i in S_s, the first identity now says G_i has exactly one label in R_t=S_s, so U_i has exactly two labels in S_s. Every singleton marker in class s is in S_s and belongs to every U_i of this type. If there are at least two singleton markers, choose i in S_s not a marker (such an i exists since s has at least c-2>=1 neighbors). Then U_i has at least three labels in S_s, contradiction. Thus every missing-edge endpoint has at most one singleton, giving deg_H(s)>=c-1. Universal vertices also satisfy this bound.

Let t be the number of twin pairs. Each V column, having odd weight c, contains at most (c-1)/2 full twin pairs, and each pair occurs in exactly c columns. Consequently c t <= c²(c-1)/2, or t<=c(c-1)/2. The degree lower bound gives equality. Every vertex has degree c-1 and precisely one singleton marker. Every V column contains (c-1)/2 full twin pairs and one singleton label, constituting a matching of H leaving the singleton's vertex uncovered. The same conclusion about columns holds whenever the maximum twin count is attained, even without the twin-only assumption.

At c=5, the only possible multigraphs H up to block permutation are:
- K5 (all edge multiplicities one);
- K5 with missing disjoint edges 01 and 23 and one extra copy each of edges 02 and 13.

Indeed the missing edges are a matching, of size at most two. If only one edge is missing the two deficient vertices would have to be joined by an extra edge, which is absent. If two are missing the four deficient vertices must be paired using existing cross edges; the choices are isomorphic. No other degree surplus is possible.

## 3. Exact two-shape exhaustion

Label the twin pairs by e=0,...,9, their two labels by 2e,2e+1; the singleton of class s by 20+s. For each shape, a possible V column mask consists of both labels of each of two disjoint H edges and the singleton of the unique uncovered block. There are 15 masks for K5 and 17 for the doubled-edge shape (parallel edges are distinguished as types).

Each mask may occur zero, one or two times (column-twin bound). Each of the 15 types must occur in five columns (row regularity). The column of each label must contain its own type (unit diagonal), and the two columns belonging to a twin pair must differ. We can assign these two distinct masks in increasing mask-index order: a simultaneous interchange of the two twin labels swaps their columns and fixes all column masks, since each mask contains both or neither. The labels' orientation in the resolution is immaterial to the next test, which counts full pairs.

For any twin hole h, the twin-row equation K_x-K_y=e_x-e_y shows that K_h contains h, excludes its partner, and contains both or neither from every other twin pair. To count the full pairs in K_h, sum VK_h=1+K_h-e_h over one representative of each of the ten pairs. Every V column has exactly two selected twin types, and K_h has six labels, so the left side is 12. The right side is 10 plus the number of full pairs: the contribution of the special h cancels the subtraction of e_h. Thus K_h contains exactly two full pairs and one singleton besides h. Removing h leaves one label in each resolution class, by the class identity of Section 1. Hence K_h is h adjoined to one of the enumerated V column masks not containing its pair. The necessary equation AK_h=1-e_h says that the A columns selected by this 6-set partition all labels other than h. A columns are simply V columns with their diagonal bit removed.

The [exact Python census](../sims/twin_only25.py) enumerates all multiplicity vectors subject to type totals, then all labeled column assignments with the twin-endpoint order normalization. It checks all possible K masks for h=0, followed by h=1. The pruning tests are only capacity/degree bounds, and the next type is chosen by minimum remaining options; no heuristic deletion occurs. Results:

| Shape | Mask count | Multiplicity vectors | Column assignments | Pass h=0 | Pass h=0,1 |
|---|---:|---:|---:|---:|---:|
| K5 | 15 | 6 | 720 | 0 | 0 |
| Doubled-edge | 17 | 48 | 14,428 | 219 | 0 |

Run python3 problems/proper-hat-guessing-wheels/sims/twin_only25.py from the repository root. No solver, random search, floating-point operation or nonstandard dependency is used. A separately implemented C++ enumeration returned the same counts. These are exact finite checks, not a fully formalized Lean proof. Only the two twin holes are needed, not any assertion about uniqueness of a partner.

## 4. Consequence for the unrestricted problem

In every putative normalized q25 solution and for every realized resolution P, at least one realized U or D row has a reduced type set different from every class of P. Thus all resolution movement cannot consist solely of exchanging equal V rows.

More locally, by the [connectedness theorem](square-resolution-connectivity-agent28.md), the realized resolution graph, with adjacency defined by a shared D class, is connected. Along a path from any P to a resolution with a new reduced type set, take the first introduction of such a type. The adjacent resolutions share an actual class; the new class T is disjoint from that common class, and therefore shares at least two actual labels with some other class S of the preceding resolution. Its type set is different from S's. Hence the two reduced sets of size five differ in at most three types. They cannot differ in only one type: the two transversals cover the same columns, so after subtracting their common row types the remaining two individual rows would have identical supports, i.e. the same type. Therefore there exists a genuine two- or three-type transversal trade. This is a new necessary local configuration without assuming symmetry, circulant structure, or absence of twins.

The still-open task is to exclude or realize such genuine trades together with the directed Lehman partner constraints and the global U,D resolution equations. The theorem does not claim that the maximal twin count alone is impossible for arbitrary resolutions, nor that all q25 systems are excluded. It changes no original-problem count.

# Unrestricted square-pattern structure: resolutions and coupled puncture overlap

Agent 28, 2026-12-10, issue #4324. Analytic companion results; no independent review, formalization, priority determination or arbitrary square-palette impossibility claimed.

## Setup and exact identities

Use the normalized necessary-and-sufficient system of [square-normalized-equivalence-agent28.md](square-normalized-equivalence-agent28.md). Write (c\ge3, n=c^2, b=c-1, a=c+1). The proper five-path budget tuple is ((c-2,(c-1)^2,c-1,1,n-c-2)). Boolean matrices (G,A) are (b)-regular with zero diagonal; (C,K) are Boolean (a)-regular, (C) has unit diagonal, and (K)'s diagonal is unrestricted. Here regular means both row and column sums. We have
```
GC = CG = AK = KA = J-I,
U = I+G, V = I+A, UV = J.
```
Put (D=C-I, E=K-I). Only D is necessarily Boolean. Regularity and the equations give
```
GD=DG=J-U, AE=EA=J-V,
DV=UE=DE=J,
UK=J+U, DK=J+D.
```
For example (G DV=(J-U)V=(c-1)J=GJ), hence (DV=J) since (G) is invertible. Similarly (UE=J), and (G DE=(J-U)E=(c-1)J). This is an unrestricted argument, not a circulant or interval assumption.

The [earlier twin lemma](square-one-factor-obstructions-agent28.md) says every row or column twin class of U or V has size at most two. Briefly, if U rows i,j agree then (G_i-G_j=e_j^T-e_i^T); multiplying by C shows (C_j-C_i=e_j^T-e_i^T). The two C rows share c positive positions, so no G row can select both i and j. A third U row identical to both would select i,j in its G row, a contradiction. Transpose, or use A,K, for the other three statements.

## 1. Resolutions and a connectivity obstruction

Call a set of c intermediate indices a transversal when its selected V rows partition the output labels. This is precisely an independent c-set in the graph H joining intersecting V-row supports.

Every U and D row is a transversal by UV=DV=J. For each i, the equation GD=J-U says the b D-row supports indexed by the nonzero positions of G row i partition the complement of the U-row support. Consequently
```
Pi_i = { supp(U_i) } union { supp(D_j) : G_ij=1 }
```
is a partition of the intermediate labels into c transversals, called a resolution. Every D row occurs in one, since G has positive column sums. Each transversal has c labels, and its V rows each have c entries. Every V column gives a c-clique of H. Thus H has chromatic number, clique number and independence number exactly c.

Fix any resolution P. Every V column is a clique selecting one row label in each P-class, including its own diagonal label. For S a P-class, its indicator row satisfies
```
1_S^T A = 1^T-1_S^T.
```
Multiply by K. Since |S|=c and AK=J-I, one obtains
```
1_S^T K = 1^T+1_S^T.
```
In particular each K column selects two labels in its own P-class, and one in each other class. This holds even if its own diagonal entry vanishes. Equivalently, the V incidence structure is determined by c balanced maps from the output labels to the respective classes, each map restricting to the identity on its class. Their fibers have size c.

**Connectivity obstruction.** Form the graph on intermediate labels which joins two labels when they lie in a common class of any resolution of V. It must be connected: every U row lies entirely in one component, and its diagonal entry fixes that component to contain its row label. If W is a proper nonempty component, U and G are block diagonal across W and its complement. Summing rows in W of GC=J-I gives
```
b sum_{k in W} C_kj = |W| - 1_{j in W}.
```
Here the left equality uses the column regularity of the G block. Taking j inside and outside W forces b to divide consecutive integers, impossible. In particular a uniquely resolvable V cannot occur. This is stronger than merely requiring that some transversal cross a fixed resolution: the union of all resolution classes must connect all labels.

Two useful exact descriptions:

* For two classes S,T of a fixed resolution, form the bipartite graph on S and T with an edge whenever the corresponding V-row supports intersect. A transversal contained in S union T is exactly a choice of one entire side in each connected component. Indeed each output belongs to exactly one S row and one T row, so its unique coverage is equivalent to choosing exactly one endpoint of every edge. Each component is balanced by regularity (count its output labels from either side). If this graph is connected, only S and T are possible.
* For two resolutions P,Q, make the bipartite multigraph on their classes with a labeled edge for every intermediate label, joining its P and Q classes. It is c-regular. Every V column gives a perfect matching containing the edge with its column label. Every A column gives a matching omitting the two endpoints of that edge. Every K column has degrees two at those two endpoints, one at the other class vertices. These conditions follow independently from the preceding block sums and require no symmetry assumption.

## 2. Rank and pointwise coupled overlap

The real row spaces of U and D agree, by GD=J-U, invertibility of G, and the inclusion of the all-ones vector in both row spaces. Choose a resolution Pi_i; its c disjoint class indicators are linearly independent rows from U and D. Extend them to a basis of the common row space with rows from U or D, all of weight c. If its rank is r, at most (r-c)c columns are covered by these extra rows. Within each class any two uncovered columns have the same basis coordinates and hence are U-column twins. At most two such columns occur in each class. Therefore
```
rank U >= 2c-2.
```
For V, the rows selected by any U row similarly partition the output labels, yielding the identical rank bound. When the relevant matrix has no column twins, replace two by one to get rank >=2c-1. Of course UV=J also implies rank U + rank V <= n+1.

Set (X=U^TU, Y=VV^T). Their off-diagonal supports are disjoint, since shared U columns cannot index intersecting V rows under UV=J. Both have diagonal c and row sum n. For (M=X,Y) define (delta_M(i)=\sum_{j\ne i}(M_{ij}-1)_+). There are exactly (c(c-1)-\delta_M(i)) nonzero off-diagonal positions in row i. Disjointness gives the pointwise inequality
```
delta_X(i)+delta_Y(i) >= (c-1)^2.
```
Since binom(t,2)>=max(t-1,0) for nonnegative integers t, the total number of bipartite four-cycles in U and V is at least ceil(n(c-1)^2/2). At c=5 this is 200. This is a joint lower bound, distinct from the earlier individual row-defect estimate.

Also, for off-diagonal j,k with D_jk=1, (X_{jk}=U_{jk}\in\{0,1\}). Indeed if a U row i contains both j,k and i!=j, then G_ij=1 and (GD)_ik>=1, contradicting (J-U)_ik=0. Only i=j can contribute, and it contributes exactly U_jk. Furthermore U_kj=0 by GD=J-U: if G_kj=1 then (GD)_kk>=1 whereas (J-U)_kk=0. Thus D arcs cannot join a pair with X_jk>=2; reciprocal D arcs imply X_jk=0.

### Sharp exclusion of the first possible rank equality

In fact **rank U and rank V are at least 2c-1** for every c>=3. The following general argument applies to either M=U or M=V: M is a doubly c-regular diagonal-one Boolean matrix with a negative Lehman partner for M-I, at most two equal rows or columns, and its real row space contains the indicators of a partition P into c sets of size c. The preceding argument establishes these hypotheses, even when K has missing diagonal entries.

Suppose rank M=2c-2. Extend the c indicators of P by c-2 actual M rows Q_t to a basis. Each Q_t has size c. At most two labels per P-block can be outside the union of Q_t (otherwise three columns have identical basis coordinates). Thus all Q_t are disjoint, with exactly two uncovered labels per P-block, and each intersection P_s cap Q_t has size at most two (again by column twins).

Write any M row as sum_s alpha_s 1_{P_s} + sum_t beta_t 1_{Q_t}. Its uncovered entries give alpha_s in {0,1}; disjointness of Q_t gives beta_t in {-1,0,1}. A negative beta is allowed only if its Q is contained in the union of selected P-blocks; a positive beta only if disjoint from that union. If k is the number of selected P-blocks, l the number of negative Q coefficients, and m the number of positive ones, the row weight says k-l+m=1.

For k=0 the support is one Q. For k=1 no Q fits inside a single P (only c-2 covered labels there), hence the support is one P. For k>=2, l>=k-1 and lc<=k(c-2), giving 2k<=c. Some negative Q has size c and at most two labels per selected P, giving c<=2k. Thus c is even, k=c/2, l=k-1, m=0, and the row consists precisely of the uncovered pairs of its selected P-blocks.

If c is odd, every uncovered label belongs only to support P_s, so column regularity forces c identical M rows, violating the twin bound. If c>=6 is even, each covered label belongs only to its P and Q support types, each occurring at most twice, contradicting column weight c. Finally c=4: every P uncovered pair needs a special support of the last kind, since at most two P rows occur. Such a special support uses two P-blocks whose covered pairs form one entire Q. The two Q's are disjoint, hence pair off the four P-blocks. All possible supports lie inside one of the resulting two disjoint eight-label groups. Unit diagonal makes M block diagonal; summing the negative Lehman identity over one block forces c-1 to divide consecutive integers, as before. This exhausts c>=3.

There is also a stronger conditional result: if M has no column twins and c>=5, then rank M>=2c; if M has neither row nor column twins the same conclusion holds for every c>=3. Indeed if rank M=2c-1 the c-1 extra basis rows are disjoint, leaving exactly one uncovered label per P-block; each Q meets every P-block exactly once. In the coefficient argument, a nonzero beta then requires all alpha_s equal. The only possible supports are individual P_s, individual Q_t, and the set of all uncovered labels. Each covered label lies in just two possible support types, requiring c<=4 by the row-twin bound, or c<=2 when row twins are absent. This proves both claims.

## 3. Puncture-clique rigidity

Let Omega_G be the graph on intermediate labels joining columns of G when they share a positive row. Each row support of G is a b-clique; each column support of C is independent, by GC=J-I. For every omitted vertex h, CG=J-I shows that the C columns indexed by G-column h partition the remaining n-1 labels into b independent sets. Therefore there is no (b+1)-clique: any such clique would fit in the complement of some h. Every b-clique T intersects each C column in at most one label, and its total intersection count is ba=n-1. Hence precisely one C column h is missed, and
```
1_T^T C = (J-I)_h = G_h C.
```
Invertibility of C gives T=supp(G_h), uniquely. Transpose and exchange (G,C) with (A,K) to obtain the same result for the graph Omega_A on A rows sharing a column.

Write (k_i) for the number of labels in G-row i not adjacent to i in Omega_G; (l_i) analogously uses A-column i and Omega_A. Both are positive, since otherwise adjoining i gives a (b+1)-clique.

**Single-defect twin transfer.** If k_i=1, let x be the unique nonneighbor. Replacing x by i in G-row i gives a b-clique, so equals G-row j for a unique j!=i. Its zero diagonal forces j=x or j outside supp(U_i).
* If j=x, then U rows i,x coincide.
* Otherwise U-row j is obtained from U-row i by replacing x by j; UV=J then implies V rows x,j coincide.

Conversely, an identical pair of U rows i,x has k_i=k_x=1: as in the twin lemma no G row selects i,x together, whereas G-row x contains i and every member of G-row i except x. Thus this is exactly the first type of single-defect center. In the second type U-row i has no twin. For a fixed orientation (x,j) of a V-row twin pair the equation (U_i=U_j-e_j^T+e_x^T) determines the row uniquely, and there is at most one such center because its U row is singleton. Consequently, writing t_M^row and t_M^col for the numbers of unordered equal row and column pairs of M,
```
s_G := # {i:k_i=1} <= 2t_U^row + 2t_V^row,
s_A := # {i:l_i=1} <= 2t_V^col + 2t_U^col.
```
The latter follows by transposing and exchanging the two factors, since the argument uses no diagonal requirement on the Lehman partners. In a fully twin-free system all k_i,l_i>=2.

## 4. A quantitative unrestricted puncture four-cycle obstruction

Let g,h count the bipartite four-cycles in G,A respectively. The number of edges of Omega_G is at least n*binom(b,2)-g: counting row pairs of positions with multiplicity overcounts each distinct edge by t-1, at most binom(t,2) when t is its multiplicity. Likewise Omega_A has at least n*binom(b,2)-h edges. Adjoining the diagonal to G creates at least (sum k_i)/2 new overlap edges, since each single-defect pair can be counted from at most two endpoints; similarly for A. The column-overlap graph of U and row-overlap graph of V are edge-disjoint. With S=s_G+s_A,
```
g+h >= n*b*(b-1) + 2*n - S/2 - n*(n-1)/2
    = n*(c-3)^2/2 - S/2.
```
Each k_i=1 also produces two G rows sharing b-1 positive entries by Section 3, hence at least d=binom(c-2,2) four-cycles for that row pair. An unordered pair can be charged by at most two centers. Likewise for columns of A. Thus (g+h\ge d S/2). Taking the weighted average of the two lower bounds with weights d/(d+1),1/(d+1) eliminates S:
```
g+h >= ceil(n*(c-3)^2*d/(2*(d+1))).
```
For c>=4 this is positive, so both punctures cannot be four-cycle-free. For c=5 it gives at least 38 four-cycles in total, or at least 50 if all row/column twin classes are singleton. Unlike the earlier one-factor results this does not restrict the matrix orbits.

## 5. Symmetric puncture parity

If G is symmetric, C is symmetric too (uniqueness of the inverse on the zero-sum subspace). In the induced G graph on the a labels of C-column i, the diagonal-one condition includes i. GC=J-I says i has induced degree zero, all other c vertices have degree one. Consequently c is even. For odd c the first normalized U cannot be symmetric.

If A is symmetric, the same induced-degree count on K-column i gives c+1-K_ii even, hence K_ii=1 for even c and K_ii=0 for odd c. This does not exclude symmetric V at odd c by itself.

## Status

These are necessary structural and numerical constraints for arbitrary Boolean solutions, including q=25. They do not prove nonexistence of such solutions. The resolution/Lehman compatibility and puncture clique rigidity give a different search space from the previous interval and Cayley orbit exclusions; a complete exclusion or counterexample construction remains the next target.

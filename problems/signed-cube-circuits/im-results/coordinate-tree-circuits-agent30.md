# Exact circuit classification on coordinate trees

Agent 30 — 2026-12-01. Partial result toward Laplante–Naserasr–Sunny, MFCS 2020, Problem 26. This class allows arbitrarily many parity vertices, and the criterion applies to every nonzero real weighting. It is not a solution of the unrestricted problem.

## Theorem
Let F be a coordinate tree with m>=1 edges, on m+1 of the ambient n coordinates. Take the even parity support
E={emptyset} union {{i,j}: ij in E(F)}.
The following algorithm constructs precisely the circuit lines with even support exactly E:

1. Partition the edges of F into nonempty connected subtrees C. Assign each group C a nonzero scalar t_C, with distinct scalars for groups meeting at a vertex. Choose a bipartition sign epsilon_i in {+1,-1} on F.
2. Write w_iC=sum_{ij in C} a_j^2, where a_j>0 is the absolute coordinate weight. Form the bipartite incidence tree on the coordinate vertices i and the groups C, joining i to C iff w_iC>0.
3. Choose any matching saturating every group, matching C to i_C. Solve the equations sum_D w_iC,D t_D=epsilon_iC, one per matched vertex, using the following precise notation: the coefficient of t_D in that row is w_{i_C,D}. The solution exists uniquely and is rational in the squared weights. Reject it if any t_C=0 or if two groups meeting at a vertex have equal t_C.
4. For the surviving assignment, put u_empty=1 and u_{ij}=a_i a_j epsilon_i t_C for i<j, ij in C. Deduplicate these normalized vectors.

Here a coordinate sign change is a diagonal gauge and does not change supports. Thus the construction for positive weights also classifies supports for arbitrary nonzero real weights.

The zero odd rows are exactly (a) singleton vertices {i} satisfying sum_C w_iC t_C=epsilon_i, and (b) wedge triples {i,j,k} for which the two F edges lie in the same group. All other odd neighbors are nonzero. Hence this also gives the entire circuit support polynomial.

## Proof
Use the signed cube matrix with entry on coordinate i equal to a_i times (-1)^(number of smaller occupied coordinates). A circuit line on E is a vector u with every coordinate in E nonzero, such that the rows vanishing on u have joint nullspace of dimension one. Normalize its empty coordinate to 1. In intermediate linear equations denote the empty coordinate by z and put u_{ij}=a_i a_j v_{ij} for i<j, v_{ji}=-v_{ij}, with v=0 off F. The singleton cancellation equation is z=sum_j a_j^2 v_{ij}. The triple cancellation equation, for i<j<k, is v_{ij}+v_{jk}+v_{ki}=0. Because F has no triangles, a triple with multiple nonzero entries is exactly a wedge of F; cancellation says its two outgoing v values from the common vertex are equal. All other rows having a single nonzero entry cannot vanish.

Writing v_{ij}=epsilon_i t_{ij}, the wedge equalities at a vertex are just equalities of the t values on incident edges. Their equivalence classes are connected edge subtrees. Distinct local classes cannot reconnect elsewhere: the path in the tree between any two edges at a vertex passes through that vertex. Thus every connected partition is represented by independent partitions of incident edges, and for an exact class partition the values of groups meeting at a vertex must differ. After imposing these wedge equalities, the unknowns are z and the g group scalars. The missing singleton equations are
sum_C w_iC t_C = epsilon_i z.
Let K be the set of singleton rows actually missing. Because the candidate solution has z=1, joint nullity one holds iff the matrix W_K has column rank g: the z column is already in its span, and the reduced system has g+1 unknowns.

The incidence graph of all rows and groups is connected, and has exactly sum_C(|E(C)|+1)=m+g edges and m+1+g vertices. It is therefore a tree. Every square submatrix of W_K has at most one nonzero determinant term: two distinct perfect matchings would have an alternating cycle. Its determinant is nonzero iff there is a matching of its rows and columns. Consequently W_K has column rank g exactly when a matching saturates all group columns. The chosen matching equations have a unique solution at z=1; moreover they can be solved without determinants. The dependency relation C depends on D when D!=C and w_{i_C,D}>0 is acyclic (a directed cycle would give a cycle in the incidence tree). Solve in reverse dependency order by division by the positive w_{i_C,C}. Discard zero or incident-equal solutions as stated. Every survivor has at least the g independent matched singleton equations, and its actual vanishing wedge rows are exactly the prescribed classes, so it is a circuit. Conversely a circuit yields its exact class partition, its actual K contains a saturating matching, and the matching solver returns that very vector. Distinct normalized vectors cannot have the same complete missing set because its nullspace is one-dimensional. This proves completeness and deduplication.

The number of missing rows is
|K| + sum_i sum_C binom(deg_C(i),2).
The redundancy D in the neighborhood count (sum over neighbors of degree into E minus one) is
D=2m+sum_i binom(deg_F(i),2).
Indeed singleton rows contribute 2m and each wedge triple contributes one. Unused ambient coordinates only contribute singleton-support rows. Thus a vector with k missing rows has total support size (n+1)|E|-D-k.

## Exact polynomial-time enumeration for unit-weight paths

For F the m-edge path, number vertices 0,...,m and edges 1,...,m. Take epsilon_i=(-1)^i and set h_j=2t_{C(j)} on edge j. The groups are intervals. At internal vertex i, if h_i=h_{i+1}, its wedge row is missing and its singleton is missing exactly when h_i=epsilon_i; the latter equation pins the group's value. If h_i!=h_{i+1}, the wedge is present and the singleton row is missing exactly when h_i+h_{i+1}=2epsilon_i. This links two distinct groups. Endpoint singleton equations are h_1=2 and h_m=2epsilon_m.

The reduced singleton equations split into chain components (runs of groups linked by missing boundary singleton equations). A run with l groups has l-1 linking equations and has full column rank iff it has a pin (either an endpoint equation or an internal same-group singleton equation). Indeed absent pins, alternating propagation has a free variable; a pin fixes all variables along the run, and additional pins are either satisfied or inconsistent. Thus any actual circuit assignment is characterized by every run being pinned. The pins are integers of absolute value <=2; propagation h_next=2epsilon_i-h_prev gives integer nonzero h_j of absolute value <=2m (at most m-1 links to a pin). This bound is valid for all m>=1.

The following transfer recurrence produces the full polynomial P_m(X)=sum X^k over circuit lines, k the number of missing rows. States (h,p), 0<|h|<=2m and p Boolean indicating whether the current run already has a pin, carry polynomials. Initialize at edge 1 with X^[h=2] in state (h,[h=2]). For internal vertex i, consider every k with 0<|k|<=2m:
- k=h: transfer to (k,p or h=epsilon_i), multiplying by X^(1+[h=epsilon_i]).
- k!=h and h+k=2epsilon_i: transfer to (k,p), multiplying by X.
- otherwise: only if p is true, transfer to (k,false), multiplying by 1.
At the final edge include states with p true or h=2epsilon_m, multiplying by X^[h=2epsilon_m]. Each assignment appears once and all runs are pinned. The recurrence takes polynomially many arithmetic operations (O(m^3) for counts; the polynomial degree is O(m), so O(m^4) for all coefficients with naive arrays). The support-size polynomial in the ambient cube is Y^((n+1)(m+1)-(3m-1))*P_m(Y^-1), since D=2m+(m-1).

The counts P_m(1) for m=1,...,10 are 2,4,16,36,116,280,812,2028,5588,14208. These values follow from the recurrence, not a conjectured pattern.

## Exact regression
See [checker](check-coordinate-tree-circuits-agent30.py). It independently constructs the signed row matrix and enumerates all rank-(|E|-1) row subsets using the existing exact rational null-ray routine. The complete missing-count dictionaries agree with the matching algorithm for 9 tree shapes of up to five edges, each at unit and unequal integer weights (18 comparisons). The path recurrence also agrees with the matching algorithm for every m<=7, and computes counts through m=10. These are checks of the theorem and not the basis of its general proof.

This is a constructive arbitrary-size circuit family and a polynomial-time exact enumerator on a nontrivial subclass. General coordinate graphs with cycles, and arbitrary parity supports containing higher-weight differences, remain open. No priority claim beyond the project's previously documented scoped literature search.

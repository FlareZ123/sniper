# Five distinct rank-one saturated labels are impossible

## Statement and reduction

Use the notation of [the global multiplicity note](global-rankone-saturation-agent83.md), [the sharp six bound](sharp-six-rankone-flags-agent83.md), and [the extremal label structure](six-label-structure-agent83.md). This is a bottom-pencil theorem, not an AU lift theorem.

**Theorem.** A nonsingular four-pencil on a binary eight-space has at most four distinct defect labels among its rank-one saturated four-dimensional kernels. Consequently, in the irreducible setting of the earlier sharp six bound, every six-flag extremum has all six labels equal. (The prior two-per-three exact obstruction eliminates the only mixed repeated-label extremum.)

Write P=F_2^4 for the parameters, V=F_2^8, W_p:V->V for the pencil, and a_i in P* for each nonzero defect label. A rank-one flag has kernel K_i, heavy space L_i, and five-space H_i. In the quotient by L_i, W_p|K_i is precisely a_i(p) times one fixed nonzero rank-one map. In particular W_p K_i=L_i whenever p is nonzero and a_i(p)=0. Distinct kernels are disjoint, and distinct heavy spaces are disjoint, by the earlier saturated-pair lemma. These necessary conditions suffice for the exclusions below.

Five labels of span <=3 are impossible by the analytic five-label transversal obstruction in the sharp-six note. Otherwise choose a basis from the five labels. The remaining label has weight 2, 3 or 4 in that basis. These are the following three possibilities up to GL(4,2) (vectors encoded by their four binary bits):
* line: 1,2,3,4,8;
* affine hyperplane: 1,3,5,7,9;
* circuit: 1,2,4,8,15.

For the weight-three case all labels lie in a common affine hyperplane not containing zero. Its affine group is transitive on the three omitted points: three distinct points over F_2 are affinely independent. The stabilizer of the hyperplane in GL(4,2) induces its full affine group. This proves the claimed affine normalization.

## Exact common-operator equations

For the affine case choose the first two labels a=1,b=3, and parameters p0=4,q=8,r=3,s=2. For the other cases take a=1,b=2 and p0=4,q=8,r=1,s=2. The parameters form a basis, with a(p0)=b(p0)=a(q)=b(q)=0, a(r)=b(s)=1 and a(s)=b(r)=0.

Postcompose all W_p by W_p0^{-1}. Both heavy spaces for the first two flags become their kernels. Use those complementary kernels as coordinate axes, so W_p0=I and Q=W_q=diag(A,B). The four matrices A,B,A+I,B+I are invertible. R=W_r is block lower triangular, S=W_s is block upper triangular, with their respective off-axis blocks of rank one.

Every other kernel and heavy space is the graph of an invertible 4-by-4 matrix T and L, respectively. For a block matrix M=(C,E;G,D), its induced quotient map from graph T to V/graph L (identified with the second coordinate) is

    eval(M,T,L) = G + D T + L C + L E T.

The exact necessary rank-one flag equation is eval(W_p,T,L)=a_i(p)F_i for a fixed rank-one matrix F_i. Distinct graphs have invertible pairwise differences, both on the kernel side and on the heavy side.

For labels restricting nontrivially to span(p0,q), define Delta=B T+T A. There are exactly three cases:
* C=(1,0): L=B T A^{-1}, F=T+L=Delta A^{-1}.
* D=(0,1): L=T, F=Delta.
* E=(1,1): L=(B+I)T(A+I)^{-1}, F=T+L=Delta(A+I)^{-1}.

Thus rank(Delta)=1 is necessary in every case. Enumerate all T in GL(4,2) meeting this condition. The three formulae include all possibilities. For the affine labels the extra graph types are C,C,D, with (r,s) masks (1,0,1),(0,1,0). For the circuit they are C,D,E, both masks (0,0,1).

For the line labels the third line kernel can be made the diagonal graph I, with heavy I. Hence A=B, by preservation under Q. The other two graph kernels have invertible T and T+I and satisfy rank(AT+TA)=1. The earlier rank-one commutator lemma forces the characteristic polynomial of A to be (t^2+t+1)^2 with A cyclic. Use that single conjugacy representative. The two other graphs are C,D, both r- and s-inactive. The diagonal graph is active for both r and s; enumerate its rank-one F among all 225 such matrices. The masks in graph order C,D,diagonal are (0,0,1) for both.

## Complete finite enumeration

The certificate [five-distinct-gluing83.cpp](../sims/five-distinct-gluing83.cpp) uses column-major four-bit matrix columns (I=33825). It enumerates all 20160 invertible 4-by-4 binary matrices and all 225 rank-one matrices. All A with A and A+I invertible belong to exactly five conjugacy classes, represented by 14402,38978,63554,22594,51250; the fourth is cyclic quadratic-square. This coverage and disjointness are checked by generating every conjugacy orbit, rather than assuming a classification. For the line case the remaining centralizer acts simultaneously on both axes. Otherwise the independent centralizers of A and B act on T by T -> g_B T g_A^{-1}. Pick exactly one representative of each orbit for the first extra graph only; the remaining extra graphs range independently over the full eligible list, subject to pairwise kernel and heavy disjointness. This is valid because the entire flag and operator system is equivariant under the corresponding block-diagonal changes of coordinates.

To solve for R=(C,0;G,D) with three graphs (T_i,L_i,F_i), let b_i be F_i or zero according to the r-mask. Then

    G + D T_i + L_i C = b_i.

The first two equations determine
    D=(b_2+b_1+(L_1+L_2)C)(T_1+T_2)^{-1},
    G=b_1+D T_1+L_1 C.
The third is equivalent to the 16-bit affine equation
    N C + C M = (L_1+L_2)^{-1}(b_3+b_1+(b_2+b_1)M),
where M=(T_1+T_2)^{-1}(T_1+T_3) and N=(L_1+L_2)^{-1}(L_1+L_3).

Binary elimination enumerates every solution C, and the original equations are asserted on reconstruction. Require rank(G)=1 and invertibility of each of R,R+I,R+Q,R+Q+I. Because R is triangular, the latter are exactly the eight 4-by-4 diagonal rank tests. For S swap axes, replace (T,L,F) by (T^{-1},L^{-1},L^{-1} F T^{-1}), and use the s-mask. This is the same exact lower-triangular solve. There is also a separate literal 48-variable elimination from the three original graph equations; its complete rank-filtered solution list is compared to the reduced solver for every R system and for every surviving S system.

The exact assertion-checked counts are:

| Shape | normalized graph triples (including line defect choices) | triples admitting R | triples admitting both R and S |
|---|---:|---:|---:|
| Affine hyperplane | 22,024 | 312 | 0 |
| Circuit | 12,762 | 360 | 0 |
| Line | 5,400 | 8 | 0 |

Each R-pass case had exactly one admissible R. No case even reaches a pair of candidate common operators, so no additional R+S invertibility or irreducibility test is needed. The C++17 certificate ran locally with assertions enabled and ended PASS; both exact elimination methods agree on all tested systems.

This excludes all three spanning shapes. Together with the analytic rank-three obstruction, it establishes the theorem. Combining with the previous line theorem, triple-equal lemma, sharp same-label bound and two-per-three gluing obstruction gives the sharp maximum six, now with *every* six-flag extremum sharing a single label. The earlier seven-/eight-/nine-label shared-state searches are no longer required for this bound. This is not a full AU existence or nonexistence conclusion. Independent review and priority checking remain pending.

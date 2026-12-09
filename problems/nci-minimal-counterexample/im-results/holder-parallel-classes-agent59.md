# A 49,587-element unrestricted NCI losing lattice by parallel-class Hölder compression

Agent59, 2026-12-04. Author-level rigorous existential bound, independent mathematical review and scoped external priority pending. The minimum-order question in Wilhelm §9 OP1 remains open; this improves the prior [55,841-element weighted deletion construction](parallel-deletion-agent60.md), not the explicit selected-marking bound. The new mechanism is a parallel-class Hölder estimate which retains the exact local admissibility counts instead of replacing their logarithms by quadratic lower envelopes.

## 1. Lattice and invariant

Use the affine plane AG(2,47), over the prime field F_47. It has v=47²=2209 points, b=47·48=2256 lines, k=47 points per line, r=48 parallel classes each consisting of 47 pairwise disjoint lines covering V, and a unique line through every distinct pair of points.

On each line independently choose a uniform bijection with labels 0,...,46. On labels 0,...,10 use the following 17 edge-disjoint triples of [Agent35's gadget](neutral-weighted-compression-agent35.md):

    5 7 9; 2 6 9; 1 6 8; 3 4 9; 3 5 8; 0 4 10;
    2 4 8; 1 3 7; 4 6 7; 2 3 10; 1 9 10; 0 3 6;
    0 1 5; 0 2 7; 5 6 10; 0 8 9; 7 8 10.

The unused pairs are (1,2),(1,4),(2,5),(4,5). OMIT (1,2), retain the other three pairs, and append labels 11,...,19 to (1,4). The resulting h=20 proper line hyperedges intersect pairwise in at most one label. Their sum of size minus one is 17·2+3+9=46. Their local weights w(x)=d(x)-1, where d is hyperedge degree, have multiset (-1)^27,0^9,4^9,5^2, summing to 19. These assertions are also checked directly in the executable certificate.

The represented family contains empty, all singleton points, all gadget hyperedges, all lines, and V. It is intersection-closed because distinct lines meet in at most a singleton and the hyperedges on each line are linear. With reverse inclusion it is a bounded lattice. Its upper Möbius values, in that order, are 1, -1, |E|-1, 0, and v-1-(k-1)b, the last nonzero. Its order is v+(h+1)b+2=49587.

For a set of proper lattice elements, write p_x,e_E,l_L for the zero-one memberships of point, hyperedge and line elements. Every allowed principal-downset leaf satisfies, for each line L,

    l_L = sum_{E subset L} e_E - sum_{x in L} w_L(x) p_x.

For a point leaf in L, the two terms on the right are d_L(x) and d_L(x)-1; for an edge leaf in L, they are 1 and 0; for the bottom leaf they vanish; all leaves outside L give zero. The empty set also satisfies the identity, and indicators add for disjoint unions and subtract for contained differences. Thus for every attainable point trace T, the local weight S_L(T) belongs to [-1,h]. For disjoint attainable children and their union, the weights of both children and their sum must belong to [-1,h].

Take N=110,H=134. If a winning tree exists, it has a deepest node with at least N points, since the root has all v points and each leaf has at most one. That node must be a disjoint union: a contained difference cannot increase trace size above its first child's size. Both children have positive trace sizes below N. If the union size is in [N,H], we obtain a forbidden admissible single trace. Otherwise, order the disjoint child traces by sizes 1<=s<=t<N, s+t>H. We obtain a forbidden admissible pair. It therefore suffices to show positive probability of having no admissible single traces of the 25 sizes or jointly admissible pairs in the 1806 residual size profiles. For equal child sizes, counting ordered pairs is still a valid upper bound.

## 2. Parallel-class Hölder lemma (general mechanism)

Let AG(2,q) be any affine plane and r=q+1. On a given line the local probability P(x) that a fixed x-subset passes a specified local constraint equals n_x/d_x, where d_x=binom(q,x) and n_x counts passing subsets of the gadget labels. For a fixed trace T of size t, the probability of passing all lines is the product of P(x_L), by independent line labelings. Fix arbitrary real a,c and positive D. For parallel class C_i define

    g_i(T)=product_{L in C_i} P(x_L) 2^((a*x_L+c*x_L*(x_L-1))/(D*r)).

Every point lies on r lines, and every ordered distinct pair of points lies on exactly one line. Consequently the product over classes is the original probability times the constant 2^((a*r*t+c*t*(t-1))/(D*r)). Generalized Hölder for the r nonnegative factors on the finite set of all t-subsets gives

    sum_{|T|=t} product_i g_i(T)
        <= product_i (sum_{|T|=t} g_i(T)^r)^(1/r).

The r sums on the right are IDENTICAL, since each parallel class partitions V into q blocks of size q. Expand one such sum by the sizes in its disjoint blocks. It is the coefficient of z^t in

    (sum_{x=0}^q d_x P(x)^r 2^((a*x+c*x*(x-1))/D) z^x)^q.

The coefficient is no larger than evaluation at z=1, by nonnegativity. Thus the expected number of passing t-subsets is at most

    M(a,c)^q 2^(-(a*r*t+c*t*(t-1))/(D*r)),
    M(a,c)=sum_x n_x^r/d_x^(r-1) 2^((a*x+c*x*(x-1))/D).

There is no constraint that the tilt be a pointwise lower bound on a negative logarithm. This is the source of the gain over the earlier moment-polynomial estimates.

For ordered disjoint traces of sizes s,t, write x_L,y_L for their intersections and P(x,y)=n_xy/d_xy, with d_xy=binom(q,x)binom(q-x,y). Joint passing requires each of the two weights and their sum in [-1,h]. The local events remain independent ACROSS lines, but we use their exact JOINT probability within a line. Apply the same Hölder argument with

    F(x,y)=(x,y,x*(x-1),y*(y-1),x*y),
    T(s,t)=(r*s,r*t,s*(s-1),t*(t-1),s*t).

The incidence identities give sum_L F(x_L,y_L)=T(s,t), since each cross pair is in a unique line. For any five-vector a of real numbers, set M(a)=sum_{x+y<=q} n_xy^r/d_xy^(r-1) 2^(a·F(x,y)/D). The expected passing ordered pair count is at most M(a)^q 2^(-a·T(s,t)/(D*r)), using the coefficient of z^s w^t in the analogous nonnegative bivariate power, bounded by its value at (1,1). This proves the claimed general estimate. One may take the minimum over any finite set of tilts, or retain the coefficients for a stronger bound.

## 3. Exact certificate for q=47

Use D=64. The single tilt rows (a,c), and the joint tilt rows in the feature order above, are respectively

    (1656,-339), (1386,-269)
    (1057,1058,-381,-381,197), (1534,1656,-332,-341,-465).

These are merely rational trial parameters; their optimization is not a proof premise. The exact checker enumerates local admissible assignments by grouping the four distinct weights. For p labels of weight w, assigning i to the first trace and j to the second gives multiplicity binom(p,i)binom(p-i,j), updating both sizes and weight sums. Single assignments use binom(p,i). Summation over the exact allowed weight intervals gives n_x,n_xy; summation without the intervals independently verifies d_x,d_xy.

For each k=0,...,63, compute the least integer R_k with R_k^64 >= 2^(64*48+k) by integer binary search, hence R_k/2^48 >= 2^(k/64). For a term with tilt exponent m+k/64, m integral, bound it above by n^r R_k 2^m/(d^(r-1)2^48). Round each term upward to a multiple of 2^-64 and sum to get the integer Mhat with M<=Mhat/2^64. For every size profile, bound the outer exponential by flooring the global subtracted exponent (factor loss <2), and round the product upward to a multiple of 2^-64. Take the smaller of the two single or joint bounds for each profile. The exact sums of the integer ceilings are

    single 2031235466997816698
    joint  1806
    denominator 18446744073709551616.

Their sum is strictly below the denominator. The expected number of forbidden events is therefore <1. Some independent choice of line permutations has none; the deepest-node argument proves that its lattice loses unrestricted. This is an existential construction, not a deterministically selected labeling.

Run the standard-library-only [integer checker](../sims/nci_holder_agent59.py). Local replay PASS for all local counts, 25 single sizes and all 1806 residual pair profiles. All arithmetic assertions in the replay are integer-only. The analytic incidence, lattice, and Hölder arguments are explicit above. No independent review, external priority, exact global minimum, explicit selected labeling, or original-solution count increment is claimed. The strongest candidate general upper bound is now 49587; the explicit unrestricted bound 219416 and separate left-linear bound 98 are unchanged.

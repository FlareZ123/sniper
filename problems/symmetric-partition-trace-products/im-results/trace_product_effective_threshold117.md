# A computable threshold for the eventual matrix recurrence

Agent 117, 2026-12-14. This is a constructive-effectivity addendum to trace_product_eventual_recursion117.md, not a practical numerical evaluation of the threshold. In particular no unspecified oracle for the stability of the limit graphon is needed. The algorithm is astronomically expensive; it has not been executed to obtain an integer N.

## 1. Effective graphon stability from uniqueness

Use the simultaneous cut distance defined by the infimum, over measure-preserving alignments, of max_c ||W_c-U_c||_cut, with ||F||_cut=sup_{S,T}|integral_{S x T}F|. We first give a terminating algorithm that, for any rational epsilon>0, finds a rational delta>0 such that t(W)>=1/15-delta implies an alignment with sum_c ||W_c-U_c||_1<=epsilon.

Choose cylinder depth L with 2*4^(-L)<=epsilon/2 and put rho=epsilon/(6*4^(2L)). A cut distance strictly below rho suffices: after alignment, the off-diagonal depth-L cylinder rectangles contribute at most 3*4^(2L)*rho to the summed L1 norm, and the same-cylinder squares contribute at most 2*4^(-L), because both graphons have probability-vector entries. Choose a deeper finite rational step graphon V approximating U, using its pure colors between depth-L' cylinders and uniform color vectors inside each cylinder, so that 4^(-L')<=rho/8. Then delta_cut(U,V)<=rho/8.

For j=0,1,... let eta_j=rho/(8*2^j), and M_j=4^(ceil(3/eta_j^2)+1). The simultaneous weak regularity lemma gives, for every three-color graphon W, a partition into at most M_j cells such that the conditional expectation W_P satisfies max_c ||W_c-W_P,c||_cut<=eta_j. For completeness, if one residual cut norm exceeds eta_j, refine by the two witness sets. The increase of the sum of the three conditional-expectation squared L2 norms is at least eta_j^2 by orthogonality and Cauchy–Schwarz against the witness rectangle; the total energy is at most 3. Each refinement multiplies the cell count by at most 4. This proves the claimed finite bound. Telescoping the three factors of t and applying the layer-cake characterization of the cut norm to the two [0,1]-valued test functions gives |t(W)-t(W_P)|<=3 eta_j.

At step j, decide the following finite real-algebraic existence question:

    Does there exist a three-color step graphon Z with at most M_j cells,
    t(Z)>=1/15-4 eta_j and delta_cut(Z,V)>=rho/2?

This is a decidable first-order formula over real closed fields with rational coefficients, with no infinite-dimensional quantifiers. Explicitly, let the cell measures w_i>=0 sum to one, and their symmetric probability-vector entries be variables. The objective t(Z) is the corresponding cubic-entry, cubic-measure polynomial. Include zero-measure cells to pad to exactly M_j. An alignment of Z with V is described by the nonnegative overlap matrix x_ih with row sums w_i and column sums equal to V's cell measures. Every feasible overlap matrix is realizable by splitting measurable cells in an atomless space. On the common refinement, each color difference is constant on pairs of intersection cells. Its cut norm is exactly the maximum absolute sum over two subsets of these cells: for fractional subsets the objective is bilinear in their masses, and a maximum or minimum can be attained at box vertices by optimizing one set and then the other. Thus the condition delta_cut(Z,V)>=rho/2 says that for every feasible overlap matrix at least one of the finitely many color/subset-pair polynomials has absolute value >=rho/2. All conditions are polynomial inequalities; real quantifier elimination decides them exactly.

Stop at the first j with answer NO. This terminates: by compactness, counting-lemma continuity and uniqueness of the extremal graphon U, all graphons of cut distance >=3rho/8 from U have t bounded strictly below 1/15 (if this set is empty the assertion is automatic). Graphons of cut distance >=rho/2 from V belong to this set by the triangle inequality. As eta_j tends to zero, eventually the finite existence question must have answer NO, regardless of M_j.

Return delta=eta_j. If t(W)>=1/15-delta, its weak-regularity approximation Z has t(Z)>=1/15-4delta. The certified NO forces delta_cut(Z,V)<rho/2, hence delta_cut(W,U)<rho by the triangle inequality (eta_j<=rho/8 and V within rho/8). This gives the desired L1 alignment. This procedure uses only rational arithmetic and finite real quantifier elimination. It does not need a numerical modulus supplied by the flag-algebra paper.

## 2. Quantitative row extension and purification

All constants can be read from the proof of the preceding recurrence theorem. Here are conservative choices to make effectivity explicit. Let S=15*2^36 be the integer coefficient scale in verify_extension117.py, zeta=1/(64S), and epsilon=zeta/2. Run the above stability algorithm at epsilon to obtain delta.

The extension certificate has every strict leaf upper bound <=6/5-1/S, since its scaled upper coefficients and target are integers. If E_U(f)>=1/5-zeta, (3) of the recurrence proof gives C+sum g>=16/5-16zeta. Since C<=2+P and 16zeta<1/S, the four means cannot lie solely in a strict leaf; a certified local star neighborhood applies. Its analytic gap s(1/3-s)>=s/12 implies s<=192zeta. The cross contribution C<=3 and outside g sum<=2s/3 give E_U(f_t)>=1/5-144zeta for the chosen inside class. The spectral inequality then gives sum_c p_t,c^2<=2/5+432zeta, so max color mean there is <0.55 by elementary quadratic algebra. The outside wrong mass in each normalized first-digit class is <=192zeta.

For every n, the balanced construction gives
    0<=b(n)<=n(ceil(log_4 n)/5+4/135)<=n^2.
Indeed its exact partition cost w(m)<=m/5 for m>=2 and each singleton costs 4/135. Thus for n>=ceil(1/delta), every maximizing graphon has t>=1/15-delta and receives an alignment of summed L1 error <=epsilon.

The clone comparison has R_u>=R_v-2n: triangles involving both u,v account for at most n-2, changed Q terms at most (n-1)/2, and D at most 1/27. Summing and bounding Q,D gives R_u/n^2>=1/5-6/n, using b(n)<=n^2. The step-row extension using W includes all R_u/n^2 terms and additional nonnegative repeated-label terms. Replacing W by U changes it by at most epsilon. For n>=ceil(12/zeta), every row therefore meets E_U(f)>=1/5-zeta.

Assign the labels by the quantitative star conclusion. The misassigned portions of atoms have row discrepancy >=1/4-48zeta>1/5, so their total mass <=5epsilon. Each vertex class consequently differs in size from n/4 by at most 5epsilon n and differs as a measurable set from its U class in mass at most 5epsilon. Each row has wrong mass <=(48zeta+5epsilon)n<100zeta n to every outside vertex class and mean of each inside color <0.56 (use the corresponding U mean <0.55 and these mass bounds).

For an edge between distinct classes, its intended-color triangle coefficient is at least (1/2-10epsilon-400zeta)n>0.49n. Each wrong coefficient is at most 0.56*(1/2+10epsilon)n+400zeta n<0.29n, by the same third-vertex count as in the main proof. The quadratic Q directional derivative has absolute value <=4. Hence for n>=21 every maximizing cross edge is exactly pure. The effective integer
    N_cross=max(21,ceil(1/delta),ceil(12/zeta))
suffices for the pure-cross partition and internal optimality, with all class sizes within 5epsilon n of n/4.

## 3. Effective exact balancing

For n>=N_cross, the above size bounds imply |delta_i|<=n/4, so the cost identity Phi=(n/5)sum delta_i^2-(2/5)sum delta_i^3 gives Phi>=(n/10)sum delta_i^2. Since b(n)>=Phi and b(n)<=n(ceil(log_4 n)/5+4/135), we get
    sum_i delta_i^2<=2 ceil(log_4 n)+1.
Put D(n)=sqrt(2 ceil(log_4(n+1))+1)+1. It bounds all deviations before and after the add/remove-one comparisons at sizes n and n+1. As in the preceding proof, the squared-deviation change is <=3/4 when adding to a smallest child or removing from a largest. For the cubic change use |(d+h)^3-d^3|<=3D(n)^2 |h|, with total |h|=3/2. The leading n coefficient changes by only one. These give the conservative recurrence
    |Delta b(n)| <= 3n/20 + 5D(n)^2 +
      max_{n/4-D(n)<=m<=n/4+D(n)} |Delta b(m)|
for n>=N_cross, integer m>=0. Here Delta b(n)=b(n+1)-b(n).

Choose N0=max(N_cross,36000000,100). For n>=N0, D(n)^2<=12 sqrt(n) (use log_4(n+1)<=sqrt(n)), so 5D(n)^2<=n/100 and D(n)<=n/100. Therefore
    |Delta b(n)| <= 0.16 n + max_{n/5<=m<=0.26 n}|Delta b(m)|.
Strong induction gives |Delta b(n)|<=M n for n>=1 with M=(N0+1)^2, using 0<=b(n)<=n^3/15 for the finite initial range; the child argument is always smaller than n.

Choose the least positive integer k with (26/100)^k M<=1/100. Iterating the last recurrence k times for n>=5^k N0 keeps every intermediate child argument at least N0 until the last stage. Consequently
    |Delta b(n)|/n <= 0.16/(1-0.26)+0.01 < 0.23.
For n>=5^(k+1) N0, a largest and smallest child p,q in an optimal partition satisfy p-1,q>=n/5 (by the deviation bound). If p-q>=2, transferring one vertex from p to q decreases the squared-deviation sum by >=2, and the cubic-cost change has magnitude <=(12/5)D(n)^2. Thus Phi decreases by at least 2n/5-(12/5)D(n)^2>0.39n. The two internal deficit changes have total magnitude <=0.23(p+q-1)<0.12n, since p,q<=n/4+D(n)<=0.26n and D(n)^2<=n/500. This strictly improves the optimum, a contradiction.

We obtain the following fully specified terminating threshold algorithm:
    N = 5^(k+1) N0,
where the constants and the finite quantifier-elimination search defining delta are above. Rounding up to an integer is understood. The algorithm has not been run and does not give a feasible-size numerical threshold. It proves that the previously existential cutoff is effectively computable using established real-algebraic decision methods.

## 4. Consequence for exact evaluation

For each of the finitely many n<N, the literal matrix optimization is a compact rational semialgebraic problem. Its exact optimum is a real algebraic number and can in principle be computed and represented by an isolating interval and a defining polynomial by real quantifier elimination. Precompute this finite base table. For every other n the balanced recurrence gives exact evaluation by recursively calling the two neighboring quotient sizes; at any depth only two consecutive sizes occur, so memoization uses O(log n) recurrence states. In particular all a_3(n) lie in one fixed finite algebraic extension of Q (generated by the finite base values), rather than needing unbounded new algebraic extensions.

This is an effective but not practical reduction to a finite table. It does not claim that the table has been computed, that its entries are all rational, or that the arbitrary-k original problem is solved.

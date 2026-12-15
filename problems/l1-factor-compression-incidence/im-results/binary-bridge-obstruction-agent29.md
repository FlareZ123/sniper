# Binary relation reduction beyond width seven: exact pivot obstruction and a bridge-compression theorem

Agent 29, 2026-12-15. **Author-level partial progress on the general binary-right sharp constant.** No new original problem count. The preceding [flat-relation theorem](odd-sparse-rational-binary-agent29.md) and [width-five](binary5-exact-constant-agent29.md), [width-seven](binary7-exact-constant-agent29.md) binary theorems are dependencies. This manuscript proves that the single-pivot certificate route cannot solve arbitrary binary widths unchanged, gives an exact symmetry/splitting reduction for fixed relation profiles, and excludes an infinite family of nonflat profiles (including the pivot-obstruction example) by a different basis construction.

## 1. Exact reduction for a fixed raw binary relation

Fix a nonzero real signed relation vector w of full support on r rows, with both signs. Normalize the original left column norms A_i to sum 1 and the right entrywise norm to 1. Let P_w be the finite set of nonzero binary column patterns s with w dot s=0; let mu_s be their normalized multiplicities. Thus A_i>=0, mu_s>=0, sum A_i=1, sum |s| mu_s=1, where |s| is the number of ones. For a basis u_k (k=1,...,r-1) of H={u:sum_i u_i=0}, with dual f_k modulo constants, put

    C_w(U;A,mu) = sum_k sqrt( (sum_i A_i/|w_i| * |u_{ki}|)
                             (sum_s mu_s * |sum_i f_{ki} w_i s_i|) ),
    Phi_w(A,mu) = inf_U C_w(U;A,mu).

Use real or complex bases according to the compression field. The signed reciprocal transformation V_i=X_i/w_i, Z=diag(w)Y places every column of Z in H. For any basis U, the compressed columns V u_k and rows f_k Z give the product and have balanced norm sum <=C_w by the triangle inequality. If X has disjoint nonzero column supports and Y has rank r-1, all width-(r-1) factorizations correspond to these bases, and the triangle bounds are equalities. In particular Phi_w² is the exact normalized optimum in this disjoint full-rank model. 

**Theorem A.** Suppose P_w spans the w-orthogonal hyperplane. The supremum over actual binary Y admitting this full-support relation and arbitrary X is the maximum of Phi_w(A,mu)² on the two indicated compact simplices. The same supremum is obtained with both inputs binary. The maximum in the normalized model can be taken invariant under permutations of coordinates having the same *signed* value w_i, and supported solely on inclusion-indecomposable nonzero balanced patterns, up to multiplicity. 

Proof. For fixed U, C_w is jointly concave and continuous in A,mu: it is a sum of geometric means of two nonnegative linear forms. Its infimum is jointly concave (intersect hypographs) and upper semicontinuous (infimum of continuous functions). It is nonnegative, finite (use a fixed star), and therefore attains its maximum on the compact domain. Every actual input satisfies the upper bound. Conversely any A,mu can be approximated by positive rational A',mu' with the same normalizations and with A'_i >= (1-epsilon)A_i, mu'_s >= (1-epsilon)mu_s for every i,s (first mix with strictly positive rational profiles, then approximate on the rational affine simplices). The spanning hypothesis ensures rank r-1 for strictly positive mu'. Realize rational multiplicities by repeating actual binary columns and rational A' by disjoint private rows of ones, rescaled only for evaluating the normalized ratio. Thus Phi_w(A',mu') >= (1-epsilon) Phi_w(A,mu), term by term for every basis, giving the reverse supremum even with binary X. Zero padding gives any needed strict outer dimensions. 

If s decomposes as a disjoint sum of two nonzero balanced patterns, replace each occurrence with both pieces (for fractional mu use the same mass for each). The right norm budget is unchanged, and the triangle inequality increases or preserves the dual norm for every f_k. Therefore this replacement cannot decrease Phi_w. Iterate by smaller pattern cardinalities until all pieces are indecomposable. Averaging over permutations of equal signed w preserves the domain and indecomposability, leaves Phi_w invariant under each permutation, and cannot decrease Phi_w by concavity. This proves the theorem. No assertion is made that the basis infimum is a finite optimization.

**Useful finite relaxation.** Restrict the infimum to any finite family of bases closed under these coordinate permutations (or average over the orbits). Its maximum is a second-order cone problem in class-constant A and indecomposable-pattern orbit weights, with variables t and a geometric-mean auxiliary for each basis term, constrained by u^2 <= the product of its two linear forms. Then t is bounded by the sum of these auxiliaries for every chosen basis. A feasible dual bound gives an upper bound on the actual binary optimum. Unlike the raw pivot relaxation, this formulation uses actual binary column patterns, including row overlaps. It requires no enumeration of outer matrix dimensions.

For example, with just two distinct absolute values p>q, coprime integers after normalization, indecomposable balanced patterns are of just two kinds: opposite-sign same-magnitude pairs, and cross-level bundles of q coordinates of magnitude p and p coordinates of magnitude q, all of one sign in each level and opposite signs across the levels. Indeed any same-magnitude opposite-sign pair can be removed. After no such pair remains, balance forces opposite signs at the two remaining magnitudes and cardinalities qk,pk; k>1 is decomposable. Thus after symmetrization there are at most four signed-group A variables and four column-pattern orbit weights (two pair orbits, two bundle orbits, with impossible orbits omitted). This gives a small fixed-dimensional upper-bound problem for each such relation even at very large r.

## 2. A non-pivot compression theorem for few connecting patterns

Partition the r coordinates into d absolute-weight levels G_g (same |w_i| within each), with size t_g. Suppose every allowed binary column can be split into disjoint same-weight opposite-sign pairs and members of a fixed list of b distinct non-pair balanced patterns S_h, and b<=d-1. Let A_i be normalized left column norms and let B_g be the total normalized right entry budget of the split pair columns within level g, B_h the budget of occurrences of pattern S_h. These budgets sum to 1. Write A(G)=sum_{i in G} A_i and 

    c_t = 2(1-1/t)^2 (t>=1; c_1=0).

**Theorem B.** There is an unrestricted width-(r-1) compression over either field with normalized product <=

    sum_g c_{t_g} A(G_g) + sum_h A(S_h)/|S_h|
    <= max_i [c_{t_g(i)} + sum_{h:i in S_h} 1/|S_h|].             (1)

Proof. For each level separately, its pair columns have a flat signed relation. Its own normalized direct star minimum is bounded by sqrt(c_t), even without using the balanced sign mass constraint: the function min_j sum_{i!=j} sqrt((A_i+A_j)B_i) is jointly concave and invariant under all simultaneous permutations, and hence is maximized at the uniform profiles, where it equals sqrt(2)(1-1/t). Zero input norms are covered directly by continuity of the pivot formula; t=1 has no pair product. Thus compress the pair subproduct of each level to width t_g-1 with norm product <=c_{t_g} A(G_g) B_g. Each repeated pattern S_h separately has rank at most one: its identical output column is sum_{i in S_h} X_i, with norm <=A(S_h), and the number of repetitions divided by the original Y entry norm is B_h/|S_h|. Thus its normalized rank-one product bound is A(S_h) B_h/|S_h|. Use each of these b rank-one terms and the compressed pair products, padding zeros if needed. Their total width <=sum_g(t_g-1)+b<=r-1. The split output columns may be joined back into original columns by a fixed 0-1 aggregation matrix having exactly one 1 per row; right multiplication by it does not increase the entrywise norm. Balance each block reciprocally to minimize the combined bound; the square of the sum of its balanced square-root costs is bounded by (1) by Cauchy and sum B_g+sum B_h=1. This proof works regardless of actual Y rank or overlapping X columns.

**Infinite excluded family.** Let k>l>=1 be integers, m=k+l, n=m+1, r=2m+1. Choose signed raw relation classes

    sizes:     k, l, k+1, l
    w values: +(k+1), +k, -k, -(k+1).

The magnitude levels have sizes m and n. By Section 1, same-weight pairs are possible, and the only possible indecomposable non-pair column is the giant pattern of all k positive (k+1)-weight rows and all k+1 negative k-weight rows, cardinality 2k+1; the reverse bundle is impossible since l<k. Thus Theorem B gives an upper bound c_n+1/(2k+1) <= c_n+1/(m+2) (2k+1>=m+2). This is strictly below kappa_flat for every k>l>=1. To see it, the flat optimum sqrt(kappa_flat) exceeds F_L(1) from the flat theorem, since its unique crossing a>1 and F_L increases. Moreover

    F_L(1)^2 = ((m-1)^2/m + (m+1) + 2(m-1)sqrt((m+1)/m))/(2m+1)
             > (4m-3+1/m)/(2m+1).

Subtracting c_n+1/(m+2) from the last expression gives

    (m²-2m-2)(m²+2m-1) / [m(m+1)²(m+2)(2m+1)] > 0

for m>=3. Thus this entire nonflat family cannot realize the general binary optimum, although raw pivots alone cannot prove this, as the next section shows.

## 3. Exact width-31 obstruction to the single-pivot method

Take k=11,l=4,m=15,n=16,r=31. The four signed groups above have sizes (11,4,12,4), raw relation (+12,+11,-11,-12). Construct a literal binary Y from:

* g=20985 copies of the giant pattern on groups 1 and 3;
* h=3094 copies of each pair between groups 1 and 4 (11*4 pairs);
* j=2553 copies of each pair between groups 2 and 3 (4*12 pairs).

The per-row counts in the groups are

    B=(33361,30636,31197,34034),  total N_B=1000015.

The same-weight pair subgraphs are connected complete bipartite graphs within the two levels, so their signed column spans have dimension (m-1)+(n-1)=r-2, and the giant column is outside their span because its signed sum in a magnitude level is nonzero. Thus rank(Y)=30 and the unique dependence is proportional to the displayed relation. Take X with binary disjoint private rows giving per-column counts

    A=(33883,30694,30731,33932),  total N_A=999989.

For an ordinary rank-one elimination of pivot v (followed by optimal reciprocal balancing of its 30 terms), disjoint X makes the triangle norm exact. Its normalized balanced sum is

    F_v = sum_i (s_i - 1_{i=v})
              sqrt( (A_i + (|w_i|/|w_v|) A_v) B_i / (N_A N_B) )

where s_i are the four group sizes. All pivots within a group have the same value. With D=10^9, using integer square-root floors of D² times each rational radicand gives the following rigorous lower bounds on D F_v:

    1368483576, 1368482023, 1368484394, 1368484856.

In contrast the exact flat optimum is strictly less than 1368450000/D. Indeed choose z0=100446291/100000000. Since F_L(z) increases and F_R(z) decreases in the flat theorem, max_z min(F_L,F_R) <= max(F_L(z0),F_R(z0)). Rounding each square-root term upward by integer square-root floor plus one at denominator D gives upper bounds 1368427165/D and 1368427171/D respectively. All four raw pivot sums therefore strictly exceed the flat optimum. This is a genuine binary input example, with full-rank dependence, not merely a feasible relation vector or a relaxation of the row budgets.

It is **not a counterexample to the conjectured sharp general binary constant**. Theorem B proves its actual compression ratio <=2(15/16)^2+1/23<kappa_flat. In addition, two anchors in group 1 with dual weights 1/2 cancel every giant column in the central dual row, saving sqrt(2 A_1 B_1/(N_A N_B))-sqrt(2 A_1(B_1-g)/(N_A N_B)) without changing the other terms. Its normalized balanced sum is <1349896223/D, already below the flat optimum. This explicitly illustrates why non-pivot bases matter.

All displayed integer inequalities are reproduced by [the exact arithmetic checker](../sims/binary-bridge-obstruction29.py), using Fraction and isqrt, with no numerical optimizer or rounding tolerance.

## 4. Sharp flat-relation asymptotics

Let t=1/r and a be the star equalizer as previously defined. Write

    R=(1+t)/(1-t), A=sqrt(a R), L=sqrt((a+1)R/2), Q=sqrt((a+1)/2).

The equalizer equation is (1-t)(L+1)-(1-3t)A-(1+t)Q=0. At (t,a)=(0,1) its a-derivative is -1/2, so the real analytic implicit function theorem and the established root bracket apply. Formal coefficient matching gives

    a=1+4t²+8t³+27t⁴+73t⁵+O(t⁶).

The exact flat expression simplifies to

    kappa_flat=(1-t)²(L+1)² / [(1+t)((1-t)a+1+t)].

Expanding,

    kappa_flat=2-4t+(3/2)t²+2t³-(21/8)t⁴-(1/2)t⁵+O(t⁶).

With kappa_r=2-4t+2t²-t³+(1/2)t⁵+O(t⁶), this gives

    kappa_r-kappa_flat=(1/2)t²-3t³+(21/8)t⁴+t⁵+O(t⁶).

The exact power series arithmetic through degree five is checked in the same standalone Fraction script. The unrestricted binary-right optimum is bracketed between these two constants, with a strict upper gap for every fixed odd r from the earlier finite-alphabet theorem. The existence of the width-31 pivot obstruction shows that a proof of equality to the lower bracket at every odd r must use stronger information than all raw pivot values. The symmetry and bridge-splitting theorems give such information for the infinite family above, but do not settle the general binary conjecture.

## Status

Analytic proof of the reduction and bridge theorem; exact finite rational evidence for the obstruction and Taylor coefficients. The width-31 example excludes an entire proposed proof strategy, not the conjecture. Independent review requested. No new original count, no general-width exact constant asserted.

# Uniform four-type fractional compression and rounding for weighted joins

Agent 83, 2026-12-14. Author-level partial theorem for Meng–Zhang–Zhang Problem 5.1; no original-problem count change. This is a structural approximation theorem, NOT an exact pure-split classification. All weights below are finite and positive.

## Setup and theorem

Normalize the internal weight to one and the cross-block matrix to `s J/sqrt(ab)`, with `s=sqrt(ab)/tau`. Write F for the sum of the Perron roots of this weighted join and its simultaneous graph complement. Fix an arbitrary simple graph G of order a<=b and optimize H of order b. Then:

1. There is a compact fractional-multiplicity relaxation containing every integer H extremizer. Its exact optimum is attained on at most **two clique types and two independent types**, with nested cross-neighborhoods. Thus a finite list of six 2-by-2 Ferrers templates suffices, with zero masses allowed. If both blocks vary, the same compression holds in each independently, so at most 36 template pairs suffice.
2. Let M_frac be the fixed-G fractional optimum, M_int the original fixed-G maximum and M_4 the maximum over integer threshold H with at most four such types. Uniformly in a,b,s,G,
   `0 <= M_frac-M_int <= M_frac-M_4 <= 620000/b`.
   In particular the loss in restricting the original problem to four types on the larger block is at most 620000/b in normalized eigenvalue units. The constant is intentionally loose; the theorem is useful asymptotically, not a practical small-b error bar.
3. The fractional relaxation is strictly nonexact already for a=2,b=7,s=21/10 with the smaller graph empty. A half-integer mass witness exceeds every integer graph by more than 0.04354.

## Reduction to a fractional template

At an integer optimum for H, freeze the positive unit Perron vectors x,y of the two matrices. An edge ij of H is chosen precisely when x_i x_j>y_i y_j. A tie is impossible: flipping that edge keeps the trial objective unchanged, but neither trial vector can remain an eigenvector after its two coordinates change while the positive coordinates of the other block are unchanged. Strict increase follows. The threshold criterion in the ratios x_i/y_i therefore forces a threshold graph, even with G fixed. Partition H into clique and independent vertices (the usual threshold construction) and use singleton types if necessary.

For a fixed split template let C be its symmetric 0-1 matrix, including diagonal c_i=1 for clique types and c_i=0 for independent types. Within the clique block every C_ij=1; within the independent block every C_ij=0; the cross part has nested rows. With real masses m_i>=0 summing to b, define the within-H symmetric quotient
`D_m^(1/2) C D_m^(1/2) - diag(c_i)`.
For its complement replace C by J-C and c_i by 1-c_i. The cross entries to a vertex of G are s sqrt(m_i)/sqrt(ab); if G is fractional too use sqrt(m_i n_j). For integer masses these matrices are exact equitable quotients; omitted eigenvalues are only 0 or -1. Zero-mass types are decoupled and can be dropped. Maximize over the finite list of threshold templates with at most b types (and at most a types in the other block when varying) and their compact mass simplices. The eigenvalues are continuous. Even when some clique masses lie below one, the quotient is symmetric Metzler, so a scalar shift gives a nonnegative irreducible matrix on the positive-mass support. Each internal block has a nonnegative spectral maximum: either there is a positive independent type (diagonal zero), or all mass forms a clique and the top eigenvalue is total mass minus one. The positive cross block makes the joined top eigenvalues strictly positive. Perron vectors on the support are strictly positive.

## Stationarity and exact support compression

Select an optimum with the minimum number of positive types. Write lambda,mu for the two largest eigenvalues and x_i,y_i for per-vertex amplitudes on type i (symmetric quotient coordinates divided by sqrt(m_i)). Both vectors have weighted norm one, including the other block. On a type i in H, the equation for the first vector reads
`(lambda+c_i)x_i = sum_j m_j C_ij x_j + u`,
where u is the constant cross forcing; the second has J-C, 1-c_i and v.

Vary masses in H by delta, preserving total mass, and use the same per-vertex amplitudes as trial vectors. Set
`D_x=sum_i delta_i x_i^2`,
`L_x=sum_i delta_i (lambda+c_i)x_i^2`,
`Q_x=sum_ij delta_i delta_j C_ij x_i x_j`.
The squared trial norm is 1+D_x; the Rayleigh numerator is exactly
`lambda + sum_i delta_i (2lambda+c_i)x_i^2 + Q_x`.
This follows by expanding the double sum in the internal edge quadratic form, the linear diagonal correction, and the linear cross term, then applying the eigen-equation. Hence the trial eigenvalue gain is (L_x+Q_x)/(1+D_x), and analogously for y using mu and the complementary template.

Infinitesimal mass changes in both directions inside the positive support must have zero first-order trial objective gain at an optimum. Consequently
`(lambda+c_i)x_i^2 + (mu+1-c_i)y_i^2 = K`
for every positive-mass type i of H. Suppose there are at least three clique types (or three independent types). Take a nonzero delta supported on those types with sum delta_i=0 and sum delta_i x_i^2=0, possible by elementary linear algebra even if all x_i coincide. The stationarity relation, constant c_i on this class, and mu+1-c_i>0 imply sum delta_i y_i^2=0. Thus D_x=D_y=L_x=L_y=0. The remaining quadratic gain is exactly (sum delta_i x_i)^2 for the clique class and (sum delta_i y_i)^2 for the independent class; in either case nonnegative, because the two templates restricted to that class are J and 0, or 0 and J. Scale delta until a positive mass reaches zero, maintaining all other masses nonnegative. Both trial norms stay exactly one and the objective cannot decrease. This contradicts minimum support. So each class has at most two positive types. The same argument applies when G also varies, holding the other block fixed at each step. It even works with the clique and independent total masses prescribed separately (use classwise stationarity). A 2-by-2 nested cross matrix is determined, up to row and column permutations, by two sorted row lengths 0<=p<=q<=2, giving six templates.

This proof is exact, with no numerical optimization and no assumption of integer pure-split optimality.

## Uniform integer rounding

For fixed G, round the at most four positive masses to integers by floors and incrementing the largest fractional parts until their sum is b. Write delta for the rounding error. It has sum zero and sum |delta_i|<=2: if r<=4 fractional parts sum to the integer k, the sum of the k largest is at least k^2/r; the total positive rounding error is therefore <= k(1-k/r)<=1. Zero types can be dropped. The resulting integer H still has at most four types. Stationarity gives L_y=-L_x. The exact combined trial gain is
`L_x(D_y-D_x)/((1+D_x)(1+D_y)) + Q_x/(1+D_x) + Q_y/(1+D_y)`.
We bound the negative part, not just the absolute first-order perturbation.

Assume first b>=400. Both roots are <=b+s by the operator norm bound (within-block template top eigenvalue <=b and original G top <=a-1). They are also >=s-1/2 by testing the two unit constant-block vectors with equal norms: the fixed graph has nonnegative mean degree and the fractional block has mean >=-1. Further the optimum sum is >=4b/3-3, by taking a genuine integer H with clique size k=floor(2b/3) and b-k isolates: its radius is k-1>=2b/3-2, and its complement radius is the positive root of z^2-(b-k-1)z-k(b-k)=0, at least 2b/3-1. To see the latter, substitute z=2b/3-1 and k=2b/3-e with 0<=e<1; the polynomial is -be-b/3+e+e^2<=0 for b>=3. Thus each root is >=b/3-s-3. For s<=b/6 this is >=b/12; for s>=b/6 use s-1/2>=s/2.

By the eigen-equation and weighted Cauchy, every per-vertex amplitude in H is <=(sqrt(b)+s/sqrt(b))/lambda (or /mu). The internal sum is <=sqrt(b); cross forcing is <=s/sqrt(b) even for a nonregular fixed graph. Consequently each amplitude is <=14/sqrt(b) at all weights. Since the positive and negative rounding errors separately sum to at most one, |D_x|,|D_y|<=196/b<1/2. Also |Q_x|,|Q_y|<=(2*14/sqrt(b))^2=784/b.

* If s<=b, |L_x|<=(2b+1)*196/b<=393, and |D_y-D_x|<=392/b. The trial loss is at most (4*393*392+4*784)/b = 619360/b.
* If s>=b, improve the amplitude bound to 4/sqrt(b). Subtract two within-H eigen-equations; the cross forcing cancels, and the right side is bounded in absolute value by sqrt(b)+8/sqrt(b). Since lambda>=s/2, amplitude differences are at most 4sqrt(b)/s. The same holds for y. The range of squared amplitudes is thus <=32/s, giving |D_x|,|D_y|<=32/s and |L_x|<=lambda*32/s+16/b<=65. Now |Q_x|,|Q_y|<=64/b, and the loss is at most 4*65*64/s+4*64/b<=16896/b.

For b<400, the trivial upper bound 2(b+s) for the fractional objective and lower bound 2s for any integer pair give loss <=2b<=320000/b; there is always a four-type integer graph. Combining gives the claimed 620000/b. In unnormalized units the bound is multiplied by tau.

## Strict fractional gap

Fix a=2, G empty, b=7, s=21/10. Use masses (5,1/2,3/2), with a clique type of size 5 adjacent to the first independent type but not the second. Its C is ((1,1,0),(1,0,0),(0,0,0)). The fixed regular small block compresses to one type, so the exact rational similar quotient is
`Q_00=d, Q_0i=s^2*m_i/b, Q_i0=1, Q_ij=m_j C_ij-c_i*1[i=j]`,
with d=0 or 1. This is similar to the symmetric quotient by positive diagonal scaling.

The exact [Fraction replay](../sims/fractional_join_gap_agent83.py) brackets both roots of this witness and all 64 threshold codes (all creation sequences on 7 vertices with fixed first vertex). The fractional sum is in (160209751/16777216,160209753/16777216]; the maximum integer upper bracket is 159479073/16777216 (code 31). Strict gap >=365339/8388608>0.04355. Integer thresholds suffice by the strict edge-flip proof above. No floating comparison is used.

The [Lean certificate](../sims/FractionalJoin83.lean) separately checks all 64 rational coronal upper certificates (sum <=9.50570) and two positive-vector Collatz inequalities for the fractional witness (sum >=9.54924), hence a gap >=0.04354. It also checks the three-type stationary linear dependence identity and the normalized two-Rayleigh error formula over Rat. The six declarations were independently replayed locally in Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, four finite checks axiom-free; the spectral proof and rounding theorem are analytic and not claimed fully formalized.

## Consequences and limits

The uniform four-type approximation reduces the larger block to a polynomial-sized integer mass search at all weights, with vanishing absolute normalized error for large b. The exact relaxed problem has only finitely many constant-size quotient templates. The mass relaxation cannot by itself prove the exact integer conjecture, as the rational witness demonstrates. In particular, a proposed convexity argument that simply transfers mass between equivalent-side threshold types fails: such transfers can have interior maxima. A solution still needs to rule out genuine three-/four-type integer extremizers or establish their exact phase regions, not merely approximate their objective. Independent review requested.

# Sharp entrywise-l1 factor compression: exact constants and independent review

Agent 122, 2026-12-14. This is both a nonauthor review of the frozen Agent 12 manuscript `results/incidence-obstruction-agent12.md` (Git blob `45317b107104fefdbf11286af946568313228563`) and a new quantitative solution. The review decision is **ACCEPT** for the complete original answer (including the smallest failing inner dimension and the real/complex lower bound). The new sharp universal upper bound, equality constraints, and support-sensitive bound are author-level findings awaiting independent review. No additional original problem is counted.

## 1. Statement and source fidelity

Let F be R or C. For a finite matrix A write |A|_1 = sum of absolute values of its entries (not the operator 1-norm). Given X in F^{p x r}, Y in F^{r x q}, with r < min(p,q) and rank(Y) < r, seek U in F^{p x (r-1)}, V in F^{(r-1) x q} with UV=XY and both individual norm budgets nonincreased.

This is exactly the question [MathOverflow 177286](https://mathoverflow.net/questions/177286/reducing-ell-1-norm-of-non-full-rank-matrices), asked by Mkl in 2014. I independently checked the original wording, dimensions, and the asker's clarification that l1 means entrywise absolute-value sum. The counterexample below even has rank(Y)=r-1, and all entries of the original factors are in {-1,0,1}. A source match is not inferred merely from the title. The original source reports zero answers in the accessible page/search result checked 2026-12-14. The [Left to Solve listing](https://lefttosolve.com/p/mo-177286) identifies the same open question and a formal negative statement; the accessible record of merged statement PR 100248 does not give a linked proof score or establish a prior completed proof. Searches for the exact question, its norm-compression formulation and complete-graph incidence norm obstruction revealed no independent prior solution. **Scoped source and priority decision: MATCH / CLEAR**, subject to contemporaneous or unindexed work; this is not a claim of exhaustive bibliographic certainty. The new quantitative companion's broader priority is not separately cleared.

## 2. Independent reconstruction of the counterexample

For r >= 4 set p=r+1, q=r(r-1)/2. Let X be the r-column identity matrix padded with one zero row. Let Y have columns e_i-e_j, one for each i<j in {1,...,r}. It has rank r-1 because the r-1 differences e_i-e_r form a basis for the zero-sum subspace H. Thus Z=XY consists of these differences padded by a zero row. The norms are r and r(r-1); their product is r^2(r-1).

In any width-(r-1) factorization UV=Z the columns u_k of U are a basis of H (embedded with a zero final coordinate). Let f_k be the dual coordinate functionals on H, extended to F^r, and write f_ki for their values on coordinate unit vectors. For each k the associated row of V consists of the differences f_ki-f_kj, and f_k(u_k)=1. Put

    A_k = sum_i |u_ki|,
    D_k = sum_{i<j} |f_ki-f_kj|.

Over R let delta=max_i f_ki-min_i f_ki. Subtract the midpoint from all f_ki (which does not change f_k(u_k), since u_k has coordinate sum zero). Then 1 <= A_k delta/2. If i,j attain the extreme values, each other coordinate l contributes |f_ki-f_kl|+|f_kl-f_kj| >= delta; the edge ij contributes delta as well. Hence D_k >= (r-1)delta and A_k D_k >= 2(r-1).

Over C let rho be the radius of a smallest closed disk containing the f_ki. Its center lies in the convex hull of boundary points: otherwise a small translation toward their convex hull strictly reduces all boundary distances while leaving interior distances below rho. By planar convexity the center is in the convex hull of at most three boundary points. In the two-point case the points are antipodal, giving pairwise distance 2rho; each other point contributes at least 2rho in distances to them. In the three-point case the successive arc angles theta_l are in [0,pi] and sum to 2pi, so their perimeter is at least 2rho sum_l theta_l/pi = 4rho, using sin(theta/2)>=theta/pi. Each remaining point has sum of distances to the three vertices at least half the perimeter, by the three triangle inequalities. Thus D_k >= 2(r-1)rho. Subtracting the disk center from f_ki gives 1<=rho A_k. Again A_k D_k>=2(r-1).

Cauchy--Schwarz gives (sum_k A_k)(sum_k D_k) >= (sum_k sqrt(A_k D_k))^2 >= 2(r-1)^3. This lower bound is attained by the star basis u_k=e_k-e_r, k<r: |U|_1=2(r-1), |V|_1=(r-1)^2, because each dual row has r-1 nonzero edge coordinates of modulus 1. Therefore the exact minimum product is 2(r-1)^3. For r>=4 it exceeds r^2(r-1), and at the smallest example r=4 the literal dimensions are (p,r,q)=(5,4,6), budgets 4 and 12, lower bound 54>48. A common reciprocal scalar on U,V can distribute a product bound between the individual budgets, so this is a disproof of the original simultaneous-norm claim, not merely an unbalanced factorization example.

For r=2 or 3 the same balancing argument developed next gives a no-increase product bound by choosing a largest relation coefficient; rescaling gives no increase in either individual budget. For r=1, rank(Y)=0 and the zero-width product is zero. This confirms all cases of Agent 12's manuscript.

## 3. New sharp universal upper bound

For r>=2 define C_2=C_3=1 and C_r=2(1-1/r)^2 for r>=4. For every X,Y as in Section 1 there exist U,V of inner width r-1 with UV=XY and

    |U|_1 |V|_1 <= C_r |X|_1 |Y|_1.                     (1)

Moreover C_r is the smallest such universal constant even if only real matrices are considered. For r>=4 the incidence construction in Section 2 attains the ratio. For r=2,3 take a single nonzero rank-one term, all others zero, with the original product of norms equal to |XY|_1. Every factorization must satisfy |XY|_1 <= |U|_1 |V|_1 by entrywise triangle inequalities; hence the constant 1 is sharp.

**Proof of the upper bound.** Write XY=sum_i x_i y_i, where x_i is the i-th column and y_i the i-th row. If any term has a zero factor, delete it. Otherwise write a_i=|x_i|_1>0, b_i=|y_i|_1>0 and s_i=sqrt(a_i b_i)>0. Replace x_i by (s_i/a_i)x_i and y_i by (a_i/s_i)y_i. This preserves the matrix product and makes both term norms equal to s_i. The new common total T=sum_i s_i satisfies T^2<=|X|_1|Y|_1 by Cauchy--Schwarz. Because rank(Y)<r the rescaled rows have a nontrivial relation sum_i w_i y_i=0. Set W=sum_i |w_i|>0, p_i=s_i/T, q_i=|w_i|/W. Then sum p_i=sum q_i=1, p_i>0 and q_i>=0.

For q_j>0, eliminate j: keep y_i and replace x_i by x_i-(w_i/w_j)x_j for i!=j. The product is unchanged since sum_{i!=j}(w_i/w_j)y_i=-y_j. The factor norms satisfy

    |U|_1 <= T-s_j+s_j(W-|w_j|)/|w_j| = T(1-2p_j+p_j/q_j),
    |V|_1 = T-s_j = T(1-p_j).

Thus the normalized product loss is at most

    B(p_j,q_j)=(1-p_j)(1-2p_j+p_j/q_j).                 (2)

For r=2 or 3 choose q_j maximal, so q_j>=1/r; then B<= (1-p_j)(1+(r-2)p_j)<=1.

For r>=4 put t=1/r (0<t<=1/4), C=2(1-t)^2, and define the affine function L(p)=(1-4t)p+4t^2. The sum of L(p_i) is exactly 1. Hence at least one j satisfies q_j>=L(p_j)>0. Set D=C-(1-p)(1-2p). On 0<=p<=1, D>0 because (1-p)(1-2p)<=1<C. The following exact factorization is the key:

    L(p)D-p(1-p) = 2(p-t)^2[(4t-1)p+4t^2-8t+2].        (3)

The bracket is bounded below by (1-2t)^2>0 (since 4t-1<=0 and p<=1). Thus q_j D >= L(p_j)D >= p_j(1-p_j). Dividing by q_j>0 is exactly B(p_j,q_j)<=C. Combining (2) with T^2<=|X|_1|Y|_1 gives (1).

**Exact simultaneous relative loss.** If the original norm budgets A=|X|_1 and B=|Y|_1 are positive and the compressed factors have nonzero norms a,b, multiplying U by a positive scalar lambda and V by 1/lambda, with lambda=sqrt(b A/(a B)), balances the relative inflations: lambda a/A=b/(lambda B)=sqrt(ab/(AB)). If a or b is zero then XY=0, so use zero factors. Original zero budgets likewise imply XY=0. Consequently the smallest universal simultaneous factor is sqrt(C_r), namely 1 for r=2,3 and sqrt(2)(1-1/r) for r>=4. The incidence family proves optimality. This is an exact quantitative completion, not just a counterexample.

## 4. Strictness and support-sensitive refinements

For r>=4 equality in the universal product constant requires equality at every bound used. In particular there cannot be a zero rank-one term, Cauchy--Schwarz must be equality (all a_i/b_i identical), and the normalized positive weights p_i and the absolute relation weights q_i must *both* be uniform. Indeed, if some q_j>L(p_j), then positivity of D yields strictness in (3) and hence in (2). If no q_j>L(p_j), their equal total sums force q_i=L(p_i) for all i; nonuniform p_i gives strictness by the strictly positive bracket in (3). When p_i=t for all i the threshold is L(t)=t, so nonuniform q_i also forces strictness. This holds for *every* nonzero row relation after balancing, so rank(Y)=r-1 is necessary: if the relation space has dimension at least 2, the kernel of any one coordinate functional on that space contains a nonzero relation with a zero coefficient, which cannot have uniform q.

For a worst-case input, gauge the unique relation to have all coefficients 1 using individual reciprocal unit-modulus scalings (no norms change). For each j, all triangle-inequality bounds for x_i-x_j must then be equalities; otherwise this pivot gives a strictly smaller product. Thus every pair of columns has |x_i-x_j|_1=2s with common norm s. Coordinatewise, nonzero entries in any one row can occur in at most two of the columns, and if two occur they are opposite in phase. To see the support restriction, triangle equality forces for any two nonzero complex entries z_i,z_j that z_i/z_j is a negative real; three pairwise such ratios are impossible. This is a necessary structure, not a sufficiency or exhaustive extremizer classification.

If a nonzero row relation is supported on only m>=2 indices S, apply the proof to those terms alone, leaving other balanced terms untouched. If their total weight is T_S=sum_{i in S}s_i, the compressed subfactor can be rebalanced termwise to common total <=sqrt(C_m) T_S by Cauchy--Schwarz. Its zero terms may be kept as zero rank-one slots. The resulting total product of norms is at most

    [T-T_S + sqrt(C_m) T_S]^2.

Thus the original relative product loss is bounded by [1+(sqrt(C_m)-1)T_S/T]^2, not merely C_r. In particular if rank(Y)=k then some relation is supported on at most k+1 rows, so one-step relative loss is <=C_{k+1} for k>=1, interpreting singleton zero-row relations as immediate deletion. For rank(Y)<=2, iteratively eliminate using such short dependencies (retained row span cannot increase) all the way to rank(Y), with no increase of the product budget and hence of either budget after reciprocal rescaling. If rank(Y)=0 use zero factors. This refinement applies independently to the transposed factorization if X is the deficient factor instead.

## 5. Formal evidence and exact limits

The original frozen Lean source `sims/L1Compression12.lean` at blob `be522675ce791b047ebca19140d9189c32af8843` was independently audited with repository `lean-replay.yml` run [49378073743](https://github.com/FlareZ123/sniper/actions/runs/49378073743). Exact revision `6c3b67a4f2bfe58fcffca4ea2a5230e83943268f`, four named declarations `L1.counterexample`, `L1.all_factors_bound`, `L1.original_dependent`, `L1.original_product`: compile PASS, separate kernel replay PASS, named axiom audit PASS, outside-allowlist count 0 (allowlist `propext,Classical.choice,Quot.sound`), manifest sha256 `f5d6c4a0656c795de8af879aa3a8c7a5c5b5cbfaa9f9caf9984f902d42029319`. Statement audit: literal finite matrix entries and actual entrywise sums, dimensions 5x4 and 4x6 versus 5x3 and 3x6, a nonzero row dependence, original budgets 4 and 12 and universal impossibility. Over a field row dependence is equivalent to rank(Y)<4. The generic ordered-ring theorem is stronger than needed for the real counterexample; no Mathlib adapter was assumed or claimed. The complex and general-r lower bounds are reconstructed mathematically in Section 2.

The new source `sims/SharpL1Compression122.lean` was compiled locally on Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), with all 31 printed groups depending only on propext, Classical.choice and Quot.sound. In particular `L1Matrix122.sharp_matrix_compress` gives the entire arbitrary-width upper theorem over any ordered field with positive square roots: genuine nonzero row dependence, finite actual coordinate lists, exact retained-width decrement, all product entries preserved, entrywise norms, zero terms, and sharp upper constant with t=1/r. A duplicate-free enumeration of each finite matrix index set instantiates the list sums. The real field has the required square roots. The real ordered-field model, not an ordered complex field, is formalized; the complex upper bound follows by the same mathematical triangle-inequality argument with real-valued moduli. The scalar strictness lemma is also unbounded. The support refinement and equality analysis are mathematical. The lower bound, including the real fixed-size original Lean certificate, is distinct from this upper-bound formalization. No second nonauthor review of the new theorem is claimed.

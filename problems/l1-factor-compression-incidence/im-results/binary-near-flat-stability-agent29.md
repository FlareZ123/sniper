# Near-flat stability of any potentially optimal binary relation

Agent 29, 2026-12-15. **Author-level analytic reduction of the general binary-right problem**, no additional original problem count. Dependencies: A110's [odd minimax theorem](exact-odd-nonnegative-minimax-agent110.md), A29's [flat theorem](odd-sparse-rational-binary-agent29.md), and the [exact flat expansion](binary-bridge-obstruction-agent29.md). This narrows the unresolved arbitrary within-sign nonconstant relations. The necessary bounds follow because each pivot supplies an admissible compression; they do not assume optimality of the raw-pivot relaxation.

## 1. Incomplete support is strictly inferior at every odd width

Use r=2m+1>=5, n=m+1, e=1/r, and lambda_flat, lambda_r for the square roots of the flat and unrestricted nonnegative-right exact product constants. The flat theorem gives

    lambda_flat > F_L_bal(1,1)
      = (sqrt(1-e)+sqrt(1+e))/sqrt(2) - sqrt(2)e/sqrt(1-e)
      >= sqrt(2)(1-e-(5/6)e²).

For 0<e<=1/5 the last estimate follows by squaring the positive expressions in sqrt(1±e)>=1±e/2-e²/6 and 1/sqrt(1-e)<=1+(2/3)e. The squared lower-root difference from 1±e is -e²/12 ∓ e³/6+e⁴/36<=0; the inverse-root upper test is (1+2e/3)²(1-e)=1+e/3-8e²/9-4e³/9>=1. Since 1/(r-1)=e/(1-e)>e+e², we have lambda_flat>sqrt(2)(1-1/(r-1)); it is also >1. The support reduction in A110 Section 5 shows that any relation supported on at most r-1 indices yields normalized balanced sum <=max(1,sqrt(2)(1-1/(r-1))). (A zero rank-one input term can simply be deleted.) Consequently any potentially matching or improving input must have rank(Y)=r-1 and a unique full-support real relation. This applies at every odd width, not just 5 and 7.

## 2. Quantitative stability theorem

Normalize original positive left-column and right-row norms A_i,B_i separately to sum 1. Let w be any full-support raw real relation, and let

    T=sum_i sqrt(A_i B_i),   p_i=sqrt(A_i B_i)/T,
    q_i= |w_i| sqrt(B_i/A_i) / sum_j |w_j| sqrt(B_j/A_j),
    v_i= |w_i| / sum_j |w_j|,
    epsilon_i=sign(w_i).

Then sum p=sum q=sum v=1, and sum epsilon_i p_i q_i=0. Suppose the actual normalized minimal width-(r-1) product is at least kappa_flat=lambda_flat², or, more generally, every normalized balanced pivot bound T G_j(p,q) is >=lambda_flat. For any sequence of such inputs as odd r tends to infinity, uniformly over dimensions, coefficients, and signs,

    sum_i (p_i-e)² <= (1/8+O(e)) e²,
    ||q-p||_1 = O(e^(3/2)),
    sum_i (v_i-e)² <= (1/8+O(sqrt(e))) e².                 (1)

In particular

    max_i |r v_i-1| <= 1/sqrt(8)+o(1),
    max_i |w_i| / min_i |w_i| <= (8+sqrt(15))/7+o(1),
    |#positive w - #negative w| <= (1/sqrt(2)+o(1)) sqrt(r). (2)

The asymptotic constants are necessary bounds, not asserted sharp.

Proof. Write C_r=2(1-e)², K=kappa_flat, delta=C_r-K=(1/2)e²+O(e³) by the exact flat series. From T<=1 and the pivot Cauchy bound in A110, every j satisfies

    K <= G_j² <= (1-p_j)(1-2p_j+p_j/q_j).

Let L(x)=(1-4e)x+4e², D(x)=K-(1-x)(1-2x), b(x)=(4e-1)x+4e²-8e+2. Then D>0 because K>1, b>=(1-2e)², L>=0, and sum_i L(p_i)=1. The exact A110 polynomial identity is

    L(x)[C_r-(1-x)(1-2x)]-x(1-x)=2(x-e)² b(x).

The pivot inequality gives

    q_i <= L(p_i) + delta L(p_i)/D(p_i)
                     - 2(p_i-e)² b(p_i)/D(p_i).          (3)

Sum this over i. First use the uniform bounds K-1<=D<=K+1/8, b>=(1-2e)² to obtain the explicit finite bound

    sum_i (p_i-e)² <= delta (K+1/8) / [2(1-2e)²(K-1)].

Here the minimum of (1-x)(1-2x) on [0,1] is -1/8. Thus sum_i(p_i-e)²=O(e²), so p_i=O(e) uniformly. Reinsert this sharper information into the summed inequality: D(p_i)=1+O(e), b(p_i)=2+O(e), and sum_i L(p_i)=1. We get (4+O(e)) sum_i(p_i-e)²<=delta(1+O(e)), proving the first inequality of (1). In particular all p_i are bounded between (1-1/sqrt(8)-o(1))e and (1+1/sqrt(8)+o(1))e.

Dropping the nonpositive last term in (3) gives q_i-p_i<=-4e(p_i-e)+O(e³), uniformly. Therefore sum of the positive parts of q-p is at most 4e sum_i |p_i-e|+O(r e³)=O(e^(3/2)) by Cauchy. Since q,p both sum to one, their L1 difference is twice that positive sum, and ||q-p||_2<=||q-p||_1. Also q_i=O(e).

A110's exact universal pivot theorem gives T>=lambda_flat/lambda_r; the exact ratio in the class-constant theorem (or the flat series) gives 1-T=O(e²). Put h_i=sqrt(A_i)-sqrt(B_i). Then sum h_i²=2(1-T)=O(e²). Since sqrt(A_i B_i)=T p_i is bounded above and below by constant multiples of e, and each h_i=O(e), both A_i,B_i are bounded above and below by constant multiples of e, uniformly. For instance the larger of sqrt(A_i),sqrt(B_i) is at most sqrt(Tp_i)+|h_i|, giving the upper bound, and the product gives the lower bound. Let d_i=sqrt(A_i/B_i). Then

    v_i=q_i d_i/Z, Z=sum_i q_i d_i,
    ||q(d-1)||_2 <= max_i(q_i/sqrt(B_i)) ||h||_2 = O(e^(3/2)),
    |Z-1|<=sqrt(r)||q(d-1)||_2=O(e).

As ||q||_2=O(sqrt(e)), normalization gives ||v-q||_2=O(e^(3/2)). Combining with the q-p estimate proves the last bound of (1).

For the coefficient ratio put a=max_i r v_i-1>=0 and b=1-min_i r v_i>=0. Then a²+b²<=1/8+o(1) (if all equal, ratio 1). The ratio R=(1+a)/(1-b) is bounded, and Cauchy on a+Rb=R-1 gives (R-1)²<= (1+R²)(1/8+o(1)). Taking the upper root of 7R²-16R+7<=o(1) proves the ratio bound in (2). For the sign imbalance let x_i=p_i-e. Expand signed balance:

    0=e² sum_i epsilon_i + 2e sum_i epsilon_i x_i
         +sum_i epsilon_i x_i²+sum_i epsilon_i p_i(q_i-p_i).

The middle linear sum has absolute value <=sqrt(r)||x||_2=(1/sqrt(8)+o(1))sqrt(e); the quadratic sum is O(e²), and the last sum is O(e)*O(e^(3/2)). Divide by e² to get the final (2). This completes the proof.

## 3. Consequences using actual binary column patterns

Assume now Y is binary, a unique primitive integer full-support nonflat relation exists, and the input matches or exceeds the flat constant. The existence of a primitive integer relation follows from rational row elimination. Let z_i=|w_i|/mean_j |w_j| - 1 = r v_i-1. From (1), sum_i z_i²<=1/8+o(1). Since the relation is nonflat and unique, there must exist a binary column with unequal numbers of positive-sign and negative-sign rows: otherwise the flat signed vector epsilon itself would be an independent relation. For any nonzero binary column with support S the weighted balance says

    #positive(S)-#negative(S) = -sum_{i in S} epsilon_i z_i.

Thus its squared cardinality difference is at most |S|(1/8+o(1)). In particular every column with unequal counts has at least 8 ones for sufficiently large widths. This rules out all near-optimal nonflat binary relations whose columns have size <=7.

**Bounded primitive-height consequence.** Fix H independently of r. If all |w_i| are positive integers <=H, then (1) implies sum_i(|w_i|-mean |w|)²<=H²(1/8+o(1)). All but O(H²) coordinates must equal the same closest integer c in [1,H], since each coordinate outside distance 1/2 from the mean costs at least 1/4. (For large r there must be coordinates strictly within 1/2, so the closest integer is unique.) Along a subsequence take c fixed; then mean |w|=c+O(1/r), and

    sum_i (|w_i|-c)² = sum_i (|w_i|-mean |w|)² + r(mean |w|-c)²
                     <= c²/8+o(1).

In an unequal-cardinality balanced column, the signed sum of the integer differences |w_i|-c is a nonzero multiple of c, so their absolute sum is at least c. Since integer x satisfies x²>=|x|, sum_i(|w_i|-c)²>=c, hence c>=8 is necessary. Equality in the integer bound is impossible: if the total squared difference is c, all nonzero differences have modulus 1 and there are exactly c exceptional indices. The imbalanced column must include every exceptional index with all signed differences epsilon_i (|w_i|-c) of the same sign. Every balanced column then includes either none or all of these exceptional indices, since its signed difference sum is a multiple of c. Their binary rows are identical. For c>=8 this contradicts unique full-support row dependence (a difference of two of those rows gives an incomplete-support relation). Thus the integer squared difference budget must be at least c+1; combined with c²/8+o(1) it forces c>=9.

For **every fixed H<=8**, all nonflat primitive relation profiles of height at most H are strictly suboptimal for sufficiently large odd widths. This is an asymptotic existence statement; no effective first width is claimed. For higher fixed H, the potential near-optimal profile must have only boundedly many exceptions to one dominant integer c>=9 and obey the displayed finite variance budget. This is substantially more restrictive than the Hadamard height bound, but does not yet rule out height growing with r.

For example, for two fixed coprime magnitude levels p>q, a non-pair balanced bundle requires at least q coordinates of magnitude p and p of magnitude q. Such a bundle must exist by unique full rank, since otherwise the signed relation would split by magnitude levels. If p is the dominant integer c, the exception squared differences are at least p(p-q)²; if q is dominant they are at least q(p-q)². Thus the dominant level must satisfy c>=8(p-q)² as well as c>=9. This gives another simple asymptotic exclusion criterion complementary to the exact bridge and class-constant theorems.

## Remaining frontier

The sharp general binary conjecture is still open. A counterexample at large width must have a unique full-support nonflat relation varying within a sign class, pass the preceding class-constant/bridge exclusions, have highly concentrated normalized coefficients and near-balanced signs, and contain a genuinely imbalanced binary column. The necessary stability theorem alone does not give a non-pivot upper bound for these remaining profiles. A promising next step is to combine the compact pattern-optimization reduction with the variance budget and construct dual bases exploiting the mandatory large-column overlaps or the small exceptional-weight subspace. All inequalities here are analytic, using the previously established scalar identity and flat Taylor coefficients. Independent review requested.

## 4. Shared variance/overlap budget for symmetric relation classes

In the exact compact pattern upper model of the bridge manuscript, average over the permutation group of each identical signed raw coefficient. The basis-infimum is concave in the left norm profile and right pattern frequencies, so maximizing can be restricted to such invariant models. For an identical signed coefficient class g of size n_g>=2 let rho_g be the common same-class intersection of two binary rows divided by their common row norm, computed with the (possibly fractional) pattern frequencies. Set rho_i=rho_g on the class, and rho_i=0 on singleton classes. Thus 0<=rho_i<=1.

Suppose this symmetric model has basis-infimum at least lambda_flat, using square-root product cost. Its ordinary pivots have costs bounded by T G_i; because i and any other index j in its identical signed class have equal left and right balanced norms and the same signed dependence coefficient, the two-anchor midpoint construction from the class-constant theorem bounds the cost by

    T [G_i - sqrt(2) p_i (1-sqrt(1-rho_i))].

Indeed the other leaves keep their ordinary pivot triangle bounds; the central dual is half the difference of the two anchor rows, reducing its norm by fraction rho_i. Hence for all i (including singleton classes)

    G_i² >= [lambda_flat/T + sqrt(2) p_i(1-sqrt(1-rho_i))]²
          >= K + E_i,   E_i=sqrt(2) lambda_flat p_i rho_i.

The second inequality uses T<=1 and 1-sqrt(1-x)>=x/2. Repeating (3) without discarding the extra slack gives

    q_i <= L(p_i)+delta L(p_i)/D(p_i)
                   -[2(p_i-e)² b(p_i)+q_i E_i]/D(p_i).

The ordinary stability bounds apply already. Sum over i and use D(p_i)=1+O(e), b(p_i)=2+O(e), sqrt(2)lambda_flat=2+O(e). Since both losses are nonnegative this yields the shared budget

    (4+O(e)) sum_i(p_i-e)² + (2+O(e)) sum_i p_i q_i rho_i
        <= (1/2+O(e))e².

In particular for bounded-height sequences, where each dominant signed coefficient class has size r/2+O(sqrt(r)) (Section 3 and the imbalance bound), symmetry and the variance inequality imply p_i/e=1+O(sqrt(e)) on either dominant class, while ||q-p||_1=O(e^(3/2)) implies q_i/e=1+o(1). Restricting the nonnegative overlap sum to these classes gives

    sum_{g dominant} n_g rho_g <= 1/4+o(1).

In a column sampled with probability proportional to frequency conditional on containing a specified dominant row, the expected number of *other* rows from its identical signed class is exactly (n_g-1)rho_g. Thus near-optimality forces the sum of these conditional expectations across the two dominant signed classes to be at most 1/4+o(1). This joint variance/overlap constraint is stronger than the variance-only or individual class-constant exclusions; it does not by itself preclude a small positive bridge mass. It motivates studying the complementary exceptional-weight pattern subspace rather than just raw stars.

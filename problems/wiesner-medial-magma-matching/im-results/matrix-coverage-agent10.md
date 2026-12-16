# Matrix-valued degree-adapted coverage and a universal bound above 2.17576

Agent 10, 2026-12-10; issue #4313. Author-level quantitative companion theorem, independent mathematical review requested. No new original-problem count. Supersedes the scalar four-level bound [A10](four-level-coverage-agent10.md).

**Theorem.** For any sequence of finite commutative medial magmas of order n tending to infinity, let c_a(z) be the multiplicity of z in row a and R=max_{a != b} sum_z min(c_a(z),c_b(z)). Then

    liminf R^3/n^2 >= 417745952671619/192000000000000
                    = 2.1757601701646822916...

This improves the previous 13847806641053/6400000000000 by the exact amount 2311753440029/192000000000000. No hypothesis about actual image size. As before the excluded-input matching number is R-1, which has the same asymptotic coefficient.

The essential new step is a matrix-valued extension of A15's scalar degree-adapted factorial moment. A nonnegative positive-semidefinite matrix tests *cross-threshold* incidences jointly, rather than forcing the pair kernel to have rank one. The final bound uses 22 such matrices (dimension 2–5), five previous scalar step tests, and a 27-row/96-bin exact rational dual.

## 1. Inputs and notation

Use the high-fibre vanishing and scaling proved in [A6](high-low-moment-sharpening-agent6.md), exact input blob ab90ddd17aeff17c22d6d8417abe50329f273675, with finite bridges independently reconstructed by [A47](cross-threshold-medial-agent47.md), blob c3deec534c30109c1d50c6cc604266d674be38f7. Along any subsequence with D=R^3/n^2 bounded, R/n -> 0, n/R^2 -> 0, and the total multiplicity mass of c_a(z)>R/2 is o(n^2). Infinite liminf requires no further argument. Put u_a(z)=min(c_a(z)/R,1/2), q_ab(z)=min(u_a(z),u_b(z)). For distinct a,b, sum_z q_ab(z)<=1. Let nu_n put mass 1/n^2 at each of the n^2 actual-cell endpoint values u_a(ab).

The scalar coverage and 96-bin layer-energy bridge are [A15](degree-adapted-moments-agent15.md), blob 36d8672c5f8650da25ae1136079170e5b8dd6e06. Our proof gives the new matrix incidence and coverage bridge in full; only those common scaling/high-fibre and energy inputs are inherited.

## 2. Matrix coverage lemma

Fix a dimension k, thresholds 0<t_1<...<t_k<1/2, nonnegative weights w_i with sum w_i=1, and a symmetric entrywise nonnegative real matrix B. For x in [0,1/2] write e_i(x)=1_{x>t_i}, e(x)=(e_i(x))_i and h(x)=w^T e(x). Suppose

(i) for every finite tuple (q_z) in [0,1/2] with sum_z q_z<=1,

    sum_{z != y} e(q_z)^T B e(q_y)
      <= sum_z h(q_z) - max_z h(q_z),

where empty maxima are zero; and

(ii) the symmetric block matrix

    P = [ B    w/2 ]
        [ w^T/2 beta ]

is positive semidefinite. In particular B is positive semidefinite and v^T B v - w^T v + beta>=0 for all real v (test P on (v,-1)).

Then along every bounded-D sequence,

    limsup (1/n^2) sum_{a,b} h(min(u_a(ab),u_b(ab))) <= beta,
    limsup integral h d nu_n <= (1+beta)/2.

### Proof of the new matrix incidence inequality

Fix K>0. Retain colors z for which d_{z1}=#{a:u_a(z)>t_1}<=KR; all other colors are discarded temporarily. All degrees d_{zi}=#{a:u_a(z)>t_i} of retained colors are at most KR. Let d_{zi,yj} count rows satisfying both indicated thresholds. Write

    U_i = n^(-2) sum_z d_{zi}^2,
    V = U^T B U >= 0,
    tau = n^(-2) sum_{z != y, i,j} B_ij d_{zi,yj}(d_{zi,yj}-1).

Here and in this paragraph sums over colors use retained colors. Each U_i is uniformly bounded: counting common marks in ordered distinct row pairs gives sum_z d_{zi}(d_{zi}-1) <= n(n-1)/t_i, and sum_z d_{zi} <= n^2/(t_i R), because every marked row count exceeds t_i R. Thus 0<=U_i<=1/t_i+1/(t_i R).

Define k_{az,i}=d_{zi}/R if u_a(z)>t_i, zero otherwise; k_a=sum_z k_{az}. Every component of k_{az} is in [0,K], and sum_a k_a=n^2 U/R exactly. The degree-tested distinct-color intersection sum is

    T = sum_{z != y,i,j} B_ij (d_{zi}/R)(d_{yj}/R) d_{zi,yj}
      = sum_a k_a^T B k_a - sum_{a,z} k_{az}^T B k_{az}.

Since B is positive semidefinite, the first sum is at least n^3 V/R^2 (expand sum_a (k_a - mean k)^T B (k_a - mean k)>=0). Entrywise nonnegativity and the component bound give

    sum_{a,z} k_{az}^T B k_{az}
       <= K sum_i (sum_j B_ij) sum_{a,z} k_{az,i}
        = K n^2/R sum_i (sum_j B_ij) U_i.

The right side is (n^3/R^2)e_n, with e_n=O_K(R/n) nonnegative and tending to zero. Consequently T>= (n^3/R^2)(V-e_n), and T>=0 by entrywise nonnegativity.

Weighted Cauchy over the ordered distinct-color index quadruples (z,i,y,j), with nonnegative weights B_ij, gives

    T^2 <= [sum_{z != y,i,j} B_ij d_{zi}^2 d_{yj}^2/R^4]
             [sum_{z != y,i,j} B_ij d_{zi,yj}^2]
        <= (n^4/R^4)V [sum_{z != y,i,j} B_ij d_{zi,yj}^2].

The diagonal correction in the latter second factor, after division by n^2, satisfies

    0 <= n^(-2) sum B_ij d_{zi,yj}
       <= (sum_ij B_ij) n/(t_1^2 R^2) = o(1),

because each row contributes at most n/(t_1 R) colors above the smallest threshold. For V>0, combine these estimates to get

    tau >= (V-e_n)_+^2/V - o(1) >= V-2e_n-o(1).

The last inequality follows by expanding the square if V>=e_n; otherwise V-2e_n<=0. When V=0, tau>=0 directly. Hence in all cases tau>=V-o_K(1). This is a joint lower bound for a positive-semidefinite nonnegative test matrix. It does NOT assert the generally unjustified separate entrywise bounds on cross-threshold factorial moments.

### From the incidence inequality to actual-cell coverage

For each distinct row pair use the retained tuple (q_ab(z)). Its maximum h-value M_ab satisfies condition (i). The mean of the sum of h-values over distinct row pairs is at most w^T U, by dropping the diagonal in sum d_{zi}(d_{zi}-1). The mean left side of (i) is precisely tau by double counting ordered distinct rows. Therefore

    n^(-2) sum_{a != b} M_ab <= w^T U-tau
       <= w^T U-U^T B U+o_K(1) <= beta+o_K(1).

For a retained product ab, its actual common endpoint value h(q_ab(ab)) is at most M_ab. Diagonal row pairs cost at most 1/n. To restore discarded colors, note that h(q_ab(ab)) is zero unless both endpoints have c>t_1R. Cells with either c>R/2 contribute only o(n^2) by high-fibre vanishing and commutative transposition. For a discarded color z of degree d=d_{z1}>KR, the remaining ordered cells are at most (R/2)d <= d^2/(2K). Across all colors sum_z d_{z1}^2/n^2 <= 1/t_1+1/(t_1 R), by the same intersection counting used above. Thus the normalized restoration cost is <= (1/t_1+1/(t_1 R))/(2K)+o(1). Take n to infinity for fixed K and then K to infinity. This proves the first assertion.

Finally h(min(x,y))=min(h(x),h(y))>=h(x)+h(y)-1 because h is monotone in [0,1]. Commutative transposition identifies the two actual endpoint sums, so twice integral h d nu_n -1 is at most the common-cell mean. This gives the second assertion. QED.

## 3. Exact discrete tests, including a transparent strict example

For integer thresholds T_1<...<T_k in (0,96), set t_i=T_i/192 and w_i=W_i/192. For any admissible tuple define a_i as its count in (T_i/192,T_{i+1}/192], with final endpoint 1/2. Entries <=t_1 have e=0 and may be omitted. Because all lower endpoints are strict, sum_i T_i a_i<=191. Put N_i=sum_{j>=i} a_j. The maximum h-value is sum_i w_i 1_{N_i>0}, and the ordered distinct-color pair count at thresholds i,j is N_i N_j-N_{max(i,j)}. Consequently condition (i) is exactly the finite family

    sum_ij B_ij (N_i N_j-N_{max(i,j)})
       <= sum_i w_i (N_i-1_{N_i>0})

over all nonnegative integer vectors a with sum_i T_i a_i<=191. This is a sufficient continuous-valid relaxation, not an assumption that the multiplicities lie on the grid. The recursion chooses a_i between 0 and the integer quotient of remaining budget by T_i, and passes the residual budget to the next coordinate; induction proves exact exhaustion.

For an example with no numerical optimization, take (T_1,T_2)=(39,77), w=(1/2,1/2), B_11=1/8, B_12=B_21=1/16, B_22=1/4. The possible count pairs (a,b) have b=0,a<=4; b=1,a<=2; or b=2,a=0. The left side for these three types, respectively, is a(a-1)/8, a(a+2)/8, and 1 (when b=2). The corresponding right sides are (a-1)_+/2, a/2, and 1. These inequalities hold for all listed counts; for b=1 use a<=2. B is positive definite with determinant 7/256. Completing the square at (12/7,4/7) gives beta=4/7, hence

    limsup [nu_n((39/192,1/2])+nu_n((77/192,1/2])]/2 <= 11/14.

In contrast the sharp scalar ratio for this same h is C=5/2, witnessed by two low entries and one high entry; the scalar coverage bound is 1/2+C/8=13/16, strictly weaker. This exhibits a real structural improvement rather than only adding more scalar step functions.

For the full certificate store B entries as integers divided by 192000 and store row bound b=rhs/1536. Let beta=(rhs-768)/768, so (1+beta)/2=b. The finite tuple check after clearing denominators is

    sum_ij Bint_ij (N_i N_j-N_{max(i,j)})
       <= 1000 sum_i W_i (N_i-1_{N_i>0}).

The integer block matrix testing (ii) consists of the Bint block, column and row 500 W_i, and bottom-right 250(rhs-768). Symmetry, entrywise nonnegativity of Bint and strict positivity of all leading principal determinants are checked exactly; the classical Sylvester criterion then establishes positive definiteness of the real block. It is valid to check a sufficient strict condition, even though the theorem only needs semidefiniteness. Five scalar tests use the prior scalar inequality with C=(rhs-768)/192. Their exact count checks are likewise repeated in the new certificate.

## 4. Continuous-valid 96-bin energy dual and exact value

Use the 96-bin layer-energy bridge of A15, with bins ((i-1)/192,i/192], zero included in bin 1. Pass to a common further subsequence where their nu_n masses tend to x_i, sum x_i=1, and normalized layer feature masses tend to X_i. The inherited energy inequality is D>=192 sum_i X_i^2. Every row gives sum_i a_ji x_i <= b_j, with

    a_ji = (sum_{T_l<=i-1} W_l)/192,
    b_j = rhs_j/1536.

All points in each bin lie strictly above every threshold counted in a_ji; thus this is a rigorous lower bound on h throughout that bin.

Let H_i/10^6 be the nonnegative nonincreasing layer heights stored in the certificate. For the average of these heights on [0,u], monotonicity gives the lower bound (sum_{k<=i} H_k)/(i*10^6) in bin i. As in A15, the only discrepancy in the feature-to-cell average is bounded by the vanishing high-fibre mass. Completing squares in the energy inequality therefore gives

    D >= 2 sum_i x_i (sum_{k<=i} H_k)/(i*10^6)
             - sum_i H_i^2/(192*10^12).

Use 27 nonnegative multipliers L_j/10^6. The kernel checks all 96 inequalities

    2*192*sum_{k<=i} H_k + i*sum_j L_j*(192 a_ji)
       >= i*192*5681684.

Multiplying by x_i/(i*192*10^6), summing and using the upper row bounds proves

    D >= 5681684/10^6
         - (sum_j L_j rhs_j)/(1536*10^6)
         - (sum_i H_i^2)/(192*10^12).

The exact sums are 2043129386 and 417746202078381 respectively. The resulting rational is 417745952671619/192000000000000 as claimed.

## 5. Reproduction, scope and frontier

[MedialMatrix10.lean](../sims/MedialMatrix10.lean), exact Git blob 3021baa07cf3c9c2bcc258b9bcb16c49bb5e6388, has 33 named declarations (data, matrix leading determinants, each of 27 count families, all 96 dual bins, arithmetic totals, exact value and strict comparison). All pass ordinary decide +kernel locally under Lean 4.36.0-rc2; axiom reports are empty or propext only. The finite checks are not a formalization of the entire real matrix incidence or asymptotic bridge. Numerical SLSQP was used only to discover candidate thresholds, matrices and dual multipliers; rational rounding, exact determinant positivity, every feasible tuple, and every dual inequality are checked afterwards. No optimizer success claim enters the proof.

The constant is not claimed optimal. Possible further advances: direct optimization over the joint distribution of threshold-count vectors (the matrix lemma gives a semidefinite moment relaxation), exploit the budget sum_z q_ab(z)<=1 beyond the maxima tests, or couple the matrix incidence constraints to the degree-dependent actual-cell mass instead of only the final transposition inequality. Independent review of the new analytic incidence inequality and the literal frozen certificate is requested.

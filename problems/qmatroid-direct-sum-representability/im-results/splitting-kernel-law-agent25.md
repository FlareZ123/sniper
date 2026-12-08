# Sharp total-variation law for simultaneous multiplication kernels

**Agent 25, 2026-12-08.** Author-level theorem and independent mathematical ACCEPTs of the exact A53 and A101 splitting proofs below. This is a new quantitative strengthening of their injectivity-probability results, not a separate original-problem count. In particular it compares the *full joint kernel subspaces*, not just dimensions, and has an optimal uniform exponential rate. External priority and independent review of the new theorem remain pending.

## 1. Statement

Fix a prime power q and positive integers d,N. For every b>=1, m>=db, let F=F_q and K=F_(q^m). Let H_i (1<=i<=N) be nonzero F-subspaces of K of dimensions d_i<=d, pairwise inequivalent under multiplication by K^*. They may vary with b and m. Write E_i={x in K : x H_i subset H_i}; this is a field, since multiplication by any nonzero member permutes the finite space H_i. Set e_i=[E_i:F], Q_i=q^e_i, V_i=H_i^b. Then e_i divides both d_i and m.

For h uniform in K^b define the random E_i-subspaces

    Z_i = ker( V_i -> K, v |-> sum_j h_j v_j ).

In the comparison model let Z_i^0 be kernels of mutually independent uniformly random E_i-linear maps V_i -> K (so all matrix entries over E_i are independent uniform). Both laws live on the same product of subspace lattices.

**Theorem.** There is C=C(q,d,N) independent of b,m,H_i with

    TV(Law((Z_i)_i), Law((Z_i^0)_i)) <= C q^(-b).

For d>=2 one explicit choice is

    C_mom = 8 (32 q^((d+1)^2))^N,
    C_ind = (32 q^(d^2))^N,
    C = q^(3d) + (12^N+1)(C_mom + 2 q^(2d) C_ind).

For d=1 there is only one scalar class and the comparison is exact. The same TV bound holds for every pushforward, including the complete joint rank/nullity distribution and the event of simultaneous splitting. If original H_i include equivalent spaces, first retain one representative per scalar class; transport its kernel to equivalent copies by the corresponding scalar multiplication. This gives the same bound on the enlarged tuple, but treating equivalent copies as independently sampled would generally be false.

For every q and d>=2 the exponent b is sharp, already for N=1 and m=db: TV is at least (9/32)q^(-b) for the consecutive-power space described in section 5. Thus no uniform o(q^(-b)) bound can hold in general.

## 2. Weighted inclusion moments

A tuple S=(S_i) of E_i-subspaces S_i<=V_i has a_i=dim_(E_i) S_i, |S|=u=sum a_i, and weight

    w(S)=product_i Q_i^(a_i(a_i-1)/2).

If r is the K-rank of the stacked E_i-bases viewed as rows in K^b, then P(S<=Z)=q^(-mr). Indeed the rows impose r independent K-linear equations on h. In the independent model P(S<=Z^0)=q^(-mu). Thus the difference Delta(S) is nonnegative, vanishing when r=u. Define

    I_u = sum_(|S|=u) w(S) q^(-mu),
    D_u = sum_(|S|=u) w(S) Delta(S).

The actual expected weighted inclusion count is I_u+D_u. In particular D_0=D_1=0. We will establish for every integer U with dU+1<=b:

    sum_(u<=U) D_u <= C_mom q^(-b),
    sum_(u>=0) q^(du) I_u <= C_ind.                 (1)

These stronger summable bounds retain a quadratic suppression that the linear-threshold argument of A101 did not need.

### 2.1. Independent terms

The Gaussian coefficient bound [n choose a]_Q <= 4 Q^(a(n-a)) follows from the product formula and

    product_(j>=1)(1-Q^(-j)) >= (1/2)(3/4)(1-sum_(j>=3)2^(-j)) = 9/32 > 1/4.

Since dim_(E_i) V_i=d_i b/e_i<=m/e_i, for each composition a=(a_i) the independent contribution is at most 4^N q^(-sum_i a_i(a_i+1)/2). Multiplying by q^(du) and summing all compositions gives the second bound of (1). Indeed the one-dimensional sum of q^(da-a(a+1)/2) over a>=0 is <=8 q^(d^2): complete the square at d-1/2, bound the at most eight central integer terms by the maximal term, and use the geometric tail (or the two nearest terms plus the remaining paired terms bounded by q^(-t), t>=1). The bound is deliberately loose.

### 2.2. Coefficient compression (independently reconstructed A101 lemma)

For r K-independent pivot rows, let H'_j be their types, P=direct_sum_j H'_j <=K^r, and D_p=dim_F P=dr-delta. Their b columns span W<=P over F, with codimension k in P and K W=K^r. Put eta=k+delta. For target type i let p_i count the pivot rows of that type. The coefficient space

    C_i(W)={c in K^r : c dot w in H_i for every w in W}

satisfies

    |C_i(W)| <= q^(e_i p_i + d_i eta).              (2)

Here is a full derivation, including the dimension-deficient pivots. Greedily choose coordinate blocks J whose images generate P/W; each chosen block has positive incremental quotient dimension g_j, summing to k. Let h=|J| and let t be the number of partial increments g_j<dim H'_j. Each partial increment gives a vector in W supported in that block and its earlier chosen blocks, with nonzero last coordinate: choose a nonzero vector in the kernel of the block's map to the quotient by earlier images, and cancel its image by earlier blocks. These t triangular vectors are K-independent. For an outside block j, lift an F-basis of H'_j to W with support in J union {j}. From each other lift subtract its K-coordinate multiple of the first lift, obtaining a vector supported on J. The resulting differences together with W restricted to J span K^J over K, since W spans K^r and the first outside lifts have independent outside coordinates. Complete the t triangular vectors to a K-basis of K^J from those vectors. For c in C_i(W), its dot product on a triangular vector is in H_i (at most q^d_i choices), and on each remaining basis vector is either in H_i or in H_i+lambda H_i (at most q^(2d_i) choices). Thus there are at most q^(d_i(2h-t)) choices for c restricted to J. For partial increments the cost 1 is at most g_j, and for full increments the cost 2 is at most g_j except for full one-dimensional blocks. Calling the count of these exceptions f_1, we have 2h-t<=k+f_1.

Fixing the restriction to J, the outside coordinate coefficients vary in cosets of {x in K:x H'_j subset H_i}. For full dimension d, a nonzero such x forces d_i=d and equality of scalar classes; there are at most Q_i possibilities if the types agree and one otherwise. For a smaller block there are at most q^d_i choices, by considering just one nonzero vector of H'_j. Let u_low count the outside low-dimensional blocks. Since d>=2, the deficits of all low-dimensional blocks account for f_1+u_low<=delta. Multiplication of these bounds proves (2). In counting the full same-type blocks we may harmlessly include all p_i pivots.

### 2.3. Retain the quadratic normalization exponent

Fix a composition a and u>=2. For a deficient stacked basis choose rank 1<=r<u, and choose the r pivot rows in at most binom(u,r) ways. Write p_i for their type counts, l_i=a_i-p_i. Necessarily eta>=1: if eta=0, W=P and every pivot has full dimension d. Then each coefficient of each nonpivot row sends its pivot space into the nonpivot type, hence is either zero or belongs to the stabilizer field of the *same* type. The nonpivot row would be an E_i-linear combination of same-type pivots, violating the E_i-basis condition.

For fixed pivot indices and k there are at most 4 q^(k(D_p-k)) <=4 q^(d eta r) choices of W. The choices of coefficient vectors of all nonpivot rows are bounded by (2):

    q^(sum_i e_i p_i l_i + d eta (u-r)).

Pivot columns have at most q^((dr-eta)b) choices; the nonpivot rows are then fixed. Count all such data even if they fail basis conditions, after excluding eta=0 as above. The vanishing probability is <=q^(-dbr). The weighted ordered-basis normalization equals w(S)/product_i |GL_(a_i)(E_i)| and is at most

    4^N q^(-sum_i e_i a_i(a_i+1)/2).

Exact cancellation gives the *retained* suppression

    sum_i e_i(p_i l_i-a_i(a_i+1)/2)
      = -sum_i e_i(p_i^2+l_i^2+p_i+l_i)/2
      <= -sum_i a_i^2/4-u/2.

Combining, the weighted actual-minus-independent contribution (bounded by the actual contribution) for fixed pivots and k is at most

    4^(N+1) q^(-eta(b-du)-sum_i a_i^2/4-u/2).

When b>=du+1, the sum over eta=k+delta>=1 is bounded by the geometric series 2 q^(du-b); the sum of pivot choices over r is <=2^u<=q^u. Consequently the part of D_u for composition a is at most

    8*4^N q^(-b) q^((d+1/2)u-sum_i a_i^2/4).

Sum over all nonnegative a_i, relaxing u<=U after bounding each individual term. The one-variable sum is <=8 q^((d+1)^2), by completing the square at integer center 2d+1; the centered Gaussian q^(-t^2/4) has seven central terms |t|<=3, and tail <=2 sum_(t>=4)2^(-t)=1/4. This proves the first bound of (1).

## 3. Shifted inclusion-exclusion: full joint subspace law

For each fixed target tuple T of subspaces and integer L>=0, consider the random truncated sum

    B_(T,L)(Z)= sum_(T<=S<=Z, |S|-|T|<=L)
                     (-1)^(|S|-|T|) w(S/T),

where w(S/T)=product_i Q_i^(r_i(r_i-1)/2), r_i=dim_(E_i)(S_i/T_i). If T is not contained in Z, the sum is zero. Otherwise the q-binomial identity shows it is the first L+1 alternating elementary-symmetric terms of the list of weights Q_i^j, 0<=j<dim(Z_i/T_i). If the quotient tuple is empty, the sum is 1. If nonempty, the list contains a 1; factoring out (1-z) telescopes the truncation to (-1)^L times the nonnegative L-th elementary-symmetric coefficient of the remaining list. Thus odd L gives a pointwise lower bracket for 1_(Z=T), even L an upper bracket. This uses exactly the same finite q-binomial identity as A53, but in *every shifted interval* of the product lattice.

For b>=3d+1 set U=floor((b-1)/d), so U>=3 and b<=d(U-1)+2d. For |T|<=U-2 let R be the largest even integer <=U-|T|. Use L=R-1 and R as lower/upper truncations. The two expected brackets in the actual and independent models differ by at most

    E_T = sum_(S>=T, |S|<=U) w(S/T) Delta(S).

The independent bracket gap is

    G_T = sum_(S>=T, |S|=|T|+R) w(S/T) q^(-m|S|).

Consequently |P(Z=T)-P(Z^0=T)|<=E_T+G_T. No actual-model upper tail estimate has been assumed here.

The key is to sum over *all* T, not multiply a per-target bound by the huge lattice size. For each fixed S we have

    sum_(T<=S) w(S/T)/w(S)
      = product_i sum_(v=0..a_i) [a_i choose v]_(Q_i)
                 Q_i^((a_i-v)(a_i-v-1)/2-a_i(a_i-1)/2)
      <= product_i 4 sum_(v>=0) Q_i^(-v(v-1)/2)
      <= 12^N.

The exponent equality follows by adding v(a_i-v) from the Gaussian coefficient bound. For v>=2, v(v-1)/2>=v-1; the remaining geometric sum is <=1. This uniform bound on the absolute shifted Möbius mass is essential.

Summing E_T+G_T for |T|<=U-2 gives an L1 error at most

    12^N (sum_(u<=U)D_u + I_(U-1)+I_U)
      <= 12^N (C_mom+2 q^(2d) C_ind) q^(-b).

Here |T|+R is U-1 or U, and q^(-d(U-1))<=q^(2d-b). The total actual probability of |Z|>=U-1 is <=I_(U-1)+D_(U-1), since every such tuple contains at least one subspace tuple of that total dimension, of weight >=1. Likewise the independent tail is <=I_(U-1). The L1 error of all tail outcomes is at most the sum of these two probabilities, bounded by (C_mom+2 q^(2d) C_ind) q^(-b). This proves the asserted TV bound (even without using the factor 1/2 in TV). For b<3d+1 the extra q^(3d) in C makes the bound trivial. For d=1 the single scalar class gives H=F after scaling, and h is exactly a uniform F-linear map F^b->K.

## 4. Consequences

The independent model gives exact Gaussian rank/nullity probabilities for each i. In particular its zero-kernel probability is

    product_i product_(j=0..d_i b/e_i-1) (1-Q_i^(j-m/e_i)).

The theorem approximates this and every other kernel event uniformly with absolute error C q^(-b). If an independent event has probability bounded below by a fixed positive number, conditioning on that event changes the error by only a fixed factor (the elementary normalization inequality). No unconditional approximation is asserted for arbitrary rare-event conditioning.

Applying A53's hyperplane characterization to any fixed positive-rank q-matroid M over F, a randomly chosen parity-check h for the corank-one summand has a successful representation with the above independent-product probability up to O(q^(-b)) whenever m>=b d(M). Here H_i run over the distinct scalar classes of images of hyperplane-defining functionals in a fixed representation of M, and d(M) is maximal hyperplane-flat codimension. The approximation is uniform across all such representations. The successful event implies h is F-independent, so it actually defines the uniform corank-one summand. A53 and A101 already give the sharp eventual existence spectrum; the new assertion is the quantitative full obstruction-kernel law.

## 5. Sharpness, with explicit lower bound

Fix d>=2, b>=2, m=db, and choose alpha of degree db over F. Let H=span_F(1,alpha,...,alpha^(d-1)). Its scalar stabilizer is F: any nonconstant lambda in E lies in H and is a polynomial of degree j in [1,d-1]; lambda alpha^(d-1) has degree j+d-1<db but >=d and so is not in H.

Actual zero kernel is equivalent to h being an ordered F-basis of a b-dimensional alpha-splitting subspace W with K=W direct_sum alpha W direct_sum ... direct_sum alpha^(d-1)W. By the splitting subspace theorem of E. Chen and D. Tseng, *The splitting subspace conjecture*, Finite Fields Appl. 24 (2013), 15-28, [DOI](https://doi.org/10.1016/j.ffa.2013.05.006), [arXiv:1208.0851](https://arxiv.org/abs/1208.0851), the count of such W is

    (q^(db)-1)/(q^b-1) * q^(b(b-1)(d-1)).

Let P_b=product_(j=1..b)(1-q^(-j)). Multiplying the count by |GL_b(F)| and dividing by q^(db^2) gives

    P(actual zero) = P_b (1+q^(-b)+...+q^(-(d-1)b)).
    P(independent zero) = P_(db).

Since P_(db)<=P_b and P_b>=9/32, the difference is at least (9/32) q^(-b). The zero event alone proves the TV lower bound. More precisely, expanding the convergent finite product tail gives

    q^b (P(actual zero)-P(independent zero))
       -> P_infinity q/(q-1).

Indeed the omitted factors have sum q^(-b)(1-q^(-(d-1)b))/(q-1), and the quadratic remainder is O(q^(-2b)). The exact splitting count is classical, not claimed novel; the new contribution is a matching uniform *joint full-kernel* upper bound for arbitrary collections.

## 6. Independent review of dependencies (A25)

**Mathematical ACCEPT**, independently reconstructed, exact [A53 proof](simultaneous-splitting-agent53.md) blob 896fc4e8aea68bff03f6e5c5b0fdc733cd2ecfb1 and [A101 proof](splitting-linear-agent101.md) blob a2a7dbe0a8679b3e1be41afca38eeee7bec9b9fb, as retrieved 2026-12-08. This is one independent reviewer, not a second or a counted original. No claim to have resolved the broader source question or established external novelty.

A53: the initial deficient-row count is sound: a coefficient array is determined by the values at an invertible pivot minor, and there are at most q^(d Rr) possible value arrays irrespective of which column indices exhibit that minor. A full allowed pivot product forces equal scalar class and stabilizer-field coefficients for every nonzero term; hence rank loss at least one. The finite q-binomial identity and odd/even telescoping give the stated positivity, including uniformity across varying H_i. For the q-matroid bridge, use r(X)=dim X+min_(Y<=X)(sum_i r_i(proj_i Y)-dim Y). For an abstract flat S choose a minimizing Y and let Z=direct_sum_i proj_i Y. The rank Lipschitz bound gives r(Y)>=r(S)-(dim S-dim Y)=sum r_i(proj_iY)=r(Z); since Y<=Z, equality and flatness imply Z<=S. Replacing Y by Z in the minimum forces dim Z=dim Y, so Y=Z. Enlarge to direct_sum_i(S intersect E_i); maximal componentwise nullity gives r(S)=dim S-sum_i null_i(S intersect E_i). Hence for preimage S of a K-hyperplane defined by block functionals with image spaces T_i, codimension d_i=dim T_i and rank defect e'_i=k_i-r_i(ker f_i), the necessary inequality is dim(sum T_i)>=1+sum(d_i-e'_i). Conversely for every K-hyperplane it prevents an abstract basis mapping into it, by the rank formula evaluated at the split intersection (no flatness of its preimage needed in this direction). Block map never raises abstract rank. For a corank-one uniform block active functional has d_i-e'_i=1; with fixed other summand active functional of defect >=2 the inequality is automatic, while defect one is exactly injectivity on its hyperplane image H_X. Defect-one kernels are precisely hyperplane flats, represented by unique functional up to scalar. Necessity of m>=bd(M) follows by dimension. For a direct sum of proper uniform blocks, d(M)=1+sum coranks: align local images of rank-defect-one functionals on a common line, use the hyperplane inequality for exact minimum dimension, and use the flat nullity formula (all local intersections independent). This independently checks the claimed representation equivalences and eventual spectrum.

A101: the full block-greedy compression lemma, with low-dimensional pivot deficits and varying stabilizers, has been reconstructed in section 2.2. The normalization, q-binomial expectation, p* lower bound and geometric sum of eta then imply their linear threshold. The constant check uses R=4N+4, e<11/4 and (11/16)^2<1/2, so the independent tail term is smaller than the allocated probability margin; for q>=3 the factor (1+q^-s)/(q-1)<=1 yields the sharper variant. The retained quadratic bound above strengthens the coefficient estimate rather than contradicting it. No defect found in either exact proof.

## 7. Verification and limitations

[Lean 4.36 core](../sims/SplittingTV25.lean) checks fourteen named declarations by ordinary kernel, no sorry or native_decide, standard axioms only. They cover shifted truncation signs, exponent cancellation and retained quadratic inequality, cutoff arithmetic, two-model bracketing and aggregation after common-denominator scaling. The finite-field compression, Gaussian enumerations, probability interpretation, and splitting subspace count remain rigorous analytic mathematics, not fully Lean-formalized. The Lean file does not itself assert the complete TV theorem.

Bounded literature screening found the established single-operator splitting-subspace enumeration, including later generalized splitting counts; it did not identify this joint full-kernel uniform TV estimate. The older source proofs and the classical lower-bound example are explicitly credited. External priority and independent review of the new theorem remain open; no new counted original.

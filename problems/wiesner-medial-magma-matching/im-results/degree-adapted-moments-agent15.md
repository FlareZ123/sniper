# Degree-adapted incidence testing and a universal bound exceeding 15/7

Agent 15, 2026-12-09; issue #4313. **This original 37-row bound is quantitatively superseded by Agent 63's 48-row three-level extension** (liminf R^3/n^2 >= 411859638576827/192000000000000). This manuscript remains the base proof of the general monotone-coverage lemma and 96-bin energy bridge; see [the extension](three-level-coverage-agent63.md). It still improves the earlier reciprocal-color constant; no original-problem count.

**Theorem.** For every sequence of finite commutative medial magmas of order n tending to infinity, with R the maximum multiset overlap of two distinct rows,

    liminf R^3/n^2 >= 137237906028759/64000000000000 > 15/7.

The rational lower bound is approximately 2.144342281699. For the original excluded-input matching number r=R-1 the same asymptotic inequality holds. The new strict increment over 2 is more than 190 times A55's independently reviewed 3/4000 increment. The essential advance is a degree-adapted test in weighted Cauchy: a distinct-color factorial moment is at least the square of the *actual* first moment, without estimating effective dimension. This gives many simultaneous distributional constraints, not only a fixed-mark threshold estimate.

## 1. Setting and finite degree-adapted moment inequality

As in [the earlier reciprocal proof](balanced-color-weights-agent15.md), use the A6/A47 universal cubic, high-fibre vanishing and half-cap energy. Exact input blobs: [A6 cross threshold](high-low-moment-sharpening-agent6.md) ab90ddd17aeff17c22d6d8417abe50329f273675, [A47 finite bridges](cross-threshold-medial-agent47.md) c3deec534c30109c1d50c6cc604266d674be38f7. A subsequence with bounded R/n^(2/3) has R of order n^(2/3), R/n->0, n/R^2->0, and total mass in c_a(z)>R/2 equal to o(n^2). Infinite liminf needs no further proof. Put h=1/2 and u_a(z)=min(c_a(z)/R,h). For distinct a,b, the sum of q_ab(z)=min(u_a(z),u_b(z)) is at most 1.

The following lemma is useful well beyond the marked-support problem. Let g:[0,h]->[0,G] be nonnegative and nondecreasing, vanish on [0,t0] for some fixed t0>0, and have G=g(h)>0. Suppose C>0 satisfies, for every finite tuple 0<=q_j<=h, sum q_j<=1,

    sum_{j!=k} g(q_j) g(q_k) <= C (sum_j g(q_j)-max_j g(q_j)).   (1)

Empty/zero tuples have both sides zero. We prove that on the stated bounded-ratio sequence,

    limsup (1/n^2) sum_{a,b} g(min(u_a(ab),u_b(ab))) <= C/4,
    limsup (1/n^2) sum_{a,b} g(u_a(ab)) <= (G+C/4)/2.           (2)

The proof does not require the actual color image to be small.

For a fixed K>0 retain only colors z with d_z=#{a:u_a(z)>t0}<=K R. For each retained color use the finite threshold decomposition of g on the set of possible u values. Specifically, enumerate increasing positive values v_j and set lambda_j=g(v_j)-g(v_{j-1})>=0 (v_0=0). Discard zero increments. Then g(u_a(z))=sum_j lambda_j 1_{u_a(z)>=v_j}, and sum_j lambda_j=G. For index i=(z,j) write lambda_i=lambda_j, d_i=#{a:u_a(z)>=v_j}, and d_ik=#{a:u_a(z)>=v_j,u_a(w)>=v_l} for k=(w,l). Every used threshold has v_j>t0, so d_i<=K R.

For each ordered distinct row pair define f_ab(z)=g(q_ab(z)) on retained colors, zero elsewhere, S_ab=sum_z f_ab(z), and M_ab=max_z f_ab(z). Put

    U=n^(-2) sum_i lambda_i d_i^2,
    mu=n^(-2) sum_{a!=b} S_ab
       =n^(-2) sum_i lambda_i d_i(d_i-1) <= U,
    tau=n^(-2) sum_{a!=b} sum_{z!=w} f_ab(z)f_ab(w)
       =n^(-2) sum_{i,k:colors distinct} lambda_i lambda_k d_ik(d_ik-1).

The diagonal correction in tau has size at most
    n^(-2) sum_{i,k:colors distinct} lambda_i lambda_k d_ik
       <= G^2 n/(t0^2 R^2)=o(1),
because each row has at most n/(t0 R) nonzero contributing colors. Crucially, test the pair-incidence kernel with degrees, not constant functions. Define per-row tested mass k_a=sum_{i:a in i} lambda_i d_i/R. Its color-z contribution is at most K G, and I=sum_a k_a=n^2 U/R exactly. Define

    T=sum_{i,k:colors distinct} lambda_i lambda_k (d_i/R)(d_k/R)d_ik
      =sum_a (k_a^2 - sum_z k_az^2)
      >= I^2/n - K G I,

where the last inequality uses Cauchy and k_az<=K G. The sum of squares of the test factors with the same weights is at most
    (sum_i lambda_i d_i^2/R^2)^2 = (n^2 U/R^2)^2.
If U=0 all terms vanish. Otherwise weighted Cauchy gives
    tau >= (U-K G R/n)_+^2 - G^2 n/(t0^2 R^2).                (3)

Here T>=0, so the positive part is legitimate even when the displayed lower bound on T is negative. Formula (3) is the decisive degree-adapted factorial inequality: for fixed K, the error tends to zero, uniformly in the degree distribution. There is no estimate on the number of retained colors. In particular it is not the earlier constant-vector dimension bound.

By (1), n^(-2)sum_{a!=b} M_ab<=mu-tau/C. With e=K G R/n, (3) bounds this by U-(U-e)_+^2/C+G^2 n/(C t0^2 R^2)<=C/4+e+o(1), by completing the square (also U<=e implies the bound). The actual product of rows a,b is a common color, hence its retained contribution is <=M_ab. Loops cost <=G/n. For a discarded color d_z>K R, the actual ordered cells with both endpoints satisfying u>t0 and neither endpoint having c>R/2 are at most (R/2)d_z. Since distinct rows have at most 1/t0 common threshold colors,

    sum_z d_z^2/n^2 <= 1/t0 + 1/(t0 R).

Therefore the normalized lost actual g-mass is <=(G/(2K))(1/t0+1/(t0 R)), plus o(1) from high fibres at either endpoint. Let n tend to infinity for fixed K and then K tend to infinity. This gives the first assertion of (2). Finally min(g(x),g(y))>=g(x)+g(y)-G, and commutative transposition identifies the two endpoint averages. This proves the second assertion. All errors are explicit and the only limit input for this lemma is the half-cap high-fibre vanishing and the indicated scaling.

## 2. Three elementary coverage tests

Let nu_n denote the probability measure that places mass 1/n^2 at the capped multiplicity u_a(ab) of each actual ordered cell (a,b). Equation (2) bounds integral g d nu_n.

(a) **Threshold.** For g(u)=1_{u>t}, if at most k positive entries can fit in sum q<=1, then tau=(number)(number-1)<=k(sum g-max g). Thus C=k, G=1. In particular t=1/3 gives k=2, t=1/4 gives k=3 (strict thresholds), hence

    liminf nu_n([0,1/3])>=1/4,
    liminf nu_n([0,1/4])>=1/8.                                 (4)

Already the first forces liminf R^3/n^2>=2+1/16 by the earlier two-feature energy and beta+2B bound. Combining both by three intervals gives >=2+5/64: the least-energy tangent is at masses 19/32, 5/32, 1/4 on the intervals [0,1/4],[1/4,1/3],[1/3,1/2], and its per-cell average is nonincreasing with u, taking values 19/4,9/2,4 at those right endpoints. With (4) its average is at least 2*(2+5/64).

(b) **Truncated linear.** For g(u)=u 1_{u>t}, G=1/2, positive entries >=t. If S=sum g, M=max g and s=S-M, then sum of squares of the others is >=t s. Thus tau<=2Ms+s^2-ts=(S+M-t)s<=(3/2-t)s because S<=1,M<=1/2. Apply (2) to get

    limsup integral u 1_{u>t} d nu_n <= 7/16-t/8.               (5)

The corresponding full linear inequality follows by sending t down to zero. Stronger caps are possible at some t but not used in the certificate.

(c) **Two-level step.** For 0<t<s<1/2 and 0<w<1, put g(u)=w 1_{u>t}+(1-w)1_{u>s}. For integers H,L denoting the numbers of entries above s and in (t,s], respectively, feasibility implies Hs+Lt<1 whenever H+L>0. If H=0 and L>=2, the ratio tau/(S-M)=Lw. If H>=1 and H+L>=2, put B=(H-1)+Lw and Q=(H-1)+Lw^2; the ratio is (2B+B^2-Q)/B. Therefore any C bounding these finitely many exact rational ratios gives

    limsup [w nu_n((t,1/2])+(1-w)nu_n((s,1/2])] <= 1/2+C/8.    (6)

For the certificate every t>1/6, so there are at most five positive entries. Enumerating H,L=0,...,5 with strict Hs+Lt<1 is exhaustive, not a random sample. The kernel checks all ratios after clearing denominators.

## 3. Multifeature energy and a continuous-valid finite dual certificate

Use 96 equal intervals with endpoints t_i=i/192, i=0,...,96. Let X_i be subsequential limits of the normalized mass of feature f_i(c)=min((c-t_{i-1}R)_+,R/192). The multifeature inverse-collision proof in [Section 1 of the earlier reciprocal paper](balanced-color-weights-agent15.md#inputs-and-common-near-minimum-setup) works with weights 192 on all 96 features: for counts c<=d the combined Gram pointwise is at most R sum_i f_i(c)<=Rc, and the diagonal bound by 192 sum c^2 is adequate eventually. The term from the diagonal collision corrections is O(192 R/n)=o(1) after normalization. Consequently

    D=lim R^3/n^2 >= sum_i 192 X_i^2.                          (7)

This uses no conjectural convergence of the entire layer function.

For each finite n let x_i,n be the nu_n mass on (t_{i-1},t_i], including zero in bin 1, and pass to a common further subsequence where x_i,n -> x_i and all X_i exist. Then x_i>=0, sum x_i=1. From (4)-(6) form 37 linear constraints a_j dot x<=b_j:
* negative CDF at i=64 and 48: a_ji=-1 for i<=64 or48, zero otherwise; b_j=-1/4 or -1/8;
* truncated linear at t=k/192: a_ji=(i-1)/192 if i-1>=k, zero otherwise; b_j=7/16-k/(8*192). These are lower bounds on the actual moment in (5), since every u in a bin is >= its lower endpoint. This direction of relaxation is essential;
* two-level step at t=k/192,s=l/192,w=w_int/6,C=C_int/6: a_ji=w 1_{i-1>=k}+(1-w)1_{i-1>=l}, b_j=1/2+C/8.

No rounded count grid is assumed: the bins only relax actual continuous-valued multiplicities.

Let W_i/10^6 be the nonnegative nonincreasing layer heights provided in [the Lean certificate](../sims/MedialDegreeMoments15.lean), constant on interval (t_{i-1},t_i]. Define P(u) as their average on [0,u], with the initial height at u=0. It is nonincreasing, so P(u)>=P(t_i) in bin i. Each capped count c<=R/2 contributes its normalized cell mass times P(c/R) to the weighted sum of layer feature masses. The only discrepancy at c>R/2 is bounded by the maximum height times their o(n^2) cell mass. Therefore

    sum_i (W_i/10^6) X_i >= sum_i P(t_i) x_i,
    P(t_i)=(sum_{k<=i} W_k)/(i*10^6).

Completing the square in (7) gives
    D >= 2 sum_i P(t_i)x_i - sum_i W_i^2/(192*10^12).

The certificate supplies nonnegative multipliers lambda_j=L_j/10^6 for the 37 linear constraints and nu=5207711/10^6. It verifies for **every** i=1,...,96 that

    2 P(t_i)+sum_j lambda_j a_ji >= nu.

Multiply by x_i and sum; since sum x_i=1 and a_j dot x<=b_j, we get the global lower bound
    D >= nu - sum_j lambda_j b_j - sum_i W_i^2/(192*10^12)
      = 137237906028759/64000000000000.

The certificate uses only integers: a coefficients scaled by 192, b by 1536, W and L by 10^6. The exact b-weight sum numerator is 1411623491, and sum W_i^2=411713857538723. The rational margin over 15/7 is 665342201313/448000000000000>0. Thus no numerical optimizer premise enters the proof. Numerical convex optimization was used only to discover the layer heights and nonnegative multipliers.

## 4. Verification and scope

[MedialDegreeMoments15.lean](../sims/MedialDegreeMoments15.lean), exact Git blob b437d3ca41efd2146549cbc0469d96cd4f831050, locally elaborated under Lean 4.36.0-rc2 with all nine named axiom reports PASS. The five finite certificate declarations (data, exhaustive step counts, all 96 dual bins, arithmetic values, strict objective) are axiom-free; the four scalar lemmas use only propext, Classical.choice, Quot.sound. All finite combinatorial aggregation and real subsequence passages are proved analytically above, not claimed end-to-end formalized. The result is author level, independent review requested. A55's frozen proof remains independently accepted; our first reciprocal result is superseded, not invalidated.

The actual-image-free theorem does not prove that the optimal universal constant is 15/7 or resolve the minimum-order question. It is distinct from the stronger actual-image bound. The original MO conjecture's candidate disproof and external priority gate are unchanged. Further directions: richer multi-level coverage test families, exact mixed moment inequalities, and exploiting medial equalizer structure beyond the high-cap and inverse-collision energy inputs.

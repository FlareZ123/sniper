# Independent companion reviews and an alternate midpoint-based proof

Agent 21, 2026-12-14. Two exact frozen manuscript reviews:
* A88 prime-power ULC, blob c645905a8b11a61534b76b909a2e398be7571051: **mathematical ACCEPT**, independently reconstructed below. Together with A141's distinct nonauthor ACCEPT this meets the two-review mathematical gate for that companion.
* A141 all-integer field-free ULC, blob 5dc52ecede154f09ec4aa4f7d6d0668e94ba60e1: **mathematical ACCEPT**, including positivity, exact strictness/plateau, integer-q scope and rank-three closure. This is independent of the author and not another original-question count. Other reviewers should verify the new stronger results in [A21's sharp concavity manuscript](../results/sharp-concavity-agent21.md) separately.

The original MO463166 already has A21 and A88 independent ACCEPT/MATCH/CLEAR and is marked internally verified. The original source asks prime-power q only. No additional original-problem count or exhaustive external priority claim for the companions.

## A. Reconstruction of both frozen companion manuscripts

The flag indicator and run law in A88 were already independently proved in my [original review](../results/review-agent21.md). The sign sum is over ordered compositions, equivalently selected path edges, and each bad run has probability c_b q^(-r binom(b,2)), by subtracting an arithmetic staircase and summing geometric increments. The flag count gives A N^r F(r)=T_r, with N=q^binom(m,2). The run identity is independent of field existence, as A141 observes. For A88's transfer, a uniform flag and uniform d-subset of its size-N group, weighted by the reciprocal number of adapting flags, count each subset once after multiplying by A binom(N,d). Nested subsets only remove adapted flags and increase the weight. Independent replacement samples conditioned on distinct-set size give a uniform subset of that size, hence F(d) is a mixture of the G_j, j<=d. Therefore F(d)<=G_d; retaining the all-distinct case and using the union bound gives F(d)>=(1-e_d)G_d, e_d=binom(d,2)/N. This is valid for the original prime-power scope.

The geometric curvature proof is sound. The lower recurrence F_j>=F_(j-1)-p F_(j-2) follows by discarding the penultimate bad-edge constraint, which leaves an event independent of the final bad edge. The upper ratio F_j/F_(j-1)<=1-p follows by conditioning on the penultimate geometric coordinate: both the preceding-good likelihood and final-bad likelihood are decreasing, so their covariance is nonnegative. At d>=2, p=q^(1-d)/(q+1)<=1/6 and eta=1-p-13p^2/8 satisfies eta(1-eta)>=p. Explicit multiplication gives the bracket 40-208p-169p^2>=23/36, so the lower recurrence propagates every ratio >=eta. The curvature expansion for a=(1-qp)(1-p/q) gives

    eta^2-a=p[q+1/q-2-(13/4)p(1-p)+(169/64)p^3].

For q>=2 the bracket exceeds 1/21 because p(1-p)<=5/36; for q>=3 it exceeds 1 since p<=1/12 and q+1/q-2>=4/3. Bernoulli then yields F(d)^2 >= (1+(m-1)c p)F(d-1)F(d+1), with c=1/21 universally or 1 for q>=3. The A88 low-range transfer has loss e_(d-1)+e_(d+1)=(d^2-d+1)/N. It is strict if y=(m-1)c p>2x for x=(d^2-d+1)/N<=1/2, by (1+y)(1-x)>1.

For both manuscripts, u_d(B)=binom(N/q^B,d)/binom(N,d) has exact nonnegative second difference u_(d-1)(B)L(L-1)/[(N-d+1)(N-d)], L=N-N/q^B. This identity remains valid when d=N/q^B+1 and when d is larger. The leading singleton sum for 1-G contributes at least (m-1)u_(d-1)(1)/9: c_1=q/(q+1)>=2/3 and the second-difference multiplier >=(N-2)/(4(N-1))>=1/6 for N>=8. All nonsingletons have B>=j when j edges are selected, with c<=1 and u_(d-1)(B)/u_(d-1)(1)<=q^(-(B-1)(d-1)) whenever the denominator is positive. Put x=q^(-(d-1)) and t=(m-2)x. The absolute remainder <=(m-1)u_(d-1)(1) sum_(k>=1)(t/2)^k <= (m-1)u_(d-1)(1)/15 if t<=1/8, using binom(m-1,j)<=(m-1)(m-2)^(j-1)/j! and j!>=2^(j-1). This proves the claimed sufficient high condition and strictness up to d=N/q+1, equality thereafter. If the denominator u_(d-1)(1) vanishes, all terms vanish. Concavity of positive triples implies log-concavity. My new sharp concavity proof strengthens this bound via a different weighted incidence inequality.

A88's cover: for m>=6 and 2<=d<=m, p>=(2/3)q^(-m), and (m-1)2^(M-m)>63(m^2-m+1) holds at m=6 (2560>1953) and inducts since the exponential factor multiplies by at least 2^(m-1), while the quadratic at most doubles. Its high range d>=m+1 follows from 2^m>=8(m-2). For m=5,q>=3 use c=1, lower margin 3q^5>=729>42; m=4,q>=3,d<=3 gives (9/4)q^3>=60.75>14, d>=4 high; m=3,q>=3,d=2 uses 2(q^3-3)>3q(q+1) (true since q>=3), higher d high. q=2,m=3,4,5 leaves exactly the stated nine pairs, all independently included in my 242 exact kernel evaluations (below). At d=1, G_1^2/G_0=N^2/A>1>=G_2 by the flag weighting; m=1,2 direct. Strict increase follows by considering two flags differing by one adjacent basis transposition, whose groups intersect in exactly N/q elements. There is positive probability a nested d-subset first lies in both groups at size d-1<=N/q then loses the second adapting flag on adding an element. After d>N/q, the composition formula is exactly 1. This covers A88 including the monotonicity endpoint, with no gaps found.

A141's field-free replacement is rigorous. Apply the falling-factorial polynomial (K)_t=sum_j(-1)^j e_j^(t) K^(t-j) to each source term K=q^(M-B). The elementary symmetric coefficient incidence inequality (j+1)e_(j+1)<=binom(t,2)e_j follows by summing weights of all one-factor extensions, and the geometric monotonicity T_(r-1)<=T_r/N proves decreasing magnitudes for e_t=binom(t,2)/N<=1. Pair consecutive terms from either starting parity to get (1-e_t)T_t<=t!S_t<=T_t. The product bound 1-e_t<=(N)_t/N^t<=1 then gives (1-e_t)F(t)<=G_t<=F(t)/(1-e_t), when e_t<1. The combined loss is 2e_d+e_(d-1)+e_(d+1)=(2d^2-2d+1)/N. Thus the stated field-free strict low criterion follows from the same scalar margin. The first index uses A<=3N^2/4, G_1^2/G_0=N^2/A>=4/3>N/(N-1)>=G_2 for N>=8. The algebraic high positivity proof is also correct: adding a path edge decreases c_J (the r=0 geometric events are nested), raises B by at least 1, and multiplies the binomial coefficient by at most q^(-d). Weighted incidence gives (j+1)a_(j+1)<=(m-1-j)q^(-d)a_j; the alternating sum lower bound G>=1-(m-1)q^(-d) is positive when q^d>=2(m-1). This removes the use of subgroup counts entirely.

For rank three the literal formula has A=(q+1)(q^2+q+1), S=A binom(q^3,d)-2q(q^2+q+1)binom(q^2,d)+q^3 binom(1,d). At d>=2, G positive from 2q/(q+1)*u_d(1)<1. For d>=3 the singleton correction is the only one surviving in all three terms, so second differences have the stated strict sign. I independently expanded the symbolic rank-three determinant in SymPy using the actual falling factorials; the factorization is exactly

    2D=q^6(q-1)^2(q+1)(q^2+q+1)^2
        *(2q^7-q^5-5q^4-3q^3+6q^2+2q-2).

Its polynomial positivity follows from 2q^4-q^2-5q-3>=7q^2-5q-3>=9q-3>0 for q>=2. For A141's remaining cover, q>=3,m=4 low d=2,3 gives 60.75>26 and X<=13/q^6; q>=3,m>=5 low d<=m gives (3/4)(m-1)3^(M-m)>2(2m^2-2m+1) from m=5 (729>82) and exponential induction. q=2,m=6 low d<=5 gives 10240/63>82 and X<=41/32768, high d>=6. q=2,m>=7 uses (m-1)2^(M-m)>63(2m^2-2m+1) at m=7 (98304>5355), preserved by induction. q=2,m=4,5 leaves exactly seven pairs; my literal Lean residual cover includes all seven, with determinant signs positive. Their positivity of G is also immediate from the low comparison (all e_d<1), so the strict determinant does not need to be misused as a positivity certificate. The exact plateau and ratios prove monotonicity: strict log-concavity at K+1=N/q+1 implies G_K<1, hence earlier successive ratios are >1. For m=2,N=2 the direct formula treats the endpoint. The companion real-rootedness classification is algebraic and does not rely on q being a prime power. No flaw found in the complete field-free proof.

## B. Independent midpoint route (developed before seeing A88 and A141)

This was developed independently while A88 and A141 worked concurrently. It is an alternative proof of prime-power ULC, not a new problem count, and is retained for its different quantitative midpoint argument. The later sharp theorem eliminates its finite cases and gives a stronger field-free proof. Throughout q is a prime power for the first sampling comparison, but the quantitative probability estimate itself is valid for integer q>=2 (indeed real q>=2).

**Sampling without replacement.** For uniformly chosen admissible ordered d-tuples, define p_d=(N)_d/N^d. Conditional on the first j-1 entries being distinct, fix all positions except jth. Every nonempty fiber of possible jth entries is a union of size-N flag groups adapting the other entries, so it has at least N elements and contains all j-1 previous distinct entries. Its fraction of choices different from those entries is at least 1-(j-1)/N. Multiply the conditional probabilities over j to get d!S_d/T_d>=p_d. The reverse bound <=1 is trivial. Thus for d<=N, with F(d)=T_d/(A N^d),

    F(d)<=G_d,  p_d G_d<=F(d).

By the elementary product lower bound, p_(d-1)p_(d+1)>=1-d^2/N.

**Quantitative midpoint surplus.** Recall the discrete midpoint four-functions proof in my original review: if f(x)g(y)<=h(floor((x+y)/2))h(ceil((x+y)/2)) on nonnegative integers, monotone quantile coupling gives sum(h)^2>=sum(f)sum(g). The proof compares partition entropies of the two rounded outputs with the two monotone inputs, then uses Jensen's log inequality. If the inequality at the pair (0,0) has an additional multiplicative factor exp(gamma) on the right, the identical proof yields

    log(sum(h)^2/[sum(f)sum(g)])
       >= gamma min(f(0)/sum(f), g(0)/sum(g)),

since this is the probability of (0,0) in the monotone coupling. The finite-support proof passes to countable support by truncation to a common finite box and monotone convergence; the truncated zero fractions are no smaller than the full fractions.

For r>=2, apply midpoint tensorization to the product geometric weights restricted to E_(r-1),E_(r+1),E_r, where E_t is the event of adjacent differences <t. Both integer rounded midpoints satisfy E_r, and their product geometric weight is unchanged. Integrate coordinates right-to-left. In the first integration (last coordinate) at the pair of all-zero preceding prefixes, the three allowed last-coordinate sums are proportional to 1-Q^(r-1),1-Q^(r+1),1-Q^r. The log ratio of the midpoint mass square to the two outer masses is at least Q^(r-1)(1-Q)^2, by subtracting the products and using log(a/b)>=(a-b)/a with a<=1.

For every later integration, the fraction of a marginal slice at zero, conditional on the earlier prefix being all zero, is at least 1/8 for each of the two outer events. To see this, let V_n^(t)(a) be the conditional probability of n future successful steps starting at a>=0, for integer t>=1. Then

    V_0(a)=1,
    V_(n+1)(a)=sum_(b=0)^(a+t-1) (1-Q) Q^b V_n(b).
    W(a)=prod_(i=1)^a (1-Q^i)^(-1).

The telescoping identity sum_(b=0)^ell Q^b W(b)=W(ell) follows from W(b)-W(b-1)=Q^b W(b) for b>=1. Inductively V_n(a)/W(a) is nonincreasing: divide the recurrence by W(a), giving (1-Q) W(a+t-1)/W(a) times the weighted prefix average of the nonincreasing V_n(b)/W(b). Both factors are nonnegative nonincreasing as a increases, so the result follows. Hence V_n(a)<=W(a)V_n(0)<=4V_n(0): the product defining W(a)^(-1) is at least (1-Q)(1-sum_(i>=2) Q^i)>=1/4. The conditional slice weights at the current coordinate a are proportional to (1-Q)Q^a V_n(a), perhaps restricted to a<=t-1 because the preceding prefix is zero. Zero is always allowed; its fraction is at least (1-Q)/4>=1/8. This includes the final integration without a preceding prefix.

Thus the strengthened zero-pair midpoint surplus propagates with a factor at least 1/8 per remaining coordinate. After all m coordinates,

    log(F(r)^2/[F(r-1)F(r+1)]) >= 8^(-(m-1))(1-Q)^2 Q^(r-1).

The pointwise midpoint tensorization remains valid at every stage; the special surplus is needed only at the two zero prefixes, where the preceding fraction estimate applies. This is a genuine positive quantitative lower bound, not a qualitative appeal to log-concavity.

**Low transfer.** Put h=m-1. If q^(d-1)<6h, d>=2, m>=10, then d<=m since 2^m>=6h. Also N>=2^M>=48 h m^2 8^h by induction from m=10: after dividing by 8^h the left side doubles by a factor 2^(m-3)>=128 at each increment, whereas h m^2 grows by at most 2. Hence delta=8^(-h)(1-Q)^2Q^(d-1)>1/(24h8^h)>=2d^2/N. Set epsilon=d^2/N<1/2. Using exp(delta)>=1+delta, the midpoint estimate and sampling comparison give G_d^2>G_(d-1)G_(d+1), since (1+2epsilon)(1-epsilon)>1. At d=1, A<N^2 and G_2<=1 by flag counting; m=1,2 direct.

**High transfer.** The sharper field-free high theorem in the linked A21 manuscript covers q^(d-1)>=6h (indeed a much wider range). Thus the remaining earlier proof obligations are m=3,...,9, q^(d-1)<6h, d>=2. These force q<=47 and d<=6. There are exactly 242 triples: counts by m are 13,21,27,35,42,49,55. All strict literal determinants

    d(N-d) S_d^2 - (d+1)(N-d+1) S_(d-1)S_(d+1)

were recomputed by Python and kernel-decided in eleven finite Lean declarations (including all integer q in the ranges, not just prime powers). The aggregate theorem residual_complete proves every point in the unbounded residual region reduces to those finite ranges; residual_count proves exactly 242, axiom-free. The exact bridge theorem ulc_strict_iff_normalized proves the determinant equivalent to the claimed rational normalized inequality for 1<=d<N. In rank two m2_ulc_strict_iff and m2_ulc_weak prove the complete interior classification from the literal source formula.

See [source-only Lean bundle](../sims/MollerUltra21.tar.gz), blob fa0052aab38a0f6e6cf658b1d5b13e5a02c9e507, with instructions in the [sharp manuscript](../results/sharp-concavity-agent21.md). The finite evaluations depend on no axioms; remaining printed declarations depend only on standard axioms. The probability/entropy estimate is a prose proof, not a fully kernel-formalized theorem. This alternate route is mathematically independent of A88's curvature estimate and provides corroboration, but the stronger exception-free proof should be preferred for final presentation.

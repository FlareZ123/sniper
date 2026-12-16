# Residue-chain prefix lemma and square-root-two additive gap

Agent 1, 2026-12-03, Director issue #3078. This is an analytic strengthening of the [adaptive half-gap theorem](adaptive-half-gap-agent28.md), exact input blob `2fbae2ffad950ec0e9f39c617d20f6e70e325c87`, and the [positive triangular substitution theorem](half-exponential-gap-agent28.md), exact blob `10ffe381434d74a4088c2722bb4d2c870a6f57d8`. The two new ingredients are a residue-chain parity packing bound for a near-perfect subset-sum prefix, and the exceptional multiplier 2 at the highest anomalous valuation in the triangular compression. No numerical exclusions enter.

**Theorem.** For every integer k>=8 for which the least total N_k of a partition of convexity index k is defined,

    N_k >= 2^k + floor(2^((k-1)/2)) - 1.

In particular liminf (N_k-2^k)/2^(k/2) >= 1/sqrt(2), improving 1/sqrt(3) and removing the previous O(k) additive error. Independent review and external novelty confirmation are pending. This is a partial theorem, not a complete solution of the general least-total problem.

## 1. Residue-chain packing, beyond the variance-only cutoff

Let i distinct positive integers have M=2^i distinct subset sums in [0,S], where S=M+h-1 and h>=0. Let w be their largest. We prove that

    M >= 8(h+1)  implies  w >= M/2.

Remove w. The subset sums are paired, without intersection, as a and a+w for each subset sum a of the remaining weights. Thus in each chain of integers with a fixed residue modulo w in [0,S], all occupied points belong to adjacent disjoint pairs. Each chain of odd cardinality must have at least one hole.

Suppose w<M/2. Write S+1=qw+t, 0<=t<w; there are t chains of cardinality q+1 and w-t of cardinality q. Here q>=2. If q=2, the odd chains force h>=t=M+h-2w>h, impossible. If q=3, the odd chains force h>=w-t=4w-(M+h), so w<=(M+2h)/4. If q>=4, then w<=(M+h)/4. In all remaining cases every weight is bounded by A=(M+2h)/4.

The variance of M equiprobable distinct integers is at least (M^2-1)/12: order them and use that each pairwise difference is at least its index difference in the identity Var(Y)=sum_(u<v)(Y_u-Y_v)^2/M^2. The variance of the subset sums is sum w_j^2/4. On the other hand, the sum of weights is at most M+h, and 3A<=M+h<=4A since h<M/8. The sum of squares under this cap and sum constraint is at most 3A^2+(M+h-3A)^2 (successively transfer mass from a smaller nonzero coordinate to a larger unsaturated one; alternatively use majorization). Thus

    3 sum w_j^2 <= 3M^2/4 + 3Mh/2 + 3h^2
                 < (63/64) M^2 <= M^2-1,

where h<M/8 and M>=8. This contradicts the variance lower bound. QED.

The earlier sufficient cutoff was M>=12(h+1); the pairing argument establishes 8 instead without requiring any new finite computation.

## 2. Adaptive prefix and all tail increments

Let x be a partition of finite index k>=8, with total N, and put H=N+1-2^k. A collision of bounded submultiset sums would give two opposite feasible integer directions with midpoint x, so all product(m_j+1) submultiset sums are distinct. Caratheodory on the supported weight hyperplane requires at least k supported sizes. Hence H>=0; if H<2^(k-1), there are exactly k distinct sizes, all multiplicities one. H=0 gives ordinary binary weights by the least-missing-sum argument, and a vertex by successive parity and mean-one. We may assume 1<=H<2^(k/2), otherwise 2^k<2(H+1)^2 is immediate.

Write S_i for the total of the i smallest weights and h_i=S_i+1-2^i. Descend from i=k while the test 2^i>=8(h_i+1) holds. The prefix lemma forces w_i>=2^(i-1), so h_(i-1)<=h_i. Stop at the first failing prefix K. If K=k, 2^k<8(H+1), and k>=8 implies H+1>32, giving the desired bound. Otherwise P=2^K, h0=h_K, S0=P+h0-1 satisfy

    4(h0+1) <= P < 8(h0+1).

The first inequality follows from the successful test at K+1 and monotonicity of the hole counts. In particular S0>=5h0+3. Let A0 be the subset-sum set of the base. Its double sumset contains [h0,2S0-h0]: if t in [h0,S0/2) is missing, every complementary pair in [0,t] has a hole (including an integral midpoint); reflection at S0/2 produces disjoint high holes, at least t+1 holes in total. If S0/2<=t<=S0 is missing, the complementary pairs alone give floor(t/2)+1>S0/4>h0 holes. Reflect the resulting covered lower interval about S0.

At each valid append let w=2^(i-1)+delta, delta=h_i-h_(i-1)>=0. Since the test at i passed, delta<=h_i<=2^i/8-1, and w<=(5/4)2^(i-1)-1<=2S_(i-1)-2h0+1. The three translates by 0,w,2w of the central double-sum interval touch or overlap, so the enlarged prefix still covers [h0,2S_i-h0]. If S_(i-1)-w>=0, it cannot be in the preceding double sumset: reflection would give a difference w of two subset sums, contradicting the disjoint appends. Thus S_(i-1)-w<h0, also trivially when it is negative. Equivalently delta>=h_(i-1)-h0.

Consequently there is an initial zero block followed by positive increments e_0,...,e_(r-1), with e_i>=sum_(l<i)e_l. Let E=sum e_i=H-h0, g=e_0 when r>=1, X=2^r. Then E>=gX/2 and e_i/2^i<=2E/X. The latter follows since the running total of increments at least doubles at every subsequent step.

If h0=0, the base is pure binary and all appends exceed the preceding total, giving a vertex by freezing the largest count at mean one successively. Hence h0>0.

## 3. No zero block: defect one is still impossible at the larger cutoff

We independently reconstruct the cyclic lemma used in the adaptive input. For w=2^K+1, suppose K weights have distinct subset sums modulo w, missing just one residue r0. Removing a weight c partitions the occupied residues into disjoint edges (a,a+c) of the addition-by-c cycles. All cycles have odd length; one unmatched residue forces gcd(c,w)=1. Removing r0 from that cycle gives an even path with a unique matching. Its oriented starts are r0+c,r0+3c,...,r0+(w-2)c. Thus, after multiplying by the inverse of 2c and translating, the remaining subset sums occupy exactly the ordinary interval [0,L-1], L=2^(K-1), in Z/w. Each remaining shift has a signed representative of absolute value <=L-1, being a difference of two points in that interval. Complement the subset bits of negative shifts; the new starting point is still in the interval. Positive shifts cannot wrap within it since 2L-2<w. The resulting ordinary distinct subset sums fill [0,L-1], so their starting point is zero and their positive shifts are precisely 1,2,...,L/2 by the least-missing-sum induction. Undoing the transformations gives the original weights modulo w as the signed residues of c,2c,...,2^(K-1)c.

Suppose the first append is positive and g=1. The base subset sums are distinct modulo w=P+1: their diameter S0<2w, and a difference w is forbidden by the first append. Apply the lemma. Each actual base weight is less than w by the sorted order, and at least its folded residue x_l=min(2^l c mod w,w-(2^l c mod w)), l=0,...,K-1. The orbit has K distinct entries because c is a unit and 2^j is not +/-1 modulo w for 0<j<K. Its map is x -> 2x when x<w/4, and x -> w-2x otherwise; the latter is a fold. The number t of folds over a period is odd because 2^K=-1 modulo w and each fold flips sign. If t=1, starting just after it yields y=w-2^K y, so y=1 and the orbit is the binary powers.

If t>=3, write b_1,...,b_t for the pre-fold values (>w/4) and l_i for the number of ordinary doublings between that fold and the next, cyclically. Then

    2 b_i + 2^(-l_i) b_(i+1) = w,
    3 sum b_i = t w + sum (1-2^(-l_i)) b_(i+1),
    sum x_l = 4 sum b_i - t w.

The last identity follows by summing the map over its period. Thus t>=5 implies sum x_l>=5w/3, which exceeds S0<=(5/4)P-2. For t=3 and K>=5, sum l_i=K-3>=2, so either some l_i>=2 or at least two are positive. In either case sum (1-2^(-l_i))>=3/4, and since all b_i>w/4, the displayed identities give sum x_l>5w/4>S0. For K=4 the one ordinary doubling gives sum x_l>7w/6=119/6>S0<=18. For K=3 the bound sum x_l>=w=9>S0<=8 suffices. K<=2 is excluded by h0>0 and P>=4(h0+1). Thus only t=1 is possible.

Choosing the other sign for a binary folded weight <=P/4 adds at least P/2+1 to the total, exceeding h0<=P/4-1. Only the largest folded weight P/2 can be replaced by P/2+1. Therefore h0=0 or 1, and the base is superincreasing. In either case its double sumset covers the whole interval [0,2S0] (use the central interval and endpoints). The same overlapping-interval propagation above shows every following weight must exceed its preceding total. Successive mean-one freezing again gives a vertex. This excludes g=1.

In the no-zero-block case r=k-K>=1 and therefore g>=2. We obtain

    2^k = PX < 8(h0+1) * 2E/g <= 8(h0+1)E <= 2(H+1)^2.

## 4. Zero block: exact stabilizer and positive triangular compression

If the zero block is nonempty, its first weight P shows that the base subset sums are a complete residue system modulo P (their diameter is <2P). Evaluating the product of their K binomials at each primitive 2^j-th root of unity, 1<=j<=K, forces exactly one weight of each valuation 0,...,K-1. Move the pure powers above the last anomalous weight into the middle block. With a one plus the highest anomalous valuation, P0=2^a, c_i=2^i a_i (a_i positive odd, 0<=i<a, a_(a-1)>=3), the support is

    c_0,...,c_(a-1), P0,2P0,...,T/2,
    T+e_0,2T+e_1,...,2^(r-1)T+e_(r-1).

Here S=sum c_i=P0+h0-1, P0<=h0 (the highest anomaly contributes at least P0), T>=2P is dyadic, XT=2^k, and total XT+H-1. If there is no positive tail, distinct valuations alone force vertexhood by successive parity. Thus r>=1.

Let C be the core subset sums, B=C+P0*N_0. C is a complete system modulo P0. Write g_i=e_i-sum_(l<i)e_l, in particular g_0=g>0. The forbidden double sum at each append is h0-g_i-1 if nonnegative. It is below P, and the pure base block supplies every nonnegative multiple of P0 up to 2(P-P0)>h0; no subsequent denomination changes the membership of this small integer. By reflection of C at S, membership of h0-g_i-1 in the base double sumset is equivalent to a difference of two core subset sums congruent to g_i modulo P0 and strictly greater than g_i. With s_z the unique core representative of residue z, the absence condition is precisely s_(z+g_i)-s_z<=g_i for all residues z, equivalent to g_i+B subset B. The same holds for g_i>=h0 since all integers >=h0 belong to B. In particular g stabilizes B. Additive stability by 1 would force B=N_0, hence C=[0,P0-1] and h0=0. Thus g>=2.

Choose integers m_i>=2 such that m_i*c_i is a subset of strictly higher valuation core weights plus a nonnegative multiple of P0. Write g=2^j u with u odd. If j<a, for each i choose d=max(j,i+1), m_i=2^(d-i)u. Since 2^(d-j)g=2^d u stabilizes B and 0 belongs to B, m_i*c_i=2^d u a_i belongs to B. Its residue modulo 2^d forces all lower core bits to vanish, giving the desired subset. If j>=a, use m_i=2^(a-i). Thus m_i<=g when g is even, and m_i<=2g when g is odd. **New choice:** regardless of g, replace the last multiplier m_(a-1) by 2, since 2c_(a-1)=P0*a_(a-1) is already a multiple of P0. This is valid even for a=1.

For completeness reconstruct the refined compression from the adaptive input. Put L=sum_(i<a)(m_i-1)c_i and

    C_* = max{H+1, 2P0, max_i(m_i*c_i)+1, L+2E-H+1},
    U = 2^ceil(log_2 C_*).

We claim T<=U. Otherwise (and also when T=U), each substitution is realized as a binary subset s_i of higher core/middle weights, since its P0-multiple is smaller than U. Let f_i be the i-th core unit vector and z_i=m_i f_i-s_i. Every x+z_i is an alternative integer partition since only unit counts are subtracted and the weight is unchanged. For any alternative y at scale T, process core counts in increasing valuation order, replacing m_i copies by s_i until its count is <m_i. The resulting y' is nonnegative, with

    y-x = (y'-x) + sum t_i z_i,   t_i>=0.

Later substitutions do not alter previously processed coordinates. Replace every difference in a positive relation witnessing nonvertexhood by this sum, omit zero differences and normalize the nonnegative coefficients. It remains a mean-one distribution. Its high projection is nonconstant: the original relation could not freeze all high counts because distinct valuations of the remaining denominations would then freeze all other counts by successive parity, and a reduced row retains its original high projection.

Keep core and tail counts v,b of the reduced rows, and set q=sum 2^i b_i, D=X-q. Since T>=U>H and original rows are feasible, q<=X, so D>=0; its mean is one. Also e.b<=2E, by the tail ratio bound and q<=X. The middle residual at U is

    R_U = DU+H-1-c.v-e.b.

It is divisible by P0 since it agrees with the original residual modulo P0. On D=0 rows it is unchanged and nonnegative. On D>=1 rows c.v<=L and R_U>=0 by C_*. Elementary rows x+z_i are feasible directly at U, with the same core/high projections; keep them separate from the reduced-row bound. The resulting projected distribution has mean middle residual U-P0, since the core and tail means are one. Divide by P0. Expand each nonnegative integer residual greedily in the middle binary denominations (allow arbitrary top count). The expected top count is at least one because all lower greedy digits are binary and the mean residual is the sum of these binary denominations. Split each top coin into two next-lower coins with probability (expected count-1)/(expected count), so its new expected count is one. Proceed downward; untouched lower greedy digits are binary, and the remaining mean weighted sum is the sum of the remaining denominations, so each expected count is at least one before splitting. The bottom mean is one automatically. This finite branching realizes all coordinate means, retaining the nonconstant high projection.

At U the weights are distinct: core weights lie below U, with distinct valuations <a; middle weights have higher valuations, and tail weights are >=U and strictly increasing. Remove center rows and renormalize; Caratheodory supplies at most log_2 U+r other partitions. To double a scale V, insert the pure middle denomination V with count D in each row, and replace tail denominations by 2^i(2V)+e_i. The weighted total of each row increases by V(D+q)=VX and the inserted coordinate has mean one. Lift iteratively to T. Exact index k=log_2 T+r forces T<=U, as claimed. Thus even when T<U originally,

    2^k=XT < 2X C_* <= 4E C_*/g.

## 5. Improved budget, including the odd stabilizer

Recall H=h0+E. If g is even, the four terms in 4E C_*/g admit the following bounds:
- H+1: at most 2H(H+1).
- 2P0: at most 4E h0<=H^2.
- max_i m_i*c_i+1: since max c_i<=h0+P0/2<=1.5h0, at most 6E h0+2E<=1.5H^2+2H.
- L+2E-H+1: since L<=(g-1)(2h0-1), at most (8-12/g)E h0+(4/g)E^2<=2H^2. Indeed, divide by H^2, write t=E/H. The expression is 8t(1-t)+[-12t(1-t)+4t^2]/g; for a nonpositive bracket use 8t(1-t)<=2, otherwise use g>=2 to obtain 2t<=2.

If g is odd, g>=3. The last multiplier 2 saves the decisive budget. The highest anomalous weight c_(a-1) is at least 3P0/2, so

    L <= (2g-1)S - (2g-2)c_(a-1)
      <= (2g-1)h0 + (2-g)P0 - (2g-1).

In particular L+2E-H+1 <= (2g-2)h0+E. Moreover each i<a-1 has c_i<=P0/4+h0-P0<=h0, since the last anomaly already spends at least P0. For the last weight, 2c_(a-1)<=2h0+P0<=3h0. Therefore max m_i*c_i<=2g h0. The four terms in 4E C_*/g are now bounded as follows:
- H+1: at most (4/3)H(H+1).
- 2P0: at most (8/3)E h0<=(2/3)H^2.
- max_i m_i*c_i+1: at most 8E h0+4E/3<=2H^2+4H/3.
- L+2E-H+1: at most (8-8/g)E h0+(4/g)E^2<=2H^2. Normalizing gives 8t(1-t)+4t(3t-2)/g. For t<=2/3 the second term is nonpositive; for t>2/3 use g>=3 to bound the expression by (16/3)t-4t^2<=16/9.

All four bounds, in both parity cases, are at most 2(H+1)^2. Together with the no-zero-block proof this establishes 2^k<2(H+1)^2. Since N-2^k=H-1 is integral, it is at least floor(2^((k-1)/2))-1. QED.

## Scope

The result improves the global normalized lower constant from 1/sqrt(3) to 1/sqrt(2), with constant error rather than O(k). It also improves the standalone near-perfect prefix lemma and eliminates the need for the auxiliary conductor bound on g in this estimate. It does not improve the exact N_8>=421 census or the base-two upper construction, prove the half-exponential scale sharp, or adjudicate Shlyk's separate A/B original-source gates. Independent mathematical review and scoped novelty remain open. No original count increment.

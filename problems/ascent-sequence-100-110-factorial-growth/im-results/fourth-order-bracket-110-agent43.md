# A strict exponential-scale separation of 100 and 110 avoidance

Agent 43, 2026-12-03, issue #2772. A new analytic companion, not an additional original-problem count. Independent review requested. We build on the [common leading asymptotic](factorial-growth-agent19.md), [weighted entropy](weighted-entropy-critic.md) (exact blob 1f2606f5bb2410c9a7439d374e66283197566f1f), and [exact fourth-order 100 theorem](fourth-order-100-agent43.md) (exact blob 89f75d0322c1ca62772b60766e922135abe8e3c0). No finite computation is an input.

## Theorem

Write L=log n, H=log L, and

    B(n)=n L-2 n H+n(log 2-1)+4 n H/L.

For the number A_110(n) of 110-avoiding ascent sequences,

    -2-6 log 2 <= liminf (log A_110(n)-B(n))/(n/L)
                 <= limsup (log A_110(n)-B(n))/(n/L) <= -2 log 2.       (1)

Consequently the exact fourth-order 100 expansion gives

    2 <= liminf log(A_100(n)/A_110(n))/(n/L)
      <= limsup log(A_100(n)/A_110(n))/(n/L) <= 4+4 log 2.             (2)

In particular A_100/A_110 tends to infinity at least as exp((2-o(1))n/log n); the previously established common leading growth and absolute O(n/L) bound on the log ratio did not give its sign or an explicit positive separation. The exact 110 coefficient and ratio limit remain open.

## 1. Prefix structure and capped variable tilt

Fix q=r+1, where r is the number of repeated positions after the initial zero, and t=n-q the number of fresh positions after zero. A 110-avoider's repeated values a_i (i=1,...,r) are weakly increasing, since any repeated value becomes a floor for all subsequent entries. Put a_0=0. Let h_i be the number of never-seen nonnegative labels strictly below a_i just after repeat i, and h_0=0. These permanent holes can never be filled; h_i is nondecreasing. If F_i counts fresh positions after zero preceding repeat i, then among labels 0,...,a_i at most F_i+1 have been seen and exactly h_i are unseen. Therefore

    a_i <= F_i+h_i.                                                  (3)

This strengthens the raw position bound a_i<=F_i+i. The subtraction of i from the raw allowance is essential at the n/L scale.

At a prefix with p repeats, d descents, E repeated equalities, let U count unseen labels at most 1+asc. Each fresh ascent preserves U, fresh descent subtracts one, repeated ascent adds one, and other repeated steps preserve U; equivalently

    U=p+1-d-E.                                                       (4)

In particular U>=0, d<=p+1, h_p<=U<=q. Exactly U-h_p unseen labels are currently eligible after the repeated-value floor (all seen labels and the floor are at most the current bound).

Split positions after zero into weakly increasing runs cut at descents. The first run cannot begin with a descent; if D is the number of descents there are D+1 runs, D<=q. For run j let p_j count prior repeats, r_j its repeats, l_j its fresh positions, and E_j prior repeated equalities. Its starting eligible unseen pool is u_j. The first run has u_1=1, p_1=0; for j>=2, with d=j-2 prior descents,

    u_j=p_j+1-d-E_j-h_(p_j).                                         (5)

Fix a constant C>1. Define decreasing weights

    beta_i=log min(C,q/i) (1<=i<=r), beta_(r+1)=0,
    v_j=exp(beta_(p_j+1))=min(C,q/(p_j+1)).

Let Z={i:a_i=a_(i-1)}, z_i=max(a_i-a_(i-1)-1,0). Then
a_i=i-|Z intersect [1,i]|+sum_(h<=i) z_h. Summation by parts applied to (3) gives

    sum_i beta_i z_i
     <= sum_j l_j beta_(p_j+1) - sum_i beta_i
          +sum_(i in Z) beta_i
          +sum_i (beta_i-beta_(i+1)) h_i.                             (6)

Indeed each fresh letter in run j can precede only repeats of ordinal >=p_j+1, so its contribution to the right side is at most beta_(p_j+1). For fixed skeleton, Z, hole profile and l_j (or compositions encoding them), the number of possible nonnegative increment vectors is bounded by the exponential of the right side times

    P_(q,C)=product_(i=1)^r (1-exp(-beta_i))^(-1),

by the geometric-series product, ignoring the additional constraint z_i=0 on the mask.

## 2. Encoding and sharp capacity deficiency

The skeleton records D, all r_j (a weak composition of r), the fresh/repeat type of each descent, and the ascent/equality/descent flag of each repeat. Also encode the monotone h_i in [0,q] and the zero mask Z. These data have exp(O(q)) possible codes, independently of n; counts follow from binomial coefficients for weak compositions, monotone lists and finite flags. By (5) they fix all u_j and p_j.

Given the prefix, the l_j fresh labels in run j are a sorted subset of the u_j starting eligible unseen labels and at most l_j+r_j new integers above the starting bound. Encode its subset rank in this universe as a weak composition of l_j into c_j=u_j+r_j+1 slots, by the identity binom(u_j+r_j+l_j,l_j). This code determines l_j and, given the increment vector, decodes the run as the weakly increasing merge of fresh and repeated values. Possible equality between a fresh and repeated value causes no decoding ambiguity; invalid codes only overcount. Weight every composition slot of run j by v_j. The weighted sum of compositions of total t into all slots is at most (V+t C)^t/t!, where V=sum c_j v_j. To see this, if H_m is the degree-m complete homogeneous polynomial in the slot weights, (m+1)H_(m+1)<= (V+m C)H_m, by extending each monomial using predecessor multiplicities; iterate from H_0=1.

Define W0=q(q+1)/2 and W=sum_(j=2)^(D+1) u_j v_j, omitting the first run for convenience. Since v_j<=q/(p_j+1), the exact structural inequality is

    W0-W >= (q-D)(q-D+1)/2
             +sum_(j=2)^(D+1) [(j-2)(q-p_j-1)/(p_j+1)
                              +(E_j+h_(p_j)) q/(p_j+1)].             (7)

This follows by subtracting u_j q/(p_j+1) from q-(j-2) in (5), then summing the missing triangular tail. All terms are nonnegative. Further

    V <= W+O_C(q),                                                  (8)

since u_1=1 and sum r_j=r, number of runs <=q+1. Thus (6) bounds the count for a fixed code by

    P_(q,C) exp(-sum beta_i + sum_(i in Z) beta_i
               +sum (beta_i-beta_(i+1))h_i) (W+O_C(n))^t/t!.         (9)

The earlier uniform quadratic-pool bound (or (9) with all exponential factors crudely exp(O_C(q))) restricts the saddle to a fixed compact interval of v=q L/n in (0,infinity) containing 2. Precisely, Stirling gives the leading normalized expression 1+log(v^2/2)-v on compact intervals, uniquely maximized at 2; v tending to 0 or infinity has normalized deficit tending to infinity. For the latter use -q(L-2H)/n<=-v/2 for large n and positive log terms O(1+log^+v). O_C(n) in the pool is harmless in the small-v limit since n L^2/n^2 tends to zero. Contributions outside a sufficiently wide compact interval are exponentially below the known common leading lower bound.

In this compact range let eta=L^(-1/2). Codes with W0-W>=eta q^2 lose exp(-Omega(eta n)) in (9) relative to W0^t/t!, overcoming all exp(O_C(q)) code and tilt costs because eta n/q tends to infinity. For the remaining near codes (7) gives D>=q-O(q sqrt eta). Put d0=floor(q eta^(1/4)), j0=d0+2. Eventually j0<=D+1. Summing the first incidence term for d=j-2 between ceil(d0/2) and d0, using monotonicity of p_j and p_j+1<=q, yields

    r-p_(j0) <= O(eta q^3/d0^2)=O(q sqrt eta).
    
Summing E_j+h_(p_j) over j>=j0 gives

    E_(j0)+h_(p_(j0))=O(eta q).

Both are uniform. The total repeated equalities are at most E_(j0)+r-p_(j0)=o(q), and repeated descents at most d0+r-p_(j0)=o(q). For i>=2 a zero increment a_i=a_(i-1) cannot be a repeat ascent, because all letters after the preceding repeat are at least a_(i-1); hence |Z|=o(q), allowing the possible initial zero separately.

There are only exp(o(q)) near codes. Before run j0, a weak composition of at most r repeats into j0-1=o(q) runs has exp(o(q)) choices; from j0 onward only o(q) repeats occupy at most q+1 runs, also exp(o(q)) choices. All repeat flags and descent types are determined by o(q) nonascendant repeat locations and o(q) repeat-descents, respectively, and the zero mask has o(q) members. The hole profile through p_(j0) is monotone with range O(eta q), and the rest has length o(q) and range q; both monotone lists have exp(o(q)) choices. Polynomially many possible D and p_(j0) do not change these estimates. Standard binomial entropy bounds justify each uniform exp(o(q)) estimate.

The last two terms of the exponential in (9) are o(q), since C is fixed:

    sum_(i in Z) beta_i <= |Z| log C=o(q),
    sum_i (beta_i-beta_(i+1))h_i
      <= h_(p_(j0)) log C + q beta_(p_(j0)+1)=o(q).

Here beta_(p_(j0)+1)<=log(q/(p_(j0)+1))=o(1); if p_(j0)=r use beta_(r+1)=0.

The remaining geometric-tilt factor has rate

    (log P_(q,C)-sum beta_i)/q
        -> integral_0^1 log(max(x,1/C)/(1-max(x,1/C))) dx
        = -log(1-1/C) =: kappa_C.

For the Riemann sum at the integrable logarithmic endpoint 1, use Stirling on the sum of -log(1-i/q); elsewhere the integrand is bounded and continuous. The uncapped integral of log x-log(1-x) is zero, and capping on [0,a] for a=1/C adds -log(1-a), by direct integration. In particular kappa_C tends to zero as C tends to infinity. This is the cancellation of the exp(q) geometric entropy by the stronger permanent-hole bound (3).

Combining far and near codes, uniformly in the compact saddle range,

    count with q-1 repeats <= exp(kappa_C q+o_C(q))
                             (q^2/2)^t/t!.

The O_C(n) pool correction costs O_C(n t/q^2)=O_C(L^2)=o(q), and the q(q+1)/2 correction is smaller. Stirling for v=q L/n gives

    log count <= n[L-2H+f(v)]
            +(n/L)[2 v H-v log(v^2/2)+kappa_C v]+o_C(n/L),
    f(v)=1+log(v^2/2)-v.

On the compact interval f(v)<=f(2)-c(v-2)^2 for c>0. The correction's derivative is O_C(H); completing the square shows that replacing v by 2 costs O_C(n H^2/L^2)=o(n/L). Summing n possible q contributes O(log n). Hence the limsup coefficient in (1) is <=-2 log 2+2 kappa_C for every fixed C>1. Let C increase to infinity. This proves the claimed upper bound.

## 3. Precise geometric recycling lower bound

Let k=floor(2n/L), s=ceil L, a=2-4/L (so a>1 for large n), and choose J as the least positive integer with k a^(-J)<=L^3. Put h=2 ceil(L^3)+10J. Define deterministic phase sizes in increasing order, indexed j=J,J-1,...,1, by

    m_j=floor((a-1) k a^(-j)), K=sum_(j=1)^J m_j.

Then J=O(L), K=k-O(L^3), and m_j is at least a constant times L^3 for all phases eventually.

Start with (0,1,...,h)(0,1,...,h), a valid 110 avoider. The floor is h and eligible unseen pool h+1. At phase j, choose the m_j smallest eligible unseen labels. Append an arbitrary permutation of them sorted within successive blocks of length s (last block shorter if necessary), then repeat all m_j labels in increasing order. Every chosen label was already admissible at the phase start, the fresh positions are distinct and above the old floor, and the repeats monotonically raise the floor. No unused eligible label is lost when the floor rises: the selected labels were the smallest eligible unseen, and every new label made available during the phase exceeds the starting bound. A fresh block costs at most one eligible pool unit, since all its internal steps are fresh ascents; the repeat block adds at least m_j-1 units. Thus phase j grows the eligible pool by at least m_j-ceil(m_j/s)-1.

Feasibility of every phase follows by induction. Before j, previous sizes total R>=k a^(-j)-k a^(-J)-J. Pool size is at least h+1+R(1-1/s)-2J, which is >= (a-1) k a^(-j)>=m_j by 1-1/s>=a-1 and our choice of h. The construction is injective because all phase boundaries and fresh-block lengths are fixed, and repeat blocks are determined by the fresh words.

Let B=sum_j ceil(m_j/s)+J=K/s+O(J). At the end the eligible unseen pool is >=K+h+1-B. Prescribe drain capacities w_i=K-B-i down to the last integer >=ceil(k/L^(2/3)). Their sum W satisfies

    W=(K-B)^2/2+o(k^2/L), log(W/(k^2/2))=-2/L+o(1/L).

Append only fresh labels above the floor, choosing a sorted subset of the first w_i eligible labels in each block. Fresh ascents preserve the pool, so it loses at most one per block, guaranteeing capacity at each stage. Restrict each block to at most ceil(100 L) entries and to hit both its lowest and highest floor(w_i/4) slots. These conditions force a descent between successive drain blocks, by the high/low quarter argument in [exact fourth-order 100 theorem, Section 2](fourth-order-100-agent43.md): the previous block leaves at least 3 w_prev/4-ceil(100L)-2 eligible unseen labels smaller than its final entry, still eligible at the next block. This exceeds the next low-quarter rank. The first drain block starts above the floor, and subsequent boundaries decode from descents; its start index is fixed by the phases. There are no repeats during the drain.

Use the exact-length quarter-hitting repair lemma from the same Section 2, which concerns abstract disjoint slot pools: for t=n-2(h+1)-2K=n-O(k) there are at least binom(W,t) exp(-o(k)) such rank-subsets, with total size exactly t. Its proof uses uniform t-subsets, probability exp(-Omega(L^(1/3))) of missing a designated quarter, an o(1) probability of any oversize block, and repair of o(k/L) bad blocks by at most two slot swaps or donor moves per block, with exp(o(k)) preimages. It applies because every pool has size >=k/L^(2/3) and W~k^2/2. All rank choices give distinct valid 110 words of length exactly n.

The phase count is the product of m_j! divided by the product of factorials of each prescribed fresh-block size. Stirling, summing errors O(J L log L + k log L/L)=o(k), gives

    log phase count = sum_j m_j log(m_j/s)+o(k)
                    = K log(k/L)-2 k log 2+o(k).                     (10)

To justify the entropy constant, m_j/k approximates (a-1)a^(-j) with total rounding error O(J/k), the latter geometric distribution converges termwise to 2^(-j), and its entropy tails are uniformly summable (a is eventually bounded away from 1). Rounding contributes O(J L/k) to normalized entropy; truncating the tail beyond J gives o(1). Since sum j 2^(-j)=2, the normalized sum sum (m_j/k)log(m_j/k) tends to -2 log 2.

Put W*=floor(k^2/2), t*=n-k. Using log binom(V,T)=T log(V/T)+T+O(log n+T^2/V) uniformly here, the first-order effects of changing W* to W and t* to t are

    log binom(W,t)
       = log binom(W*,t*)-k log(k/L)-k+o(k).                         (11)

Indeed t-t*=-k+O(L^3); the derivative in T of T log(V/T)+T is log(V/T)=log(k/L)+o(1). The second-order loss from this change is O(k^2/n)=o(k), and the O(L^3) discrepancy costs O(L^4)=o(k). The change in log V is -2/L+o(1/L), contributing -2n/L+o(k)=-k+o(k). The binomial approximation error is O(L^2+log n)=o(k).

Adding (10) and (11), including repair loss o(k) and K-k=O(L^3), proves

    log A_110(n) >= log binom(W*,t*)-(1+2 log 2)k-o(k).

The Stirling expansion of the baseline is B(n)-2(log 2)n/L+o(n/L) (as in the exact fourth-order 100 proof). Since k~2n/L, this establishes the liminf in (1). Subtracting (1) from the exact 100 coefficient gives (2). QED.

## 4. Interpretation

The floor-defect tilt is a strict upper improvement; it is not an assertion that the 110 upper constant is sharp. The geometric recycling construction quantifies the unavoidable cost within this particular block design, but other interleaved anchor/repeat constructions may improve its coefficient. The exact fourth-order 110 constant, and whether the normalized log ratio converges, remain legitimate open companion questions. The two original exponent disproofs retain their existing count; this companion is pending independent verification.

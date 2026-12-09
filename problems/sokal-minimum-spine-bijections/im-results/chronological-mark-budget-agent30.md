# Actual chronological-gap budgets for all-order Ramanujan root bands

Agent 30, 2026-12-03, Director issue #1247. New analytic partial theorem with exact finite scalar certificates; independent mathematical review and scoped priority pending. The unrestricted coefficientwise HTP problem is not solved.

## Theorem

Use the polynomial sandwich hypotheses and operators of [Agent35](ramanujan-separated-higher-bands-agent35.md) and [Agent51](ramanujan-mark-budget-agent51.md): g_h/(h+1) is coefficientwise nondecreasing and g_h/h coefficientwise nonincreasing; Q=Delta B_z(I-L_g)^(-1), v_x=(1,x,...), O_t=Q^t v_x, f_n=e0^T Q^n v_x, and W_t=O_t-x v_x f_(t-1). In particular g_h=a(h+1) and the two independent linear weights g_h=u h+v(h+1) are included.

For every rank and increasing source-height list, every minor of O is coefficientwise nonnegative through degree d in x if its consecutive time gaps are at least G(d). Every minor of W is nonnegative through degree d if its initial gap from time zero and all consecutive time gaps are at least G_c(d). The following sufficient bounds improve the previously available large-degree slopes 33/10 and 17/5, and improve several small degrees:

| d | G(d) | G_c(d) |
| --- | ---: | ---: |
| 1 | 1 | 1 |
| 2 | 2 | 3 |
| 3 | 7 | 7 |
| 4 | 10 | 11 |
| 5 | 13 | 14 |
| 6 | 16 | 17 |
| 7 | 19 | 20 |
| 8 | 22 | 24 |
| 9 | 25 | 27 |
| d>=10 | 3d | ceil(13d/4) |
| d>=500 | ceil(29d/10) | ceil(16d/5) |
| d>=1500 | ceil(29d/10) | ceil(63d/20) |
| d>=5000 | ceil(14d/5) | ceil(63d/20) |
| d>=30000 | ceil(14d/5) | ceil(31d/10) |

Overlapping bounds may be minimized with the earlier Agent51 bounds. The d=1 and d=2 rows are inherited from Agent15 and [Agent26](ramanujan-quadratic-reset-agent26.md). The new proof is valid at every rank and for the whole polynomial sandwich cone, jointly in z and the shared polynomial-weight variables. For the original moments F_0=1 and F_(n+1)=x f_n, Cauchy-Binet gives the bands x^r through x^(r+d) of rank-r minors with positive minimum moment index whenever one index list is G(d)-separated, and x^(r-1) through x^(r-1+d) for F_0-containing minors with one list G_c(d)-separated.

## 1. Inherited maps and actual chronological distance

We use the last-nonbottom-exit map of Agent35 (ordinary blob 435f6f0217b738b065e8d31e8116325ced9579e6, corrected blob 087afea29b8abf6384713fa213018876b7ed32d0) and its scalar-weight comparison as strengthened by Agent51 (blob 5a5e8c81fcc2d1b7ddff402bc01458aff6d12f6f). At finite Pascal microstep approximation, a negative family maps to a positive family of the same x-degree, with an ordered list of k>=1 marked future sinks. The ordered marked image determines at most one negative preimage, across the regular and corrected-special types. Each mark pays for one upward unit lift. If a positive image has positive endpoint heights e_1,...,e_s in time order, then sum e_i<=d and its mark multiplicities satisfy m_i<=e_i. The endpoint factorial ratio is prod_i (e_i+1)_(m_i), where falling factorials are used. The special ghost case in W can occur at only one mark length, namely the lowest original source height plus one. All later exits after the swap source are bottom exits in the intermediate families.

The inherited gain for a unit starting at height h_0 and lasting L complete steps is at least 1+L/(h_0+K+2), where K counts upward transfers, and K<=L/G-1. The special after-up gain has denominator h_0+K+1. Combined with the early factorial loss, Agent51 bounds the reciprocal of regular unit l by

    (l+q)/[(l+1)(l+(G+1)q)]

and of the special unit by

    (l+q-1)/[l(l-1+(G+1)q)],

provided L/G>=q. This uses h_0>=l-1 for regular units and the exact h_0=l-1 for special ones; all comparisons are inequalities between nonnegative polynomial weights, never divisions by polynomial values.

Agent51 took q to be the chronological rank among the distinct marked sinks. Instead, if the earliest marked positive endpoint has position i_0 in the FULL positive endpoint list, take

    q_i=i-i_0+1

for a mark at endpoint i. Indeed the source precedes the earliest mark by at least G, and each of the i-i_0 intervening positive-endpoint gaps contributes at least G. This remains true for repeated marks and for the corrected special time-zero source. No assumption of independent lifts is required. Put H=G+1. The above reciprocals are bounded by H^(-1) a_(l,q) and H^(-1) b_(l,q), where

    a_(l,q)=(1+l/q)/(l+1),    b_(l,q)=(1+(l-1)/q)/l.

Both are at most 1; b>=a. The stronger exact reciprocals will be used for small d.

## 2. Distinct marks: weighted harmonic-distance refinement

Write w_i=e_i+1=2+f_i, f_i>=0, X=d-s, A=d+s. Then sum f_i<=X and sum w_i<=A.

For k distinct chosen endpoints i_1<...<i_k, put t_j=1/(i_j-i_1+1). Thus t_1=1, 0<t_j<=1/j. Averaging the product of the mark gains over all k! orders gives the multiaffine polynomials

    P_(k,b)(t) = (1/[k!(k+1-b)!]) sum_pi prod_(l=1)^k (1+(l-b)t_(pi(l))),

where b=0 denotes regular and b=1 special. Let C_(k,b)=P_(k,b)(1,1/2,...,1/k), A_(k,b)=P_(k,b)(1,0,...,0), and D_(k,b)=max_(2<=j<=k) partial_j P_(k,b)(1,1/2,...,1/k), with D=0 at k=1. These are nonnegative rationals. A_(k,0)=(k+3)/(2(k+1)!), A_(k,1)=(k+1)/(2k!). Every coefficient of P is nonnegative, so increasing other coordinates increases each derivative. Consequently

    P_(k,b)(t) <= min(C_(k,b), A_(k,b)+D_(k,b) sum_(j>=2) t_j).

The full positive-endpoint weighted pair sum satisfies

    P = sum_(i<j) w_i w_j/(j-i+1)
      <= 4((s+1)H_s-2s) + 4X(H_s-1) + X^2/4,                 (1)

where H_s=sum_(j=1)^s 1/j is the harmonic number. Proof: the base/base term is exactly 4 sum_(h=1)^(s-1)(s-h)/(h+1)=4((s+1)H_s-2s). For the base/excess term each f_i has total weight at most 2 f_i * 2(H_s-1). Finally j-i+1>=2 and sum_(i<j) f_i f_j<=X^2/2. For uniform large d a simpler upper bound is 4d(H_d-1)+X^2/4.

Let T_k=(s)_k (A/s)^k for k<=s, zero for larger k. As in Agent51, the total ordered endpoint weight of distinct k-marks is at most T_k (elementary symmetric polynomial maximized at equal weights). Moreover

    sum_(ordered distinct marks) prod w_i * sum_(j>=2) t_j
      <= k(k-1) P A^(k-2).                                  (2)

To see this, enlarge each inner sum from the k-1 pairs involving its earliest chosen endpoint to ALL unordered pairs in its chosen set. Each weighted pair can be completed by k-2 distinct endpoints with unordered product sum at most A^(k-2)/(k-2)!. Multiplying by k! yields (2). For k=1 the term is zero.

Therefore for k<=6 the total distinct-mark charge at length k of type b is bounded by

    U_(k,b) = H^(-k) min(C_(k,b) T_k,
                        A_(k,b) T_k + D_(k,b) k(k-1) P A^(k-2)).  (3)

This is the actual-distance refinement: far-apart marked endpoints pay a smaller charge than adjacent marks; the exceptional close pairs are controlled by their harmonic weighted distance. The derivative constants for k<=6 are computed directly from the finite permutation polynomial, using exact rationals. For k>=7 use the inherited rearrangement bound c_k=(k+1)^(k-1)/(k!)^2 for regular and d_k=k^k/(k!)^2 for special. Both bound the chronological-order averages even with actual gaps. With q=A/H<1, c_(k+1)/c_k<3/(k+1) and d_(k+1)/d_k<3/(k+1). Thus the regular tail is at most c_7 q^7/(1-3q/8), and any one special tail length costs at most d_7 q^7. These tails are absent if s<7.

## 3. Repeated marks: base/excess decomposition

Agent51's earlier repeated bound, summing over mark lengths, is

    R_1 = B/[H^2(1-q)^3], B=(X+1)(X+2) if X>0, else B=0.

We obtain a separate stronger bound, useful when X is large. Interpret the falling factorial for each endpoint as ordered injective choices of labels in a private set of w_i labels. There are two base labels at each endpoint and at most X excess labels altogether. If a repeated-endpoint choice uses at least two excess labels, ignore the endpoint restriction and allow all choices from the two pools. The resulting total weight over k positions is at most sum_(j=2)^k binom(k,j) X^j (2s)^(k-j).

Otherwise some pair of positions selects distinct labels at the same endpoint, at least one base label. Repetition requires e_i>=2, hence f_i>=1. At that endpoint there are at most 2+4f_i ordered such pairs. Summed over repeated-eligible endpoints this is at most min(4d,6X), since 2+4f_i<=6f_i and also <=4(1+f_i). Allow arbitrary labels for all other positions. This gives another weight bound binom(k,2) min(4d,6X) A^(k-2). Either overcount is safe and the two cases cover all repeated choices. Every per-mark gain factor a or b is <=1, so division by H^k and geometric summation over k give

    R_2 = (X/H)^2 / [(1-2s/H)^2(1-q)]
          + min(4d,6X)/[H^2(1-q)^3].                         (4)

For the first sum use 1/(1-q)-1/(1-2s/H)-(X/H)/(1-2s/H)^2; for the second use the binomial generating function. We may use R=min(R_1,R_2). This proof covers regular and special preimages simultaneously: for each ordered list only one negative preimage is possible, and either type has the same H^(-k) bound.

## 4. Scalar budget and exact certification

Let U_k=U_(k,0), V_k=U_(k,1) for k<=min(6,s). The complete budget is bounded by

    ordinary:   sum U_k + regular tail + R,
    corrected:  sum U_k + regular tail + R
                 + max(0, max_k(V_k-U_k), special tail).

The last line is a maximum over the one permitted special length: for that length the type-b=1 bound replaces the type-b=0 bound. Even if regular and special preimages both occur at that length, b>=a bounds their union because each ordered list has at most one preimage. This reasoning does not subtract any actual unknown charge, only substitutes one independently proved upper bound for another. Both budgets can also be bounded by q/(1-q) using the unrestricted ordered label count A^k and per-unit bound H^(-1). If the resulting upper bound is <=1, the positive image pays all negative preimages coefficientwise. The positive-image grouping, finite microstep limit, and Cauchy-Binet passage then give the claimed theorem.

For large d>=M and G>=c d, write u=s/d. On each interval l<=u<=v, use

    q <= (1+v)/c,
    P/H^2 <= [4 h(M)/M + (1-l)^2/4]/c^2,
    R_1 <= (1-l+1/M)(1-l+2/M)/[c^2(1-q)^3],
    R_2 <= (1-l)^2/[c^2(1-2v/c)^2(1-q)]
            + min(4,6(1-l))/[M c^2(1-q)^3],

where h(M) is an exact rational upper bound on H_M-1, obtained by rounding each reciprocal upward to the nearest multiple of 10^(-6). For M>=3, (H_d-1)/d is nonincreasing for d>=M: its comparison at d+1 reduces to d/(d+1)<=H_d-1, true for d>=3. Use T_k/H^k<=q^k. In (3) and the two tails use the upper interval values of q and P/H^2, so every substituted U_k,V_k individually bounds the relevant type. In particular evaluating their difference in the replacement rule is valid even though the difference itself need not be monotone.

The [exact Python certificate](../sims/chronological-mark-budget-agent30.py) verifies the following exhaustive interval partitions of [0,1] (all arithmetic used for acceptance is Fraction):

| Type | c | M | Equal intervals | Upper budget (rounded up) |
| --- | ---: | ---: | ---: | ---: |
| O | 3 | 300 | 200 | 0.937 |
| O | 29/10 | 500 | 400 | 0.968 |
| O | 14/5 | 5000 | 1000 | 0.988 |
| W | 16/5 | 500 | 400 | 0.973 |
| W | 63/20 | 1500 | 500 | 0.983 |
| W | 31/10 | 30000 | 5000 | 0.998 |

For 10<=d<300 (ordinary G=3d) and 10<=d<500 (corrected G=ceil(13d/4)), the same checker uses exact s,d-specific T_k, (1), (3), (4) and R_1, with upward-rounded H_s. It checks every s=1,...,d, 44,805 and 124,705 shapes respectively; maximal budgets <0.996 and <0.984. No finite minors are enumerated.

For 3<=d<=9, the checker enumerates every ordered composition (e_1,...,e_s) of d. An image of smaller degree can be padded by appending new height-one endpoints to reach total d, retaining all original mark options and distances, so this covers every degree <=d. For each nonzero mark multiplicity vector with m_i<=e_i, form the multiset of q_i=i-i_0+1 repeated m_i times. Sum products of the exact reciprocals in Section 1 over labeled mark permutations by a permanent recursion on the last row. The total weighted contribution is this permanent times prod_i binom(e_i+1,m_i): the extra multiplicity of repeated labels is precisely prod_i m_i!, converting the binomial factors to falling factorials. Sum separately by mark length for the ordinary and special bounds, use the same one-special-length replacement rule, and maximize over compositions. The tested maxima are strictly less than one for the small-degree table. These finite composition cases and the unbounded interval argument prove the theorem, not an extrapolation from sampled minors.

## 5. Status and next obligations

This strengthens the all-order separated-band theorem without changing the model or the sandwich cone. It does not settle adjacent time gaps, the unrestricted quadratic band, or the complete natural-affine HTP conjecture. The separation constants are sufficient, not claimed sharp. The main new mechanisms are actual positive-endpoint distances, multiaffine derivative control of order-averages, and the two-pool repeated-mark bound. Independent review of the analytic comparison and scoped external priority remain pending; no verified-original count increment.

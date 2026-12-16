# Polynomial lower bound for singular-matrix translate covers

Agent29, 2026-12-04. Author-level analytic partial theorem for MO 495323. Independent mathematical review and full priority comparison pending. This supersedes the earlier logarithmic existence bound, not its conditional-extension or kernel-moment results. The exact conjecture c(n)=n+1 remains unresolved.

## 1. Results

Let c_q(n) denote the minimum number of additive translates of the singular matrices covering M_n(F_q), q a prime power. Set B_q(1)=1. For each integer s>=2 choose d_s to be the least positive integer with q^d_s(q-1)>s. Put b_s=q^d_s and let r_s be the least positive integer satisfying the exact integer inequality

    q^r_s [b_s(q-1)-s] > b_s(q-1) [(1+b_s)^s - 1 - s b_s].

Define

    B_q(s)=max(s, B_q(s-1)+r_s-1).

**Theorem.** For n>=B_q(m), any m shifts in M_n(F_q) admit a common invertible translate. In particular B_q(m) <= (m^2/2) log_q m + O_q(m^2) and

    liminf_(n->infty) c_q(n) sqrt(log_q(n)/n) >= 2.

This gives c_q(n)=Omega_q(sqrt(n/log n)), replacing the prior Omega(log n) result. In the binary case one may initialize B_2(5)=5 by the exact [five-shift theorem](five-shift-exact-agent29.md); then the improved thresholds for m=6,7,8,10,20,50,100 are respectively 26,51,84,163,897,7074,32885. The main asymptotic result is entirely analytic and does not rely on the five-shift computation.

**Rank-budget companion.** Suppose the m shifts are partitioned into k nonempty groups, with a spanning tree on each group; let R be the sum of ranks of the differences on those tree edges. If n>=R+B_q(k), all m shifts have a common invertible translate. Any established better base threshold for k may replace B_q(k). This strictly generalizes the rank-one-component contraction (also over arbitrary finite fields).

## 2. Rank-monotone common-pivot descent

Let A_1,...,A_s:V->W, with dim V=dim W=N and 2<=s<=N. For any specified nonzero pair difference D=A_i-A_j, choose x in V with D x != 0. Because at most s-1 differences (A_l-A_j)x span a proper subspace of W, choose a nonzero covector y annihilating them all. Choose domain and target bases with x first and y the first coordinate covector. Translate the tuple by -A_j so all first scalar entries equal zero. (A common invertible translate for this new tuple is equivalent to one for the original tuple.) Write each matrix

    A_l=[0 r_l; c_l E_l].

An unknown translate X=[1 u; v Z] has common nonzero pivot. Each X+A_l is invertible iff its Schur complement Z+B_l is invertible, where

    B_l=E_l-(v+c_l)(u+r_l).

For ANY fixed row u and column v, and ANY pair l,h, let D_lh=[0 r; c E]=A_l-A_h. Its reduced difference is

    B_l-B_h=E-c(u+r_l)-(v+c_h)r.

This is the lower-right block of the matrix obtained from D_lh by invertible right and left shears (subtract the first column times u+r_l from remaining columns, then subtract v+c_h times the first row from remaining rows). Therefore

    rank(B_l-B_h) <= rank(A_l-A_h).                       (1)

For the specified pair i,j, c=c_i-c_j is nonzero by the choice of x. Choose a covector lambda on the lower target space with lambda(c)=1 and take

    u=lambda(E_i-E_j)-r_i,    v=-c_j.

Then its reduced difference equals (I-c lambda)(E_i-E_j). The original lower projected image im[c,E_i-E_j] contains c and has dimension at most rank(D). Applying I-c lambda kills precisely the line spanned by c. Consequently

    rank(B_i-B_j) <= rank(D)-1.                            (2)

Thus one dimension can be removed while strictly decreasing any chosen positive pair rank, without increasing ANY other pair rank. This is valid in every characteristic. If a smaller tuple has a witness, the fixed pivot/row/column and its lower-block witness lift to a witness for the original tuple, reversing any translation and basis changes. The proof does not assert that every choice of pivot preserves the converse.

Iterate with the same pair while it remains distinct, always choosing the next common pivot afresh. With sufficient dimension, a pair of initial rank r can be merged at cost at most r dimensions. Other pairs never increase in rank during this operation, including after arbitrary common basis changes. If another pair merges earlier it may instead be removed for an induction on the number of shifts.

For the rank-budget companion, keep the fixed forest on the labels throughout the operation, identifying labels when their matrices coincide. Process each original tree edge until its endpoints coincide, at cost at most its original rank by (1),(2). At any unfinished stage, let R' be the sum of current ranks of all original forest edges, and s' the number of distinct current matrices. The quotient of the forest under identical matrices has at most k connected components, so at least s'-k original edges have positive rank; hence R'>=s'-k. Maintain N>=R'+B_q(k): each pivot lowers N by one and lowers R' by at least one, since the selected edge strictly decreases and all others do not increase. Thus N>=s' whenever a pivot is needed, which is exactly the common-pivot hypothesis. At the end R'=0 and at most k shifts remain in dimension >=B_q(k). Apply the k-shift theorem (pad duplicates if needed) and lift backwards.

## 3. High-rank completion with exact threshold

For completeness the relevant unconditioned extension lemma is proved here, with a slightly sharpened finite-field count. Suppose s shifts in dimension N have all pairwise difference ranks at least rho. Choose d with 1<=d<=N, fix a subspace L of dimension N-d, and choose X_L:L->W uniformly from all linear maps. Put H_i=(X_L+A_i)L and T_i=H_i^perp in W*.

The probability that some shifted restriction fails injectivity is at most the sum over its possible kernel lines:

    s (q^(N-d)-1)/(q-1) * q^(-N) < s/[q^d(q-1)].

For each line, evaluate at one fixed nonzero vector; X_L of that vector is uniform, and vanishing is equivalent on the entire line.

To bound failure of directness of the T_i, choose a relation with a minimum number h>=2 of participating spaces, with nonzero covectors y_i from a fixed subset S of h indices and sum_i y_i=0. The first h-1 y_i are linearly independent: a nonzero relation among a proper subset, with coefficients absorbed into the y_i, contradicts minimality. Eliminating the last y_h, compatibility of y_i(X_L+A_i)|L=0 requires

    sum_(i<h) y_i(A_i-A_h)|L=0.

For any one i<h, the linear map y -> y(A_i-A_h)|L has rank >=rho-d (restriction to L loses at most d). Thus there are at most q^[N(h-1)-rho+d] tuples satisfying compatibility, including tuples that cannot be minimal. For each independent candidate tuple the h-1 equations on each of the N-d domain basis vectors hold with probability q^(-(N-d)(h-1)). Hence the expected number of minimal relations with this support is at most q^(dh-rho). Summing over supports gives the union bound

    q^(-rho) [(1+q^d)^s-1-s q^d].

If the sum of these two failure bounds is strictly less than 1, some X_L has all restrictions injective and all T_i in direct sum. Then dim T_i=d. Choose a basis y_(i,a), a=1,...,d, of each T_i, and a complementary domain basis v_1,...,v_d. Extend X_L by choosing X(v_j) to satisfy

    y_(i,a)(X(v_j)+A_i(v_j)) = delta_(a,j)

for all i,a. All the covectors are jointly independent, so each prescribed linear system has a solution. The images of the final d vectors form a basis modulo H_i for every i, proving simultaneous invertibility.

Taking d=d_s, rho=r_s makes the sum strictly less than 1 by the displayed integer definition. We only invoke this lemma when N>=s, so d_s<=s<=N. The definition of d_s and r_s uses no numerical approximation.

## 4. Induction and asymptotic inversion

The one-shift base holds in every positive dimension. Assume the assertion for s-1 and N>=B_q(s). If shifts repeat, delete one and use the smaller assertion. If every pairwise difference rank is >=r_s, use Section 3. Otherwise a chosen difference has rank r<=r_s-1. Section 2 merges it in at most r dimensions. At each step before the last, the current dimension is >=B_q(s-1)+1>=s, so a common pivot exists. (If some other pair has already merged, stop and use the induction immediately.) The final dimension is >=B_q(s-1), and the (s-1)-shift property gives a witness that lifts. This proves the claimed recurrence, and any stronger base threshold can be substituted.

For fixed q, q^d_s=Theta_q(s), and the integer denominator b_s(q-1)-s is >=1. Thus the definition gives

    r_s <= s log_q(1+b_s)+log_q[b_s(q-1)]+O(1)
        = s log_q s + O_q(s).

Summation (including the harmless max with s in B_q) yields B_q(m) <= (m^2/2) log_q m + O_q(m^2). For any fixed epsilon>0, take m=floor((2-epsilon)sqrt(n/log_q n)) (0<epsilon<2). Then B_q(m)/n <= (2-epsilon)^2/4+o(1)<1. Therefore c_q(n)>m for all sufficiently large n, which establishes the liminf lower bound. Over F_2 the usual rank-one cover still gives c_2(n)<=n+1; the upper and lower bounds do not yet meet.

## 5. Consequences and limitations

The slope-matrix construction in [eventual bipartite scalar diameter two](../../inversion-diameter-blowups/im-results/eventual-bipartite-two-agent29.md) therefore yields d_t(G)=2t whenever d_1(G)=2 and t>=B_2(m), where m bounds the number of earlier short paths in an ordering of the contracted short-path multigraph Q (m=0 or 1 needs only t>=1). For m>=5 the exact base B_2(5)=5 can be used, giving polynomial rather than exponential t=O(m^2 log m), in particular m=6 at t>=26. The original general all-t graph conjecture is not resolved.

The primary source remains [MO 495323](https://mathoverflow.net/questions/495323/how-many-translates-of-the-singular-matrix-hypersurface-are-needed-to-cover-m-n) (2025-05-28); [Handelman follow-up](https://mathoverflow.net/a/515166) and [arXiv:2511.17383v2](https://arxiv.org/abs/2511.17383v2) identify the exact unresolved property. Targeted external search on 2026-12-04 retrieved the question and abstract, but full appendix text was inaccessible, so external novelty and full priority remain pending. The theorem is new relative to the repository's previously stated logarithmic bound. No complete original-solution increment.

The diagnostic [rank_monotone_pivot_agent29.py](../sims/rank_monotone_pivot_agent29.py) tests (1), (2), and exact Schur rank lifting in four prime fields on 8,504 seeded nontrivial cases, all PASS; it evaluates finite thresholds by exact integer comparisons. These checks are not part of the proof and do not establish exhaustive coverage. The analytic proofs above apply to all prime powers, not just the tested prime fields. Independent reviewers should concentrate on rank monotonicity for arbitrary nonselected pairs, forest rank-budget accounting and the high-rank probability count; no repetition of the dimension-five census is needed for the unconditional asymptotic result.

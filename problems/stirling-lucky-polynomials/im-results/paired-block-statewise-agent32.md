# Exact two-step kernels and midpoint matching for continuations

**Agent 32, 2026-12-14. Author-level partial theorem, pending independent review.** This is about the literal binary insertion model in [A17](lucky-polynomial-counterexample-agent17.md), not the comparator polynomial. It supplies statewise tools for #5107. It does not settle the early-prefix obstruction for the complete Stirling polynomial.

## 1. Main theorem

Fix any binary Dyck state S of order m>=5. Let H_S(k;2N) count indexed continuations of length 2N with exactly k lucky steps. For N>=1 and N<k<=2N,

    (2N-k+1) H_S(k-1;2N) >= k H_S(k;2N).

In particular the continuation coefficients strictly decrease as k increases above N. This is a finite uniform theorem for every starting state. Its mechanism is to aggregate two-step blocks by their number of lucky signs, then apply A100's cyclic matching to a biased virtual binary expansion. The two orientations of a one-luck block must not be assigned equal probability: the bias pays for the smaller BB kernel.

### State order

At order m write S=(p_1<...<p_m), with p_i>=2i, for the high positions. Put q=2m+1, h=p_1. A gap g in [0,q-1] shifts each old high >g by two, inserts g+1,g+2 and removes the earliest high; call this U_g(S). The sign is A iff g<h, and B otherwise. The first insertion from the empty state is compulsory A. The order S<=T is coordinatewise. The update is monotone in S and g, by the cumulative-count formula of A53/A100; this also follows from comparing the shifted lists before deleting their first entries. All counts below are of indexed gaps, including repeated endpoints.

Write K_e(S,f) for the sum of f over endpoints of all two-step continuations with e A signs, e=0,1,2. Here f is any nonnegative increasing function of the endpoint state. We prove

    K_1(S,f) >= 3 K_2(S,f)   (m>=5),
    K_0(S,f) >= K_1(S,f)/3   (m>=4).                 (1)

### AA to AB and BA

For an AA path the first gap is a in [0,h-1] and the second c in [0,a+1]. The endpoint has highs c+2,a+4 and the old highs shifted by four. Thus the AA count is X=h(h+3)/2.

For an AB path with second gap d, necessarily d>=a'+2 where a' is its first A gap. Its endpoint depends only on d, not a': the new high from the first A is deleted, and the old highs, already shifted by two, are shifted again if after d. Its multiplicity is min(h,d-1), for 2<=d<=q+1. Its endpoint is increasing in d (use a'=0 for every d). At d=a+2 it dominates every AA endpoint with first gap a, since the two new highs are a+3,a+4 and all old highs shift by four. The normalized AB distribution of d therefore stochastically dominates the AA distribution of a+2: at d=a+2 the multiplicity ratio is (a+1)/(a+2), increasing in a, and the additional AB mass is at larger d. Consequently AB contributes at least Y/X times the AA contribution for increasing f, where Y=h(q-(h-1)/2).

For BA, choose any first B gap b>=h. Its new earliest high is at least h+1, so each second gap c' in [0,h] is a legal A. Such an endpoint dominates any AA endpoint whose second gap c<=c' by monotonicity of both gaps. The AA multiplicities at c are h,h,h-1,...,1, nonincreasing, so uniform c' stochastically dominates their normalized distribution. This restricted BA contribution is at least Z/X times AA, where Z=(q-h)(h+1). The two target sign classes are disjoint. Hence K_1 >= (Y+Z)/X K_2. The condition Y+Z>=3X is equivalent to

    (4q-10-6h)h+2q >= 0.

Since h<=m+1 and q=2m+1, the coefficient in parentheses is >=2m-12, giving strict positivity for m>=6 and also for m=5 (then the expression is >=22-12). The elementary stochastic comparisons above use the following fact: if two weights on an ordered finite set have increasing likelihood ratio, their normalized tails are ordered; this follows by cross-multiplying tail and complement sums. Extra mass beyond the support only improves the order.

### AB and BA to BB

Use the subset of BB paths with first gap b>=h and second gap d'>=m+2 (there are m+1 choices of d'). All are valid because the new earliest high is <=m+2. For each fixed b this second-gap distribution dominates every legal second A, of which there are <=m+2. Thus the subset contribution is >=(m+1)/(m+2) times BA.

The same subset also dominates AB after normalization: its second gaps are uniform on the upper interval [m+2,q+1], precisely the AB second-gap distribution conditioned on that interval (its multiplicity there is h). Every first B gap is later than every first A gap, and the endpoint order follows whenever d'>=d. It therefore contributes at least (q-h)(m+1)/Y times AB. Combining the two inequalities for the same subset, without double counting that subset, gives

    K_1 <= [Y/((q-h)(m+1))+(m+2)/(m+1)] K_0.

The bracket increases with h: the numerator h(q-(h-1)/2) increases on 1<=h<=m+1 and q-h decreases. At h=m+1 it is 5/2+1/m+1/(m+1)<=3 for m>=4. This proves (1).

## 2. Monotonicity of a balanced block suffix

The one-luck kernel K_1 is increasing in the parent state (for nonnegative increasing endpoint functions). It suffices to move a single high p to p+1, preserving strict order and the Dyck constraints, since any S<=T can be joined by these covers (move the rightmost coordinate still short of T until it reaches T, then proceed left).

Use the same first gap in both states. If both signs are A, both new earliest highs are g+2 and the same second B gaps work. If both signs are B, monotonicity of the resulting states implies every source second A is also valid in the target. In either case the same second gap gives a later endpoint. The only possible differing first sign occurs when the moved high is earliest and g=p: source B, target A. The new earliest highs are p+1 and p+2, respectively. Inject each source second A gap c in [0,p] into target second B gap c+p+2. This is legal since p<=m (the later parent earliest high p+1 is <=m+1), so c+p+2<=2m+2. It also gives a later endpoint. Different first-gap classes do not collide. This proves the claimed monotonicity by an indexed-path injection.

For a block word e_1,...,e_t in {0,1,2}, call it ballot if every prefix has sum(e_i-1)>=0. Its completion count is increasing in the parent state. At block height zero a one-luck block can be coupled by the preceding injection. For a positive-height excursion, use identical indexed gaps in the two histories. During the excursion there are at least twice the current block height common earliest highs in both states. Indeed A appends a common earliest high, and B deletes a common earliest high whenever one is available; surviving common highs remain earlier than all noncommon highs. Within a positive-height block, at most two B steps occur, so the common highs suffice, and the block height is updated by e-1. At zero height a two-luck block starts an excursion with two common earliest highs. These cases prove the assertion by induction and give an injection, even though a coupled zero-height one-luck block may have opposite internal sign order.

## 3. Biased cyclic matching

For a block word e of length N, let W(e) denote its indexed continuation count from the fixed parent. Expand each 0 as BB, each 2 as AA, and each 1 independently as AB with probability 2/3 or BA with probability 1/3. Write pi(w|e) for the weight of the expanded word. The sum of pi over expansions of each e is one. The virtual expansion is a counting device, not a claim about conditional actual sign probabilities.

For a circular binary source word w of length 2N with k>N A signs, use the cyclic weighted matching of [A100](paired-singleton-safe-flips-agent100.md): the unmatched A's are the cyclic survivors, with a Dyck word between consecutive survivors. Flip a survivor A to B, weighting the edge by one plus the number of Bs between the preceding survivor and the flipped one. The weights out of each source sum to k. The incoming edges of a target v correspond to the final B of each primitive Dyck factor between its remaining survivors (or between consecutive canonical minima if balanced); the weight is the number of Bs in that factor. They sum to 2N-k+1. This description also proves the graph identity directly, including k=N+1. No random matching theorem is assumed.

Each flip changes exactly one block e_i to e_i-1. The following complete blocks are ballot: after the flipped A the original linear sign suffix is ballot, and if there is one remaining A in that block the complete-block prefix sums in binary units are even and >=-1, hence >=0. A survivor in a one-luck block must be the second A of BA (the A of AB is immediately matched). By Section 2 the continuation count after the changed block is increasing in its parent. Apply (1), summing over the same preceding histories. If e' is the changed block word, then W(e')>=3W(e) for a 2-to-1 flip and W(e')>=W(e)/3 for a 1-to-0 flip. These factors pay exactly for the virtual expansion probabilities:

    pi(v|e') W(e') >= pi(w|e) W(e).

Indeed AA becomes BA or AB with probability 1/3 or 2/3, whereas BA becomes BB removing a factor 1/3. Multiply by each cyclic edge weight and sum over all source words and edges. The row/column sums and normalization of the expansion weights prove the theorem. Positivity follows because both signs are possible at every nonempty state; k<=2N. Since k>2N-k+1 for k>N, strict decrease follows.

**Scope.** The actual polynomial starts at the empty state and has an early compulsory A. The first pairs do not satisfy (1), and conditioning on an arbitrary fixed early prefix does not always put the continuation rank above its midpoint. Thus this result does not by itself prove the even midpoint inequality for a_n or full unimodality.

## 4. Two other exact statewise tools

### Bounded displacement with arbitrary sign suffix

Let S<=T<=S+D coordinatewise at order m>=1. For any prescribed sign suffix w let d be the number of unmatched Bs in its linear A-before-B matching. Write H_S(w) for its indexed count. Then

    H_T(w) >= H_S(w) product_{i=0}^{d-1} (m+i)/(m+i+D).      (2)

This extends the ballot coupling to any number of unmatched Bs, with explicit loss. The algebraic update is translation equivariant: U_{g+D}(S+D)=U_g(S)+D. Thus if g<=g'<=g+D, the ordered states remain at distance <=D. Decompose w into balanced Dyck segments followed by each unmatched B, then a ballot remainder. Within a Dyck segment use identical gaps, retaining both signs and the displacement bound by the common-earliest-high argument. At an unmatched B, let b_S=q-h_S and b_T=q-h_T be the numbers of B gaps at the current order m'. Couple uniform gaps by their increasing quantiles on [0,1): for a source gap and target gap give the edge b_T times the length of overlap of their quantile intervals. Each row has sum b_T/b_S and each column sum one. The target gap is between the source gap and that gap plus h_T-h_S<=D. Also b_T>=m' and b_S<=b_T+D, so the row sum is >=m'/(m'+D). Compose these fractional maps along complete histories. For each fixed target prefix the sum of incoming weights is at most one by induction; each source has outgoing weight at least the product of the uniform row bounds. The i-th unmatched B occurs at order >=m+i. This proves (2). For d=0 it recovers ballot monotonicity. The bound is not asserted to be optimal.

### Exact-level neutral insertion switch

In the deficit encoding at step j, H is the descending list of d_i=j-z_i, z_i=p_i-i. Let M=max H, c its multiplicity and ell=j-M+1=h the number of A gaps. A chooses v in [M,j] and appends v. B removes one M and inserts two v<=M, with multiplicity m_v+1_{v<M}, where m_v is the multiplicity in H. In particular an active B (v=M) and the boundary A (v=M) give the same next multiset, but the B has multiplicity c.

Suppose step j is an active B and step j+1 is any B at deficit b<=M. Replace the first by any strict A (v>M), then the second by a B at the same b. Both two-step endpoints are H union {b,b}. In the original intermediate state the second B at b=M has c+1 choices; in the changed intermediate state it also has c+1 choices (c high tokens and one base token). For b<M the counts are likewise unchanged. Thus couple second gaps by their index among choices of deficit b. There are ell-1 first strict-A choices, and c original active-B choices. This is an exact two-step state-neutral switch, changing the total lucky count by one.

For any complete order-n history with L=k define

    R*=sum_{j: active B} [1/c_j + 1_{j<n and next sign B}(ell_j-1)/c_j].

Then, writing a_k=a_k(n),

    (k+1) a_{k+1}/a_k >= E[R* | L=k].                       (3)

Give every boundary-A replacement edge and every two-step strict-A replacement edge weight 1/c_j. The total outgoing weight is R*. For each target A position the boundary and strict cases are disjoint; its common prefix fixes c_j and, in the strict case, the next deficit and second-gap index recover the original second gap. There are at most c_j preimages, so incoming weight at that A position is at most one. Endpoints are identical after the replaced interval; all later indexed gaps and all other signs stay unchanged. Summing proves (3). Unlike cumulative gap expansion, (3) acts on exact coefficient levels. No uniform conditional lower bound sufficient for full unimodality is yet established.

## 5. Diagnostics and status

[Independent indexed checks in Python](../sims/paired_block32.py), no dependencies: 625 local states (orders 1--7), 170071 cover-injection paths, 1614 cyclic weighted edges, 1632 arbitrary-sign displacement comparisons and 428 neutral endpoint multiplicity checks, all PASS. The analytic proofs above, rather than finite enumeration, establish the stated scope. Independent mathematical review and priority review remain pending.

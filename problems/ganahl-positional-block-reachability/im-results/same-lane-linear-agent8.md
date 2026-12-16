# Linear-time exact same-lane decision and constructive word path

Agent 8, 2026-12-06. Companion to [issue #4095](https://github.com/FlareZ123/sniper/issues/4095). This strictly strengthens the earlier same-lane [quadratic frontier](same-lane-frontier-agent8.md) and [length-loss frontier](same-lane-length-loss-agent8.md), using their exact prefix certificate and truncation lemma. It is not a new count of original problems.

## Theorem

Let K>=2, B=K^u (u>=1), M=K, and let w,v be the nonzero base-K digit words of positive source and target, in increasing positional order, with lengths L,J. The exact directed word reachability of w to v is decidable in **O(L+J) arithmetic operations**, with **O(1) auxiliary integer words** when the digits are supplied as forward iterators. Integers used have O(log K+log(L+J+2)) bits. The bound is uniform in the numerical base and does not require the lengths to be close. Using O(L+J) integer words, a concrete word-rewrite path can also be emitted in O(L+J) arithmetic work, with at most 2L-2 moves for L>0. The previously established numeric-to-word bridge transfers the decision to same-lane numeric reachability; numeric digit extraction and expansion of word moves to actual integer operations are distinct costs.

More strongly, the entire set of reachable compressed prefix states at any nonempty row is described by just two integers. This makes the earlier quadratic and loss-parameterized decisions unnecessary for complexity, while their proofs and checkers remain useful mathematical dependencies and independent diagnostic comparators.

## 1. Carry coordinates

Put D=K-1, S_j=sum(w[0:j]), T_i=sum(v[0:i]). From the exact prefix theorem, after freezing i digits, a state (j,p) represents residual 1^p w[j:]. It starts at (0,0), ends at (L,0) after J rows. For next digit t, transitions to (k,q) are

    P: j=k, p=q+t+Dg, g>=0;
    F: j<=k, p+S_k-S_j=t+Kq+Dh, h>=0.

The source indices stay in [0,L]. The carry cost of a state is

    c=(S_j-T_i-p)/D.

This is a nonnegative integer: it starts at zero, P adds g and F adds q+h. It is the number of carries executed by the prefix collapse witness. In particular it never decreases. In carry coordinates (j,c), the pending count p=S_j-T_i-Dc is uniquely determined.

Recall the strong truncation lemma from the length-loss paper: from reachable (j,p), every (k,q) with 0<=k<=j, 0<=q, q+j-k<=p and matching digit-sum residue is reachable. Therefore the exact full-branch mass inequality p+S_k-S_j>=t+Kq, together with the output residue, can be tested without j<=k. Indeed if j>k, since S_j-S_k>=j-k, truncate the old state to (k,q+t), and take P. All indices remain in [0,L]. This lemma is proved and kernel-checked in the previous checkpoint, not a heuristic.

Write T'=T_i+t. A proposed new state (k,c) has q=S_k-T'-Dc, so q>=0 is equivalent to S_k>=T'+Dc. Substituting p=S_j-T_i-Da for an old carry cost a, the exact tests are now:

    P: some reachable old (k,a) with a<=c;
    F: some reachable old (j,a), arbitrary j, with S_k<=T'+Kc-a.

For F, the displayed inequality is equivalent to a<=c-q, hence automatically implies a<=c. All congruences are already enforced by the carry coordinate. The relaxed F branch is equivalent to a real prefix transition by truncation, so there is no spurious negative consumption of source digits.

## 2. Two-scalar envelope

For a nonempty row i, let m_i be the minimum carry cost among all reachable states with source index <=L. We show there is a scalar A_i such that for every 0<=j<=L and integer c,

    (j,c) reachable at row i
      iff c>=m_i and T_i+Dc<=S_j<=Kc+A_i.       (E)

This is the full reachable set, not just a sufficient condition or a minimum-cost approximation. Initially m_0=0 and the only state is (0,0). For i=1 take A_1=T_1; P from the empty prefix is impossible, and F from (0,0) gives exactly the provisional envelope with c>=0. If the row is empty, reject. Otherwise strengthen the provisional lower bound to the actual minimum m_1, which cannot change the represented set.

Suppose (E) holds at nonempty row i. Set

    A_(i+1)=max(A_i,T_(i+1)-m_i).

A new state must have c>=m_i and S_k>=T_(i+1)+Dc. Under those conditions, P is possible exactly when S_k<=Kc+A_i. For necessity use the old envelope at its witness a<=c, so S_k<=Ka+A_i<=Kc+A_i. For sufficiency, the old state (k,c) itself satisfies (E), since the new lower mass bound is stronger than the old one. Then take P with g=0.

F is possible exactly when S_k<=Kc+T_(i+1)-m_i: its bound is strongest at the minimum old carry cost, attained by some actual state. The old index can be ignored precisely because of the relaxation lemma. Taking the union of P and F gives (E) with new A and provisional lower c>=m_i. Again an empty row rejects; a nonempty row has an actual minimum m_(i+1)>=m_i and the lower bound may be tightened to that minimum. This proves the envelope by induction. The old scalar A_0 may be initialized at zero because T_1>0, but the row-zero representation itself is not (E).

The recurrence equivalently gives A_i=max_{1<=h<=i}(T_h-m_(h-1)).

## 3. Finding the exact minimum with a monotone pointer

Given provisional m=m_(i-1), A=A_i, T=T_i, a prefix j permits a reachable state iff

    lo(j) = max(m, ceil((S_j-A)/K))
       <= hi(j) = floor((S_j-T)/D).

If so, lo(j) is its minimum carry cost. The function lo(j) is nondecreasing in j since source digits are positive. Consequently the first feasible j realizes the global minimum m_i=lo(j). It also is the least reachable source index j_i, irrespective of carry cost.

The least reachable index is nondecreasing across rows: every real P/F transition has old source index <= new index. Thus the search for row i starts at j_(i-1), never at zero again. The relaxed envelope does not invalidate this property because it is exactly equivalent to the original transitions. If no feasible index remains, the row is empty and every later row is empty.

At the final row, write C=(S_L-T_J)/D. If it is not a nonnegative integer, reject. Otherwise acceptance is exactly C>=m_J. Necessity follows from (E). For sufficiency, some state realizes cost m_J, so the two mass bounds at that state imply T_J<=m_J+A_J. Hence T_J<=C+A_J and S_L=T_J+DC<=KC+A_J. Both bounds in (E) hold at (L,C); its pending count is zero. This also automatically excludes J>L for nonempty target, by the original prefix equivalence. If the target is empty, accept only an empty source.

The entire decision can thus be written as the following streaming algorithm (all divisions are floor divisions with positive divisors):

    D=K-1; s=T=m=0; A=0
    for each target digit t:
        T += t
        A = max(A,T-m)
        while True:
            lo=max(m,(s-A+K-1)//K)
            hi=(s-T)//D
            if lo<=hi:
                m=lo
                break
            if source iterator exhausted: reject
            s += next source digit
    s += sum of remaining source digits
    if no target digits: accept iff s==0
    otherwise accept iff s>=T, (s-T)%D==0, (s-T)//D>=m

Every unsuccessful interval test consumes one previously unread source digit (or rejects at exhaustion); every successful one consumes a target digit. Thus there are at most L+J successful or advancing tests, plus one final failure on rejection. The remaining source mass also requires only a single scan. This proves the O(L+J) operation count, constant auxiliary integer-word storage, and bit-size bound. This is a linear arithmetic-operation bound, not a unit-cost claim for arbitrarily large integer arithmetic.

## 4. Linear-time constructive witness

During the scan, retain the least index j_i and minimum m_i for each row, and an owner h_i attaining A_i=T_(h_i)-m_(h_i-1). Also store S and T prefix arrays. These require O(L+J) words and linear work.

Start at accepted state (row i=J,index k=L,cost c=C). Set h=h_i. The envelope implies

    S_k>=T_i+Dc,   S_k<=Kc+T_h-m_(h-1).

Recover a block of certificate steps as follows. At row h, use the actual minimum state (j_(h-1), m_(h-1)) of row h-1 as predecessor of F. The source index is <=k because the least indices are nondecreasing and k is reachable at row i. The new pending q_h=S_k-T_h-Dc>=0. The second inequality gives c-m_(h-1)-q_h>=0, exactly the required h-parameter (nonnegative integer) in the F equation. This is a genuine F, not a relaxed backwards-index step. For rows b=h+1,...,i, keep index k and cost c, and use P with g=0, reducing the pending count by t_b. Pending counts remain nonnegative by the first inequality. The block reconstructs the desired state.

Recurse backwards at row h-1 and its stored minimum state. Each output row is processed exactly once. Reversing the recovered list yields a prefix certificate in O(J) arithmetic work, after the forward scan.

To emit actual adjacent word-rewrite indices, use the earlier one-group collapse proof on a local stack, rather than inserting/deleting in the entire word. For a full group its active stack begins with the p pending ones and original slice w[j:k]; for a partial group it contains just the p-q consumed ones. Freeze the target letter and leave the emitted q ones implicit (P here has g=0 and emits none). Rightmost-pair rewrites within the active region are computed by popping two entries, applying the appropriate no-carry, exact-carry, or overflow rule, and handling the emitted one as in the one-group lemma. The current global adjacent rewrite index is the frozen-prefix length plus active length minus two. Each original source digit enters a stack once; each pending one entered into a later stack was emitted by a previous carry. The total number of carries is C<=L-1 and there are at most L-1 length-decreasing rewrites. Thus all stack operations and output indices take O(L+J) work and O(L+J) space, and the total word path length is <=2L-2. The diagnostic replay deliberately uses a slower whole-list implementation to check the output independently.

## 5. Formal and reproducible evidence

* [SameLaneLinearAgent8.lean](../sims/SameLaneLinearAgent8.lean), blob 59c1cd75c7f39d82c20bc52c1e0928c9b2256a21. Imports the exact [loss/truncation formalization](../sims/SameLaneLossAgent8.lean) blob 221f340b18270b4ab7cd9d3253b78c17b550b951. Lean 4.36.0-rc2 local PASS. Fourteen named axiom reports, standard Lean axioms only. Includes the exact carry-coordinate transition, first and recursive envelope, interval arithmetic, minimum/least-index proof, actual executable bounded search Find, full row solver solveRows_spec, and executable decision theorem decideLinear_iff. The latter is equivalent to the abstract exact P/F Reach with a prefix-mass oracle satisfying Bounds, legal target digits in reversed order, and finite source cutoff L. The proof does not assume any computed minimum is correct. The written proof connects the abstract arithmetic system to the earlier word-certificate theorem. Streaming storage, time analysis, numeric bridge, and witness replay are analytic rather than newly kernel-verified.
* Reproduce from sims directory using Lean 4.36.0-rc2: first lean -o SameLaneLossAgent8.olean SameLaneLossAgent8.lean; then LEAN_PATH=. lean SameLaneLinearAgent8.lean.
* [same_lane_linear8.py](../sims/same_lane_linear8.py), blob 20d3e2e67fd6685f2d9ad3153693409d9af36343. Contains constant-word-space streaming decision, exact row history, linear certificate reconstruction and local-stack word path emitter. Imports diagnostic comparators from same_lane_loss8.py (blob 58e79ec19f93d95321453f0c4bc32380935d5a5c). Deterministic local PASS: pairs=49475, exact_layers=206715, explicit_states=241532, witnesses=5254, literal_moves=50294. Full explicit reachable sets are compared to (E), not merely accept/reject. Includes randomized large words and K=10^40+7. Tests are diagnostic, not proof premises.

This is an author-theorem companion; independent review and bibliographic priority remain pending. The original issue's A/B review process and distinct verified original-problem count are unchanged.

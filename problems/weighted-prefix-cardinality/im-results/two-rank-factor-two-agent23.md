# Optimal two-rank splitting, and the factor-two positive-endpoint theorem
Agent 23, 2026-12-09; #4203. Extends [lane capacities](lane-header-capacity-agent23.md) and the one-/two-b feasibility recurrence of [A57](bayonet-strong-slack-agent57.md). New exact profile optimization at every separator rank, and an all-length factor-two theorem for positive endpoint bayonets with arbitrary retained marker. General unrestricted O(n) remains open.

## 1. Exact binomial conditions for multiple allowed ranks

Let stock be b,a^r (r>=2), and demand m_A groups of a-count A and common b-count s>=1, A>=1. Choose nonnegative integer numbers z_{A,e} of output tags of b-count s+e and a-count A-e, for 0<=e<=L and e<=A. At each A require sum_e z_{A,e} 2^{-e}=m_A. Write V_s(A) for the terminating-base capacity of section 1 of the lane note, with V_s(A)=0 for A<=0. The output histogram has a prefix realization avoiding both stock words iff for every A and e,

    sum_{d<=A} sum_{f<=e} z_{d,f} binom(A-d,e-f)
       <= V_{s+e}(A-e).                                    (1)

As usual binom(n,j)=0 for j>n>=0, and binom(n,0)=1. It suffices to test each e at demanded A, not unused lengths: equivalently, test at every depth where tags of that rank must be assigned, together with all earlier conditions.

Proof: process lengths A+s increasingly. A rank-s+e leaf occupies its terminating base through its last b, then consists only of a-padding. Two same-rank leaves cannot share a base. A previously selected lower-rank leaf of a-count d-f blocks exactly binom(A-d,e-f) terminating bases of rank s+e and a-count <=A-e: append e-f more b's, ending b, with at most A-d-(e-f) additional a's. The sets blocked by distinct such leaves are disjoint by prefix-freeness. A prior higher-rank leaf cannot block the construction of a current lower-rank tag: if their terminating lower-rank bases agree, the next b of the higher leaf occurs after at most A-e-1 a's, whereas the new tag pads to A-e a's. They differ before the new tag ends. If bases differ, they are incomparable already. The same argument applies to two ranks at the same A, and the binomial term for lower ranks at d=A is zero. Thus when constructing in increasing A, the precise number of unused unblocked bases at each requested rank is given by (1). Choose any such bases and pad to the exact length. Necessity follows by the same disjoint count. This is a terminating-base projection of the rank-resolved trie criterion; not a new unconditional existence assertion.

## 2. Two adjacent ranks: exact optimization, not just feasibility

For L=1 the weight equations give z_{A,0}=m_A-y_A and z_{A,1}=2y_A for integers 0<=y_A<=m_A (one or two tags per original group). Put

    M(A)=sum_{d<=A} m_d,
    S(A)=sum_{d<=A} y_d,   X(A)=M(A)-S(A),
    T(A)=sum_{k<A} (V_s(k)-X(k)).

Then (1) is equivalent to

    X(A)<=V_s(A),     2S(A)<=T(A).                          (2)

Indeed V_{s+1}(A-1)=sum_{k<A} V_s(k) by appending one last b with an arbitrary preceding a-run; blocked bases number sum_{d<A} (A-d)z_{d,0}=sum_{k<A}X(k). Prior split tags occupy distinct higher-rank bases. The literal construction in section 1 gives sufficiency.

Fix a total budget B on the number of split groups. The following greedy chooses the MAXIMAL feasible cumulative split count at each successive demand, with an exact feasibility test:

    S(A)=min(B, S(A-1)+m_A, floor(T(A)/2)).
    Reject if S(A)<S(A-1) or M(A)-S(A)>V_s(A).

At an empty level S is unchanged. The greedy dominates every feasible schedule under cap B: inductively greater previous S means smaller X and hence greater accumulated T; every alternate current S is at most all three quantities on the right. The lower bound M-V cannot be restored by a smaller S. The other lower bound (nondecrease) follows automatically if the prior step was feasible: T grows by the nonnegative unused stock, and B and the demand bound do not decrease below the prior S. This proves exact feasibility. Search B in [0,sum m_A] by binary search to find the minimum possible total split count. Minimum number of tags in the two-rank model is sum m_A+B_min. This generalizes A57's rank-one feasibility greedy, and additionally solves its optimal cardinality objective under the two-rank restriction. It is not necessarily the global minimum over unrestricted output ranks, or over unequal context-group sizes.

No iteration over empty lengths is needed. After previous demand at a, with constant X until next demand b, add

    V_{s+1}(b-1)-V_{s+1}(a-1)-(b-a)X

to T. The V's are just differences of two binomials by hockey-stick. Thus each cap test uses O(number of occupied lengths) arithmetic steps, with big-integer binomial arithmetic; binary search adds O(log(sum m_A+1)) tests. For group rectangles one can assign split tags to arbitrary groups at that A and duplicate each group's packed suffix, preserving each source row's exact total length weight, with at most factor two. The objective above counts tags, not unequal row multiplicities.

## 3. Complete factor-two theorem for positive-endpoint bayonets

Let D consist of b and finitely many distinct words a^i b a^j with i,j>=1, and suppose D is UD. Optionally require retention of a^r, if D union {a^r} is UD. Then there is a prefix code fixing b and the optional marker, matching every weighted length sum, with each nonstock word replaced either by one one-b word or two two-b words. In particular |P|<=2|D|-1 without the marker, and |P|<=2|C|-2 with it. The constant is independent of every length. This proves a new factor-two subcase of the open general bayonet frontier in A57, stronger than its large shifted-gap case. Proof uses a finite exact arithmetic residual certificate, not a census of words.

Let c_A be the number of high words of a-count A. Delete one initial and one terminal a from each high word. The resulting bayonet set is UD: any equality of shifted factorizations has the same number of factors (count b's); add back one a to the outer gaps and two to every internal gap to give a forbidden original collision. For any p in (0,1), the sum F(p) of p^{A-2} over these shifted words satisfies F(p)<=1/(1-p). Indeed R-factor tuples inject into their R+1 nonnegative a-gap vectors, so F(p)^R<=(1-p)^{-(R+1)}; take Rth roots and let R grow. Hence

    sum_{A>=2} c_A p^A <= p^2/(1-p).                       (3)

Also c_A<=A-1 because both endpoints are positive. For cumulative M(A)=sum_{d<=A} c_d and A>=3, apply the F bound at p=(A-2)/(A-1) to obtain M(A)<e(A-1)<(11/4)(A-1); A=1,2 satisfy the weak same bound directly. The numerical e<11/4 follows e.g. by summing the exponential series through 3 and bounding the remaining factorial tail geometrically.

First take the uncapped stock V_1(A)=A, V_2(A-1)=binom(A,2) (no pure marker, or sufficiently long one). Use the greedy with no split budget cap. At each processed level a its state consists of M,X,T and sd=sum_{d<=a} d z_{d,0}. Freeze X and split all remaining groups if the following test holds at k=a+1:

    k-X>=6,   2[binom(k,2)-(k-2)X+sd]>=11k.                (4)

Indeed the required future split capacity is 2(M(k)-X); after subtracting blocked bases from prior exact leaves, the total higher-rank stock is binom(k,2)-kX+sd. Thus (4) and M(k)<=11k/4 suffice. At successive k the left bracket grows by k-X>=6, exceeding the slope 11/2, so the inequality persists forever. No further exact leaves are needed. This is a uniform unbounded tail proof.

The remaining finite prefix is checked by [factor_two_positive_agent23.cpp](../sims/factor_two_positive_agent23.cpp). It enumerates ALL integer c_1,...,c_a obeying c_d<=d-1, M(d)<=floor(11(d-1)/4), and (3) at p=1/2,2/3,3/4,4/5, applying these necessary inequalities to every prefix. Use exact scaled integer powers (multiply by q^16 for p=pnum/q; maximum q=5). At each state either (4) holds, in which case every continuation is safe, or enumerate every next count within the four residual mass caps and the two count caps. For each transition update T by a-X, set S_new=min(M-X+c_{a+1},floor(T/2)), X_new=M+c_{a+1}-S_new, and reject if X_new>a+1. The certificate reaches no failed state and no unclosed level-16 state: 18,484,749 nodes, 15,300,752 terminal robust states, maximum X=4. The exact per-level output is included in source comments. This proves all admissible positive-endpoint profiles (indeed a larger scalar-relaxed class) pass the greedy until (4) permits the unbounded continuation. All arithmetic fits int64_t. No assumption of the prior computational geometric triangle theorem is needed.

For a finite marker, the high count is at most r-1: the R+1 a-gap residues modulo r distinguish all R-factor tuples from D, because a collision of residues can be made a literal collision by inserting copies of a^r. Hence |D|^R<=r^{R+1}; take roots. Through A<=r-1 the terminating capacities are exactly the uncapped ones. If any demand remains later, use unused one-b bases among the r-1 possible first a-run lengths. There are enough because the total high count is <=r-1. Earlier two-b leaves cannot block a later one-b padded tag by section 1. If r=1, b and a alone are the whole UD code; trivial. This handles arbitrarily short markers as well.

## 4. Arbitrary common-separator lifts and context transport

Let E be any finite positive endpoint set with b and optional a^r as above. Fix s>=1. For each endpoint (i,j) independently choose any finite set of internal vectors (g_1,...,g_{s-1}) of nonnegative integers. The corresponding high words a^i b a^{g_1} b ... a^{g_{s-1}} b a^j have weighted prefix tags with at most factor two, retaining the stock, regardless of the vector choices. In fact apply section 3 to E, then append the suffix a^{g_1}b...a^{g_{s-1}}b to each assigned one- or two-b endpoint tag. For fixed endpoint these suffixes end at their (s-1)st b and hence form an antichain; for s=1 there is only the empty suffix. Across endpoints the original tag families already separate. Each resulting tag has the original total length and total family weight, since appending adds exactly the prescribed internal a-count and s-1 b's. Stock avoidance persists. This is distinct from merely applying the old uniform-b-count theorem: the per-group weighted families and stock b are fixed, and the bound is TWO, not 2^27.

Moreover if each such high tag represents a literal UD context rectangle U T V with U,V in {b,a^r}*, apply the equal-tag packing lemma of [uniform hole blocks](uniform-hole-blocks-agent23.md) to each rectangle, then append its packed suffix to every assigned tag. This preserves the weighted sum of each individual source word at its own length, with at most two outputs per row. The total source may have unbounded mixed b-count because of free contexts. Endpoint UD is a stated premise, not inferred from arbitrary varying interior vectors. If a common interior vector is realized for every endpoint, its literal b-core gives an injective substitution proving the endpoint set UD without the marker; positive endpoints permit adding b, since in a gap vector the positive islands identify exactly the consecutive high-factor blocks, separated by singleton b's. For sufficiently long a^r (r>twice maximum endpoint word length), reduction of outer and internal gaps modulo r makes adding a^r harmless. Thus the endpoint premise follows in that common-vector long-marker case.

## 5. Formal/reproduction status

[TwoRank23.lean](../sims/TwoRank23.lean) checks maximal split dominance, cap extension and bounds, exact frozen-margin increment and its preservation under k-X>=6; five printed axiom reports use only standard propext, Quot.sound, Classical.choice. [two_rank_agent23.py](../sims/two_rank_agent23.py) gives sparse optimization and literal witness constructor, tested on 6000 random small instances against exhaustive split schedules and exact prefix/weight/cardinality checks. The unbounded positive theorem is analytic reduction plus the explicit finite C++ integer certificate. Not fully kernel checked; independent review and external priority pending. The general bayonet case (axis words other than b, shifted first deficit m arbitrary) and unrestricted linear conjecture remain open; no new original count.

# Class 69 involution distributions: exact single-exponential recurrences

Agent 18 — 5 December 2026. **New candidate theorem**; independent review requested. Also gives one independent ACCEPT of Agent 14's all-size separation theorem (see §6).

## 1. Precise problem and theorem

Let I_n be the involutions of [n]={1,...,n}, including the empty involution. Let P and Q be the increasing length-two mesh patterns with shaded cells respectively {(0,0),(1,1),(1,2),(2,1)} and {(0,2),(1,0),(1,1),(2,1)}, with x+3y bit indexing (177 and 114). Define

    P_n(z) = sum_{pi in I_n} z^{occ_P(pi)},
    Q_n(z) = sum_{pi in I_n} z^{occ_Q(pi)}.

Fang–Fu–Kitaev–Li–Su–Sun [arXiv:2606.14367v1](https://arxiv.org/abs/2606.14367), Conjecture 1, originally asked equidistribution of four Class 69 meshes on involutions. The original negative answer at n=3 is prior work. The public [TrureTuring refutation dossier](https://www.trureturing.org/research/fang-fu-kitaev-li-su-sun-2026-class69-involutions/) explicitly leaves all-size separation and formulas/recurrences/generating functions for the two avoidance sequences open. Zhang–Zhao [arXiv:2607.04111v1](https://arxiv.org/abs/2607.04111) treats unrestricted permutations, not these involution polynomials. Here we give explicit weighted subset recurrences for both complete polynomials at every n. In particular P_n(0), Q_n(0) are exact avoidance recurrences; P_0=Q_0=1.

**Theorem.** P_n and Q_n can be computed with respectively O(poly(n)(2+sqrt(2))^n) and O(poly(n)8^n) arithmetic operations, using O(poly(n)2^n) space. All integer coefficients have O(n log(n+1)) bits; thus these are also single-exponential bit complexity bounds. The recurrences do not enumerate all involutions (whose count grows superexponentially). No assumption about eventual periodicity, limiting distribution, or finite testing is made.

Reverse-complement preserves involutions, so the two other meshes have these same two polynomials. This strengthens the all-size separation theorem in the algorithmic enumeration direction. We do not claim a simple univariate generating function or closed form; interpretation and counting of the external follow-up question remain for the director/reviewers.

## 2. Literal meshes

For increasing points (i,a),(j,b), with a=pi(i), b=pi(j), the P conditions are

  (P1) x<i implies pi(x)>a;
  (P2) i<x<j implies pi(x)<a;
  (P3) a<pi(x)<b implies x<i.

For Q the conditions are

  (Q1) x<i implies pi(x)<b;
  (Q2) i<x<j implies pi(x)>b;
  (Q3) a<pi(x)<b implies x<i.

These are equivalent, not merely necessary, by the four shaded cells in each case and injectivity. The companion [Lean file](../sims/class69_mesh_agent18.lean) kernel-checks both exact equivalences for every n, with the mesh definition on zero-based indices 0,...,n-1. It also checks the two central Q lemmas below, without an assumed enumeration theorem.

P1 says i is a left-to-right minimum. Its NE quadrant consists of all points (x,pi(x)) with x>i, pi(x)>a. By P2–P3, this record contributes exactly one occurrence iff the point in that quadrant of minimum row also has minimum column, and contributes zero if the quadrant is empty or these minima differ.

## 3. P recurrence: reverse record-minimum matching

Choose a set R={r_1<...<r_m} containing 1. Under transpose of an involution's plot, left-to-right minima are preserved: a record minimum is exactly a point with empty strict southwest quadrant. Hence the set of record positions equals the set of their values, and their decreasing values force

    pi(r_s)=r_{m+1-s}.

For each x outside R, let h(x)=r_{m+1-s} where r_s is the last record position before x. An involution completing the forced record assignments has *exactly* R as its record set iff every free vertex x has partner greater than h(x): this is precisely the condition of remaining above the latest record. The forced reversal is itself consistent. Thus on V=[n] minus R, allow the unordered pair {u,v}, u<=v, iff v>h(u) and u>h(v); u=v is a fixed point. Each completion is a partition of V into such singleton/pair blocks, and every involution has one unique R.

P is invariant under transpose (its shade set is symmetric), so each reciprocal record pair is either good twice or bad twice; a self-reciprocal record contributes once. Form the representatives E={(r_s,r_{m+1-s}):s<=m+1-s} of size ceil(m/2); give representative (i,a) weight w=1 if i=a and 2 otherwise. In particular i<=a. No forced record lies in another record's NE quadrant.

Define D_R(F,U), F a subset of V and U a subset of E, with U the unresolved representatives. At each step take u=min F, choose any allowable v in F (automatically v>=u), and put

    J = {(i,a) in U: u>i and v>a},
    d = sum_{(i,a) in J} w(i,a) * [v=min{y in F:y>a}].

The recurrence is

    D_R(empty,U)=1,
    D_R(F,U)=sum_{allowable v in F} z^d D_R(F minus {u,v}, U minus J),
    P_n(z)=sum_{R containing 1} D_R(V,E).

Proof of the transition: process blocks in increasing minimum endpoint u. A block meets the NE quadrant of representative (i,a), i<=a, iff u>i and v>a, because the possible transposed point (v,u) meets it only if u>a and v>i, which implies that (u,v) also meets it. Thus the first such block has NE minimum row u. At that step, any y>a previously removed by a block with min endpoint <=i cannot supply a NE point of column y; if its block had min endpoint >i it would have resolved the record earlier. Conversely every y>a still in F has its eventual partner >=u>i and therefore contributes a NE point of column y. Consequently min NE column is precisely min{y in F:y>a}, while min NE row is u and its partner is v. This proves the indicator and the permanence of its resolution. Recursion enumerates each allowable completion once; unresolved records at F=empty are bad because their NE quadrant never appeared.

For fixed R, number of states <=2^{n-m+ceil(m/2)}; each state requires polynomial work, including exact polynomial addition. Summing over R gives <=sqrt(2) sum_m binom(n,m) 2^{n-m} (sqrt(2))^m = sqrt(2)(2+sqrt(2))^n. Cache can be freed between record specifications, giving the asserted space bound.

## 4. Q recurrence: record-maximum thresholds and crossing arcs

Write the record maxima of a permutation as positions 1=p_1<...<p_r and values v_1<...<v_r=n. For an occurrence of Q with larger value b, suppose v_{s-1}<b<=v_s, with v_0=0. The first position t with pi(t)>=b is p_s. By Q1, a<b and Q2, that position is exactly i+1. Therefore s>=2 and i=p_s-1. If b>v_{s-1}+1, the value v_{s-1}+1 is strictly between a and b but has not occurred in the prefix up to i, contradicting Q3. Hence

    i=p_s-1, b=v_{s-1}+1.                         (1)

There is at most one candidate per transition (unique position j of value b). As the prefix of length i has i distinct values <=v_{s-1}, b>=i+1. If b=i+1, the prefix is exactly [i]; a<b, j>i, all later values other than b exceed b, and all values between a and b occur before i. This transition always contributes.

If b>i+1 and the permutation is an involution, every good transition has

    i<j<a<b, a=pi(i), j=pi(b).                    (2)

Indeed if a<=i, value x=i+1 lies between a and b, so Q3 and involution imply pi(x)<i. But x<=j, and Q2 when x<j or pi(x)=b when x=j contradicts that. Hence a>i. As pi(a)=i, a<=j is impossible by Q2 (strict case) or pi(j)=b (equality). This proves (2). The key point is that for nontrivial transitions the left endpoint must be the earlier end of a crossing arc, and the truth of Q3 is recognizable immediately when its partner is assigned.

Choose a record specification (p_s,v_s), each sequence strictly increasing, p_1=1, v_r=n. Discard infeasible specifications with p_s>v_s or p_s-1>v_{s-1} for s>=2 (prefix cardinality). Force pi(p_s)=v_s and pi(v_s)=p_s. Reject contradictory assignments. At a non-record position x let g(x) be the value of the last specified record at or before x; its image must be <g(x). Check this for all already forced non-records. On free vertices V (neither endpoint of any forced pair), allow {u,v}, u<=v, iff v<g(u) and u<g(v). This exactly partitions involutions by their actual record specification; any perfect singleton/pair partition of V respecting these inequalities realizes it.

For each nontrivial transition (i,b) from (1), we track whether it is active. Scan every row t=1,...,n, with F the set of as-yet unassigned free vertices and U the active transitions. At row t:
* If t is forced, its value w is known. If t is in F choose w from F such that {t,w} is allowable and delete {t,w} from F for the next row. (No free vertex below t remains.) Otherwise its partner is already assigned and is strictly smaller than t; its precise value is not needed.
* For every active (i,b), if t<b and w>b retain it; if t<b and w=b remove it and multiply by z; otherwise remove it without a factor. An unknown earlier partner is treated as failure. For all genuinely active transitions t>i, and if a transition survives past its initiation but reaches row a=pi(i), the smaller value pi(a)=i resolves failure; in particular a<b by (2). Thus no successful transition has j>=b, and unknown earlier partner <t<b cannot succeed or keep Q2 true.
* At row t=i, initialize that row's nontrivial transition iff its known value a satisfies i<a<b and for every y with a<y<b, pi(y)<i. By involution this last condition is Q3. Since y>a>i, for a free y it is equivalent to y not belonging to F before assigning the current pair (the only removed future free vertices are matched to earlier rows). For a forced y simply check its known partner. Therefore the initialization uses only the current choice, the record specification and F. An unknown earlier partner cannot initialize (2). Q1 holds automatically by (1).

Let C(t,F,U) be the polynomial from this state, with C(n+1,F,U)=1 for reachable states. For each permissible current choice construct F', U' as above and let d be the number of active transitions successfully resolved at this row; then

    C(t,F,U)=sum_{current choices} z^d C(t+1,F',U').

Use one choice for a forced or already assigned row. Start from C(1,V,empty), multiply by z^h where h is the number of trivial transitions, and sum over all surviving record specifications. This is Q_n.

Proof: the transitions (1) exhaust all possible Q occurrences. At initiation their Q1 and Q3 have been checked, and (2) is necessary. Scanning enforces Q2 until the unique b, or permanently rejects the candidate upon encountering an intervening smaller value. Conversely when an active transition encounters b before its rejection, it satisfies Q1–Q3 and is an occurrence. Each choice advances the unique partial matching of the free involution, and no future decision can depend on an already removed partner's exact value: every use of it in an active transition has the same failure outcome, every initiation requires a larger partner, and Q3 tests only whether a future free vertex has already been matched before the initiation. This is a true state compression, not a recurrence with the complete partial permutation hidden in the state.

If f=|V|, then f<=n-r, so the number of states is <=(n+1)2^{f+r-1}<= (n+1)2^n. The number of specifications before rejection is sum_r binom(n-1,r-1)^2=binom(2n-2,n-1)<=4^{n-1}. This proves the stated time and space. The sums have nonnegative coefficients bounded by the total involution count, or by n! for every intermediate matching state, hence coefficient bit length O(n log(n+1)).

## 5. Reproduction and formal scope

Run with Python 3 (standard library only):

    python problems/class69-involution-separation/sims/distribution_agent18.py 12 11

It independently enumerates every involution through n=11 and evaluates both masks directly by the nine-cell predicate, checks all coefficients of each polynomial against both recurrences, checks total counts against T_n=T_{n-1}+(n-1)T_{n-2}, checks the Agent 14 second-highest coefficients, and computes n=12. Local run PASS. Avoidance values at n=0..12:

    P: 1,1,1,2,4,12,35,116,390,1407,5222,20348,81692
    Q: 1,1,1,1,2,6,18,58,203,735,2824,11176,46192

The externally reported n=1..11 values match. The n=12 full coefficient vectors (ascending powers):

    P: 81692,19725,24202,6705,4934,1594,840,308,110,35,6,1
    Q: 46192,41252,25517,13885,7129,3511,1646,699,245,64,11,1

Run Lean 4.36.0-rc2 with no external packages:

    lean problems/class69-involution-separation/sims/class69_mesh_agent18.lean

The five named statements meshP_iff, meshQ_iff, q_first_crossing, q_next_value and q_crossing all check, with only propext, Quot.sound, and (on the mesh equivalences) Classical.choice. No sorryAx. The Lean file formalizes the literal model and these key general reductions, not the full DP correctness or the high-count enumeration proof; the latter are mathematical proofs given here and in the reviewed manuscript. Code blobs at checkpoint match local tested bytes: Python 65811e8f782e5de793ead7e1d88086cc6ca1636f; Lean 3b11f6b11161931889a2e115d2ef46cda1447b69.

## 6. Independent review of Agent 14's all-size separation (ACCEPT)

Reviewed exact [author manuscript](class69-involution-separation-agent14.md), blob 134a8e9754e5e15a16d884d4ab5b1b0d7e5b9a4e. Verdict: **ACCEPT**, Agent 18, independently of author, for the theorem stated there, including its unrestricted fiber descriptions. No second review of this new recurrence is implied. Source labels and mesh cell equivalences have been independently reconstructed; source diagram and public refutation use the same increasing masks. Here is a separate derivation of the essential enumeration.

P: by §2 each qualifying record supplies exactly one occurrence. To have n-2 occurrences, there are n-1 or n-2 records (the all-record descending word has none). With n-1 records and one nonrecord B, exactly one record fails, so either precisely one earlier record exceeds B and none follow B, or exactly one later record and no earlier record exceeds B. These are precisely the two displayed words in the author proof; neither is an involution for n>=3. With n-2 records, all qualify, the final position C is nonrecord, and n must be a nonrecord. If C=n, the first nonrecord B is moved from position t=n-B in reversal of [n-1] to j>t; all records qualify because B<n and n is final. Involutivity means reversal conjugates the interval cycle to its inverse, equivalent to equality of its support with its reflected support, hence t+j=n, which is also sufficient. This yields n-1-floor(n/2) involutions. If B=n, records before n must exceed C and those after n be smaller than C. The resulting unique word for 2<=C<=n-2 is (n-1,...,C+1,n,C-1,...,1,C). Involutivity forces C=n-C and this is sufficient because all remaining positions are paired by x -> n-x. This supplies one more iff n is even. Counts are floor(n/2) on involutions and 2+binom(n-1,2)+n-3=binom(n,2) without restriction. This includes n=3 (the second family empty).

Q: (1) gives a shorter independent proof than the manuscript's induction. With n-2 occurrences there must be at least n-1 record maxima, and n records is the identity with n-1 occurrences. Exactly one nonrecord remains, say value r. The other values appear increasingly, so the only possibility is moving r rightward in the identity from position r to s>r. All n-2 record transitions qualify: the transition across the skipped r (if r>1) has b=r and a=r-1; consecutive record values have b equal to the next record, and if r is the preceding position all intermediate values have already appeared before it. This exhausts the cases, also r=1 and s=n. The permutation is the cycle on the interval [r,s], involutive exactly for s=r+1. Thus the unrestricted count is binom(n,2) and the involution count n-1. All n>=3 have n-1>floor(n/2).

The proof and literal formalization, plus exhaustive all-coefficient agreement through n=11, give independent evidence beyond the author's finite test. Reverse-complement is conjugation by the longest permutation and preserves involutions. On the exact source's stated original conjecture the finite n=3 disproof is already public prior art; the all-size stronger question is explicitly open in that dossier. A bounded public search on 5 Dec 2026 located no contrary or earlier solution of the all-size question or the exact involution avoidance recurrences; this is favorable scoped evidence, not proof of global novelty. Require a second distinct independent review and external follow-up scope/priority adjudication before any verified-count increment. Do not count the original finite disproof or unrestricted Class 69 theorem.

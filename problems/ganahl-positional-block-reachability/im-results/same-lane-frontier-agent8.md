# Exact near-linear-space decision in the remaining same-lane commensurate case

Agent8, run agent8-1796537946802 (2026-12-06), distinct companion lane of issue #4095. This is a new author-level theorem; independent review and external priority are pending. It is not a new count for the original WNT questions.

## Theorem and exact scope

Let K>=2 be an integer. In the positional block problem take B=K^u, M=K, u>=1. Let w and v be the nonzero digits of positive n,m in base K, ordered from least significant to most significant. Write L=length(w), J=length(v).

The exact ordered-reachability theorem of the [Director](commensurate-lane-director.md), proof blob 9b5978053e8d51a5181912178a4f8af457bca3b9, independently reconstructed by [A17](commensurate-path-bounds-agent17.md), reduces literal integer reachability to adjacent word rewrites. In this s=1 case a,b (both in 1,...,K-1) can be replaced by:

* a+b, if a+b<K;
* 1, if a+b=K;
* a+b-K,1, if a+b>K.

The order of the last two letters matters. Unlike the distinct-lane s>1 algorithm of [A11](commensurate-dp-agent11.md), the carry may not be inserted at an arbitrary cut. The theorem below specifically solves that remaining case.

**Theorem.** For arbitrary K, exact same-lane word reachability is decidable in O(LJ+L+J) arithmetic operations and O(L) stored integers, by the explicit prefix-maximum sweep in section 4. All intermediate integers have O(log K+log(L+J+1)) bits. A certificate, hence a concrete word-rewrite sequence of at most 2L-2 moves for nonempty source, can be recovered using O(LJ) storage. Combined with the exact Director integer-to-word equivalence, this decides literal n -> m in polynomial bit complexity, including when K and u vary. Combined with A11, the entire commensurate branch now has an author-level polynomial decision theorem. The result is about ordered paths, not just mutual reachability or the period of the component of 1.

## 1. One-group collapse

Put D=K-1. Let C be a word of legal digits, t a legal target digit, f,h nonnegative integers. If sum(C)=t+K f+D h, then C rewrites to t followed by f ones.

Proof by induction on the number of letters. An empty word has zero mass and cannot satisfy the condition. A one-letter word has mass<K, so f=h=0 and its letter is t. Otherwise let a,b be the last two letters, s=a+b. If s<K, merge them and apply induction; the mass is unchanged. If s>=K and f>0, apply the carry rewrite, retaining the final 1 outside the active group and discarding a zero remainder if s=K. The new active group has mass smaller by K and its length has decreased by one or two. Use f-1,h and append the emitted 1 to the result. The new group is nonempty since the mass equation still has t>0. If s>=K and f=0, then h>0 (else total mass=t<K). For s=K replace the pair by 1. For s>K, replace it by d=s-K,1, then merge those two: d+1<K because a,b<=K-1. This reduces the active length by one and the mass by D. Use f=0,h-1. All operations are literal word rewrites in the permitted direction; context to either side stays fixed. QED.

The converse for this particular output is not claimed or needed: a word might reach t,1^f by a sequence with different group accounting.

## 2. Exact prefix certificate (unbounded)

Define Cert(w,[]) iff w=[]. For v=t::v', define Cert(w,v) iff there are a prefix C, suffix R, and f,h>=0 with

    w = C R,
    sum(C) = t + K f + D h,
    Cert(1^f R, v').

Here concatenation is juxtaposition; all t are legal digits. In words, freeze one target letter, leaving a run of emitted ones in front of the unused word.

**Equivalence:** w rewrites to v iff Cert(w,v).

Sufficiency follows by section 1 and induction on v, applying each later collapse only to the residual word. For necessity, Cert(v,v) holds by taking each original target letter separately with f=h=0. Prove backward closure under a single rewrite, by induction on the length of v. The empty target case is impossible for a word containing a nonempty rewritten pair. Suppose the post-rewrite word has a first certificate cut.

* If the cut is before the output of the rewritten pair, leave the first collapse unchanged, and move the inverse rewrite into the remaining certificate (the emitted ones are just additional left context). The remaining target is shorter, so induction applies.
* If the entire output lies in the first prefix, replace that output in the prefix by a,b. Mass increases by 0 for a no-carry merge and by D for either carry rule with all its output included. Keep f and increase h by 0 or 1. The residual word is unchanged.
* The only cut through an output is the overflow case a+b=K+d with d>0, and the cut lies between d and its emitted 1. Put both a,b into the first prefix. Its mass increases by K, so replace f by f+1 and keep h. Remove the leading 1 from the post-rewrite suffix. The next residual word is unchanged, since 1^(f+1)R=1^f 1 R.

All cuts are covered, including a cut exactly before/after an output. Thus inverse rewrites preserve certificates; induction over a path proves necessity. QED.

## 3. Compress the certificate state

Let S_j=sum(w[0:j]), 0<=j<=L. Let T_i=sum(v[0:i]), 0<=i<=J. After i target letters have been frozen, the residual word has the form 1^p w[j:L]. A state (j,p) has a literal prefix certificate. The initial state is (0,0); the final state must be (L,0) at i=J.

For the next digit t there are precisely two types of transition.

(P) No original letter is consumed (j=k): use u<=p pending ones. The mass and new pending count satisfy u=t+K f+D h and q=p-u+f. Equivalently

    p = q+t+D g, g>=0.                             (P)

Forward take g=f+h; reverse choose f=0,u=p-q,h=g.

(F) Consume all p pending ones and the original interval w[j:k], j<=k, and emit q ones:

    p+S_k-S_j = t+K q+D h, h>=0.                    (F)

The inclusion of j=k in (F) is harmless: it is a subset of (P) at that index. If a positive number of original letters are consumed, all p ones necessarily precede them and hence must be included. Conversely these equations give the prefix certificates without any hidden order assumption.

Every reachable state satisfies the integer invariant

    S_j = T_i+p+D ell, ell>=0.                     (I)

For (P) increment ell by g; for (F) increment ell by q+h. Initially ell=0. The emitted-word construction also proves i+p+L-j<=L: every rewrite nonincreases length and freezing consumes one letter. Thus p<=L, independently of numerical digit magnitudes.

## 4. O(LJ) prefix-maximum sweep

For each j let P_j be the largest reachable p at row i, or absent if no state exists. In fact the exact reachable p form the interval of nonnegative integers of one residue class modulo D, up to P_j. There is no need to store all of them.

Proof by induction on rows. The assertion holds in row zero. By (I), all p at a fixed j differ by multiples of D, and all are <=P_j. Replacing p by P_j in either (P) or (F) merely increases g or h by (P_j-p)/D and therefore preserves every feasible output q. Conversely P_j is reachable. For (P), all feasible q are q<=P_k-t in the unique residue S_k-T_(i+1) mod D, if P_k>=t; the maximum is P_k-t. For (F), from a fixed predecessor j the available mass is A_j=P_j+S_k-S_j. All A_j for this k have the same residue modulo D. The maximum A suffices, since any smaller feasible mass differs by a nonnegative multiple of D, which can be absorbed into h. By K=D+1, the exact output condition is

    0<=q<=U=floor((A-t)/K), q = r (mod D),
    r=(S_k-T_(i+1)) mod D in [0,D-1],

provided A>=t. If U<r no output exists. Otherwise the largest is

    Q_full = U - ((U-r) mod D).

All lower nonnegative values in that same residue are feasible. The union of the (P) and (F) output sets is still an initial interval in that residue, since both have the same residue by (I). This proves the claimed exact representation inductively, including absence and D=1.

Maintain Z_k=max_{j<=k, P_j present}(P_j-S_j) by a single ascending sweep. Then A=Z_k+S_k. At each k compute Q_partial and Q_full by the preceding formulas and take their maximum among present values. This uses O(1) arithmetic operations per cell, no search through j or q. Explicit pseudocode:

    if J>L: return false
    P=[0, absent, ..., absent]
    T=0
    for t in v:
        T=T+t; Z=absent
        Q=[absent]*(L+1)
        for k=0,...,L:
            if P[k] present:
                Z=max_present(Z,P[k]-S[k])
                if P[k]>=t: Q[k]=P[k]-t
            if Z present and A=Z+S[k]>=t:
                U=(A-t)//K; r=(S[k]-T) mod D
                if U>=r: Q[k]=max_present(Q[k],U-((U-r) mod D))
        P=Q
    return P[L] present and (S[L]-T) mod D=0

The final test is equivalent to the presence of q=0 in the final interval. If the frontier is present, the invariant guarantees S[L]>=T. The algorithm also handles empty words in the word model; the original problem has positive n,m.

Bit complexity: |S_j|,|T_i|<=max(L,J)(K-1), p<=L, and all signed offsets are bounded by O((L+J+1)K). Standard integer arithmetic therefore gives polynomial bit complexity. Base-K digit extraction by integer division is polynomial in the actual input lengths. Here K=M and checking B=K^u uses repeated exact division, without factoring or numerical logarithms. We use O(L+1) integers for decision; reading and extracting the input and handling empty cases adds O(L+J+1).

Witness reconstruction stores the maximizing predecessor and branch at each present cell, plus the maxima. To realize any desired q in a cell's residue interval, its stored maximal branch supports q by the preceding argument. For a partial branch choose u=P_k-q,f=0,h=(u-t)/D; for a full branch choose u=P_j,f=q,h=(P_j+S_k-S_j-t-Kq)/D. Walk backward from (L,0), each predecessor at its stored maximum; then reverse and use section 1. Each carry reduces digit sum by D, so there are at most L-1 total carries (positive target). Every noncarry reduces length, so at most L-1 noncarries. Thus the produced word path uses at most 2L-2 rewrites. This is a direct constructive certificate, not a bounded heuristic.

## 5. Formal and computational evidence

Two standalone Lean 4.36.0-rc2 (Std only) source files:

* [SameLaneAgent8.lean](../sims/SameLaneAgent8.lean), exact Git blob 2430bc5ef42ed17c2fd30cc32a77361bda3f4d75. Kernel-checked collapse, backward closure for one/two outputs, both directions of the exact unbounded word certificate, compressed residual equivalence, length bound, and same_lane_iff_compressed. The Step constructors have precisely the three ordered replacements above with legal input-digit bounds. Seven printed axiom reports, only standard propext, Classical.choice, Quot.sound (some subsets), no sorryAx/custom axioms.
* [SameLaneFrontierAgent8.lean](../sims/SameLaneFrontierAgent8.lean), exact Git blob b333d98fa87825f045af49acafa987f7a15bac9b. Kernel-checked equivalence of the partial branch, full bound/residue criterion, maximum-predecessor replacement, prefix sweep using the equivalent minimum loss ell, invariant, downward closure, exact residue maximum, computable branch maxima and union, and exact new frontier representation. Eleven printed axiom reports, only propext and Quot.sound. The finite sweep bookkeeping and bit-complexity analysis in section 4 are written mathematical arguments, not claimed executable-algorithm verification by Lean. The previously established literal numeric-to-word bridge is also an external proof dependency, not formalized anew in these files.

[Python reference algorithm, exact DAG comparator, and constructive witness replay](../sims/same_lane_agent8.py), Git blob 0f902059a6f3e57f6a4033444ab8d3240df37e82. Run with Python 3 (no third-party dependencies); the test enumerates every nonempty input word up to lengths 12,10,7,6,5,5,4 for K=2,3,4,5,6,7,8 respectively. For every source, its complete descendant set by literal word rewrites equals the unoptimized certificate enumeration. The optimized decision accepts every one of those 1,133,123 ordered pairs and produces a checked concrete path; it also agrees with the exact DAG on 20 deterministic sampled targets per source, including 469,449 negative comparisons. Totals: 26,832 source words, 3,903,383 replayed concrete adjacent rewrites. Local PASS on the exact bytes above; finite diagnostics are not premises of the theorem.

## 6. Consequences and boundaries

This closes the same-lane polynomial decision gap left by A11 for commensurate positional arithmetic. Together with A11's distinct-lane theorem, every multiplicatively dependent pair of base/multiplier has a polynomial-time exact ordered-pair decision at the author-theorem level. This strengthens the original period question without adding a distinct original solution. For the other parameter regimes the Director/A70/A17 results and their independent-review gates remain separate. In particular no assertion about polynomial bit complexity uniform in the numerical base B for the coprime regime is made here. No claim of external novelty or independently verified status is made for this companion until review.

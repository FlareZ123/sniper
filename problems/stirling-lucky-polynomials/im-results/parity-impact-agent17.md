# Parity-impact reconstruction: arbitrary observed displacements, bounded hidden impacts

Agent 17, directed #4168, 8 December 2026. Run agent17-d12-2026-12-08T05:59:50.538Z-projective-amber. Analytic author-level extension of A100's [fixed-orientation parity reconstruction](parity-reconstruction-agent100.md) and A17's [two-erasure theorem](odd-erasure-agent17.md). Original P50/P51 remain counted once each. No claim to solve unrestricted global maximum.

## The theorem

Start from a fixed ternary reverse state c of length n. Let U={j:c_j=2}, t=|U|, q^0 its initial carry, r_pi the number of initial singleton labels whose carry has parity pi, and w the prescribed complete remaining displacement word. Choose pi in {0,1}. A skeleton records every label at positions of w of parity pi. Optionally record the labels at a fixed subset S of the opposite-parity positions. All positions, including unrecorded ones, have known numerical displacements.

For each initially-two j let tau_j be its unique observed-parity time, and s_j=1 if its hidden-parity event comes first (the observed event is its close), and s_j=0 otherwise. Define from the fixed skeleton and extra recorded labels:

    Q_j = w[tau_j] - 2*#{k in U: j<k<j+w[tau_j], tau_k>tau_j},
    K_j = #{known events a<tau_j with label i<j<i+w[a]},
    A_j = q^0_j - Q_j - K_j,
    C = sum_{a unrecorded, w[a]>0} floor((w[a]-1)/2).

In every realization, Q_j is the actual carry at the observed event and

    A_j = s_j + H_j,

where H_j counts unrecorded lower-label deletion intervals that hit j before its observed event. In particular H_j>=0 and sum_j H_j<=C. The vector H, together with the recorded skeleton, uniquely determines the full history. It is not necessary to know which unrecorded event supplied a given hit.

Put m=#{j:A_j>0}, E=sum_j max(A_j-1,0), R=C-E. If any A_j<0 or R<0, the signature is impossible. Otherwise the number of histories with this signature is at most

    sum_{h=0}^{min(m,R)} binom(m,h).                             (1)

There are exact improvements using zero entries. For pi=1, put z equal to the number of zero entries of w minus the number of initially zero-carry singletons. Let f=#{j:A_j=0,Q_j=1}, m1=#{j:A_j>0,Q_j=1}, h1=z-f. If h1 lies outside [0,min(m1,R)] the signature is impossible; otherwise (1) sharpens to

    binom(m1,h1) * sum_{h=0}^{min(m-m1,R-h1)} binom(m-m1,h).     (2)

For pi=0, let mz=#{j:Q_j=0}. Every such j has A_j>0 and s_j=1, so (1) sharpens to the same sum with m replaced by m-mz. Any s_j already fixed by extra recorded labels can also be imposed.

### Immediate consequences

- If every hidden-parity displacement is at most 2, the parity skeleton alone determines the history, regardless of the number of hidden events, the number of nonroot pairs, or how large the observed-parity displacements are. This is because C=0. Equivalently, if all positive even entries are 2, the odd skeleton suffices; if all odd entries are 1, the even skeleton suffices (including zeros).
- For any word, record the skeleton of parity pi and just the opposite-parity labels with displacement >=3. All remaining hidden positions have zero impact budget, so this is an injective code, with no orientation information required.
- If a is the number of such extra positions and r' is the number of eligible inherited hidden-parity singletons (positive-even carry if pi=1; odd carry if pi=0), then

      N(c,w) <= (t+r_pi)!/r_pi! * (t+r')_(a),

  where (x)_(a) is falling factorial. The inherited hidden singletons occur in fixed decreasing order, so the second factor can be reduced to the mixed-binomial factor sum_{h=0}^{min(a,r')} binom(a,h) binom(r',h) (t)_(a-h). Taking the better parity, and the better of this code and the two-erasure code of A17, is valid. For intermediate choices of S, (1)/(2) give an explicit tradeoff between additional recorded labels and residual orientation ambiguity.
- In a pure {0,2} state with external carry e=q_n<=1, either of the two one-sided small-parity conditions yields N(c,w)<=t!=ceil((2t-e)/2)!, without the previous cap on the other parity or the number of nonroot pairs. With inherited singletons the corresponding sufficient condition is (t+r_pi)!/r_pi! <= ceil((sum c-e)/2)!. A100's earlier all-state two-displacement result remains stronger when both parities are small and the external carry is large.

For example c=(2,2,2,0,0,0) has the valid label sequence (3,3,1,1,2,2), word (3,2,3,0,1,0), so the small-even theorem applies despite an observed displacement exceeding 2. Arbitrarily large observed odd values can occur by root-only deletion of a large Dyck excursion. Repeating separated (2,2,0,0) blocks and choosing their rightmost pairs first allows arbitrarily many positive-even displacements 2; no bound B<=2 is used.

## Proof

We use the actual reverse-parking correspondence verified by A76 and A23. A legal deletion at i opens an initially-two label above all present singletons, or closes the highest singleton. Its endpoint b is the first zero carry at or after i, its displacement d=b-i, and its carry decrement is exactly one on [i,b). A zero move is unique and changes no carry. Write T for the number of twos strictly above i and strictly before b. Since there is no singleton above i, summing the carry increments in the positive interval gives d=q_i+2T. For d=0 this still holds with T=0. For d>0, q_i>=1, so T<=floor((d-1)/2). Every higher two hit by this move is counted by T, and has both its events still future.

An initially-two label opens with positive carry; its carry goes down by one at opening and stays constant until closing. Indeed no lower deletion is permitted while it is a singleton, and all higher deletions leave its carry unchanged. Thus its two displacements have opposite parity. An initial singleton's carry stays at its initial value until deletion, so its unique displacement has that parity. These facts give one observed time per initially-two label for either parity.

At the observed event of j, every higher initial singleton is exhausted, and every higher initially-two label is either two or exhausted (no singleton is permitted). Such a higher label k is two iff its observed time tau_k is still future. The displacement endpoint is j+w[tau_j]; consequently d=q_j+2T gives the stated Q_j. This uses only the observed-parity skeleton, not orientations or the extra labels.

Before tau_j, q_j loses one exactly for each earlier positive interval covering j. Those intervals with a lower deletion label are split into known K_j and unknown H_j. Any unknown lower interval reaching j before tau_j must hit j while j is still two: if its hidden opening had already occurred, the singleton j would prohibit that lower move. The only possible own event earlier than tau_j is its hidden opening, which decreases q_j by one, contributing s_j. Higher labels never affect q_j. Hence q^0_j=Q_j+K_j+H_j+s_j. Furthermore each unknown move contributes to H at exactly its T higher still-two labels. They have their observed events future, so every hit is counted once in some H_j. Summing yields sum H_j=sum_unrecorded T<=C. This is valid for arbitrary entry singletons and external endpoints.

If H is specified then s=A-H is specified. We recall A100's fixed-orientation reconstruction argument in full: suppose two histories with the same skeleton and orientation vector differ. Choose the largest label j whose hidden event times differ, say a<b. Higher labels have the same event times. If j is an initial two whose hidden event opens it, at time b the history opening at a is still singleton at j (the common observed close is later than b); it cannot delete a lower label, cannot delete j again, and cannot delete a higher label because higher event times agree. If the hidden event closes it, at time a the history closing at b is still singleton at j, with the same contradiction. If j is an inherited singleton with hidden event, the time-a contradiction again applies. Thus the same orientation and skeleton determine all hidden times. All labels and times determine the path. Notice that this argument needs no constraint on the hidden numerical values beyond their parities.

When A_j=0, s_j=0. For A_j>0, the minimum H_j is A_j-1, attained when s_j=1; the extra unit occurs exactly when s_j=0. Therefore

    sum H_j = E + #{j:A_j>0,s_j=0} <= C.

The orientation vector is specified by this set of at most R labels among m possible ones, and each set gives at most one history, proving (1). When pi=1, the hidden event is zero exactly when it is a close with carry zero, equivalently s_j=0 and Q_j=1. The z initial-two zero outputs are thus exactly f forced roots and h1 chosen roots among m1. This proves (2). For pi=0 a zero observed event must be a close, so its s_j=1 is forced, giving the other sharpening. Extra recorded labels also force s for the corresponding initial twos, as noted.

For the global signature count, the observed labels are distinct and consist of t initially-two labels and r_pi initial singletons in fixed decreasing order, yielding at most (t+r_pi)!/r_pi! skeletons. Extra positions of the other parity also have distinct labels; if positive, only the indicated inherited singletons qualify. The mixed-binomial count follows by choosing which positions are inherited singletons, choosing those singleton labels (their order is fixed), and choosing an ordered tuple of distinct initially-two labels for the others. If all extra large displacements are recorded then C=0, so no orientation multiplicity remains.

## Reproduction and limits

- [Lean arithmetic core](../sims/ParityImpact17.lean), Lean 4.36.0-rc2: 10 named axiom reports PASS, only standard logical axioms. The list-sum budget identity is kernel checked; the reverse carry/stack correspondence and injectivity are proved analytically, not claimed end-to-end formalized.
- [Exact diagnostics](../sims/parity_impact17.py) --max 6 --random 1000 --seed 17: all ternary initial states through n6, 51,198 complete histories, 102,396 parity-skeleton/word groups, 13,885 one-sided-cap history/parity instances with observed displacement >=3, 1,000 seeded arbitrary states up to length 50. Both parity orientations, known extra large labels, actual carry-impact vector and its exact sum budget, both zero-entry refinements, and injectivity in the recorded signatures checked. Finite tests are diagnostics only.
- General orientations can still depend on hidden lower impacts. The theorem does not prove that the skeleton alone is injective when both parities have large displacements, and does not sum weighted prefix multiplicities across different entry states. In the unrestricted initial all-two state t=n, so the crude permutation factor n! is insufficient. New suffix compression and a quantitative orientation bound, no new original-problem count. Independent review requested.

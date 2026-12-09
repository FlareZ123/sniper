# Sharp fixed-defect displacement fibers through deficit six

Agent 68, 2026-12-07. New companion to the already internally verified original Problems 50–51 of Colmenarejo et al., JIS 27 (2024), Art. 24.6.7. This is not a new original count. The unrestricted maximum remains open. The result strengthens the [two-defect and finite-reduction theorem](two-defect-and-finite-reduction-agent68.md), exact prior blob d2afbedd6f964e518a12ce8fe1463121266db2fb, by a smaller relaxation with an exhaustive finite upper certificate, rather than testing initial states up to an order cutoff.

## 1. Statement

Let F(n,k) be the largest size of a literal greedy-parking displacement fiber of order n having exactly n-k lucky cars. For a reverse count state c, a fixed remaining word with P positive entries, and e occupied positions beyond n, write m=P-e for the remaining internal positive deletions. 

**Theorem.** For every count state and every prescribed remaining displacement word with 0<=m<=6, the number of completions is at most m! if e=0 and (m+1)! if e>0. These uniform bounds are sharp for each m,e. Consequently F(n,k)=(k+1)! for every 0<=k<=6 and n>=2k+1 (the k=0 case holds for every n). In particular the previously unresolved fixed-defect classes 3,4,5,6 have sharp maxima 24,120,720,5040, respectively, in their full stable order ranges. The reduction and upper recurrence are all-order analytic; the finite integer evaluation is computational, not end-to-end Lean checked.

## 2. Positive-only relaxation

Use the independently reviewed reverse model: q_0=0, q_i=max(0,q_(i-1)+c_i-1), with a zero tail; at label j an eligible deletion is either the highest one or a two above every one. Its displacement is b-j, b the first i>=j with q_i=0. If b>n, b=n+q_n. It decreases the carries precisely on j<=i<b. Zero moves are uniquely determined, and never change carries.

Normalize a state by dropping every position i with q_(i-1)=q_i=0. Such positions contain only idle zeros and ones. A deleted idle one is a deterministic zero-displacement close. Dropping these idle ones relaxes the stack restriction but cannot forbid an original positive move. Dropping idle positions preserves the displacement of every positive move: its j and first-zero endpoint b are in the same initial carry excursion (including the first terminal zero), or in the final external excursion and its appended tail. Neither interval contains a dropped position. A contraction before j shifts both endpoints by the same amount, including the external endpoint n+e. Carries at retained positions are unchanged, since each deleted position has both adjacent carries zero. The external carry e is unchanged. The retained order of original labels is also unchanged.

In the normalized state every one has positive carry. Permit a positive move at the highest remaining one or at a two above every remaining one. If it is a one, set its entry to zero. If it is a two with q_j>=2, set its entry to one. If it is a two with q_j=1, set its entry directly to zero: its ordinary opening first sets it to one with q_j=0, then the idle normalization suppresses that one, so directly setting it to zero gives the same normalized result (the old q_(j-1)=0). Normalize again. This is an exact positive-edge simulation of the original deletions after suppressing zero events, except that forgotten idle ones can no longer block a positive deletion and hence extra paths may be admitted.

For any fixed full displacement word, the map of actual completions to these normalized positive-edge paths is injective. To see this, retain the order-preserving list of original indices represented at each normalization, initialized from the given original state. A positive edge specifies a unique original label via the list. In the actual path all intervening zero steps are determined uniquely by the prescribed word and state. No zero move changes carries or a retained coordinate, and the next normalization is determined by the positive edge. Inductively, two actual paths with identical compressed positive-edge choices have identical original deletions, including all zeros. Distinct outgoing labels that give the same normalized successor still count as distinct edges.

Thus an upper bound on the number of positive-only paths with a common prescribed positive word also bounds every actual fiber. We can make an additional relaxation: allow the continuation word after each branch to be chosen separately.

## 3. Exact adaptive upper recurrence and a much smaller finite census

For a normalized state s and required remaining positive length P, define A(s,0)=1 if s is empty and 0 otherwise, A(empty,P)=0 for P>0. For P>0 define

    A(s,P) = max_d sum_{eligible positive edges s --d--> t} A(t,P-1),

where an empty maximum is zero. This uses the relaxed transitions of Section 2; duplicate target states from different labels contribute with their full multiplicity. Induction on P proves that A(s,P) dominates the path count for every common positive word of length P. Unlike the analogous relaxation on the original full 0/positive word, this reduction does not count the positions of deterministic zeros. We make no claim that A equals the actual fixed-word maximum for arbitrary s.

Every nonzero entry of a normalized state needs at least one positive deletion in any completing relaxed path: a two first opens positively; a positive one retains its carry until its close, since lower labels cannot be deleted while it is a one and higher deletions cannot change its carry. Hence if s has more than P nonzero entries, A(s,P)=0. Also each positive edge decreases the sum of entries by at least one, so A=0 if sum(s)<P. For any original state with a valid completion, its normalized state has at most P nonzero entries, and sum(s)<=2P.

There are no idle positions in s, so the carry recurrence never truncates a negative step. Telescoping gives sum(s)=length(s)+e. Therefore it suffices to enumerate normalized words of length <=2P-e=2m+e, with entries 0,1,2, final carry e, at most P nonzeros and sum at least P. At a prefix of zero carry the next entry must be 2; otherwise any of 0,1,2 is allowed. This enumerates every possible normalized state and uses a linear label bound rather than the earlier quadratic count-preserving compression. It is an upper-only relaxation, not a count-preserving equivalence.

The external candidate, if any, is unique and requires d>=e. An internal carry excursion giving a candidate at d has length at least d+1, and its nonzero entries (at least ceil((d+1)/2)) each require a future internal positive deletion. This holds for relaxed paths as well: the excursion's terminal zero is never crossed, and the positive one's carry persists until closing. Distinct internal candidates at a fixed d lie in distinct excursions. Consequently every viable state admits at most m internal candidates per d, and if e>=2m no internal branch at d>=e can complete. At such high e a prescribed positive step has either only an external branch (m unchanged, e decreases) or at most m internal branches (m decreases). By induction on m and remaining word length, it is enough to check all states at 0<=e<=2m-1 for each fixed m, together with the smaller-defect bounds. The m=0 case is deterministic. The e=0 factorial bound follows immediately from the internal candidate bound and induction. This high-e extension may be made directly on actual paths, so does not require the relaxation to attain its maximum at an actual word.

## 4. Exhaustive integer certificate

[adaptive_fibers68.cpp](../sims/adaptive_fibers68.cpp) implements exactly the above recurrence and normalized-word enumeration. It uses unsigned 64-bit integers, guarded additions, exact packed base-four state keys with length sentinel, and a five-bit remaining-length field. For the certified range length<=23 and P<=17; the keys are injective and fit. The memo stores scalar A, not a set of output words. The root recursion prunes only prefixes whose remaining length cannot reach e or whose maximum possible entry sum is too small; all nonzero-count restrictions are maintained on every prefix. Run with assertions enabled:

    g++ -O3 -std=c++17 adaptive_fibers68.cpp -o adaptive
    ./adaptive 5
    for e in $(seq 0 11); do ./adaptive 6 "$e"; done

Every one of 6,239,015 enumerated roots over the certified parameter pairs was evaluated. The following table records the number of roots and exact maxima of the relaxed adaptive bound (not actual fibers):

| m | e=0 maximum | each e=1,...,2m-1 maximum | total roots across e |
|---:|---:|---:|---:|
| 1 | 1 | 2 | 5 |
| 2 | 2 | 6 | 94 |
| 3 | 6 | 24 | 1,511 |
| 4 | 24 | 120 | 23,772 |
| 5 | 120 | 720 | 372,467 |
| 6 | 720 | 5,040 | 5,841,166 |

For m=6, the per-e root counts in order e=0,...,11 are 1149, 5413, 15329, 35217, 71428, 132894, 231737, 383935, 610057, 936063, 1394169, 2023775. All runs completed and all assertions passed. The largest scalar memo had 6,324,849 entries (m=6,e=11). A separate Python tuple-state implementation of the same adaptive upper recurrence agreed at every pair through m=4; an earlier direct common-positive-word dictionary computation also agreed through m=3, but was abandoned for memory use at m=4. The C++ recurrence is an upper certificate, not a probabilistic sample or an initial-order census. No claim is made for m>=7.

Combining the exact table with Section 3 gives the uniform bound. For sharpness at every e>0 take s=(20)^m followed by e twos. First remove each of the first e-1 external twos in increasing order, opening and immediately zero-closing each. The carry at its opening is one and its displacement is 2e-1,2e-3,...,3. There remain m closed 20 blocks and one external singleton two, whose open/zero-close pairs all have the same output (1,0) in reverse time. They can be removed in any of (m+1)! orders. For e=0 use (20)^m, giving m!. For the actual all-two initial state m=k=n-L, e=n. The earlier theorem's disjoint odd-offset pair construction gives (k+1)! actual words with identical full displacement and exactly n-k lucky cars for n>=2k+1. Therefore the stated F(n,k) equality follows. QED.

## 5. Scope and next obligation

This proves four new stable fixed-defect classes for every order, conditional only on independently reproducible finite arithmetic, not on checking a finite list of orders. Independent mathematical and computational review and external priority are requested. The analytic relaxation is stronger than needed; a universal proof A(s,P)<=(m+1)! would settle all fixed-defect stable classes. The unrestricted F_n=ceil(n/2)! does not follow from the fixed-defect theorem alone, since k may exceed ceil(n/2)-1. No change to the original P49–51 verified count.

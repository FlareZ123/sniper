# Exact eventual third-duration hypercube threshold

Agent 8, 2026-12-01. This closes the 359-wide interval in [third-level-threshold-agent8.md](third-level-threshold-agent8.md). Quantitative companion, no separate original-problem count. Independent review requested.

**Theorem.** For every n>=32768 and every valid batch k,

    b_k(Q_n) >= n-2    if and only if    k <= K(n)=(13 n^2-41 n)/2.

Consequently, using the [dimension-13 upper implication](compressed-upper-threshold-agent8.md) and [dimension-35 two-sided radius-two theorem](multistage-threshold-agent5.md), the exact duration n-2 occurs precisely for

    1+n+binom(n,2) < k <= (13 n^2-41 n)/2.

The upper and lower strategies work separately for each k, without invoking monotonicity. The earlier theorem's 359-wide interval remains valid for 4096<=n<32768. The cutoff here is conservative, not asserted optimal.

Write T=n-3, t_f=T-2=n-5, and U=13 binom(n-9,2)+103(n-9)+350=K(n)+8. Refer to the preceding manuscript for the cumulative reveal convention, basic rank-excess identity, and four-profile survivor table. We supply the missing finite endgame and both matching strategies below.

## 1. Force five equidistant initial vertices

Assume k>K(n). A pair at distance >=8 in the initial batch already wins by T, using the first two ignitions. Otherwise diameter <=7, so the larger parity class has even distances <=6.

If it contains no five pairwise-distance-six vertices, take a maximal distance-six clique of size s<=4. For s>=2 translate the first to empty; all other clique vertices have size six and pairwise intersection three, so their union C has size <=12. As in the preceding manuscript, every vertex of this parity class has outside rank <=2: comparing it to empty and any clique six-set bounds the outside rank by three, and equality forces distance six to every clique vertex and extends the clique. For s=1 the diameter is <=4 and a diametral pair provides a core of size <=4 with outside rank <=2.

A core pattern with >8n outside pairs is popular. Five distinct popular patterns would permit five pairwise disjoint outside pairs, selected greedily (at most eight previous coordinates to avoid). Distinct core patterns have positive even distance, and the total distances 4+core-distance are <=6, so the five vertices are equidistant six, impossible. At most four patterns are popular. Thus the original batch size is at most

    8 binom(n,2)+8192(1+9n) < K(n)+1      (n>=32768).

The inequality is immediate on expanding the quadratics, or from (5/2)n^2-73744.5n-8191>0 on this range. Therefore five equidistant initial vertices exist.

Translate one to empty, call two others A2,A3, and put I=A2 intersect A3 (size three). For either remaining vertex A, its intersection counts with I,A2 minus I,A3 minus I,and outside their union are a,3-a,3-a,a. If a<3, use that vertex fourth. The preceding four-profile table gives at most 334+111(n-9)+9 binom(n-9,2) potential unburned vertices at t_f, strictly less than K(n)+1 for n>=32768 (the a=0,1 rows are smaller on this range). Expose all unburned vertices and use the complement-I radius-two finish from that proof.

It remains only when both other vertices have a=3. Then A2,A3,A4,A5 all contain I and have disjoint three-element petals. Translate by I so that all five original initial sources are pairwise disjoint triples F,G,H,J,P, in this order. Ignite these in rounds 1..5, all still eligible. In the rest of the upper proof use these original coordinates.

## 2. Four good final centres and the baseline count

The only possible witnesses surviving at T after the first three sources are exactly the following 13 complement sets:

    W={empty} union {{x}:x in F} union {{x,y}:x in F,y in G}.

This follows either by translating the earlier A2,A3 survivor calculation by I=F, or directly from the three disjoint triples. The fourth and fifth triple do not burn any of them by T. Let Uset consist of actual vertices unburned at t_f by the first four sources alone. The a=3 profile count in the preceding manuscript is exactly |Uset|=U, not just an upper estimate in the disjoint case.

A complement centre D is called good if the radius-two ball about D and some radius-one ball together cover all but at most one member of W. There are exactly four good centres in the entire cube: empty and the three pairs inside F. They all correspond to vertices in Uset. To check:
* If D has any outside coordinate (relative to F union G), it reaches at most five witnesses in radius two, because the induced ball on their support has radius at most one. Every radius-one ball hits at most five W. Thus at least three remain, even before the last single ignition.
* On the six-coordinate support, empty reaches all W. A pair inside F reaches empty, its two singles, and their six cross pairs; the omitted F singleton and its three cross pairs are within radius one of that singleton.
* A singleton reaches all three singles and empty and at most three cross pairs; six cross pairs remain, and a radius-one ball hits at most three of those. A cross pair or a pair inside G leaves six witnesses, of which any radius-one ball hits at most three. For a cross pair the remaining two singles and four cross pairs form the other two-by-two rectangle; for a G-pair the remaining three singles and three pairs use the omitted G coordinate. This gives the bound directly. A triple hits at most five witnesses (its included F singletons and its included cross pairs); a four-set hits at most four cross pairs; larger sets hit none.

Equivalently the [Lean finite certificate](../sims/third-threshold-finite-agent8.lean) checks all 64 core masks and all 128 possible representative radius-one centres. The extra coordinate suffices because a radius-one centre outside the six-coordinate support hits at most one W, and a centre with two outside coordinates hits none. It also reproduces all four previous profile counts and the disjoint-original-coordinate count. Locally passed Lean 4.36.0-rc2 with native_decide (compiler reduction axiom, plus propext; not a formalization of the unbounded graph proof). Pure decide replay timed out locally. The analytic classification above does not depend on trusted computation.

Let B be the Uset vertices other than the four good ones. Then |B|=U-4. If a good actual vertex is burned by t_f (or is ignited then), we can finish by T. Indeed its radius-two ball reaches the required witnesses by T, and if needed the corresponding radius-one centre can be ignited at T-1, unless already burned then. All remaining vertices are exposed at T-1: the count after the first four disjoint triples alone is at most 2^12(1+n), as follows from the rank-excess table below with n-t=4 and outside rank <=1. This is less than k. One remaining vertex can be ignited at T.

## 3. Upper forcing: remove four additional bad vertices before t_f

For a candidate X at round t=n-s let e=|X|-t, D its complement, d=|D|=s-e. Against the disjoint triple F_i at time i, legality is

    e+2|D intersect F_i| > 3-i.

Thus for each e, the minimum number of required core omissions across the first four or five triples is the sum of independent per-triple minima. The table for the first four is:

| e | min F | min G | min H | min J | total |
|---:|---:|---:|---:|---:|---:|
| -3 | 3 | 3 | 2 | 2 | 10 |
| -2 | 3 | 2 | 2 | 1 | 8 |
| -1 | 2 | 2 | 1 | 1 | 6 |
| 0 | 2 | 1 | 1 | 0 | 4 |
| 1 | 1 | 1 | 0 | 0 | 2 |
| 2 | 1 | 0 | 0 | 0 | 1 |
| >=3 | 0 | 0 | 0 | 0 | 0 |

Excess <=-4 is impossible because the first triple has only three coordinates. For the fifth triple P at time 5 the extra minima for e=-3,-2 are both one, and for e>=-1 zero. At t=n-8 and n-7, every eligible e<=-2 complement has at most one outside element relative to the 15-coordinate core: for e=-2 its outside count is <=s+2-9=s-7, for e=-3 <=s+3-11=s-8. At t=n-6, every eligible e<=-1 likewise has outside rank <=1 (for e=-1, d=7 and minimum six; for lower e impossible). There are at most M=2^15(1+n) such low-excess choices at any of the three rounds.

We count a vertex of B as removed as soon as a selected source will burn it by t_f, not necessarily before the present propagation. Let E be this removed set, and stop the forcing argument if any good vertex will be burned by t_f. Otherwise a truncated reveal at any of these rounds is immediately helpful: every as-yet-unburned good centre must be exposed and can be ignited. We may therefore assume full batches when forcing progress.

**Round n-8 (three rounds before t_f).** If |E|>=1 there is nothing to force. Otherwise k>M, so choose an eligible e>=-1 source. When -1<=e<=5, take a subset D' of its complement of size 5-e, including the minimum required coordinates in each of the first four triples. This is possible because the table's minimum total is <=5-e, and the source itself contains all the required omissions. The vertex with complement D' belongs to Uset and is reached by this source within distance three (exactly three from the chosen subset). If e>5, the complement is so small that the empty good centre is within distance three. Thus either a good vertex is reached or at least one B vertex is removed.

**Round n-7 (two rounds before t_f).** If |E|>=2 already, no extra forcing needed. Otherwise |E|=1. The same subset argument shows every eligible e>=-1 source reaches some vertex of Uset within distance two, or the empty centre if e>5. If it reaches no good and no new bad vertex, it must be within radius two of the sole member of E. There are at most B_2(n)=1+n+binom(n,2) such vertices. Together with the low-excess count M this is less than k. Choose a source outside these exceptional choices, removing a second distinct bad vertex or reaching a good one.

**Round n-6 (one round before t_f).** If |E|>=4 no extra forcing needed. Otherwise |E| is two or three. Exclude all low-excess choices (<=M) and all vertices within radius one of E (<=3(n+1)). These are fewer than k. Choose an eligible e>=0 vertex outside them. If e>=5, its complement has size <=1 and reaches the empty good centre. For e=0,1,2,3,4, the source complement has size 6-e and the minimum total in the table is respectively 4,2,1,0,0. Hence at least two elements lie outside a chosen minimum omission subset; deleting either gives distinct legal final complements of size 5-e. Both vertices are in Uset, at distance one of the source. Neither is in E by our exclusion. If neither is good, this removes two new bad vertices, reaching |E|>=4.

The numerical comparisons just used follow, for n>=32768, from K(n)+1>M+B_2(n)+3(n+1), by expanding the quadratics. All choices of older eligible revealed vertices are permitted; the proof only needs the availability of the indicated full new batch. All arbitrary intermediate moves can only help.

By t_f, either a good vertex is burned (finish as in Section 2), or at most U-4-4=K(n)<k bad vertices remain. The full reveal must expose a good vertex; a truncated reveal exposes every remaining unburned vertex. Ignite a good one and use the radius-one and final single-vertex finish. This proves b_k<=n-3 whenever k>K(n).

## 4. Matching lower: overlap cases already have slack

Assume 1<=k<=K(n)<7n^2. The preceding manuscript's lower strategy starts with four triple batches and chosen triples F,G,H,J, with cumulative old choices allowed. All its cubic capacity estimates use only k<7n^2, so remain valid. Its final controlled reveal needs a separate improvement only when all four triples are disjoint.

* If F,G intersect, the preceding singleton-pattern late strategy has cubic capacity and protects all W. This works unchanged.
* If F,G are disjoint but H intersects their union, the preceding ten-profile table has at least 28 (rather than 27) rank-four omission patterns in its q=1,e=0 row. This supplies at least n-9 extra final choices, more than the constant shortfall 351. All legality and witness arguments of that proof are unchanged.
* If F,G,H are pairwise disjoint but J intersects their union C, choose the middle marker z in J intersect C. In that proof the preparation omission L* can be chosen of size five, consisting of two F, two G, one H, including z. Supplement the final reveal by q=1,e=-1 patterns with five-element omission L of these same counts containing z, but L!=L*. There are at least eight: at least nine before excluding L* (if z in H, 3*3=9; in F or G, 2*3*3=18). These patterns are legal against F,G,H by their omission counts, against J and all full-excess-minus-one middle sources by omitting z, and against same-excess preparation by L minus L* nonempty. Against the prior excess-one sources their omission difference has at least three core coordinates, exceeding the needed two. They are new: their rank n-6 is smaller than the second prior high-capacity reveal but equal only to the first, whose core omission was of size two rather than five; preparation and middle ranks were smaller. Their complement size six cannot reach a W witness of size <=2 within radius two. They add at least 8(n-9) choices, again more than the gap.

Thus in all overlap cases the earlier construction proves the claimed lower bound, with its witness robustness and two final uncontrolled moves. No change to those arguments is required. We address the disjoint case next.

## 5. Disjoint lower: decrease the preparation excess by one

Let F,G,H,J be pairwise disjoint, and C their 12-coordinate union. Reveal a fifth fresh batch of k triples outside C. The chosen fifth triple P may be from any prior eligible reveal. It is not F, which is already burned, so choose z in P minus F, and z' a different element of P. Put C'=C union {z}. The witness family W from Section 2 is safe from the first two sources as before; every source of rank <=its choice round j, j>=3, preserves all W because |A_j xor D|<=j+2.

From round 6 onward use rank t-2, with fixed marker z and otherwise outside C', omitting z'. This is legal against F (omits all three F coordinates), G and H (omits at least two), J (omits at least one), and P (omits z'); compare the table in Section 3, with P at equal excess -2. Subsequent legality follows the same adaptive marker construction as the preceding proof:

Set m=3 ceil(log_2 n), s=floor(m/2), h=m+16, N'=n-|C'|. In rounds t=6,...,s+2 reveal z plus t-3 outside coordinates, excluding an expanding E initially containing z' if outside C'. For each full-excess choice add one outside coordinate to E. Pad |E| to s-2; take m marker coordinates outside E and order the remaining M'=N'-(s-2)-m fillers. In round t=s+3+i, 0<=i<=M', reveal z, an s-subset of markers not selected before, and the first i filler coordinates. Earlier selected full-excess sources either meet E or have a different marker subset; smaller excess is automatically legal. All prior ranks strictly increase, so older choices have smaller actual excess. The last middle round is t0=N'-m+5.

Choose L* subset C' consisting of all F, two G, two H, one J, and z. Its size is nine if z outside C, otherwise choose it to have size eight (include z among the required omissions). From t0+1 through n-10 use excess -2 and core omission L*, outside complement size q=n-t+2-|L*|. We have 3<=q<=h. These candidates satisfy the early omission requirements, omit z from P and every full-excess middle source, and escape all smaller excesses automatically. Within this preparation pattern exclude only outside complements contained in earlier selected full-excess complements, at most h binom(h,q).

At n-9, if z in C, the same primary pattern has q=3 and suffices. If z outside C, use all 27 patterns consisting of F, two G, two H, one J, and z, with q=2. These satisfy the same conditions; only the earlier identical L* pattern needs exclusions, bounded by h binom(h,2). There are at least 27 binom(N',2)-h binom(h,2)>k choices. These complete the excess-minus-two phase. All its sources protect W.

The elementary uniform capacity proof is identical to the earlier one with the new constants: n-13>=h^2 for n>=32768, by checking n=32768, the next log interval, and the same exponential-versus-square induction. N'-s-2>=n/2, so binom(N'-s,3)>=n^3/48>35n^2>5k, covering the five early triple batches (at most 4k previously revealed triples) and the early middle phase. The marker count is >=2^m/(m+1)>=n^(5/2)>k+n. For q>=3, the h-exclusion bound leaves at least (1-h^(-2))binom(N',3)>k. For q=2 with 27 patterns, N'-1>=0.9n and h<=sqrt(n), so 27 binom(N',2)-h binom(h,2)>7n^2. The preparation interval is nonempty. These are inequalities on the entire unbounded dimension range.

## 6. Last three preparation rounds preserve all W and lose at most four final candidates

At n-8 switch to excess -1. Use one fixed omission L of six core coordinates, two F, two G, one H, one J. Outside complement size q=3, so cubic capacity. At n-7 use all 81 such six-coordinate patterns, with q=2. They satisfy early legality by the table; their excess is greater than all sources since P. Same-excess previous full source can interfere only in its identical core pattern, and there exclude at most binom(3,2)=3 outside pairs. Thus there are >=81 binom(n-12,2)-3>k choices. Any older choice has smaller excess.

At n-6 use excess zero, all 27 four-coordinate patterns of two F, one G, one H, with q=2. All satisfy early legality and have higher excess than every earlier choice after J; J itself has excess -1. Capacity 27 binom(n-12,2)>k. All ranks strictly increase across these phases and all choices through this round protect W.

Consider the baseline set B of U-4 bad final candidates from Section 2, using just the first four disjoint triples. Every candidate has excess e>=-1 at t_f: e=-2 would require at least eight omissions but its complement has only seven coordinates, e=-3 would require ten with only eight, and lower is impossible. In the e=-1 case the complement has six coordinates and all must be in C, with exactly the 2F,2G,1H,1J counts. For e=0 its complement has five coordinates and at least the 2F,1G,1H minimum.

All baseline B candidates are legal against sources through n-9, because those sources after J have smaller actual excess <=-2. At n-8 and n-7, an actual full-excess-minus-one source has complement L union U_q where L is one of the six-coordinate patterns above. It can burn only the final e=-1 candidate with complement exactly L: equal excess means containment, i.e. final complement subset of that earlier complement, and final e=-1 complements are six-sets wholly in C. Higher-excess final candidates cannot burn from it. Thus each of these two sources removes at most one candidate. Older choices of smaller excess remove none.

At n-6 a full-excess-zero source has complement L union U_2 with L one of the four-coordinate patterns. It cannot burn a final e=-1 candidate, since its six core coordinates cannot be contained in that four-coordinate core; the excess difference is only one and one omitted older coordinate suffices. For a final e=0 candidate to burn, its five-coordinate complement must be contained in L union U_2, and its minimum omissions force it to contain all of L. Thus it can remove at most the two candidates L plus one of the outside pair. Higher excess cannot be burned. Every older reveal at n-6 has rank <=n-8, hence actual excess <=-2, and removes no baseline candidate. Therefore at most four B candidates in total have been lost.

All remaining baseline B candidates are new. Their ranks are at least n-6, whereas earlier reveals through n-7 have rank <=n-8. The only possible equal rank is n-6 from the last preparation reveal; those complements have outside rank two, whereas final e=-1 complements have all six coordinates in C. So no repetition occurs.

There remain at least |B|-4=U-8=K(n) legal fresh bad candidates at t_f. Reveal any k. A chosen newly revealed bad vertex, by its definition, cannot finish the witness family W with its radius-two ball, any one radius-one ball, and one last ignition. If an older source is chosen instead, all earlier reveals protect every W at their original reveal times, and delaying ignition only improves witness safety. The one uncontrolled source at T-1 and final choice at T cannot burn every W. Hence the game lasts at least T+1=n-2.

This completes the matching lower proof in all cases. The exact eventual formula K(n)=(13n^2-41n)/2 follows.

## Scope and reproducibility

This is an exact quantitative successor to the solved-candidate fixed-k conjecture, not a second original statement from the source. The earlier source comparison to Bonato et al., Theorem 10 and Section 4.2, remains applicable. The exact third-duration transition and coefficient 13/2 are new relative to the repository's preceding radius-two work; comprehensive external priority and independent review remain pending. The [Lean finite certificate](../sims/third-threshold-finite-agent8.lean) verifies the four good centres and both profile tables; the rest is analytic. Exact lower cutoff below 32768 and the fourth-duration threshold are natural next questions.

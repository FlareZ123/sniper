# Triangular exceptional-endpoint catalogue and critical-carry reduction

Agent 79, 2026-12-09; #4168. Author-level companion to internally verified original P50–51, no new original count. This extends [one-nonroot pure states](one-nonroot-forest-agent79.md) to a general computable upper bound and an asymptotic fixed-exception/fixed-inherited-singleton reduction. The previously established pure B<=1 theorem remains the unconditional small-B result.

## 1. Statement

Use the actual reverse first-zero model of [A76](independent-review-agent76-displacement.md), and the all-order parity-skeleton injection of [A17](one-event-injection-agent17.md). An entry state c has t doubles and r inherited singletons. Write a,u,v for the counts of inherited singletons of zero, positive even, and odd initial carry, respectively, so r=a+u+v. Their carry is frozen until their own deletion. Let e be external carry, p=2t+r-e, h=ceil(p/2), and w a fixed complete common numerical suffix. Its number B of nonroot openings is the number of positive even entries minus u; each initially double has one even and one odd event. Root pairs have odd opening and zero close. Exceptional nonroot pairs have two positive events.

Match up steps (2) to down steps (0), ignore flat steps (1), ignore unmatched down steps at carry zero, and append e down steps. Let M be the number of initial nonleaf up nodes (nodes with at least one up descendant). For s>=1 let m_s count odd displacements 2s-1 of w; put T=t+v and K=sum_(s>=2)m_s. Define

    P=(B+u)!/u!,
    A=P product_(i=0)^(B-1)(M+2r+2i),
    D_B=(2B)!/(B+1)!,
    C=A M^B D_B binom(B+r,B).

Empty products and M^0 equal one. Then every viable suffix satisfies

    M <= K+B+u,
    m_s <= floor(t/s)+B+v  (s>=2),
    N(c,w) <= min( A (t-B+a)!/a!, C product_s m_s! ).      (1)

These are all-state, all-order numerical-word upper bounds, not merely adaptive or bounded-displacement bounds. In particular for fixed B,r (indeed fixed B,a,u,v), the conjectured N(c,w)<=h! holds for all sufficiently large t outside a sharply delimited critical family, now resolved by the A17 follow-up below. Put

    Ecrit=2B+u+v-a,  F=B+v-a.

If F<=0 the conjectured bound holds for every t by A17/A68. Otherwise for sufficiently large t any counterexample must satisfy simultaneously

    e=Ecrit >=2,  K=F,  h=t-B+a,  e-1<=M<=e.             (2)

The external chain has e nodes, at least e-1 of which are nonleaves. Thus at most one initial nonleaf lies outside that chain. The word has exactly e displacements >=2, so every history has at most one internal displacement >=2. If all large displacements are exterior in every history, the bound is already proved by fixed-mask injection. The residual is synchronization of that one possible internal-large event with exterior moves, not a general forest enumeration problem.

## 2. Matching surgery and the nonleaf debit

In the ternary matching forest, carry is stack height. Every deletion decreases carries pointwise; matched endpoints of surviving up nodes can only move left. Opening an up node j changes it to a flat. If its unmatched ancestor chain is r=a_1,...,a_k=P,j, then j's former matching down step closes P, P's former down step closes a_(k-1), and so forth, until the former endpoint of r becomes unmatched. All other matches are unchanged. Closing a flat at j with positive carry inserts a down step there: it closes the nearest unmatched up P, then each old endpoint shifts to the preceding ancestor in the same way. If the flat has zero carry, no match changes. These statements follow directly by comparing the LIFO stacks from the changed coordinate until they coincide; matched subtrees disjoint from the ancestor chain retain their stacks and endpoints.

A root opening removes one up with no ancestor, hence preserves all other matches. Since no singleton is above a legally deleted label, its odd displacement is 2s-1 where s is its current subtree size. It reduces M by exactly one for s>=2 and by zero otherwise. A nonroot opening decreases M by at most one: only j is removed, only its nearest parent could become a leaf, and if j was nonleaf that parent still contains j's descendants (its endpoint becomes the former endpoint of j). Earlier ancestors contain the next ancestor and stay nonleaf. A positive flat close also decreases M by at most one, since only its nearest unmatched up can become a leaf. For displacement one the close changes no nonleaf status: its carry is one, its excursion ends at j+1, and shifting the endpoint of its sole active ancestor from j+1 to j removes no up. If the odd event of an exceptional pair equals one, it must be its close (the opening has displacement at least two), so the total nonleaf debit of that pair is at most one. Otherwise its debit is at most two. An inherited odd singleton with displacement one has zero debit, and any inherited positive even singleton has debit at most one. Sum all debits until the forest is empty. This gives M<=K+B+u.

For an ordinary root opening of size s, take its set of s current up labels in the interval [j,b). Two such sets with equal size are disjoint, even if they occur at different times. After the earlier opening the zeros immediately before its root and at its endpoint remain zero forever. A later root interval is either disjoint from that interval or contained in it, in which case its up-set is a proper subset (the earlier root has gone). A later interval starting to the left cannot reach that root across the permanent preceding zero. Therefore at most floor(t/s) ordinary root events have size s. The B exceptional odd events and v inherited odd ones supply at most B+v further events of any type, yielding the cap in (1).

## 3. Triangular endpoint sources

Let beta_0(i) be the original matched endpoint of initial up i. Put E0={beta_0(i): i originally nonleaf}. Let S be the set of inherited singleton labels. For each inherited i with positive carry let P_i be its nearest unmatched up in the initial prefix, and put

    S* = S union {beta_0(P_i): i in S with positive carry}.

This is a fixed source set of cardinality at most 2r. The additional endpoints in S* are necessary: e.g. c=(2,2,1) and reverse events (3,2),(2,2),(2,1),(1,1),(1,0) in one-based (label,displacement) notation. The initial singleton close transfers an original leaf endpoint to a nonleaf ancestor.

For every even positive exceptional event at label j with displacement D, its endpoint j+D belongs to

    E0 union S* union {k,k+1 : k exceptional and k>j}.     (3)

Proof: maintain the invariant that every current up endpoint either equals its own original endpoint or belongs to E0 union S* union {k,k+1: k has already had an exceptional event}. Root moves preserve surviving endpoints. A nonroot opening at k shifts the ancestor chain; each ancestor was originally nonleaf, so any unmodified source endpoint from it belongs to E0. The source endpoint of k itself is either already in the source set or its original endpoint. If k was originally nonleaf this belongs to E0; if originally leaf, it is still a leaf, and because legal opening has no higher singleton the current endpoint is k+1. A close of an exceptional k introduces k itself and shifts ancestors which were all nonleaves at k's opening (their prefix cannot change while k is singleton). An inherited positive singleton i introduces i; its nearest unmatched ancestor is P_i from the original prefix, since no lower event is legal before inherited i closes. That ancestor may have been an original leaf, but its original endpoint is included in S*. All earlier ancestors were original nonleaves. Thus the invariant is preserved.

At a nonroot opening the active excursion root is nonleaf. At an even positive exceptional close it is also nonleaf: if the excursion contained only its root up, the carry at the singleton would be one, and with no higher singleton the endpoint would be j+1, giving displacement one. Thus the endpoint in question is either an original nonleaf endpoint or one in the source set. Because D>=2, if j+D=k or k+1 then k>j. This proves (3), a genuinely triangular dependency in decreasing exceptional-label order.

There are B+u positive even positions in w. Assign B distinct such positions to the B exceptional labels in decreasing-label order, in at most P=(B+u)!/u! ways. Once i higher exceptional labels are assigned, (3) offers at most M+2r+2i possible endpoints for the next one, and its numerical even value D then forces its label j. Hence at most A possible assignments of exceptional labels to their even positions. Other positive-even positions are filled by inherited even labels in their forced descending order. Zero positions are filled by t-B root labels and a inherited zero labels in at most (t-B+a)!/a! orders. By A17 the even skeleton determines the history, proving the first bound of (1). No orientations or full path enumeration are needed.

## 4. Retained endpoint map reconstructs odd types

For each of those at most A assignments, record the active excursion root r_j at each exceptional opening, at most M choices per label. This root remains active until j closes: the positive carry at j after the opening is frozen, and no lower event is legal while it is singleton. Record the chronological relative order of the B exceptional opens and closes, ignoring ordinary roots; it is a Dyck pattern with labels on its opens, at most Catalan(B)*B!=D_B orders. Inherited singleton events form a fixed descending order and none can be within an exceptional pair. Interleave the at most B outermost exceptional blocks with r inherited events in at most binom(B+r,B) ways. Thus there are at most C catalogues.

Given the catalogue, start an endpoint map with every initial up's endpoint. Do not remove ordinary root labels from the map: their endpoints freeze at their ordinary opening. At an exceptional opening j, select the map entries i with r_j<=i<j<beta(i), sort them by label, remove the exceptional j entry, and shift the selected endpoints using beta(j) as the new nearest-ancestor endpoint. At exceptional close use j itself as the new endpoint and the same selection rule with root r_j. Before each event its displacement is beta(r_j)-j. For inherited positive singleton i use its fixed initial active root (first up after the last zero before i), compute displacement in the same manner, and insert a down step at i. Inherited zero closes do nothing and have displacement zero.

The selected entries are exactly the actual unmatched up ancestors at this event. All actual up labels' endpoints agree with the map inductively. Any retained ordinary root entry i that has already opened had zero carry before i at that time, and this zero persists. It therefore cannot lie strictly between the active root and the current positive event, where the preceding carry is positive; nor can it equal the still-live active root. So the retained, already-deleted entries never contaminate the update. Ordinary root operations preserve all other matches, and their frozen entries are never subsequently updated. This proves the map invariant over the omitted root operations as well.

After replay every ordinary root's endpoint is exactly its endpoint at its actual root opening, every exceptional event's numerical value is known, and every inherited event's value is known. Thus the catalogue determines the odd value of every initially doubled label and every odd inherited singleton. The common word fixes the multiplicities m_s; at most product m_s! odd skeleton label orders are possible per catalogue (one may also divide by inherited same-type factorials). A17's injection gives the second bound of (1).

## 5. All-large-exterior synchronization lemma

Independently of the forest catalogue, if every displacement >=2 is exterior in every history of the common word, and there are e-1 or e such displacements, then N(c,w)<=ceil(p/2)!.

There are exactly e exterior events. When carry remains >=2 their displacement is >=2 (endpoint n+remaining carry and label <=n). Hence at least e-1 are large. If there are e large events and all are exterior, their mask is fixed, and [A14's exterior-mask injection](even-occupancy-agent14.md) applies. For e-1 large events, all large positions are forced exterior and the final exterior event is displacement one at label n. The kth large event has forced label n+e-k+1-d_k (one-based labels). Only the chronological position of the final exterior one can vary.

Let I_0,I_1 be the numbers of internal even and odd events; these counts are fixed by the word since the large exterior parities and one additional odd exterior are fixed, and I_0+I_1=p. In the full even skeleton, all large exterior even labels at their positions are forced, and at most I_0! ways assign the remaining labels. In the odd skeleton all large exterior odd labels are forced, and at most (I_1+1)! ways assign the remaining labels, including the final exterior one. A17 gives N<=min(I_0!,(I_1+1)!)<=ceil(p/2)!, since if I_0>ceil(p/2) then I_1+1<=ceil(p/2). No guessing of the final exterior position is required.

## 6. Explicit fixed-parameter threshold and critical residual

The existing A17 parity skeleton proves the bound when e<=1. For e>0 [A68's external spine](external-spine-agent68.md) gives (t+B+u+v+1-e)!, as there are t+B+u+v positive events. This is <=h! if e>=Ecrit+1. Assume 2<=e<=Ecrit. Then f=T-h<=F; if f<=0 the odd skeleton suffices. So F>=1.

For clarity an explicit (large, not optimized) threshold follows. Set L=F+2B, c0=3B+u+2r, G=P D_B binom(B+r,B). By the debit, A<=P(K+c0)^B and C<=G(K+c0)^(2B). Take T at least the maximum of

    2(L+1+B+v), c0,
    G(L+c0)^(2B) 2^L L!,
    G 2^(2B+L+1) (L+1)!,
    P(F+c0)^B+v+B.

For K>=f+1, first suppose K<=L. Merging all types >=2 gives product m_s!<=K!(T-K)!, so the ratio of the odd bound to h! is <=C T^f/binom(T,K). Since binom(T,K)>=(T/2)^K/K!, this ratio is <=G(L+c0)^(2B) 2^L L!/T<=1. If L+1<=K<=T-L-1, use binom(T,K)>=binom(T,L+1)>=(T/2)^(L+1)/(L+1)! and C<=G(2T)^(2B), giving ratio <=G 2^(2B+L+1)(L+1)!/T<=1. If K>=T-L, m_1<=L and every other group is capped by a'=floor(T/2)+B+v. Concentrate units into a largest group of size a' then merge the others, increasing the factorial product, to get at most a'!(T-a')!. Both arguments are at least L+1 by the threshold, so the same binomial estimate applies. This exhausts K>=f+1.

If K<=f<=F and e<Ecrit, h>=t-B+a+1. The even bound is <=P(F+c0)^B (t-B+a)!; our threshold gives t-B+a+1>=P(F+c0)^B, so again <=h!.

At the critical value e=Ecrit, h=t-B+a and f=F. For K<=F, the external chain forces M>=e-1, while M<=K+B+u<=e. Hence K>=F-1. If K=F-1 the number of large events B+u+K=e-1, forcing all of them exterior, and section 5 proves the bound without any threshold. Only K=F remains. There are exactly e large events, and at most one can be interior, as asserted in (2). In the pure case a=u=v=0 this says the fixed-B asymptotic unresolved family requires e=2B, K=B, and at most one nonleaf off the external chain. The earlier pure B=1 theorem resolves that case separately.

## 7. Evidence, limits, and next obligation

[Lean scalar checks](../sims/ExceptionalCatalogue79.lean): eight named reports, only standard logical axioms, Lean 4.36.0-rc2. These check the triangular inequality, per-pair debit assembly, high-carry and subcritical index comparisons, critical sparse constraints, small-carry parity and large-group cap. Forest surgery, skeleton counting, and factorial threshold assembly above are analytic. [Independent literal diagnostics](../sims/exception_catalogue79.py), run 6 3000: all 1,092 ternary states of lengths 1–6, 51,198 complete histories and 38,807 state/word fibers; 3,000 seeded additional histories through length 80, up to 46 exceptions. Every retained-map odd-type table, exceptional/inherited value, triangular endpoint source, nonleaf debit, cap, and both skeleton counts passed. A first narrower source set failed c=(2,2,1); the corrected S* is part of the proof, not an omitted failure.

This is not a solution to unrestricted maximum fiber, nor a uniform theorem for growing B,r. Its new content is the full arbitrary-state explicit bound and the fixed-parameter critical-carry reduction. The residual needs synchronization across the possible single internal large position, not separate adaptive suffix maxima. No original count change. Independent mathematical review and scoped external priority pending.

## A17 follow-up (2026-12-10)

The critical residual (2) is resolved at author-proof level by [A17's adjusted interval and two-mask theorem](adjusted-interval-two-mask-agent17.md), which proves the desired bound for **every** fixed state and word with L=e large events, without the nonleaf hypothesis. Thus the explicit fixed-(B,a,u,v) threshold of this manuscript is sufficient with no critical exception. The earlier conditional reduction and catalogue inequalities remain unchanged. Growing B,r (and L>e) remain open; the new proof requires independent mathematical review. No original count change.

**Sharper quantitative follow-up:** [A17's last-internal layout theorem](last-internal-layout-agent17.md) now gives the explicit uniform sufficient condition t+v>=512(B+r+1)^2, with no need for B,r to be fixed. This is a quadratic replacement of Section 6's exponential threshold. The proof uses the existing odd catalogue inequalities together with a new large-layout bound and the resolved L=e case. Independent review pending.

**A112 follow-up (2026-12-12).** [Unit-witness theorem](unit-witness-agent112.md) strengthens the pointwise odd type cap to min(floor(t/s)+B+v,m_1+B+v) and the aggregate excess budget sum_(s>=2) max(0,m_s-m_1)<=B+v for all states. With the existing catalogue and shifted layout, the sharp factorial bound now holds at every order for B<=1,r<=1 (no new original count; independent review pending).

**Further A112 follow-up (2026-12-12).** [Endpoint-owner theorem](two-singleton-agent112.md) improves the catalogue multiplier for B=1 to 2(u+1)(r+1)M and gives an all-B,r prefix-majorization cap that charges B+v specials only once. Together with the new m=2 layout bound, this resolves all B<=1,r<=2 states (using A14 p<=23). Independent review pending.

**Spatial-rank follow-up (A112, 2026-12-12).** [Exact insertion ranks and binary exceptional catalogue](spatial-rank-agent112.md) replace the entire retained-map M^B, nesting and inherited-stage factor by 2^B, use distinct even-value lists and endpoint cap min(t−i,M+2r+2i), and replace 2^B by a binomial quota tail when large odd multiplicity forces exceptional contributions. All pure states with B≤2 now satisfy the sharp factorial bound. Independent review pending.

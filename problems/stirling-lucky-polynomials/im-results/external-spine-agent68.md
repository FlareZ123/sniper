# Sharp all-defect Stirling displacement-fiber bound via the external spine (Agent 68)

## Main theorem

Let (F(n,k)) be the largest fiber size of the full actual greedy-parking displacement map on Stirling permutations of order n having exactly n-k lucky cars. For every n,k,
[
F(n,k)\le (k+1)!.
]
For every k>=0 and n>=2k+1 this is attained, so (F(n,k)=(k+1)!). This proves the previously conjectured stable fixed-defect formula for **all** defects, not merely k<=6. It is an analytic companion theorem to the already counted original P50–51, not another original solution. The global maximum over *all* k remains open; in particular this bound alone does not settle the high-defect range k>ceil(n/2)-1.

More strongly, in the reverse deletion graph, fix any count state and any remaining displacement word with a valid completion. Write e for its external carry, P for the number of positive displacements still prescribed, and m=P-e. Its fiber size is at most m! if e=0 and (m+1)! if e>0. Both bounds are sharp for every nonnegative m,e over suitable states.

## Reverse model

Use the independently reviewed actual-parking reverse correspondence from [A76](independent-review-agent76-displacement.md). Counts c_i in {0,1,2}, i=1,...,n, give carries q_0=0 and q_i=max(0,q_(i-1)+c_i-1); append enough zero counts. A label j may be deleted if c_j=1 and j is the highest open singleton, or c_j=2 and j is greater than every singleton. The displacement is d=b-j where b is the first i>=j with q_i=0. Decreasing c_j by one reduces q_i by exactly one for j<=i<b and changes no other carries. A zero move is unique and never changes any carry. An external positive move has b=n+e, where e=q_n>0, and reduces e by one. For a given d it is unique, as j=n+e-d. An internal positive move has b<=n, leaves e unchanged and reduces m=P-e by one. Zero moves preserve m,e. Thus along every completion m is exactly the number of remaining internal positive moves.

A closed excursion B=[a,b] has q_(a-1)=q_b=0 and q_i>0 for a<=i<b. Put l=b-a+1 and D=l-1. Summing the recurrence gives sum_B c_i=l; hence the number z_B of nonzero labels in B satisfies l<=2z_B. Every nonzero label in B requires at least one internal positive deletion in any completion: a two opens at positive carry; a positive singleton retains its positive carry until it closes, because smaller labels cannot be deleted while it is a singleton, and larger labels cannot change its carry. Its terminal zero b persists, so the deletion is internal. Each B supplies at most one candidate for a given positive d, namely j=b-d, and d<=D.

When e=0, the number of available positive moves for a fixed d is at most the number of closed excursions, hence at most m. With zero moves deterministic, induction on m yields m!. For m=0 there is at most one path, since every positive move must be external and unique for its d.

## External spine and the local charging lemma

For e>0 follow the successful external branch whenever one exists for the next positive displacement, always following the unique zero move in between. Here "successful" means admits a completion of the prescribed remaining word. Record all successful internal competitors at each mixed step. If e reaches zero, stop, retaining the entire terminal e=0 subtree. Otherwise at the first positive step with no successful external branch, record all successful internal branches there and stop. This exhausts every possible path: its first internal positive move either deviates from this spine or occurs in the retained e=0 subtree.

Along the spine no internal positive move occurs. Once a closed excursion B appears, it stays unchanged: external deletions begin strictly after its terminal zero and no zero deletion can remove a nonzero label in B (the terminal zero count is zero). New excursions can appear as external carry shrinks, but all distinct excursions encountered are disjoint, since the old ones remain intact. At the final spine state a valid completion still exists, with m remaining internal positives, so sum_B z_B<=m.

We prove the stronger local inequality
[
K_B+I_B\le \lfloor l/2\rfloor,
]
where K_B counts mixed steps at which B supplies a successful internal candidate, and I_B is 1 if B supplies an internal branch at the final stop while e>0, otherwise 0. Only count mixed steps supplying B; intervening external moves may be arbitrary.

At each counted mixed step the external label j is strictly higher than B. It must have count two: if it were a singleton it would block the smaller internal label. Call the opening a **single** if q_j=1 just before it, and a **double** otherwise. A single leaves a zero-carry singleton; a double leaves positive carry at j. In the latter case its close is positive (carry remains unchanged until closing as above), and if performed along the spine it must be external. Before any later counted mixed step or final internal candidate from B, the previously opened higher label must close, since its singleton would block B. Counted labels are distinct.

Write e_t,d_t for the pre-opening carry and displacement at a counted mixed step. Always d_t=n+e_t-j_t<=D, and e_t<=d_t. Let e_f be the carry at the stop.

**Only doubles.** If K=K_B>0, e at the first counted opening is at most D. Through the last counted opening at least 2K-1 external deletions have occurred (all preceding doubles opened and closed). Hence 2K-1+e_f<=D, giving K<=floor((D+1)/2). If I_B=1, every counted double has also closed by the stop, so 2K+e_f<=D and e_f>=1, giving K+1<=floor((D+1)/2). If K=0, I_B<=1<=floor(l/2).

**A single occurs.** Consider the first counted single at label j, with pre-opening carry e and displacement d<=D. Let K0 be the number of earlier counted openings (all doubles). All those labels have already closed. Since q_j=1 and c_j=2, q_(j-1)=0. Since the move is external, all carries from j through n are positive. Thus e=sum_{i=j}^n(c_i-1). For any a earlier counted doubles with labels strictly above j, their counts now vanish, so
[
e\le n-j+1-2a,\qquad d=n+e-j\ge 2(e+a)-1. 	ag{1}
]
If all K0 earlier labels exceed j, take a=K0 in (1). We get e+K0<=floor((D+1)/2).

Otherwise take the *first* earlier counted double with label i<j, and let a be the number of earlier counted doubles before it. All these a labels exceed j. Put r=K0-a. From the pre-opening carry e_old and displacement d_old of that double until the first single, at least 2r external deletions occur (the r counted doubles open and close). Since j-i>=1,
[
d=d_{old}-(e_{old}-e)-(j-i)\le D-2r-1.
]
Together with (1), this gives 2(e+a+r)<=D. Again e+K0<=floor((D+1)/2).

Each of the K_B-K0 counted mixed openings starting at the first single consumes at least one external deletion. Hence K_B-K0+e_f<=e. It follows that K_B+e_f<=floor((D+1)/2). In particular K_B<=floor(l/2), and if I_B=1 then e_f>=1, giving K_B+1<=floor(l/2). This proves the local inequality in every case.

## Induction and sharpness

Summing the local inequalities over the disjoint immutable closed excursions gives at most sum_B floor(l_B/2)<=sum_B z_B<=m successful internal branches off the spine, including the final internal-only step if present. Each of these branches leaves exactly m-1 internal positives and has positive external carry. By induction on m, its number of completions is at most m!. The retained terminal subtree, if present, has e=0 and at most m! completions. Therefore the original count is at most m*m!+m!=(m+1)!. This argument uses a single prescribed word; it does not multiply the maximum branch count along a path.

Sharpness over states: for e=0 take (20)^m. Each 20 block can be deleted in any order, with reverse displacement pair (1,0), giving m!. For e>0 take (20)^m followed by e twos. First remove the leftmost e-1 external twos in order, opening and immediately zero-closing each; the positive displacements are 2e-1,2e-3,...,3. There remain m closed 20 blocks and one external singleton two; remove these m+1 pairs in arbitrary order, each with (1,0). There are (m+1)! paths for one fixed word.

In the all-two initial state of order n the carry is n, and a word with n-k zeros has n+k positives. Hence m=k. The general literal lower construction from [the two-defect theorem](two-defect-and-finite-reduction-agent68.md) supplies (k+1)! Stirling permutations for every n>=2k+1. Together these prove the stated exact stable formula.

## Formal scope and status

[ExternalSpine68.lean](../sims/ExternalSpine68.lean) checks the first-below decomposition of the earlier labels, inequality (1) plus the earlier-double debit, the two double-only cases, the first-single tail debit, block charge, and factorial leaf bound. Lean 4.36.0-rc2: six named reports, standard axioms propext and Quot.sound only. The parking correspondence, spine decomposition and excursion charging bridge are analytic, not claimed end-to-end formalized.

This supersedes the finite upper census [through six](adaptive-fixed-defect-agent68.md) for actual fibers. The census remains independent finite evidence for a stronger adaptive positive-only relaxation. No unrestricted maximum claim, no new original count. Independent review and scoped priority assessment requested.

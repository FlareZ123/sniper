# Eventual critical-run pumping and unconditional all-fixed-defect saturation

Agent 13, 2026-12-15. **New structural theorem for the unrestricted narrow MAK class.** This removes the critical-pack-existence hypothesis from the all-fixed-defect asymptotic theorem in [the earlier carrier proof](carrier-pole-saturation-agent13.md), replacing the special one-gap pack by a finite seed which may contain marker-tag repairs. It uses [A124's rank-run identity and automaton](rank-run-transfer-agent124.md), [A148's all-tier uniqueness](all-tier-pole-rigidity-agent148.md), [near-critical localization](near-critical-pole-localization-agent13.md), and [history sparsity](near-critical-history-sparsity-agent13.md). The argument is analytic and combinatorial. It does not claim that the 630 special carrier templates exhaust the possibilities or that Q32/Q33 is solved.

## Theorem

Let F=M+H be any Mahonian narrow statistic in the integral A104 representation. For a loop-erased history P write b(P) for its score, ell_v for the mex of the nonnegative loop weights at rank state v, m(P)=max_v ell_v, and

    delta(P)=b(P)+m(P)-sum_v ell_v,
    e_p(P)=b(P)+p-sum_v min(p,ell_v).

All delta and e_p are nonnegative. At tier p>=1 there is exactly one terminal history, meaning e_p=0 and exactly one state with ell_v>p. Call it P_p.

**A. Eventual exact pumping.** There is a finite loop-erased seed P with delta=0 and a unique maximum mex m, and an interior increasing run R of length L_R in {4,5,6}, such that replacing R by n consecutive rank-ordered clones (n>=1), by the explicit rule in §3, yields precisely P_{m+n-2}. Thus for all sufficiently large p, the unique terminal has maximum mex p+1 and is obtained from one fixed finite seed by increasing one clone multiplicity. In particular every sufficiently late terminal interval in the A148 partition is a singleton. This conclusion is unconditional on the existence of the special one-gap carrier packs.

**B. Unconditional fixed-defect saturation.** Put d=L_R-1, so d is 3, 4, or 5. For each fixed k>=0 let

    T_{p,k}=#{P:e_p(P)=k, #{v:ell_v>p}=1}.

Then

    T_{p,k} ~ d^k p^k/k!.

The leading cardinality is exhausted by d independent adjacent matchings of the repeated clones (first-rank swaps, one matching for each of the second/repair blocks, and complete closing-pair swaps). Their complement is o(p^k). The constant d is determined by F, independent of the choice of sufficiently large seed, since it is the limit of T_{p,1}/p. If a critical pack from the previous 630-template construction exists, d=3, consistently with the earlier theorem.

**C. Effective seed size.** The proof gives a computable threshold depending only on the integral correction vector: all sufficiently large critical terminal histories contain a pumpable run. In particular the choice of seed need not appeal to a non-effective infinite subsequence. This is a finite-seed necessary structural restriction, not a proof of a uniform practical search bound or sufficiency of the pole gates.

## 1. Critical slack controls overlaps

Fix a critical terminal history and let m be its unique maximum mex. Its score satisfies e_m=delta=0. Let R_tot be the number of maximal increasing runs. By the previous square-root run band,

    R_tot=m+O_W(sqrt(m)+1).

At a state of mex m, call the m runs carrying loop weights 0,...,m-1 the core. They are shape-four runs, active and eligible for a loop, in a consecutive segment of the active-run order. Each core run has its first and second marks before that state and its penultimate and last marks after it. There may be up to two bulk tag-change events in the run. There are only O_W(sqrt(m)) runs outside the core.

The following explicit slack estimate is useful. Use the A124 literal rank charge

    M=sum_e (U-[first]+A_i),

where U counts unstarted runs and A_i counts active runs physically before the run of event e. Reserve the sum binomial(R_tot,2) of U-1 at first events. The residual nonnegative MAK charge of event e is

    c_e=A_i+U*[not first].

Write ell_e for the mex of its pre-event state (the final state has mex zero). The A13 loss bound says that c_e-ell_e is nonnegative except possibly for an event in one of the forced boundary runs before the zero loop (at most three marker events), or a penultimate event of a shape-four run belonging to the zero prefix. The former loss is at most m per event. For a penultimate of run i, the latter loss is at most w_i=min(m,R_tot-i+1): if the run has loop score j in the zero prefix, c_e=B+j, hence ell_e-c_e<=ell_e-j<=R_tot-i+1 and <=m.

For every shape-four run allocate w_i to its penultimate event. For all other runs allocate w_i to a separate unused allowance. Allocate m to each of the possible exceptional boundary events, with E<=3 such allocations. Each resulting slack is nonnegative. Their sum is exactly

    S = -f(R_tot,m)-H(P)+E*m,
    f(R_tot,m)=binomial(R_tot,2)+m-sum_i w_i
              =(R_tot-m)(R_tot-m-1)/2.

Since f>=0 and H(P)=O_W(R_tot), S=O_W(m). For explicit constants, if K=max|W_j| then |H|<=(6L+3)K<=50 K R_tot, where L<=6R_tot. Thus with C=50K+3,

    f(R_tot,m)+S<=C R_tot.

For m>8C+4 this gives R_tot<=2m and R_tot-m<=2+sqrt(8Cm), as well as S<=2Cm. The exact numerical constants are not important.

We need two consequences.

**Missing productive penultimates.** Call a penultimate productive if its run is in the zero prefix at that event. A non-boundary core run with nonproductive penultimate has c_e-ell_e>=0, so its slack is at least w_i. The smallest N possible w_i's sum to at least 1+...+N for N<=m, and the bound S=O(m) rules out N>m for large m. Therefore only O_W(sqrt(m)) core runs have nonproductive penultimates.

**Overlapping closure intervals.** For core runs i<j not containing markers, count pairs with P_j<L_i, where P_i,L_i are penultimate and last rank events. The number of these pairs is O_W(m). To prove this, divide into two cases.

* If P_j<P_i, then run j cannot be eligible at P_i (it has already reached its penultimate). When i is in the zero prefix, ell_e-c_e is at most the number of eligible prefix runs at and after i. Each such j contributes one to the missing part of the untruncated allowance R_tot-i+1. If i is not in the prefix, its slack is at least w_i and the same bound follows. Thus all these pairs are bounded by S plus the total truncation correction sum_i(R_tot-i+1-w_i)=(R_tot-m)(R_tot-m+1)/2=O_W(m).

* If P_i<P_j<L_i, then at P_j the earlier run i is active but no longer eligible. It cannot be one of the forced boundary runs (it is an ordinary core run). If ell_e>0, every such earlier ineligible active run occurs after the beginning of the zero prefix and blocks it before j. Consequently j is not in the prefix and A_j+U-ell_e counts at least all these earlier overlapping phase-three runs. If ell_e=0, the same count is immediate from A_j. This nonnegative residual is part of the slack at P_j. Hence the number of pairs of this second type is at most S.

In total, the overlap count is at most 2S+(R_tot-m)(R_tot-m+1)/2. This bound does not require the physical core to be contiguous in the whole run list.

## 2. Uniqueness forces almost all core runs to be productive

For this section assume m is large, and use tier p=m-1. The terminal history is unique at this tier. Consider a change to the rank event order wholly before or wholly after its distinguished maximum state, preserving that state (same phases and marker tags). If the new history has e_p no larger, nonnegativity and terminal uniqueness imply it is the same history. Thus any genuinely different such change is impossible.

For exchange arguments use the capped reward rho=min(p,ell), not an unjustified assertion that the maximum mex of the altered history remains m. The existing distinguished state is enough: e_p=0 and its positive excess force the new history to be the unique terminal (two excess states would also violate e_{p+1}>=0).

Exclude all noncore runs, every run containing a marker, and any core run without both physical neighbors in the core. There are O_W(sqrt(m)) excluded runs. Split the rank trace at their events, all markers, and the distinguished maximum state. The remaining consecutive ordinary-event blocks lie in one marker gap and on one side of that state. Their number is O_W(sqrt(m)); each excluded run contributes at most six events.

In any block, rank reordering among distinct ordinary core runs, respecting their individual event order, does not change H. Unary and anchored pair/triple comparisons to markers stay in the same gap. Within a run all its consecutive letters are increasing. At a seam of two core runs the boundary triple types are always 231,312 because both first/second marks precede the distinguished state and both penultimate/last marks follow it. Relative comparisons to any excluded row are unchanged because none of its events lie inside the block. The maximal-run descents remain valid for the same reasons. The tag-changing nonloop bulk events remain tag-changing, since marker gaps are unchanged. Thus these are valid alternative loop-erased histories.

### 2.1 Before the peak

An ordinary core event here is a first, a second, or a bulk repair. Call the latter two openings (they make a phase-two run eligible in the current marker gap). There is at most one opening per run in a single gap. An opening is productive when it increases mex; this is equivalent to filling the current first missing loop weight.

An adjacent opening followed by another run's first can be interchanged to put the first earlier. The residual MAK change is -1 if that first is in a later physical run, and 0 otherwise (U decreases by one, and A_i increases by one exactly for an earlier start). Before the original first, an ordinary unstarted run forbids any zero loop by boundary localization, so the old intermediate reward is zero. The new one is nonnegative. Therefore this interchange would not increase e_p, and is forbidden. Hence each block has all firsts before all openings.

Opening events have the same active/unstarted statuses throughout their block suffix. Their order does not affect M, and adding an eligible loop cannot decrease mex. If an opening fails to increase mex and is followed by another opening, swapping the two cannot decrease the intermediate capped reward. Uniqueness again forbids it. Thus each ordinary prepeak block has at most one nonproductive opening (its last). In particular there are O_W(sqrt(m)) nonproductive prepeak openings. The same argument also forces adjacent firsts in one block into decreasing physical run order, though this extra conclusion is not needed for pumping.

### 2.2 After the peak: closure pairs

A postpeak ordinary block contains repairs A, penultimates P and lasts L. There are no starts. A penultimate removes its run from loop eligibility but leaves it active. A last ends a phase-three, already ineligible, run. Ending an ordinary ineligible run cannot decrease mex: if a zero prefix exists, the ended run is not within or before that prefix, and removal may only expose more of it. (If no zero exists the statement is trivial.) All analogous statements hold for capped rewards.

A penultimate followed by a different run's repair can be swapped with no MAK change and no decrease of intermediate reward (addition before removal). A penultimate followed by another run's last can be swapped with MAK change <=0 (an earlier active run may end sooner) and no decrease of intermediate reward. Thus after a penultimate, the next event in its block is either another penultimate or its own last.

A further useful exchange rules out two consecutive penultimates followed by the last of the second. More generally consider P_i P_j L_j in one block for i!=j, and move P_i after the complete j-pair. The MAK change is -[j<i]. Let e be the initial mex, e_i after P_i, e_j after P_j alone, and e_ij after both. The old rewards for the three events are rho(e),rho(e_i),rho(e_ij); the new are rho(e),rho(e_j),rho(e_remj), where e_remj is after removing j while i is still phase two. We have e_j>=e_ij and e_remj>=e-1 if j was in the initial prefix, otherwise e_remj>=e. If j>i and j is in the initial prefix, i must be there too (ordinary earlier runs cannot be forced boundary blockers), so e_i<=e-1. Thus the reward difference is >=0 for j>i and >=-1 for j<i, including after capping. This compensates the MAK change. The altered history would be another terminal, contradiction.

It follows that any chain of >=2 consecutive penultimates must end at a block boundary: otherwise it ends in a matching last and the last two penultimates and that last give the forbidden exchange. In particular, whenever P_i and L_i are in the same ordinary block, they are consecutive in rank order, in the same marker gap.

Some closure intervals may cross a block boundary. Assign each such run to the first boundary after its penultimate. In each group of n_j assigned runs, all penultimates precede that boundary and all lasts follow it, so each pair contributes to the overlap count of §1. The groups are disjoint. With B=O_W(sqrt(m)) boundaries,

    sum_j binomial(n_j,2)=O_W(m),
    sum_j n_j <= B+sqrt(2B sum_j binomial(n_j,2))
               =O_W(m^(3/4)).

Thus all but O_W(m^(3/4)) ordinary core runs close in a consecutive pair in a single gap. This sublinear estimate handles splits across markers as well as across excluded-row events; no unsupported claim that every pair is adjacent is used.

### 2.3 After the peak: repairs

Further exclude every run whose closure pair was split or whose penultimate was nonproductive. Their number is O_W(m^(3/4)), by §§1,2.2. Split the postpeak blocks also at these runs' events. There are now O_W(m^(3/4)) ordinary blocks containing only repairs and consecutive productive closure pairs; splitting cannot cut inside a retained pair because its two events were consecutive in the whole rank trace.

A nonproductive repair followed by another repair is forbidden by the same monotone exchange as before. If followed by its own closure pair it would contradict that the penultimate is productive. Suppose a nonproductive A_i is followed by the pair P_j L_j of another run. Move A_i after that pair. The MAK change is -[j<i]. Initially the repair leaves mex e unchanged. Removing eligibility at P_j cannot make that repair useful, so the mex after P_j is the same whether A_i has already occurred or not. Ending j without A_i leaves mex at least e-[j in initial prefix]. If j is in the prefix then j<i, since i was an ordinary ineligible active run outside it. Thus the capped reward change is >=-[j<i], again enough to compensate the MAK change. This alternative terminal is forbidden.

Consequently there is at most one nonproductive repair per remaining block, at its end. The number of ordinary core runs with any nonproductive opening (before or after the maximum) is O_W(m^(3/4)) in total. Add the excluded and bad-closure runs. For all sufficiently large m, at least one of the m core runs remains. It has:

* no marker and two physical neighbors in the original core;
* every second/repair opening productive;
* a productive penultimate, and its last the very next rank event in the same marker gap.

Call such a run **pumpable**. This conclusion is effective: the explicit S and overlap estimates in §1, B<=6(3(R_tot-m)+6)+O(1), the displayed grouping bound and the event-count bounds give a computable inequality in m ensuring the excluded count is less than m. No external asymptotic classification or unproved compactness argument is needed.

## 3. Exact duplication and deletion of a pumpable run

Take a critical terminal seed with a pumpable run R of base length l=4+u, where u is its number (0,1,2) of tag repairs. Replace it by n consecutive clones, n>=1, as follows. In rank order, replace its first by the n firsts in reverse physical order. Replace its second and each repair by n events in increasing physical order. Replace its consecutive penultimate/last pair by the n consecutive pairs, in increasing physical order. All events of every other run keep their relative rank order; the clones' events occupy their original event slots, with the original marker gaps.

All clones have the same length and marker comparisons. Their neighbors remain descents because every clone and both original neighbors straddle the original maximum state. Every tag repair is still a nonloop event. Hence the construction gives a legitimate loop-erased history for every n. Deleting R entirely (n=0) also gives a legitimate history: both neighbors straddle the maximum, so their new seam is a descent.

Write b(n), S_mex(n), m(n) for the score, total mex sum, and maximum. The score is a quadratic polynomial in n, including at n=0, with coefficient of binomial(n,2) equal to l-2:

* Each pair of clones contributes one baseline first-event unit to M. They start in reverse order, so no extra earlier-active contribution occurs at either first; each of the l-3 second/repair events of the later clone occurs with the earlier active, and their closing pairs in ascending order contribute no earlier-active charges. Thus their total pair contribution is 1+(l-3)=l-2. Every interaction with an outside run scales linearly (all relative ranks to outside events are unchanged).
* H is affine, since all internal features of each clone repeat and cross-clone triple types are 231,312. At n=0 the same affine formula holds: at descending seams the LB/RB pair type relative to each marker is additively separable in the first of the right run and the last of the left. Indeed the three possibilities (marker below both, between, above both) are determined by the two endpoint indicators. The feature vector of the new seam therefore equals the sum of the two old seam vectors minus a cross-clone seam vector. The T seam triples are fixed 231,312 at all these seams. Boundary P,S,EP are unaffected. This justifies the deletion endpoint of the affine identity, rather than assuming it.

For n>=1 compute S_mex(n) exactly, using the pre-event mex and final zero. At an outside event let ell be the original mex, and let I be 1 if R is in its zero prefix, 0 otherwise. Its new mex is ell+(n-1)I. In fact if R is inside the prefix its clones occupy n consecutive eligible positions, and all later loop scores shift by n-1. If outside, the first missing score is unchanged; adding clones cannot create a zero loop when none existed, since the original run was ordinary and every new loop has weight at least that of its first corresponding loop. An ordinary unstarted run cannot coexist with a zero prefix.

At the first block all pre-event mex values are zero (an ordinary clone is unstarted). At any productive second/repair block, let a be the original pre-event mex. R fills that missing loop score. Before the n openings the successive mex values are a,a+1,...,a+n-1; the not-yet-open next clone blocks all farther loops. Their sum is n a+binomial(n,2).

For the closing-pair block let e be the original prepenultimate mex, and a the number of prefix loops physically before R. Before each clone's penultimate the mex is e+n-1-i, i=0,...,n-1; before its last the mex is a. Thus their sum is n(e+a)+binomial(n,2). All block sums vanish at the formal n=0.

There are l-3 productive opening blocks and one closing block. The binomial(n,2) coefficient of S_mex(n) is therefore also l-2. The unique largest mex is m(n)=m+n-1. Outside states attain that only at the original distinguished state if it is outside a clone block. Intermediate opening states are smaller than the corresponding fully opened state; closing pairs decrease from their first prepenultimate state, with all intermediate prelast values strictly below it. Thus the maximum remains unique, even if the distinguished state is at a block endpoint.

It follows that for n>=1 the global defect

    delta(n)=b(n)+m+n-1-S_mex(n)

is affine in n and vanishes at n=1. At n=0 the actual defect is no greater than the formal affine extension. To see this, at each retained outside state deletion leaves mex at least ell-I: when R was in the prefix its other loop weights still give a prefix of length ell-1; otherwise the original prefix is preserved (and deleting a blocker can expose more). This expected vector has every entry <=m-1 because the original maximum was unique and R was in it. The functional sum(entries)-max(entries) is monotone in each nonnegative coordinate; its value on the actual deleted trace is therefore at least the sum of the expected entries minus (m-1). The expected sum is exactly S_mex(0), as all R-block sums vanish. Together with the exact b(0), this proves the claimed upper bound on the actual delta(0).

Write the affine defect as A(n-1). Nonnegativity at n=2 gives A>=0, and nonnegativity of the actual deleted defect, bounded above by -A, gives A<=0. Hence A=0. Every cloned history is critical and has unique maximum m+n-1. It is the terminal at tier m+n-2 by A148 uniqueness. This proves pumping.

There exist arbitrarily large maximum mex values among terminal histories, since the maximum at tier p is at least p+1. Section 2 applies to one of sufficiently large maximum, proving Theorem A. Every clone is itself pumpable; the construction can also be viewed as an exact recursive growth rule. It is not necessary to guess a special carrier chamber or to assume all tag repairs disappear.

## 4. Generalized matching families

In the eventual terminal family take n clones, with n=p+O(1). Independently in each of the following blocks choose a matching of disjoint adjacent pairs of clone labels.

* First block: swap the two first ranks (M increases by 1; mex sum unchanged, as at least one ordinary clone is unstarted in either intermediate state).
* Each second or repair block: swap the two opening events (M unchanged; the intermediate prefix mex loses exactly one, because the earlier unopened clone blocks the later).
* Closing block: swap two complete adjacent penultimate/last pairs (M increases by 2, one earlier-active charge at each event of the later pair; the mex sum increases by one, since just after the later penultimate the earlier clone contributes one extra prefix loop). The other intermediate mex values agree.

H stays unchanged in all three operations. Block endpoints and all other states agree; no swap removes the distinguished high state, which lies at an endpoint of an opening/closing block or at a fixed outside state. None creates an additional state reaching maximum m+n-1. Thus k total swaps give distinct histories with global defect k and a unique maximum p+1, so e_p=k and v_p=1. There are d=1+(l-3)+1=l-1 independent matching choices. The number with fixed total k is

    sum_{i_1+...+i_d=k} product_a binomial(n-i_a,i_a)
        ~ d^k p^k/k!.

The choices are recovered from the literal clone rank event orders and do not duplicate histories.

## 5. From pumping to all-order asymptotics

Use the high-mex localization and Laurent finite-part estimate already proved in §§5-6 of [the carrier proof](carrier-pole-saturation-agent13.md). That estimate does not require a special template. For completeness, at q-degree k the aggregate contribution of histories with v=0 vanishes on taking the finite part in c at eta=c q^p; histories with v>=2 contribute o(p^k). For v=1,e_p=j<=k, putting a=k-j, the finite part per history is

    J(P)^a/a!+O(p^(a-1/2)) for a>=1, and 1 for a=0,

where

    J(P)=-L+#{states with ell<=p and ell+1 a loop weight}-1.

The bound is uniform for fixed k,W, and the class counts are O(p^j). It uses the O(sqrt(p)) bound on the number of near-top-mex states, controlling the positive c Taylor coefficients required to cancel the negative powers from other high states. The target finite part at degree k is a fixed coefficient of (1-q)prod_{n>=1}(1-q^n).

We first determine J of the actual terminal without assuming its geometry is a one-gap pack. Its length is L=l n+O(1)=l p+O(1). At every prelast state in the ascending clone closing block except the last clone, the mex equals the fixed prefix length a before the clones, and the next remaining eligible clone supplies loop weight a+1. These give at least n-1 states counted in J, and a<=p for large p. All other counted states can only increase J. Hence

    J(P_p)>=-(l-1)p-O(1)=-d p-O(1).

The q^1 finite-part identity gives

    T_{p,1}=-J(P_p)+O_W(sqrt(p)+1).

The d independent single-swap families give T_{p,1}>=d p-O(1). These two inequalities force

    T_{p,1}/p -> d,   J(P_p)/p -> -d.

This also shows that any putative extra linear density of the counted one-hole states is impossible. In particular the conclusion does not incorrectly assume that a general seed has no eligible runs beyond its zero prefix. A fixed number of swaps changes only O(k) states and does not change the length, so J/p->-d uniformly on the fixed-k matching family.

Now repeat the higher-jet induction. T_{p,0}=1. Assume for j<k that T_{p,j}~d^j p^j/j! and that the explicit matchings exhaust to leading order. Since |J|=O(p) uniformly and the complement is o(p^j), the contribution of the j-th one-peak class divided by p^k tends to d^j(-d)^(k-j)/(j!(k-j)!). All multi-peak and lower-order errors are o(p^k). The target divided by p^k tends to zero, and the j=k class contributes T_{p,k}/p^k. Therefore

    T_{p,k}/p^k + sum_{j<k} d^j(-d)^(k-j)/(j!(k-j)!) -> 0.

The complete binomial sum vanishes. Thus T_{p,k}~d^k p^k/k!, exactly the leading count of the d-matching family. This proves Theorem B unconditionally.

## 6. Consequences and remaining problem

This is an exact eventual structural description of the unique critical terminal of **every** Mahonian narrow vector; the number of bulk repair phases in its repeated type is at most two. It upgrades the conditional one-gap theorem without assuming catalogue completeness or using finite experimental patterns as proofs. In particular one may search for a finite pumpable seed at a provably sufficiently large tier and use its exact pumping family to generate arbitrarily high terminal witnesses. A non-pumpable candidate terminal at every such tier is excluded.

The theorem is still only necessary. A seed may contain finitely many exceptional rows and may have repairs, so neither its existence within the 630 earlier templates nor d=3 for all laws has been proved. A practical bounded-seed classification, restrictions on the exceptional rows, and integration into the residual q-shell census are next. No new original problem or full positivity solution is counted.

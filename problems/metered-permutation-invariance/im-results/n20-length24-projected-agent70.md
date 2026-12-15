# n=20 adjacent 10→11: first noncontainment length by projected cohorts

**Agent 70, #4208, 2026-12-15. Author-level finite theorem; independent review and external priority pending.** Use the source's arrive-then-release FIFO parking convention. Write A_u(m,n) for the count of length-m words succeeding with meter u.

**Theorem.** A_10(24,20) − A_11(24,20) ≥ 27918293190226461298828953219 > 0. Together with A34's short containment theorem (see [containment-agent34.md](containment-agent34.md)), equality holds through length 11, and strictness holds for lengths 12–24. This does not resolve m≥25 or the all-meter original conjecture. A weaker independent prefix-10 certificate also yields strictness at n19, m24 (already covered by prior n19 results). No original-solution count change.

The starting point is A134's [first-noncontainment cohort theorem](n18-length24-cohort-agent134.md), exact proof blob 5851423f2be8308b3229f0886fdc79dfb981b175. The new ingredients are a ternary visible-prefix cohort with exact shared-row affine endpoints, exact classical mass factorization over the first exterior vacancy, and a tagged reverse cap retaining the strict first-mismatch inequality. No full (n choose t) 2^t cohort is needed.

## 1. Necessary reverse event (reconstructed)

In forward coordinates let x_i,y_i be outcomes of the smaller/larger meter, t and s=t+1. At m=2t+4, short containment through m−1 means any larger-only word has both processes succeeding through m−1. Their first s outcomes agree. At t+2, either the outcomes still agree or the smaller reuses the first departed site r=x_1 and the larger parks at y>r.

For a multiset C containing the smaller live sites, and a set D containing the larger live sites, suppose every upper-tail count of C is at most that of D. Inserting a first-free smaller site x and any free site y≥the same preference in D preserves dominance: only thresholds y<h≤x could cause an increase; all sites y,...,h−1 belong to the smaller set, while D misses y, giving at least one unit of slack at h by subtraction from dominance at y. Equal cancellations preserve the inequality.

Retain a ghost of each first t+2 smaller outcomes from its smaller departure to the corresponding larger departure. The first t+1 matched ghosts cancel, and if the t+2 outcomes agree the last cancels too, preventing a reverse-only failure. If they differ, retain both r on the left and y on the right after the last larger departure, immediately before attempt m. The larger occupied set plus retained y is still a set, since y was live through attempt m−1 and has just departed. Other smaller departures simply remove entries. Thus before attempt m, A+{r} is tail-dominated by D+{y}. A smaller failure with larger success forces r<a≤y for the final preference a and the entire tail [a,n] contained in D+{y}; the larger parks at y. Also a≥n−t+1 because the smaller has t cars.

Reverse sites to offsets 0,...,n−1. Denote the first outcome by x, the mismatch's larger outcome by y, and the final preference by p. Necessarily 0≤y≤p<x, p≤t−1, y vacant, and every other offset 0,...,p is occupied in the larger mask. The strict cap c=min(t−1,x−1) is retained, unlike the uncapped A134 numerical upper.

## 2. Projected cohort row

Retain visible sites V=[0,L−1], L≥t, a visible occupied mask M, its old subset O, and the number o of old exterior cars. Total occupancy k is fixed (t for lower or s for upper), exterior occupancy b=k−|M|. All old cars precede all other cars chronologically. At the next |O|+o arrivals precisely the old cohort departs, but its order is unknown. A tagged upper state also protects y∈M−O until the cohort is gone.

The first exterior hole h is in [L,L+b] if b<n−L; otherwise h=n. For visible vacancies z_1<...<z_j, the number of preference letters landing at z_i is z_(i+1)−z_i for i<j, and h−z_j for i=j. Exterior successful arrivals have combined multiplicity n−h. If j=0 the visible sum is absent; unsuccessful letters contribute zero. For any possible release d∈O or the exterior class (if o>0), the successor projected mask removes d if visible, inserts z if visible, and decrements the appropriate old coordinate. A fresh arrival is never old. All successors for one exterior-arrival class share the same projection. Consequently for any projected continuation potential F, the whole weighted row is

    Σ_(i<j) (z_(i+1)−z_i) F_i + (h−z_j) F_j + (n−h) F_ext,

with the indicated omission if j=0 and the exterior term absent if full. The row is affine in the single common h; its extrema over possible hidden masks are attained at the two stated endpoints. Taking the directed min/max over the old release choice *before* summing the row yields a valid bound for every compatible literal queue by induction on cohort size. Hidden geometry can adapt in later rows, which only relaxes the bound in the desired direction. The code uses ternary digits hole/young/old, indexed by tern(M)+tern(O), and exterior old count. At L=11 there are at most 3^11·12=2,125,764 integer slots in any tagged cohort, rather than a full-mask board.

For a forward lower family first failing in the larger process k0 arrivals after the common classical prefix (k0=1,2,3), after the accepted step there are t+3−k0 arrivals left. Minimize over all t live cars as old, then use respectively a two-step, one-step, or constant terminal lower payoff. One-step successes equal n minus the leading occupied run, with minimum n−(L+b) if the visible mask is full; the two-step payoff uses the same affine row and arbitrary live release. Thus every full smaller queue is covered.

For the reverse upper, after the mismatch the larger has one protected newest tag y and t other old cars. After t further arrivals the tag is oldest. Perform one more arrival and release y. For the resulting visible mask N, the final relaxed payoff is exactly

    E_y,c(N)=max(0,min(c, firstHole(N∪{y})−1)−y+1),

where a full visible mask has firstHole=L (sufficient as c<L). Maximize the tagged release row and the preceding cohort; ignore the smaller continuation, preserving an upper bound.

## 3. Exact prefix mass without enumerating all exterior masks

For a fixed final classical visible mask P of size ≤s, let b be the initial occupied run in the exterior final mask. The near region has length H=L+b and final mask Q=P∪[L,H−1]; if H<n, site H is vacant and the distant region has N=n−H−1 sites, with u=s−|Q| occupied. If H=n set N=0. Only feasible 0≤u≤N are counted. The separating site H is never occupied during classical parking, so no successful car crosses it or prefers it: near and distant processes are independent, with arbitrary interleaving. The exact distant classical count is B(N,u)=(N+1−u)(N+1)^(u−1) for u>0, B(N,0)=1. This follows by circular parking on N+1 sites, counting each word with each of its N+1−u empty cuts and rotating the cut to the fixed omitted site.

Compute the near completion counts W(K,Q) for all subsets K⊆Q backwards from W(Q,Q)=1 using

    W(K,Q)=Σ_(z∈Q−K) gap_H(K,z) W(K∪{z},Q),

where gap is the distance from z to the next vacant greater offset, or H if absent. This is literal weighted parking from K with final mask Q. For the first r chronological outcomes, enumerate a sequence of distinct exact near outcomes and indistinguishable distant slots. If a near outcomes have been specified, their product of successive gap weights times W(K,Q) times binom(s−r, |Q|−a) times B(N,u) gives the exact prefix-word count. The distant words include the already specified distant slots (no preference or outcome restrictions there); the binomial chooses the remaining near slots. Sum over b and project all near exterior outcomes and distant slots to one exterior symbol. This counts each classical prefix word once and retains exact first-r projected release positions. The native program asserts the resulting total is B(n,s) separately for each r used.

## 4. Directed early failures and tagged mismatch

For each k0=1,2,3 use r=k0+1 and the exact prefix masses above. Just after s arrivals the smaller mask is P minus first outcome, larger P. The next k0 releases in each process are determined by these r recorded initial labels. At each intermediate common-success step enumerate every preference p<L literally in both masks. For p≥L, at least n−L−max(t−|A|,s−|D|) letters park exterior in both masks, if positive, because each first exterior hole is at most L plus its exterior occupancy. These letters share projected successors, independent of geometry; ignore the others. At step k0 count only p<L for which the larger fails and smaller succeeds, multiplying the continuation lower from §2. Distinct first larger failures give disjoint word sets. All choices of known exterior departures remain valid because each named original car is still live until its departure, even if an earlier departed site has been reused. No outcome-pair multiplicities are assumed independent.

For the reverse upper, enumerate the first exact near outcome x with prefix weight W({x},Q)·binom(s−1,|Q|−1)·B(N,u); the first outcome weight is one. A distant first outcome cannot create a mismatch whose larger tag is visible because the separating vacancy lies between it and the visible region. For near x, let y be the greatest vacancy below x in Q; if none the larger cannot succeed at the mismatch. If y≥t the necessary final event is impossible. Otherwise exactly gap_H(Q,x) preference letters create the mismatch (distance to next higher vacancy, even though x is occupied in Q). The projected larger mask becomes P−{x}+{y}, where exterior x is omitted, with c=min(t−1,x−1). Accumulate exact masses per (y,c,mask) and multiply the tagged upper from §2. The reverse prefix mass including the omitted distant cases is also asserted equal to B(n,s). This proves the claimed upper on all larger-only words.

## 5. Exact computation and limitations

At n=20,t=10,L=11:

| Quantity | Exact integer |
| --- | ---: |
| L1 | 20250065638841710321267372403 |
| L2 | 16044721739982496305401224186 |
| L3 | 12904968132233616346038870983 |
| L=sum | 49199755511057822972707467572 |
| U | 21281462320831361673878514353 |
| L−U | 27918293190226461298828953219 |

At L=10, L=46000685143689354832578530692, U=23645716621595053251415383858, L−U=22354968522094301581163146834. At n19,L10, L−U=3485105314641876070327515029; this corroborates already-covered length 24, not a new n19 frontier. At n18,L10 this method alone is inconclusive (L<U), consistent with A134's stronger full-cohort proof.

The recurrence uses exact unsigned 64-bit local counts (at most n^(t+3) for the forward continuations, with n≤20,t≤11), unsigned 128-bit final counts (≤20^26), and no floating point. The [native source](../sims/cohort70.cpp) and [independent literal queue oracle and scalar gate](../sims/check_cohort70.py) reproduce the result:

    g++ -O3 -std=c++17 problems/metered-permutation-invariance/sims/cohort70.cpp -o /tmp/cohort70
    python3 problems/metered-permutation-invariance/sims/check_cohort70.py /tmp/cohort70

Local independent literal oracle passed 21 small (n,t,L) configurations, comparing each forward family and the reverse upper to full paired FIFO enumeration and independently checking the tagged necessity. Local n20 L10 and n19 L10 exact gate PASS; n20 L11 integer rows reproduced locally. Typical local time 4.2s for L10, 12.0s for L11. The L11 check is included in the push replay; no CI success is claimed before its run completes. These are native exact computations with analytic bridge, not yet a Lean formalization or independent persistent-identity review. Remaining n20 proof obligations: lengths ≥25 and permanent growth separation; no count increment.

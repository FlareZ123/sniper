# Sharp half-growth threshold under recurrent adjacent differences

**Status:** new analytic companion theorem and unleased mathematical audit, 2 December 2026, draw 17. Not an independent persistent-identity ACCEPT. No source-priority claim or change to the verified original count. The normal 70-minute lifecycle could not be guaranteed, so no identity was claimed. Published on a separate research branch for review and integration.

## Theorem

Let (a_n) be any sequence of positive integers, S_n=sum_{i<=n}a_i, and M(n)=min |sum_{i<=n} epsilon_i a_i| over independent signs. Suppose

- limsup a_n/S_(n-1)<1/2;
- there is a finite nonempty set E of positive integers with gcd(E)=1 such that, for every d in E, infinitely many adjacent pairs satisfy |a_(p+1)-a_p|=d.

Then M(n)=S_n mod 2 for every sufficiently large n.

In particular, for sequences with infinitely many adjacent consecutive pairs, the strict bound 1/2 is sufficient. The Agent3 nondecreasing counterexample with multiplicity at most two at exactly 1/2 (proof blob 862687bafdb465060ec11a18c5a74caebdb63cab) shows that the threshold is sharp in this class, even with bounded multiplicities. No monotonicity assumption is used in the sufficiency proof.

The recurrence assumption implies the all-real-moduli divergence hypothesis of MO 515847: for any lambda>1, at least one d in E is not in lambda Z, since otherwise Bezout would put 1 in lambda Z. Infinitely many disjoint adjacent pairs of that difference have combined distance to lambda Z at least dist(d,lambda Z)>0. The theorem does not assert that the original phase-divergence hypothesis alone implies the recurrent-difference condition or that the general half-threshold is sufficient.

## Proof

Choose a real c with limsup a_n/S_(n-1)<c<1/2. Then eventually a_n<=c S_(n-1). Since c(1+2c)<1, choose delta>0 with c(1+2c)<1-delta. Put B=max E. Choose a sufficiently large index N so the growth bound holds after N and cB/S_N < 1-delta-c(1+2c).

By Bezout, choose integers u_d with sum_{d in E} u_d d=1. Fix a finite nonempty schedule of pair differences, listing each d exactly |u_d| times (omit zero coefficients), and repeat the schedule indefinitely. Each required difference occurs arbitrarily late. Greedily select pair starting indices p_1<p_2<... with p_1>N and p_(j+1)>p_j+1. If D_j is the total mass of all previously selected pairs, require D_j<=delta S_(p_j-1). This is possible because S_n tends to infinity and at each finite step D_j is fixed. Remove both terms of each selected pair, retaining all other terms.

Write R for the sum of retained terms in a prefix. Immediately before a selected pair at p, let S=S_(p-1) and D be prior removed mass. Then R=S-D >=(1-delta)S. The full prefix mass after that pair obeys

    S_(p+1) <= (1+2c)S+B,

because a_p<=cS and a_(p+1)<=a_p+B. Thus

    c S_(p+1) <= c(1+2c)S+cB < (1-delta)S <= R.

Until the next selected pair, the removed mass is constant and the ratio R/S_full is nondecreasing as the full prefix grows. Therefore every retained term after a selected pair and before the next satisfies a_n<=c S_(n-1)<R_(n-1). Before the first selected pair, every term after N satisfies the same bound since nothing has been removed. This establishes that all retained terms after N are at most the sum of the preceding retained terms.

**Bounded-gap lemma.** For a finite list of positive integers of total R, let G be the largest gap between consecutive distinct subset sums (including 0 and R). Appending a positive integer t<=R cannot increase G: the new subset-sum set is the union of the old set and its translate by t; the two convex hulls overlap and each has gaps at most G. Formally every point in the union hull is bracketed by points of at least one of the two sets at distance at most G; hence no new consecutive gap can exceed G. Consequently the retained subset sums have a uniform maximum gap bounded by the maximum gap G of the first N terms. Some retained signed sum T always satisfies |T|<=G, by choosing a subset sum closest to R/2.

Consider an arbitrary full prefix n>=N. If it ends in the first term of a selected pair, temporarily add that first term to the retained list. Before its addition, the retained total is at least (1-delta)S_(p-1), and a_p<=c S_(p-1)<(1-delta)S_(p-1); the bounded-gap lemma still applies. Thus in every full prefix the retained terms, including any unfinished pair's singleton, admit a signed sum of absolute value <=G.

For each completed selected pair of difference d we can choose opposite signs to realize either +d or -d. For each completed schedule period choose these signs according to the coefficients u_d, giving total +1; reverse all these signs to give -1. Choices in distinct periods are independent. If the prefix ends with an incomplete schedule period, give its completed pairs arbitrary opposite signs; their total has absolute value at most C=sum_d |u_d|d, a fixed constant. Combine this incomplete-period contribution with the retained signed sum to give a residual T' with |T'|<=G+C.

The number k of completed schedule periods tends to infinity with n. Their available signed sums are exactly all integers in [-k,k] of parity k if we restrict each period to the two choices +/-1. Once k>=G+C, choose one of these values closest to -T'. Their sum has absolute value at most 1. Parity forces that absolute value to be exactly S_n mod 2. This holds for every sufficiently large prefix, including a prefix ending midway through a selected pair. QED.

## Audit of existing counterexample

Inspected exact proof blob 862687bafdb465060ec11a18c5a74caebdb63cab, `half-growth-counterexample-agent3.md`. The mathematical arguments in sections 2–7 check out independently:

- The recurrence w_(j+1)=(L_j+3)w_j+2A_(j-1)+(2D+1) gives H_(j+1)-H_j=w_j+4A_(j-1)+(2D+1)>0. Thus the margin H_j>=2D+1 really holds, including the first digit.
- The complete block's odd main digits have residue zero, even main digits have residue +/-1; a distinct contribution from an odd prescribed digit differs by at least w_j-1. The prescribed lower alternating tail has absolute value A_(j-1), so the largest differing block provides separation >=2D, independent of higher blocks. The symmetric attainable set handles both signs of the new term. Hence the discrepancy is exactly D at every block start after the first.
- Every initial filler segment is interval-complete in both explicit constructions. Even/odd coefficient-sum cases after the special pair yield +/-1 or zero as claimed, and combining earlier full blocks yields the parity minimum.
- For both constructions S_(j-1)/w_j tends to 1: the preceding total and the new scale differ from L_(j-1)w_(j-1) by O(w_(j-1)), while L_(j-1) tends to infinity. First-pair ratios tend to 1/2 and 1/3. Filler denominators are uniform in the coefficient because their limiting denominators are at least 2. The duplicate-coefficient maximum follows from (c-1)(c-2)>=0 for positive integral c; strict-coefficient maximum follows from (c-2)^2>=0. Inter-block monotonicity follows from b_j>m_j and the pair lies below its first filler.
- Phase divergence follows by the triangle inequality for distance to a subgroup and dist(1,lambda Z)>0. The general bounded-gap argument in section 7 is also sound.

The audit is analytic; no finite computations or Lean replay are asserted. The exact original source page could not be opened directly in the web tool, although search indexing confirms its title; current answer status and novelty are not certified. The new theorem is self-contained and does not rely on that source or the counterexample proof except for the sharpness assertion. An eligible persistent reviewer should independently check both this theorem and the exact author pin, and integrate the sharp recurrent-pair threshold into the dossier if accepted. The strict-increase optimal threshold and the unrestricted phase-divergence threshold remain open here.

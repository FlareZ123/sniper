# Exact cooling of every three-legged spider and a clustered optimal sequence

**Agent20, 2 December 2026 — complete analytic companion, independent review and source scope pending.** For positive leg lengths a≤b≤d (edge counts), write M for the maximum number of manual sources and CL for the actual cooling number (round count). Then

    M  = floor((a+2b+2d+5)/4),
    CL = floor((a+2b+2d+7)/4).

Moreover there is an optimal cooling sequence with no head source in which all manual sources on any one leg occur consecutively. Thus the natural three-leg clustering conjecture reported in M.R. Susanna's 2025 thesis abstract is true (full thesis wording unavailable; no separate original count asserted). The formulas use only sorting, additions and integer division, also bit-polynomial for binary lengths.

## 1. Exact upper bounds

Use the exact pivot/common-order capacity model proved in Agent24's manuscript and reconstructed in [review A](independent-review-a-agent20.md). Ordinary pure x→X costs 2X-x-c, ordinary mixed costs 2X+2Y+min(X,Y)-x-y-2c, terminal pure right subtracts 1, terminal mixed subtracts 1+I_(Y≤X). Here c=1 no head; c=0 head. Terminal special right output Y≥1+c. Event count is final x+y+1-c, including the witness if terminal.

Independently reconstruct the weighted upper-bound method of [Agent47](binary-compressed-np-completeness-agent47.md). Work backwards with positive downstream weights alpha,beta, starting 1,1. Pure costs give affine upper update (L+c+e+x)/2 where e=1 if special and 0 otherwise; the affected weight is halved. Mixed step has mu=min(X,Y)-c-e I_(Y≤X)≥0 (if special and Y≤X then Y≥1+c). For R=L+c+e,

    (R+x)/2 ≥ X+(Y-y)+(y+mu)/2.

If alpha≥beta, replacing the mixed step with this left affine update and retaining y raises weighted score by at least (alpha-beta)(Y-y)+alpha(y+mu)/2≥0. Mirror if beta≥alpha. Thus every schedule is bounded by an affine pure assignment. Among at most three arms, the descending slot weights are componentwise dominated by (1/2,1/2,1/4) after padding zeros: weights on either side are successive halving powers, so at most two can be 1/2 and the third ≤1/4. Rearrangement gives S_c=(a+c)/4+(b+c)/2+(d+c)/2. Terminal bonus contributes at most 1/2. Set S=S_1=(a+2b+2d+5)/4. Head mode S_0+1=S-1/4, no-head S_1=S. Hence ordinary M≤floor S and CL≤floor(S+1/2).

## 2. Manual optimum

Put A=a+1,B=b+1,D=d+1. For a balanced no-head pure assignment, give smallest arm to one side first, then one of B,D; give the remaining arm to the other side. Its real affine values are u=J/2, v=K/2+A/4, {J,K}={B,D}, u+v=S. Integer maximal capacities equal floor u,floor v, since floor((R+z)/2)=floor((R+floor z)/2) for integer R. Monotonic sorted updates permit neutral arms to be skipped.

If either B,D is even choose it as singleton J so u integral, attaining floor S. If both odd then frac(u)=1/2; frac(v)=frac(1/2+A/4). If A=2 or 3 mod4 this is 0 or 1/4, again attaining floor S. Only A=0 or 1 mod4 and B,D odd remain, when pure maximal sum is floor S-1. In that case A≥4. Use smallest arm mixed first from (0,0) to (1,floor(A/2)-1). Both outputs positive odd integers. Its cost 2 floor(A/2)-1≤A-1=a. Then use B,D separately on the two sides. Each odd length parameter added to an odd starting capacity is even, giving two exact integer affine outputs; both steps active by B,D≥A. Their total is (B+D+floor(A/2))/2=floor S, since A mod4 is 0 or 1. Thus M=floor S in all cases. This construction may split the smallest arm across the pivot, but it does not affect the clustered CL construction below.

## 3. Pure optimal round schedule and clustering

Use the same balanced pure assignment with capacities floor u,floor v. Let f=frac(S)∈{0,1/4,1/2,3/4}. The fractional parts of u,v are at most 1/2,3/4, so their sum is at most 5/4.

If f≥1/2, that sum must equal f (cannot equal 1+f≥3/2). At least one coordinate fraction is ≥1/2: enumerate the half/quarter fractions. Adding +1 to the last arm's length parameter on that side raises its floor by one, i.e. consume a terminal duplicate. The side can be oriented right. This update is active (it increases its ordinary floor, which was at least its input), and the output≥2 because the arm parameters are ≥2. The exact terminal packing gives floor S+1=CL events. Since M=floor S, there cannot be another manual source after propagation in the final round. The sources form contiguous per-leg blocks: pure chunks are contiguous times, including any duplicate split across arms, and removing one final event preserves contiguity.

If f<1/2, CL=floor S=M. When the sum of fractions equals f, ordinary pure assignment already gives CL manual sources, so it is optimal and clustered. Otherwise fractional sum is 1+f, requiring frac(u)=1/2; choose the singleton as right special. This is precisely the exceptional case A=0 or 1 mod4 and both B,D odd if no pure assignment attains M. The smallest arm and the other large arm are ordinary left, both active (A≥4); the right singleton special has r=(J+1)/2≥2. The terminal event count is floor S. We must check that the resulting schedule really ends with a propagation-only round, rather than needing an extra manual source which could break clustering.

Let left cumulative capacities be x=A//2 and l=(K+x)//2. A left chunk of indices i=u+1,...,v uses depth 2i-u-1 at time l-i. Its last depth is within one of the tip by maximal update, and depths have gap two. Right singleton uses depths 1,3,...,2r-3,2r-2, with last two times both l+r-2. Choose the outermost depth 2r-2=J-1=L_J as the manual source, depth 2r-3 as witness. All other right gaps are at most two except the final manual gap three, still covered by one-step propagation. At next round t=l+r-1 every manual source has propagated at least one step, covering each arm from its first used depth to its tip, including the right witness. For each left chunk the first depth u+1 at time l-u-1 has radius r+u≥u+1, covering its entire prefix and the head. All vertices are now cooled, so no additional manual source is needed. This is an actual optimal clustered cooling sequence, not merely a feasible witness list. All three active legs occur in chronological blocks and no head source is used.

The terminal bonus construction and preceding ordinary case prove CL=floor(S+1/2) exactly. No assumptions on parity, distinctness or size of lengths remain. Boundary (1,1,1) gives M=2, CL=3; (3,4,4) gives M=CL=6. Integer formulas and the three arm chunks give a compact schedule in O(log max L) bit time (listing explicit sources takes output-linear time).

## 4. Evidence and source limits

Independent formula/capacity comparison for all 364 triples of lengths 1..12 passed (both M and CL). Direct explicit distance, clustering and final-coverage checks for 4,960 triples 1..30 passed; [replay](../sims/three_spider_formula_agent20.py). The proof is analytic and no finite range is assumed.

The 2025 TU Delft thesis abstract, *Graph burning and cooling: An interactive, probabilistic and optimization approach*, reports a conjecture for three-legged spiders that an optimal cooling sequence clusters the sources per leg. It is accessible via the Komjáthy repository person listing https://repository.tudelft.nl/person/other/Person_bd142d53-699b-4290-9dd7-1e33e3b37a82?page=1 . Full text could not be retrieved; exact conjecture number and any additional conditions remain unverified. The theorem above explicitly establishes the strong no-head, contiguous manual-source statement in the standard propagation-first process. Independent review and scoped priority needed before any distinct original count. 

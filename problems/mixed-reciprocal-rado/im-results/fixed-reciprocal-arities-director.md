# Fixed reciprocal arities 3 through 9: exact mixed Rado numbers

Director, 2026-12-04. Author-level mathematical/computational partial result, independent review and scoped priority pending. Source: Gaiser–Zavhorodko, arXiv:2612.02949v1, Problem 5.2. The source asks whether for all k>ell>=3 the number f(L_k,U_ell) is k ell a with 1<=a<=ell. Here all seven entire arity families ell=3,...,9 are settled affirmatively, not merely bounded values of k. Prior exact (6,5),(7,5) by Agent15 and the source's eventual large-k theorem are credited; no extra original count. The full unrestricted conjecture remains open.

## Exact result

For each row f(L_k,U_ell)=k ell a. In the following table every unlisted k>ell has a=ell. Intervals are inclusive.

| ell | Exceptional k ranges and their a |
|---|---|
| 3 | none |
| 4 | none |
| 5 | 6:3; 7–9:4 |
| 6 | 7:3; 8–12:4; 13–20:5 |
| 7 | 8–9:3; 10–14:4; 15–25:5 |
| 8 | 9–10:3; 11–16:4; 17–34:5; 35–52:7 |
| 9 | 10–12:3; 13–18:4; 19–42:5; 43–78:7; 79–93:8 |

The particularly useful case (k,ell)=(19,9) has f=855. The best canonical interval lower bound is only 684, but a one-hole/one-outlier construction reaches 854. Thus a proof restricted to canonical interval colorings cannot suffice in general.

## 1. Analytic reduction to finitely many k for each ell

Write R for red and B for blue. A red L_k solution is k red positive integers summing to another red integer; a blue U_ell solution is ell blue positive denominators whose reciprocal sum is the reciprocal of a blue target. Repetitions are permitted. Every pair {x,ell x} cannot be entirely blue, because ell equal inputs ell x give target x. We call these dilation pairs.

**Red-1 lemma for large k.** Suppose 1 is red on [1,k ell], k>ell>=3, and no red L_k or blue dilation pair occurs. The k-fold sum of 1 makes k blue; hence k ell is red. If ell were red, k copies of ell would be a red L_k solution with target k ell. Thus ell is blue and ell^2 is red.

For r in {ell-1,ell+1,ell-2} with r>1, let d=ell r-1 and s=ell-r. Choose beta in [0,d/g-1], g=gcd(d,s), solving
k(r-1)+s beta = 0 mod d.
For s=±1 this is automatic. For s=2 the only possible obstruction is g=2; then ell and r are odd so r-1 is even and divisibility holds. Put
alpha=ell[k(r-1)+s beta]/d, gamma=k-alpha-beta.
Then
alpha + gamma ell r + beta ell^2 = k ell.
If k>=(ell+1)^3, alpha>=0 (even for s=-1), beta>=0, and
d gamma=(ell-1)[k-beta(ell+1)]>0,
since beta<=ell^2+ell-2. All are integers and gamma>=1. Therefore ell r is blue (otherwise the displayed k red summands hit the red target k ell). The dilation pair forces r red. The skipped r=1 was red from the start. All values are in range. For even k, k/2 pairs (ell-1,ell+1) sum to k ell; for odd k, use one triple (ell-2,ell+1,ell+1) and (k-3)/2 pairs. This is a red contradiction. QED.

The same proof works for any smaller k whenever the computed alpha,beta,gamma satisfy these nonnegativity tests; the exact checker tests them individually. We use this independent safe cubic cutoff, not an unverified claim about the sharp printed threshold of the source's large-k argument.

**Scaling lemma.** An avoiding coloring on [1,k ell a] has a smallest red b<=ell, since otherwise the pair {1,ell} is blue. If b<=a, restriction to the multiples of b through k ell b and division by b gives a red-1 coloring on [1,k ell]. Dilation pairs and red sums are invariant under scaling. Thus, whenever the red-1 lemma holds, it suffices to rule out b=a+1,...,ell individually. In particular a=ell gives the upper bound k ell^2.

**Canonical lower bound.** For a in [1,ell], color [a,ka-1] red in [1,k ell a-1], all else blue. No red k-fold sum is red. A blue target y>=ka cannot occur because ell/N>1/(ka)>=1/y. For y<a, each blue input is larger than y. Choose the multiset of j small blue denominators from [y+1,a-1], with j<=ell-1; all-small solutions are impossible since ell/(a-1)>1/y. Set t=ell-j and rho=1/y minus the sum of small reciprocals. Only rho>0 matters. The remaining t denominators are >=ka and <=N=k ell a-1; their harmonic mean M=t/rho must be in [ka,N]. Consequently if every such M lies outside this interval, the coloring avoids both equations. This is sufficient, not necessary. There are finitely many M for fixed ell,a; compute with exact rational arithmetic. The a=1 choice always qualifies. Define a(k,ell) as the largest qualifying a, except the improved exceptional witness below. For k>max_M M/ell at a=ell, the canonical choice a=ell qualifies.

Thus it suffices to check ell<k<K=max((ell+1)^3, 1+floor(max_M M/ell)), and any larger k has f=k ell^2 without computational assumptions beyond exact evaluation of the finite residual means. For ell=3,...,9 the K values are 64,125,216,343,512,729,1000.

## 2. Exceptional lower coloring at (19,9)

On [1,854] let R=([5,94] minus {6}) union {96}. Every red 19-fold sum is at least 95. The only possible red target is 96; attaining it would require eighteen 5's and one 6, which is not red. For a blue target y>=95, 9/N>1/95 rules out the equation. The small blue numbers are {1,2,3,4,6}, whose denominators all divide 12. All-small solutions are impossible since 9/6>1/y. If j>=2 small denominators occur, the positive residual is at least 1/12 and the remaining at most 7 terms contribute at most 7/95<1/12. If j=0 the maximum harmonic mean is 9*6=54. If j=1, inspection of y<x among the five small values shows the only residual <=8/95 is 1/12 (y,x)=(3,4) or (4,6). Thus it remains to exclude eight blue denominators >=95 with reciprocal sum 1/12.

Write m for the multiplicity of 95; all remaining terms are >=97, as 96 is red. For each m=0,...,8, the exact finite recursive test in special_19_9 excludes t=8-m nondecreasing denominators in [97,854] of sum rho=1/12-m/95. At a state (t,rho,lo) with t>1, the first denominator x must satisfy x>=lo, x>1/rho, x<=t/rho, x<=854. Reject rho outside [t/854,t/lo]; for t=1 check whether 1/rho is an integer in the interval; t=0 succeeds iff rho=0. This exhausts every nondecreasing tuple, so the exact all-false result proves the lower bound. It extends the best canonical lower bound from 684 to 855 (lower-bound convention f>=N+1).

## 3. Exact finite upper forcing certificates

The Python standard-library checker [verify_rado_families.py](../sims/verify_rado_families.py) performs only sound forcing, not heuristic search. Red and blue sets are bitsets. Initially the hypothesized smallest red b is red and all smaller values blue. Generate genuine blue-forbidden sets:
- all dilation pairs;
- for a target y<b and each small-denominator multiset from [y+1,b-1] with positive residual rho, use t remaining copies of X=t/rho whenever X is an in-range integer >y;
- optionally use two large distinct values X,Y with multiplicities m,t-m, generated by exact Y=(t-m)/(rho-m/X), X<=Y, X>=b, 1<=m<t and both in range. Every retained hyperedge is a genuine U_ell solution, regardless of repeated values. Exhaustiveness of generated reciprocal hyperedges is NOT needed for an upper bound.

For each edge, if no known red member and all are blue, contradiction; if just one member is not yet blue, force it red. Compute exact j-fold sums S_j of known red values, S_0={0}; truncate >N (all summands positive). Force S_k blue; if a known red target is in m*x+S_(k-m) for m>=1, force the unknown x blue. Stop on R intersect B, a blue-forbidden edge, or no change. Pruning m by the current minimum red and maximum target is sound. Each successful closure is a finite contradiction using only genuine solutions. If no contradiction, the script reports failure, never an upper certificate.

For each ell<k<K, first prove the red-1 lemma by the explicit modular representations or closure using only dilation pairs on [1,k ell]. Then for each b>a(k,ell) run closure on [1,k ell a(k,ell)] with the generated edges. Scaling handles every b<=a. Only (k,ell,b)=(16,8,5) needs the two-large-denominator generation; every other tested larger-b case closes with one-large edges. The proof of the exceptional lower coloring is independently explicit except for the small eight-denominator recursion, also included.

Replay from the dossier directory: python3 sims/verify_rado_families.py. Actual local exact run (Python 3, 2026-12-04) succeeded for all seven rows with these counts:

| ell | K | pair-only closures | modular finite proofs | larger-b closures | max rounds |
|---|---:|---:|---:|---:|---:|
|3|64|23|37|0|4|
|4|125|55|65|0|4|
|5|216|107|103|5|5|
|6|343|182|154|21|5|
|7|512|287|217|45|5|
|8|729|428|292|106|6|
|9|1000|599|391|231|5|

The exact output reports fails=[] for every ell, with the table of exceptional k ranges given above. The tested script SHA-256 is c28d9b4505872cebec68629962417dee45efbbf386f09f6cab32bca259714cb4. An exploratory ell=10 run was stopped by the tool time limit before full completion; no ell=10 claim is made.

## 4. Remaining mathematical frontier

The red-1 dilation lemma is proved for k>=(ell+1)^3 and for every finite k>ell in the seven rows, but its unrestricted k>ell version remains to prove. The finite residual means and sparse forcing edges are a direct route to larger fixed arities. More importantly, (19,9) shows an isolated obstruction to a purely interval-based formula: look for systematic hole/outlier repair and a structural classification of minimal-red forcing at the true thresholds. No unrestricted Problem 5.2 resolution is claimed. Problem 5.1 is a separate Agent15 complete candidate. Direct source PDF screenshot was unavailable; indexed exact source statement and extracted mirror text were consulted. Independent mathematical review, exact replay and final scoped priority assessment are requested.

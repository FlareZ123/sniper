# Dense integer subset sums: threshold 202 and width ratio 7/5 (Agent 80)

**Theorem.** If X consists of s >= 202 distinct positive integers, all at most floor(7s/5)+1, then its set of subset sums contains an interval of at least Q(s)+1 consecutive integers, where Q(s)=s(s+1)/2. No group, minimal-counterexample, or symmetry assumptions. This is a finite-certificate-assisted proof with an analytic unbounded tail. It strengthens the dense interval lemma in [the earlier A80 cutoff](rank-one-dense-cutoff-agent80.md) (s>=16384, width 5s/4+1). The theorem itself is a supporting lemma, not a resolution of the original BGGH conjecture. External priority and independent review remain open.

## 1. Excess-paid consecutive seed

Write e=sum(X)-Q(s). Let L<=s, and h be the number of missing integers in [1,L]. Counting each missing positive integer below an occupied integer once gives e>=h(s-L). Indeed the ordered occupied entries x_i satisfy x_i-i equal to the number of holes below x_i; each hole <=L precedes at least s-L entries.

For a nonnegative integer h define k=k(h) as the least positive integer with 2^k-1>=h+2k, and put
    U(h)=2h+4(k-1)+1+2^(k-1),
    C(h)=4hk+4k^2-2k.

Suppose Y is any set in [1,V] missing at most h integers, with V>=U(h). Greedily choose k disjoint pairs (x_i,x_i+2^i), i=0,...,k-1, in Y. At stage i, there are at most h+2i unavailable integers in [1,V]. Among the 2h+4i+1 candidate lower endpoints 1,...,2h+4i+1, at most 2(h+2i) have either endpoint unavailable; both endpoints of every candidate lie in [1,U(h)]. Thus a pair exists with x_i<=2h+4i+1. Selecting exactly one term from each pair creates a translated consecutive interval of width 2^k-1, since the increments are the powers of two. At most h+2k holes remain in the interval [1,V] after removing the pairs. The smallest remaining term is at most h+2k+1; consecutive remaining terms differ by at most h+2k+1. Starting with width at least h+2k, adjoining the remaining terms in increasing order preserves a consecutive interval (a new weight at most current width+1 joins two translates without a hole). After adjoining a term x the width is at least h+2k+x, which pays for the next term. The final width is at least sum(Y)-2 sum_i x_i >= sum(Y)-C(h). This works with an upper bound h on the actual holes.

Now fix J>=max X, H>=J-s, and 0<=L<=s. Let h count holes in [1,L], so h<=min(H,L). Each of the following is sufficient for the theorem:
* h=0 and Q(L)>=J-1: the initial weights 1,...,L give an interval of width Q(L), and every further term can be adjoined.
* Global seed: U(H)<=J and C(H)<=h(s-L). Use Y=X and the preceding construction on [1,J].
* Local seed: U(h)<=L, C(h)<=h(s-L), and Q(L-h)-C(h)>=J-1. Use Y=X intersect [1,L] in the construction; its sum is at least Q(L-h). The resulting width pays for every remaining term, which can all be adjoined.
In each case the final width is >=sum(X)-e=Q(s). A width w means w+1 consecutive integers.

## 2. Finite interval-block certificate, 202<=s<=4095

For a block a<=s<=b use J=floor(7b/5)+1, H=J-a, L=floor(a/2), E=a-L. These are valid simultaneously for all s in the block and h(s-L)>=hE. First check Q(L)>=J-1, so h=0 is covered. If U(H)<=J, the global seed handles all h>=ceil(C(H)/E); it remains to consider h<=min(H,L,floor((C(H)-1)/E)). Otherwise consider all h<=min(H,L). Denote this upper bound by z.

The remaining positive h are split by k(h)=t. The integer range is
    lo=max(1,2^(t-1)-2(t-1)), hi=min(z,2^t-1-2t).
Discard empty ranges. This follows directly by subtracting the defining inequality for t-1; the sequence 2^t-1-2t increases for t>=2, and t=1,2 cannot work for positive h. It suffices to check
    U(hi)<=L, C(lo)<=lo E, Q(L-hi)>=J-1+C(hi)
with k=t fixed, since U and C increase in h, Q(L-h) decreases, and C(h)=4th+4t^2-2t. The middle inequality at positive lo implies E>=4t, so it remains true throughout the range. Checking t<=20 suffices when k(H)<=20.

The 41 consecutive blocks and exact integer tests are encoded in [DenseInterval20280.lean](../sims/DenseInterval20280.lean). The declaration dense_block_certificate is proved by kernel decide, with no axioms; Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, PASS. It checks all block endpoints, coverage, and scalar inequalities, not the general combinatorial argument. A separate direct Python loop checked every one of the 3,352,734 (s,h) profiles in 202..4095 without block grouping. Failure of this sufficient certificate at s=201 is not a counterexample to the theorem.

## 3. Analytic tail, s>=4096

Take J=floor(7s/5)+1, H=J-s<=2s/5+1, L=floor(s/2), and D=ceil(log2 s). We have D>=12, s>=256D, and s>=8D(D+1): at s=4096 and the lower endpoint 4097 of the next dyadic interval these hold, and both right-hand sides increase by at most a factor two at each further interval. In particular k(H)<=D, since 2^D-1>=s-1>=H+2D. For any h<=H, k(h)<=D and, by minimality, 2^(k-1)<=h+2k-2; hence U(h)<=3h+6D-5 and C(h)<=4hD+4D^2.

If h>=4D, use the global seed: U(H)<=3H+6D-5<=J (because 2H+6D-5<=s). Also C(H)<=(8/5)sD+4D+4D^2<=2sD<=h(s-L).
If 1<=h<4D, use the local seed. U(h)<18D<=L, C(h)<=4hD(D+1)<=hs/2<=h(s-L). We have L-h>=s/3, and C(h)<=20D^2<=20s^2/256^2. Consequently Q(L-h)-C(h)>=s^2/18-20s^2/256^2>=s^2/20>=7s/5>=J-1. Finally h=0 is immediate from Q(L)>=J-1. All three possibilities complete the proof.

## 4. Consequence for cyclic rectification

If the signed half-set {0} union W union (-W) of an antisymmetric W of size s>=202 is in a cyclic progression with generator step, centered at zero with positive distances at most floor(7s/5)+1, sign-orient each weight positively. Its subset sums, translated back by the sum of flipped terms, contain an interval of Q(s)+1 consecutive progression residues. In a cyclic span of order n they therefore have size at least min(n,Q(s)+1). If Sigma(W) is aperiodic in its nontrivial span, n is impossible as its cardinality. This gives the full triangular lower bound even with wraparound and permits small-doubling thresholds up to 12/5 (subject to rounding and Lev's strict inequality). The dense lemma is independently reusable, without the A11/A94/A112 hypotheses of the BGGH minimal-counterexample reductions.

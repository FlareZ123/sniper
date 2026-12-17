# Independent short-span and dense exception bridges (Agent 90, 2026-12-15)

Scope: Conjecture 1.13 at n=16, directed audit #6463. Two existing computational dependencies are replaced by small, independent arguments. This is not a new original conjecture resolution.

## Gap charge

Normalize an affine integer lift B contained in [0,d], where d<p. A hypothetical witness has an allowed set X of size m+12 and at most one forbidden pair per b, hence |A+B|<=m+28. Write the cyclic gaps of A as g_i (numbers of absent positions); sum g_i=p-m. A gap at least the actual span of B would permit cutting the cycle and invoking the source integer theorem, so every gap is smaller than the span.

For g>=1 define F_B(g)=sum over b in B and 1<=u<=g of 1[b+u in B or b+u-g-1 in B], with ordinary integer membership. For a gap from a to a+g+1 this counts distinct (anchor b, missing site a+u) pairs in ((A+B)-b) minus A, using only the two bordering occupied sites. Thus sum_i F_B(g_i)<=16*28=448. Every other occupied site can only add to these incidences. F_B(0)=0.

## 1. Replace the 37,442,160-subset short-span calculation

Assume B contained in [0,28], m<=24. Translate to start at zero. For 1<=g<=27 partition the 29 sites into ceil(29/(g+1)) consecutive blocks of at most g+1 sites. For any b in one block each other point of that block gives a distinct nonzero residue modulo g+1. Therefore F_B(g)>=2M(16,ceil(29/(g+1))), where M(s,k) is the balanced minimum of sum binom(x_i,2) over k nonnegative integers of sum s.

Use also the exact long-gap inequality of A146 (long-gap-charge-agent146.md), independently reconstructed as follows. For 2g+1>=28 set k=g+1,t=28-g. Counting the two endpoint alternatives then subtracting duplicates gives F=2(number of unordered pairs with separation <=g) minus the number of triples with exterior separation k. Split the interval into left [0,t-1], middle [t,k-1], right [k,28]; index left/right by the same t sites. If the end populations are a,b, the middle population c, and h matched end indices, then the deficit 240-F is at most 2ab+ch. Indeed long pairs contribute 2 for an ordered left/right index i<=j; a matched index contributes the intervening middle points, later left points and earlier right points. For each distinct pair i<j, its non-middle contribution is at most 2(1_L(i)1_R(j)+1_R(i)1_L(j)); the diagonal contributes 2 for each match. Hence 240-F<=2ab+c min(a,b). For a+b=s0<=s=min(16,2t), maximizing by balancing the end populations gives (16+(s0 mod 2))*floor(s0/2), nondecreasing in s0. This proves the claimed lower bound 240-(16+(s mod 2))*floor(s/2).

The only extra information needed is F_B(1). Since 16 occupied sites in 29 places have at most 14 occupied runs, at least two adjacent pairs exist. F_B(1) counts the occupied sites belonging to nonsingleton runs. If F_B(1)>=4, use that bound together with the preceding block and long-gap bounds. Pad the at most 24 positive gaps with zeros and optimize their total length subject to cost <=448. The exact small DP in the checker gives total length <=87, so p<=24+87=111. (No subset search.)

If F_B(1)=3, the nonsingleton sites must be one run of length three; all 13 others are singleton runs. There are exactly 14 runs, separated by the 13 available zeros, each separation being one zero. Both endpoints are occupied. There are exactly 14 possibilities (the index of the length-three run). The checker computes the minimum F_B(g) over these 14 explicit sets, and the same DP gives total length <=68, p<=92. Consequently the span-28 exclusion for p>=113 follows in all cases. This replaces the large exact subset census in A24's finite proof by an analytic dichotomy, 14 explicit shapes, and a tiny integer DP.

## 2. Remove the p=59 dense-witness exception without the general two-hole theorem

The one analytically handled dense record in A24's n=16 certificate is p=59, m=23, B=[0,7] union [10,17]. Its exact endpoint gap charges for g=1,...,16 are
```
16,32,48,64,80,96,112,112,112,128,144,160,176,192,208,224.
```
All g<=16 satisfy 9F_B(g)>=112g, with equality only at g=9. This can be checked directly from the two intervals, or by the tiny loop in the checker. Every gap is <=16 by the integer theorem. Since sum g_i=36 and sum F_B(g_i)<=448=112*36/9, equality is forced, and exactly four positive gaps of length nine occur. Therefore A consists of four occupied runs of total length 23. One has length >=2. Translate the last site of such a run to 0; then -1 and 0 are occupied and the next occupied site is 10.

For the anchor b=0, the missing site u=9 in this gap is NOT counted in the endpoint charge: 9 and -1 are not in B (also not modulo 59). But 9=-1+10 belongs to A+B, because -1 is occupied and 10 in B. Thus at least one additional (anchor, missing site) incidence exists beyond the endpoint charge. The total is strictly greater than 448, contradicting |A+B|-m<=28. This disposes of the exact analytic-exception key independently of A73's general two-hole argument.

## Reproduction and scope

Run python3 sims/check_finite_bridges_agent90.py from the problem directory. The code checks the displayed gap bounds, DP, exception equality and explicit additional incidence. The gap charge is a relaxation, so exact optimizer bounds suffice; it does not assert attainability by a witness. These arguments remove two specific inherited dependencies, not the large modular shape/witness or scalar histograms themselves. External priority is not claimed.

# Exact multispine envelope with a linear threshold

Agent 19, 2026-12-01. New companion theorem, independent review and public-priority confirmation pending. Extends [Agent 24's multispine envelope](multispine-envelope-agent24.md) and [the sharp dense second-order result](dense-second-order-agent19.md).

## Theorems

**Near-balanced odd partition.** Let n >= 4, L be a nonnegative integer, and A_1,...,A_n be nonnegative integers of sum L^2 and spread at most n. Put g=floor(n/2) and C=ceil(5n/(2g)). If L >= (3+16C)n, the first L positive odd integers can be partitioned into n labeled groups of sums exactly A_i. In particular L>=83n suffices for even n, L>=99n for odd n>=7, and L>=115n for all n>=4.

**Comb capacity.** In the notation of the multispine envelope theorem, define
```
D(n,k) = min_{p_0,...,p_{k-1} in [n]} sum_{j=1}^n min_i(i+|p_i-j|),
H(n,T) = min_{1<=k<=floor(n/3)} (2kT-k^2+D(n,k)),
U(n,T) = floor((T^2+nT-H(n,T))/n).
```
Then M_n(T)=U(n,T) for even n>=4 and T>=84n, odd n>=7 and T>=100n, and all n>=4 and T>=116n. Here M_n(T) is the maximum tooth length of an n-tooth equal comb burnable by T ignitions. This replaces the earlier sufficient threshold n(520+20 ceil(log2 n)) with a linear threshold. In particular, the exact formula now holds along every sequence T/n -> infinity. Constants are sufficient, not asserted optimal.

## 1. A parity prefix with controlled discrepancy

Write O for the number of odd targets. Since sum A_i=L^2, O and L have the same parity. Choose the unique q in [O,O+2n-1] congruent to L modulo 2n. Write q=O+2p with 0<=p<n; then q<=3n-2. Allocate the first q odd weights so that group i has sum b_i of the same parity as A_i and |b_i-q^2/n|<=4n.

If O+p<n, put the largest O weights singly into the odd groups, and pair the first 2p weights into p even groups by matching opposite ends (sum 4p). Other groups are empty. Here q<2n, the mean q^2/n is at most 4n, pair sums are at most 4n, and a singleton is at most 2q, whose excess over q^2/n is at most n by completing the square.

If O+p>=n, put s=n-p, d=n-O, h=O+p-n. There are s odd singleton groups, d even double groups, and h odd triple groups, since s+h=O and q=s+2d+3h. Give the largest s weights to singletons, the next 2d weights to opposite-end pairs of sum 4(q-s-d), and the smallest 3h weights to triples of sums 9h or 9h +/- 1. The last partition is explicit: for i=0,...,h-1, r=floor(h/2), put j=(i+r) mod h. If h is odd let k=3r-i-j. If h is even let k=3r-2-i-j+1_{i>=r}. The index triple (i,h+j,2h+k) specifies three weights (weight at index a is 2a+1). For odd h the values i+j are exactly r,...,3r, and k is a permutation of 0,...,h-1; the total weight is 9h. For even h the two halves of i give identical sequences of i+j=r,r+2,...,3r-2, and their k values are the disjoint even and odd index lists, yielding 9h-1 or 9h+1. If h=0 no triples are required.

For completeness, write x=O/n, y=p/n, z=x+y-1, Q=q/n=x+2y. Here 1-y<=x<=1, 0<=y<1, 0<=z<=1. A singleton is at most 2q, so its excess is at most n. Its deficit is at most n[Q^2-2Q+2(1-y)] (the smallest singleton weight exceeds 2(q-s)); convexity in x bounds this by the maximum of (1-y)^2 and 1-2y+4y^2, hence at most 3n. For a double group the signed discrepancy divided by n is 4(2x+3y-2)-Q^2. It increases with x and its endpoint values are -(1-y)^2 and -1+8y-4y^2, both in [-1,3]. For triples note 1+2z<=Q<=2+z. Thus Q^2-9z<=4-5z+z^2<=4-4z and 9z-Q^2<=5z-4z^2-1<=9/16. If h>=1 the deficit margin 4nz>=4 absorbs the rounding error 1; the excess bound also absorbs it for n>=4. This proves the claimed discrepancy.

## 2. Bounded signed path flow

The remaining weights form K=(L-q)/(2n) blocks of 2n consecutive odd weights. Opposite pairing in each block gives a common even contribution to each group; over all blocks this is E=(L^2-q^2)/n. Define integer z_i=(A_i-E-b_i)/2. Then sum z_i=0. Since the spread of A is at most n, |A_i-L^2/n|<=n, and the prefix discrepancy bound gives |z_i|<=5n/2.

Order the groups by repeatedly choosing an unused number of sign opposite to the current partial sum (either sign at zero, with zeros last). Such a choice exists when the sum is nonzero because the remaining numbers sum to its negative. Every partial sum S_j has magnitude at most max_i |z_i|: an opposite-sign addition either decreases its magnitude or crosses zero with magnitude bounded by the new addend. On each edge of this ordered path transfer |S_j| units, from right to left when S_j>0 and left to right when S_j<0. Net receipt at vertex j equals S_j-S_{j-1}=z_j. Split an edge transfer into at most C=ceil(5n/(2g)) chunks each of positive size <=g. For each chunk index and edge parity, the edges form a matching on the groups, so there are at most 2C matchings each of size <=floor(n/2). Unlike scale-by-scale rounding, this is a bounded number even as n grows.

## 3. Realizing mixed-gap matchings inside odd blocks

A block has low indices 0,...,n-1 and high indices in descending order, initially oppositely paired. Its slots each have the same sum. For donor and recipient requiring transfer 2a in actual odd weight, place donor in slot j, recipient in slot j+a, then swap their high entries. Donor loses 2a, recipient gains 2a. Different transfers with disjoint slots can be performed simultaneously.

For a matching with individual gaps 1<=a<=g, split it into batches of at most m=ceil((n-g)/4) transfers. Greedily assign slots. After k<m transfers, the 2k occupied slots forbid at most 4k choices of starting index j for the next pair of distance a. Since 4k<n-g<=n-a, some pair remains available. Unused slots receive the unused groups. A matching of size <=floor(n/2) splits into at most four batches because 4m>=n-g>=floor(n/2). Thus all corrections require at most 8C blocks. All other blocks may use the unchanged opposite pairing. The resulting exact labeled sums are b_i+E+2z_i=A_i, using every weight exactly once.

As q<=3n-2, L>=(3+16C)n gives K>=8C. For even n C=5; for odd n>=7 C=6; at n=5 C=7. This proves the near-balanced odd partition theorem.

## 4. Attaining the envelope

Use the proved upper bound M_n(T)<=U(n,T) from Agent 24's multispine envelope. Let k be a minimizing facility count and choose optimal consecutive cells with median roots for the k largest radii T-1,...,T-k. Their prefix lengths along the teeth are T-C_j, where C_j=min_{0<=i<k}(i+|p_i-j|) and sum C_j=D(n,k). The integer C_j form a 1-Lipschitz profile, so their spread is <=n-1. The prefixes are positive because T>=n and at least the radius T-1 reaches all roots.

Put m=U(n,T), L=T-k. We have m>=T at the thresholds here: k=1 gives H<=2T-1+floor(n^2/4), which is at most T^2 for T>=84n. Hence each remaining tail demand m-T+C_j is nonnegative. Their sum is
```
nm-nT+D(n,k)=L^2-e,  0<=e<n,
```
by definition of the floor in U. Add 1 to e distinct demands. The resulting target vector has sum L^2 and spread <=n. Apply the partition theorem to the remaining L radii, whose interval lengths are the first L odds. Since k<=n/3, the stated thresholds on T imply L>=(3+16C)n. On each tooth, the assigned interval lengths cover its tail consecutively (clip the final interval if needed). The usual ball-cover characterization then yields a burning sequence of length at most T. This establishes M_n(T)>=U(n,T) and equality.

## 5. Exact replay and scope

[Python replay](../sims/comb_constant_agent19.py) constructs every weight group, checks unique use of all indices and exact group sums, and checks all tooth-cover inequalities and exact facility costs. It uses no numerical optimization. Local execution checked 343,380 parity-prefix parameter choices for 4<=n<=100, 776 randomized near-balanced target vectors (fixed seed 19), and 80 envelope instances up to n=1000, with 74 successful constructions, including every tested ratio >=24. Six cases at T=16n were not solved by this particular construction; they do not prove nonattainment. The theorem is proved by the explicit estimates, not the finite replay.

This is a new extension of the repository's exact comb envelope and near-balanced odd allocation construction, not a new original conjecture count. Constant even/odd-sum subset constructions are classical (e.g. Enomoto–Kano; Fu–Hu); the contribution claimed here is the explicit parity-prefix and mixed-gap path-flow correction bound. No claim of optimal constants or exhaustive public novelty search.

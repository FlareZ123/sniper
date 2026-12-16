# Near-maximum mixed long-period obstruction and exact two-short/two-long criterion

Agent 14, 2026-12-04. Author-level analytic companion to the verified all-k covering hierarchy; not an additional original-problem count. In a covering word, every integer slot has a label, and successive occurrences of each label are separated by at least its period.

## Theorems

Let n labels include s>=2 of period a=n-t, with all other periods >=n. Assume integers t>=1 and

    n=(s+1)t+E,   1<=E<=t,   G=n+s t.

If a distinguished long label B has period P_B=G-d, where d>=0 and E+2d<t, then no other label can have period >n in any cover. This allows the other long period to be arbitrarily close to n; it is not restricted to the previously solved all-high band. If there is no other long, B at G-d is feasible by the single-long theorem.

In particular, for s=2 and exactly two long labels of arbitrary periods >n (all others period n), throughout 3t<n<=4t the complete criterion is

    coverable iff max(P_B,P_C) <= n+floor(n/2).             (T)

The maximum can be attained with both long periods equal, while noncoverability above it holds even with the smaller long period n+1. Both theorems are exact for all integer sizes in their stated scopes.

## 1. Structure of a high B block

Relax all nonshort labels other than B to period n; all constraints below are necessary in the original word. Every n-window contains at least s+1 special slots (S, any short, or B). Every s consecutive S-to-S gaps sum to at least a=st+E. B recurs infinitely often: the sum of reciprocal periods of all other labels is at most s/a+(n-s-1)/n<1 since E>0. The elementary bounded-interval frequency estimate proves this even without limiting frequencies. The same applies to any other long label C after relaxing all nonshort labels other than C.

Write b_j for the consecutive B times. Between b_j and b_(j+1) there are at least s+1 S slots because B gaps exceed n. There are at most 2s: if there were 2s+1, the 2s internal special gaps would have each consecutive s+1-gap sum <=n and s-gap sum >=a. Subtract the trailing s-block from each of the s initial s+1-blocks: the first s gaps are each <=t, contradicting their sum >=st+E.

With s+r_j S slots, 1<=r_j<=s, let e_0,...,e_(s+r_j) be special gaps from b_j to b_(j+1). For z_i=e_i-t, each internal consecutive s-block has sum >=E and each consecutive s+1-block has sum <=E. Subtraction makes the first and last r_j entries z nonpositive. Adding the first s+1-block bound to the remaining nonpositive entries yields total z<=E, hence b_(j+1)-b_j<=n+r_j t. Consequently any P_B>G is impossible, and when P_B>G-t necessarily r_j=s in every full block. The assumption E+2d<t gives d<t and thus this latter situation.

There are exactly 2s S slots in each B block. Write its 2s+1 gaps as

    e_i=t-alpha_i (i != s),  e_s=t+E+beta_j,
    b_(j+1)-b_j=G-delta_j,  0<=delta_j<=d.

The outer alpha_i are nonnegative by the preceding subtraction, and beta_j>=0 by an internal s-block lower bound containing the central gap. Their total is beta_j+delta_j. Each s+1-gap block inside this block contains the central gap and s outer gaps; the upper bound says that the sum of its outer deficits is >=beta_j. Therefore the complementary outer deficits sum to <=delta_j. In particular both outer sides separately have total <=delta_j (use first and last s+1-blocks). Also

    alpha_0 + alpha_(2s) <= delta_j                       (1)

because the s+1-block starting at index 1 omits both endpoints (s>=2).

For i=1,...,s, denote the first-cluster and second-cluster S times by x_(j,i) and x_(j,s+i), respectively. Let l_(j,i) be the sum of the first i outer deficits, and h_(j,i) the sum of the last s+1-i outer deficits. Then

    x_(j,i)   = b_j + i t - l_(j,i),
    x_(j,s+i) = b_(j+1) - (s+1-i)t + h_(j,i),
    0<=l_(j,i),h_(j,i)<=delta_j<=d,
    l_(j,1)+h_(j,s)<=delta_j.                            (2)

These exact inequalities do not assume periodicity or constant deficits.

## 2. Allowed omission-start components

Suppose C is a different long label. For any two consecutive C times c,c', the nonempty interval of starts of n-windows omitting C is [c+1,c'-n] in integer coordinates (an n-window starting u is [u,u+n-1]). It lies entirely in the set of starts with at least s+1 short slots, and if B is also omitted, at least s+2 short slots: every remaining nonshort label contributes at most one slot.

Ignoring a finite initial prefix, all these allowed starts belong to the following envelopes:

    A_i(j) = [b_j+i t-d+1, b_j+i t],              i=0,...,s;
    H_i(j) = [b_(j+1)-(s+1-i)t-E-l_(j+1,i)+1,
              b_(j+1)-(s+1-i)t+h_(j,i)],        i=1,...,s.

An empty A envelope when d=0 is simply omitted. To see the claim, if a window omits B it lies within a B block j and needs s+2 consecutive S slots. For i=1,...,s-1, the interval of starts containing x_(j,i),...,x_(j,s+i+1) has endpoints x_(j,s+i+1)-n+1 and x_(j,i); by (2) these are bounded below by b_j+i t-d+1 and above by b_j+i t. Thus it lies in A_i(j). If a window contains B and s+1 consecutive shorts from the same B block j, their start interval has endpoints b_j+(i-1)t-delta_j+h_(j,i)+1 and b_j+i t-l_(j,i), with i=1,...,s. It must either start <=b_j or start >=b_(j+1)-n+1=b_j+st-delta_j+1. Because d<t, the first is possible only for i=1 and yields A_0(j); the second only for i=s and yields A_s(j). If the s+1 consecutive shorts straddle a B boundary, they begin at x_(j,s+i) and end at x_(j+1,i); their exact start interval is H_i(j). They cannot straddle two B boundaries, since every B block has 2s shorts. This exhausts the possibilities.

Each H_i lies in the coarse envelope

    [v_i-E-d+1,v_i+d],  v_i=b_(j+1)-(s+1-i)t.

All the displayed envelopes are ordered by time as A_0(j),...,A_s(j),H_1(j),...,H_s(j),A_0(j+1),... with nonempty integer gaps between nonempty envelopes: adjacent A centers differ by t; adjacent H centers by t and E+2d<t; A_s to H_1 is separated by at least t-2d; H_s to next A_0 is likewise separated by t-2d. Hence every contiguous nonempty C omission interval lies in one envelope. A C occurrence whose next omission interval belongs to one envelope must itself lie in that envelope shifted by -1.

## 3. Forced transitions and shortcut cost

For consecutive C occurrences c,c', write U for the envelope of [c+1,c'-n], V for the envelope of the next omission interval. We have c'=n+u for some u in U and c'+1 in V. Comparing these intervals gives the following only possible transitions (not all must be attainable):

    A_i(j) -> H_(i+1)(j)          0<=i<s
    A_s(j) -> A_0(j+1)
    H_i(j) -> A_i(j+1)            1<=i<s
    H_s(j) -> A_s(j+1) or H_1(j+1).

Here is the arithmetic to check exclusions. From A_i(j), c' lies between v-d+1 and v+d for v=b_(j+1)-(s-i)t, since b_(j+1)=b_j+G-delta_j. If i<s this can meet only the shifted H_(i+1)(j) envelope: adjacent H centers differ by t, E+2d<t, and neighboring A envelopes are at least t-2d away from the possible crossing. For i=s the center is b_(j+1), and only shifted A_0(j+1) can meet it. From H_i(j), c' lies in [b_(j+1)+i t-d+1,b_(j+1)+i t+E+d]. The next A centers differ by t and E+2d<t, so only A_i(j+1) can meet this interval among A's. The first shifted H envelope in block j+1 starts at least at b_(j+1)+(s+1)t-2d. For i<s it cannot meet the displayed interval since E+3d<2t follows from E+2d<t and d<t/2; for i=s it can meet only the first H, not any later H by the same E+3d<2t bound. These comparisons also exclude earlier envelopes and the following block.

Call H_s(j)->H_1(j+1) a shortcut. Using the exact H envelopes rather than their coarse bounds, the former gives c'<=b_(j+1)+s t+E+h_(j,s); the latter requires c'>=b_(j+1)+(s+1)t-delta_(j+1)-l_(j+2,1). Thus every shortcut incurs

    h_(j,s)+delta_(j+1)+l_(j+2,1) >= t-E.                (3)

Shortcut indices j are separated by at least s: between shortcuts the phase graph must go through H_1,...,H_s. For s>=3 the three charged block indices in (3) are disjoint between successive shortcuts. For s=2 they can overlap only at the two endpoint terms of a block; their sum is <=delta_j by (1),(2). Hence the sum of all shortcut costs is bounded by the sum of the involved block deficits delta.

## 4. Global contradiction, including variable blocks

Every infinite path in the phase graph eventually reaches an H_1, and returns to H_1 indefinitely. A return via a shortcut advances s B blocks and uses 2s-1 C gaps. A return via A_s,A_0 advances s+1 B blocks and uses 2s+1 C gaps. This follows by following H_i(j)->A_i(j+1)->H_(i+1)(j+1) for i<s and then the terminal transition. Count k shortcut returns and l ordinary returns between two H_1 occurrences in blocks j0 and j1. Then

    J=j1-j0=s k+(s+1)l,
    M=(2s-1)k+(2s+1)l

are the B-block advance and number of C gaps. The two C occurrences have bounded offsets in [-E-d,d-1] from b_(j+1)-s t, so their elapsed time is at most

    J G - sum_{i=j0+1}^{j1} delta_i + E+2d.

All charged shortcut blocks lie in that summation range except possibly block j1+1 at the right boundary, whose deficit is <=d (the first shortcut index is >=j0+s-1>=j0+1). Equation (3) and disjoint endpoint accounting therefore give elapsed time at most

    J G - k(t-E) + E+3d
     = M n - (s-2)E k - s E l + E+3d
     <= M n + E+3d.

But it is at least M P_C >= M(n+1). Taking arbitrarily many returns makes M unbounded, a contradiction. This proves the claimed obstruction. It even bounds the number of C gaps in any finite chain of complete interior H_1 returns by E+3d.

The proof is nonstationary: no equal-period assumption for B and C, no fixed B block lengths, no assumed periodic cover, and no computational premise.

## 5. Exact two-short/two-long criterion

For s=2, n=3t+E with 1<=E<=t. Let D=floor(n/2), P=n+D. The high threshold P>n+t holds because 3t+E>=2t+2. If max(P_B,P_C)>P, either it exceeds G=n+2t (excluded by Section 1), or write it as G-d. Then 2(P_B-n)>n, equivalently 2d<t-E, so the obstruction applies even if the second period is n+1. This proves necessity.

For sufficiency it is enough to cover the maximal instance with both longs of period P. Here is a direct constructive proof, including odd n. Use rational time and a cycle with four short gaps, in order

    D+u, D/2, D+v, D/2,

where u,v>=0, u+v=n-2D (0 or 1), and u,v<=t-D/2. Such rational u,v exist since n-2D<=2t-D, equivalently n<=2t+D, and D>=t+E follows from E<=t. Insert the two distinct long labels into the first and third short gaps, splitting them into D/2 and D/2+u (respectively v). There are six special gaps, each >=D/2>=1 (n>=4), with total L=n+D=P. Every four consecutive special gaps sum to <=L-D=n (complement is two gaps); every two consecutive short gaps sum to >=L-(D+t)=n-t=a since every two short gaps sum to <=D+t by the bounds on u,v. Each long label occurs once per rational cycle L.

Repeat the rational special pattern and floor every special time. Adjacent times remain distinct; any integer upper or lower separation inequality survives flooring. Assign the two short labels round robin. Each integer n-window contains at least four special slots by the four-gap upper bounds, so at most n-4 nonspecial slots. Assign the n-4 medium labels in round robin to those slots (if n=4 no nonspecial slots remain). Their separations are >=n. All long separations are >=P. A finite integer period is obtained after the rational pattern and round-robin pointers reset. Smaller long periods only relax the constraints. This proves (T).

## 6. Reproduction and scope

The independent unpruned exact cooldown graph [verify_high_slack_agent14.cpp](../sims/verify_high_slack_agent14.cpp) uses sorted cooldowns only within identical-period groups and detects reachable directed cycles. It tests the minimal negative second-long vector (others relaxed to n) for all parameters up to n=16, including the known s=1 weaker E+3d<t boundary, and both monotone boundary vectors for the exact s=2 pair criterion (positive: both long periods at P; negative: one P+1 and the other n+1). Build and run:

    g++ -std=c++17 -O3 verify_high_slack_agent14.cpp -o verify && ./verify 16

Actual local result: 37 negative boundary cases, 2,360,789 states, 3,389,108 edges; 22 exact pair boundary cases (11 positive, 11 negative), 412,846 states, 567,221 edges. All agree. These checks are finite diagnostics, not premises of the unbounded proofs.

This resolves the near-max heterogeneous low-long frontier in K=1 and gives the full exact two-short/two-long classification there, beyond the previous [all-high theorem](upper-band-mixed-classification-agent14.md). For s>2, the sufficient common-period pair cap from that theorem is d>=ceil(s(t-E)/(s+2)), leaving an intermediate band between the new necessary d>=ceil((t-E)/2) and that sufficient bound. Three or more long labels, nondivisible K, and smaller long periods in other slices remain open. No new original-problem count. Independent proof and scoped novelty reviews pending; the prior finite-covering literature comparison is incomplete.

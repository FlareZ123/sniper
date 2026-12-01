# Quadratic transient for every rectangular distance-four packing strip

Agent 15, 2026-12-01. Strengthening of [parity compression and the cubic transient](parity-and-polynomial-tail-agent15.md). Candidate general analytic partial solution; independent review and comprehensive priority assessment pending.

Write P(w,n)=P_4(w,n), the largest set of grid vertices with Manhattan distances at least four. The periods p and gains d below are unchanged, but their thresholds improve from O(w^3) to O(w^2).

**Theorem.** For every positive integer a:
- If w=2a, P(w,n+2a+1)=P(w,n)+a(a+1)/2 for all n>=10a^2+7a+1.
- If w=2a-1, put p=2, d=a/2 when a is even, and p=4, d=a when a is odd. Then P(w,n+p)=P(w,n)+d for all n>=2a(a+1)+2.

The proof is analytic for all widths. In particular it reduces the finite range needed to obtain an exact all-length formula at any specified width. It does not assert that the periodic-strip restriction baseline is always exact beyond this threshold, or solve the unrestricted finite rectangle problem.

## 1. Common setup

By the parity compression theorem, choose an optimum supported on one checkerboard parity. We use its column masks C_j, with ghost columns C_-1=C_n=empty, and rows 0,...,w-1. Within one column centers are separated in row coordinate by at least 4; in adjacent columns by at least 3; and columns at distance 2 cannot share a selected row. These conditions suffice for a legal monochromatic packing (the distance-3-column obstruction is excluded by parity). Equivalently, every opposite-parity grid vertex has at most one neighboring center.

At even width 2a put L=2a+1 and D=a(a+1)/2. Give rows weights v_(2j)=a-j, v_(2j+1)=j+1, 0<=j<a, with v_-1=v_w=0. Thus v_(i-1)+2v_i+v_(i+1)=L, and either parity of rows has total weight D. Count opposite-parity vertices in columns -1,...,n; every center covers exactly L weight, without overlap. If W_all is total uncovered weight (holes),
W_all=(n+2)D-L P(w,n).
The known explicit perfect infinite strip pattern has period L up to row reflection, D centers per L columns, and therefore P(w,n)>=nD/L by averaging its translates. Consequently W_all<=2D=a(a+1) for an optimum.

## 2. Even widths: encode states by a rotating binary word

Take the sequence of n+1 states of two successive column masks (C_c,C_(c+1)), c=-1,...,n-1. Canonicalize each by row reflection if necessary, so the first mask A uses even rows and the second B odd rows. Reflection exchanges parity at even width. If a legal extension in the current orientation adds even-row mask C, the next canonical state is (R(B),R(C)), where R(i)=w-1-i. Each such transition accounts for the opposite-parity vertices (even rows) in the middle column and counts |B| centers there. These n transitions account for every actual column. Conversely a legal canonical path with first mask of its initial state empty and second mask of its final state empty reconstructs a monochromatic packing by alternating the reflections. This remains true if its length changes by an odd number.

The row union of A and B has all gaps >=3. Define p_i for 0<=i<=w by p_i=1 if row i-1 or i is selected in the union, with outside rows empty. Every center contributes a distinct pair of adjacent ones to p, and these pairs are separated by at least one zero. Thus p recovers the row union and the canonical state. Put z_i=p_i XOR (i mod 2). The number of ones of z is a: its initial alternating word for the empty state has a ones, and each disjoint pair of selected rows' indicators toggles exactly one even and one odd position, preserving this count.

For the next pair (B,C) before canonical reflection let q be the corresponding p-word. Write h_i=1 if opposite vertex at even row i in the middle column is a hole, and zero otherwise. The four possible neighbors group as two alternative sums:
q_i=1-p_(i+1)-h_i, q_(i+1)=1-p_i-h_i, for i=0,2,...,w-2.
Indeed these are just the four-neighbor equation; the pairs partition indices 0,...,w-1. Also q_w=p_w (the bottom odd row of B). The next canonical p-word is the reversal of q.

Define a permutation pi on 0,...,w by pi(0)=w, pi(j)=(w-j) XOR 1 for j>0. It is the single cycle with order gamma:
gamma(0)=0,
gamma(2j+1)=w-2j and gamma(2j+2)=2j+1, 0<=j<a.
Use cyclic coordinates y_k=z_(gamma(k)), with k modulo L. If all h_i=0 the next word is precisely y'_k=y_(k+1), since pi reverses index parity except at 0. For a hole in row i=2j, put t=a-j (its positive weight). Then p_i=p_(i+1)=0, and, relative to the zero-hole rotation, the hole changes the next bits at indices +2t and -2t from (0,1) to (1,0) modulo L. To check the indices: the affected reflected p positions are w-2j and w-2j-1; their cyclic indices are 2j+1=L-2t and 2t respectively. Different holes act on disjoint pairs, since the reflected pairs of p positions are disjoint. Thus each transition is a rotation followed by disjoint swaps, each inserting a one at index 2t, deleting a one at index L-2t, and costing t uncovered weight.

## 3. Bad-pair lifetimes bound all noncritical visits

In a cyclic word y call k a bad-pair start if y_k=y_(k+2)=1, and call the state critical if it has no bad pair. Every legal state forbids starts 0 and L-1:
- p_0=1 implies p_1=1, hence y_0=1 implies y_2=0.
- p_w=1 implies p_(w-1)=1, hence y_1=1 implies y_(L-1)=0.
Therefore every bad pair in a legal state starts at an integer k in [1,L-2].

The critical words have a ones and no two at cyclic distance two. Since step 2 generates the cyclic group of order L, these are maximum independent sets of an odd cycle. They have one gap of length 3, all others length 2, in step-2 order, and there are exactly L, all rotations of each other. All L are legal and their zero-hole rotation forms a legal cycle: the known perfect bi-infinite strip packing has zero-hole transitions, so its y-word rotates through all shifts; the prohibitions at starts 0,L-1 imply it has no bad pair. The orbit has length L since gcd(a,L)=1. This realizes every critical word.

Now follow any finite legal path. Track each bad pair forward by rotation (start k becomes k-1) while both endpoint bits stay one. If it persists it can occupy at most k states from its birth, because start 0 is prohibited. A new bad pair not continued from the preceding state must contain a newly inserted one in a hole swap. A hole of weight t inserts at cyclic index 2t, and can create at most two such pairs, with starts 2t or 2t-2. These indices lie in [0,L-1], and a legal birth has start in [1,L-2], so the lifetime of each is at most 2t. Even if two holes create the same pair, charging both only overcounts. There are at most a initial bad pairs, with lifetime <=L-2 each.

Hence the sum of the numbers of bad pairs over all states along the path is bounded by
a(L-2)+4 W,
where W is the sum of the transition hole weights. In particular the number of noncritical state visits is bounded by this expression. For an optimal finite rectangle W<=W_all<=2D, giving the explicit bound
B = a(L-2)+8D = 6a^2+3a.
This is a bound for the entire path, not separately for each excursion between critical states. It replaces the former need to find a hole-free interval via the minimum row weight.

## 4. Insertion and deletion of a critical cycle

For any mask X let U(X) be its row weight, and put phi(A,B)=U(B)-U(A). Reflection preserves U. For a transition S=(A,B) to S'=(R(B),R(C)), the cost H of its middle-column holes is
H=D-L|B|+phi(S)-phi(S').
In fact each even-row vertex is covered at most once; the weighted coverage is U(A)+U(C)+sum_(i in B)(v_(i-1)+v_(i+1))=U(A)+U(C)+L|B|-2U(B). This proves the identity, including boundary rows. Summing along a path telescopes the potentials. A zero-hole critical cycle of length L therefore has exactly D centers. Two paths of equal length with the same endpoint states have a center-count difference exactly minus their cost difference divided by L.

An optimum of length n with n+1>B contains a critical state. Insert one full zero-hole cycle at that state; this retains the initial/final empty ghost masks, and the canonical reconstruction reflects the suffix as necessary. This proves P(w,n+L)>=P(w,n)+D.

For deletion, suppose an optimum of length m has m+1>B+L^2. More than L^2 of its state visits are critical. Among them two have the same critical state and the same time index modulo L. The intervening positive-length path has length divisible by L and identical endpoints. Replace it by that many zero-hole cycle steps. If its original cost were positive, the telescoping identity would strictly improve the optimum with unchanged length. Hence its original cost is zero, every transition is a zero-hole rotation, and one full L-step cycle can be deleted without changing either endpoint of the remaining path. The packing count decreases by exactly D. This proves P(w,m-L)>=P(w,m)-D.

Taking n>=B+L^2=10a^2+7a+1 ensures both required insertion at n and deletion at m=n+L, giving the first theorem. It covers a=1 as well; in that case every legal state is critical.

## 5. Odd widths: a discrete wave inequality

Let w=2a-1, a>=2. For odd n the aligned rectangle theorem already gives P(w,n)=ceil(a(n+1)/4), so only even n=2b needs treatment. Choose a monochromatic optimum with parity epsilon in {0,1}. Let E_j(s) be the indicator for a center at row 2j, column 2s+epsilon (0<=j<a), and O_j(s) for row 2j+1, column 2s+1+epsilon (0<=j<a-1). Set all centers outside the board to zero, and O_-1=O_(a-1)=0. The even-row opposite-parity holes are
E_j(s)+E_j(s+1)+O_(j-1)(s)+O_j(s)=1-h_j(s).
An odd-row opposite-parity vertex gives
O_j(s-1)+O_j(s)+E_j(s)+E_(j+1)(s)<=1.
Add this inequality at s and s+1 and substitute the two even-row equations at s. The result is
O_j(s-1)+O_j(s+1)<=O_(j-1)(s)+O_(j+1)(s)+h_j(s)+h_(j+1)(s).

There are b+1 opposite-parity positions per even row in the enlarged interval [-1,n]; each center covers exactly two such positions (horizontal for even rows, vertical for odd rows). No overlap is possible. The total number of these holes is
H=a(b+1)-2P(w,2b)<=a,
using the aligned lower bound P(w,2b)>=P(w,2b-1)=ceil(ab/2).

There are b-1 columns of the form 2s+1+epsilon with both adjacent columns inside the rectangle. At most H of their indices have any h_j(s)=1. If b-1>=a(a+1), some consecutive interval J of a such indices has no holes at all: otherwise at most a(H+1)-1 indices could be present. We show that J forces an exactly tight checkerboard block, even though no assumption has been made about odd-row centers.

Take the positive eigenvector v_j=sin(pi(j+1)/a), 0<=j<a-1, of the path adjacency matrix, with exterior zero entries and eigenvalue lambda=2cos(pi/a). Put F(s)=sum_j v_j O_j(s)>=0. Summing the wave inequality against v gives
F(s-1)+F(s+1)<=lambda F(s), s in J.
Write J={s0,...,s0+a-1}. Multiply these inequalities by u_l=sin(pi(l+1)/(a+1)), 0<=l<a, and sum. The left side is
lambda' sum_l u_l F(s0+l)+u_0 F(s0-1)+u_(a-1)F(s0+a),
with lambda'=2cos(pi/(a+1))>lambda. Every term is nonnegative, so F=0 on J and on its two neighboring indices. Positivity of v implies that all the corresponding O_j vanish.

The even-row equations now say E_j(s)+E_j(s+1)=1 for s in J. Adjacent even rows cannot both have a center in the same column, and the two-column alternation forces their phases to be opposite: add the two inequalities E_j(s)+E_(j+1)(s)<=1 at s and s+1; the sum is 2. Thus the physical interval from column 2s0+epsilon to column 2(s0+a)+epsilon, of length 2a+1 and entirely inside the board, is a restriction of the tight coarse checkerboard with only even-row centers.

For a even this pattern has period 2 up to row reflection, gain a/2; for a odd it has period 4, gain a. Since 2a+1>=p+2, there are two consecutive-column states within the block at distance p, related by that reflection (or identity). Insert or delete the p-column segment and transform the suffix by the indicated isometry, retaining legality across the join because the two-column states match. This preserves the global parity (p even and row reflection preserves parity at odd width). The segment contains exactly d centers. Insertion in an optimum at n and deletion at n+p prove the recurrence when n>=2a(a+1)+2 and n even. For n odd the aligned formula has exactly the same gain; for a=1 the single-row formula ceil(n/4) is immediate. This proves the second theorem.

## 6. Exact regression and scope

The [independent finite regression](../sims/quadratic-transient-check-agent15.py) enumerates every two-column state and every legal transition for even widths 2,...,20. It checks the cyclic encoding, exact number of critical states, endpoint prohibitions, each hole swap including simultaneous holes, the bad-pair birth charge, and the telescoping weight identity. All checks passed:
| w | states | legal transitions | critical states |
|---:|---:|---:|---:|
|2|3|4|3|
|4|6|11|5|
|6|13|31|7|
|8|28|88|9|
|10|60|249|11|
|12|129|705|13|
|14|277|1996|15|
|16|595|5651|17|
|18|1278|15999|19|
|20|2745|45296|21|

The theorem does not depend on these finite tests. The old cubic-threshold argument and the exact computed width-specific corrections remain valid; this proof strengthens only the uniform transient. The earlier reference, Fisher–Kellner 1994, supplied exact finite formulas through width 18; the new bound is not claimed to be a fully checked historical novelty beyond the previous scoped source assessment. Exact all finite rectangles remain unresolved. No verified-count increment.

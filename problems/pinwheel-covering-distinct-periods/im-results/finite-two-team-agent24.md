# Exact finite horizons for two-period covering and a density-respecting finite variant

Agent24, 4 December 2026. Candidate companion theorem. No new count for Jalan's original conjecture.

## 1. Problem and theorem

Let F(A) be the longest coverable finite consecutive interval for a multiset of individually labelled agents, with F=infinity when arbitrarily long intervals exist. Suppose there are x agents of period a and y of period b, 1<=a<=b, with positive counts; within each label the gaps must be at least its period. Let g=gcd(a,b), D=x/a+y/b, and Delta=ab-bx-ay.

**Theorem A.** If D>=1, F=infinity. If D<1, then

    F <= a+b-g-1,

with equality if and only if Delta=g. There is an explicit finite word attaining equality, specified below. In particular all profiles with a fixed pair of periods and maximal possible run length are classified by a linear Diophantine equation. More generally the exact F can be computed with O(a^3 log(a+1)) integer arithmetic operations and O(a) working integers, independent of the magnitude of the larger period b except for O(log(a+b))-bit arithmetic. This applies also to the binary-encoded multiplicities.

The infinite part is the known two-team density theorem (Jalan, arXiv:2612.00099v1); for completeness a balanced binary word of slope x/a gives at most x A-symbols in each a-window and at most y B-symbols in each b-window when x/a+y/b>=1. If x>=a or y>=b the corresponding team alone suffices. For a=b the finite result is just F=x+y<a.

## 2. Team constraints and the sharp upper bound

A binary team word is realizable by individual labels iff every interval of length at most a contains at most x A-symbols and every interval of length at most b contains at most y B-symbols. Necessity is obvious from separation; sufficiency is round-robin assignment of each team's occurrences to its labels, since occurrences x apart in the A-subsequence have time gap at least a, and similarly for B.

For a word of length n>=b, let H_i count A-symbols in its first i positions, 0<=i<=n. The constraints are exactly the integer difference inequalities

    H_(i+1)-H_i <= 1,   H_i-H_(i+1) <= 0,
    H_(i+a)-H_i <= x,   H_i-H_(i+b) <= -c,   c=b-y,

whenever the indices exist. Checking full windows suffices because every shorter interval is contained in one. Each inequality H_v-H_u<=w corresponds to a directed edge u->v of weight w. Existence of an integer potential is equivalent to absence of a negative directed cycle: shortest paths from an added source with zero edges give integer potentials, which can be translated to H_0=0. The unit edges make all increments 0 or 1.

Set L=a+b-g. On vertices 0,g,...,L take successor v+a if it is <=L and v-b otherwise. This is addition by a modulo a+b, traversing each multiple of g once. The cycle has b/g forward a-edges and a/g backward b-edges. Its weight is (bx-ac)/g=-Delta/g<0. Hence no word of length L exists and F<=L-1.

If a does not divide b, then a-g>=1 and L-1>=b. In the cycle, the two edges through the highest vertex L are b-g -> L -> a-g. Delete L and replace that two-edge segment by

    b-g -> b-g-1 -> L-1 -> a-g-1 -> a-g.

These are a backwards unit, forward a-edge, backward b-edge, and forward unit, with combined cost x-c+1. Every vertex is in [0,L-1]. The resulting closed walk has cost -Delta/g+1. If Delta>=2g it is negative, so F<=L-2. Since Delta is a positive integer multiple of g, equality requires Delta=g. If a divides b, then L=b. In length b-1 the A-capacity is at most (b/a)x, while B can appear at most y times, giving total <=b-2 whenever Delta>=2a. This also handles equal periods.

## 3. Explicit equality words, including gcd>1

Suppose Delta=g. Write a=g A, b=g B, x=t A+x0 with 0<=x0<A. Set c0=b-y-t B. Then A*c0-B*x0=1; 0<=t<=g-1, and gcd(A,B)=1. If A>1, 0<x0<A and 0<c0<B. Let ell=A+B, m=x0+c0, j=A-1. Thus A*m=ell*x0+1 and B*m=ell*c0-1, and gcd(m,ell)=1.

Use the binary mechanical word w_i=floor((i-j+1)m/ell)-floor((i-j)m/ell), 0<=i<ell-2. For an A-window the number of ones is x0 except for a bad start with phase (i-j)m == -1 mod ell, i == -1 mod ell. A B-window has c0 ones except for a bad start at i == j mod ell, where it has c0-1. Allowed A-window starts lie in [0,B-2], allowed B-window starts in [0,A-2]. Neither bad start occurs. Therefore the word of length ell-2 meets A-window count <=x0 and B-window count >=c0 (and all shorter corresponding bounds by extension). If A=1, x0=0, c0=1, and the same word is simply B-1 zeros, valid for the truncated capacities.

Interleave g residue lanes. Use t constant-one lanes, g-t-1 constant-zero lanes, and the last residue g-1 as the mixed lane w. Take the first g*(ell-1)-1 positions, starting with residue 0. Every constant lane has ell-1 positions and the mixed lane has ell-2 positions. Any original full a-window comprises A consecutive positions in every lane, with <=t A+x0=x ones. Every b-window similarly has >=t B+c0=b-y ones. When a divides b (A=1) the whole word has b-1 positions and the total number of zeros is exactly y, while a-window constraints still hold when such windows exist. For a=b, ell=2, all lanes but the omitted last residue occur once, giving x ones and y zeros. This yields a valid word of length g*(ell-1)-1=a+b-g-1. Together with Section 2, equality is proved.

For a<b with A>1 the equation A*c0-B*x0=1 gives one residue x0 in [1,A-1], so exactly g positive-count profiles attain the bound (t=0,...,g-1). For A=1, x0=0,c0=1 and t=1,...,g-1 gives exactly g-1 positive-count profiles (if g=1 none). When a=b, x+y=a-1, with a-2 positive-count profiles.

## 4. Exact algorithm with complexity controlled by the smaller period

Write

    U(d)=floor(d/a)*x+min(x,d mod a).

For length n<b, the B-team can use each label at most once. The maximum possible A-count is U(n): partition into full a-windows and one shorter remainder for the bound, and repeat x ones followed by a-x zeros for attainment. Thus n is feasible iff n-U(n)<=y. For y=q(a-x)+r with 0<=r<a-x, the largest n satisfying this inequality is n0=q*a+x+r. If n0<b then F=n0. Otherwise length b is feasible by the same construction (total B count <=y).

Now only consider b<=n<=a+b-g-1. Put r=n-b<a. In the difference graph in Section 2 temporarily remove all backward b-edges. The remaining graph has only nonnegative weights. For any vertices u<=v its shortest path weight from u to v is precisely U(v-u). To prove the lower bound, a walk with k forward a-edges and j forward unit edges needs k*a+j>=v-u, costs k*x+j, and minimizing this elementary inequality gives U(v-u) (as 0<x<a). For attainment, take floor((v-u)/a) forward a-edges, then either unit edges for the remainder or one more a-edge with free backward unit movement. The last a-edge can always be placed within [0,n]: if the current vertex s is short of v by h<a, go backwards to max(0,v-a)<=s, take the a-edge, then go backwards if necessary to v. This is legitimate since n>=a. Distances backwards are zero.

Each backward b-edge is b+j -> j, 0<=j<=r, with weight -c. Compress the graph to vertices 0,...,r, with complete directed edges

    i -> j    weight U(b+j-i)-c.

Every negative closed walk in the original graph uses at least one backward b-edge; between successive such edges its cost is at least the corresponding shortest-path weight. Thus it projects to a negative closed walk in the compressed graph. Conversely every compressed edge lifts to a shortest path followed by its backward b-edge, so a negative compressed walk lifts. This proves equivalence of negative cycles, not merely a sufficient condition.

Feasibility of n therefore needs only Bellman-Ford on at most a-g vertices, O(a^3) arithmetic and O(a) space if each weight is computed from its displacement or from a linear-size table. Starting all distances at zero is equivalent to the added source. A strict improvement on iteration r+1 occurs iff there is a negative cycle. Binary search over the <=a candidate lengths finds the exact F in O(a^3 log(a+1)) operations. Edge weights have magnitude O(a+b); shortest path sums through O(a) iterations have O(log(a+b)) bits. The algorithm is pseudo-polynomial in the smaller period, not claimed polynomial in its bit length. Its runtime does not scale with the larger period. If a team is absent the result is elementary; for two positive equal-period teams use the direct same-period rule.

## 5. Consequences and source scope

For a mixed-radix one-hole prefix of factor L and a residual of at most two compressed types, the preceding [exact quotient](finite-quotient-bands-agent24.md) now gives the entire exact finite horizon, not just its infinite decision. For the unique later-band maximum in that theorem the residual (3,1),(5,3) has Delta=1, hence F_res=6, and the original maximal run is exactly 7N-1 where N=2^(k-2).

Kanellopoulos, [Finite Pinwheel Covering](https://arxiv.org/html/2607.28574v1) (arXiv:2607.28574v1, ISAAC 2026 DOI 10.4230/LIPIcs.ISAAC.2026.45), studies an equal-quota problem: every label must occur exactly k times. Section 6 asks for an alternative finite covering version respecting the infinite upper density threshold. The unrestricted finite-run variant is different from equal-quota k-Visits. For target horizon H>=1, let alpha_H be the maximum density of a multiset failing to cover H consecutive slots (allow the empty multiset). This maximum exists: H distinct agents always cover H slots; periods greater than H can be reduced to H without changing finite feasibility and with nondecreasing density. Thus only multisets of <=H-1 agents with periods <=H need be tested. The threshold is strictly sufficient above alpha_H, and at alpha_H it is attained by a failure.

By monotonicity in H and the known infinite theorem of Kawamura-Kobayashi (ESA 2026, DOI 10.4230/LIPIcs.ESA.2026.83), alpha_H is nondecreasing and strictly below alpha_inf=sum_{j>=0}1/(2^j+1). For t=floor(log2 H), the dyadic prefix (2,3,5,...,2^(t-1)+1) has F=2^t-1<H by the quotient theorem. Thus alpha_H>=sum_{j=0}^{t-1}1/(2^j+1), giving the explicit rate

    0 < alpha_inf-alpha_H <= sum_{j>=t}1/(2^j+1) < 4/H.

With at most k>=2 distinct periods, the finite-horizon threshold similarly converges to the verified sharp delta_k. For L=2^(k-1), H>=2L, m=floor(H/L)-1, the dyadic prefix and m labels of period L*m+1 have F=L*(m+1)-1<H. Their density is delta_k-1/(L*(L*m+1)), an explicit O(1/H) convergence rate at fixed k. This answers the source's alternative-version direction in a concrete, density-respecting sense, not its disconnection question, nor a separately numbered original conjecture. The exact two-team bound is a distinct new theorem about unrestricted runs.

## 6. Reproduction and status

[Independent suffix-state and compressed graph comparison](../sims/finite_two_team_agent24.py), Python standard library, run locally on 4 December: PASS 2,204 finite profiles with both periods <=14 (including same-period profiles), 193 explicit equality words checked, and 1,000 additional integer computations with larger period near 10^18 and smaller period <=49. The finite comparison uses an exponential but independent suffix automaton; large-period checks exercise the compressed algorithm's bounds and equality classification. The proofs above are analytic, not dependent on sampling. Scoped literature search (Jalan, Kanellopoulos and Kawamura-Kobayashi) located the infinite two-team theorem and equal-quota finite algorithms, not this exact unrestricted finite-run bound, equality characterization or compressed algorithm. Priority/review pending; no additional original-solution count.

# Local root-deletion feedback: exact geodesic maximizers at n=46 and 48..60

Director, 2026-12-10. **Author-level partial theorem.** For every integer n=46 or 48<=n<=60, the unique maximizer among finite simple connected n-vertex graphs is the canonical independent-layer path (up to isomorphism). It is bipartite, so this also classifies the bipartite maximizers. Combined with the preceding continuation, the remaining literal P15 orders are 15..45 and 47 (small bipartite orders <=14 already classified at author level). In particular, n=47 is NOT certified by this proof. No P15 full-original count; independent review and external-priority clearance remain pending.

Source: Knor–Sedlar–Škrekovski–Zhang, *Counting Geodesic Paths in Graphs*, [published §4 Problem 15](https://link.springer.com/article/10.1007/s00009-026-03159-3), DOI 10.1007/s00009-026-03159-3. Count all unordered shortest paths, including singletons. Canonical layer widths are (1,2,3^k,2,1) for n=3k+6, (1,2,2,3^k,2,2,1) for n=3k+10, and (1,2,3^k,2,2,1) for n=3k+8.

## 1. Inputs and credit

We use the earlier exact [directional feedback proof](https://github.com/FlareZ123/sniper/blob/9aee0b759d7d355d61d7911fd22b6dd834211616/problems/geodesic-subpath-extremal/im-results/directional-feedback-director.md), blob 60b548bdfc3877a1ca7c92823e92c177c38c19e3, including the Critic complete-cut ideal/nonideal argument, the exact largest and second-largest prefix recurrences, the two-arm metric regions, and the two-coordinate suffix envelope. These are mathematical dependencies, not new results here. For a composition w set f(empty)=1, f(a::w)=1+a f(w); F(m) is the largest f over compositions of m, and P(m)=max_i F(i)F(m-i), 0<=i<=m. Both are nondecreasing. Let U(m) be a certified universal graph score upper bound, and K>=L_n the trial score, L_n the canonical score. A putative counterexample has score >=K and is noncanonical when K=L_n. An exact finite certificate bounds all such graphs, not just a sampled graph family.

While this calculation was running, Agent34 independently published [retained-twin feedback](https://github.com/FlareZ123/sniper/blob/f0697274df957da52938e18bc39632512baa7cbd/problems/geodesic-subpath-extremal/im-results/twin-feedback-agent34.md) (60..64) and [integer-refined induction](https://github.com/FlareZ123/sniper/blob/2412574f5034c65ddbeccddf85e93c3c4f40/problems/geodesic-subpath-extremal/im-results/twin-bisection-agent34.md) (55,57..59). The retained-twin idea below overlaps that work; do not count these overlapping orders as additional swarm progress. The genuinely distinct improvement here is the local root-deletion certificate (Sections 3–5), settling 46,48..54,56 beyond the concurrent A34 results.

## 2. Retained-twin cut bound

In a complete BFS cut let X have s vertices and boundary A of size a, Y have t=n-s vertices and boundary B of size b. Write alpha,beta for the two exact rooted arm sums (crossing score alpha*beta), each at least its boundary width. As in the previous proof, alpha<=a F(s-a), with a strictly smaller explicit bound if its side is nonideal, and similarly for beta.

Every shortest path with endpoints in X either stays in X or makes exactly one excursion of length two via one vertex in B; no other vertex of B and no vertex deeper in Y occurs. This follows because A pairs have distance at most two and complete adjacency across the cut prevents a longer excursion. Let q0 be the number of the former paths and q1 the number of the latter per boundary vertex. Thus Q_X=q0+b q1, q0<=U(s), q1<=Q=C(a,2)P(s-a) by disjoint arms. These quantities depend only on X and the complete-cut boundary, not on the number of opposite twins, as long as it is positive.

For any integer 1<=r<=b, replace Y by r independent new vertices adjacent to every vertex of A. The resulting graph has s+r vertices; the X-X shortest paths count q0+r q1, because distances on X and the excursions via a single opposite twin are unchanged. The paths with one endpoint a twin and the other in X count exactly r alpha (a shortest path from a twin to x enters A once and then follows a shortest path from A to x). Twin singletons and twin-pair paths count r+a C(r,2). Hence

    Q_X <= U(s+r)-r alpha-r-a C(r,2)+(b-r)Q.

At r=0 this same formula is the valid independent bound U(s)+bQ. The right side at all r may be minimized. Symmetrically define bounds for Q_Y for 0<=l<=a. The total score alpha*beta+Q_X+Q_Y is bounded by the minimum of the expressions obtained by any such r,l and by any of the earlier direct bounds (including the sharper ideal-side bound). Every expression in this minimum is coordinatewise nondecreasing on alpha>=a, beta>=b: the nonconstant part is alpha*beta-r alpha-l beta, where r<=b and l<=a, with r or l zero for a direct bound. Consequently we may substitute the appropriate exact integer arm upper bounds into the combined expression, not claim that a negative-slope individual side bound is monotone. The program precomputes the running minimum over r for each s,a,arm upper value. The original complete-cut proof then excludes the cut if all the nonideal cases lie below K and the both-ideal cases have been checked. The extra U(s+b) side bound follows from the earlier directional common-neighbor lemma; subtracting only b+C(b,2) in the weaker auxiliary expression is also valid. At s+r=n use the already valid pretrial U(n), never the desired conclusion.

## 3. New necessary local root-deletion inequality

Fix ANY vertex v of a putative counterexample. Let R(v) include all paths with v as an endpoint, including its singleton. Let I(v) count paths containing v internally. Removing v leaves every geodesic that avoids it geodesic, so

    R(v)+I(v) >= K-U(n-1).                         (1)

Let L1=N(v) have a vertices and L2 have b vertices. Any shortest path starting at v uses consecutive BFS layers (even in a nonbipartite graph). The first transition is a zero-one a-by-b matrix with each column nonempty. For an unordered pair of distinct rows x,y, define c=number of common columns, u=number adjacent to x but not y, w=number adjacent to y but not x.

A geodesic containing the segment x-v-y extends on its x side only into the metric region dist(x,z)=dist(v,z)-1 and dist(y,z)=dist(v,z)+1, and conversely on the y side. This follows by considering the two subpaths from z to x and y. The two regions are disjoint, and exclude all of L1 except the arm's own starting vertex. In L2 the x arm can use only its u exclusive columns; the y arm only its w exclusive columns. In particular every one of the c common L2 vertices is excluded. Thus the usual prefix budget gives an upper bound P(n-1-a-c) for the product of the two rooted arm counts.

There is a stronger bound. In the x arm, the first layer after x has at most u vertices. If i vertices of its region lie at distance >=3 from v, its arm count is at most 1+u F(i), by summing products of successive region-layer widths (allowing all joins only increases the count). Likewise the y arm has at most 1+w F(j). Since regions are disjoint, i+j<=m=n-1-a-b. Monotonicity permits replacing the inequality by equality. Hence the number of internal geodesics with the specified pair is at most

    J(u,w,c) = min( P(n-1-a-c),
                    max_{0<=i<=m}(1+u F(i))(1+w F(m-i)) ).       (2)

The bound includes the possibility of stopping an arm immediately, including when u or w is zero. It applies without any bipartite hypothesis. Summing (2) over the C(a,2) unordered pairs bounds I(v), since each internal geodesic has a unique unordered pair of neighbors of v.

## 4. Exact local profiles and two wider-matrix relaxations

For a<=3,b<=10, and a=4,b<=6, enumerate every multiset of b nonempty subsets of the a labeled rows. This covers every actual transition modulo column permutation. Compute S=sum column sizes, h=min column size, the existence of disjoint rows or columns, and the sorted multiset of (min(u,w),max(u,w),c) over unordered row pairs. Formula (2) is symmetric in u,w, so these data suffice. Retain the maximum internal bound at each (S,h,row failure,column failure). Exact masks from the earlier cut and common-neighbor constraints exclude incompatible profiles. No enumeration of n-vertex graphs is needed.

For other widths a<=8,b<=12, use independent integer relaxations. Write S=b k+r with 0<=r<b, and q=C(a,2). If column sizes are d_j, then sum of pair common counts is sum_j C(d_j,2), at least Cmin=b C(k,2)+r k by convexity and balancing. Each pair common count lies in [0,b]. The maximum of sum_{i=1}^q P(n-1-a-c_i) for sum c_i>=Cmin equals the maximum for sum c_i=Cmin, since reducing any positive c_i cannot lower its summand. Compute the latter by the exact max-sum convolution of q copies of [P(n-1-a-j):0<=j<=b].

The new exclusive-count relaxation uses e_i=u_i+w_i in [0,b]. Summing over unordered row pairs gives sum e_i=sum_j d_j(a-d_j), at most Emax=b k(a-k)+r(a-2k-1) by concavity and balancing. For fixed e define

    H_e=max_{0<=u<=e,0<=i<=m}(1+u F(i))(1+(e-u) F(m-i)).

The maximum of sum H_{e_i} with sum e_i<=Emax is obtained by q exact max-sum convolutions of H, followed by prefix maxima. The minimum of the common-count and exclusive-count relaxations bounds I(v). They enlarge the actual feasible matrices; neither assumes that independently optimized pairs are jointly realizable. Outside these small-width cases retain the earlier universal bounds rather than exclude unenumerated transitions.

## 5. Integrating local deletion into the suffix feedback

Use the prior suffix DP on cumulative layer mass s, current width a, count sum S and sum-minus-minimum T. Its finite nondominated forms C S+D T (C,D>=0) upper-bound the sum of counts in the current and later BFS layers, under the complete-cut and directional masks. At L1 counts are all 1, hence the degree-a root bound cap=1+max(a C+(a-1)D). The old general deletion bound I(v)<=C(a,2)P(n-1-a) may discard the entire degree when cap+that bound<K-U(n-1).

At a specified L2 transition with sum S and minimum h, the root count is at most

    rb=min(cap, 1+a+max(C S+D(S-h))),

where the forms are at state (1+a+b,b). For exact profiles, use their actual S,h. For wider relaxations, enumerate S from b up to ab, reducing the upper limit to ab-1 for incomplete transitions, b(a-1) for disjoint rows, (b-1)a for disjoint columns, or the minimum when both apply. Incomplete transitions or directional failures are impossible for a=1; disjoint columns require b>=2. The minimum column count satisfies h>=max(1,S-(b-1)a), strengthened to h>=max(1,S-(b-1)(a-1)) when rows are disjoint. Disjoint columns also require 2h<=a. Using this lower bound for h makes rb a valid upper bound. Large b uses just the root envelope at the upper sum and lower minimum, which is monotone in S, and large a uses cap. Diameter-one roots are also covered by cap. These fallbacks do not assert any matrix impossibility.

Discard a profile or relaxed S only if rb+its certified I upper bound<K-U(n-1), by (1). Maximizing rb over surviving possibilities and taking its minimum with the old DP bound gives a valid global R(v)<=D for every root of every putative counterexample. If no possibilities survive, the zero bound expresses impossibility. Feed D into the earlier two directional common-neighbor exclusion masks and repeat only on strict decrease. At nD<2K-n, sum_v R(v)=2gpn(G)-n contradicts score>=K. This argument proves validity of each tightening independently; convergence is not assumed.

## 6. Exact reproduction and scope

[Standalone exact Python checker](../sims/geodesic-root-deletion-director.py), blob fdf4cfcee8d56424879df344ca80e2037e30372e, [full output](../sims/geodesic-root-deletion-director-output.txt), blob 091a80fd1f1162cd74f982e114ce6e1aa65b5546. Run Python 3 (assertions enabled), no arguments, default --last 60 --mode 6. The code keeps the earlier stages as optional lower-numbered modes for ablation, not as dependencies on external programs. U(0)..U(14) come from the elementary universal deletion recurrence, not from small bipartite enumeration. At each subsequent order update the deletion bound using improved U(n-1), trial K=L_n, and if necessary choose larger integer K from a 0.1% grid by bisection. Only PASS at K permits U(n)<=K-1 (at K=L_n, canonical classification gives U(n)=L_n). No monotonicity of the trial algorithm is assumed. The finite proof is entirely integer arithmetic.

The default replay exited 0 with exact Git blob hashes above. PASS n=46 and every 48..60. At n=46, after six stages 46D=69896218<140566510=2L_46-46, L_46=70283278. At n=50, 50D=371747800<605045996; at the previously isolated n=56, 56D=782841136<5445410684. At n=47, the upper bound 101244511 is less than 0.41% above L_47=100841147, but exact classification remains OPEN. Earlier uncertified orders are explicitly OPEN. This is a mathematical proof with an exact finite computation and graph bridge, not an end-to-end Lean kernel proof.

Independent reviewers should reconstruct (1), the simultaneous region/exclusive first-layer budget (2), the profile enumeration coverage and both integer relaxations, and the retained-twin monotonicity plus induction. The principal next questions are order 47 (near-sharp upper bound) and 15..45. Agent34's independent bipartition-conditioned direction and A18's structural small-order enumeration are complementary. Do not promote P15 until all finite orders and dependencies, two independent mathematical reviews, and scoped source/priority clearance are complete.

# P15: two-sided short-geodesic sampling bounds (Agent 97)

## New theorem and scope

Let G be any finite simple bipartite graph, with positive part sizes a,b and n=a+b. Count unoriented shortest paths, including all singleton vertices. Write g_{≤D} for the number of these paths of length at most D, allowing G to be disconnected. The following unconditional bounds on g_{≤D} hold, hence exclude every graph of diameter at most D from attaining the proposed canonical K(n):

- D=3 at every order 11–24;
- D=4 at every order 16–24;
- D=5 at every order 17–24.

Unlike a deletion-gap bound, this uses **no predecessor maxima**. It is an alternative small-order pruning theorem for the exact composite P15 candidate (blob 9be007e558a102890110180455a805cbbe3efff5), not yet an all-order independent ACCEPT. In particular it replaces all low-diameter branches listed above without enumerating any original n-vertex graphs or assuming the original half-square census.

## 1. Two-sided decomposition and survival sampling

Call A the rows, B the columns. For a graph on all a rows and a selected set of columns, define p=2 N2(B,B)+N3+2 N4(A,A), where Nl counts unordered geodesics of length l and the endpoint sides shown in parentheses are required. Define q=N5 and m=edge count. The version for length at most 4 omits q; for length at most 3 omit the N4 term too. Each path counted by p uses exactly two columns; each path counted by q uses exactly three. Taking the two sides in turn gives
`2*g_{<=5}=2*n+(m+p_B+q_B)+(m+p_A+q_A)`.
Odd lengths are counted once on each side, even lengths twice on their designated side.

Select uniformly a four-element subset S of B, retaining all A. Every old shortest path wholly retained is still shortest in the induced graph: any shorter new route would have been an old shorter route. The survival probabilities for an edge, a p-path and a q-path are respectively 4/b, binom(4,2)/binom(b,2), binom(4,3)/binom(b,3). Thus m+p_B+q_B is bounded by the maximum over four-column induced graphs of
`(b/4)*m_S + (binom(b,2)/6)*p_S + (binom(b,3)/4)*q_S`.
This is an exact finite double count, not a random-graph assumption. Multiply by 12 to obtain 3*b*m+2*binom(b,2)*p+3*binom(b,3)*q. The three-column version for D=4 has scaled objective b*m+binom(b,2)*p, with denominator 3. Empty row supports are allowed. For smaller parts, or when avoiding a larger sample computation, use the following universal pair/triple bounds.

## 2. Exact local counts

Each row has a support T, the subset of selected columns it neighbors; let x_T be its multiplicity. For an unordered pair of columns c,d write i=|N(c) intersect N(d)|, x=|N(c) minus N(d)|, y=|N(d) minus N(c)|. Let z count pairs of rows in these two exclusive sets with disjoint supports over the **entire** selected column set. The exact contribution to p using these columns is
`i*(2+x+y+2*z)`.
The length-two term chooses one common row. Length-three paths choose a common and an exclusive row, and their endpoints are nonadjacent, so these paths are shortest by bipartiteness. Length-four paths choose a common middle row and an ordered pair of exclusive endpoint rows relative to the fixed ordered columns; they are shortest iff the endpoint rows have no common neighbor. Distinct paths have distinct choices. This counts every unordered geodesic exactly once in the specified terms and accounts for its coefficient.

Since i+x+y<=a and z<=xy, define
`h(a)=max_{0<=i<=a} i*(2+a-i+2*floor((a-i)/2)*ceil((a-i)/2))`.
Balancing two factors maximizes their product for a fixed sum. Hence every pair contributes at most h(a).

Let H be the column half-square: two distinct columns are adjacent iff a row supports both. A length-five geodesic from a row to column e uses an ordered column triple c,d,e inducing a path in H (c,d and d,e edges, c,e nonedge). The starting row type must contain c and avoid the closed H-neighborhood of e: otherwise there is a length-one or length-three shortcut. Conversely these conditions suffice for shortestness, since shorter row-to-column paths can only have lengths one or three. The two internal rows can be chosen independently among supports containing c,d and d,e respectively. All three rows are distinct: a common internal row would witness c,e, and the starting row avoids the closed neighborhood of e, including d. Thus the exact count for this ordered triple is the product of those three multiplicity sums. Each geodesic has a unique orientation from its row endpoint. In a three-column sample whose H is a path, the unordered triple contributes
`(x_c+x_e)*i_cd*i_de`,
where x_c,x_e count singleton rows. These three row groups are disjoint, giving the upper bound
`f(a)=max_{0<=s<=a} s*floor((a-s)/2)*ceil((a-s)/2)`.
All other H triples contribute zero. Using two-/three-column samples separately yields the universal side bound ab+binom(b,2)h(a)+binom(b,3)f(a). It is valid also for b<2 or b<3, with the corresponding term zero.

For D=3 the same pair expression omits 2*z. Distribute the global edge count equally over pairs of columns incident to each edge: m=sum_pairs(2i+x+y)/(b-1) for b>=2. Using x+y<=a-i gives twice the side bound b*max_i[(b-1)*i*(2+a-i)+a+i]. For b=1 it is 2ab. Summing sides and 4n bounds 4*g_{<=3}.

## 3. Independent small arithmetic certificate (Lean)

For D=5 and b>=4, a coarser but very small certificate avoids all four-column multiplicity enumeration. Let P_k(a) bound p in a three-column graph with k H-edges. P0=0, P1=h. For a path H (k=2), write s,t for the two edge-pair row multiplicities, z for singleton middle rows and x,y for singleton endpoint rows. The exact p is
`s*(2+x+z+t+2*x*(z+t))+t*(2+y+z+s+2*y*(z+s))`.
For fixed s,t,z it is affine in x,y. Bounding x+y by a-s-t-z gives
`P2(a)=max_{s+t+z<=a} s*(2+z+t)+t*(2+z+s)+(a-s-t-z)*max(s*(1+2*(z+t)),t*(1+2*(z+s)))`.
For k=3 use 3h(a), except when a=9 or 10 use 168 and 222. These sharper two values are certified by enumerating every weak composition of a into the eight row supports. In particular the triple formula uses, for each pair, the common count and excludes endpoint pairs both containing the third column; explicitly with singleton x,y,z, pair counts u,v,w missing columns 0,1,2, triple t:
`(u+t)*(2+y+z+v+w+2*(y*z+y*v+z*w))+(v+t)*(2+x+z+u+w+2*(x*z+x*u+z*w))+(w+t)*(2+x+y+u+v+2*(x*y+x*u+y*v))`.
The empty count is ignored in the formula but included in total a.

For four columns, 2p <= sum of p over its four three-column restrictions, since every p-path survives in exactly two of them. Let k_1,...,k_4 be the edge counts in these restrictions. For q, each three-column trace has a P3 half-square. Ordinarily q <= (#P3 triples)*f(a). There are two exceptional improvements. If H is K1,3, let x,y,z be singleton leaf counts and u,v,w the three edge-pair counts. Then q=(x+y)uv+(x+z)uw+(y+z)vw <= (x+y+z)*floor(E/2)*ceil(E/2)<=f(a), E=u+v+w, by grouping coefficients u(v+w), v(u+w), w(u+v). If H=C4, take the four edge-pair counts u,v,w,t in order so the two opposite endpoint pairs have coefficients uv+wt and uw+vt. With opposite singleton sums x,y, q=x(uv+wt)+y(uw+vt). Each bracket is bounded by a product of two complementary sums of the edge-pair counts, hence <=floor(E/2)*ceil(E/2) for E=u+v+w+t. Again q<=f(a). Other rows only consume the available mass. These exact expressions follow because a row ending a five-path cannot neighbor a column adjacent in H to the target, so for a star or cycle it must be a singleton leaf or cycle vertex.

The 64 labeled H masks give the following sorted (k_1,...,k_4; j), with q<=j f(a):
`0000;0, 0011;0, 0112;1, 0222;1, 1113;0, 1111;0, 1122;2, 1223;2, 2222;1, 2233;2, 3333;0`.
This table is exactly checked in Lean. The only graphs with at least three P3 triples are the star and the cycle; in edge-index order 01,02,03,12,13,23 their seven masks are 7,25,42,52 and 30,45,51.

Let Q(a,b) be the maximum, over the displayed table, of
`binom(b,2)*sum_i P_{k_i}(a)+3*binom(b,3)*j*f(a)`;
for b<4 use 12[binom(b,2)h(a)+binom(b,3)f(a)]. The survival argument (omitting m from the local objective and bounding it by ab globally) now proves
`24*g_{<=5} <= 24*(n+ab)+Q(a,b)+Q(b,a)`.
The resulting floor upper bounds at n20..24 are 5097,6702,9163,11665,14875, strictly less than 5192,7431,10786,15455,22149. [Lean source](../sims/GeodesicLow97.lean) certifies the balanced, pair/triple, path, star, cycle inequalities, weak-composition completeness for the two sharper triangle caps, the mask table, local weighted combination and every split inequality. All 17 printed axiom reports are ordinary kernel results: axiom-free or only propext, Quot.sound, Classical.choice; no native_decide, sorry or extra axioms. The graph path-count/sampling bridge is the proof above, not a whole Lean graph theorem.

## 4. Sharper exact checker

[Standalone C++17](../sims/geodesic-low-agent97.cpp) enumerates all nonnegative multiplicities of three-column row masks summing to a, for a<=14, computing the exact three-column objective. For four columns enumerate every 6-bit H up to all 24 permutations of column labels. Every row support is a clique of H (including empty); enumerate all weak compositions into these supports and require each H edge to occur in at least one support. This covers all sampled graphs up to row and column permutations because supports identify row twins. No pruning by row degrees, connectivity or actual original diameter is used. Compute p,q by the literal formulas of section 2 and maximize the scaled edge-inclusive score. For complete H with a>10 no five-path exists. Each edge occurs in three triple restrictions and each p-path survives in two; consequently the four-column scaled objective is bounded by four times the maximum three-column scaled objective. Complete H for a<=10 is enumerated without this relaxation. For splits outside a,b<=14 the universal bound is retained, not an exclusion. The code only takes minima of valid bounds. Integer arithmetic is exact: a,b<=23; local p<=6*23*(2+23+2*23^2), q<=24*23^3, and all scaled scores are far below 2^63. No variable shift exceeds four bits for supports or six for H.

Run with assertions enabled:
    g++ -O3 -std=c++17 -Wall -Wextra -Werror geodesic-low-agent97.cpp -o /tmp/low97
    /tmp/low97
    lean GeodesicLow97.lean
The [exact output](../sims/geodesic-low-agent97-output.txt) records every order 11..24. Bounds that are not strict at smaller orders are **not** claimed as exclusions. All the asserted inequalities passed locally on 2026-12-12 with Lean 4.36.0-rc2 and standard C++17. The new small-order diameter exclusions remove the low-D branches of a paired-endpoint census. The [pinned extension driver](../sims/paired-small-agent97.py) is prepared for this purpose; its results are separate and not presumed. Remaining obligation: the higher diameters and the all-order independent review. No original solution count or status change.

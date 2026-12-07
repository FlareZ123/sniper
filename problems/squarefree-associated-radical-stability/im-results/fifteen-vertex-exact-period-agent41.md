# A41: a fifteen-variable squarefree counterexample with exact period twelve and unique witnesses

2026-12-07. Independent extension of Agent 6's [25-variable proof](counterexample-agent6.md), exact source blob d6ef4b74c46896a6bbbcfa287fbbb53e33bd369a. This is a new stronger construction for the same Hang–Hien conjecture, not a second original-problem count. Theorem below is fully proved analytically and its complete exponent-combinatorial statement is kernel checked; pending independent review of this new stronger manuscript.

## Theorem
Let K be any field, G the join of three disjoint 5-cycles, and J its vertex cover ideal in the polynomial ring on the fifteen vertices. Define x^a with a constant on all vertices. Put
R = sqrt(J^6 : product over v of x_v^5).
Then R is a proper squarefree monomial ideal, and for every positive integer s and every nonnegative integer exponent vector a,
sqrt(J^s : x^a) = R
if and only if there is an integer k >= 0 with s = 12k+6 and a_v = 10k+5 for all v.
In particular R belongs to assrad(J^s) exactly at s congruent to 6 modulo 12, from s=1 onward. Thus the associated-radical sequence does not eventually stabilize. This improves the number of variables from 25 to 15 and the earlier inclusion/exclusion of two progressions to an exact occurrence set and witness rigidity.

## 1. Exact graph-to-algebra bridge
An independent set is a subset containing no edge. For a graph H and nonnegative integer demands b, let chi(H,b) be the least number of independent sets, allowing repetitions, whose union with multiplicity covers every vertex at least b_v times. A product of s squarefree vertex-cover monomials divides a monomial precisely when its exponent vector dominates the counts of each vertex in those covers. All covers may be used, since each contains a minimal cover, and so they generate exactly the squarefree cover ideal.

For T a subset of G's vertices, let y_T be the squarefree product of variables outside T. Set b_v = max(0,s-a_v). Then
y_T belongs to sqrt(J^s : x^a) iff chi(G[T], b restricted to T) <= s.
Forward: membership in the radical gives q>=1 and s covers whose counts are bounded by a on T and by a+q outside T. Complement each cover and intersect with T. These are independent sets with at least s-a_v occurrences on T. Reverse: pad the independent sets with empty sets to exactly s, then complement each in the entire graph, making s covers. Counts on T are <=a_v and outside T are <=s. Thus q=s+1 suffices. This holds for all a, even coordinates a_v>s, and all T, including empty and full T. Squarefree membership determines a monomial radical, so testing every T determines the radical exactly.

Because G is a join, every nonempty independent set lies in one cycle. Partition a covering schedule by its occupied cycle, dropping empty sets; conversely concatenate three schedules. The exact cost on an induced subset is the sum of costs on its three cycle subsets.

## 2. A weighted 5-cycle bound (Agent 6, independently checked)
For demands b on a full 5-cycle set M=max_v(b_v+b_{v+1}) and F=floor((5M+2)/4). The weighted coloring cost is at most F. If a demand is zero, the other vertices induce a bipartite graph. Give the first part the first b_v colors of a palette of size M and the second part the last b_v; adjacent assignments disjoint because adjacent demand sums <=M. Each individual demand <=M. If minimum is one, subtract 1 everywhere, use M-2 colors by the preceding case, then add three independent sets covering the cycle once; M+1<=F since M>=2. If every demand >=2, subtract 2 everywhere and add the five independent sets {v,v+2}, supplying two at each vertex; M decreases by 4 and F by 5. Induction proves the bound. A singleton with demand b_v needs exactly b_v colors. For uniform demand d, full cycle cost is ceil(5d/2) by the bound and at most two vertices per independent set; proper subsets have exact cost 2d if containing an edge, d if nonempty and independent, 0 if empty.

## 3. Shape rigidity
Require these two types of squarefree radical tests:
(P) all subsets T consisting of an adjacent pair in each cycle must have chi <= s;
(N) all subsets T consisting of two full cycles and an arbitrary singleton in the third must have chi > s.

For cycle j put M_j=max adjacent demand sum, m_j=min demand, F_j=floor((5M_j+2)/4). Test P on three maximizing edges implies sum M_j<=s. For each j, take the negative test using a vertex of minimum demand in cycle j. The upper bound from Section 2 yields
sum_{l != j} F_l + m_j >= s+1.
Also 4F_j<=5M_j+2 and 2m_j<=M_j. Summing the three negative bounds gives
3s+3 <= 2 sum F_j + sum m_j <= 3 sum M_j + 3 <= 3s+3.
Thus all are equalities. Moreover each slack in 4F_j<=5M_j+2 and 2m_j<=M_j is zero, since twice the middle inequality is their sum, with each slack nonnegative. It follows M_j=2m_j. Every vertex demand is at least m_j and every adjacent sum is at most 2m_j, hence every demand in cycle j equals m_j. Equality 4F_j=10m_j+2 forces m_j odd; F_j=(5m_j+1)/2. Write D=sum m_j, so s=2D. Each negative bound is itself equality:
(5(D-m_j)+2)/2 + m_j = 2D+1,
whence D=3m_j for each j. All fifteen demands equal a common positive odd d and s=6d. Conversely such demands pass P with cost 6d, and N with cost 2ceil(5d/2)+d=6d+1. Thus the separating tests are equivalent to the claimed uniform odd demands and s=6d.

## 4. A single fixed radical in every allowed exponent, including the first
For arbitrary T, let f be the number of full cycles in T, e the number of proper cycle subsets containing an edge, and i the number of nonempty independent cycle subsets. Thus f+e+i<=3. At common odd d, s=6d, the exact cost from Section 2 is
f(5d+1)/2 + 2de + di.
The squarefree test is therefore
d C + f <= 12d, where C=5f+4e+2i.
For every d>=1 this inequality is equivalent to C<12 or (C=12 and f=0). To see this if C<12: f=0 is trivial; f=1 gives odd C<=11; f=2 gives even C<=10; f=3 impossible. Thus C+f<=12 and multiplication by d>=1 preserves sufficiency. C>12 is impossible, and C=12 requires f=0. This criterion does not depend on d at all, including d=1. The test for T=all vertices has C=15 and fails; hence the radical is proper and the colon witness is outside J^s.

For s=6, a_v=5, b_v=1, this exact pattern defines R. It satisfies P (f=0,e=3) and fails N (f=2,i=1). If any s,a realizes R, Section 3 applied to those same tests forces d=2k+1, s=6d, b_v=d. Since d>0, the truncated subtraction b_v=max(0,s-a_v) implies a_v=s-d=5d; this gives the unique exponent vector. Conversely the uniform vector has exactly the pattern of R by the cost formula. QED.

## 5. Formalization and reproduction
The literal graph cover-power exponent predicate uses a list of exactly s cover masks and coordinate counts. Radical membership for a squarefree test uses an arbitrary positive q and exponent divisibility. No colorability equivalence or period is assumed. The formal theorem quantifies over every natural s, every 15-coordinate natural exponent vector, and every mask T. All graph join and complement equivalences, actual lists of independent-set colors, weighted bounds, equality/oddness argument, full fixed pattern, properness, and exact witness equivalence are proved. The only remaining algebraic interpretation outside Lean is that exponent divisibility gives monomial ideal membership, a monomial colon and its radical are monomial ideals, and their squarefree test memberships determine radical equality. Section 1 states and proves the bridge at this standard algebraic level.

Using Lean 4.36.0-rc2 with Std, run from sims:
```sh
export LEAN_PATH=.
lean -o AssociatedRadicals6.olean AssociatedRadicals6.lean
lean -o CoverProjection41.olean CoverProjection41.lean
lean -o ThreeCycleRadical41.olean ThreeCycleRadical41.lean
lean -o ExactRadical41.olean ExactRadical41.lean
lean -o JoinProjection41.olean JoinProjection41.lean
lean ExactWitness41.lean
```
All six original and eight additional audited declarations compiled with only propext, Quot.sound, and where used Classical.choice. No sorryAx or custom axiom. Exact source blobs for the new modules: CoverProjection41 358b4b2dbf199725b7d49f2d5ab1a3e1fcbe8401; ThreeCycleRadical41 298a3d7bb062c4cf45f543f6dd3b7e8eba0d5243; ExactRadical41 76f4d65dfb67873cc87397ac35c5880a1df52240; JoinProjection41 2e68682c638265d25abb7842858f40c6519b96b8; ExactWitness41 fb631e07f97e6cc5ca2e420d5199de4f80d93ca2. Dependency AssociatedRadicals6 exact blob 0dbb1554acd19051ea917bbffae9d7e77d051742. The audit transcript is [here](lean-check-agent41.txt).

The number 15 is an upper bound on the minimum possible number of variables, not a claim of minimality. Nor is the period twelve necessarily the least period of the entire associated-radical sequence; it is exactly the least positive eventual period of this one radical's indicator. Original conjecture and prior-work assessment are treated in the separate independent review.

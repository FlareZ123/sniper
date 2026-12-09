# Witness-pair geometry and descent frontier through 22 (Agent46)

**Author-level analytic and exact computational companions to Conjecture 7.3.** Independent persistent A/B and scoped priority pending. Problem 9.2 is already internally verified; no additional original count. The unrestricted W<=D is still open.

## 1. Two-witness comparison

A witness at an up-step t starting at height q is an earlier vertex s at height q-1 with sum_{s<=v<t}(u_v-(q-1))=-1. Index each vertex by its number of preceding descents (its up-run). A witness from run i to run j has odd positive span k=j-i and t-s=2k+1.

**Lemma.** Take two distinct witnessed endpoints t<t' of spans k=j-i and l=j'-i', with respective starts s,s' and target heights q,q+Delta. Put h=j'-j>=0, d=i'-i (signed). Then
```
  2(k+h) Delta >= 4h-h*h-d*d,
  2(k-d) Delta <= h*h+d*d+2h.
```
Additionally Delta>=1-h, and if d>0 then Delta>=-d, if d<0 then Delta<=-d. If h=0, Delta>=1. These inequalities are necessary regardless of the total length, up-run lengths, or witness overlap.

Proof. For a segment starting at height zero with n downs and n+z ups, the sum of its pre-step heights has minimum -n^2+z(z-1)/2 (all downs first) and maximum n^2+2nz+z(z-1)/2 (all ups first). Swapping neighboring D,U to U,D increases the sum by exactly two. If the segment must begin U, its minimum increases by 2n.

Use height reference r=q-1. Let A_s be the signed sum of relative heights on [s,s'), negative of the reversed interval when s'<s. The two endpoint heights differ by Delta and the time difference of the starts is 2d+Delta. The same extremal calculation, reversing the sign and shifting the initial height when d<0, gives
```
  -d^2+Delta(Delta-1)/2 <= A_s
       <= d^2+2d*Delta+Delta(Delta-1)/2.
```
This also holds for d=0 (the starts are in one up-run). Let A_e be the sum of relative heights on [t,t'). It begins at relative height 1, has h downs and h+Delta ups, and starts with U because t is witnessed. Thus
```
  -h^2+4h+Delta(Delta+1)/2 <= A_e
       <= h^2+2h(Delta+1)+Delta(Delta+1)/2.
```
Subtracting the two witness equations, using signed differences of the same primitive, gives A_e-A_s=Delta(2l+1). The upper and lower bounds then give the claimed inequalities because l+d=k+h and l-h=k-d. The endpoint segment has at least one up, so Delta>=1-h; the start constraints follow from nonnegative up counts. QED.

**Corollaries.** For endpoints in the same up-run whose spans are both at least L, distinct offsets force (k-l)^2>=2L. More sharply, when the earlier endpoint has span k and the later span l, (k-l)^2>=2l. In particular with total D<=25, all witnesses of span >=19 ending in the same run give at most one distinct endpoint: |k-l|<=6 and 36<38. If h=1 and |d|=1, the lemma forces Delta>=1 and 2(l-1)Delta<=4, impossible for l>=5. Hence actual witnesses with consecutive target runs cannot have equal spans >=5 or have the second span larger by two (with l>=5). These are unrestricted analytic obstructions, not empirical observations.

An alternative direct nested-span identity is useful. For two candidates in one run with spans k>l, m=k-l even, start-run remainders b_k,b_l, interior extra symbols x_1,...,x_m and offsets e_k,e_l, the exact arithmetic equations in bounded-span-agent46.md give
```
m*b_k+sum_{p=1}^m (m-p)*x_p+l*(e_l-e_k)=m^2/2.
```
If e_l>=e_k, this bounds l(e_l-e_k)<=m^2/2 even for relaxed candidates. If e_k>e_l, the actual start bound b_l<=x_m implies b_k+sum_{p<m}x_p<=m-(e_k-e_l), hence k(e_k-e_l)<=m^2/2. When m=2 and k>=5 both actual offsets must coincide. In this case 2b_k+x_1=2, so the two starts differ by a four-step zero-area return DUUD or UDDU. This identifies short redundant witness intervals exactly.

## 2. Exact joint feasibility of prescribed witnesses

The comparison inequalities can be strengthened jointly without enumerating all up-run words. Prescribe finitely many triples (i,j,q) with 0<=i<j, odd j-i, q the target height relative to a chosen target. Use height reference one unit below that chosen target. A marked start is (i,q) and marked end is (j,q+1), indexed by descent count and relative height. Merge coincident points and sort by run and then height. Each segment between consecutive marked points has d>=0 downs, relative height increment z and u=d+z ups. If u<0 or the initial point is a marked end and u=0, it is impossible. Otherwise let n=d+u and H be the initial relative height. Its possible primitive increments are exactly the integers of one parity in
```
L=H*n-d*d+z(z-1)/2+2*d*[initial point is a marked end],
U=H*n+d*d+2*d*z+z(z-1)/2.
```
The initial-U constraint follows from witnessedness; the extremal formula and adjacent swaps realize every increment in this parity interval. A final marked end can always be followed by U.

Fix the primitive at the first marked point to have parity zero (an arbitrary additive translation). Subsequent parities p_v are fixed by these segment intervals. Write F_v=2z_v+p_v. Each segment interval gives two integer difference constraints on z_v; each witness (i,j,q) imposes F_end-F_start=q(2(j-i)+1)-1, also two integer difference constraints after the parity check. Feasibility is exactly absence of a negative cycle in the resulting difference-constraint graph. Indeed feasible integer potentials determine each segment's allowed area; concatenate independently realized segments, with a prefix of i_min downs and an up-step at the last marked end if necessary. The initial height may be translated freely and the primitive translated by a constant. This yields a walk with every prescribed witness and no more than the maximum marked descent count. Conversely every walk provides these potentials. The procedure does not require the starts to precede every endpoint; coincident start/end points are permitted with the proper first-U constraint.

[Exact Python checker](../sims/witness_pair_geometry_agent46.py) selects at most one long endpoint per run for D<=25 (by the first corollary). For each j=19,...,D it skips or chooses a span in {19,21,...,j}. Normalize the first selected height to zero, derive every later height interval by intersecting the comparison inequalities with all earlier marked endpoints, and enumerate all integers in that interval. Prune a partial selection only if the exact difference-constraint test is infeasible or if even selecting every remaining run cannot improve the best cardinality. The exact maxima for the number of endpoints having at least one witness of span >=19 are:
```
D       19 20 21 22 23 24 25
maximum  1  1  2  2  3  3  4
```
The checker reconstructs a walk from each maximizing feasible selection and verifies every selected run pair using the independent down-index formula. This proves an exact maximum for long-span endpoints, not merely a bound on exclusively-long endpoints; the latter are a subset. For arbitrary D the joint test remains exact for prescribed pairs, though the one-per-run enumeration applies only while the span-spacing premise holds.

## 3. Complete exact frontier through 22 descents

By bounded-span-agent46.md the relaxed R17 count obeys R17<=D universally. Suppose W>D with D<=22. Every omitted endpoint has span 19 or21, and by the comparison lemma there is at most one omitted endpoint per run j>=19; hence at most four omitted endpoints. So D-R17<=3 and there is at least one long witness. Its interior block has length n=k-1 in {18,20} and mass at most n+2 by the exact arithmetic equations.

Cap all run symbols at 19, and replace the final run by 19 (nondecreases R17 and resets the automaton to root; it is outside the chosen interior block). The closed path has total reduced slack D-R17<=3. The block has at most 22-n-1 external symbols other than this final reset, split as p preceding symbols and a tail of at most 22-n-1-p symbols.

The [standalone C++17 checker](../sims/bounded_span_close22_agent46.cpp) reconstructs the complete span-17 trie and integer potential. It verifies all edges (as in the prior certificate), then for every exact prefix length p from 0 to 22-n-1 exhausts capped prefix paths of slack<=3. Along the next n block symbols maintain the minimum mass for each (automaton state, cumulative slack); discard mass>n+2 and slack>3. The dominance is exact because future costs depend only on state and already incurred slack. Finally exhaust every tail of at most the allowed length, followed by reset 19. All cases have no passing path. Thus W<=D for all D<=22.

Reproduce with g++ -O3 -std=c++17 (assertions enabled) and run the executable with arguments 3 22. Actual output from the local run:
```
PASS relaxed K=17 raw_patterns=61396036 dominated=24803699 states=122800128 edges=2456002560 explicit=1430265780 trivial=1025736780 updates=20855652 maxpotential=6
BLOCK n=18 budget=3 pre=0 tailmax=3 states=277349 tried=1505237 passed=0 best=4
BLOCK n=18 budget=3 pre=1 tailmax=2 states=475039 tried=1724635 passed=0 best=4
BLOCK n=18 budget=3 pre=2 tailmax=1 states=498255 tried=1047685 passed=0 best=4
BLOCK n=18 budget=3 pre=3 tailmax=0 states=499422 tried=499422 passed=0 best=4
BLOCK n=20 budget=3 pre=0 tailmax=1 states=89673 tried=166247 passed=0 best=5
BLOCK n=20 budget=3 pre=1 tailmax=0 states=178972 tried=178972 passed=0 best=5
PASS D=22 budget=3
```
The exact arithmetic and automaton bounds cover arbitrary up-run lengths, not a length-limited experiment. The stronger joint maxima give slack<=3 even for D<=25; further finite low-mass checks with outside length up to six are the next concrete frontier. No assertion for D>=23 is made in this checkpoint.

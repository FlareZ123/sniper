# Maximum-surplus complement at zero and one order surplus

Agent52, issue #1163, 2026-12-05. **New analytic theorem candidate: eta>=1 for every minimum residual, and eta=1 case (A) is impossible. Independent review and external priority pending.** This eliminates all D=10 packing-twelve residuals under the inherited defect theorem. The original arbitrary-target problem remains open.

## Statement

In a reduced minimum counterexample to gamma_X <= 2 rho_X-1 for planar girth-eight hosts, use the notation of [all-target excess](total-target-excess-packing-eight-agent53.md):
    a=rho_X, n=|X|, B=max_C (|N[C] intersect X|-3|C|), eta=n-4a-B.
Suppose eta<=1. Choose a center set C attaining B with maximum possible |N[C] intersect X|, and write c=|C|, Z=N[C] intersect X, Y=X minus Z. The graph K on Y joins targets at original distance at most two.

Then Y is two-limited, alpha(K)=a, and |Y|=4a+eta-3c. Moreover:

* eta=0: K is the disjoint union of i isolated vertices and t pentagons C5, with i=2c-a, t=a-c. If I is its set of isolated vertices, put D_I=sum_{y in I}(deg_G(y)-3). Necessarily t<=i+D_I. Section 4 in fact rules out eta=0 entirely.
* eta=1: exactly one of the following necessary structures occurs:
  (A) K is the union of isolated vertices, pentagons and one K2;
  (B) deleting one vertex of K leaves only isolated vertices and pentagons, with their combined independence number still a;
  (C) K is a union of isolated vertices, pentagons, and one connected odd component H of order 4 alpha(H)-5, where alpha(H) is 2,3 or 4 and its clique cover number is 2 alpha(H)-2. Thus H has 3,7 or 11 vertices (for alpha=2 it is P3).
  In (A), t=a-c and i=2c-a-1. In (B), after deletion t=a-c and i=2c-a. In (C), the total number of components is c-1 and alpha(K)=a.

Case (A) is also excluded by Section 4. These are restrictions on actual maximal-surplus complements, not finite graph-profile assumptions.

## 1. A strict clique-cover bound for triangle-free planar graphs

Let F be a nonempty triangle-free planar graph with N vertices, independence number A, matching number mu, and deficiency d=N-2mu. Its clique cover number is theta=N-mu=(N+d)/2. If mu>0, fix a maximum matching and its d unmatched vertices U. For every matched edge xy, at least one endpoint has no neighbor in U: otherwise the neighbors of x and y in U are equal (triangle) or distinct (augmenting path of length three). Choose one such endpoint from each matched edge. These mu vertices induce a triangle-free planar graph and are anticomplete to U. The Steinberg--Tovey strict bound gives
    A >= d + (mu+1)/3.
Together with N<=3A-1 this implies
    6A>=5d+N+2,
    theta <= (4N+6A-2)/10 <= (9A-3)/5.
For A>=3 this is strictly less than 2A-1. A connected edgeless graph is a singleton. For A=1 the only connected triangle-free possibilities are K1,K2, both attaining theta=2A-1. For A=2, a connected equality graph must have N=5: N<=5, theta=3 and N=3 would require no matching, while N=4 would require matching number one, making the connected triangle-free graph a star with independence three. On five vertices, alpha=2 and triangle-free force C5 (every vertex has degree at most two since its neighbors are independent, and any noncycle path component would give alpha>=3). Consequently the only connected equality components are K1,K2,C5.

## 2. Equality in the order/Tutte--Berge argument

The maximum B is attained nonemptily in a minimum residual by the all-target excess theorem. For the chosen C, no row can cover three or more new marks in Y: four or more increases B, and exactly three preserves B while increasing the covered set. Thus Y is two-limited. Its distance-two conflict graph K is triangle-free planar, by the usual distinct-midpoint subdivision minor argument. A clique cover of K is exactly a closed-neighborhood cover of Y: each edge has a common original center, and conversely each original row covers at most two Y marks.

The strengthened order inequality from that theorem for the nonempty set Z says n>=4a+|Z|-3 gamma_Z+2(a-rho_Y). Since gamma_Z<=c, eta<=1 forces rho_Y=a, gamma_Z=c. In particular Y is nonempty. Write d=|Y|-2 mu(K), where mu is maximum matching size. From gamma_X>=2a and gamma_X<=c+theta(K) we have
    d >= c-eta.
Let U be a Tutte--Berge maximizer, u=|U|, so the number of odd components of K-U is d+u. Let m be its total component count, and a_j their independence numbers. By covering Z and U then covering each component, minimality (or the triangle-free planar clique-cover bound) gives
    2a <= c+u+sum theta_j <= c+u+2 sum a_j-m <= c+u+2a-m.
Thus c-eta+u <= d+u <= m <= c+u, sum a_j=a when eta<=1, and
    sum (2a_j-1-theta_j) <= c+u-m.
This also gives d<=c. Since d has parity |Y|=4a+eta-3c, we have d=c-eta.

For eta=0, m=c+u, all components are odd and all attain equality. By Section 1 they are i K1 and t C5, hence i+t=c+u, i+2t=a. Counting |Y|=u+i+5t=4a-3c-2u forces u=0. This proves the claimed exact complement.

For eta=1, if m=c+u, all components attain equality, exactly one is even (K2), and the rest are K1/C5. Then |Y|=u+i+5t+2=4a+1-3c-2u, again u=0 and case (A).
Otherwise m=c+u-1, all components are odd and total clique-cover slack is at most one. If all attain equality, |Y|=4a-3c+3-2u forces u=1, yielding (B). If one component H has slack one, every other component is K1 or C5. Put A=alpha(H) and Delta=|H|-(4A-3). Then
    |Y|=4a-3c+3-2u+Delta,
    2u=2+Delta.
Here Delta is even. For A>=3, Steinberg--Tovey gives Delta<=2-A, hence Delta<=-2. Necessarily Delta=-2 and u=0; then |H|=4A-5<=3A-1 forces A<=4. A=1 cannot have slack one. For A=2, the connected odd possibilities have order 3 or 5; order five is C5, equality, so H is P3 with Delta=-2. This gives (C). The A=4 exceptional order eleven graph is in the published tight family, although no use of its characterization is needed here.

## 3. Covering the universal pentagon blockers

Now eta=0. Each pentagon component has a simple realization W in G: five Y marks connected along its five edges by paths of length one or two, with distinct subdivision middles; direct edges form a matching by the two-limited property. Its cycle length is 8,9 or 10, by girth. Distinct W's are vertex-disjoint. Say a target z outside Y is universal for a pentagon if its distance-two conflicts with its five Y marks hit every independent pair. Equivalently the nonconflicting Y vertices have independence at most one.

**Classification of universal targets.** Such a target must be a subdivision middle on W next to a direct edge of the pentagon. To prove this, consider first z outside W. It has at most one neighbor x on W: two would give a length-two connection plus an arc of length at most five, violating girth. Consider all first contacts of paths of length at most two from z to W, whose interiors are outside W. Paths to distinct contacts have disjoint interiors, else a length-two connection between W vertices violates girth. Two length-two contacts must have shorter cyclic distance at least four, so there are at most two if no length-one contact. They give at most two conflicts with Y. In the presence of a length-one contact x, any other contact needs length two and cyclic distance at least five; possible only on a length-ten W, at its antipode. If x is a Y vertex, its only extra conflicts through W are its at most one direct Y neighbor; at length ten there is no direct edge and the antipode is a middle. If x is a middle between Y labels 0,1, it conflicts with these two; the possible antipodal length-two contact is label 3, leaving independent pair {2,4}. In every outside case an independent pair survives. A target middle on W conflicts exactly with its two endpoint Y marks and any direct next Y vertex at either endpoint: no outside path of length at most two can connect it to another W vertex by girth. Thus it is universal precisely if at least one adjacent edge is direct.

Since Y's independence number is a, any z outside Y must either conflict with an isolated Y vertex, or be universal for at least one pentagon. Otherwise choose all isolated marks and in each pentagon an independent pair avoiding z; add z to obtain a+1.

For every pentagon with a direct edge its entire realization has at most nine cycle vertices, coverable by three original cycle centers. For a pentagon without direct edges there are no universal target middles; cover its five Y vertices by three edge/singleton centers. This covers all Y except I and all targets universal for pentagons. Cover the distance-two target ball of each y in I by all its original neighbors, costing deg_G(y) (the original minimum target degree is at least three). This covers every remaining target, so
    2a <= gamma_X <= 3t+3i+D_I.
Since a=i+2t, necessarily t<=i+D_I. For quartic highs and cubic other targets D_I<=i, giving a-c<=2(2c-a), or c>=ceil(3a/5).

## 4. Private-target absorption: zero surplus is impossible

The structural classification yields a stronger conclusion: **every reduced minimum planar girth-eight additive residual has eta>=1**, without any degree-excess bound. Moreover eta=1 case (A) is impossible.

Fix any c0 in C. Let P_c0 be its private targets, namely the marks in N[c0] that are not in N[C minus {c0}]. The other centers cover all of Z except these private targets. We will absorb P_c0 into a cover of Y having theta(K) centers. No target of Y lies in N[c0].

First consider eta=0. Section 3 proved that every target outside Y is universal for a pentagon or conflicts with some isolated Y mark. The three-center pentagon covers in that section cover all universal marks simultaneously. Assign every remaining private target to one of its isolate blockers.

**Distinct-blocker fact, including a private center itself.** An isolated mark y in Y cannot be within distance two of two distinct neighbors z,z' of c0. The union of their two short paths to y with the two-edge path z-c0-z' has at most six edges, hence is a tree. In that tree a vertex y distinct from z,z' within two of both endpoints is at distance at most one from c0, impossible since y is outside N[c0]. Thus each y receives at most one assigned private neighbor of c0. If c0 itself is a private target assigned to y, its distance to y is exactly two. If a private neighbor z of c0 is also assigned to y, the union of the path c0-to-y of length two, c0-z, and a z-to-y path of length at most two is a tree (at most five edges). Necessarily z is the middle of c0-to-y, so z is adjacent to both c0 and y. Hence one center z covers y and both assigned private targets. If y has only one assigned mark, use a common covering center of it and y, and if none use y itself. These are exactly i centers. The argument allows c0 itself to be an unassigned universal target as well, although that cannot occur here since universal pentagon middles are adjacent to Y.

Together the 3t pentagon centers and i isolate centers cover all of Y and P_c0. The other c-1 centers cover the remainder. Thus
    gamma_X <= c-1 + i + 3t = 2a-1,
contradiction. This proves eta>=1. The earlier inequality t<=i+D_I is retained as a consequence of the intermediate complement classification, not a surviving eta=0 possibility.

Now eta=1 case (A). The same maximal-packing argument says every z outside Y is blocked by an isolate, is universal for a pentagon, or is universal for the single K2 component (conflicts with both of its marks). A K2's two marks y0,y1 are joined by a path of length one or two. In the length-two case, with middle m, the two short paths from a universal z to the endpoints and y0-m-y1 form a tree; z is m or a neighbor of m. The single center m covers both Y marks and every such z. In the direct-edge case a universal z must be adjacent to one endpoint, by the same tree argument on the edge y0-y1. Among the private targets of c0 there is at most one such z: c0 itself cannot be adjacent to Y, and two distinct private neighbors of c0 both conflict with y0, contrary to the distinct-blocker fact. Choose the endpoint adjacent to that z as the K2's one center (or either endpoint when there is no such private target). All remaining private marks are treated by the same isolate and pentagon absorption as before. We again obtain
    gamma_X <= c-1 + i + 3t + 1 = 2a-1.
This excludes case (A). No claim that all eta=1 cases are closed: the deleted vertex in (B), or exceptional H in (C), still requires a genuine absorption argument.

## 5. Packing-twelve consequences and open obligations

The one-unit-defect theorem gives h_def+j+e+b>=2 and the tight-chain theorem gives s>=1. Their full degree/order bound is D+eta+2s+h_def+j+e+b<=2a-10. At a=12, the new eta>=1 therefore gives **D<=9**. This eliminates the ENTIRE D=10 packing-twelve frontier, including both remaining ordinary high-charge cases q=7,8, without their face-profile computations. Since D<=8 and D=9,q<=5 were previously excluded, the only surviving packing-twelve case is ordinary D=h=9,q=6 (k>=3), with eta=1,s=1 and exactly two defect units. Its maximal-surplus complement must be (B) or (C), not (A). The previous conditional D10 results are superseded by this stronger global gate; their proofs and replay evidence remain useful. The arbitrary-target original question remains open. Next absorb the deleted vertex or small exceptional component in eta=1, or combine this exact structure with the two-unit incidence budget.

The new eta exclusion is analytic and independent of the high-charge port calculations. Independent review should check the universal-blocker classification, the strict matching endpoint bound, the exact Tutte--Berge slack accounting, and the private-center absorption with c0 itself a marked private target. No original-solution count increment.

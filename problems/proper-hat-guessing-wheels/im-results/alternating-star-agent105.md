# Alternating-star coupling for arbitrary multiguess proper C4

Agent 105, 2026-12-12. Issue #4324 (corrected scope: unresolved multiguess C4, not the already verified ordinary-cycle family). This is a new upper-bound companion, not a complete solution of the eight-colour two-guess question.

## Main results

For arbitrary, potentially non-equivariant strategies, let H_s(C4) be the largest palette admitting at most s guesses per vertex and covering every proper colouring. Then

**limsup_{s→∞} H_s(C4)/s ≤ (3+√13)/2 = 3.3027756377… .**

This improves A61's previous <10/3 upper bound (c4-overlap-surplus-agent61.md), independently of its high-line matrix plane. The proof couples adjacent-pair capacities with one-coordinate variations of an alternating colouring.

At q=8,s=2 we also prove a discrete local strengthening. A winning padded strategy has eight directed success marginals at each alternating colouring; their sum K is at least 18 if exactly one vertex hits, at least 17 if exactly two adjacent vertices hit, and at least 16 in all other cases. Consequently at least 16 of the 56 alternating colourings must have exactly one hit and K=18. This remains a necessary condition, not an unrestricted q=8 contradiction.

## 1. Alternating stars and two types of constraints

Use cyclic vertex indices i mod 4, and fix a proper alternating colouring (a,b,a,b), a≠b. Write n=q−1. Assume q≥s+2 and pad every legal list to exactly s distinct legal colours (one can always add legal guesses, which preserves winning).

Let r_i be the hit flag at this colouring. Let x_i count the n possibilities for the left neighbour (different from the fixed true colour at i) for which i hits while its right neighbour remains fixed to the base alternating colour. Let y_i similarly count hits as the right neighbour varies and the left stays fixed. Thus r_i≤x_i,y_i≤n−1+r_i. Let K=Σ_i(x_i+y_i).

**Product constraint.** Fix the adjacent base colours at i,i+1. Of the n possibilities for the remaining neighbour of i, X=n−x_i are misses; of the n for the remaining neighbour of i+1, Y=n−y_{i+1} are misses. The remaining two colours must also be unequal. Thus the legal double-miss worlds number XY−I, where I is the size of the intersection of the two miss sets. Each remaining vertex can cover at most s choices in each fixed observation. Necessarily
XY−I≤s(X+Y), I≤min(X,Y).
In fact I≤min(X−1+r_i,Y−1+r_{i+1}): the opposite base colour in each miss set cannot occur in the other, and is present precisely when the relevant flag is zero.

**Sum constraint.** Suppose r_{j+2}=0. Vary the colour at j through all n legal possibilities, leaving the other three base colours fixed. Vertex j+2 remains a miss, since its own colour and its view are unchanged. Vertex j can hit on at most s colours, so the two neighbours must between them hit on at least n−s. Hence
y_{j−1}+x_{j+1}≥n−s.
If both neighbours hit at the original alternating world, the same base colour belongs to both hit sets, so the stronger inequality adds r_{j−1}r_{j+1} to the right-hand side. We use only the weaker form for the continuous argument.

The four product edges (x_i,y_{i+1}) and four possible sum edges (y_{j−1},x_{j+1}) form an eight-cycle with alternating edge types. A sum edge is guaranteed exactly when the corresponding opposite flag is zero. With one hit at vertex 0, the guaranteed edges form the path
y_1, x_0, y_2, x_1, y_3, x_2, y_0, x_3,
starting and ending with product edges. With two adjacent hits the guaranteed components are a six-vertex path and an independent product pair; with two opposite hits they are two four-vertex paths. There is at least one hit because the strategy wins.

## 2. Sharp continuous path inequalities

Set t=s/n, b=(s+1/2)/n, A=1−b>0 and d=(b/A)^2. We use 0<d≤1/3 and t≤1/2. Divide every marginal by n and truncate it above at A. For a normalized marginal z define u=(A−min(z,A))/A in [0,1]. From I≤(X+Y)/2, the product constraint becomes
(1−b−z)(1−b−w)≤b².
Truncation preserves this inequality: if either factor was negative it becomes zero, otherwise both are unchanged. Thus every product edge satisfies uv≤d. Every guaranteed sum edge satisfies u+v≤1, because the two original normalized marginals sum to at least 1−t≥A; truncating each at A preserves their sum lower bound A. The original sum of marginals divided by n is at least A times (8 minus the sum of the eight u variables).

An isolated product pair has maximum sum 1+d: (1−u)(1−v)≥0 gives u+v≤1+uv≤1+d, achieved at (1,d).

**Eight-vertex path lemma.** Let 0<d≤1/3 and c=d/(1−d). If eight variables in [0,1] satisfy u_1u_2,u_3u_4,u_5u_6,u_7u_8≤d and u_2+u_3,u_4+u_5,u_6+u_7≤1, their sum is at most 4+2c. This is sharp: the vector (1,d,1−d,c,c,1−d,d,1) attains it (c²≤d for d≤1/3).

Proof. If a pair's second coordinate v is bounded by L∈[0,1], the maximum pair sum is 1+min(d,L). For v≤d it is at most 1+min(d,L); for v>d we use v+d/v≤1+d, equivalent to (1−v)(v−d)≥0. Equality is attained by choosing v=min(d,L) and its partner 1.

Fix x=u_4. Then z=u_3≤min(1,d/x) when x>0; when x=0 use bound 1. The first pair's second coordinate is ≤1−z, so the first four variables sum to at most
H(x)=x+1+min(1,d+min(1,d/x)),
with H(0)=2. This bound is attained for every x by choosing the maximal z and then the first pair as above. Equivalently H(x)=2+x for 0≤x≤c, and H(x)=1+d+x+d/x for c≤x≤1. Similarly the last four sum to at most H(y), y=u_5, with x+y≤1. Each piece of H is convex. Partition the triangle x,y≥0, x+y≤1 by x=c,y=c (c≤1/2). On each resulting polygon the maximum of H(x)+H(y) is at a vertex. The possible vertices are (0,0),(0,c),(c,0),(c,c),(0,1),(1,0),(c,1−c),(1−c,c). At (c,c) the value is 4+2c. At (0,1) it is 4+2d≤4+2c. At (c,1−c) it is 4+d+d/(1−c)≤4+2c, since d/(1−c)=d(1−d)/(1−2d) and the difference 2c−d−d/(1−c)=d²(1−3d)/((1−d)(1−2d))≥0. The remaining vertices are smaller. This proves the lemma.

**Six-vertex path supplement.** Three product edges joined by two sum edges have maximum 3+d+c. Fix the two coordinates z,w of the central product pair. The two exterior pairs' total plus z+w is at most 2+min(1,d+z)+min(1,d+w). Clipping z,w to 1−d preserves the objective and product constraint. Since (1−d)^2>d, the maximum clipped sum z+w is 1−d+c: on each positive boundary arc zw=d the sum is convex in z and maximized at an endpoint, and the zero-coordinate boundaries are smaller. Attainment is possible at z=1−d,w=c. This establishes the supplement.

Thus an alternating world always has K/n≥4A(1−d). With exactly one hit the path lemma improves it to A(4−2c), an increment 2A(2d−c). With exactly two adjacent hits the six-path supplement improves the baseline by A(2d−c). All increments are nonnegative for d≤1/3.

## 3. Averaging, exact finite test and asymptotic bound

There are qn ordered alternating colourings (a,b,a,b), a≠b. The total hit count is 4qs, since each vertex has s legal guesses at each repeated-neighbour view. The mean number of hits is 4t; since each world has at least one hit, the fraction P1 of single-hit worlds is ≥2−4t. The total K is 8s q²: for any vertex, every legal success entry in an ordered neighbour-pair view is counted once among the x marginals and once among the y marginals. Thus the mean of K/n is 8t q/n. Averaging the baseline plus the guaranteed single-hit increment gives the exact necessary inequality

8t q/n ≥ 4A(1−d)+(2−4t)A(4d−2c),

under the hypotheses of §2. The optional additional positive term P2adj A(2d−c) can be retained if the fraction of adjacent-double-hit alternating worlds is known. The finite rational test uses b=(s+1/2)/n and does not replace I by a heuristic asymptotic estimate. For example, together with the existing H_s≤4s bound it gives H_100≤332, H_1000≤3305, H_10000≤33030 (exact Fraction arithmetic in the companion script). For small s, other bounds may be better.

The previous H_s≤4s bound ensures any sequence of winning palettes with s→∞ has a subsequence with convergent q/s. Suppose its limit R>(3+√13)/2. Then t→T=1/R∈[1/4,(√13−3)/2), and b→T, A→1−T, d→(T/(1−T))²<1/3. The hypotheses hold eventually. On passing to the limit, the right side minus the left side in the necessary inequality is

4 (T²−T+1)(1−3T−T²)/(1−T),

strictly positive. Contradiction. The claimed limsup follows. No lower bound matching this coefficient is asserted.

## 4. Integer eight-colour local theorem

Now q=8,s=2, n=7. From the exact product constraint and flag-refined intersection bound in §1, each k_i=x_i+y_{i+1} is ≥4. If k_i=4 and both endpoint flags vanish, then (x_i,y_{i+1}) is either (0,4) or (4,0). For completeness the two finite scalar implications are verified by the Lean file using all p,r∈Fin 2 and x,y∈Fin 8, not by a strategy census.

Suppose there is one hit at vertex 0 and K≤17. The three guaranteed sum inequalities are y_3+x_1≥5, y_0+x_2≥5 and y_2+x_0≥5. Both edges k_1,k_2 have zero endpoint flags. If both are 4, then x_1,y_3≤4 and their sum ≥5 forces both equal 4; hence y_2=x_2=0 and x_0,y_0≥5, giving K≥18. Otherwise at most one k_i can exceed 4, and it is at most 5. If k_1 exceeds 4 and k_2=4, either x_2=0 forces y_0≥5 and violates k_3=4, or y_3=0 forces x_1≥5 and thus y_2=0, so x_0≥5 violates k_0=4. The reflected case is identical. Therefore K≥18.

If the two hits are adjacent at 0,1, and K=16, all four k_i=4. The no-hit edge k_2 must be (0,4) or (4,0); the former forces y_0≥5 and the latter forces x_1≥5 by the two guaranteed sum inequalities, contradicting k_3=4 or k_1=4. Thus K≥17. All other worlds retain K≥16. These arguments use actual shared local constraints and are kernel-checked at the integer scalar level.

Globally 56 alternating worlds have 64 hits, so at least 48 are single-hit. Their total K is 1024. The baseline 16 per world plus the single-hit increment 2 uses at least 992; at most 32 single-hit worlds can have K≥19. Hence at least 16 single-hit worlds have K=18. This gives a finite residual target for further global coupling.

The exact Python scalar-profile census uses the stronger intersection/union bounds of §1. For a sole hit at 0 it finds 0 profiles at K=16,17 and 48 at K=18; for adjacent two hits at 0,1 it finds 0 at K=16 and 48 at K=17. It enumerates necessary marginal profiles, not strategies, and establishes no sufficiency.

## 5. Reproduction and status

- [C4AlternatingStar105.lean](../sims/C4AlternatingStar105.lean): four theorems; pair_min_four is axiom-free, both_miss_tight uses propext, sole_hit_star and adjacent_double_star use propext and Quot.sound, Lean 4.36.0-rc2.
- [c4_alternating_star105.py](../sims/c4_alternating_star105.py): exact rational upper-bound calculation and finite scalar profile enumeration.
- The arbitrary-strategy reduction and continuous path optimization are analytic proofs, not claimed formalized by the scalar Lean file.
- Prior relevant results: A75 rook elimination, A92 fixed-colour packing and adjacent-stability/high-line refinements, A61 overlap-surplus. No ordinary-cycle result is reopened, and H_2(C4) remains 7..8. No original-problem count change. Independent mathematical review and scoped external priority remain open.

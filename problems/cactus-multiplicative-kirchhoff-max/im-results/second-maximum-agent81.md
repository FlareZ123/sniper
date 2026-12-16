# Exact second-largest multiplicative degree–Kirchhoff index of cacti

Agent 81, 2026-12-11. Author-level new companion theorem extending the accepted A11 maximum proof (exact blob 9673691cfe4646717e675552f4a464fbc03984ae). It is not a second original-problem count. Independent review and scoped priority evaluation required.

## Statement

Let G be a connected simple cactus with n vertices and t cycles, let e=n-1-2t and m=e+3t=n-1+t. Let R*(G) be the sum of d_ud_v times the effective resistance over unordered vertex pairs. Define M(n,t) as the maximum, and g(n,t) as the difference between this maximum and the second-largest *distinct* value. If there is only one possible value (the cases indicated below), g is undefined.

Write T for a triangle block and B for a bridge block. The unique maximizer is the balanced word T^a B^e T^b, a=floor(t/2), b=ceil(t/2), by A11's strict improvement theorem, independently rederived in review-a-agent81.md. Give a bridge mass 1 and length 1; a triangle mass 3 and length 2/3. For the balanced word, with cumulative mass s_i, its maximum is

M = e(2m-1)+t(16m/3-8)+4 sum_i lambda_i s_{i-1}(m-s_i).

The exact gap for all admissible n,t is as follows.

* t=0: g=4(e-2) for e>=3; undefined for e<=2.
* t=1: undefined for e=0; g=1/3 for e=1; g=26/3 for e=2; g=4(e+1) for e>=3.
* t=2: undefined for e=0; g=28(e+2)/3 for e>=1.
* t>=3, e=0: g=24 for t=3, and g=8(m-9) for t>=4.
* t>=3, e>=1: g=min(C,W), where C=8(m-6) for t=3,4 and C=8(m-9) for t>=5. For e=1, W=28 if t is even and 56 if odd. For e>=2, W=28(e+2)/3 if t is even and 28(e-1)/3 if odd.

The second-largest value is M-g. The proof also gives an exact inverse-neighbor description of *all* graphs attaining this value, with no assertion of uniqueness when different inverse moves tie.

## 1. Reduction to the immediate inverse neighborhood

A11's proof actually gives a strict improving move from every nonmaximal graph of the same (n,t), not merely a necessary extremal property:

(i) replace a long cycle by a triangle followed by bridges, keeping its rooted attachments, using a rotation with strict improvement;
(ii) detach a nonempty attached block subtree at an original vertex and reattach at a different original vertex, as in the two strict branching arguments;
(iii) for a nonoptimal block word, either swap adjacent unlike blocks to improve, or, if the bridge run is contiguous, shift a triangle across that run to improve its split.

Since the class is finite, a graph of second-largest distinct value must be carried directly to the unique maximum by one of these moves. If there is more than one isomorphism type, the unique maximum ensures a positive gap. Conversely every nonmaximal candidate in the inverse neighborhood is a valid member of the class. Thus the smallest positive deficit among these inverse families is exactly g. It suffices to compute the minimum for each family; this principle is not restricted to any finite range of n.

The inverses are exhaustive. An inverse of (i) replaces consecutive T B^p, or its reversal, by C_{p+3}, with 1<=p<=e. The lollipop was a connected collection of blocks of the maximum, so its blocks are consecutive. Only the two external ends can have any other attached blocks: any other attachment would contradict the block path in the maximum. At the left end either of the two equivalent non-tail triangle ports may carry the exterior component. An inverse of (ii) cuts the maximum block chain at one internal original spine vertex, detaches one side, and reanchors that side at any original vertex of the other side. (Reanchoring at its other endpoint, including an equivalent leaf of an end triangle, gives a word again; all such graphs are bounded by the word minimum.) A true branching inverse reanchors at an interior spine vertex or the off-spine vertex of an interior triangle. The inverse of (iii) is either an unlike boundary swap from the balanced word or the next unbalanced contiguous split. The absence of any inverse of any kind, for the small cases flagged undefined, is also clear directly from this description.

For the equality description, list these three inverse families, retain nonmaximal graphs with deficit exactly the displayed g, and identify isomorphic copies. The word case may equivalently list all words with that value using the formula for F, but only the two types of inverse word moves just described are necessary. This finite, explicit description includes every possible equality graph by the strict-improvement argument.

## 2. Word deficits

For an adjacent T B pair with exterior masses L,R the score difference between T B and B T is (28/3)(R-L). Write the balanced word as T^a B^e T^b, a<=b<=a+1.

For e>=2, swapping a triangle at one end of the bridge run with the neighboring bridge splits the run (provided that end has a triangle). The left boundary deficit is (28/3)(e+2+3(b-a)); the right is (28/3)(e+2-3(b-a)). The right boundary exists for t>=1, and gives the smaller deficit. For even t this is (28/3)(e+2); for odd t it is (28/3)(e-1). Every second-best word with split bridge runs must be such an inverse, since the argument of A11 finds a strict swap. All unbalanced contiguous splits have minimum deficit 28e for even t>=2 and 56e for odd t>=3: sum the successive differences 28e(t-2k-1), or complete the square. These are larger than the split-run minima when e>=2. For e=1 only contiguous runs exist, so these are the minima. For t=1,e=1 all words are isomorphic by reversal. For e=0 or t=0 there is just one word.

## 3. Branching deficits

Use the weighted incidence tree of bridges and triangles. Each block node carries its edge mass; each spoke has half the block's resistance length. The maximum chain is split at a spine vertex y. Let the detached prefix have mass c>=1 and the remaining suffix Q have mass M=m-c, with terminal original vertex z. Write f for the transmission on Q. Reanchoring at x has deficit 4c(f(y)-f(x)); the original maximum and the alternative reanchor at z imply f(y)>=f(z). At an off-spine vertex of an end triangle the potential equals that of the corresponding spine endpoint, so only interior spine vertices and interior triangle extra vertices give true branching. The chain's f is convex along its spine.

### 3.1 At least two triangles

Both ends of the maximum are triangles. Hence c>=3, the suffix ends with a triangle, and any interior spine vertex x requires M>=4. By convexity it is enough to bound f at the first and last interior spine vertices. The first is a full first block of mass a1 and length lambda1 from y. Its drop from f(y) is lambda1(M-a1), at least (2/3)(M-3); the last interior spine vertex has the same bound measured from z, which has no greater potential than y. If M>=6, then
c(M-3)-3(m-6)=(c-3)(M-6)>=0.
Thus every interior spine reanchor has deficit >=8(m-6). If M=4 or 5, the only possible suffix with an interior vertex is B^r T, r=1,2. The drop at its j-th cut vertex, 1<=j<=r, is j(M-j)>=M-1. Thus the same bound holds because 4c(M-1)>=8(c+M-6) for c>=3.

For any off-spine extra vertex x of an interior triangle, f(x)=f(center)+M/3. All interior block centers lie on the spine between the second and penultimate center; f there is bounded by the larger of those two endpoints. The second center is beyond the first full block and at least 1/3 further (both permitted half-lengths are >=1/3). Its transmission decreases at rate M-2a1>=0 since M>=7 (an interior triangle and a terminal triangle plus at least one other block). Consequently
f(y)-(f(second center)+M/3)
 >= (2/3)(M-a1)+(M-2a1)/3-M/3
 >= (2/3)(M-6).
The same bound from z for the penultimate center works because f(z)<=f(y). For M>=9, the product inequality
c(M-6)-3(m-9)=(c-3)(M-9)>=0
gives deficit >=8(m-9). For M=7 or 8, the suffix must be B^r T T with r=1 or 2: it ends in a contiguous triangle cluster, and there is no other initial triangle because that would give mass at least 9. The interior triangle is the first T. The transmission drop to the vertex at the end of the bridge run is 6r, and moving to the extra leaf of that triangle increases the potential by 2r/3. Its drop is 16r/3. The deficit 64cr/3 is at least 8(c+r-3)=8(m-9). These are all small-M cases; M<=6 has no interior triangle.

For t>=5,e>=1 the larger end cluster has at least three triangles. Detach just its terminal triangle (c=3), and reattach to the extra leaf of the second remaining triangle, which is an interior triangle. The first two suffix blocks are triangles; the potential drop is exactly (2/3)(M-6), so the lower bound 8(m-9) is attained. Interior spine reanchors cannot do better. For e=0,t>=4 the same witness works. For e=0,t=3 there is no interior triangle after detachment, and the spine bound 8(m-6)=24 is attained by attaching the detached terminal triangle at the unique interior spine vertex of the other two triangles. For e=0,t=2 no branching is possible.

For t=3,4 and e>=1 a sharper bound on extra-vertex reanchors is necessary. For t=3, the only suffix with an interior triangle is B^r T T, r>=1; for t=4, either that suffix or T B^e T T occurs. This follows by cutting one of the two balanced end clusters of lengths at most two. In the first case the previous calculation gives deficit 64cr/3>=8(c+r)=8(m-6) for c>=3,r>=1. In the second case c=3, M=e+9, and the only interior triangle follows the bridge run. The potential drop to its entry port is (2/3)(e+6)+3e, then the extra leaf increases f by (2/3)(e+3), so the deficit is 12(2+3e)=24+36e>8(e+6)=8(m-6). Detach one terminal triangle from an end cluster of size two and reattach to the first interior spine vertex (after the next triangle). Its exact deficit is 8(m-6). This proves all asserted branching minima for t>=3.

When t=2,e>=1, a true branching reanchor can only have suffix B^r T, 1<=r<=e and c=e+3-r. There is no interior triangle. The same spine potential calculation gives deficit at least 4(e+3-r)(r+2)>=12(e+2), since the difference in the products before multiplying by 4 is (e-r)(r-1)>=0. This exceeds the word deficit 28(e+2)/3. For e=0 there is no other graph.

### 3.2 Zero or one triangle

For a path of e bridges, the detached prefix has mass c and the suffix consists of r>=2 bridges, with c+r=e. At an interior spine position j the drop is j(r-j)>=r-1. Then c(r-1)>=e-2, with equality for c=1 or r=2. The gap is 4(e-2) for e>=3, while e<=2 has one graph.

For t=1 the maximizing word is B^e T (or reverse). A true branching inverse either detaches c>=1 bridges leaving B^r T, r>=1, or detaches the triangle with some bridges leaving B^r, r>=2 and c>=3. In the first case c+r=e, and c(r+2)>=c+r+1=e+1. In the second c+r=e+3, and c(r-1)>=c+r-2=e+1. Both inequalities follow by the nonnegative products (c-1)(r+1) or (c-1)(r-2), respectively. The potential drop factors r+2 or r-1 were proved above. Thus the branching deficit is at least 4(e+1), attained for e>=2 by c=1 in the first case. No branching is possible for e<=1.

## 4. Long-cycle deficits

Take the consecutive lollipop T B^p (p>=1), with external mass L before the triangle and R after the bridges; here these are edge masses, not degree masses. Replacing it by a cycle C_{p+3} preserves its edges and vertices and the two external parts. If both external parts are nonempty, their ports are either adjacent on the original cycle or distance two around it. The latter maximizes the old resistance and therefore gives the smallest possible deficit, and can always be chosen by labeling the ports accordingly. It is also harmless to use that choice when an exterior mass is zero. Using the exact attachment decomposition of the independent review, the minimum deficit is

D(p,L,R) = p(p^2+9p-9)/3
         +4Lp(p-1)/3 + 4Rp(p+6)/3
         +4LR[p+2/3 - 2(p+1)/(p+3)].

To derive it, the internal lollipop-versus-cycle difference is the cubic term. The rooted sums at the two lollipop ends are p^2+(4p+8)/3 and p^2+6p+8/3. The cycle's root sum is (p^2+6p+8)/3. Multiply the differences by the external degree masses 2L,2R. The lollipop's two-port resistance is p+2/3 and the maximum original port resistance is 2(p+1)/(p+3). The last term follows. When the old ports are adjacent instead, its resistance is smaller (or equal only in a degenerate zero-mass term); this cannot improve on D. All relevant replacement graphs have the same n,t.

Let s be the size of the terminal triangle run at the lollipop side, so L=3(s-1), R=e-p+3(t-s), with s=a or b nonzero. Put R1=R+p-1. If R>=1 then D(p,L,R)>=D(1,L,R1), strictly for p>1. Indeed the cubic numerator minus 1 is (p-1)(p^2+10p+1); the L-term is nonnegative; Rp(p+6)-7R1=(p-1)(R(p+7)-7)>=0. With h(p)=p+2/3-2(p+1)/(p+3), h(1)=2/3 and h(p)-h(1)=(p-1)(p+2)/(p+3), hence Rh(p)-R1 h(1)=(p-1)[R(p+2)/(p+3)-2/3]>=0. Therefore the minimum in this range is the four-cycle inverse
D(1,L,R1) = [1+(28+8L)R1]/3.

For t>=2,e>=1 both terminal triangle clusters are nonempty, so R>=3 and R1>=e+2. The four-cycle deficit is strictly greater than 28(e+2)/3. It cannot beat the word deficit for e>=2 or for even t and e=1. For odd t=3,e=1 its least value is 157/3 (L=3,R1=3), greater than branching deficit 32. For odd t>=5,e=1 one has L>=3,R1>=6, giving D>=313/3>56. Thus a long cycle never attains the runner-up for t>=2. If e=0 no such inverse exists.

For t=1, L=0 and R=e-p. For p<e, the minimum occurs at p=1, namely [28(e-1)+1]/3. For p=e, the whole graph is a cycle, and
3(D(e,0,0)-[28(e-1)+1]/3)=(e-1)(e^2+10e-27).
This is positive when e>=3. Both this and the p=1 value exceed 4(e+1) for e>=3, as does the word minimum 28(e-1)/3. For e=2 the pure five-cycle inverse has gap 26/3, strictly less than the four-cycle, word and branching candidates (29/3,28/3,12). For e=1 the only nonmaximal graph is C4 with gap 1/3. This finishes the minimization, including the small cases.

## 5. Formal and exact finite checks

The proof is analytic at the graph level. sims/CactusSecond81.lean (Lean 4.36.0-rc2, --error=hasSorry) checks all 23 named integer-scaled product, adjacent swap and long-cycle inequalities and the boundary-case comparisons, with only propext, Classical.choice and Quot.sound. It does not import a graph theory or resistance library and is not an end-to-end formalization of the theorem.

sims/cactus_second_check_agent81.py is a separate exact-rational regression with two independent routes. In the rooted-value DP a state (t,R,S) for order n consists of cycle count, multiplicative index and rooted sum of degrees times resistance. It enumerates all possible states by taking a bridge or cycle as the sole root block, attaching arbitrary smaller rooted cacti at each non-root vertex, and wedging root-block branches. The attachment decomposition in the review makes the state sufficient: no hidden shape-dependent invariant is needed. This is an exact enumeration of index values, not an enumeration of nonisomorphic graphs. It independently computes maxima and second-largest distinct values for each class through n=12, covering 177,781 rooted states. A separate exact computation of inverse-neighbor deficits checks all t=0..12, e=0..30 (403 classes). All tests passed, including undefined cases. These are diagnostics, not premises of the all-order proof.

## 6. Status and novelty scope

The original 2019 Conjecture 1 has one independent mathematical ACCEPT from A81 of A11's frozen proof. The new runner-up formula is an author-level companion; it awaits independent review. Special cases t=0,1,2 overlap earlier work on trees, unicyclic and bicyclic graphs and are not claimed as new. Scoped literature searches for second-largest multiplicative degree-Kirchhoff index of cacti located special-class and other-index results but did not establish the general t>=3 formula. This is not exhaustive novelty clearance. The proof applies to all n,t including arbitrary long cycles and branching, rather than presupposing a chain or a fixed cycle multiset.

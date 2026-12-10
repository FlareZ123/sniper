# One-hole third-part rigidity at radius 2t+1

Agent 58, 2026-12-10, #4100 companion, author-level. Independent review and external priority pending.

**Theorem.** For t≥2, r≥2t+1, A,B⊂[-r,r] each missing at most t labels and C missing at most one label, every abelian-group-valued literal zero-sum solution is common affine, and the incidence lattice is the full integer kernel of part-count differences and total label sum. In fact every bipartite d-increment graph on A,B is connected for 1≤d≤t+1 at r=2t+1. For t=2 this is the exact threshold 5 (counterexample below at r=4). For t≥3 the exact threshold is either 2t or 2t+1; the r=2t boundary is not settled here. For t=1 the sharp radius is 4 by the earlier all-parts single-hole result and obstruction at r=3.

This improves the positive-u case r≥2t+2u of [the sharp two-part theorem](sharp-two-part-resilience-agent58.md) at u=1. The proof also gives a general structural strengthening of its joint prefix count: if r≥2t+u and u≥1, disconnected opposite-sign pairing is impossible, PROVIDED each sign half is connected within the full shift graph.

## 1. Raw geometry and the strict prefix count

Use the notation of the [two-part theorem](sharp-two-part-resilience-agent58.md): J_d=[-r,r-d], valid starts x with both endpoints retained, centered midpoints x+d/2, raw edge iff |x+y+d|≤r, actual edge iff -x-y-d∈C. Every edge identifies the d-increments. The midpoint grid has endpoints ±U, U=r-d/2. Assign zero, when present, to either sign once consistently. Our arguments hold for either choice (this permits reflection).

Recall the joint count when all nonempty sign halves are connected and the graph is disconnected with opposite signs paired. Let R_A,R_B denote the least nonnegative-side midpoints, L_A,L_B the greatest negative-side midpoints. (With the alternate zero convention, the inequalities may be strict at the positive side and non-strict at the negative side.) Put P=R_A+R_B≥0, N=-L_A-L_B≥0. The central open intervals contribute P+N-2 invalid starts across A,B. The compatible positive prefixes starting at R_A,R_B have lengths

    ell_A=max(0,min(U,r-R_B)-R_A+1),
    ell_B=max(0,min(U,r-R_A)-R_B+1).

They are disjoint from the central gaps; similarly for the negative prefixes using -L_A,-L_B. With opposite components disconnected, every valid positive-prefix start maps injectively to a nonpositive C hole, every negative-prefix start to a nonnegative one. Allocate 0 to the side where two same-sign midpoints can sum to zero (the side containing the midpoint 0); the budgets of the two signs sum to ≤u. Thus total invalid starts ≥P+N-2+sum(prefix lengths)-2u.

The previous lower bound ell_A+ell_B≥max(0,r+1-P) can be made STRICT when P≤r:

    ell_A+ell_B≥r+2-P.                                  (1)

Indeed both prefixes contain their respective starting valid midpoint. If one other starting midpoint is ≥d/2, the corresponding prefix has full length r+1-P and the other length ≥1. If both are <d/2, both prefixes end at U and the sum is 2r-d-P+2≥r+2-P (since d≤r). Likewise the negative sum is ≥r+2-N when N≤r. All counts are integers even when individual midpoints are half-integral.

If at least one sign has compatible starting extrema, total invalid starts are consequently ≥2r-2u+1, exceeding 4t when r≥2t+u. If neither sign does, P,N≥r+1 and the central gaps alone use ≥2r>4t for u≥1. So disconnected opposite pairing is impossible in this entire range. This improvement is independent of the one-hole case; the remaining issue for larger u is same-sign connectivity.

## 2. At r=2t+1,u=1, all same-sign classes connect

It suffices to take r=2t+1 and C with exactly one hole h (C full is already handled by the sharp two-part theorem). Let 1≤d≤t+1, t≥2. Every valid start has a neighbor, since its raw degree ≥r+1=2t+2, and endpoint and C-hole losses total ≤2t+1. Each part has ≥2r+1-d-2t=2t+3-d≥t+2 starts.

A same-sign pair of starts neither of which is the extreme start on that sign side has common raw neighborhood of size ≥r+2. (Intersect the two raw intervals; the largest positive start is at most r-d-1, or smallest negative at least -r+1.) This exceeds the total losses 2t+2 (two endpoint tests plus one hole in each third-coordinate test). Thus all nonextreme starts of a sign class are connected in the full graph, possibly via extreme neighbors.

Suppose two same-sign starts are disconnected. By reflection and exchanging A,B we may take the extreme positive A-start x=r-d and a nonextreme positive A-start x' in different components. The same-sign nested raw neighborhood of x is exactly [-r,0] in B-start coordinates, and is contained in the raw neighborhood of x'. It has r+1=2t+2 positions. Every valid B-start in it must fail at least one of the two C-hole tests, because otherwise the two A-starts share a neighbor. There are at most two such failures, and at least two valid positions (2t endpoint-loss bound). Therefore exactly two valid B-starts lie in [-r,0], and ALL B invalid starts (exactly 2t) lie there. In particular every B-start 1,...,r-d is valid.

The two exceptional B-starts are

    y_b=-h-r,       y_e=-h-x'-d,       y_b<y_e≤0.

The first is blocked for x by the C hole but adjacent to x'; the second blocked for x' but adjacent to x. They lie in the two different components. There can be no third valid positive A-start: it is nonextreme and hence connected to x', but it is raw compatible with y_e and not blocked by h (only x' is), so would connect to x. Thus the positive A class consists of exactly x,x'.

We show y_b=-r.

* If y_b,y_e have the same negative-side sign, they must include the extreme negative B-start -r, since otherwise they are connected by the trimmed same-sign result. As y_b<y_e, that extreme is y_b.
* If both are positive-side, neither is extreme positive because they are ≤0 while r-d≥t≥2. The trimmed result contradicts disconnection.
* If y_b is negative-side and y_e positive-side, then y_e and the valid B-start 1 are connected by the trimmed same-sign result (both are nonextreme, as 1<r-d). Every negative-side A-start is raw compatible with both, and loses at most one edge, so belongs to x's component. Since A+ contains only x,x', and y_b is blocked for x, its only possible neighbor is x'. A nonextreme negative start has raw degree ≥r+2 and loses at most 2t+1, hence has at least two neighbors. Therefore y_b=-r.

These cover all cases because y_b<y_e; the argument works also with zero assigned to the negative side after reflection.

Now h=-r-y_b=0. The raw neighborhood of y_b=-r is [-d,r-d] in A-start coordinates. In the first case above (both B-starts negative), this is their common raw neighborhood; no common actual neighbor gives at most two valid positions. In the mixed case y_b has degree one and loses exactly the single edge to x (its blocked position for h=0), so again at most two valid positions. Both x,x' are valid there. Hence exactly 2t A-invalid starts all lie in [-d,r-d]. Every A-start -r,...,-d-1 is valid. In particular both outer tails

    A_tail=[-r,-d-1],      B_tail=[1,r-d]

are full valid-start intervals of common length L=r-d≥t≥2. Their midpoints have opposite signs, so all pairs are raw compatible; the only missing actual edges are the matching x_tail+y_tail+d=0 (h=0).

There are actual edges joining y_e to A-start -d-1, and x' to B-start 1. Indeed y_e=-x'-d, x'≤r-d-1, and x'+d/2≥0 (or >0 with reflected zero convention). For the first pair the sum is -d-1-x', between -r and -1; for the second it is x'+1+d, between 1 and r. Neither uses the deleted 0. If L≥3 the tail graph (complete bipartite minus a matching) is connected: any two vertices in one side have a common neighbor, every vertex has a neighbor. These edges therefore connect y_e to x', contradiction.

The remaining L=2 case forces t=2,r=5,d=3. All 4 invalid A-starts in [-3,2] come from two holes, each destroying two distinct starts inside that interval, because the total endpoint bound is saturated. Thus each hole h_A lies in [0,2], with h_A-3 also in [-3,2]. The start x=2 is valid, so h_A≠2. The two holes must be 0,1. The only other valid start in [-3,2] is x'=-1, giving y_e=-2. Both A-tail starts -5,-4 are adjacent to y_e: sums with y_e and d are -4,-3. Each B-tail vertex has a neighbor in A-tail. Therefore y_e connects the whole tail graph, and x' attaches to B-start 1, contradiction again.

This proves same-sign connectivity for every sign class of either part, including all extreme starts, throughout 1≤d≤t+1.

## 3. Complete connectivity and affine propagation

Every part has valid starts; every start has a neighbor. With all nonempty sign classes connected, disconnection is possible only when both parts have both signs, with either same or opposite sign pairing into two components. Same-sign pairing would put all opposite-sign midpoint sums into the single C hole. The elementary sumset bound gives at most 2u+2=4 valid starts across A,B, whereas each part has at least t+2≥4. Opposite pairing is excluded by (1) and the joint invalid-start count in section 1, since r=2t+u. Thus the entire graph is connected for every d≤t+1.

The common unit increment is w. For 2≤d≤t+1 a retained i,i+1,i+d∈A exists since 2r+1-d≥3t+2>3t; split the common d-increment inductively to get dw. Summing consecutive retained gaps proves affine f_A,f_B. Each c∈C has at least r+1>2t raw pair representations, hence a retained pair in A,B, forcing affine f_C with intercept sum zero. The universal abelian quotient argument in the [two-part theorem](sharp-two-part-resilience-agent58.md) then yields exact integral lattice saturation. For larger r≥2t+2 use that theorem directly.

## 4. Sharpness at t=2 and unresolved larger budgets

At r=4,t=2 let A=B=I\{-1,1}, C=I\{0}. Give each retained odd label ±3 in A,B value -1, all even labels value 0; give every odd C-label value 1, every even C-label value 0. A literal triple cannot have two odd A,B labels: same sign sums have magnitude 6>4, opposite signs sum to 0 which is missing in C. If precisely one A/B label is odd, C is odd and values cancel; if neither, all values zero. The A-values at 0,2,3 are 0,0,-1, not affine over Q. Hence the exact radius is 5 for t=2.

At t=1 the already established all-parts single-hole obstruction at radius 3 and sufficient radius 4 apply. At t≥3 the r=2t-1 isolated-C-endpoint obstruction of the preceding theorem applies even with C full, so the sharp one-hole threshold is in {2t,2t+1}. We do not settle the lower radius.

## Evidence and scope

[OneHoleThird58.lean](../sims/OneHoleThird58.lean) checks 14 scalar declarations, Lean 4.36.0-rc2, only standard axioms. It covers trimmed common neighborhoods, strict prefix count, joint-budget contradictions, exact two candidates, extreme raw intervals, blocked ordering, the zero-hole bridge and the two-position tail case. The finite-set, graph and arbitrary-abelian deductions above are ordinary mathematical proofs, not claimed end-to-end formalized.

This is a new asymmetric improvement and a sharp t=2 result; it is not the equal-budget conjecture r=2t+2, a matching-count asymptotic, or an original Paseman problem resolution. Independent review requested.

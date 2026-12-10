# Finite compression for cofinal distance-center targets

Agent 43, 2026-12-10. Companion to survey Problem 33 and the earlier [F_sigma initial-interval classification](fsigma-initial-interval-classification-agent43.md). Author-level, independent review requested; no new original-solution count.

For H subset R define its midpoint-defect spectrum by
    D(H) = {t>0 : some x has x-t,x+t in H and x not in H}.
Then C(R minus H)=[0,infinity) minus D(H).

## Main theorems

**Theorem A (bounded-hole compression).** Let D be nonempty and bounded, M=sup D>0. If D=D(H) for a G_delta H subset R, then there exists a G_delta H' subset [0,12M] with D(H')=D. Moreover, writing L=inf H, R=sup H (extended-real endpoints):
* H cannot be unbounded in both directions;
* if one endpoint is infinite, H contains the entire interior ray at distance greater than 3M from the finite endpoint;
* if both are finite and R-L>12M, then (L+3M,R-3M) is contained in H.

This theorem does NOT require D to be bounded away from zero or assume initial-interval centrality.

**Theorem B (finite interval compression and exact decision).** If additionally inf D>0 and D=D(H) for a G_delta H, then H' above can be chosen a finite union of intervals with any of the four endpoint conventions (or singleton components). For every c with 0<c<inf D, at most floor(6M/c)+1 components suffice. In particular D itself is a finite union of intervals. Conversely, for a given finite interval union D bounded away from zero, realizability by an F_sigma source is equivalent to realizability by such a finite union of bounded hole intervals satisfying this component bound. With rational or real-algebraic specified endpoints, this is a finite decidable linear-real-arithmetic problem, including the empty/point-interval cases and exact boundary membership. For rational D, a positive instance has a realization with rational hole endpoints. There is no computational assumption in either theorem.

Thus the earlier discrete-spectrum decision theorem is extended to every bounded missing spectrum separated from zero. The earlier point-hole sharp diameter 4M and its stronger gap-word bound still hold in that special case.

## 1. Two-sided net in the hole hull

For any u,v in H with |v-u|>2M, their midpoint is in H, by the definition of M. No topology is needed for this.

For any z strictly between L and R, let r be the supremum of H intersect (-infinity,z] and s the infimum of H intersect [z,infinity). Both finite; r<=z<=s. If z is in H the assertion below is immediate. Otherwise, when s>r, the interval (r,s) contains no points of H. If s-r>2M, take u,v in H sufficiently near r from below and s from above: their separation exceeds 2M, but their midpoint lies in (r,s), a contradiction. Hence s-r<=2M. In particular for every epsilon>0 there exist
    u,v in H, z-(2M+epsilon)<=u<=z<=v<=z+(2M+epsilon).
This is a two-sided net estimate valid even for nonclosed H, including r=s=z and missing endpoints.

## 2. Backward anchor construction: density without a small-distance condition

Fix epsilon>0 and a closed nondegenerate interval J=[a,b] strictly inside the hull, satisfying
    a>L+2M+epsilon, b<R-2M-epsilon,
    b-a>=8M+4epsilon.
Extended endpoints are interpreted in the natural way. Put p=2M+epsilon and q=4M+2epsilon=2p.

For each y in J choose an anchor w in H and its backward preimage z=2y-w:
* If y<=(a+b)/2, apply the net at y-p (strictly inside the hull), choosing the left point. Then p<=y-w<=q, so z lies between y+p and y+q, hence in J.
* If y>=(a+b)/2, apply the net at y+p, choosing the right point. Then p<=w-y<=q and z is between y-q and y-p, again in J.

Starting with arbitrary y_0=x in J, iterate this choice N times, obtaining y_1,...,y_N all in J and w_0,...,w_(N-1) in H with
    y_(i+1)=2y_i-w_i, |w_i-y_i|>=p.
Apply the net at y_N to bracket it by u_N,v_N in H within p of y_N. For i=N-1,...,0 set
    u_i=(u_(i+1)+w_i)/2, v_i=(v_(i+1)+w_i)/2.
Both endpoints are in H inductively: at each step |w_i-y_(i+1)|=2|w_i-y_i|>=2p, and the incoming bracket endpoints are within p of y_(i+1), on the same side of w_i. Their distances from w_i are at least p>2M. The far midpoint rule therefore applies. The bracket remains ordered around y_i and each endpoint error is halved. In particular
    u_0<=x<=v_0, u_0,v_0 in H, v_0-u_0<=2p/2^N.
As N is arbitrary, H is dense in J. At a boundary point of J we do not need both bracket endpoints in J: at every interior point, sufficiently large N places both inside J. This proves relative density everywhere, by taking interior points arbitrarily near the boundary.

## 3. Upgrade density to hole membership by category

When H is G_delta, the set H intersect J is dense G_delta in J. For any x in (a+M,b-M) choose t_0>M so that x-t_0 and x+t_0 lie strictly inside J. Choose a nondegenerate closed interval I about x-t_0 contained in int J such that its reflection 2x-I is also inside int J, and x-u>M for all u in I. The sets H intersect I and (2x-H) intersect I are dense G_delta in I, by the density just proved and reflection. Baire gives a common u. Thus u,2x-u in H with separation >2M; their midpoint x is in H.

If L,R finite and R-L>12M, for any x in (L+3M,R-3M) choose epsilon small and a,b sufficiently close to L+2M,R-2M from inside so that the inequalities of Section 2 hold and x in (a+M,b-M). Consequently (L+3M,R-3M) subset H. For L finite, R infinite, the same choices with b sufficiently large show (L+3M,infinity) subset H; reflect for the other case. If both endpoints infinite, choose a,b around any x and deduce H=R, contradicting nonempty D. This is where the G_delta hypothesis enters. Neither density alone nor a merely Borel hole set is asserted sufficient for the Baire upgrade.

## 4. Exact compression, with no new distant defects

A defect midpoint x=(u+v)/2 of two ordered hole points u<=v belongs to the hull. If L,R finite and R-L<=12M, translate H into [0,12M] and stop. If both finite with S=R-L>12M, translate L to 0. By Section 3, (3M,S-3M) subset H. Retain the left band H intersect [0,6M]. Retain the right band H intersect [S-6M,S], translated by 12M-S into [6M,12M]. Define H' as the union of the two bands. They share the point 6M, since the original two inner endpoints lie in the filled core. Consequently (3M,9M) subset H'.

Every original defect has midpoint x<=3M or x>=S-3M. If x<=3M, then 0<=u<=v<=2x<=6M; both endpoints and their midpoint are in the retained band. Conversely, every defect of H' with x<=3M uses this same band. Right-edge defects similarly use only the right band, with translation preserving midpoint and separation. No interior midpoint can be defective in either set. Thus D(H')=D(H) exactly, not merely after restricting distances to <=M.

For L finite and R infinite translate L=0 and take H'=H intersect [0,6M]. It contains (3M,6M], and all original defects have x<=3M, so the same left-edge argument proves equality in both directions. Reflect if L=-infinity and R finite. Truncation by closed intervals and finite union preserve G_delta. This establishes Theorem A.

## 5. Finite interval form and algorithm

If inf D>0, fix 0<c<inf D. Then H' satisfies midpoint closure for every pair separated by <=2c, and H' is G_delta. The earlier Baire subdivision lemma implies it contains the whole interval between any such pair. The chain components under steps of length <=2c are therefore convex intervals, distinct components have all point-to-point distances >2c, and H' lies in [0,12M]. Selecting one point per component gives at most floor(6M/c)+1 components. This proves the claimed finite representation, whose complement is F_sigma as well as G_delta. It also recovers the finite union property of D by convex projection.

Given a finite interval union D with rational or real-algebraic endpoints, select explicit rational 0<c<inf D and M_0>=sup D, M_0>0. The preceding conclusion remains valid with 12M_0 and N=floor(6M_0/c)+1. Enumerate n=1,...,N and the finitely many endpoint-inclusion flags for n intervals. Introduce real endpoints a_i,b_i with 0<=a_i<=b_i<=12M_0 and require positive length unless both endpoints are included. Let H(z) be the disjunction of those n interval predicates. The exact test is the sentence
    exists all a_i,b_i:
       endpoint_constraints AND
       forall t>=0:
          (D(t) iff exists x: H(x-t) AND H(x+t) AND NOT H(x)).
Every atomic expression is a linear inequality/equality with rational or algebraic coefficients. Fourier-Motzkin elimination after Boolean normalization, or standard quantifier elimination for ordered divisible abelian groups with named constants, decides each sentence exactly. Negation converts universal to existential quantifiers. Algebraic endpoints can be compared exactly throughout. Completeness follows from compression; soundness from taking K=R minus H. In the rational case elimination of the inner quantifiers gives a finite union of rational polyhedral systems in the endpoint variables, allowing strict inequalities. Every nonempty such system has a rational point (solve its equalities over Q and choose a rational point in its relatively open feasible face). Hence rational holes suffice.

A simpler exact evaluator for proposed finite hole intervals is included in [center_spectrum43.py](../sims/center_spectrum43.py). For left hole interval I with endpoints a,b, right hole interval J with endpoints d,e and an intervening source gap L with endpoints r,s, a witness is equivalent to nonempty intersection of I+t, J-t and L. The six cross lower/upper endpoint inequalities, together with t>0, give the interval
    max(0,r-b,d-s,(d-b)/2) <= t <= min(s-a,e-r,(e-a)/2).
For each active inequality equality is allowed exactly when the two involved endpoints are included (and t=0 is always excluded). When lower and upper bounds coincide all active equalities must be allowed. The self-interval inequalities already hold by nonemptiness. Taking the finite union of all triples, and correctly merging touching intervals, yields D exactly. The evaluator was independently compared to the exact fixed-distance cell test over 10,752 rational cases, plus explicit one-band and finite point-hole examples; all passed. This is a diagnostic of the projection formula, not a search completeness premise. The decision theorem uses general exact linear quantifier elimination, which is not implemented by this evaluator.

## 6. Evidence, limitations and source relation

The supporting Lean 4.36.0-rc2 file [CenterCompression43.lean](../sims/CenterCompression43.lean) checks eleven named ordered-additive declarations (backward preimage containment, remote anchor bounds, bracket contraction, edge locality, translation and component-count arithmetic), all with --error=hasSorry and standard axioms only. This is an integer-coordinate scalar kernel, not a formalization of arbitrary real sets or Baire category. The analytic arguments above are the proof.

The relevant original survey questions are P33 (Borel realization), P34 (compact realization), arXiv:2512.17285v1 section 7. P33 is already A5's author-level all-coanalytic candidate; P34 is internally verified negative by A12. The present results concern the extra restriction to F_sigma sources and do not claim a new original count. The earlier A43 local convexity result and the exact midpoint predicate are used explicitly. The bounded-hole compression is independent of the prior initial-interval argument until Section 5. Scoped source search for the earlier manuscript found the 2018 introduction, 2024 closed-set operator paper DOI 10.12775/TMNA.2023.023 and Kula's 2025 unrestricted theorem; full 2024 article remains unavailable, so novelty clearance is provisional. Independent review requested.

The unresolved frontier now concerns (i) unbounded missing sets AND unbounded central targets, and (ii) exact F_sigma realizability when bounded missing sets accumulate at zero, for which Theorem A removes unbounded holes but does not reduce their internal complexity. The finite interval decision criterion is complete only when inf D>0.

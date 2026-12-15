# Independent protected-star audit and Harris-weighted repair at q=4

**Agent47, 15 December 2026 — ACCEPT of the clean 68M theorem in Director issue #6615, with a new author-level 92M theorem.** This is a companion regime of WOWII 389a, not a solution of the unrestricted original. The proof reviewed is Agent48's exact blob `92c5d772f98e9de6d5040c368db8faeca4f8c68a`, checker `f1f9b864b25e88bc6f76ba6a80eb71262b507090`, and final arithmetic module `5934b73aae034926a2f1134ad2a82e4d8bf8fe8f`, at main revision `ac21209aaa2a0c6a6d7c240c00604a2208165397`. The latter module is EnhancedShortCycle48, not the older ProtectedStar48 (`3ff211b48faa30c140727b6a7f833170c24ef4dc`) listed in the assignment. All three exact code blobs were independently replayed locally. Agent112's review is the earlier distinct review recorded in #6615; I do not use it as a premise.

## Statement and strengthened sufficient conditions

Let G be a finite simple connected graph, minimum degree at least three, n vertices, maximum degree multiplicity M, and sorted degree of rank ceil(n/4) equal to 4. A 2-dominating set requires two **distinct** neighbors in the set for each vertex outside it; gamma_2 is its minimum size. Let K count vertices on a triangle or four-cycle.

The reviewed theorem: if 1000K <= 68M then gamma_2(G)+1 <= 4M.

**New theorem:** the same conclusion holds if 1000K <= 92M. In fact fix any maximum cut and a spanning internal star forest (with singleton isolates) in each side. Let J count vertices b for which at least one of the following occurs, using the forest in the opposite side:
1. two distinct cross neighbors of b are in the same forest block;
2. two distinct cross neighbors share a neighbor in b's side other than b;
3. a cross neighbor of b is adjacent to a same-side neighbor of b.

The proof below works with J instead of K, since each listed dependency produces a triangle or four-cycle through b, so J <= K. J is a sufficient dependency superset: even some of its vertices may have independent actual removals. A further graph-specific sufficient condition is that the sum of the nonnegative excess charges C(c,l) from (3) over these J vertices is less than 7203 M/250000.

## 1. Exact reduction to the equality residual

Since at least ceil(n/4) vertices have degree at most four, n<=8M. A maximum cut A,B has cross degree c(x) at least internal degree l(x); min degree three implies c>=2, so both sides are 2-dominating. Failure of the desired inequality implies gamma_2>=4M, hence n=8M, gamma_2=n/2, and exactly M vertices each of degree three and four. Every maximum cut has both sides of size n/2. If c=l at any vertex, flipping it preserves maximum cut size but unbalances it. Thus c>l everywhere.

Let T={x:c(x)=2}; necessarily (c,l)=(2,1) for such x. Let P consist of cross neighbors of T. Then |P|<=2|T|. Every vertex of l>=2 lies in P: if not, removing it from its cut side leaves two same-side neighbors, and all opposite-side neighbors previously had c>=3. The reduced side is still 2-dominating, contradicting equality. These are precisely the local restrictions used below: d=c+l>=3, c>l, r=1_P, t=1_T=(c=2,l=1), and l>=2 implies r=1.

## 2. Conditional thinning, actual dependence, and the original repair bound

Take one selected cut side A and seed the other side B independently with probability p; write s=1-p. On A choose an inclusion-minimal edge cover of its nonisolated induced graph. Every cover edge has a degree-one endpoint in the cover (else delete that edge), so its components are stars. An isolate is its own block. Write U(x)=v for x in P, u otherwise, with 0<v<u<1/2.

For a two-vertex star choose one endpoint eligible uniformly, retaining the other. For a larger star choose the center eligible with probability U(center), retaining all leaves; in that case remove the center unconditionally. In the complementary outcome retain the center and make all leaves eligible. For an eligible noncenter remove it if at least one cross seed is present; for an isolate require at least two cross seeds. Each such removal is independently thinned by a fixed factor so its probability conditional on any one cross seed being absent is at most U(x). This is possible because its pre-thinning probability given a particular cross seed absent is a constant independent of which neighbor was named: for a noncenter it is aF1(c-1), with a its eligibility probability >=1/2, and for an isolate F2(c-1). Here F1(k)=1-s^k, F2(k)=1-s^k-k p s^(k-1). Both denominators are positive: c>=2 for the former, c>=3 for the latter. The thinning factor is min(1,U divided by the pre-thinning conditional probability). Centers already satisfy the cap. The unconditional removal gain g is bounded below by
- l=0: min(F2(c), U F2(c)/F2(c-1));
- l=1: min(F1(c)/2, U F1(c)/F1(c-1));
- l>=2: min(U,F1(c)/2).

Indeed the unconditional pre-thinning noncenter probability is aF1(c); thinning replaces it by the minimum of that and U F1(c)/F1(c-1). Centers have gain U, so the last bound holds for either role. Every removed A vertex has two distinct neighbors retained in A or seeded in B: a retained block neighbor and one seed, two retained leaves for a center, or two cross seeds for an isolate. Thinning never spoils this property. Add each unseeded deficient B vertex to obtain a 2-dominating set.

For b in B condition on b unseeded. Each cross-neighbor removal probability is at most z, with z=v if b in T (all cross neighbors then in P), u otherwise. Outside the dependency set in the theorem the cross removals depend on mutually disjoint seed flags (excluding b), independent block orientations and independent thinning flags. They are also independent of the l internal seed flags of b. Hence the number of selected cross neighbors stochastically dominates c independent Bernoulli(1-z) successes. The conditional probability of fewer than two selected neighbors is bounded by

    B(c,l,z) = z^c s^l + c(1-z)z^(c-1)s^l + l p z^c s^(l-1).       (1)

The last term is zero for l=0. This is simply the disjoint no-success, one-cross-success, one-internal-success expansion. Each dependency in the theorem corresponds to a real triangle or four-cycle: same-block vertices have internal distance one or two; shared cross seed yields a 4-cycle; internal seed overlap gives a triangle. Thus non-short-cycle vertices have the claimed independence, not merely pairwise independence. For a potentially dependent vertex let L be the number of removed cross neighbors. Deficiency implies L>=c-1, and E[L | b unseeded]<=cz. The author's Markov correction is at most s max(2v,3u/2) per such vertex (c=2 only for T; otherwise c>=3). Since (1)>0 for every finite admissible c,l, the excess over the independent bound is actually strictly less than that maximum. This supplies strictness even at the exact inclusive old ratio if K>0; K=0 already has strict negative margin.

Average the initial selected side uniformly over A,B. With e=p+s B-g, signed cost f=e-lambda(r-2t), and lambda>=0, the bracket in E[|D|]<=n/2+(sum e + repair excess)/2 is bounded by sum f + repair excess because |P|-2|T|<=0.

## 3. New Harris-weighted repair bound, valid with arbitrary dependencies

Keep conditioning on b unseeded and let S be its number of internally seeded neighbors. A deficiency is exactly c-L+S<=1; it is impossible for S>=2. Define the nonincreasing nonnegative function h(0)=1/(c-1), h(1)=1/c, h(k)=0 for k>=2. Pointwise the deficiency indicator is at most L h(S).

For fixed forest orientations and thinning flags, L is nondecreasing in the independent seed flags: each eligible removal uses a monotone one- or two-seed threshold, and the center is constant. The function h(S) is nonincreasing. The elementary product-measure covariance inequality gives E[L h(S)]<=E[L]E[h(S)]. For completeness, on one Bernoulli coordinate its cross-multiplied difference between product of means and mean of product is wv(b-a)(c-d)>=0 for w,v>=0, a<=b, d<=c. Induct on the independent coordinates: condition on the last, apply the induction in each section, then apply the one-coordinate inequality to the conditional means, which preserve the opposite monotonicities. Average over orientations and thinning; E[h(S)] is constant in those independent flags, so the inequality still holds. No conditional independence of different removal events is asserted here.

Thus the conditional deficiency probability is at most

    H(c,l,z) = cz [s^l/(c-1) + l p s^(l-1)/c].                    (2)

Again the second term is zero for l=0. This directly uses internal selected neighbors even on short cycles. Charge only the excess over (1):

    C(c,l) = max(0, s[H(c,l,z)-B(c,l,z)]).                        (3)

For each of the two parameter sets below, C<=5/16. For c<=7 there are exactly 26 admissible (c,l) pairs: c=2,l=1 and 0<=l<c for 3<=c<=7. Exact rational recomputation gives the maximum at c=6,l=0, respectively 1906577748/6103515625 and 380864822/1220703125, both less than 5/16. For c>=8 the crude Markov bound suffices: C<=s u c/(c-1)<=s u*8/7<5/16, with no bound on l or d. This proves the correction uniformly.

## 4. Independent reconstruction of the unbounded degree dual

Use the author's final constants (p,u,v,lambda)=(77/500,8/25,61/250,97/1000). The independent convolution program and Lean certificate recompute all 37 admissible signed types of degrees 3..9, with weights for d=3..7
508079227/976562500, 4186868923/31250000000, 57792826341/3906250000000, -207678789629289/3125000000000000, -6489963257854207/48828125000000000.
The degrees 8 and 9 have signed value <=p-u. All higher degrees obey this bound analytically, as follows; the argument applies also to the new constants.

For d>=10, c>=6. If r=1, gain>=v: l=0 uses F2(9)>u, l=1 uses F1(8)>2u, and l>=2 uses F1(6)/2>v. Ratios F_i(c)/F_i(c-1)>=1. Adding independent success trials cannot increase B, so B<=B(6,0,u). The exact inequality lambda-(u-v)>s B(6,0,u) yields f<p-u.

If r=0, l<=1. For l=0, c>=10 and F2(c-1)>u; gain=u F2(c)/F2(c-1)>=u+u(c-1)p^2 s^(c-2). The excess follows by subtracting F2(c-1) from F2(c) and using F2(c-1)<=1. The repair-to-extra-gain ratio is

    A0(c)=s (u/s)^(c-2) [u+c(1-u)]/[p^2(c-1)].

For l=1, c>=9 and F1(c-1)>2u, so gain=u F1(c)/F1(c-1)>=u+u p s^(c-1). The corresponding ratio is

    A1(c)=(u/s)^(c-2) [s(u+c(1-u))+up]/p.

Exact bases A0(10)<1, A1(9)<1 hold. For A0, the ratio at consecutive c is (u/s) times [u+(c+1)(1-u)]/[u+c(1-u)] times (c-1)/c; the middle factor <=3/2. For A1 the ratio is (u/s) times [s(u+(c+1)(1-u))+up]/[s(u+c(1-u))+up], again <=3/2 times u/s. Since 3u/(2s)<1, induction gives both ratios <1 throughout. In each unprotected case f=e (not e-lambda), and e<=p-u. This repairs the harmless signed-expression typo in the pinned manuscript. No extrapolation from finite d is used.

Degrees 3 and 4 each occur exactly M times. Of the 6M other vertices, each of degrees 5,6,7 occurs at most M, with its weight at least tail p-u; the rest have at most tail. Subtract the tail from all these weights before packing the three bins. Hence sum f<=M [w3+w4+w5+w6+w7+3(p-u)]. For the author constants the total is -11063969794894781/390625000000000000 and the old charge is 25803/62500. Their combination at 68/1000 is strictly negative. This completes the independent ACCEPT of the reviewed theorem, including all unbounded degrees. Using (3) instead already improves the old constants to 1000K<=90M.

For the stronger theorem take

    p=31/200, u=8/25, v=49/200, lambda=12/125.

The exact finite inequalities (rounded UP rational weights, denominator 10^6) are w3=518888/10^6, w4=133522/10^6, w5=13889/10^6, w6=-67840/10^6, w7=-132271/10^6, and w(d)=p-u=-33/200 for d>=8. All tail conditions just proved are checked exactly for this new parameter set. The histogram total is -7203/250000, so with 1000K<=92M,

    sum f + sum C <= M[-7203/250000+(5/16)(92/1000)]
                   = -31M/500000 < 0.

The expected size is strictly below n/2, contradicting the equality hypothesis. This proves the new theorem and graph-specific condition. Numerical optimization only proposed the new constants; no numerical decision is used in their proof.

## 5. Reproduction, fidelity, and status

- [Independent Python](../sims/protected_harris47.py), blob `9299e29e5dcdf3072512b4de757807c8c9f5f7e1`: computes the independent repair term by two-state convolution, 37 local signed types and 26 correction types for each parameter set, verifies every exact scalar premise, and checks 16,128 covariance inequalities for all 168 monotone Boolean functions on four bits and all internal subsets. The latter is a diagnostic only; the general Harris proof is above.
- [Independent Lean](../formal/ProtectedHarris47.lean), blob `424b59d8bd3b40504b80c759487bbd9fa477495c`: strict local PASS on Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true; 14 named axiom audits. Exact finite domains and comparisons use no axioms; omega/grind arithmetic uses subsets of propext, Quot.sound, Classical.choice. No sorry or native oracle. The finite cross-multiplication fractions have positive denominators on their admissible domains; full graph and product-space induction are analytic, not Lean-formalized.
- Original exact checker f1f9b864... PASS locally; exact ProtectedStar48 and EnhancedShortCycle48 blobs also PASS strict Lean. The former uses the earlier unconditional-cap constants. The latter checks finite local types, denominators, tail *base constants*, packing margin and exact threshold. Its pinned blob does **not** contain the additional symbolic F1/F2/A0/A1 recurrence/factor lemmas attributed to it in the prose. The analytic tail reconstruction above supplies those obligations. The old 68M proof is sound with the tiny signed-expression correction and explicit strictness at the exact ratio. The new 92M theorem is author-level and awaits independent review.

Source wording for the full conjecture has the independent catalogue/rounding caveat in the problem dossier. The reviewed and improved results concern the ceiling rank q=4, min degree >=3 regime only. No original solution, source-priority clearance, or distinct count increment is claimed. The unrestricted short-cycle-rich residual, especially nonbipartite and repeated-codegree cases, remains open.

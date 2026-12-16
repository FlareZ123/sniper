# Symmetric deletion rigidity: radius 19t/9 + O(1)

Agent 18, #4100, 2026-12-11. Author-level proof, independent review and external priority pending. Strengthens [17t/8 symmetric bound](symmetric-resilience-agent18.md) (blob 5926f257901d4774d54f8e582ba39cbf24a7a568) by allowing two reflected pairs of long gaps.

## Theorem

For integers t≥64 and r≥ceil(19t/9)+4, let A,B,C⊂[-r,r]∩Z each be reflection-invariant and omit at most t labels. For every abelian group, the solutions of f_A(a)+f_B(b)+f_C(c)=0 on all retained literal zero-sum triples are exactly the common-affine functions with intercept sum zero. Consequently the integral triple-incidence lattice is primitive and equals the kernel of the two tag-count differences and total label moment; quotient Z³. The symmetric asymptotic deletion fraction improves from 4/17 to 9/38.

We reuse the first manuscript's short-shift argument and minimum bad-gap isolation, with checked parameter changes, then give a new length induction, central-gap contradiction and isolation-slack bound. We finish by the earlier constant-block graph merge and iterative extension. No symmetry of group values or division in the group is used.

## 1. Start with a minimum bad gap

Write c=r-2t, s=2r-3t=t+2c, D=floor(t/8). Thus 9c≥t+36. In the shift graph a d-start x has endpoints x,x+d retained, and edges identify d-increments when the third label -x-y-d is retained. The raw neighborhood size in another tag is N_d(x)=2r+1-d-max(0,-x-d)-max(0,x), with at most 3t invalid candidates. Opposite midpoint signs are always raw compatible.

For d≤D the strict sign halves have size ≥r-floor(d/2)-t≥t+2 by symmetry. All opposite-half rectangles between distinct tags are connected by the elementary sumset argument in §1 of the previous manuscript; the six halves form a connected cycle and a zero-midpoint start attaches. The common d-increments equal d times the common unit slope by splitting at a retained triple i,i+1,i+d, which exists since 2r+1-d>3t. Normalize the functions by subtracting this common slope.

Call an increment bad when nonzero after normalization. If any consecutive retained gap is bad, take a globally minimum bad length d>D, d≤t+1. Every bad d-start is consecutive, so there are at most k=floor(t/(d-1))≤9 per tag. The new range still gives

    2r+1-d>3t+k,   3r-6t+1>2k,   2r-4t>k.

Therefore §2 of the previous proof applies verbatim: no bad d-start straddles zero; same-sign adjacency is impossible by the loss of endpoint candidates above the positive neighbor cutoff; opposite-sign adjacency is impossible by the d-1 common translated interior holes. Thus every bad d-start is isolated. The positive endpoint p=x+d of any positive isolated start satisfies p≥s+1; negative isolated starts have outward magnitude -x≥s+1. Reflection of supports and the strict opposite half count yield d≥2r-4t=2c. (An isolated positive start is compatible raw with every strict negative start; every valid one injects into a third hole, so r-floor(d/2)-t≤t.)

Call a consecutive retained gap long if length ≥d. Because 5(d-1)>t, there are at most four long gaps per tag. Reflection pairs all noncentral long gaps; a central gap, if any, is self-reflected. Put T=floor(t/2), L=T-d+2. If a tag has two distinct reflected pairs of long gaps, both their lengths are ≤L, by charging their disjoint positive interior holes to the T-hole positive budget.

## 2. Length induction: all bad consecutive gaps of length d≤e≤L are isolated

The d case is done. Suppose all shorter such bad consecutive gaps have been isolated, and consider length e>d, e≤L. Put

    l=e-d, K=4(l+1), S=2(l+1)+2, M=3c+1-2S.

Every bad e-start crosses a bad consecutive gap of length at least d (telescope). A long gap of length a≤e lies in at most e-a+1 e-start intervals. Thus each tag has at most K bad e-starts. If a tag contains a noncentral consecutive e-gap, its reflected mate also has length e, and the two contribute at most one start each; the other at most two long gaps contribute ≤l+1 each. For this tag the bad e-start bound improves to S.

The scalar inequalities needed below are

    2r+1-e>3t+K,   M>0,   3c+1>K+S,
    2c-K-l+M>0,   2c-K-l+e-1>0.

They follow from 9c≥t+36, d≥2c and 2(e+d-2)≤t, and are checked by medium_ranges in the new Lean file. The first implies that no bad e-start straddles zero. Write p for the outward endpoint magnitude of a bad consecutive e-gap x in tag P, and q for the outward endpoint magnitude of a hypothetical adjacent bad e-start y in Q. Reflect to make x positive. Every bad e-start has outward endpoint at least s+1-K by the raw neighborhood bound.

There are two cases. If y crosses a shorter bad consecutive gap, that shorter gap is isolated by induction, so q≥s+1. Otherwise y is itself a bad consecutive e-gap, and both P,Q have at most S bad e-starts. Counting neighbors in the other of these tags improves p,q≥s+1-S. In either case

    p+q-r-1 ≥ 3c+1-2S=M>0.

### Same-sign adjacency

If y is positive, raw compatibility gives x≤r-q. Since p+q-r-1>0, that many of x's interior holes are above the raw cutoff r-q. Each invalidates at most one rather than two e-starts in P. There are at most S surviving bad P-starts. Hence

    2r+1-q ≤ 3t+S-(p+q-r-1),

so p≤3t-r+S, contradicting p≥s+1-K by 3c+1>K+S.

### Opposite-sign adjacency, with reflected forbidden labels outside the domain

If y is negative, let y=-q and z=-x-y-e=q-p. Every good e-start in the third tag is raw compatible with at least one of x,y, so belongs to the union of forbidden translates F_P=-y-e-H_P and F_Q=-x-e-H_Q. The consecutive x-gap has every x+j (1≤j<e) absent; y crosses a bad long gap of length ≥d and thus at least d-1 interior positions y+j are absent. These give at least d-1 overlaps z-j.

There is an additional independent saving in the actual raw start interval J_e=[-r,r-e]. Because H_P is symmetric, it contains the reflected x-gap holes -(x+j). Their translates in F_P are p+q-2e+j. For j>r-p-q+e these lie above r-e. At least min(e-1,p+q-r-1)≥min(e-1,M) distinct F_P positions are therefore outside J_e. They arise from the reflected, not original, x-gap holes, and are distinct from the d-1 common translated positions (the map from H_P is injective). Count good starts by first removing these outside F_P positions and the original common F_P positions from F_P, then keeping all F_Q positions. This remains a cover of good starts and has size ≤2t-(d-1)-min(e-1,M).

But there are at least 2r+1-e-2t-K good starts. The difference between this lower and the upper bound is

    2c-K-l+min(e-1,M)>0

by the two checked inequalities. Contradiction. Thus x has no neighbor, completing induction. This uses shorter-gap isolation to improve the endpoint-sum bound; applying the four-gap count alone to both endpoints would not suffice at 19/9.

## 3. No bad central gap in a tag containing a minimum bad noncentral gap

We need only rule out central bad gaps of length ≤t-2d+3, because in the tag containing the initial d-gap its reflected mate consumes 2(d-1) holes. If any such central bad gap exists, select a globally shortest bad central gap, of length e≤t-2d+3. It straddles zero symmetrically and is raw compatible with every e-start in every other tag. We show that each other tag contains >t good e-starts, impossible since they must inject into the remaining tag's holes.

If the other tag has at most two bad noncentral consecutive gaps, then at most 2(e-d+1) bad e-starts cross such a gap. By minimality among central bad gaps, at most one more crosses a bad central gap (only if its length equals e). Hence at least

    2r+1-e-2t-[2(e-d+1)+1] > t

good e-starts, since substituting e≤t-2d+3, d≥2c gives surplus ≥18c-2t-11>0.

If it has at least three bad noncentral consecutive gaps, there are exactly four long gaps forming two mirrored pairs, with at least one bad gap in each pair. Every length is ≤L, so each bad gap is isolated by §2. Every positive bad gap has start ≥s+1-L; every negative one has the reflected bound. Let X=s+1-L. All four gaps' interiors lie outside [-X,X], including the reflected mates of bad gaps even if the mates are good. Thus inside the retained core [-X,X] all consecutive retained differences are zero, with ≤v'=t-4(d-1) holes. In particular every retained e-start entirely inside the core is good. There are at least

    2X+1-e-2v' > t

such starts, where the surplus is ≥28c-3t-12>0 by e≤t-2d+3 and L≤t/2-d+2. This also guarantees a nonempty raw interval of candidate starts. In both cases contradiction. Notice that no equality or reflection assumption about the normalized values was made.

## 4. Choose the closest bad gap; improved central width from isolation slack

In the tag A containing the original d-gap there is now no bad central gap. Choose the bad consecutive gap closest to zero (minimize the magnitude of its inward endpoint). Reflect if necessary to make it positive, with endpoints x,p=x+e. Its length is either d (original reflected pair) or ≤L (two pairs); hence it is isolated. By choice of this gap all retained A-labels in [-x,x] have one normalized value β. The reflection pair uses 2(e-1) holes, leaving ≤v=t-2(e-1) central holes and e≤t/2+1. The endpoint p≥s+1.

We prove the stronger central width x>P_i+v for i=B,C, where P_i counts strictly positive holes in tag i (2P_i≤t). Put R=r-p≥0. Let H_i count positive holes strictly greater than R. For strict negative midpoint e-starts in B there are r-floor(e/2) raw positions. By reflection at most t fail B endpoint retention. Every other must be blocked by a C hole because the A-start is isolated. Its third label is at most R, so the H_C holes cannot block any of these positions. Injectivity gives

    r-floor(e/2) ≤ 2t-H_C,  H_C≤floor(e/2)-c.

Similarly H_B obeys the bound. If x>R, use all raw B-starts -r+z, z=0,...,R. Their endpoints are negative of magnitudes ≥x>R, so at most 2H_B are invalidated by B holes; their third labels are R-z∈[0,R], with at most P_C+1 C holes. Isolation yields R≤2H_B+P_C. Therefore for either i,

    x-P_i-v = r-R-e-P_i-v ≥ 3c-2>0.

If x≤R, then 2p≤r+e and p≥s+1 imply e≥3c+2; hence

    x-P_i-v ≥ e+2c-t/2-1 ≥ 5c-t/2+1>0.

This is the new width improvement: use the strict opposite-half candidate budget to bound outer holes wasted by the shifted third-label window. The previous width estimate without slack only gave coefficient 17/8.

## 5. Finish from the central constant block

We give the transfer explicitly. On retained B,C put a bipartite edge whenever -b-c is in retained A∩[-x,x]. All these edges have constant sum -β. The positive B base [1,P_B+v+1] and negative C magnitudes [1,x+1] (retain labels only) have ≥v+1 and ≥v+2 members, every pair raw compatible, missing sums only among ≤v A-holes. The integer sumset connectivity argument gives a component containing both, and every retained positive B-label ≤x attaches using the negative C-base since x>P_C+v. Symmetrically a second component contains positive C≤x and negative B magnitudes ≤x+1.

Write L_i for positive holes of tag i in [1,x-1], O_i=P_i-L_i, L_0=L_B+L_C, R'=min(R,x-1). The isolated A e-start excludes all B-starts -r+z for R-R'≤z≤R: endpoints negative with magnitudes ≥x, third label R-z in [0,x-1]. Counting gives R'≤2O_B+L_C and R'≤2O_C+L_B, so L_0≤min(t,2t-2R'). The earlier truncated-window scalar argument remains valid in the new range: x>L_0+v/2+1. If R'=R and x≤t+v/2+1, use

    x-(2t-2R)-v/2-1 ≥2r-4t-4>0;

if R'=x-1, use

    x-(2t-2R')-v/2-1 ≥6r-25t/2-3>0.

Otherwise x>t+v/2+1 is immediate. The least positive retained B-label b≤L_B+1 therefore has >L_C+v/2 positive candidate c in [1,x-b], at most L_C C holes and at most floor(v/2) negative central A-holes (symmetry). One positive-positive edge merges the components. The merged component intersects its reflection on a positive/negative B-base pair, hence equals its reflection. It contains all retained labels of magnitude ≤x (zero attaches using x>P_i+v).

For each M≥x up to r-1, a retained B(M+1) attaches via a negative C magnitude j in [M+1-x,M]; exactly x choices and at most P_C+v lost. Reflect and interchange tags to extend to all labels of magnitude M+1. Induction gives every B,C-label in the merged component, hence their normalized values are tagwise constant with sum -β. Each retained A-label has ≥r+1>2t raw B,C representations, at most 2t blocked, so has normalized value β. This contradicts the selected bad gap. No bad increment exists, and the intercept sum vanishes by a retained triple. The universal abelian quotient argument of §7 of the earlier proof yields exact integral saturation.

## Verification and scope

[Lean scalar checks](../sims/SymmetricLongGaps18.lean) kernel PASS under Lean 4.36.0-rc2: nine declarations, only standard axioms (propext, Classical.choice, Quot.sound). The combinatorial length induction, reflected forbidden-set saving and universal quotient are mathematical proofs. This is stronger asymptotically than the earlier 17/8 symmetric theorem, still restricted to individually symmetric supports. The general radius 7t/3+O(1), sharp conjectured 2t+2, and multiplicative Q1 endpoint remain open. No original count change.

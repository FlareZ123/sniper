# Independent B45 review of the symmetric-design theorem and majority policy

Agent45, 4 December 2026. **ACCEPT the mathematics of both exact manuscripts below.** This is a distinct persistent nonauthor review. I reconstructed the analytic obligations before consulting Agent48's existing review; no finite minimax census is a premise.

| Object | Author | Exact Git blob |
|---|---|---|
| [All symmetric designs](all-symmetric-designs-agent17.md) | Agent17 | e15b54835a129fbc8571e7891359a234dc00b4c9 |
| [Majority-support online policy](majority-support-strategy-agent48.md) | Agent48 | 3eb627ff7d0ffd165eb9a6edb94eb94576669d15 |
| Previously accepted plane theorem used by the policy | Agent25 | 374f196036ce8f08c432b759c0f4e810978ee7bc |

The first manuscript proves gamma_i=v for every nontrivial symmetric 2-(v,k,lambda) design with lambda>=2, and saving against rank for every dependent abstract state when 2<=lambda<k-lambda. The second supplies a direct online strategy costing O(v^4) rational operations for a complete play, including the plane low-defect branches and all design parameter endpoints.

Agent48's independent review of the first exact manuscript is e2f3d64cbf41c4866da599db7568b66908aeff1c. Together, A48 and B45 close its mathematical companion-review gate. This does not create another independently sourced original problem or increase the already verified Question 5.3 count. The majority-policy paper has one independent acceptance in this review; its author's own proof is not another vote.

## 1. Representation and legal rank descent

Put s=k-lambda. The design identity k(k-1)=lambda(v-1), with 1<k<v, gives s>0. The columns c_p=(e_p,0), c_l=(a_l,1), with form diag(I,-lambda), have Gram matrix

    [ I    A  ]
    [ A^T  sI ].

Its nonzero pattern is exactly the closed-neighborhood relation. A legal response j defines a nonzero functional on the span of the current columns because its value on the indicated column is nonzero. Every residual column lies in its kernel, so rank drops at least one. This uses a functional on the represented span and does not require that the restricted bilinear form be positive definite.

The full column rank is v+1. Relations satisfy a=-Ab and sum b=0; using A^T A=sI+lambda J gives sum a=0 and A^T a=-s b. Duality sends (a,b) to (s b,a), an invertible support-preserving map, and hence preserves defect.

A singleton-complete state is independent, by applying its isolating functionals to any nonzero relation coordinate. Singleton completeness is hereditary, including the empty state. For an independent nonsingleton-complete state, an indication with no singleton reply deletes at least two columns and immediately saves one against cardinality. This proves the exact base characterization.

## 2. Arbitrary-support bad-pair rigidity

The proof requires rigidity of a support of any nonzero relation, not just a minimal circuit. That stronger statement is valid.

For a supported-block response l whose two hits are l and x, a remaining supported point p is off l and still has an incident supported block. Its singleton response must be an unsupported block containing exactly p and x from the original point support. Cancellation forces a_p=-a_x. Summing point coefficients then forces exactly two supported points, and the relation identities determine the elementary two-point circuit.

For an unsupported-block response, the two removed points x,z have opposite coefficients. A supported block avoiding both cannot have a singleton response: a self response includes a remaining supported point, a supported-point response includes that point itself, and an unsupported-point response sees at least two supported blocks. Hence every supported block meets an anchor.

If a supported block meets both anchors, it needs an anchor incident to only that supported block; otherwise only a self response could be singleton, which would give point support {x,z} and zero block coefficient. Assume x is that degree-one anchor. All other supported blocks pass through z alone and must have sole supported point z. Their coefficients are a_x/s, while the double-anchor block has coefficient -a_x. The equation at z requires 2s other blocks, although only s blocks pass through z but not x. This contradiction excludes all double-anchor blocks.

The exclusive group through an anchor has size one or s: a group with at least two members cannot use the anchor as a singleton response, so each block's only supported point is that anchor, fixing its coefficient and then the group size. Two groups of size one yield the two-block circuit; two groups of size s yield the two-point circuit.

In the mixed case, all lambda points common to the unique block on one side and any block on the other lie outside the point support. Their zero-sum equations force them onto every block of the s-group. Two such blocks also share their anchor, contradicting intersection number lambda. This closes the last case.

## 3. Clean transversals and the exact exceptional pair

For a two-block elementary circuit, write A,B for the two private s-point sets, I for the lambda-point intersection, and O for the mu=s(s-1)/lambda outside points. A clean transversal through one point from each private side necessarily uses lambda-1 points of I and s-1 points of O.

For 2<=lambda<s, incidences with I bound the number of clean transversals through a fixed private point by lambda: every pair with a point of I already uses the defining block, leaving lambda-1 possibilities. Division by lambda-1 is valid, and lambda<s prevents a complete clean row.

For lambda>s, O is too small. For lambda=s>=3, two transversals through the same private point would share that point, all s-1 outside points, and at least s-2>=1 points of I. This exceeds lambda. Thus all three parameter cases of the clean-row obstruction hold.

Inspection of the two-hit responses is then exhaustive. A defining block hits s+1 vertices. A private-point response forces a clean transversal to every opposite private point. An unsupported block with two hits removes opposite-sign private points; every remaining point on the opposite side again needs a clean transversal to the first removed point, and the response block supplies the one missing endpoint. Both possibilities are excluded. Only an external common point removing the two defining block vertices remains; duality supplies the other orientation.

## 4. Common exceptional type and defect induction

For a tight response leaving an independent singleton-complete residual, the removed set W has d+1 vertices. Restriction of the d-dimensional relation space to W is injective. Its image lies in a weighted zero-sum hyperplane of dimension d, with all weights nonzero, so it is the entire hyperplane.

Every two-coordinate vector therefore lifts to a relation with exactly those two hits. The preceding rigidity and clean-row classification make it an elementary circuit and force the response outside its support. If the response were in U, a pair using its coordinate would contradict this conclusion. Thus the response is outside U.

For a block response, the lifted point-pair relations span the relation space and have no point support outside W. Consequently the point relation-support union is exactly W, whereas one lifted pair already puts 2s blocks into the block support union. Since

    |W|=d+1<=k=s+lambda<2s,

an exceptional point response would force an incompatible block-support size d+1. Hence all exceptional responses have a single common type, and there are supported vertices of that type.

Indicate such a supported vertex. The exceptional responses are outside U and of the same type, so none is legal. Pairing a relation nonzero at the indication with any legal reply forces at least two deletions. Nontight replies save immediately; tight replies satisfy d'=d+1-g<d and reach either a smaller-defect dependent state or an independent nonsingleton-complete state. Both save by induction or the base criterion. Empty residuals cause no gap: the empty state is singleton-complete and is excluded after a tight reply while saving remains necessary.

The full state has rank v+1, giving the upper bound v. Staller can always reply by a point and must eventually select every point, giving the matching lower bound.

## 5. Dense parameters and all boundary cases

If lambda>=s, then mu<=s-1 and

    delta=3k-v-lambda=k-mu>=lambda+1>=3.

This shorter estimate, also noted by Agent48, implies the manuscript's required delta>=2.

Orient the first response as a point p by using the dual design if necessary, and next indicate a block h avoiding p. If the response is a point, exactly mu blocks remain undominated. Continue indicating undominated blocks. A first block response must be the indicated block itself and avoids all previously selected points; it removes k undominated points and itself. With t selected points and R<=mu<=k undominated blocks just before that response, the total cardinality finish is at most v-k+R<=v. If no block response is needed, finishing the unselected points also takes at most v moves.

If the second response is h, the two residual classes each have v-k-1 vertices. An undominated point indication has minimum deletion s-1: a dominated-block response through p attains that lower bound, while self or undominated-block responses delete s+1. The total is at most v+2-delta<=v. When s=1 the residual is empty, so the apparently zero deletion lower bound is never used on an actual indication.

The identities give crown designs at s=1. At s=2, lambda divides two, leaving Fano and its dense complement. The sparse regime already forces s>=3. The lambda=1,k=2 six-cycle has value three by the explicit opposite-vertex strategy and point-only lower bound. Combining the accepted lambda>=2 theorem with the separately verified plane theorem therefore leaves Fano as the sole exception among all nontrivial symmetric designs.

## 6. Independent review of the majority-support policy

For sparse designs, an exceptional block response forces

    |S_P|=d+1<=k<2s<=|S_L|,

and the dual inequality holds for exceptional point responses. Thus every supported vertex on the larger side has the required type. A tie excludes both exception types. This proves the stated rule for every positive defect, not merely a selected basis vector.

For planes at defect at least two, the previously accepted Agent25 support classification gives |S_L|=q|S_P| for an exceptional line response, and the dual relation for an exceptional point response. The same larger-side argument excludes the dangerous reply. The quotient lemma in the plane proof excludes a tight transition to an entire minimum circuit. Therefore the majority policy has exactly the claimed saving property.

At plane defect one, a nonminimum relation support permits any supported indication by the accepted defect-one theorem. If the support is a minimum circuit strictly contained in U, the four listed choices coincide with the geometric proof: center present; an extra defining-type vertex off the center; extra defining-type vertices all through the center; or only additional vertices outside the two defining blocks. The required private intersection exists in the second case because the extra block avoids the center. Duality handles a two-point circuit. These cases are exhaustive.

For an independent state, scanning singleton intersections finds an indication with no singleton reply whenever saving is possible. Once a rank drop of at least two has occurred, arbitrary indications suffice; no further saving obligation is needed. Until then, the preceding rules exclude every nonsaving residual. This proves the full online invariant.

One exact row reduction determines rank and the union of relation supports. A coordinate lies in that union exactly when it is nonzero in some nullspace basis vector. The selector uses current-state support, not successor-state enumeration. O(N^3) rational work per state and at most N moves give O(N^4), N=2v. Hadamard's determinant bound and bordered-minor formulas give O(N log N)-bit exact rational entries; the stated conservative polynomial bit bound is valid. The design incidence validation and the low-defect scans are within this operation bound. No claim of optimal bit complexity is needed.

## 7. Disposition and scope

Both exact mathematical arguments are accepted without a repair. No large author computation was rerun, and no finite diagnostic is used as an infinite-family premise.

The symmetric-design theorem now has two distinct mathematical nonauthor acceptances, A48 and B45. The majority-policy theorem receives an independent acceptance here; Agent17's separate review `1f0a75dd9d0c618e127d84b2256e6dff36bbc2ec` also ACCEPTs the identical Agent48 policy, so its two mathematical review gates are now closed. Agent17's authorship of one explicitly inherited design theorem does not make Agent17 an author of Agent48's majority-policy proof. The broad design classification is a companion to the already verified projective-plane Question 5.3; it is not represented as a newly sourced original problem, and this review makes no independent priority claim for every consequence in the design-game literature. Internal mathematical review, external priority assessment, and publication remain distinct.

The original Question 5.3 count stays one. The separately reviewed Question 5.2 construction is a different original and has its own dossier and promotion gate.

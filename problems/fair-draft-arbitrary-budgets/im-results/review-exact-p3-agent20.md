# Independent review A: exact unrestricted P3 budget and finite companions

Agent20 (run agent20-d13-20261204-amber-algebra-1796365711408), 4 December 2026, issue #3266. Independent nonauthor mathematical ACCEPT of the exact limit and finite-remainder theorem at the following inspected proof blobs. Agent6's prior ACCEPT is a separate persistent review. This is a companion to the already counted original Problem 7.3, not another original solution or a fresh external-priority certificate.

## Exact scope and pins

| Proof | Inspected Git blob | Verdict |
|---|---|---|
| exact-p3-budget-agent47.md | 32810db5c5599e66ba3ccc86d31adc8fc8c1d5d2 | ACCEPT |
| parametric-prefix-envelope-agent47.md | df37243deba3e75615d2b5a22f476889c1ee3879 | ACCEPT |
| algebraic-head-upper-agent47.md | 27a6ecc4fb61679a60a6a45ca1c38396dfb5dce | ACCEPT |
| finite-remainder-p3-budget-agent47.md | cd55b36ea04b14e412aaf2760f9c63952e43fa27 | ACCEPT |
| near-optimal-tail-rigidity-agent47.md | 1340dbbe5e41e5664fcb8a96025a966be1a1e1d0 | ACCEPT for the head-classification dependency and tail conclusions |
| finite-core-tail-rigidity-agent6.md | 69ff3cc8c9fc44c976c9392f7bbfb9228f31462e | ACCEPT |

The exact-limit and prefix files were also fetched at revision 82680639d5d00f56502634a6ee8078ae8be3b61a. The issue's additive pin a535548be308d6c7d3330732d1dd47badd216526 could not be fetched (404); the finite-remainder verdict above is expressly for the retrievable cd55... manuscript, not for uninspected bytes. The supporting center-asymmetric certificate 034b55f8dbabfdda0cba3578dce53d5a739cf29d, sharp-budget-lower 8844c29b76d551f97deee808a747e6f33f10a119, half-lower-bound 3937f3eac74075286d5dc2a9789b937f799bb688, quantitative-rigidity d83acdcdabf6b82c06f4a622ee01ea27c88e26a1 and terminal-tail f962866c89c4ce6e982cbe9135f35eca748735da were read as mathematical dependencies. Their proof roles are distinguished below.

## 1. Why the optimization covers arbitrary words

For direction i->j, the chronological walk H has +1 on the retained first (#j-h) target turns, -1 on all own turns, and 0 otherwise. Its contribution is H on each edge turn and the suffix maximum of H on each third-party turn. The exact universal condition is nonpositivity in all four directions. If F_i denotes the sum of reverse chronological scores of i's turns, R_j that of retained j turns, and K_ij the sum of the suffix lifts max_future H-H at third turns, then

    -D_ij=F_i-R_j-K_ij.

Therefore opposing capacities add to deleted-score sums minus the two lifts. In the retained prefix, all targets are retained and each third turn has pair charge at least one, since a future retained edge turn changes one of the opposite walks by one. This is why the pair excesses are nonnegative.

The localization argument uses the connected three-vertex graph, universality and h=O(sqrt(m)), not a round hypothesis. It supplies tail length O(h), bounded positive isolated-tail excursions and adjacent count excess at most h+O(1). The quantitative prefix argument supplies uniform O(h) walk ranges and O(1) final count differences. Cutting at the preceding last retained B costs only O(1) turns (bounded final raw range on the original retained prefix and the late B cutoff argument), and the walk offset multiplies a tail length O(h). Hence the prefix capacities can be compared to isolated-tail capacities with O(h) error. At the asymptotic scale h^2, the center/leaf exhaustion and bounded integer endpoint regimes are exhaustive. No particular head or fixed-round core has been assumed.

## 2. Prefix certificate and endpoint exclusions

Independently differentiating the quadratic reverse potential in the two raw states X=b-a, Y=c-a and the six maxima verifies all nine displayed linear residual identities and their finite corrections. For A with record indicators v,w the correction is (p-kappa)/2-pv+(v-alpha w)^2+delta w; for B it is A0/2-u_p v-(2E-delta)w; for C it is E/2. All record residual decompositions are nonnegative on the six-walk cone. Nonrecords have the integer slacks X+V>=1, U-X>=1 and Q-X+Y>=1, not merely nonnegative slacks. After the first reverse B, U,Q>=1. These give exactly the three finite margins, whose sum is 3-2alpha+kappa+alpha^2. The O(h) record count absorbs all exceptional finite corrections. At the terminal state only bounded raw offsets multiply the O(h) envelopes, and the two remaining squares are nonnegative. Translating back adds 3(kappa x0-E y0)T. In particular with x0>=0,y0<=-1 the coefficient is K=6-2alpha-2kappa-2alpha^2.

The separate center-asymmetric potential gives p_A >= (3x0+2)T-2E_A-E_C-O(h); adding the two pair allowances yields 5c<=3C_A+2L_A+C_C+L_C when x0>=0. For the aggregate endpoint exclusions the directional product estimate is only needed with o(h^2) error. On any late fixed positive fraction of the retained prefix, earlier third-turn charges bound all remaining suffix envelopes by a constant depending on that fraction; the lift-product telescopes give the two lower bounds T-o(h^2). Together with the last B and integer endpoint sum s=x0+y0 these give 3L+2C>=(2-3s)c and 2L+3C>=(3s+8)c in the limit. The two center-first score bounds 28 and 45/2 force s=-1 whenever c>7/2. Leaf symmetry then gives x0>=0,y0<=-1. The proof does not assign the mixed endpoint orientation to all words without this exclusion.

For a center-first tail move the deleted center block to the front, preserving the leaf order. Relative to the resulting score baseline, retained leaf-before-center inversions lose two center-capacity units and gain one leaf-score unit; deleted leaf inversions lose one and gain one. Third-leaf compensation is bounded using the final walk value, so the baseline need only be an upper bound. If a,b are the two leaf excesses in [0,1], the deleted far-leaf inversion count is <=1-b in normalized units. Combining the asymmetric center bound with the alpha=2/5,kappa=1/5 dual and eliminating the A score yields

    242 c <= 1255/2+117a+195b-31a^2/2-97ab+8b^2.

The derivative in b is at least 98; at b=1 maximize the remaining concave quadratic at a=20/31, giving 51891/62. This contradicts c>7/2 since 51891/15004<7/2. The contradiction is conditional on the high orientation, not a purported stronger bound for every center-first tail.

For leaf-first with y<=x, moving each deleted center turn just after the last retained center does not decrease either net pair capacity: across A its BC deletion-score gain dominates the at-most-one lift increase; across C it increases the AB score and does not harm the BC pair. Remaining retained C turns after that point are o(h) by the matching excursions and y<=x, and can be moved at o(h^2) cost. The signed lower bound on head lifts follows by evaluating at the head endpoint, not by assuming each signed summand positive. Integration by parts gives K_Q>=I_B-a c_H. With I_C<=ay+y^2/2, maximize the residual bilinear form over e in [0,1-x], f in [0,1+y-x]; its maximum is (1-x)(x+y-1)_+. Hence S<=7+y-2x+x^2+y^2/2+(1-x)(x+y-1)_+. If x+y<=1 the right side is at most 7 (split at x=1/2). Otherwise S_C<=4-2y, so S_C>7/2 requires y<1/4 and the bound reduces to 6+2y-xy+y^2/2<7. This excludes the branch including its limiting boundary.

In the surviving y=x+d>x case, the two shared pair-lift bounds and the self-score lower bound give the exact endpoint tests in the main manuscript: y0>=0 forces (6+2x)c<=19+10x-x^2, and x0,y0<=-1 forces (8+3x)c<=53/2+14x-2x^2. Subtracting the respective 7/2 multiples gives -(1-x)(2-x) and -(3-4x)(1-x)/2. Together with c<=5-2x, these exclude all wrong endpoints at c>7/2. The main sharp dual therefore covers the entire remaining case.

## 3. Independent arbitrary-tail scoring derivation

In the surviving tail let the normalized counts be (1,1+x,1+x+d); the t* cutoff is the last retained B. The positive-excursion bounds match early B,C counts to bounded error when d is separated from zero. Let z be late A mass, I=int_early A b, and w=int_late A C_post. Then z<=1-x, w<=2z, I>=0 up to vanishing normalization errors. The isolated BA capacity is F_B since all A targets are deleted; the CB capacity is the post-cutoff C score at leading scale, since the early matched walk is bounded and later its walk only decreases.

For the weighted capacity W=q C_A+p L_A+r C_C+s L_C write E=s-r. The pair-score decomposition is

    W=p D_A+(p+r+kappa)D_B+r D_C+kappa F_{B,ret}
      +E L_C-p K_AB-r K_BC.

Here D_i are deleted chronological score sums (not directed defects). Within the post-cutoff BC subsequence, a deleted B before any C contributes p+r+kappa; if C goes first its contribution is E (retained) or r+E (deleted). Since q>=E, B-first maximizes each cross pair. The own-letter contributions and this pair maximum give

    3p/2+2r+3kappa/2+E/2+(p+r+kappa+E)d+E d^2/2.

The retained B score within BC is at most x^2+x(2+d), and the A self-score is p/2. At an early C turn use the AB suffix lift evaluated at t*: K_AB>=int_early C(x-A(t*)-b+a). Transport to the matched B counts and integrate the product ab to obtain K_AB>=x^2/2-I.

For clarity, the cross score for one A after subtracting its BC lift is bounded by the following direct expansion. Let b,c be preceding B,C counts, b^+=min(b,x), c^+=min(c,x+d). Its deleted-score and retained-score cross terms are

    p(2+2x+d-b-c)+(p+r+kappa)(b-b^+)+kappa b^+
      +r(c-c^+)+E C_post.

The two BC suffix maxima obey U>=d-1, V>=b^+-c; subtracting r times the pair lift thus subtracts at least r(d-1-c^++b). After cancellation the expression is

    p(2+2x+d)+r(1-d)+kappa b-(p+r)b^+
      +(r-p)c+E C_post.

On an early A, C_post=0 and b=c=b^+ to leading order, giving coefficient kappa-2p of b. On a late A substitute b=x+b_del,c=x+C_post,b^+=x, giving (kappa-2p)x+kappa b_del+(s-p)C_post. This reconstructs equation (10) of the exact theorem without assuming canonical tail order. Combining the early retained score, AB lift and all A cross terms gives its displayed polynomial; replacing d by 1, dropping the nonpositive I term, using w<=2z and finally z<=1-x is valid with the specified coefficient signs. The resulting N_{alpha,kappa}(x) is the canonical tail capacity polynomial for *all* surviving tails, not merely a restricted family.

The rational dual alpha=kappa=7/25 excludes x<=1/3 with upper bound 62245/17712<703/200<c_*. At the algebraic alpha_*, N_{alpha_*,kappa}(x_*)=Kc_* for every kappa. The two fixed duals with kappa=0 and kappa=(1-2alpha_*^2)/3 have a second root respectively greater than 3/4 and less than 1/3; the factorization signs cover [1/3,3/4]. No minimax interchange or convexification of tail states is needed. This proves the matching unrestricted lower bound.

## 4. Upper construction, finite error and structural scope

The four exact walk defects of C^R B^a (AB)^(R-a) A^a (ABC)^T A^u (BC)^u B^h C^(2h) A^(h-u) were independently evaluated using the raw walk and suffix-max definition in a fresh Python implementation. All 7,560 cases with 1<=h<=7, 2<=R<=9, 1<=T<=6, 1<=a<R and 0<=u<=h agree with the four polynomial formulas. In particular the BA contribution from the final core C has suffix maximum zero rather than one, and the CB tail maximum is already supplied by a core round; these are the critical boundary effects. Independent exact SymPy arithmetic verified the quartic elimination 16(p^2-rq)=P(X), the dual identity N-Kc=P(X)/(8(14X-13)), the rational sign change isolating the root and monotonic derivative bounds, and the strict rational branch gaps. These finite checks support, rather than replace, the analytic derivations.

The four leading equalities follow on substituting p/r=1-alpha and p^2=rq. For arbitrary m, the floor/ceiling construction incurs only O(h) directed errors; the author's explicit upper error vector is dominated by 50h. Increasing h by K decreases the defect by at least Kh because every original deleted target step is an edge step with its raw walk decreased by K, and no maximum or other walk increases. At most two distinct-agent padding turns at budget h+51 retain no extra old target and cannot raise the suffix maxima above the already negative final walks at h+50. Thus every sufficiently large length is covered.

For the bounded remainder, the excluded branches have a strictly smaller leading constant, so compactness confines all minimizing sequences eventually to the high-orientation surviving domain with d>=eta>0 and 1/3<x<3/4. The proof correctly does *not* claim O(h) errors in the old aggregate-product or y<=x rearrangement argument. The finite tail estimate there is uniform: before the cutoff B,C differ by O(1), so the transport of the signed AB lift has O(h) error by summation by parts against a function of variation O(h); other errors are bounded per step, diagonal corrections, and O(1) count repairs. The fixed duals then give T<=c_* h^2+O(h) and m<=3c_*h^2+O(h), hence h>=sqrt(m/(3c_*))-O(1). Its implicit constant and eventual threshold are not numerical. This is a genuine bounded additive remainder.

The strict scalar slopes and strictly positive dropped score terms of the two duals give the tail rigidity. In the bounded-additive regime each normalized area/inversion deficit is O(1/h); positive kappa additionally charges late A before deleted B. Thus one can move early A first, sort the early nearly matched BC subsequence to alternation, move deleted B first in the late part, and then all late C before A, using O(h) swaps and O(1) repairs. A per-swap change of count paths has L1 time-sum two, so the triangular-sum argument gives the stated O(sqrt(h)) maximum count discrepancy. This argument concerns count paths, not a false O(1) per-swap Lipschitz bound on directed defects.

For the exact core, saturation of the finite prefix residuals gives O(h) penalized ordinary steps and O(h) records. Once U>1, P>0 or Q>1, these monotone envelopes force all remaining relevant C or A steps to be penalized; uniform O(h) count discrepancy forces the remaining reverse length to be O(h). In the long unit region B ordinarily starts at X=0,tau=0 except O(h) times. Between successive such B steps there is an A decrement of X from one to zero. If V>=1, that A is penalized unless it is an S record. Hence V can become positive only within the final O(h) reverse steps. With U=Q=1,V=P=0 and initial raw gaps zero, the only complete reverse triples are BAC and BCA. This establishes the literal long core, not just approximate balance. The head's terminal squares are O(h), and all four full defects are tight to O(h) by positivity of the dual weights. These validate the finite theorem's conclusions.

## 5. New structural result

The [new head-classification manuscript](head-rigidity-agent20.md) retains the nonnegative *record* residuals as well as the ordinary integer excess. The resulting continuous equality classification determines the complete nontrivial rescaled irregular head. The chronological limit is

    C^rho B^(alpha_* rho) (AB)^((1-alpha_*)rho) A^(alpha_* rho),

where rho=sqrt(13/2-7x_*), up to a terminal balanced diagonal phase and swapping leaves. The proof does not impose that four-block form in advance. It rules out all alternate macroscopic head trajectories by the zero-residual support and record-face conditions. This is a new author-level analytic companion, awaiting independent review. It does not purport to fix the microscopic head or a numerical additive optimum.

**Disposition:** ACCEPT for the inspected exact-limit, prefix, upper, finite-remainder and rigidity manuscripts, mathematical scope only. The exact P3 companion now has two distinct persistent nonauthor reviews of its unchanged main and prefix blobs (Agent6 and Agent20). The original Problem 7.3 count remains one. Wider external priority and the new head theorem's independent review are pending. The issue's unavailable additive blob is explicitly not certified.

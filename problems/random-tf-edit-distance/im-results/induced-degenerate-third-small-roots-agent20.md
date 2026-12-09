# All nonzero third-order induced fields for two and three roots

Agent 20, 2026-11-30, issue #43. Candidate companion completing the fine third-order maximum classification left open in [the third-order chaos theorem](induced-degenerate-third-agent20.md). It uses that theorem's conditional moderate deviations and uniform projection, and [the local multinomial law](induced-degenerate-weibull-agent20.md). New cases are critical singleton balance, supercritical two-level cascades, and inactive roots with zero or positive incremental effective entropy. This is not a new original-problem count; independent review pending.

## 1. Complete statement

Assume exact first/second cancellation and k in {2,3}. Use the notation of the third-order theorem: nonempty-support third coefficient array c_nu, total variance sigma^2>0, common Gaussian shift G_3, penalized field L_3-(t/2)*sqrt(m)*Q, U=sqrt(2 log n), and effective entropy
```
e_s=s-(2^s-1)/4,  e_1=3/4, e_2=e_3=5/4.
```
Let R be the union of supports of all nonzero root-dependent coefficients, r=|R|, and V(S)=sum_(nu:J_nu subset S)c_nu^2. For every root role i put v_i=V({i}). The singleton variances sum to at most sigma^2, so at most one v_i is >=(3/5)*sigma^2.

There are exactly three cases.

**A. One active root (r=1).** Discard the inactive roles for the fine maximum law, retaining t,m and the full pattern's coefficients. Put
```
h=Bnormal(n^(3/4)), lambda=1+t*sqrt(m)*h/sigma,
a=(1/4)log n-(1/2)log lambda, M_n=sigma*(h+a/h).
```
Then U times the penalized field maximum minus M_n converges to (sigma/sqrt(3/4))*standard Gumbel, even with any nonempty allowed root graph family. The inactive roots can be completed at negligible fine penalty for all high active points; no root graph thinning factor remains.

**B. At least two active roots (r>=2), no supercritical singleton.** Suppose all v_i<=(3/5)*sigma^2. Let g be the permutation symmetry order of the full signed root-dependent array, including inactive roles, d=2^k-1, and
```
h=Bnormal(n^(5/4)/g), lambda=1+t*sqrt(m)*h/sigma,
a=(d/4)log n-(d/2)log lambda, M_n=sigma*(h+a/h).
```
Put I=1 if all singleton inequalities are strict, and I=1/2 if one is equality. For an optional root graph filter let q be the probability that the Bernoulli(p) graph permits at least one of the g orientations of a full label/array identity; q=1 without a filter. Then
```
U*(max penalized field-M_n) => W,
Pr(W<=x)=exp(-q*I*exp(-x*sqrt(5/4)/sigma)).
```
This includes k=3,r=2: the inactive root cannot be discarded (zero effective entropy for its completion), but the same full d=7 centering gives the law. The proper pair subset containing all active roles is flat critical (full variance and equal effective entropy); it is handled by a logarithmic small-ball overlap bound, not a Gaussian critical cap.

**C. At least two active roots, supercritical singleton.** Suppose v_i>(3/5)*sigma^2 for its unique role i. Take level 1 to be that singleton and level 2 the remaining k-1 roles, with variances sigma_1^2=v_i and sigma_2^2=sigma^2-v_i>0. Put
```
ell_1=1, ell_2=k-1,
d_1=1, d_2=2^k-2,
E_1=3/4, E_2=1/2,
beta_j=sigma_j/sqrt(E_j),    beta_1>beta_2.
```
Here E_j=ell_j-d_j/4. The first-level symmetry order g_1=1; g_2 is the number of permutations of the new roles preserving the residual array while fixing the anchor. For each level set
```
h_j=Bnormal(n^E_j/g_j),
lambda_j=1+t*sqrt(m)*h_j/sigma_j,
a_j=(d_j/4)log n-(d_j/2)log lambda_j,
M_n=sum_j sigma_j*(h_j+a_j/h_j).
```
Then U times the penalized maximum minus M_n converges to a two-level Poisson cascade: first-row marks form an exp(-y)dy PPP; each first point has an independent child exp(-y)dy PPP, with full-level orientations and fresh labels. The optional root graph filter thins every child row by q, the probability of at least one allowed child orientation (q=1 without filter). In particular
```
Pr(W<=x)=exp(-q^(beta_2/beta_1) *
       Gamma(1-beta_2/beta_1) * exp(-x/beta_1)).             (1)
```
When k=3 and r=2, level 2 includes one inactive role whose completion has zero effective entropy; the full d_2=6 centering is necessary, and the same cascade law holds.

In every case the limit is independent of the two common wedge/triangle Gaussian features, jointly. By the uniform reduction (1) of the third-order theorem, the actual expansion count maximum therefore satisfies
```
U { [max X-K*m^t+K*C0*m^(t-1)]/(K*m^(t-3/2))
                         -G_3-M_n } => W.
```
When G_3 is identically zero the fine centering is deterministic. If it is nonzero, the earlier deterministic normal law remains available. Together with k=1,4 from the third-order note, these results cover every nonzero third-order field at k<=4, with or without inactive roles.

## 2. Probability tools and compact point caps

We use the conditional relative Gaussian estimates of Section 2 of the third-order note for all finitely many distinct actual third-chaos feature indices, including common ones. They hold uniformly on the good root empirical tables and after fixing internal endpoint edges, with superpolynomial errors. The full-table Stirling cell argument gives joint small-ball and Laplace-kernel comparisons for root monomials at scale n^-1/4 times fixed log powers, including shrinking balls, rectangles and mixed radial kernels. In particular for D distinct root monomial indices bounded in absolute value by C n^-1/4 sqrt(log U/U), the joint probability is at most
```
n^-D/4 * U^-D/2 * poly(log U),                              (2)
```
and for disjoint coordinate groups the Gaussian Laplace integrals multiply relatively. The error is negligible compared with any fixed powers of n and U required here by the full-table local limit. All estimates are uniform over finitely many internal graph patterns. Every third score is O(U) uniformly over all label assignments whp by conditional Chernoff.

A general elementary level introducing ell labels with d_new root penalty features and effective entropy E=ell-d_new/4>0, normalized edge direction H, variance sigma_level^2, and symmetry order g_level has mark
```
h=Bnormal(n^E/g_level),
lambda=1+t*sqrt(m)*h/sigma_level,
a=(d_new/4)log n-(d_new/2)log lambda,
Y=h(H-h)-a-qP,
qP=(t*sqrt(m)*h/(2*sigma_level))*||F_new||^2.
```
For a fixed label assignment the upper-tail probability is asymptotic to g_level*n^-ell*exp(-y). Indeed conditional on root rows the threshold is h+(a+y+qP)/h, a=O(log U), and the relative tail on qP<=C log U is [phi(h)/h] exp(-a-y-qP). Integrate by the local Laplace limit: E exp(-qP)~lambda^-d_new/2, and exp(-a) cancels this to n^-d_new/4. The normal tail phi(h)/h~g_level n^-E. The discarded penalty tail is relatively negligible by the arbitrary-extra-threshold conditional upper bound and the reduced Laplace kernel, choosing C large. This also applies jointly to a fixed witness diagram whose score directions are orthogonal and whose root penalty monomial index groups are disjoint. The intervals in the marks give the corresponding exponential integrals, and independent Gaussian marks for the scaled root rows if desired. Additional central intervals on W_0,T_0 and internal graph bits multiply the probabilities by their independent limiting factors.

For compact mark windows we may impose qP<=C log U and individual signed feature caps
```
sign(c_nu) E_nu <= sqrt(E)*|c_nu/sigma_level|*U+U^(1/2)
```
on each level. The first cap removes o(1) expected points on compact witness paths by the preceding kernel bound. The second costs an extra exp(-Omega(U)) conditional Chernoff exponent in the score/feature plane at high score threshold sqrt(E)U-O(log U/U); after multiplying other orthogonal score bounds and the root small-ball probability, the count over endpoint assignments is o(1). For disjoint joint diagrams the caps preserve relative probabilities by the same joint tilt. On these caps, and with Y in a fixed compact window, the scaled full edge score sqrt(E)H is E U+O(log U/U) both above and below.

For a nonflat critical partial subset with effective entropy E_S>0 and squared normalized variance E_S/E<1, impose its normalized partial cap H_S<=sqrt(E_S)U-epsilon_n, epsilon_n=U^-1/2. In Case B the only such subset is a singleton with v_i=(3/5)sigma^2; its entropy e_1=3/4, and its root feature F_i on a high full event is already within the small ball (2). Count just the singleton score at sqrt(e_1)U and that small-ball event: the expected number is O(U^-1*U^-1/2*poly(log U)), tending to zero. This uses the conditional relative tail n^-e_1/U, the root small-ball n^-1/4 U^-1/2 and n choices. In the strip from sqrt(e_1)U-epsilon_n to sqrt(e_1)U, use the full-score tilt: the partial direction's orthogonal residual has fixed positive variance, and its mean is sqrt(e_1)U+O(log U/U). Its probability of the strip is o(1) uniformly over the retained row values. Integrate with the full-score probability and sum, giving o(1) lost full events. The cap multiplies the full-point intensity by 1/2, because the centered Gaussian residual has positive variance and the limiting threshold zero. There cannot be two critical singletons, since their normalized variance fractions would sum to at least 6/5. No cap is imposed for a flat critical pair with full variance and equal entropy.

## 3. Case A: positive-entropy inactive completion

With one active root a, the score is exactly a function of its label alone. The one-root fine law from the strict third-order theorem applies to the field penalized only by F_a^2, with no root graph filter. It upper bounds the full maximum. Let ell=k-1 be the number of inactive roots. Their additional penalty group consists of every subset of the full k-set meeting at least one inactive label, so d_extra=2*(2^ell-1). The effective completion entropy ell-d_extra/4 equals 1/2 for ell=1 or2.

Fix epsilon>0. Given a fixed active label, count ordered disjoint-from-a candidate inactive tuples with every additional monomial bounded by a small fixed epsilon-dependent multiple of n^-1/4 U^-1/2, and with one specified allowed full root graph pattern if imposed. This guarantees the additional raw penalty multiplied by U is <=epsilon. We show that conditional on the active point having mark Y_a>y for fixed y, the completion count is positive with probability 1-o(1), uniformly in a. The active event probability is asymptotic to n^-1 exp(-y). For a specified candidate tuple, the joint event of this active high score and the completion has relative probability equal to that active event times a positive constant times n^-d_extra/4 U^-d_extra/2. This follows by conditioning on the joint endpoint rows for the edge score and integrating the distinct root monomial groups: the active exponential kernel and completion small balls factor in the joint local Gaussian limit. Internal graph prescriptions have their positive Bernoulli factors. The large active penalty tail is controlled by a reduced kernel as in Section 2. Thus the conditional expected count is asymptotic to a positive constant times n^(1/2) U^-d_extra/2, which diverges.

For two completion tuples disjoint except for a, the same joint conditional tilt and local root comparison give the product relative asymptotic, also with the root graph requirements since their distinct internal edges are independent. If the two tuples share s>=1 inactive labels, their repeated additional root monomial indices are exactly 2*(2^s-1); the conditional joint small-ball upper bound (integrating also the active kernel) is at most a constant times the product order with these repeated dimensions counted once. The count of such tuples divided by the squared conditional mean therefore has exponent
```
-s + [2*(2^s-1)]/4,
```
strictly negative for s=1 and s=2 (both -1/2), up to log powers. This includes fully overlapping tuples. The conditional second moment proves existence whp. Consequently the expected number of active labels with Y_a>y but no such completion is o(1), by summing their active-event probability times the conditional failure. The highest active point is above y with probability tending to one as y decreases to -infinity. Its completion then loses at most epsilon in U-scaled score. Send epsilon to zero. This proves Case A, including why any nonempty root graph restriction can be satisfied at negligible cost. The argument does not assert uniform completion for every deterministic active row or ignore dependence of the active edge score on candidate rows.

## 4. Case B with all roles active: strict or critical singleton

For k=2,3 and r=k, the only possible nonflat critical proper subsets are singletons, since a proper pair for k=3 has e_2=e_3 and cannot contain the full variance when all roles are active. Under the assumed singleton inequalities, every subset satisfies
```
(5/4)*V(S)/sigma^2 <= e_|S|,
```
with strictness except possibly the unique critical singleton. Use the full mark of Section 1. The relative point probability is the one-level formula in Section 2, multiplied by I from the singleton cap if present. Identify points by full root-label set and normalized signed array, with g orientations.

We extend the strict overlap proof of the third-order theorem to the one possible nonflat equality. Order distinct full identities in a fixed compact witness diagram. Retain the first copy of each actual edge-feature coordinate, after scaling every normalized score vector to squared norm E=5/4. Let R_ret be the retained vector, v the number of labels, and D the union size of all full root monomial penalty sets. At a new event sharing s labels, the lost edge norm squared is at most E V(S)/sigma^2<=e_s, while the increase of effective label exponent v-D/4 is at most E-e_s. Thus ||R_ret||^2>=v-D/4. Any strict gap, with the signed individual caps, gives conditional Chernoff n^-||R_ret||^2+o(1); combine with (2) and O(n^v) labels to get o(1).

Suppose all increments are equality and some proper overlap is the critical singleton. Its discarded features are exactly that singleton's full subprojection (since the lost norm equals its entire variance). The critical cap gives their scaled total <=e_1 U-sqrt(e_1)*epsilon_n. Every other proper equality overlap must be of the same kind; full equality overlaps lose their compact full score E U+O(log U/U), and empty overlaps lose nothing. Therefore the retained sum is at least ||R_ret||^2 U+Omega(epsilon_n)-O(log U/U). Chernoff at U R_ret improves the exponent by Omega(U epsilon_n), dominating all log powers in (2). This suppresses the diagram. If the first overlap is full and all earlier sets disjoint, a recombined full set introduces its own new full monomial index, a strict effective-exponent gap; or it is the same label set with distinct normalized array. In the latter equality case all its coordinates were retained from the unique earlier identity on that set. The inner product with that earlier scaled array is strictly less than E, so tilt in direction U(R_ret+eta D_b) for small fixed eta>0, using its full score as well, gives a fixed Chernoff exponent improvement as in the strict theorem. Identical label/array identities are deduplicated. This exhausts all overlaps.

Disjoint diagram probabilities multiply relatively including the critical factor I. The factorial-moment Poisson argument yields intensity I exp(-y)dy after dividing by g orientations, with independent label-edge graph and common Gaussian marks. Compact windows suffice for upper maxima since the single-event first moment bounds P(any Y>M) by C exp(-M). The root filter multiplies intensity by q as stated. This proves Case B when r=k.

## 5. Case B with a flat critical pair (k=3,r=2)

Now the third score is supported on the two active roots, while the full penalty includes one additional inactive label. A flat pair cap would be invalid because the pair has exactly the full score; we instead group diagrams by active-pair score identity. Use the full triple mark with d=7 and effective entropy 5/4, not the active-pair d=3 mark. Its single-event probability (including I for a possible critical singleton) is still given by Section 2. Its g orientations preserve the active pair as a set and fix the unique inactive role.

For a fixed diagram of distinct full triple identities, collapse identical active-pair edge identities, defined by the active two-label set and normalized signed array on it. First count the active-pair labels and their three root monomials, before adding any inactive occurrences. For the distinct active-pair identities apply the overlap-retention argument of Section 4 with k=2, E=5/4 and the same full-score thresholds shifted by a=O(log U) (now using d=7 in that shift). Every proper overlap of one active label has a strict variance/entropy gap unless it is the critical singleton; in the latter equality case the same cap gives exp(-Omega(U epsilon_n)) suppression. Full equal-label distinct-array overlap has the strict Cauchy tilt gap. The compact upper and lower full edge scores are unchanged by this grouping. The active-pair effective label exponent is v_act-D_act/4. Adding each full triple's inactive label and its four additional root monomials F_c,F_ac,F_bc,F_abc can never increase this exponent: if the label is globally fresh, all four monomials are fresh, and the increment is 1-4/4=0; if already seen, the increment is nonpositive. This remains true when the label is an active label of a different group, because all active labels were counted first. Thus all hard overlaps of distinct active-pair identities remain negligible after the inactive completions, using (2) and the edge Chernoff bounds. The log powers introduced by a fixed diagram are harmless.

We may therefore assume the distinct active-pair identities have pairwise disjoint active label sets. Their score directions are orthogonal. Let g0 be their number, and r0 the number of distinct full triple identities in the diagram. (This g0 is not the orientation order g.) If an inactive label is reused, consider the first such occurrence after all active labels and then the inactive occurrences are introduced. Its full triple monomial index is novel. Indeed earlier inactive labels were fresh and distinct, so if an earlier triple had the same label set, its unique two active labels must be this same active pair (two disjoint active pairs cannot fit into three labels); then the inactive label and full score identity agree, contrary to distinct full identities. If the current inactive label belongs to another active pair, no earlier fresh inactive completion could have that same triple set. The full triple monomial is also not in any active-pair penalty set. Therefore this first reused label yields a strict effective exponent decrement at least 1/4. Later increments are nonpositive. Since the distinct active directions have total squared norm (5/4)g0, their joint high-score Chernoff bound suppresses all such diagrams by a fixed power of n.

The only diagrams left have every inactive occurrence a fresh distinct label outside every active pair. Then
```
v=2g0+r0,   D=3g0+4r0,    v-D/4=(5/4)g0.
```
Here the polynomial n exponents alone give equality. Use the sharper conditional relative upper tail for just one edge score per active group, ignoring its nonnegative penalty. Each threshold is h+(a+O(1))/h, and a=-(7/2)log U+O(1); hence the joint upper probability is at most
```
C n^(-(5/4)g0) U^((7/2)g0).
```
The root small-ball bound (2) for the D distinct penalty coordinates multiplies this by n^-D/4 U^-D/2 poly(log U). Counting n^v labelings, the leftover U exponent is
```
(7/2)g0 - (3g0+4r0)/2 = -2(r0-g0).
```
If any active group is repeated in distinct full triples then r0>g0, so its contribution tends to zero. This is the missing logarithmic suppression for a zero-effective-entropy inactive completion. If r0=g0, all full triples are disjoint, and the product relative probabilities apply. Thus exactly the disjoint diagrams survive, giving the same Poisson law with intensity I and full d=7 centering. Root graph filtering and common Gaussian independence follow from the same internal-edge/central-interval product estimates. This proves the flat case without pretending the inactive label can be completed at negligible cost.

## 6. Case C: two-level compact cascade, both residual roles active

First take k=2,r=2 or k=3,r=3. The dominant singleton defines the two levels in the statement. Every residual edge feature contains at least one new role; its other roles belong to the anchor/new set. At level 2 the effective entropy available for a subset of s new labels is
```
f(s)=s-2*(2^s-1)/4,
f(1)=f(2)=1/2.
```
For ell_2=2 with both new roles active, every proper singleton residual subprojection has strictly smaller variance than the full residual field, so its scaled squared norm is strictly below f(1). For ell_2=1 there is no proper subset. This remains true for disconnected residual edge support: at this polynomial small-ball scale the two components need not be separately optimized, because their shared root penalty has already consumed enough effective entropy. Each full level is one elementary event.

Use the two marks Y_j of Section 2, with their own d_j,E_j. A level-1 identity is its label (the singleton template is fixed). A level-2 identity is the full anchor label, new-label set and actual normalized signed residual array, with g_2 possible orientations. Different anchors remain different identities even if the residual edge score ignores its anchor. On compact witness paths impose the penalty and individual caps of Section 2. Count their removal along all labeled one- or two-level paths: on any such path distinct edge directions and penalty index groups are orthogonal/disjoint, so the joint relative probability estimates give bounded expected prefix/path counts and o(1) cap-failure counts. No adaptive independence assertion is needed.

For a fixed diagram of distinct point identities with earlier witness parents, order all level-1 points first and then level-2 points. Retain the first copy of each actual third feature coordinate after scaling each level's normalized vector to squared norm E_j. Let v be the number of distinct labels and D the union size of its penalty monomial indices. An event introducing ell_j new roles with s already-seen labels adds ell_j-s labels. The number of newly counted penalty indices is at least d_j-d_subset, where d_subset=2^|A|(2^s-1) and |A| is its prefix size (0 or1); all penalty features involving a fresh label are new. Its effective exponent increment is thus at most E_j-[s-d_subset/4]. Lost edge squared norm is at most the scaled residual variance on the already-seen new subset, at most s-d_subset/4 by the level balance proved above. Therefore the retained squared norm is at least v-D/4, with fixed strict gap at any proper nonempty overlap (only possible for level 2 with ell_2=2). The individual caps and conditional Chernoff give n^-||R_ret||^2+o(1), which with (2) and O(n^v) labels suppresses strict-gap diagrams.

Level-1 distinct identities have disjoint labels. If the first overlap is full at level 2, consider its full penalty monomial T={anchor} union new set. If T is novel, the effective exponent increment is strictly negative (no new labels), giving a gap. Otherwise an earlier level-2 identity has the same total label set (earlier level-1 penalties are singletons). Before this first overlap, all earlier distinct points' new sets are disjoint, in particular every earlier new set of level 2 is disjoint from all first-level labels. Since both anchors are first-level labels, the equal total set forces the same anchor and new set. If the arrays are identical this is the same full identity, already deduplicated. Otherwise, in the no-gap case all its edge coordinates were retained from that earlier level-2 identity: other earlier level-2 points have disjoint new labels, and level-1 features use only their own labels. The strict inner product gap between its scaled array and the earlier one gives the extra joint Cauchy tilt as in Section 4. Later increments cannot decrease a gap. This proves all distinct full-point overlaps negligible, including different anchor prefixes with a repeated edge array.

On collision-free diagrams every point's edge features and root penalty monomial group are disjoint from those of other distinct points, since every feature contains a label from its new set and only earlier anchors otherwise. Section 2 gives the joint relative product probabilities. For each first-level row the point count/orientation gives intensity exp(-y)dy; for each child row divide the labeled count by g_2, giving the same intensity. For fixed compact mark windows, finite transcript convergence to independent child rows follows by factorial counting with witness parents. Explicitly, partition windows into finitely many positive-length mark colors. For each fixed abstract transcript of required first and child point identities, sum over label injections and r unordered extra distinct point identities in its already-queried rows. Overlapping diagrams vanish; collision-free diagrams give the product of required color intensities (with orientation multiplicities before label-orbit division) times the rth power of the sum of queried row intensities divided by r!. Alternating Bonferroni for zero extras and division by the transcript's finite relabeling automorphisms gives exactly the independent-row PPP transcript probabilities. The row set is acyclic (a child row uses its first-point anchor), and each compact transcript is finite almost surely in the limit. Exhaust the transcript types and refine colors. This is the same fixed-r argument as Section 6 of the entropy-cascade note; here no repeated row except the same first point, so all distinct anchors have independent child PPPs. The common Gaussian central intervals and internal graph marks multiply the probabilities independently.

## 7. Case C with one inactive residual root (k=3,r=2)

Use the same full level-2 mark with d_2=6 and E_2=1/2. Its residual edge score depends only on the anchor a and the active new label b; the inactive label c has no score support. The symmetry order g_2=1. The full single-event probability and good compact cap removal are as in Section 6. We need adapt the overlap proof to the flat conditional residual singleton b, whose penalty group F_b,F_ab has dimension two and effective entropy 1-2/4=1/2, equal to the full second level.

For any compact diagram, collapse repeated active second-point identities (anchor a, active label b, actual normalized residual array). First process all first-level identities and these distinct active second identities, counting only their active penalty sets. Each active second identity introduces one label, has d_active=2 and E=1/2; its edge score has the full second mark's threshold shifted by a_2=O(log U), which does not alter leading exponent/cap comparisons. There are no proper nonempty new-subset overlaps. If a distinct active second identity shares its new label with a previous point, its full active penalty monomial {a,b} is novel at the first such overlap unless an earlier active second identity has the same total two-label set. In the latter case, earlier new labels are disjoint from all first-level anchor labels, so the anchor and new label coincide. The fixed residual template with one new role then gives exactly the same identity, deduplicated. (With distinct arrays the same strict Cauchy tilt would work.) Thus at the first overlap of distinct active identities there is a strict effective entropy gap by the novel penalty monomial, and the retention/Chernoff proof of Section 6 applies. This includes active child labels colliding with other first-level anchors and repeated edge arrays at different anchors.

Next add the inactive label occurrence of each distinct full second identity and its four new-root monomial indices F_c,F_ac,F_bc,F_abc. Each fresh inactive label adds four new coordinates and one label, net effective exponent zero; an already-seen label cannot increase the effective exponent. Hence any strict active overlap gap survives. We may assume all distinct active points have disjoint new sets. If an inactive label is reused, consider the first such occurrence after all active labels and then previous inactive occurrences have been counted. Its full triple monomial is novel unless it equals a previous full child's total label set. Earlier inactive occurrences are fresh outside all active labels and distinct; thus equality of triple sets forces the same inactive label and active pair. The anchor in that pair is uniquely its first-level label (active second new labels are disjoint from every first-level label), so equality gives the identical active second identity and full inactive completion, already deduplicated. If the inactive label belongs to the active graph, it cannot equal the fresh inactive label of any earlier triple; the new triple consists wholly of active labels. The full triple monomial is not an active penalty index. Hence at first reuse it is novel, giving a strict effective entropy gap of at least 1/4, preserved later. All reused-label diagrams are suppressed by conditional Chernoff and (2).

The remaining diagrams have all inactive labels fresh and distinct outside active points. Let r_1 be the number of first-level points, g_0 the number of distinct active second identities, and r_2 the number of full second identities. Their total labels and penalty dimensions are
```
v=r_1+g_0+r_2,   D=r_1+2g_0+4r_2,
v-D/4=(3/4)r_1+(1/2)g_0.
```
The active edge score directions are orthogonal since the distinct active point new labels are disjoint. For one high edge score per active identity the conditional relative tail ignoring penalties is at most C n^(-(3/4)r_1-(1/2)g_0) U^(r_1/2+3g_0), since a_1=-(1/2)log U+O(1) and the full second a_2=-3log U+O(1). Multiply (2) and count n^v labels. The leftover U exponent is
```
r_1/2+3g_0 - (r_1+2g_0+4r_2)/2 = -2(r_2-g_0).
```
Repeated active second identities with multiple inactive completions have r_2>g_0, so vanish logarithmically. The surviving diagrams have all distinct full new-label sets disjoint. The product relative probabilities with d_2=6 and E_2=1/2 then give exactly the same compact cascade as in Section 6. In particular it would be wrong to replace d_2 by two by discarding the inactive role: there are only n^0 effective candidates to complete that role, and its U^-2 small-ball cost changes the centering.

## 8. Uniform two-level truncation and the explicit cascade

We supply the uniform bin bound needed to pass from compact windows to the full maxima. Let an elementary level have ell,d_new,E=ell-d_new/4>0 as in Section 2. On the high-probability event all raw scores O(U), for integer s<=Y<s+1 we claim its n^ell-weighted probability bound is C exp(-s), jointly multiplicative on a single witness path. This includes the negative bins where a naive Gaussian tilt could have a nonpositive threshold.

If s<=-ell log n, drop this event entirely and use n^ell<=exp(-s). Otherwise s> -ell log n. For s<=-E log n-C0 log U, with a fixed C0>d_new/2+2, drop its edge-score constraint but retain the root penalty bound. The mark identity and raw score O(U) imply qP<=O(U^2) on this bin, since |s|=O(log n) and a=O(log U). Thus its root feature group lies in a ball of radius O(n^-1/4 sqrt U), giving small-ball probability O(n^-d_new/4 U^d_new/2). Multiply n^ell to get O(n^E U^d_new/2)<=C exp(-s). In the remaining range the baseline z=h+(a+s)/h is bounded below by a positive constant times U, and above by a constant times U since raw scores are O(U). The conditional Gaussian extra-threshold upper bound is C phi(z)/z exp(-(z/h)qP). Since
```
phi(z)/z <= C [phi(h)/h] exp(-a-s),
```
and z/h is bounded below positively, integration of the root kernel costs O(lambda^-d_new/2). Multiply n^ell and cancel exp(-a) as in Section 2 to obtain C exp(-s). For a joint witness path, all distinct score directions are orthogonal and all its root penalty monomial groups disjoint, so the joint conditional tilt and joint local row estimates give the product of these bounds, including the dropped-score small balls. The full-table cell proof is uniform for these ball radii and Laplace kernels; additive errors from bad tables or chaos truncation are superpolynomial and can be made negligible across all label choices and relevant bins. On the global event Q=O(log n) and scores O(U), negative mark ranges are at most O(sqrt(n) U^3), hence only polynomially many in n. This justifies summation.

Put b_(j,n)=U*sigma_j/h_j->beta_j. The exact centered scaled penalized score is b_(1,n)Y_1+b_(2,n)Y_2. With the uniform exponential bin bound, the expected number of first points above M is O(exp(-M)); choose M large. For paths with Y_1<=M and scaled final score above x, sum bins s_1<=M and s_2>=(x-b_(1,n)s_1)/b_(2,n)-O(1). Their expected count is bounded by a constant times
```
exp(-x/b_(2,n)) *
      sum_(s_1<=M) exp((b_(1,n)/b_(2,n)-1)*s_1).
```
This is finite uniformly for large n because beta_1>beta_2. Restricting s_1<-D makes it tend uniformly to zero as D grows. After Y_1 is bounded, the same bin bound gives a finite upper bound on relevant Y_2 with arbitrarily high probability, and Y_2 is bounded below for any path above fixed x. Thus compact paths suffice. The limiting independent-row PPP model has the identical factorial Campbell integral bound, and consequently its maximum is finite, attained, with a continuous law. Root graph constraints thin child points independently: with one anchor, every child point uses distinct fresh labels and distinct edges to that anchor, even across different rows, and its g_2 orientations determine whether any is allowed. Hence each child row has maximum with CDF exp(-q exp(-z)), independently between first points. Integrate over first PPP:
```
Pr(W<=x)=exp( -int exp(-y) [1-exp(-q exp(-(x-beta_1*y)/beta_2))] dy ).
```
Substitute u=exp(-y) and use the elementary Gamma integral int_0^infty (1-exp(-a*u^-b))du = a^(1/b) Gamma(1-1/b), valid b>1 by integration by parts. This gives (1), a nondegenerate continuous CDF. Compact convergence followed by uniform truncation proves Case C, jointly with the independent common Gaussian vector. The uniform expansion then transfers all three case laws to the original maximum.

## 9. Remaining scope

Every nonzero first, second or third projection now has an explicit candidate nondegenerate limit law for every fixed induced pattern: use the earlier first/second theorems, the rare-profile Weibull law when k>=5 with double cancellation, and the complete third classification for k<=4. All fixed patterns with k>=3 are covered even if the third projection vanishes, by the finer Weibull theorem. The sole remaining general regime is k=1,2 with all support-two and support-three class sums zero (and first projection canceled), requiring a fourth-order/lattice analysis. No new original-problem count or exhaustive novelty clearance is asserted. The proofs rely on the uniform conditional chaos estimates and local multinomial comparison in the preceding notes, and need independent review.


**Subsequent extension.** [The fourth-order lattice/matching law](induced-degenerate-fourth-agent20.md) resolves the remaining k=1,2 complete-third-cancellation regime. The matching coefficient is forced by exact pair and wedge cancellation, yielding a nondegenerate negative chi-square common shift even with no connected fourth-order coefficient. The fixed-induced companion classification is now complete at candidate-proof level.

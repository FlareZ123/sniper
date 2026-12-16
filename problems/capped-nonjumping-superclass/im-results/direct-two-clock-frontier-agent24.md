# Direct two-clock coupled refinement for weighted diagonal-free matrices

**Agent 24 — 2026-12-10, Issue #4065. New direct proof, not a new exponent or original-solution increment.** The exact prior weighted theorem of A15 (blob 5da59ece015084a07e822499d7ab89cf7dc5848f) derives its all-aspect upper via A14's two capped hybrid stages and residual completion. We give one direct two-clock coupled construction instead. It establishes both shore costs simultaneously, works with arbitrary positive real weights, and removes that hybrid and mixed-mass dependency from the upper. The geometry is that of A15's [explicitly orientation-corrected coupled manuscript](coupled-persistent-dual-corrected-agent24.md), exact 09068c76a6971ff3cd4be3c5296af5a226376984. Our [independent review](agent24-independent-review-coupled-frontier.md) reconstructs those lemmas and the matching lower inputs. We use A1's accelerated face transitions, exact dce8a8559bbc7bbdc2373786f64bf17f14f0cba3. No priority claim is made for the already established exponent.

## 1. Two-clock theorem

Let M be a binary matrix avoiding the ordered 2-by-2 diagonal identity, viewed as marked points on one shore and wires on the other. The total arbitrary positive mark and wire weights are P and Q respectively. Let a be any positive integer upper bound for the number of mark labels. Put L(x)=1+ln(1+ln(x+1)). For powers of two R,S>=1 satisfying R^2 S<=a, choose K least nonnegative with

    r_k=R*2^k,  s_k=S*2^k,
    r_K^2 s_K >= a.

There exists a literal disjoint rectangle partition of the positive entries whose weighted mark membership U and weighted wire membership V simultaneously satisfy

    U <= C P [L(R)+s_K],
    V <= C Q [r_K+R L(S)]                                    (1)

for an absolute constant C. This does not assume comparable masses, uniform multiplicities, stretchability, or any bound on the number of wires in terms of a. At K=0 the same statement applies.

Consequently, for the physical/type-cap notation p>=q>=1, 1<=m<=p, 1<=n<=q, set

    b=min(sqrt(m),n),
    E=(p q min(p n,q m))^(1/3),
    J=1+ln(1+ln(b)/(1+ln_+(p/(q b)))).

Every such matrix has a weighted partition of cost O(pJ+E). In the strict subterminal range p<qb, the direct construction actually gives the bound

    O(E+p L(p/q)).                                          (2)

The improvement is the direct dependency-free (relative to A14 hybrid) proof and general two-clock lemma, not a claim that the worst asymptotic order (2) is smaller than the previously proved sharp frontier.

## 2. Representation and elementary geometric bounds

Take initial top-to-bottom wire order REVERSE to the given wire-label order. At each mark column stably sort the zeros below the ones, performing distinct adjacent swaps. For earlier label i<j, its initial position is below j. The first reversal requires the column pair 10; a second reversal would require a subsequent 01, forbidden. Complete the reversal at the end by ordinary adjacent inversion sorting of the unswapped pairs. This creates a generic x-monotone pseudoline arrangement. Place every mark strictly between zeros and ones at the appropriate time, with x-coordinate distinct from every crossing. Do this separately for M and its transpose, so a positive pair means that the mark is below the wire in either representation. This is not a geometric projective duality.

We recall the precise analytic lemmas (reconstructed in the companion review).

* A sign face is connected: its feasible x-domain is an interval, the intersection of one-crossing inequalities for every lower/upper pair; every vertical fiber is an interval. A wire crosses a pseudo-trapezoid in a connected arc. The usual pseudoline zone theorem says that the total boundary complexity of faces crossed by one added wire is O(t+1) for t sample wires. The ordinary vertical decomposition of these faces has O(t+1) trapezoids in total.
* A possible ordinary trapezoid tau is present iff its at most six defining wires D are sampled and no ambient wire in its open crossing set X is sampled. For independent sample rates min(1,r w_l/Q), compare occurrence probability with half those rates. Definer ratio <=64, absence ratio <=exp(-sum_X a_l/2). On any nonzero-probability event all conflict rates are unsaturated, so sum_X a_l=r mass(X)/Q. Therefore at a fixed mark the expected conflict mass of its ordinary trapezoid is O(Q/r), and this also bounds the mass of its persistent subcell. Expected sample size <=r.
* For nested samples with doubling nominal rates and permanent old vertical walls, a fixed ambient wire crosses O(r_k) persistent cells in expectation. It also has O(r_k) expected child cells whose parent is crossed by that wire. Indeed condition on samples through k-2 and the next sample T; the intermediate S includes the fixed old sample R' and independently retains each remaining wire of T with probability >=1/3. Each possible ordinary S-cell with c crossing T-wires has occurrence-probability ratio <=64(4/5)^c to independent half-retention with the same mandatory R'. Thus sum over ordinary S-cells crossed by a fixed wire of (1+c)^2 has expectation O(|T|+1) by the zone theorem. Each such cell has O((1+c)^2) ordinary T-pieces. Earlier retained wall endpoints lie on mandatory wires; each old wall cuts the full vertical fiber of a current ordinary cell that it meets. A fixed wire crosses a consecutive interval of these fibers. The additional splits between crossed parent subcells cost at most one plus the number of T-wires in the S-gap around the fixed wire at that old-wall abscissa. Before drawing S enumerate the fixed old wall hits; the independent scan of T-wires in each direction until first S-wire has expectation <=2 failures, with one extra for the fixed wire itself if applicable. Count old hits by O(sum_{j<=k-2}(|S_j|+1)). This controls the total without conditioning on a wall actually contributing. Averaging proves the transition estimate. For the first transition k=1 there are no older walls, and the conditional retention probability is at least 1/2.
* The arrangement-face transition lemma with arbitrary uniform thinning alpha is E[N_x(T,S)|T] <= C(|T|/alpha+alpha^(-2)), where N_x is the number of T-faces whose S-parent is crossed by the fixed wire x, and S is an independent alpha-thinning of T. With a fixed mandatory subset and independent variable retention >=c>0, the bound is O_c(|T|+1). Proof: if |T|>=2 every T-face has a vertex on its closure and at most four faces meet a vertex. Vertices on x contribute O(|T|). For any other vertex z=a∩b, the event that z is on the closure of an S-face crossed by x is preserved on forcing a,b into S: use a point of x in that open face, and the sector at z with the same signs of a,b; all other sampled signs agree, and the refined sign face is connected. Conditional on the remaining decisions, the event's probability is at most alpha^(-2) times the probability it occurs with both definers included (or c^(-2) in the mandatory case). Then sum over vertices and apply the S-zone theorem. Averaging E|S|=alpha |T| gives the displayed arbitrary-alpha bound. The case |T|<2 is constant.

The geometric arguments apply to the separately constructed transpose as well.

## 3. Accelerated one-sided prefixes with a general terminal sample

Let W be the terminal wire sample, whose indicators are independent Bernoulli and expected size <=h, h>=1. The same argument applies to a deterministic sample of size <=h. Conditional on W, choose backwards independent uniform thinnings to prescribed nominal means u_i, using retention u_i/u_{i+1} and u_last=h. The forward face refinements emit positive pairs the first time their wire stops crossing their face, discard negatives, and retain exactly the unresolved products of the marks in each face and the wires crossing it. At each stage any mark belongs to at most one emitted rectangle. The expected wire membership of a fixed ambient wire on a transition is O(u_{i+1}^2/u_i) when u_i>=1, by the preceding arbitrary-alpha face estimate. The root charge is O(E(1+|T_1|)^2)=O(1+u_1^2), since the thinned Bernoulli indicators are independent and mean <=u_1. The same root second-moment bound holds conditional on a bounded deterministic terminal sample.

For h>=64 use the backward sequence h/2^{d_j}, where d_j=2^{j-1}+j+1 for j>=1, stopping at first d_j>=(log_2 h)/2. Its last nominal size is between 1 and sqrt(h): no overshoot beyond log_2 h, since d_{j+1}=2d_j-j. The first backwards transition costs at most 8h and subsequent ones h/2^j. The root square is <=h. There are O(L(h)) transitions. For h<64 use the direct transition, with absolute bounded factors. Thus weighted cost for the prefix is

    mark O(P L(h)), wire O(Q h).                             (3)

A d-stage variant, d>=1, uses H=h^{1/(1-2^(-d))}, u_i=H^{1-2^(-i)} for i=1,...,d. Root square and every u_{i+1}^2/u_i equal H; the bounds become O(dP), O(dQH). Neither lemma requires a uniform final sample distribution.

After the final face sample, one may subdivide each face into ordinary trapezoids and emit the additional positive pairs whose wires cease crossing their trapezoid. A wire is charged at most the sum of trapezoids in all its crossed parent faces, O(|W|+1) by the zone theorem. The extra mark charge is at most P. These new residuals are exact pair-disjoint products, not a cover with repeated edges. Earlier prefix vertical walls need not be retained: the prefix uses only nested sign faces, and future trapezoids refine the last ordinary decomposition.

## 4. Primal prefix and cap hierarchy

Assign each ambient wire one independent uniform priority. At main level k include wire l at threshold min(1,r_k w_l/Q). For the first main sample S_0, whose nominal size is R, perform the accelerated one-sided prefix of §3 using nested thresholds proportional to its terminal threshold; only its final ordinary trapezoid walls will be retained. This costs mark O(P L(R)), wire O(QR) in expectation. The unresolved products now consist exactly of the marks of each ordinary S_0-cell and its full open conflict list.

At each subsequent main level retain all old walls from main levels 0 through k-1. Let N be the least power of four >=a. Since r_k are powers of two and r_{k-1}^2<a before the stopping level, r_K^2<=N. Thus A_k=N/r_k^2 is a positive integer and the caps decrease by exactly four. Compute a DFS order of the mark labels from the final persistent cell tree, making the marks of every geometric cell an interval. Intersect each geometric cell with global consecutive bins of size A_k. Nonempty groups V form a nested tree; each group P_V has <=A_k labels. A cell containing h marks meets <=2+h/A_k bins. Splitting the level-0 residual into these groups is an exact partition and emits nothing.

Let X_V be the primal crossing list of the corresponding geometric cell. Write m_Q for total wire weight on a set. For k=0,...,K,

    E sum_{V level k} m_Q(X_V) = O(Q r_k).

Indeed the 2 per-cell term follows from the per-wire persistent zone bound; the h/A_k term is at most the sum over all actual mark labels of their own ordinary conflict masses divided by A_k. Its expectation is O(aQ/(r_k A_k))=O(Qr_k). For k>=1, the same statement holds with X_parent(V) in place of X_V: charge the 2 term by the persistent child-with-crossed-parent estimate and use the fixed-mark parent conflict bound O(Q/r_{k-1}) for the h/A_k term. This gives O(aQ/(r_{k-1} A_k))=O(Qr_k). These inequalities are deterministic majorizations before taking expectations, so the use of the future DFS order causes no independence assumption. Only the main samples determine the tree; earlier primal prefix choices are not conditioned on in the main transition estimates.

## 5. Dual prefix with a different initial scale

Independently assign each mark label one uniform priority v_x. Define

    beta_k = min(1,r_k^2 s_k/a).

At each level-0 group V sample its dual wires (the original mark labels x in P_V) at threshold beta_0. Its expected size <=A_0 beta_0<=4S. Apply the accelerated face prefix §3 locally with nominal size 4S, using earlier thresholds proportional to beta_0. The marked points in this dual arrangement are exactly the original wires l in X_V. Thus conditional on the primal data, the expected dual prefix costs in original coordinates are O(m_P(P_V) S) on the mark shore (now the sampled-wire shore), and O(m_Q(X_V)L(S)) on the wire shore (now the marked shore). Summing over groups and then averaging gives

    mark O(P S), wire O(Q R L(S)).                           (4)

Every pair still unresolved in V belongs to exactly one product

    {x in P_V : dual wire x crosses F}
    times
    {l in X_V : dual marked point l lies in F},

where F is an open face of the final level-0 dual sample T_V. Only the final sample is carried forward, not any prefix walls or faces. Level-0 groups are disjoint, and the same independent priorities work for all groups. The primal tree is independent of every dual priority.

For k>=1, let T_V inherit the whole dual sample of its parent group and add the labels in P_V with v_x<=beta_k. Old sampled labels outside P_V remain. Along each ancestry the expected size conditional on the primal tree is

    E|T_V| <= sum_{i<=k} A_i beta_i <= 4 sum_{i<=k} s_i=O(s_k).

Here r_k doubles and s_k doubles, so the unsaturated beta clock grows by eight. For a fixed group V, condition on its grandparent's sample, its parent's added labels outside P_V, and its own sample. The variable parent inclusions inside P_V are independent, with retention (beta_{k-1}-beta_{k-2})/(beta_k-beta_{k-2})>=1/9; clipped numerator/denominator give the same bound whenever the variable interval is nonempty. For k=1 use empty grandparent, beta_{-1}=0, giving >=1/8. This conditioning does NOT fix the preliminary dual prefix: only its final sample enters the group tree. The mandatory-subset face transition lemma yields O(s_k) expected child faces with crossed parent per fixed mark label, conditional on the primal tree. The number of crossed parent faces is also O(s_k) in expectation by the ordinary zone theorem.

## 6. Main literal partition and two-shore accounting

When entering each child group V, first retain the inherited parent dual face F and resolve the constant primal signs in the new persistent primal cell. Its positive rectangle consists of all x in P_V whose dual wires cross F, and all l in the parent primal conflict list whose dual marks lie in F and whose primal wires lie above the child primal cell. Negative constant signs are discarded. The remaining pairs use X_V. Subdivide the parent dual face into child dual faces G of T_V and emit the analogous rectangle whose dual wires lie above G and cross the parent face, with all l in X_V whose dual marks lie in G. Again discard negative signs. The remaining product is exactly

    {x in P_V : dual wire x crosses G}
    times
    {l in X_V : dual mark l lies in G}.

The nested primal cells, bins, and inherited dual arrangements ensure each pair enters one and only one child product. A noncrossing wire has constant sign on a connected open cell; all marks are strictly interior. Consequently every pair is resolved at most once, each emitted rectangle is all-one, and every zero is discarded rather than emitted. At K, beta_K=1 and every x in P_V belongs to T_V, hence no such wire crosses an open T_V-face. All pairs are resolved, including when K=0.

For the primal rule, a fixed l is charged once per child group whose parent conflict list contains l, since it is in exactly one parent dual face. For the dual rule it is charged once per child group whose current conflict list contains l. Thus the wire shore's expectation at main level k is O(Qr_k) by §4. For the mark shore, each x is charged at most the number of parent faces it crosses and the number of child faces whose parent it crosses, respectively, both O(s_k) in expectation by §5. This gives O(Ps_k). Sum geometrically for k=1,...,K and add (3),(4) and the trapezoid resolution. We obtain E U=O(P[L(R)+s_K]), E V=O(Q[r_K+R L(S)]). A single outcome attains both bounds up to an absolute factor: minimize the sum of the two normalized nonnegative costs, whose expectation is bounded. This proves (1).

## 7. Optimize the clocks and finish the all-aspect upper

First p<qb. If E^3=p q^2 m, orient the larger physical mass p as marks, using cap a=m. Otherwise orient the smaller mass q as marks, with cap a=n. In either orientation use P,Q for the resulting mark/wire masses. Then E^3=P Q^2 a. Choose R the largest dyadic <=max(1,P/Q) and S the largest dyadic <=max(1,Q/P). Exactly one is 1 (both may be 1). The subterminal inequality p/q<b ensures R^2 S<=a: in the first orientation R^2<=(p/q)^2<m, in the second S<=p/q<n. Also P S and Q R differ by at most factor two, and this balance persists under simultaneous doubling. At the stopping level r_K^2 s_K<8a (and r_K^2 s_K=a when K=0); the exact identity

    (Q r_K)^2 (P s_K) = P Q^2 r_K^2 s_K <= 8 E^3

implies Qr_K=O(E) and Ps_K=O(E). Since S=1 or R=1, the extra initial terms in (1) are O(p L(p/q)): for P>=Q, P=p, S=1, QR<=p; for P<Q, Q=p, R=1, P S<=p. This proves (2). Here J=1+ln(1+ln b)=Theta(L(b)), so (2) implies O(E+pJ) without a second hybrid sample or residual min-type envelope.

For the terminal range p>=qb orient mass p as marks. If b=1 a one-type star partition already costs at most p+q. Otherwise:

* If b=n, take the full sample of actual wire labels, size <=n. Apply the one-sided prefix of §3 with nominal h=b; no unresolved pair remains.
* If b=sqrt(m), take h=ceil(b) and independent terminal rates min(1,h w_l/q). Use §3 followed by ordinary trapezoid resolution. At each remaining mark emit a star on its positive conflict wires. The mark cost is <=p, and expected wire cost is O(m q/h)=O(qb) by the weighted canonical-cell first moment. This works for arbitrary positive real multiplicities; it does not depend on sampling physical integer clones.

Write A=ln(p/(qb))>=0. For A<=1 use the accelerated prefix to get O(pL(b)+qb)=O(pJ). For A>1 take d=max(1,ceil(log_2(1+ln b/A))). Then ln b/(2^d-1)<=A, hence b^{1/(1-2^-d)}<=b exp(A)=p/q. Replacing b by ceil(b) multiplies the last power by <=4. The fixed-depth prefix of §3 therefore costs O(dp), and terminal trapezoids and stars cost O(p+qb)=O(p). Since d=O(J), the total is O(pJ). In particular no false linear bound at p=q^2 is used.

The prior matching lower is reconstructed in the companion independent review. This proves the claimed all-aspect upper by one continuous coupled hierarchy in the subterminal range and a one-sided prefix in the terminal range.

## 8. Formal evidence and constructive scope

[DirectCoupledAgent24.lean](../sims/DirectCoupledAgent24.lean), exact Git blob 6b7b62dcd31c337f01f150412bce7d590384379e, locally checked with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). Fourteen named kernel reports PASS, only propext and Quot.sound, or no axioms. The file verifies the reverse stable-order pair trace and its no-second-reversal property, dyadic cap and stopping identities, mass balance and cubic interaction bounds, and clipped retention inequalities. It does NOT formalize planar geometry, random samples, or asymptotic analysis; the full proof above is analytic.

The new [two-clock diagnostic](../sims/check_direct_two_clock24.js), exact blob 837fe25442a45da20addf11a3a024c1eca723ad0, was run locally with Node against the exact pinned A15 slab/gap geometry. PASS: 5338 matrices, 124895 literal pair checks, 22449 rectangles, 12 genuinely multistage primal prefixes, 52 genuinely multistage dual prefixes, 113 both-clock-nontrivial cases, 401 root-only cases, and 20474 persistent transitions. It checks both prefix boundaries, cap nesting, terminal exhaustion and exact coverage; it is not evidence for the asymptotic expectation by itself.

For positive rational weights the existing A15 deterministic product-event methods (deterministic-coupled-agent15.md exact a1bbcd7721553168318ea7fb30c64dace292e82e) also apply to this direct construction. In the first primal phase use the weighted prefix face-vertex majorant and the persistent/main canonical-cell and gap majorants with the new r clock; include the level-0 residual wire-mass majorant times the number of dual prefix transitions. They are polynomial sums of nonnegative product events on independent finite priority categories, and they upper bound all primal-dependent wire charges without knowing the future DFS bin order. Fix primal categories by conditional expectation first. With the resulting group tree fixed, use the existing max-lower-bound vertex event calculus for both the dual prefix and main dual transitions, now with beta_k as above. The dual marked-point prefix cost is already bounded deterministically by the number of prefix stages times the level-0 conflict mass. Fix dual categories by conditional expectation. All thresholds in accelerated dyadic prefixes and the main two-clock scheme are rational for rational weights. For the terminal fixed-depth schedule use the dyadic rounding/exact integer-power comparisons of A15's deterministic manuscript; a factor-two loss per transition is absorbed in its sum, not multiplied. This is a polynomial-time direct variant of an already known deterministic asymptotic bound, not a new algorithmic complexity claim. Independent review of this specific derandomized variant is requested.

The next research question is whether these two clocks can be initialized using nonuniform mass profiles and adapted to occupied cells, giving a sharp instance-dependent improvement below the worst-case type-cap bound. The original source asks qualitatively for small-size covers; see the independent review for the distinction. No change to the original-question ledger is warranted.

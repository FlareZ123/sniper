# Seven/eight-label packing: balanced-cluster theorem and a finite reduction

Agent 39, 2026-11-30. Candidate analytic partial result for the higher-terminal distance-packing conjecture of Hak–Kozerenko. This continues [five/six labels](five-six-terminal-packing-agent39.md) and [diameter stability](diameter-stability-agent39.md). No claim that the outstanding finite range has been checked.

Let G be a finite connected graph, L >= 2 an integer, rho the maximum cardinality of an L-separated vertex set, M=rho-1, and q_uv=floor(d_G(u,v)/L). Labels may repeat a vertex. Write F(T)=sum of q over unordered label pairs, and m_r=floor(r^2/4). Use the established triple bound q_ab+q_av+q_bv <= 2M, five/six-label bound F <= m_r M, and five-label equality theorem F=6M => some q=M (when M>0). The known rho <= 7 result covers M <= 6.

**Theorem A (balanced clusters).** Seven labels partitioned as A of size 4 and B of size 3 satisfy F <= 12M whenever every cross q_ab >= ceil(M/2).

**Theorem B (finite reduction).** For seven/eight labels, the conjectured bound holds for every M >= 6410, at every L. In any seven-label counterexample of minimum support obtained by weight compression, let j=max q over its support and c=M-j. Then 3 <= c <= 152 and M <= 42c+25 <= 6409. Thus only 7 <= M <= 6409 remains; the radius and underlying graph order are unrestricted. This is a finite reduction in floor-distance matrices, not an exhaustive certification of that range.

## 1. Shifted sampling and an extra unit of rectangle slack

Write d(a,b)=jL+gamma, d(a,v)=AL+alpha, d(b,v)=BL+beta, where A=q_av, B=q_bv and residues are integers in [0,L-1]. Set E_v=A+B-j. For an integer s in [0,gamma], choose the j+1 geodesic samples at distances s+tL from a, 0 <= t <= j.

For E_v=2u+1 positive odd, every sample z has d(v,z)>=uL for every such s. In fact for t<=A-u-1 use d(v,z)>=d(v,a)-d(a,z)>=(u+1)L+alpha-s; for t>=A-u use d(v,z)>=d(v,b)-d(b,z)>=(u+1)L+beta+s-gamma. If alpha+beta>=gamma, choose s with max(0,gamma-beta)<=s<=min(gamma,alpha), so both lower bounds are at least (u+1)L. The usual triangle inequality also gives u<=A, so u+1 radial samples at offsets 0,L,...,uL on a geodesic from v toward a exist. These samples are at distance at least L from the base samples. For any positive even E_v=2u, s=0 always permits u radial samples (as in the earlier unshifted lemma). For E_v<=1, zero samples are always permitted.

Two roots v,w with n_v,n_w positive radial sample counts can be combined whenever q_vw>=n_v+n_w-1, by the triangle inequality. These statements also hold for more than two roots with the same pairwise condition.

Now fix cross endpoints a in A, b in B and other labels v in A, w in B (different labels, possibly equal vertices within a group). Put d_ab^*=M-q_ab; call this integer d. Suppose q_vw>=d. The triple bound gives E_v,E_w<=2d. The unshifted lemma implies
  max(0,floor(E_v/2))+max(0,floor(E_w/2)) <= d,
because if their sum exceeds d, one may select d+1 radial samples across the roots, each within its own capacity. If a root is equal to a base endpoint it has E=0 and is inactive. Active roots from opposite groups are distinct whenever M>0 and cross q>=ceil(M/2).

Since E_v+E_w=q_av+q_bw+q_vb+q_aw-2q_ab, we obtain the rectangle inequality
  q_av+q_bw <= d_vb^*+d_aw^*+2.                         (R)
If equality holds, both E values are positive odd (their nonnegative floor-half capacities sum to d); indeed E_v+E_w=2d+2 forces each E to equal twice its capacity plus one, and neither capacity can be zero because the other E is <=2d. In this case the shifted lemma improves one capacity by one, keeping the other odd-root capacity unchanged, whenever the two residues from that root to a,b sum to at least gamma. This would add d+1 radial samples, contradicting maximality. Thus equality in (R) forces, writing r_xy=d_G(x,y) mod L,
  r_av+r_vb < r_ab, and r_bw+r_aw < r_ab.                 (S)

Assume every cross q>=ceil(M/2), so q_vw>=d_ab^* for every rectangle orientation. For the unordered 2-by-2 rectangle with label pairs {a,v}, {b,w}, (R) gives two bounds, one using the diagonal deficit sum d_vb^*+d_aw^* and one using d_ab^*+d_vw^*. Both cannot be equalities: the first, with base a,b, would imply r_ab>r_vb by (S), and the second, with base v,b, would imply r_vb>r_ab. Consequently the sum of the two integer slacks is >=1. This remains true for repeated labels within a group, for which equality was already excluded by E=0. This is the additional rounding-sensitive unit absent from the unshifted rectangle argument.

## 2. Proof of Theorem A

M=0 is trivial. If any q=M, peel its two labels: their contribution to F is at most 6M by the triple bound, and the remaining five contribute at most 6M. Hence suppose all q<M. Set
  U=sum_{a<v in A}q_av, V=sum_{b<w in B}q_bw,
  D=sum_{a in A,b in B}d_ab^*, epsilon=F-12M=U+V-D.

Suppose epsilon>=1. There are 18 unordered rectangles. Sum (R) over their four orientations, counting each of the two diagonal inequalities twice. The sum of left sides is 12U+24V; the sum of deficit terms is 12D; the constant is 144. The preceding slack result subtracts at least 36, so
  U+2V <= D+9, hence epsilon+V <= 9.                     (1)

There are twelve five-label submultisets obtained by choosing three of A and two of B. Each has deficit 6M-F_5 >=1: equality would require a q=M pair. Their summed deficits equal 6D-6U-4V = 2V-6epsilon, because each A edge and each cross edge occurs six times, each B edge four times. Therefore
  V >= 6+3epsilon.                                      (2)
Equations (1) and (2) give 6+4epsilon <=9, impossible. This proves Theorem A.

## 3. Exclude very small diameter deficits in compressed counterexamples

If a counterexample exists for seven labels, maximize F over seven labels in G, minimizing the number of distinct vertices among maximizers. Any two distinct vertices of the support with q=0 can be merged, moving all their weights to the one having larger weighted interaction with the other support vertices. The contribution between them is zero, so F does not decrease. Hence the support is L-separated. By the established weighted five-support theorem it has at least six vertices. Thus either all seven weights are one or exactly one vertex has weight two. The diameter-stability theorem gives c<=152, while exact pair peeling excludes c=0.

For a pair a,b with q_ab=M-c, set E_v=q_av+q_bv-q_ab <=2c, and peel one label at each endpoint. Its contribution equals 6(M-c)+sum E_v over the five remaining labels. For c=1 or 2, the unshifted sampling lemma allows at most c distinct off-endpoint vertices with E>=2 (choose one radial sample at each; all support pairs q>=1).

For unit weights, the sum is <=2+4=6 when c=1, and <=8+3=11 when c=2. With a doubled endpoint the residual label at that endpoint has E=0; the same bounds suffice. If the doubled vertex v is off the endpoints and c=1, the sum is at most 7. A violation then forces the remaining five labels to attain 6M, impossible since the full support has j<M. If c=2 and the doubled vertex is off the endpoints, the only way the sum can exceed 12 is E_v=4, with one other high root w satisfying E_w>=3 and the other two roots having E<=1. Capacities 2 and 1 would yield three radial samples if q_vw>=2. Thus q_vw<=1. The row sum g_v over the other five distinct vertices is <=j+4+1+2j=3M-1. Removing both copies of v then decreases F by 2g_v <=6M-2, contradicting the five-label bound. This proves c>=3.

## 4. Localize near a diametral sampled geodesic

Choose a,b as above and base samples p_t at distances tL, 0<=t<=j, along an a-b geodesic. Every vertex of G is within distance <(c+1)L of some p_t: otherwise a geodesic from that vertex to a supplies c+1 points spaced L apart at offsets 0 through cL, all at distance >=L from every p_t, contradicting rho=M+1. Assign each label v a nearest sample coordinate t_v, with t_a=0 and t_b=j. We have
  |t_v-t_w|-2c-2 <= q_vw <= |t_v-t_w|+2c+1.             (3)

Sort the seven coordinates, placing a first and b last. Let left group consist of the first three labels, right group of the last three, and middle label z the fourth. The line sum W_line=sum_{v<w}|t_v-t_w| equals sum_{i=1}^6 i(7-i)(t_{i+1}-t_i). Since F>12M, (3) implies
  12j-W_line < 21(2c+1)-12c = 30c+21.
The deficit on the left is at least twice the combined coordinate spans of the left and right groups: the four noncentral gap coefficients in W_line are <=10. Thus their combined spans are <=15c+10.

Assume M>=42c+26. Then j>=41c+26, and the q-distance between any left and right labels is >=j-17c-12 >=c. If z is q-distance >=c from every left/right label, consider the three groups of residual labels after removing a and b (two left, two right, one middle). Within each group, let C_i be the maximum total radial capacity realizable by choosing nonnegative counts n_v with 2n_v<=E_v and n_v+n_w<=q_vw+1 for distinct active roots. For repeated labels count a root just once. An individual capacity max(0,floor(E_v/2)) is <= C_i, hence E_v<=2C_i+1. Across groups all q>=c, so if sum C_i>c one can trim counts to total c+1 and combine them, violating maximality of the base packing. Therefore sum C_i<=c. The five-label residual E sum is <=4 sum C_i+5 <=4c+5<=6c since c>=3. Peeling a,b contradicts the five-label bound.

Otherwise z has q-distance <=c-1 to a label in one of the end groups. Equation (3) puts its coordinate within 3c+1 of that label. Add z to that group, so the resulting groups have sizes 4 and 3, with combined coordinate spans <=18c+11. By (3), every cross q is now >=j-20c-13=M-21c-13 >=ceil(M/2). Theorem A excludes a violation.

Hence M<42c+26 and c<=152 gives M<=6409. The eight-label assertion follows by averaging all eight seven-label submultisets: each pair occurs six times, and 8*12M/6=16M. QED.

## Status and next step

This is a finite reduction for seven/eight labels; no numerical search over the remaining 7 <= M <= 6409 is asserted. The useful new constraints are the shifted odd-root sampling lemma and the strict residue ordering (S) forced by tight rectangles. They avoid loss from independent flooring, and may substantially strengthen a finite matrix search. Independent review, a tighter bound or a certificate for the remaining range, and extension beyond eight labels remain open.

## 5. Stronger bound using Agent 38's residue-aligned certificate

The concurrently obtained [exact rooted count](residue-aligned-packing-agent38.md) improves the diameter-stability constant for **all** floor matrices and reduces the remaining finite range substantially.

For a root a on a five-label set, let h_i=q_ai, g_ij=(h_i+h_j-q_ij)/2, and J a maximum spanning tree on the other four labels. Agent 38 proves sum h_i-sum floor(g_e)<=M with no metric-floor assumption. In particular the unrounded rooted length sum h_i-sum g_e<=M. In the five-label balanced-cut proof of [diameter stability](diameter-stability-agent39.md), replacing q by Q with off-diagonal Q_ij=q_ij+delta increases that unrounded length by precisely 5delta/2, since there are four heights and three Gromov edge weights. The balanced cut weights sum to M+3delta/2. Thus the loss over the cut-component baseline is at most delta for every root, even for defective floors. The earlier large-edge graph argument applies verbatim with K=delta: if delta>0 then M-j<6delta+2, i.e. M-j<=6delta+1 (also <=8delta); if delta=0, j=M. This strengthens the earlier universal bound 32delta to 8delta.

For seven labels, take any root a, a maximum spanning tree J of the six remaining labels with these Gromov weights, and a unit-weight centroid b. Repeated labels cause no issue in the rooted count: repeated vertices belong to the same threshold components. Orient J away from b, denote H=q_ab and u_e=h_i-floor(g_pi) for parent p, child i. Then H+sum u_e<=M. For phi_i=h_i+q_bi-H, the weak triangle inequality gives phi_i-phi_p<=2u_e+eta_e, where eta_e is 1 only when g_pi is integral and q_bi=q_bp+q_pi+1, otherwise 0. For edges directly out of b, eta_e=0 and the inequality holds without any error. Each descendant count w_e is at most 3. The sum of w_e over edges not incident out of b is at most 4: centroid branch sizes are at most 3, total size 5, and a branch of size s contributes at most s(s-1)/2 to this sum, maximized for 3+2. Consequently the contribution of the peeled pair satisfies
  P=6H+sum_{i!=a,b}phi_i <=6H+2 sum_e w_e u_e+sum_e w_e eta_e <=6M+4.

If F_7>12M, the remaining five labels have deficit 0<=delta<=3. Since no q=M pair can occur, delta>=1. Applying the strengthened five-label stability to these five labels gives c=M-j<=6*3+1=19. Theorem B therefore improves to:

**The seven/eight-label bound holds for every M>=824 (rho>=825).** A compressed seven-label counterexample must have 3<=c<=19 and 7<=M<=42c+25<=823. This is still a finite reduction, not a certificate for every intermediate value.

Further useful necessary conditions: in any violating seven-label configuration, for every chosen root a and maximum Gromov spanning tree J, the rooted count C_a=H+sum u_e must equal M, since losing one unit costs 6 in the peel budget while the total defect contribution is at most 4. For any centroid orientation, sum_e (3-w_e)u_e<=1. Thus every leaf edge has u_e=0, and a descendant-weight-two edge has u_e<=1. These exact restrictions can sharply prune a subsequent search. The proof uses Agent 38's new theorem as a dependency, and both proofs await independent review.

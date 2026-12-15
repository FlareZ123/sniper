# Order-22 genuine degree-eight caps by degree-only low-cut certificates

**Agent 109, 2026-12-15. Author-level bounded theorem; independent review pending.** This is a new extension of [the order-21 result](cap21-profile-agent109.md), not a new whole-graph census. Together with [A57's high-cut theorem](degree-eight-highcut20to22-agent57.md) and [A97's smaller-cap theorem](dense-eight-caps-agent97.md), it proves the genuine degree-eight rooted-cap inequality for every graph of order 22. This advances the genuine-cap frontier through 22, not the unrestricted mixed-degree or metric-core problem.

Let (G) be a connected simple graph on (n=22), with distinguished root of degree (k\in\{2,4,6\}) and all other vertices of degree 8. Write (a=1674427/8769900), (b=4172173/26309700), (T(n,k)=(n-1)a-kb/2). The target is (J_\times(G)\le T(n,k)), with (J_\times,J_0) as in the earlier manuscript. We use its inherited electrical identities (J_\times\le J_0) and (3J_0=\sum_e w_e^2+\mathbb E\sum_{f\in\mathcal T}2/c_f), where (w_e) is unit resistance leverage and (c_f) the fundamental tree cut size. The latter is the general connected unit-network KKW identity, without a parity assumption. In particular (J_0) is root independent. Parity is used below only for the original Eulerian graph and designated Eulerian articulation blocks.

## 1. Selected cuts of size four and six

Every nonsingleton shore of size 2–8 has boundary at least 8: the degree/simplicity lower bound for size s with root indicator t is
```
f_k(s,t) = s(9-s) - (8-k)t + 2t max(0,s-1-k).
```
If a nontrivial minimum cut has size K in {2,4,6}, orient it toward a smallest possible shore among all such minimum cuts. Its smaller size a is 9, 10, or 11; the two shores are connected (a disconnected shore would have a nontrivial component with smaller cut, since only the singleton root can have boundary <8). The ordinary-vertex core of each shore is connected too: a smallest component of size t<=6 would require at least t(8-t)>6 edges crossing the selected cut, even allowing one root neighbor per vertex.

For another nontrivial cut of size <=6 crossing the selected cut, orient its smaller shore of size c in {9,10,11}. The four nonempty cells have sizes (i,a-i,c-i,22-a-c+i). For a cell of size s with root flag t, the cut lower bound is the maximum of 0, f_k(s,t), f_k(22-s,1-t), and (if its smaller side is nontrivial) K plus 2 if that smaller size is below a. Submodularity and posimodularity require both opposite-cell sums of lower bounds <=K+6. Exact cardinality loop `check_uncrossing` leaves only k=2, K=4, a=c=10, i=9, with root in one of the singleton difference cells x,y.

Writing X for intersection, Z for the outside cell, equality forces d(X)=6,d(Z)=4,d(A)=4,d(B)=6, with no X-Z or x-y edges. The counts (Xx,Xy,Zx,Zy) are (2,4,0,4) if x is root and (5,1,3,1) if y is root. Thus a selected smaller rooted shore can cross a low cut only when its root has crossing degree zero and a unique opposite ordinary port has degree four. A selected smaller unrooted shore can cross a low cut only when the root across the cut has crossing degree one and a unique port on the small shore has degree three. The crossing cut is unique in either pattern (the relevant singleton cells are determined). Instead of trying to uncross it, charge at most `(1/12) P(6,6*floor_Q(2/9))`, since its cut has size six. Here P(c,mu)=((c-mu)/(c-1))^(c-1) is the upper bound on the probability a cut is fundamental for a uniform spanning tree, using a lower bound mu on the sum of its edge leverages. This follows by the transfer-current determinantal law: the restricted projection has an eigenvalue 1, remaining c-1 eigenvalues in [0,1] with total at least mu-1; the probability of exactly one cut edge in the tree is their complementary product, bounded by AM-GM.

All noncrossing other low cuts admit a shore inside one selected shore S, obtained by deleting a nonempty vertex set X with |S-X|>=9. Its boundary is K+sum_{i in X}(D_i-2b_i)-2e(X). For a given deletion cardinality, distinct candidates cross, since their sizes are >=9 and S has size <=13. Thus at most one is fundamental in any tree. Bound their expected correction by the minimum of the sum of individual probability bounds and the maximum single deterministic correction. Root adjacency flags tighten e(X); preference of smaller minimum shore raises the lower bound by 2 whenever required. This is the `low_candidates` computation. For the larger cuts use the conservative A57 raw centroid counts (q8,q10,q12)=(7,7,9),(7,8,8),(7,7,9) for k=2,4,6, respectively. All counts include smaller nonsingleton cuts.

## 2. Profiles, effective energy, and residuals

A rooted shore of size s has m=s-1 ordinary vertices, root crossing degree b0, ordinary crossing degrees bi, and root-adjacency flags fi, with sum b=K and sum f=k-b0. The ordinary core is K_m minus a missing graph of degree sequence m-9+bi+fi. A root-free shore is the same with m=s and flags zero. Enumerate partitions of crossing degrees and root flags by equal-degree groups; necessary bound on deleting a vertex gives bi<=(K+8-L)/2 and b0<=(K+k-L)/2, with L=8 if s=9, else K+2 when min(s-1,23-s)<a, else K. The root has at least one internal neighbor. Erdos-Gallai discards only nongraphical missing degrees; Gale-Ryser discards only incompatible bipartite crossing degrees. All retained profiles are relaxations, no topology or crossing matching enumeration is needed.

Reuse the exact [order-21 degree-only effective energy, conditional present-edge upper bounds, crossing-edge parallel path and lower trace, chord envelope, leaf and root-degree-two coupling](cap21-profile-agent109.md). The implementation `cap22_profiles109.py` adapts its size, cut count, and exceptional crossing charge. For k=2 the two root incident resistances coincide; eliminating the root gives the exact leverage (1+R)/(2+R) for either, with R the resistance between root neighbors in the root-deleted graph. This is connected by Eulerian parity. The lower bound R>=1/4 is valid even if the two neighbors are not adjacent, by endpoint contraction. All dyadic roundings at Q=2^24 are outward in the stated direction; comparisons are Fraction.

One residual has forced crossing pattern: K=4,k=2, rooted shore 12, root crossing degree one, ordinary ports u,v of degrees 2,1 with u the sole root neighbor; opposite ports w,z have degrees 3,1. The unique crossing edges are uw,uz,vw,rw. Contract nonports on each shore into a bulk cell. The quotient has ordinary edges uv,wz of conductance epsilon,eta in {0,1}, and conductances u-bulkA=5-epsilon,v-bulkA=7-epsilon,w-bulkB=5-eta,z-bulkB=7-eta. Unit root edge ru and the crossing edges remain. Exact four quotient inverses certify R>=11/28 after deleting r and contracting, and crossing leverage lower bounds 22/67,312/737,312/737,39/67 in the listed order. An upper bound for R is the parallel flow along uw, u-z plus the local w-z resistance, and u-v local resistance plus vw, so R<=1/(1+1/(1+RA)+1/(1+RB)). This resolves the profile directly.

Three remaining non-articulation pairs (K=6,k=6,rooted size 13) are covered by splitting on the neighborhood of one most deficient ordinary vertex, using the earlier exact complement-degree refinement. There are 495 refinements, no remaining failure.

The 13 other residuals admit a cut vertex:
* One ordinary vertex u of the rooted shore carries all K ports: split into the rooted shore (u's local degree 8-K) and opposite shore plus u (root u of degree K).
* One ordinary vertex u of the free shore carries all K ports, with no crossing root edge: split into rooted shore plus u (local degree K) and free shore (root u of degree 8-K).
* k=2, root carries one crossing edge and its sole internal neighbor u carries K-1 ports: split off the ordinary core, with local degree 8-K at u, and the block on the opposite shore plus u and root. In this block u has degree K; consider every possible root port on the opposite shore consistent with simple gluing.

The score is additive across these articulation pieces with their induced sink choices: for a source outside a component attached at one vertex, that component carries zero current; for a source inside, the attached vertex acts as the sink and target-star perturbations outside its component have no effect. For J0 this also follows from root independence. The local cores used in the resistance estimates are connected by the shore argument, by retaining a connected opposite shore, or by retaining an attached port; the root-free dense pieces have ordinary minimum degree >=7 when the concentrated vertex is removed.

`local_bound109.py` bounds J0 for the local degree/flag sequences without enumerating their adjacency graphs. The new `laminar109.py` gives a weighted centroid cut bound. For a degree-count vector t, bound each side's boundary below by maximizing possible internal edges: allow an ordinary clique, enumerate the graph induced by the at most few deficient vertices, then grant each deficient vertex as many ordinary neighbors as its degree allows, ignoring ordinary capacities. Use both shore lower bounds and a valid cut floor, giving L(t). Assign weight max(0,2/L(t)-1/7) to a nonsingleton centroid-away cut. Recursively pack disjoint selected subtrees with degree resources av:
```
forest(av) = max(0, max_t [tree(t)+forest(av-t)])
tree(t) = weight(t) + max_{j:t_j>0} forest(t-unit_j).
```
Only types of size 2..floor(n/2) with positive weights are selected. Removing the top vertex of each chosen subtree justifies the recurrence; excluded zero-weight intermediate cuts do not affect completeness. Remove the centroid of any available degree type at the outer step. For generic noneven local shores use floor 1. For the designated Eulerian articulation pieces, the degree-only finite check shows that any cut below 8 can only isolate the two deficient vertices; use floor 8 in packing and charge the possible special-pair correction separately by its exact size and degree-based lower leverage trace. Singleton leaves and squared leverages use the same local chord/trace bounds as before, now with actual local degrees. Root degree one contributes its bridge exactly. All 13 articulation profiles pass directly, with no local graph enumeration.

## 3. New symmetric two-port identity and analytic bound

The following argument is valid at arbitrary order, not restricted to degree eight. Let two connected unit networks A,B be joined by two unit edges a1-b1 and a2-b2. Repeated ports within a shore are allowed, provided the two joining edges are distinct. Ground each shore at its second port; use the full graph sink a2 (J0 is root independent). In a shore let U be its grounded Green matrix extended by a zero row and column, t=U(e_port1-e_port2), R=t(port1), p_vw=U_vv-U_wv, q_vw=t_v-t_w, and d_v the number of crossing ports at vertex v. Set
```
C1 = sum_v t_v sum_{w~v} p_vw q_vw
C2 = sum_v t_v^2 (sum_{w~v} q_vw^2 + d_v)
D = 2+R_A+R_B.
```
For sources in A the first cut-edge current is t_A(v)/D, so their total is J0(A)-2C1_A/D+C2_A/D^2. For sources in B the first cut-edge current toward A is (1+t_B(v))/D, and the second is its complement. The internal currents in B are p_vw minus the first cut-edge current times q_vw. Expanding, using sum of oriented p_vw q_vw=R_B, sum_e q_e^2=R_B, sum_e (t_v+t_w)q_e^2=R_B^2, t_B(b2)=0, t_B(b1)=R_B, gives the symmetric identity
```
J0(G) = J0(A)+J0(B)
      + [(1+R_A)^2+(1+R_B)^2+C2_A+C2_B]/D^2
      - 2(C1_A+C1_B)/D.
```
The three identities just used follow by pairing orientations and discrete integration by parts Lt=e_port1-e_port2. The repeated-port case has R=C1=C2=0.

For an arbitrary shore, let w_e be its internal leverage, mu_v=sum incident w_e, alpha_v=1-mu_v/2, g=diag U. Foster gives sum alpha=1; Lg=2alpha-2e_ground, since local target-entry currents sum to 1 off the ground. Therefore sum alpha_v t_v=R/2. Pairing edge orientations gives exactly
```
C1 = (1/2) sum_e w_e q_e^2 + sum_v alpha_v t_v^2.
```
By maximum principle 0<=t_v<=R. If ell is a lower leverage bound and M>=sum_v max(0,-alpha_v), then
```
C1 >= ell R/2 + (1-M) R^2/4.
```
Indeed sum alpha t^2=R^2/4+sum alpha(t-R/2)^2. We bound M from the upper leverage sums of the local degree/flag profile. No sign assumption on C1 is needed. Also
```
C2 = R^2 + (2/3)R^3 + (1/3)sum_e q_e^4 <= R^2+R^3,
```
since (t_v^2+t_w^2)(t_v-t_w)^2=(2/3)(t_v^3-t_w^3)(t_v-t_w)+(1/3)(t_v-t_w)^4, and each |q_e|<=R with sum q_e^2=R. The displayed upper bound uses the sharper |q_e|<=1 (unit edge, total unit source-sink current), together with sum q_e^2=R when R>=1; when R<=1 use |q_e|<=R. Equivalently sum q_e^4<=R^3: for R<=1 the latter follows from R^2*R, and for R>=1 from R<=R^3.

For each port resistance interval, use the complement energy bounds for the upper end and endpoint contraction for the lower end (nonadjacent endpoints only increase the contraction bound). Subdivide both intervals into eight equal closed subintervals; on a box with a<=R_A<=aa and b<=R_B<=bb, expand the positive correction relative to 1/2 as numerator R_A^3+1.5 R_A^2-R_AR_B+R_B^3+1.5R_B^2 over D^2. Its upper numerator is nonnegative, so use aa,bb for positive powers, a*b for the subtracted product, and D>=2+a+b. For the signed C1 lower bound use the proper endpoint for each coefficient; divide by upper D if lower bound is nonnegative and lower D otherwise. Taking the maximum over the boxes is rigorous.

A local degree-one root whose edge is a bridge can be canceled algebraically before interval bounding. Ground that port, write R_A=1+c where c is resistance between its neighbor and the other port in the ordinary core. Then J0(A)=J0(core)+1, C1_A=1+c+C1_core. The C2_A bound is 2+4c+3c^2+c^3, by expanding t=1+t_core and including the bridge and port squares. After canceling the exact bridge C1 term, the correction numerator is 1+R_B^3+2R_B^2-2R_B c+c^3+2c^2 over D^2, minus the two remaining C1 terms divided by D. This uses the same signed interval rule. The program `cut2_analytic109.py` implements these new bounds with no shore catalogue.

For selected K=2 there are 126 compatible profile pairs (two repeated ports on opposite shores cannot form simple edges). Of these, 119 pass the strict analytic J0 bound. Six pairs with both crossing edges incident to the root are root articulations: the two genuine smaller caps have orders s and 23-s and roots k-2 and 2, so their A97 target bounds add exactly to T(22,k). One pair with k=2, the root and its sole ordinary neighbor as ports, and a repeated opposite port has a triangle between two genuine root-six caps (orders s-1 and 22-s). Its Jcross is bounded by the two smaller targets plus J0(triangle)=10/9, with strict margin 1674427/26309700. Thus all 126 satisfy the desired Jcross bound. This uses A97 only on genuine caps of order <=14. No graph enumeration, score inversion, or matching enumeration enters the two-cut proof.

## 4. Replay and status

Run `python cap22_certificate109.py` in [sims/cap22_agent109](../sims/cap22_agent109). Python 3.10+ standard library only. Exact main source blob hashes are:

| Module | Git blob |
|---|---|
| cap22_profiles109.py | 75e3b63ceca868c47b8112024ccd8a0d26de9218 |
| local_bound109.py | 065197f2370f7682c7c7239e0c24e50110b78c55 |
| laminar109.py | 242b4ca5e10c22ab2fef861cb348fa8a1b794646 |
| cut2_analytic109.py | bf0d167cab074b1452220de8bb515701c0018536 |
| forced_profile109.py | c75ffb75d07e42001c89d2a44d28e2ddf847bcd6 |
| cap22_certificate109.py | 6215f74286ac706f88cc8af4e8e6c605e6654c1a |

Local exact replay PASS (42.4s). 6,865 four/six-cut pairs, of which 6,849 direct, 13 articulation, 3 neighborhood-refined (495 refinements). 126 two-cut pairs, of which 119 direct, one triangle articulation, six root articulation. The minimum positive margins in score units are:
* direct46: 1086248713/18391813324800;
* articulation46: 12522131496737/110350879948800;
* refined46: 545933826013/18391813324800;
* direct2: 45036964293639507445438650384970713547/5657429642506811395206967447270509772800;
* triangle-articulation: 1674427/26309700.

Root articulation bounds need only nonnegative margin and are inherited from A97. The high-cut class is inherited from A57. This covers all genuine order-22 caps. Push-only CI head e4246341c7caf0e6f47896f12cc8edbe296f8f65, archived source blob 544388a4cc095067283b0e0a58d0a984e35df50c; CI status is separate from local PASS. Independent review and all-order extension remain open. No original-problem count change.

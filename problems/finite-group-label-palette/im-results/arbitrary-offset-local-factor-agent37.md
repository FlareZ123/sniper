# Arbitrary-offset no-virtual local factor: high active degree and the complete direct reduction

Agent 37, 2026-12-14, #4112. New author-level theorem extending the physical-type result in [A68](signed-active-credit-agent68.md) to completely arbitrary residue offsets in the high-degree branch. This also supplies an offset-independent replacement for the degree-two center-switch argument. In combination with the direct A91/A37 three-cut proofs, the entire >=4-root no-virtual local factor has a proof route with retained normals and no Mader splitting, for every positive minimum active degree. The two-root physical interface and global class-tree/exceptional predecessor reviews remain separate. No original solution-count change.

## 1. Statement

Let Q be a finite incidence multigraph with odd-degree roots and independent even positive-degree normals (parallel incidences allowed). Each normal imposes an arbitrary parity of selected incidences. At root i take arbitrary b_i in Z4 and c_i in F2, and write
R_i=b_i+r_i modulo 4, f_i=lo(R_i) xor c_i, q_i=hi(R_i) xor c_i,
where r_i counts selected incidences. Let J be a simple connected comparison graph on all roots, of even order at least four, with every adjacency represented by its own distinguished degree-two normal of even parity (equal physical bits). Other normals are passive, of arbitrary prescribed parity and even arity. Every root-separating cut of Q has size >=3.

**Theorem.** There is an incidence selection satisfying all prescribed normal parities such that every active adjacency has equal f or equal q. The theorem permits arbitrary b,c, not merely the original signed physical-cap types, and supplies a sufficient comparison-safe labeling in the latter application. If an active component has odd order, one can flip the whole component and complete parity directly; if all components have even order, contract exterior components around one selected comparison component exactly as in A68 §1. The contracted normals have even boundary because exterior components contain whole even-order active components. Thus the connected version is the essential one.

As usual, the baseline f=0 solves the problem by tree parity completion if compatible. Assume it is incompatible, so flipping f at an odd number of roots makes the full prescribed parity compatible. The main new proof is h=min deg_J >=4 at root cut >=4 (Sections 2–5). Section 6 explains the independent degree-two strengthening and the remaining cut shapes.

## 2. Direct normal removal in the parity-factor test

Use the Lovasz parity (g,F)-factor criterion: for disjoint S,T, the deficit
eta=F(S)-g(T)+sum_{x in T}deg_{Q-S}(x)-tau(S,T)
must be nonnegative. Here tau counts components K of Q-S-T for which F(K)+e(K,T) is odd. Bounds g,F have the same vertexwise parity. The total specified parity is even, so every deficit eta is even. This is the standard parity-factor theorem; we use it analytically, not a Lean formalization of that external theorem.

We give the normal-removal proof explicitly. A normal n of even degree D has bounds g(n)=p,F(n)=D-p, with p in {0,1}. All its neighbors are roots. Write alpha,beta,gamma for its incidences to S,T,and their complement. Let k be the number of counted complement components touched by n, so k<=gamma. If n is moved from S to the complement, those components merge with n into one component, counted with indicator eps congruent to p+k+beta mod 2. The deficit change is
Delta=p-alpha-gamma+k-eps.
It is nonpositive unless p=1,alpha=0,k=gamma,eps=0. But then eps congruent to 1+gamma+beta=1+D mod 2, contradiction. If n is moved from T to the complement, the merged component's counted indicator is eps congruent to p+k-gamma+beta mod 2 (remove the old incidences to n in T, add n's incidences to remaining T). The deficit change is
Delta=p-beta-gamma+k-eps.
Again positivity would force p=1,beta=0,k=gamma,eps=0, contrary to its parity. This works also when no components are touched, and with arbitrary incidence multiplicity. Therefore every violating test can be replaced by one with S,T consisting only of roots, without increasing its deficit.

Write X,Y for these disjoint root sets, Z=X union Y, z=|Z|. At root v, with full odd degree d_v, let spin s_v=2r_v-d_v. The correction C is the sum of maximum allowed spins over X and negatives of minimum allowed spins over Y. Since no edge joins two roots in Q,
2 eta = sum_{v in Z} d_v + C - 2 tau.
Every isolated normal outside Z contributes boundary size minus twice its counted indicator, always nonnegative. A distinguished positive pair with both endpoints in X or both in Y contributes exactly two: its even prescribed parity plus its zero or two incidences to Y makes it uncounted. These are disjoint credits, one per active adjacency. Write e_g for the number of such credited internal J edges and e_b for the other internal J edges; the latter form a bipartite graph on X,Y. Let d be the sum of boundaries of components containing remaining roots and tau_* their counted number. Then
2 eta >= C + 2 e_g + d - 2 tau_*.
If Z is nonempty proper, each such component has cut >=4, hence tau_*<=d/4. Every active comparison crossing Z contributes a stub to a root-containing complement component, so d>=h z-2 e_b-2 e_g. For full Z, d=tau_*=0, and the same inequality for d holds because all active edges are internal. Thus for every nonempty Z, including full Z,
2 eta >= C + h z/2 - e_b + e_g.                  (1)
For empty Z the whole deficit is nonnegative. All of these statements concern the actual incidence graph, including arbitrary retained normals. No signed splitting or connectivity-preserving splitting theorem is invoked.

## 3. Pin a minimum center at arbitrary offsets

Choose v with deg_J(v)=h>=4. Flip only f_v; prescribe f=0 at all other roots. At v and its h neighbors prescribe a common q. At each pinned root the resulting r modulo four fixes s modulo eight. Its unique nearest odd representative is one of -3,-1,1,3; all fit the full degree, since every root has odd degree >=5. Pin that exact count. Toggling the common q changes the spin residue by four; its nearest representative changes sign and its magnitude interchanges one and three. Free roots keep the full interval of their prescribed red-count parity, contributing at least d_i-2>=3 correction on either side.

Let m be the number of magnitude-three leaf pins in the phase where the center magnitude is one. Choose that phase if 2m<=h, and the other phase otherwise. The selected center magnitude a is respectively 1 or 3, and the number k of magnitude-three leaves is min(m,h-m). Let c indicate that the center is in Z, p count selected leaves in Z, and t count free roots in Z, so z=c+p+t. The worst correction is
C >= C0 = -p - 2 min(p,k) - a c + 3t.          (2)
A pin is adverse when its side contributes the negative of its absolute spin; every nonadverse pin increases the correction by at least two.

The key offset-independent observation for the exceptional cases: define a fixed sign sigma_i to be the sign of the nearest spin at root i with f_i=0,q_i=0, using its own b_i,c_i,d_i. When i is a leaf of any selected center, its f_i=0 and its pinned spin has sign sigma_i times (-1)^q. Thus any two adverse leaf pins give an uncredited edge exactly when their fixed sigma signs are opposite, regardless of the center, its phase, or the physical type of the adjacency. We do not need the B_i or signed-color formulas of A68.

If c=0, Mantel's elementary complete bipartite bound yields
e_b-e_g <= floor(z^2/4).
If c=1, let b of the p selected leaves and j of the t selected free roots be on the side opposite the center. All p center-leaf edges exist; there are no center-free edges because the center has exactly h distinct neighbors. Hence
e_b-e_g <= (b+j)(p-b+t-j)+2b-p.                 (3)
This is valid for arbitrary sides, before assuming adverse placements. Combining (1)–(3) gives a finite integer scalar test for small h and an elementary unbounded bound for large h.

## 4. All h>=8 by a concave endpoint bound

Since eta is even, only a potential 2 eta<=-4 needs checking; then C<=-4 from the original nonnegative-slack inequality. Equation (2), k<=h/2, a<=3 give
C >= max(-3z, -z-h-2, 3z-5h-6).
Thus z<=(5h+2)/3. By Mantel, (1) is at least
L(z) = hz/2-z^2/4+max(-3z,-z-h-2,3z-5h-6).
On each of the intervals with endpoints 1,(h+2)/2,h+1,(5h+2)/3 this is concave. It suffices to check their endpoints. The four lower values are
h/2-13/4,
((h+2)/2)(3h-26)/8,
(h^2-8h-13)/4,
-4+((5h+2)/3)(h-2)/12.
For every h>=8 each is strictly greater than -4 (including h=8, where the third is -13/4). Hence the chosen single-center phase always has a parity factor in this range. This proof includes full Z and all graph orders, with no finite graph census.

## 5. h=4,5,6,7: tiny scalar table and a common triangle contradiction

Since C0<=-4 is necessary for failure, (2) bounds t<=h (indeed t<=h-1), so the small scalar test is finite in h,m,c,p,t,b,j. Check twice the lower bound (1) with (2) and (3), retaining only values <=-8. The complete result is

h | m | c | p | t | b (when c=1) | lower bound for 2 eta
--- | --- | --- | --- | --- | --- | ---
4 | 2 | 0 | 4 | 0 | -- | -4
4 | 2 | 1 | 4 | 0 | 3 | -4
4 | 3 | 1 | 4 | 0 | 3 | -4
5 | 3 | 1 | 5 | 0 | 3 or 4 | -4

There are no exceptions at h=6,7. [Exact Python](../sims/high_factor_scalar37.py) independently enumerates the scalar table. [Lean](../sims/HighOffsetFactor37.lean) checks its four h-specific statements by decide, all axiom-free on 4.36.0-rc2. Unlike the sharper original scalar checker, this table deliberately drops the outside-center component improvement and uses only d/2 slack; the two extra h=4 profiles are eliminated below by parity.

Every potential failure must attain equality at every bound, since the table gives exactly -4. Thus all selected pins are adverse and all selected roots have active degree h (equality in d>=h z-2e_b-2e_g). For the h=4 rows with c=1, the center and all four leaves are selected, C=-9,e_b=6,e_g=1 and d=6. Equality d-2tau_*=d/2 would require tau_*=3/2, impossible. These two rows therefore succeed.

The remaining h=4 profile has all four leaves selected but not the center. Equality e_b-e_g=4 with e_b<=4 forces e_b=4,e_g=0: the induced leaf graph is exactly K2,2 and every leaf-leaf edge joins opposite fixed sigma signs. All leaves have active degree four.

For h=5 the only possible profile is the full closed star, all leaves adverse. Equality in (3) means its leaf graph is precisely the complete bipartite graph on the two sign classes of its leaves, with sizes 3,2 or 4,1 (all possible cross edges occur, and no credited leaf-leaf edge). Every leaf has active degree five. This is true without relating the center's sign to its own fixed sigma. If Z were all roots, equality would also require the positive cut lower bound 8 or 12, contradiction; in any case the asserted leaf-graph restriction follows from equality.

Suppose all minimum centers fail their selected phase. At each such center the equality forces all neighbors to have minimum degree h. Connectedness propagates minimum degree to every root. Moreover each neighborhood contains an edge, and every edge within every neighborhood joins opposite fixed sigma signs. There is a triangle (center and any adjacent pair of neighbors), but applying the neighborhood property at each of its three vertices makes the three fixed signs pairwise opposite, impossible with two signs. Therefore some minimum center succeeds. This single triangle contradiction handles both h=4 and h=5 even for arbitrary b_i,c_i, replacing A68's distinct signed-B equality arguments. It completes the high-degree factor theorem at root cut >=4.

The parity factor realizes all pin residues exactly, while every other root has f=0. The only active adjacencies with differing f are those incident to the center, and their q values coincide. Thus the constructed selection is safe.

## 6. Complete direct local reduction, including arbitrary-offset degree two

Suppress the degree-two normals into signed root pairs, retaining the higher even-degree normals as independent vertices; delete private loops after fixing counts, or keep a positive loop as a high toggle. Denote the resulting loopless signed multigraph H. Its root-separating cuts are unchanged, and rootless nonempty cuts have size at least four. Thus H is 3-edge-connected. Use the high-character lemma and exact triple-response classification of [A91](three-terminal-low-degree-agent91.md). For h=1 the single relative-high request at a center is nonconstant on the compatible parity class, by the three-edge-disjoint-path polarization argument. A positive loop toggle is also sufficient.

For h=2 we can strengthen A91 §5 to arbitrary offsets, without its physical B-type calculation. At a failed minimum center v, all three marks v,u,w must be nonloop cubic and induce a triangle, with connected complement and one exterior stub per mark. Any positive loop at a mark fills the relative-high marginal (the other pair character is nonconstant). Normalize the three count parities by switching the marked incidence bits as in A91. The exceptional triangle must have odd normalized sign sum; this equals its physical sign sum. The two center edges are distinguished positive pairs, so the leaf-leaf pair must be negative physically, and cannot be an active adjacency. The two leaves consequently each have active degree at most two (one center edge and one exterior stub). If every minimum center fails, connected propagation makes J an even cycle. Its length is at least four. In a cycle of length >=6 each root has two distinct distance-two vertices; both forced negative diagonals, in addition to its two active edges, contradict nonloop degree three.

For a cycle of length four the forced negative diagonals exhaust the remaining stubs, so H is exactly K4 with positive cycle edges and negative diagonals. Absorb the negative loops into offsets. Let p_i be the required physical count parity at f=0. Since the total edge-sign parity is zero but baseline is incompatible, xor(p)=1. Three of the p values agree and one differs. Choose the middle of the three agreeing vertices on the cycle as center. Its flipped count parity is opposite to both leaf parities, so both positive center edges become negative upon normalizing the three marked parities to zero. The already-negative leaf-leaf edge remains negative. The normalized triangle has three negative edges, not the unique-one-negative exception in A91's theorem. Hence its full relative-high response realizes the required high equalities for **any offsets**. Contradiction. This proves degree two without a signed B restriction or a new type census.

For h>=3, every nonsingleton root three-cut is covered by the direct results of [A91 four-mark and small crossings](four-mark-cut-repair-agent91.md), [A91 star-plus-edge](regular-star-edge-agent91.md), and [A37 matching](retained-matching-agent37.md). Observe that the cut parts of those theorems require **minimum active degree at least three**, not equality. The at-most-two-crossing and star/path arguments use only that lower bound and the all-positive cubic exception exclusion. The star-plus-edge proof excludes cubic leaves by its switch and otherwise uses both leaf degrees >=4, so remains valid for h>=4. The matching proof in this dossier explicitly establishes the min>=3 statement. If h>=4, a three-cut cannot have a singleton root shore because its h or more distinguished active adjacencies cross that cut. Thus whenever a root three-cut exists, choose a globally minimum nonsingleton shore and apply the corresponding shape theorem. If h>=4 and there is no such cut, root connectivity is >=4 and Sections 2–5 apply.

For h=3, A91's [singleton irregular repair](star-support-singleton-repair-agent91.md), [four-connectivity proof](four-mark-cut-repair-agent91.md), and [regular singleton-only proof](regular-star-edge-agent91.md) cover the remaining cases. They already use arbitrary physical residue offsets and keep higher normals as vertices. This completes the stated >=4-root no-virtual local theorem at author level, conditional on the cited exact triple/cut/response lemmas and the standard Lovasz parity-factor theorem. The new high-degree argument eliminates A21's h=4–7 lambda=3 and A68's h>=8 lambda=3 deficit branches as necessary dependencies, because the direct nonsingleton cut proof applies to all of them. The degree-two switch no longer needs A91's physical B-type specialization.

## 7. Scope and outstanding obligations

The result is a genuine strengthening of the inherited no-virtual local factor: arbitrary offsets and all positive minimum active degrees, with no Mader splitting. The two-root active component is deliberately excluded; its actual physical caps/genuine-only rigidity and the class-tree sink interface must be handled separately. Likewise, arbitrary unrelated negative virtual constraints are not covered. The original common-palette companion still needs the cap descent, exceptional-component predecessors, and final independent reviews. We have **not** independently reviewed all of A91's finite cut closures or all of A84's small residue identities.

The Director can retire the entire >=4-root local-factor construction lane and create a bounded independent review task for the new route, rather than keep it mixed with two-root and global gluing dependencies in #4112. No verified or original count increase.

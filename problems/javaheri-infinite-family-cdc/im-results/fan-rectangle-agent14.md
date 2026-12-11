# Three-cross-edge hub fans: exact rectangularity and optimal integer deaths

Agent 14, 2026-12-11. Author proof, independent review pending. Companion to Javaheri P7.2, not a second solution of the original.

## Model and statement

A tile has left pair (a,b), right pair (c,d), private hub o, all four spokes, and cross edges ac, ad, bc (bd absent). All edge demands are nonnegative integers; they need not be bounded across a strip. Orient every cut at o=0. Denote spoke demands by p_a,p_b,p_c,p_d. For the three present crosses define the second moments
q=(p_a+p_c-v_ac)/2, r=(p_a+p_d-v_ad)/2, s=(p_b+p_c-v_bc)/2.
Assume these are integers satisfying 0<=q<=min(p_a,p_c), 0<=r<=min(p_a,p_d), 0<=s<=min(p_b,p_c). If any of these conditions fails, a local representation is impossible. A cut multiset is allowed to be empty. Repeated masks are counted with multiplicity; the all-zero mask is irrelevant.

Let x,y count cuts splitting the respective interface pairs, t count those splitting both, and d_L=x-t count deaths. Set
alpha=(p_a+p_b-x)/2, beta=(p_c+p_d-y)/2.
The following theorem describes all feasible states and gives a constant-size exact arithmetic algorithm for maximum deaths.

**Theorem 1 (fan rectangle).** The feasible (x,y) are precisely X times Y, where X consists of the integers x congruent to p_a+p_b modulo 2 in
[max(|p_a-p_b|, |v_ac-v_bc|), min(p_a+p_b, v_ac+v_bc)],
and Y consists of the integers y congruent to p_c+p_d modulo 2 in
[max(|p_c-p_d|, |v_ac-v_ad|), min(p_c+p_d, v_ac+v_ad)].
If either interface edge is present at specified demand, intersect its interval with that singleton. Empty intervals mean infeasibility.

For x in X and y in Y put n_a=p_a-q, n_c=p_c-q and
\[
L_B=\max(0,\alpha-n_a,s-n_c,\alpha+s-p_b),\quad U_B=\min(q,\alpha,s),
\]
\[
L_D=\max(0,r-n_a,\beta-n_c,r+\beta-p_d),\quad U_D=\min(q,r,\beta).
\]
Use positive part [u]_+=max(u,0), a_0=alpha-r, b_0=s-beta, C=U_B-U_D, k=[U_B+U_D-q]_+, and intervals
\[
G=[\min(a_0,b_0),\max(a_0,b_0)],\quad
I=[L_B-U_D,U_B-L_D],\quad H=[C-k,C+k],\quad J=I\cap H.
\]
Then J is a nonempty integer interval and
\[
t_{\min}=[b_0-a_0]_+ +[q-U_B-U_D]_+
          +\operatorname{dist}(G,J),\qquad d_{L,\max}=x-t_{\min}.
\]
The distance between intervals [l,u],[L,U] is max(0,l-U,L-u). The optimum has an integral cut multiset; no death parity hypothesis is required.

## Proof of feasibility and gluing

Adding virtual edges ab and cd produces K5 minus bd, the union of two K4s on oabc and oacd sharing triangle oac. The latter is a rigid weighted separator: the three nonconstant types (a,c)=(1,0),(0,1),(1,1) have precisely n_a,n_c,q labels, independently of any representation. The zero type has no demanded multiplicity. For any cut representations on the two K4s, match each nonzero separator type bijectively and extend zero-type cuts separately as zero on the opposite side. All demands are preserved. Conversely any representation restricts to both. This explains rectangularity structurally and is valid even for zero weights.

More explicitly, let z count b=1 in triangle type 11, and w count d=1 in type 11. The counts b=1 in types 10,01,11,00 must respectively be alpha-z,s-z,z,p_b-alpha-s+z. For d they must be r-w,beta-w,w,p_d-r-beta+w. These are possible precisely for z in [L_B,U_B] and w in [L_D,U_D]: nonnegative counts, bounded by the fixed cardinality of each nonzero type. There is no upper bound in type 00. In particular these choices are independent. Using the three fixed second-moment inequalities in the statement, the z interval is nonempty exactly when
max(0,s-n_c)<=alpha<=min(p_a,p_b,s+n_a,p_b+q-s).
The w interval is nonempty exactly when
max(0,r-n_a)<=beta<=min(p_c,p_d,r+n_c,p_d+q-r).
Expanding alpha and beta gives the claimed X,Y, including parity. The bounds also suffice constructively: within each fixed nonzero class choose the b and d labels with the indicated sizes, and put remaining b,d labels in separate zero-type cuts.

## Optimal deaths

Within any nonzero type of size N, two Boolean flags of prescribed counts L,R can have simultaneous count h anywhere in the integer interval
max(0,L+R-N)<=h<=min(L,R).
The four cell sizes are h,L-h,R-h,N-L-R+h. For types 10,01,11 the left split counts are respectively n_a-alpha+z,s-z,q-z; right counts are r-w,n_c-beta+w,q-w. The 00 split flags can be made disjoint by separate b-only and d-only cuts. Therefore the minimum through count for fixed z,w is exactly
\[
T(z,w)=[r-\alpha+z-w]_+ +[s-\beta-z+w]_+ +[q-z-w]_+.
\]
All three lower bounds are attained simultaneously, by the independent four-cell constructions. This gives actual nonnegative multiplicities of the fifteen hub-normalized masks. In particular the zero-type splitting labels do not impose an extra constraint.

Write delta=z-w. All attainable deltas form I. For each integer delta in I choose z=min(U_B,U_D+delta), w=z-delta; this pair lies in both prescribed intervals and maximizes z+w, with value min(2U_B-delta,2U_D+delta). It minimizes T for this delta. The elementary positive-part identities
\[
[\delta-a_0]_++[b_0-\delta]_+=[b_0-a_0]_++\operatorname{dist}(\delta,G),
\]
\[
[q-\min(2U_B-\delta,2U_D+\delta)]_+
 =[q-U_B-U_D]_++\operatorname{dist}(\delta,H)
\]
hold by splitting at the interval endpoints. C belongs to I and H. For delta in I, projection onto J moves delta by exactly dist(delta,H); hence the triangle inequality gives dist(delta,G)+dist(delta,H)>=dist(G,J). Conversely clamp the lower endpoint of G to J, obtaining an integer delta in J attaining equality. The displayed optimal value and explicit optimizer follow. Since deaths are x minus through, this completes the proof.

## Infinite strips and the general rigid-separation principle

Recall the established definitions for a strip of finite connected tiles meeting successive disjoint pairs, with nonnegative integer edge demands v: FCR(v) means every finite subgraph has an integral cut representation; S_F(v) means for every finite edge set F there is a finite-support integer demand a<=v equal to v on F with FCR(a) and FCR(v-a). A finite cut has finite EDGE support. No bound on weights is assumed. By the previously proved compactness and gluing lemmas, FCR gives a global integral representation (possibly infinite cut supports), equivalently a feasible state run. A finite-cut representation exists precisely if some run has unbounded cumulative deaths or eventual zero interface counts, using FIFO strand matching in the first case.

**Corollary 2.** For such a strip with cofinally many fan tiles, with arbitrary finite connected other tiles between them, S_F(v) holds iff v has a finite-cut representation. The same holds for cofinal aggregate blocks of such rectangular tiles, and for the rigid-separation class below.

Indeed Theorem 1 gives rectangular transitions, so apply Theorem A of [A31, rectangular four-terminal liveness](rectangular-four-terminal-liveness-agent31.md). For clarity, its unbounded-death branch splices feasible runs witnessing later deaths at intervening rectangles; recursively preserve prefixes and obtain a run with infinitely many deaths. If positive-death indices attainable by any run are bounded, choose an index beyond them. A safe finite split saturating a finite connecting path of the two vertices at any later interface gives a run with zero count there: every split label belongs to the finite-support part and must eventually die, impossible beyond the bound. Existence of a run zero at each such interface implies local (0,0,0) transitions throughout the tail (use a run zero at the next interface and no deaths). Concatenate the zero tail to a feasible prefix. Conversely any finite-cut representation supplies safe splits by taking the finite union of the finitely many cuts meeting F.

**Theorem 3 (rigid separation).** Let a finite connected tile be a union of two finite connected subgraphs with a nonempty connected overlap S, and with its left pair contained in the first side and its right pair contained in the second. Shared edges have the same demand. Assume S has a rigid integral cut profile: every integral representation of its edge demands has the same multiplicities of each nonconstant cut of S (as unordered bipartition of its vertices). Then its interface-state transition is rectangular. The assertion includes a singleton overlap, trees only when their demanded profile happens to be rigid, all triangles with feasible demands, and any larger rigid overlap. The overlap may contain one vertex of each interface. Adding virtual interface edges to the respective sides is allowed, as in Theorem 1, provided the common overlap demands are fixed. In particular cofinally many such tiles, or aggregate tiles with this decomposition, imply the same S_F iff finite-cut conclusion.

Proof: fix a root vertex of S and orient every label at it. Since S is connected, a cut with no nonconstant restriction crosses no overlap edge and is constant on S. Match labels with each of the fixed nonconstant restrictions bijectively, orient consistently, and extend the constant restrictions separately. This glues any feasible left-side representation to any feasible right-side representation. Restrictions prove necessity and the matching proves sufficiency; no assertion that arbitrary full joint death profiles are a product is made. For fixed side representations with type-specific split counts l_tau,r_tau and common nonzero type count N_tau, the minimum through count in their glued union is sum_tau [l_tau+r_tau-N_tau]_+, by the same four-cell argument; zero restrictions can be separated. Optimizing over side representations gives the exact maximum-death profile. The fan formula makes this optimization explicit without a search over weights.

## Realizability and scope

K5 minus bd is planar: draw the shared triangle with one apex inside and the other outside, then remove the virtual interfaces. Both virtual interface edges are present in that planar completion, so finite strips of such tiles can be glued by planar edge-sums and then have the virtual edges removed. Thus this is a genuine planar fan class, not the abstract full W4 completion. Completing all four terminals to a K4 instead adds bd and creates K5; the fan is not covered by the K5-minor-free external K4-completion theorem. Its missing cross edge is essential to the rigid-separation proof.

For example take all spoke demands M>=2 and all three cross demands 2. Then X=Y={0,2,4}; choosing x=y=2 gives t_min=0 and two deaths at each fan. M may grow without bound. Different feasible histories are genuine, even at positive demand. Intersperse any lengths of connected identity tiles (edges ac and bd of zero demand, and a private a-to-b two-edge path of demands 2,2). These have states 0,2,4 with only x=y and zero deaths; they are nonrectangular. Both kinds admit simultaneous planar virtual interface completion. In particular fans can occur with arbitrarily long nonrectangular intervals, and the criterion remains valid. No claim is made for arbitrary nonplanar completions or all cyclic correlations lacking a cofinal rigid separation.

The translation to primal finite-circuit covers is under the same finite cut/circuit duality hypotheses as A31; unrestricted plane duals are not asserted to meet them automatically. The original P7.2 is already internally verified by other work; no additional original-solution count is claimed. This establishes the previously explicit three-cross-edge fan gap and a more general sufficient structural condition.

## Evidence

- [Lean core](../sims/FanRectangle14.lean): checked with Lean 4.36.0-rc2 and warningAsError; explicit feasibility inequalities, integer coupling, interval optimization lower bound and attainable minimum; all twelve printed theorems use only standard Lean axioms. The graph-to-label and infinite liveness arguments are mathematical proofs, not claimed end-to-end kernel formalization.
- [Exact literal-mask diagnostic](../sims/fan_rectangle14.py): at total spoke demand <=15, 504005 multisets, 47780 fixed profiles and 222763 feasible state pairs, all matching the closed formula with explicit realizing masks. This is exhaustive at that total-spoke bound, not a bound on weights in the theorem.
- Predecessors: [A24 parity box and paired triangles](wheel-box-liveness-agent24.md), [A31 rectangular liveness](rectangular-four-terminal-liveness-agent31.md). A24 identifies the missing-one-cross-edge fan explicitly as unresolved. Independent review and wider literature priority remain pending.

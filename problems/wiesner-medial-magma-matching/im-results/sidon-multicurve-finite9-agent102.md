# Finite unions of polynomial-shear supports, colored completion, and the sharp q=9 test

Agent 102, issue #4313, 2026-12-12. Author-level mathematical companion, independent review requested. Extends the two-curve recurrence obstruction of [A90](sidon-cubic-graph-obstruction-agent90.md) to arbitrarily many FIXED finitely many curve pieces, including weighted systems, and gives a new exact small-field existence/nonexistence result for the [safe-private criterion](sidon-projection-completion-agent102.md). No unconditional asymptotic coefficient or original count change.

## 1. Simultaneous common differences on many curves

Fix positive integers M,B independent of k, and K=GF(3^k), q=|K|. For j=1,...,M consider graph pieces in K^2 x Z/2 on arbitrary coordinate masks A_j, with fixed branch label i_j (different pieces may have the same label), and functions
    f_j(x)=a_j x^2 + sum_(r=0)^B b_(j,r) x^(3^r)+c_j.
Assume a_j !=0 temporarily, and define the normalized mask C_j=a_j A_j + b_(j,0)/2. Partition overlapping graph pieces into disjoint point sets by assigning each support point to exactly one containing piece. Thus any pairs chosen from distinct pieces below really are distinct ordered pairs, EVEN IF the branch labels are the same.

For any nonempty index subset J, if the common intersection C=intersection_(j in J) C_j has density at least epsilon>0, then all these graph pieces have a simultaneous common nonzero directed difference, uniformly in coefficients and masks for sufficiently large k.

Proof: let
    P_j(H) = sum_(r=1)^B (b_(j,r)/2) H^(3^r-1).
Use the uniform polynomial recurrence lemma of [A90, section 1](sidon-cubic-graph-obstruction-agent90.md), inherited from Bergelson--Leibman--McCutcheon Cor. 5.8 by the fixed free module evaluation argument. Apply it to the at most 2M zero-constant-term polynomials -P_j(H) +/- a_j H/2, each of degree <=3^B-1. It produces t,h in K with h!=0 such that
    t-P_j(h)-a_j h/2, t-P_j(h)+a_j h/2 in C
for every j in J. Denormalize these two points to x_j,y_j in A_j. Then y_j-x_j=h and their midpoint satisfies
    a_j (x_j+y_j)/2+b_(j,0)/2 = t-P_j(h).
Additivity of the linearized terms gives
    f_j(y_j)-f_j(x_j)
       = a_j h(x_j+y_j)+sum_r b_(j,r) h^(3^r)
       = 2ht.
Thus every piece has the same ordered difference (h,2ht,0). The [Lean algebraic identity](../sims/MedialSidonMulti102.lean) checks the generic midpoint step; uniform polynomial recurrence remains an analytic external input.

For Sidon D, use the result on each pair of pieces: every C_i intersect C_j has size o(q), uniformly in coefficients. Hence
    |D| = sum_j |C_j| <= q + sum_(i<j)|C_i intersect C_j| <= (1+o(1))q.
If a_j=0, its graph lies in a coset of an order-q additive subgroup, and any Sidon subset therein has size <=1+sqrt(q) by difference counting. At most M such exceptional pieces cost o(q).

This proves |D|<=q+o(q) for arbitrary masks on any fixed finite union of these curves, distributed arbitrarily among the two branches. It does NOT assume only one curve in each branch, common leading coefficients, disjoint polynomial graphs before partitioning, or the AA-intersection cap. It rules out multiple fixed-degree cubic pieces as a route to either kappa>5/4 or the relaxed kappa>6/5 threshold. The same proof allows M growing sufficiently slowly with k for the uniform pair-recurrence error times M^2 to tend to zero and M=o(sqrt(q)); no quantitative rate is asserted.

## 2. Weighted multigraph extension

Let w:G->R_(>=0), G=K^2 x Z/2, be supported on the same at most M graph pieces, satisfying for all g!=0
    sum_z min(w(z),w(z+g)) <= T.
We prove the stronger bound
    sum_z min(w(z),T) <= (1+o(1)) T q,                       (1)
uniformly over masks, coefficients and weights for fixed M,B. For T=0 immediate; otherwise rescale T=1. Partition points among pieces as above, put zero weights on points not assigned to a piece, and transfer the clipped weights on each nonzero-quadratic piece to its normalized coordinate:
    W_j(t)=min(1,w(x_j,f_j(x_j),i_j)), x_j=(t-b_(j,0)/2)/a_j
on its assigned mask, zero elsewhere.

Fix epsilon>0 and let delta=epsilon/(2M) (one may replace it by a smaller reciprocal integer). At every t with sum_j W_j(t)>1+epsilon choose grid thresholds lambda_j in {0,delta,2delta,...} bounded by 1, each either zero or strictly below W_j(t), losing at most delta per component. Their sum exceeds 1. There are finitely many threshold tuples, independently of q. If the set of such t has positive limiting density, some fixed tuple with total >1 has a positive-density intersection of its strict superlevel masks, ignoring zero-threshold components. Apply section 1 to these masks. The resulting simultaneous nonzero difference contributes a distinct pair from every positively marked component, with total min-overlap strictly greater than sum_j lambda_j>1, contradiction. Consequently for every epsilon the exceptional set is o(q), uniformly. As 0<=sum_j W_j<=M, summing over t and letting epsilon->0 gives (1) on nonzero-quadratic pieces.

For each zero-quadratic piece, the strict u-superlevel N(u), 0<u<=1, satisfies N(u)(N(u)-1)<=(q-1)/u by counting within its subgroup. Integrating N(u)<=1+sqrt(q/u) gives clipped mass <=1+2sqrt(q)=o(q). The bounded number of such pieces does not change (1).

This is a simultaneous-difference argument, not a summation of pairwise weighted bounds (pairwise bounds alone would permit many weights of size 1/2). It needs translation-invariance of the overlap constraint and bounded M,B; arbitrary nontranslated supports or unbounded-degree / unbounded-complexity curves remain open.

## 3. Projection of a colored Sidon set cannot substantially extend a near-complete ordinary Sidon set

Let V be any finite abelian group of odd order N, and D Sidon in V x Z/2. Projection U to V is injective, since two points over the same v have an order-two difference equal to its reverse. Every unordered nonzero difference class {g,-g} is represented by at most two unordered pairs of U: at most one with each branch-difference parity. Thus U is a two-representation difference set in V, even after forgetting the colors.

Suppose P subset U is an ordinary Sidon set (its points may have arbitrary colors in D), of size a, and Y=U minus P has size b. The number of unordered classes not represented by P is
    M0=(N-1-a(a-1))/2.
Partition the unordered Y-pairs into X pairs whose difference class is missing in P and Z pairs whose difference class is represented in P, so X+Z=binom(b,2).
For each represented pair {y,y'}, orient it and orient the unique matching P-pair {p,p'} so y-y'=p-p'. Then y-p=y'-p'!=0. The two distinct cross pairs {y,p},{y',p'} use the same unordered difference class, which must be missing from P, since otherwise three pairs of U would represent it. Different represented Y-pairs use different such classes: the class has at most two pairs of U, both now cross pairs, and their Y endpoints determine the original Y-pair. In particular these Z classes cannot contain any Y-pair. Each X pair occupies one of the two allowed representations in other missing classes. Therefore
    X+2Z <= 2M0,
and in particular
    b(b-1) <= 4M0 = 2(N-1-a(a-1)).                       (2)
This is a finite exact inequality, requiring neither graph structure nor an AA-intersection cap. For N=q^2, if P has size q-o(q), then b=o(q); a colored extension of a near-full planar graph cannot yield a fixed kappa>1, even if colors vary along the original graph and even if arbitrary extra points are used. This is different from the one-branch completion theorem: P is an actual subset of the projection, not a completion containing one branch.

## 4. Sharp q=9 Sidon maximum and a safe-private witness

Finite theorem: in G=F_3^4 x Z/2 (equivalently GF(9)^2 x Z/2), the maximum size of a strict ordered-difference Sidon set is exactly 11.

**Exhaustiveness reduction.** Each branch is an ordinary Sidon set in F_3^4, hence has size at most 9, since d(d-1)<=80. For a hypothetical size-12 set (larger sets have size-12 subsets), swap branches if needed to get (a,b)=(6,6),(7,5),(8,4),(9,3). The larger branch cannot lie in an affine space of dimension <=3: such a space has at most 26 nonzero directed differences, incompatible with a>=6. It therefore contains five affinely independent points. A common affine F_3 transformation on both branches takes them to 0,e1,e2,e3,e4. Sidonicity is preserved; no preservation of AA geometry is needed for this upper bound. In base-3 digit encoding those five points are 0,1,3,9,27.

There are exactly 40 unordered nonzero difference classes in F_3^4, each {g,-g}. Use two 40-bit masks: one stores the classes of all pairs within the same branch (shared between branches), the other stores those of all cross pairs. Any two equal classes in the same parity mask, or a zero projected cross difference, violate strict ordered-difference Sidonicity; conversely avoiding all these violations proves it. Enumerate all remaining larger-branch points in increasing order, rejecting any internal class collision. For each completed larger branch A enumerate smaller-branch candidates p outside A whose classes of p-a, a in A, are all distinct. Select b of these with disjoint cross masks and with all new internal classes distinct from each other and the accumulated internal mask. The recursive pruning for too few remaining candidates and too few remaining cross classes is necessary, hence safe. Filtering future candidates that already collide with a newly selected point is likewise necessary. This covers every normalized hypothetical set.

[Exact standard-library Python replay](../sims/verify_sidon9_agent102.py) visits the following complete normalized search counts (also independently reproduced in C++):
    a b   valid A  smaller-branch search nodes  completions
    6 6        36                       35646            0
    7 5       270                       64654            0
    8 4       360                       24290            0
    9 3        90                        3150            0
Thus size 12 is impossible. The script is an exhaustive finite proof with the normalization bridge above, not a heuristic search. The 127740-node upper search is not kernel-formalized.

**Size-11 witness, including safe anchor:** use K=F_3[T]/(T^2+1), encode a+bT as a+3b with a,b in {0,1,2}, and c0=1,c1=4=1+T (a nonsquare). The point triples (branch,x,y) are
    (1,1,3),(0,1,0),(1,1,8),(0,2,4),(1,3,3),(1,7,7),
    (0,7,6),(0,2,8),(1,7,4),(0,8,2),(1,5,8).
All 110 ordered nonzero differences are distinct. For each branch swap s in {0,1}, each u in K and v in K^*, form the residual y-u*x-c_(i xor s)*v*x^3. The maximum over intercept choices of the two branch counts is the sum of the two maximum residual fiber sizes. These independent intercepts cover all translated AA intersections: shifting the horizontal coordinate by a common r changes their difference by (c1-c0)*v*r^3, which ranges over K, and a common vertical shift sets their common offset. Enumerating all 144 parameter/swap cases gives:
    swap 0: caps 2:3, 3:24, 4:29, 5:16
    swap 1: caps 2:4, 3:20, 4:36, 5:10, 6:2.
The full cap is six (not five; checking only the un-swapped orientation would miss two cases). The pointwise cap, replacing its branch maximum by its own residual fiber count, is exactly five at the two points (1,7,7) and (0,2,8), and six at all nine other points. Hence this finite support meets the exact safe-private geometry and density ratio 11/9>6/5. It does not meet the old kappa>5/4 requirement. The safe anchor can be either specified point. A fixed different nonsquare c1 is handled by choosing the corresponding field-label normalization or directly rechecking; the witness here explicitly uses c1=4, which is an allowed construction parameter.

[Lean 4.36.0-rc2 kernel checks](../sims/MedialSidonMulti102.lean): five declarations PASS, including the generic midpoint identity (standard propext, Classical.choice, Quot.sound only), witness sidonicity, full cap, both safe points, and the strict rational ratio (last four axiom-free). The direct field encoding and all 144 parameter cases are checked by ordinary decide +kernel. The field interpretation and completeness of the parameter reduction are analytic. The finite upper bound uses the Python exhaustive replay, not an end-to-end Lean claim.

## Scope and next question

The finite witness shows the safe-private relaxation is not vacuous at small q. It provides NO asymptotic sequence: the 5/2 coefficient is unchanged, and the finite 11/9 ratio cannot be substituted into an asymptotic construction without a valid lift. Indeed sections 1-3 and the earlier projection-energy obstruction rule out several naive lifts, including any fixed number of bounded-degree cubic/shear pieces, and enlarging a near-complete planar graph by recoloring and adding points. A productive next target is an unbounded-complexity nontranslation design or a genuine size-amplifying lift preserving both Sidonicity and the pointed AA cap. Independent review requested; no original-problem count change.

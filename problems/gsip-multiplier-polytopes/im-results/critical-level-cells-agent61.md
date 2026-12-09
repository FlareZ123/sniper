# Critical-level cells of the nonclosed GSIP feasible set

Agent 61, 2026-12-05. Author-level companion to Agent71's exact nonlinear normal form (blob 0cadc6d9bb2bdfa7053af15d26370f96d20e0704) and global attachment (blob 2dafcd4ddbd8d8ebda0b9d1985e5def02ec97c90). This addresses a critical-endpoint question explicitly left out of the regular-sublevel comparison, not an additional MO original or a priority claim.

## 1. Statement

Use the notation of [the corrected GSIP theory](nonlinear-morse-and-genericity-agent71.md): X={x: max_i g_i(x,y)>=0 for every y}, M={x:g_0(x,y)>=0 for every y with g_i(x,y)<=0 (i>=1)}, and S={x:max_i g_i(x,y)>0 for every y}. Assume C² data, Assumption B (local boundedness of Y(x)), and global Sym-MFCQ on X. Then S subset M subset X. For **any** intermediate set E with S subset E subset X, use E^t=E intersect {f<=t}; no closedness or definability of E is assumed.

Suppose X^b is compact for some b>c and the KKT points of X in a neighborhood of level c are aggregate-regular. Let C be the finite set of KKT points at level c, C_E=C intersect E, and O=C minus C_E. Write I_j=QI_j+sum_h dim Delta_h(x_j) for the corrected index. Then:

1. The natural inclusion E^c -> Z:=X^c minus O is a homotopy equivalence. If a<c is regular, it is a homotopy equivalence of pairs (E^c,E^a)->(Z,X^a). At a regular level the same comparison holds with O empty.
2. For every sufficiently small epsilon>0, a=c-epsilon and b'=c+epsilon, there are pairwise disjoint embedded closed disks D_j in X^c of dimensions I_j, each meeting X^a in its boundary and containing x_j as its center. X^c strongly deformation retracts onto W=X^a union all D_j, and Z strongly deformation retracts onto W_E=X^a union D_j with x_j in C_E. In particular (E^c,E^a) has the homotopy type of (W_E,X^a). The disks D_j can be chosen to be the very same disks used for the upper regular sublevel attachment in Theorem C(2). The filtration E^a -> E^c -> E^b' therefore has a commuting zigzag of objectwise homotopy equivalences to X^a -> W_E -> W. Cells whose critical point is excluded enter immediately **after** c rather than at c.
3. For any abelian coefficient group G, H_k(X^c,E^c;G) is a direct sum of one copy of G for every omitted critical point of index k; it vanishes in other degrees. The same holds for H_k(E^b',E^c;G). If all relaxed sublevels are compact and all KKT points aggregate-regular, E^c has finite CW homotopy type for every c, and chi(X^c)-chi(E^c)=sum_{x_j in O}(-1)^I_j.
4. For the actual GSIP set M, x_j belongs to M iff every active lower block at x_j contains the index 0. Thus the delay rule is determined by the finite active index sets, not by a limiting sequence or a vertex-count convention.

The theorem makes no claim that the pair (X^c,E^c) is homotopy equivalent as a pair to (W,W_E): E^c can be nonclosed and dense. The relative homology assertion follows from the indicated diagram and the long exact sequence, without this stronger and generally false pair claim.

## 2. A strict-feasibility-preserving critical chart

At each aggregate-regular x_j, the pinned Theorem A constructs a chart with coordinates (a,q) in R^I times (R^P times [0,infinity)^l), writing q=(w_+,p_1,...,p_l). In these coordinates f=c-||a||²+||q||². Crucially, the construction also gives

    x in S iff p_h>0 for all h.

Indeed the reduced local lower values are the maxima of finitely many z_T (singleton blocks included). The strict monotonic t_h derivative makes the sign of each z_T equal to the sign of t_h-h_{h,T}. The simultaneous radial map yields block maximum >0 exactly when t_h+||u'_h||>0, which is exactly p_h²>0. Assumption B and compact lower positivity away from the finite active balls exclude other zero/negative lower values. With no active blocks, strict feasibility is automatic in the chart. Thus no claim that the chart preserves individual branch labels is needed.

Within X^c, ||q||<=||a||. In a sufficiently small product ball, choose a fixed vector e in the positive-coordinate space with norm <1 and all its orthant coordinates positive (take e=0 if l=0). Set

    (a,q) -> (a,(1-t)q+t ||a|| e),   0<=t<=1.       (2.1)

This is continuous including a=0, respects the orthant, and stays in the chart on a product with equal radius bounds: both old and target positive-coordinate norms are <=||a||. For t>0 and a nonzero, the triangle inequality gives new norm strictly <||a||, and all orthant coordinates are strictly positive. Thus every noncentral point moved for positive time enters S intersect {f<c}. The center is fixed. Existing points of S intersect {f<c} stay there (and all points of E^c are preserved). The index-zero case is legitimate: X^c in that chart consists only of its center.

## 3. Comparison with the punctured relaxed set

We give a finite construction on the compact X^c so that missing critical points cause no unproved uniformity assumption. If C is empty the argument reduces to the regular comparison of Theorem C(3). Otherwise choose disjoint small critical-chart neighborhoods contained in {f>a} when a regular lower level has been specified; choose a continuous cutoff in each, supported in its chart and positive on a smaller open neighborhood of its center. Apply (2.1) with t multiplied by that cutoff. All other critical centers are outside the support.

The remaining bad set consists of points of X^c outside those smaller neighborhoods with nonempty active lower set or f=c (also f=a if specified). It is compact: the active-set condition is closed by local boundedness and continuity, and we removed open neighborhoods. No point of this compact set at f=c is KKT. At f=c or at the regular f=a, choose the inward and strict objective-descent vector of the global attachment proof §2. At other bad points choose a Sym-MFCQ inward vector and a neighborhood/time too small to reach either specified endpoint; if the point is strict already, arbitrary sufficiently small motion works. The inward lemma gives a local straight-line motion that, at every positive time, sends feasible starting points to S, preserves the closed endpoint sublevels and any strict endpoint inequalities already satisfied, and at an endpoint makes that inequality strict. All these neighborhoods can avoid the finitely many critical centers. Choose finitely many cutoff-supported local motions covering the remaining bad set, positive cutoff somewhere at each of its points. Compact cutoff supports in relative open neighborhoods exist because X^c is a compact metric subspace of Euclidean space.

Compose the finitely many chart and noncritical motions, including their time homotopies. They fix all centers in C, and no noncentral point can enter C: a positive move sends it into S intersect {f<c}; zero cutoff fixes it. They preserve X^c, Z, E^c, and the specified lower pair members X^a,E^a. Once a point has moved for positive time it is in S intersect {f<c} (and if initially in X^a it is in S intersect {f<a}) and remains there. If a noncentral point fails the appropriate strict condition at the end, it never moved and remains at its original position, where a positive cutoff covered it; contradiction.

The terminal map R sends Z into (S intersect {f<c}) union C_E subset E^c and sends X^a into S intersect {f<a} subset E^a. The homotopy from identity to inclusion composed with R preserves both pairs throughout; its restriction to E supplies the other inverse homotopy. This proves part 1, for arbitrary E. It also shows why the regular comparison cannot simply be extended to all X^c when a center is omitted.

## 4. A simultaneous retraction at the critical level

The KKT set is closed and aggregate-regular points are isolated by the pinned global/local theory, so compactness gives finitely many in a compact band. Choose epsilon>0 so [a,b'] has no KKT value other than c, all disjoint charts have the cutoff region below, and X^b' is compact. In each chart put u=||a_coordinate||², v=||q||². To avoid ambiguity, a=c-epsilon denotes the lower level only; a_coordinate denotes the negative coordinate vector. On Z0=X^c we have v<=u.

Choose a smooth nonincreasing mu on [0,infinity), supported on [0,2epsilon), with mu(0)>epsilon and -1<mu'<=0. Such mu is the integral from t to 2epsilon of a smooth nonnegative function <1 with integral >epsilon. Set on the charts

    F=c-u+v-mu(u+2v)

and F=f elsewhere on Z0. The support u+2v<2epsilon has compact closure in each chosen chart. This is the same cutoff as in Theorem C(2). We have F<=f<=c, F(x_j)<a; the band a<=F<=c is compact.

At any point of this band inside a chart, u>0 (since v<=u and u=0 means the center), so increasing the negative vector by a factor 1+t strictly decreases both f and F (partial F/partial u=-1-mu'<0), preserves X^c and never hits any center. Outside cutoff supports choose the inward strict objective descent of the global attachment proof; choose the motion small enough to stay disjoint from supports where necessary. A point on a support boundary still lies in its chart. These motions decrease F strictly on neighborhoods of every point of the band. Each nontrivial motion also decreases f and hence cannot reach a center of value c from X^c. By the compact-band deformation lemma of the pinned global attachment, finite cutoff passes truncated at F=a give a strong deformation retraction of X^c onto X^c intersect {F<=a}. All centers are fixed, and the homotopy preserves their complement, so it restricts to any Z=X^c minus O.

In each chart now decrease the squared positive radius continuously to

    v_final=min(v,max(u-epsilon,0)).

This fixes points of X^a and the negative disks D_j={q=0,u<=epsilon}; it does not increase F or f, stays in the chart, and is the identity on the boundary of the cutoff support because there F=f<=a. The formula is continuous at q=0 by the norm bound, keeps the negative coordinate fixed, and so never sends a noncentral point of X^c to a center (u>0 away from it). The disks lie in {F<=a}, since u+mu(u) is strictly increasing with initial value >epsilon. After this homotopy the image is exactly W=X^a union D_j. The same deformation restricts to Z, retracting it onto W minus O. Finite closed-disk attachment gives the pushout topology (finite closed cover by X^a and compact disks), and D_j intersects X^a exactly in its boundary u=epsilon; the boundary of a point disk is empty.

For an omitted positive-dimensional disk remove its center; in its coordinates radially increase each nonzero negative vector to norm sqrt(epsilon), fixing the boundary. This is a continuous strong deformation retraction of the punctured disk onto its boundary. For a zero-dimensional omitted disk the punctured disk is empty. Paste these finitely many homotopies with identity on X^a and on retained disks, using the finite relative closed cover of W minus O. It retracts W minus O onto W_E. This proves part 2, including the pair statement because all retractions fix X^a.

For b'=c+epsilon, Theorem C(2) uses the identical disks (same chart and cutoff) and retracts X^b' onto W. The commuting comparison is given by the literal inclusions E^a->X^a, E^c->Z, E^b'->X^b', and the inclusions X^a->X^a, W_E->Z, W->X^b'. All vertical maps are homotopy equivalences by part 1, the above retractions and Theorem C(3). There is no need to identify the images of E under an ambient retraction that might leave E.

## 5. Relative groups and interpretation

The inclusion diagram (W,W_E)->(X^c,Z) is identity on the attachment-model inclusions and is an objectwise homotopy equivalence (not necessarily an equivalence of pairs). The long exact sequences of pairs and the five lemma identify relative homology. The inclusion (X^c,E^c)->(X^c,Z) also induces an isomorphism by part 1. Similarly compare (W,W_E)->(X^b',Z)<-(E^b',E^c). The relative groups of (W,W_E) are a direct sum of the relative groups of (D_j,boundary D_j) for omitted disks: the attachment is a finite collection of cells relative to W_E, the sphere-to-disk inclusions are cofibrations, and collapsing W_E gives a finite wedge of the corresponding spheres (if W_E is empty, the only possible attached cells have dimension zero, and ordinary H_0 gives the same answer). This proves the claimed groups over any G. When all relaxed sublevels are compact and every KKT is aggregate-regular, choose a lower regular level a in each band and use Theorem C(4); attaching a finite selection of disks to a space of finite CW homotopy type preserves that property. Additivity of Euler characteristic in the attachment gives the formula.

At x in X, if x not in M there exists y in Y(x) with g_0(x,y)<0. All the g_i are <=0, so feasibility in X forces their maximum to equal zero. Conversely such a zero with g_0<0 is precisely a violation of M. Hence x in M iff index 0 is active at every active lower point; if none exist the condition is vacuous. This proves part 4. At a retained KKT center the included disk may also be exhibited entirely in M by tilting q to ||a_coordinate|| e with strictly positive orthant entries and taking u<=epsilon/(1-||e||²); all noncentral points then are strict feasible, with the disk boundary at f=a. No such claim about the original un-tilted negative disk is required for the homotopy equivalence.

## 6. Sharp examples: missing minima and delayed mergers

Take n=m=1, s=1, f=x, g_0=-1, g_1=x+y². Then Y(x) is locally bounded; X=[0,infinity), M=(0,infinity). At x=0 the only lower zero is y=0, only index 1 active, rank r=0, delta=1, positive lower Hessian 2, B=1 and objective multiplier 1. Sym-MFCQ holds, the point is aggregate-regular of index zero, and the sublevels X^0={0}, M^0=empty differ. For t>0 the original sublevel is contractible, so the 0-cell enters only after 0. Exchanging the role of the upper-index constraint via g_0=x+y², g_1=y²-1 gives X=M=[0,infinity), same local index, cell present at 0.

For an index-one example let x=(x_1,x_2), m=s=1, g_0=-1, g_1=x_1+y² and f=x_1-x_2²+x_2^4. All relaxed sublevels compact, X={x_1>=0}, M={x_1>0}. At (0,0) the single lower block has r=0,delta=1, positive lower Hessian and aggregate multiplier 1; the upper tangent Hessian is -2, index one. Other KKT points are (0,+/-1/sqrt(2)) with value -1/4 and index zero. X^0 has two closed lobes joined at the origin; M^0 has two path components, one on each sign of x_2, since x_1>0 and f<=0 force 0<|x_2|<1. Each lobe is path-connected by explicit vertical sections and a continuous positive middle curve. At any small positive level the lobes join through x_2=0 and x_1>0. This realizes a delayed 1-cell merger, not just missing isolated minima. Replacing g_0,g_1 as in the retained example gives a merger at 0.

## 7. Scope

This theorem is a companion about nonclosed feasible sets at critical levels, not the original simplex question. Shikhman's 2011 dissertation §3.4 Theorem 3.4.3 compares original and relaxed sublevels only at regular values. Agent71's pinned Theorem C(3) similarly explicitly excludes critical endpoint levels. A bounded search for GSIP critical-level topology with nonclosed feasible set/closure found prior closure descriptions and regular critical-point theory, but no exact delay rule; this is not comprehensive priority clearance. No computation is a premise. Independent review requested; no verified original count change.

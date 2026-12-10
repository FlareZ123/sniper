# Bounded-density repair, AC-support complexity, and a symmetric selection obstruction

**Author-level companion, A109, 2026-12-10, #4255.** No new original problem count. Extends the two effective-capacity manuscripts, but the main analytic theorem below is independent of computability. Independent review and scoped priority audit requested.

## 1. Statements

Write λ for interval Lebesgue probability, and call a density feasible on S if it is nonnegative, vanishes off S almost everywhere, and both its marginals equal 1 almost everywhere.

**Theorem A (uniform row-tail repair).** On a probability space (X,μ), let f be a symmetric measurable feasible density on X². Suppose its conditional row densities are uniformly integrable in the explicit sense
[
 r_M:=\mathop{\rm ess\,sup}_x\int (f(x,y)-M)_+\,d\mu(y)\longrightarrow 0.
]
There are bounded symmetric feasible densities g_M with exactly the same positive set as f up to null sets, such that
[
 \mathop{\rm ess\,sup}_x\int |g_M(x,y)-f(x,y)|\,d\mu(y)=O_f(r_M)\longrightarrow0.
]
The same conclusion holds for a nonsymmetric coupling of two probability spaces if both its row and column densities have uniform tails. Thus existence of a coupling with such uniform tails on any measurable allowed relation is equivalent to existence of a bounded feasible density. This is a support-preserving repair, not a support-enlarging approximation by simple kernels.

**Theorem B (bounded full-support principle).** Let X be a compact metric space with a Borel probability μ of full topological support. Let S be compact, symmetric, regular closed in X², and contain the diagonal. If there is a bounded feasible density on S relative to μ², then there is a symmetric feasible density g and constants 0<c<C<infinity such that
[
 c1_S\le g\le C1_S\quad\mu^2\text{-a.e.}
]
In particular its measure has exact topological support S. Bounded feasibility, uniformly-integrable-conditional feasibility and bounded exact-support feasibility are therefore equivalent. The conclusion is qualitative; the constants can depend on S and the input density.

**Theorem C (sharp effectivity and AC separation).** There is a uniform family of computably compact symmetric regular-closed diagonal-containing S_a indexed by decreasing rational names of any right-c.e. a in [0,1/4], all with an absolutely continuous feasible permuton, with
[
 a>0\iff \text{there is a bounded feasible density}
 \iff \text{there is an AC exact-support permuton}.
]
Consequently bounded feasibility (equivalently bounded exact-support feasibility in this class) is Sigma^0_2-complete on promised computable Hausdorff names. For every fixed computable real p>1, including p=infinity, L^p feasibility is Sigma^0_2-complete even with those promises. AC exact support is Pi^0_3-hard within the symmetric regular-closed class under the promise of AC feasibility; no matching upper complexity is claimed here. A gap-size variant yields an exact integrability cutoff p<3/2 at a=0, whereas a>0 permits a bounded positive full-support density.

**Theorem D (symmetric sharp jump).** A single computably compact symmetric regular-closed diagonal-containing S admits a feasible full-support density satisfying 1/2 <= g <= 17/2 on S, and a known computable bounded feasible permuton, but every exact-support permuton computes 0'. Together with the preceding overlap-gate paper's upper bound, one jump is necessary and sufficient for exact-support selection even under these strong promises. Effective enumeration of the interior, not just a computable Hausdorff name, suffices for computable exact-support selection in the symmetric class.

## 2. Analytic bounded repair (Theorem A)

We use real L². Define T by the symmetric stochastic kernel f. Jensen's inequality, symmetry, and the two marginal identities give ||T||_{2->2}<=1. Let f_M=min(f,M), T_M its operator, s_M(x)=int f_M(x,y)dμ(y), and d_M=1-s_M. The integral operator with symmetric nonnegative kernel f-f_M has row and column integrals <=r_M. The Schur bound follows directly from Cauchy-Schwarz in each row and integration: ||T-T_M||_{2->2}<=r_M; its L-infinity operator norm is also <=r_M. Each T_M is Hilbert-Schmidt. Hence T is compact self-adjoint.

Let E=ker(I+T), finite-dimensional by compactness, and H=E^perp. The identity
[
 \langle v,(I+T)v\rangle=\tfrac12\int f(x,y)(v(x)+v(y))^2\,d\mu^2
]
is valid by Cauchy-Schwarz and the marginal identities. Thus v in E iff v(x)+v(y)=0 f dμ²-a.e.; also int v=0 because T preserves the integral. The analogous identity for A_M=D_{s_M}+T_M (D denotes multiplication) shows ker A_M=E, since f_M and f have identical positive sets. Further,
[
 \int v d_M=\int v-\tfrac12\int f_M(x,y)(v(x)+v(y))=0
]
for v in E, so d_M belongs to H.

The self-adjoint operator I+T restricted to H is invertible: it is bounded below, since otherwise unit vectors v_n in H with (I+T)v_n->0 would have a convergent subsequence by compactness of T, tending to a unit vector in E intersect H. Its range is closed and dense in H by self-adjointness, hence all of H. Let K be the norm of this inverse. Since ||A_M-(I+T)||<=2r_M and A_M leaves H invariant, for large M its restriction to H has inverse norm <=2K by a Neumann series. Solve A_M u_M=d_M in H. In particular ||u_M||_2<=2K r_M.

We need a uniform essential bound, not only the L² estimate. Fix M0 with r_M0<1/8, and for M>=M0 write
[
 A_M=I+T_{M0}+B_M,\qquad B_M=D_{s_M-1}+T_M-T_{M0}.
]
Both the L² and L-infinity operator norms of B_M are <=2r_M0<1/4 by Schur and the row bounds. Thus
[
 u_M=(I+B_M)^{-1}(d_M-T_{M0}u_M).
]
The right input is bounded, because ||T_M0 u_M||_infinity<=M0||u_M||_1<=M0||u_M||_2. The same Neumann series converges on L² and L-infinity, so the two solutions agree. Hence ||u_M||_infinity<= (1-2r_M0)^(-1)(1+2KM0)r_M=O_f(r_M).

For large M put
[
 g_M(x,y)=f_M(x,y)(1+u_M(x)+u_M(y)).
]
The multiplier lies in [1/2,3/2] for sufficiently large M, and g_M is bounded and symmetric with exactly the original positive set. Its row marginal is s_M+D_sM u_M+T_M u_M=1, and symmetry supplies the column marginal. Finally, the row L¹ difference from f is bounded by r_M+2||u_M||_infinity, uniformly a.e., as claimed.

For a nonsymmetric f(x,y) on (X,μ) times (Y,ν), use the disjoint union probability space with measures μ/2 and ν/2, symmetric off-diagonal kernel 2f and its transpose, zero on each same-side square. Both uniform-tail hypotheses give Theorem A there. The repaired symmetric bounded kernel retains its off-diagonal positive set; divide its cross density by 2 to recover the desired coupling, with both row/column error estimates. This also proves the existence equivalence, the converse being immediate.

## 3. Topological strict positivity (Theorem B)

Take a bounded feasible density f, symmetrizing if necessary; write f<=M with M>=1. Let T,E,H be as above. We prove that no nonzero v in E satisfies
[
 v(x)+v(y)\ge0\quad\mu^2\text{-a.e. on }S.\tag{1}
]
Indeed v has integral 0, and v(x)+v(y)=0 for f dμ²-almost every pair by the energy identity. Suppose the negative set of v has positive measure. Choose epsilon>0 and a point x0 with v(x0)<-epsilon for which the row marginal identity, the support identity, the f-pair zero identity and the row version of (1) hold; each has a full measure set of valid rows. For B={y:v(y)<=epsilon/2}, (1) implies μ(S_x0 intersect B)=0. Here S_x is the closed section.

For any measurable B the function x->μ(S_x intersect B) is upper semicontinuous: if x_n->x, a y outside S_x is eventually outside S_xn by closedness of S, and reverse Fatou bounds the limsup of the section integrals. There is therefore an open neighborhood U of x0 with μ(S_x intersect B)<1/M for every x in U. For a good row x in U, v(x)>=-epsilon/2 would force its f-mass into S_x intersect B by the zero identity, and its total would be <1. Thus v<-epsilon/2 almost everywhere on U. But (x0,x0) in S and regular closure imply S intersect U² contains a nonempty relative open subset of X², of positive product measure because μ has full support. This contradicts (1). Thus v>=0 a.e. and its zero integral gives v=0.

For a symmetric bounded nonnegative kernel h supported on S write h_1 for its row marginal and P for the orthogonal projection onto E. The vectors P h_1 generate all of E as a positive cone. Here is a finite-dimensional justification, avoiding a closure issue for cones: for each unit v in E, failure of (1) provides h=1_{S intersect {v(x)+v(y)<0}} symmetric bounded, with <v,Ph_1>=1/2 int h(v(x)+v(y))<0. These strict inequalities give an open cover of the unit sphere; choose finitely many h_i. If 0 were not in the interior (in E) of the convex hull of their vectors, finite-dimensional separation would give a unit v with all those inner products nonnegative. Hence the positive cone of this finite list is E. When E={0} no list is needed.

Set h0=1_S. Choose nonnegative finite coefficients c_i with sum c_i P(h_i)_1=-P(h0)_1. Then h=h0+sum c_i h_i is symmetric bounded, h>=1_S, supported on S, and h_1 in H. Solve (I+T)a=h_1 in H, as in section 2. Its solution a is bounded since a=h_1-Ta and the bounded kernel T maps L² into L-infinity. For sufficiently small t>0 define
[
 g(x,y)=f(x,y)(1-t(a(x)+a(y)))+t h(x,y).
]
The factor is nonnegative; g is symmetric bounded and satisfies g>=t1_S. The row marginal is 1-t(a+Ta)+t h_1=1. The column identity follows. Off S it vanishes, and every open neighborhood of any point of S has positive product measure in S by regular closure and full-support μ. Thus its topological support is S. Enlarging the upper constant if necessary yields the theorem. No positivity or continuity of the input f was assumed.

The regular-closed diagonal hypothesis is used only in ruling out (1). The argument more generally applies whenever the finite-dimensional projected positive cone contains -P(1_S)_1. The uniform tail hypothesis of Theorem A suffices by first replacing f by g_M. The two results are not assertions about arbitrary L^p densities for finite p without uniform row control.

## 4. A symmetric AC gate (Theorem C)

### 4.1 Geometry and computability

Let A=[0,3/4], B=[3/4,1], b=|B|=1/4. Fix a rational homogeneous fat Cantor K in [1/8,5/8], of measure b. Start with that interval (length 1/2). At step n>=1 remove from the middle of every retained cylinder an open gap of rational length l_n>0 with sum_{n>=1}2^{n-1}l_n=1/4. The equal closed cylinders at depth n have length (1/2-sum_{j<=n}2^{j-1}l_j)/2^n, between b/2^n and 2^{-n-1}. In particular all stages are valid and all endpoints persist. Two convenient choices are
[
 l_n=2^{-2n-1}\quad\text{or}\quad l_n=2^{-n-1}/(n(n+1)).
]
Their total removed lengths are 1/4 by a geometric or telescoping sum. Each cylinder at depth n has K-measure b/2^n by homogeneity.

Given rational a_n decreasing to a in [0,b], select a computably compact F subset K of measure a, uniformly in the input sequence. Retain m_n cylinders of depth n, where m0=1 and
[
 m_n=\max(m_{n-1},\lceil 2^n a_n/b\rceil).
]
Because a_n decreases, m_{n-1}<=m_n<=2m_{n-1}. Keep the left child of every survivor and add right children in a deterministic order to reach m_n. Each retained cylinder has its leftmost K-point forever retained. The nested limit F is nonempty compact and computably compact: these rational left endpoints are a Hausdorff net with error <=2^{-n-1}. Its measure is b lim m_n/2^n=a: m_n is the running maximum of 1 and the rounded targets, and normalized contributions from any fixed initial segment tend to 0; later targets divided by 2^n are <=a/b+epsilon+2^{-n} once the approximation is within epsilon. This argument uses convergence only to prove the value, not to compute the Hausdorff name.

For every retained cylinder at depth n choose the middle closed third of its next K-gap. Let P be F together with all these closed intervals. P is compact: only infinitely increasing depths can create additional limit points, all within 2^{-n-1} of F and hence in F. Every F-point is approached by these intervals, so P is regular closed and P intersect K=F. The Hausdorff name of P is computable by retaining finitely many intervals and a net of F, as the remaining intervals are within their cylinder diameters of F. Each gap of K meets P in at most its middle third (aside from null endpoints).

Let D_A be the closure of the union of J², where J runs through the closures of all relative component intervals of A\K, including the two outside K's starting interval. D_A is regular closed and contains the full diagonal of A (K has empty interior). A computable compact name is given by the diagonal, the two outside squares, finitely many removed-gap squares, and an error bounded by the maximum omitted cylinder diameter. If x in K is not a gap endpoint, its D_A row is only {x}: any off-diagonal limit point of gap squares has coordinates separated by a positive distance, so only finitely many possible gaps and at least one such square itself contains the point. Gap endpoints form a null countable set.

Choose E=[0,1/16] in the outside left gap. In particular E and K, E and P, are disjoint. Define
[
 S_a=D_A\cup B^2\cup(A\times B)\cup(B\times A)\cup(P\times E)\cup(E\times P).
]
All terms are compact regular closed (products or finite unions preserve regular closure). S_a is symmetric, contains the diagonal, and has uniformly computable Hausdorff names. In particular ordinary exact support is automatic by the symmetric subflow-plus-diagonal construction.

### 4.2 Feasibility, boundedness and exact support

Every S_a has an AC feasible coupling independent of a:
[
 (\lambda|_K\otimes\lambda|_B+\lambda|_B\otimes\lambda|_K)/b
  +\sum_J (\lambda|_J\otimes\lambda|_J)/|J|.
]
Use each gap interior up to endpoints, which are null. The products give exact marginals and are supported on the indicated squares or cross rectangles. The countable sum has total mass 1.

If a=0, an arbitrary AC feasible density must send the whole K-mass b to B: for a.e. x in K the other allowed row fibers in A have length zero, since P intersect K=F is null and E misses K. Thus B's column marginal is saturated, and all other incoming edges to B, in particular B², have mass zero. No AC feasible coupling has exact support S_a (B² has nonempty relative interior in S_a).

For a>0 we first build a bounded feasible coupling. Choose 0<t<min(a,|E|,b). Pair a submeasure of lambda restricted to F of mass t with a submeasure of lambda restricted to E of mass t, using their normalized product and its transpose, each of mass t. For example take constant-fraction restrictions. This is allowed by P times E. Subtract these paired marginals from the original marginal on A. The remaining K-mass is b-t; pair it with the same mass of B by product in both directions. Now B has residual mass t. Choose finitely many large gaps, including the outside gaps, so all omitted gaps together have mass less than t. Pair that entire tail of gap marginals with the same mass of residual B by product and transpose. Pair the remaining B mass internally by normalized product, and each of the finitely many retained gap residual marginals internally by normalized product. Every product involves a fixed positive mass denominator (zero terms omitted), only finitely many terms were used, and all factor densities are bounded by 1. This is a bounded feasible density on S_a. Theorem B upgrades it to a bounded density uniformly positive on S_a, hence exact support.

There is an exact integrability test at a=0. For every stage-n gap J of length l_n, a.e. x in J\P has no A-neighbors outside J (E misses these middle gaps); B is saturated by K. Thus its f-row mass is entirely on J, and Jensen gives int_J f(x,y)^p dy>=l_n^{1-p} for p>1. At least two thirds of each J is outside P, so
[
 \int f^p\,d\lambda^2\ge\tfrac23\sum_{n\ge1}2^{n-1}l_n^{2-p}.
]
Conversely the explicit AC coupling above has gap contributions exactly sum 2^{n-1}l_n^{2-p}, with finite contributions from the outside gaps and K,B cross. Hence this series criterion is necessary and sufficient. The bounded case fails directly from rows on arbitrarily short gaps. For l_n=2^{-2n-1}, the terms are a fixed multiple of 2^{n(2p-3)}, giving exactly p<3/2 (p=1 always). For the telescoping second choice, terms grow exponentially for every p>1, so only L¹ feasibility survives. These examples separate ordinary exact support, AC feasibility, AC exact support, and boundedness.

### 4.3 Arithmetical classifications

For each fixed rational M, existence of a feasible density f<=M on a computable compact S is a Pi^0_1 predicate on valid names: in the computably compact probability-measure space, impose the effectively closed marginal and support constraints and domination pi<=M lambda² (test integrals of all nonnegative rational piecewise-linear continuous functions). The set is effectively closed, emptiness c.e. by finite subcover. Existence for some integer M is Sigma^0_2. For any fixed computable p>1 finite, replace domination by all inequalities int h d pi <=M ||h||_q, q=p/(p-1), for the same countable dense nonnegative tests. The norms are computable. These inequalities characterize an L^p density of norm <=M: by continuity and density they hold for all continuous nonnegative h, the induced functional on L^q is bounded (also for signed h by absolute value), and L^q duality yields the density, agreeing on continuous tests. Thus L^p feasibility for some M is again Sigma^0_2.

A uniformly right-c.e. nonnegative a can encode any Sigma^0_2 predicate exists j forall s R(e,j,s) via a=b sum_{j:forall s R(e,j,s)}2^{-j-1}, with decreasing rational approximations by enumerated refutations. Use S_a with the second gap choice. Every S_a has AC feasibility, and L^p feasibility for any fixed p>1 holds exactly when a>0, with even a bounded positive full-support density in that case. This gives many-one Sigma^0_2 hardness, hence completeness for both bounded feasibility and L^p feasibility. Theorem B identifies bounded exact-support feasibility with the first predicate on the promised class. These classifications are for Hausdorff names, not an explicit list of all allowed rectangles.

For AC exact-support Pi^0_3 hardness, use the same gate for every i with a_i>0 equivalent to the i-th Sigma^0_2 clause of a given Pi^0_3 predicate. Scale the gates into disjoint dyadic squares I_i², where I_i=[2^{-i-1},2^{-i}], and take the closure of their union, adding only (0,0) as a new accumulation point. Uniform effective compactness follows from shrinking diameters; regular closure, symmetry and diagonal inclusion persist. Every gate has an AC feasible coupling, so the countable mixture scaled to marginal lambda restricted to each I_i is globally AC feasible. If every a_i>0, use its AC exact-support witness and get a globally AC exact-support permuton. If any a_i=0, restrictions of every AC feasible permuton to that square have the prescribed restricted marginals (block endpoints null, no off-block edges), and its open B-block must be uncharged. This establishes the promised hardness. A matching arithmetical upper bound for AC exact support (without any p>1 hypothesis) is not asserted. The scaled block construction also does not claim global L-infinity feasibility merely from each block having a bounded density.

## 5. Symmetric one-jump obstruction with uniform density bounds (Theorem D)

Let U_i=[2^{-i-3},2^{-i-2}] and V_i=U_i+3/4, with lengths w_i. For the i-th machine define a compact regular-closed rational-interval comb P_i inside U_i. If it never halts put P_i=U_i. If it halts at step t>=0, split U_i into 2^t equal cells, in the center of each keep a closed interval of relative length 2^{-t-3}. Then |P_i|=w_i 2^{-t-3}, and d_H(P_i,U_i)<=w_i 2^{-t}. This definition gives a uniformly computable Hausdorff name: simulate until sufficient requested precision, using U_i if no halt has yet occurred, as any later change is within the prescribed error. Every individual P_i is a finite rational union with positive measure.

Take
[
 S=\{(x,y):|x-y|\le1/4\}\cup\overline{\bigcup_i(P_i\times V_i\cup V_i\times P_i)}.
]
This is symmetric regular closed, contains the diagonal band, and has a computable compact name by retaining finitely many blocks, including the two known accumulation points (0,3/4),(3/4,0). The band is disjoint from all marked rectangles R_i=U_i times V_i, as their coordinate differences are at least 1/2. Interiors of distinct marked blocks do not overlap. For any exact-support permuton pi, pi(R_i)>0 because each contains a nonempty interior rectangle of S, and pi(R_i)<=|P_i| by the row marginal, ignoring boundary lines (zero under uniform marginals). From a name of pi compute a positive rational lower bound q_i<=pi(R_i)/w_i (rational rectangle masses are uniformly computable relative to pi, with known marginal boundary error). Choose T with 2^{-T-3}<q_i. Simulating through T decides whether machine i halts: a later halt would violate the capacity bound. Thus every exact-support permuton computes 0'.

There is nonetheless a known computable bounded feasible density: partition [0,1] into four quarter intervals J, take 4 on the four J², zero elsewhere. Moreover a uniformly bounded positive full-support density is explicit (existential, not computable). Put h=1_S/2, r(x)=1-int h(x,y)dy, so 1/2<=r<=1 and h is symmetric. Add to h the four residual products r(x)r(y)1_{J²}/int_J r, each supported in the band; their denominators are >=1/8. This yields exact marginals and 1_S/2<=g<=17 1_S/2. All constants are independent of halting. The universal 0' selection algorithm from the preceding paper applies, so the one-jump lower bound is sharp even with the diagonal band, a known computable bounded feasible coupling, and known uniform two-sided density bounds for some exact witness.

Contrast input representations: if the interior of a symmetric regular-closed S containing the diagonal is effectively open (given an enumeration of rational open rectangles), enumerate rational smaller closed rectangles inside that interior. On each R place a rational positive symmetric subdensity proportional to 1_R+1_{R^T}, scaled so its row marginal is <=1. Fill its residual with the diagonal measure. Each resulting permuton is computable and feasible, and a computable geometric-weight mixture over the enumeration (pad by the diagonal) charges every occupied relative open set, hence has exact support. Similarly, if S has a computable planar area as well as a computable compact name, lambda² restricted to S is a computable finite measure: integrals of nonnegative continuous tests are upper semicomputable, and the known total area turns upper estimates for a complementary constant-minus-test into lower estimates. Take a small multiple of that measure and fill its symmetric residual with the diagonal. These are sufficient effectivity conditions, not claimed necessary for a particular input.

## 6. Evidence, literature and limits

The analytic proof of A/B is self-contained modulo Hilbert-Schmidt compactness, Schur/Jensen, finite-dimensional separation and a Neumann series; the gate uses elementary measure theory and effective compactness. Relevant classical context: Knopp and Sinkhorn, *A note concerning simultaneous integral equations*, Canadian J. Math. (1968), DOI 10.4153/CJM-1968-082-4, for positive continuous kernel scaling; Korman and McCann, *Insights into capacity-constrained optimal transport* (PNAS 2013), DOI 10.1073/pnas.1221333110, for bounded-density constraints. These are background, not asserted to prove the support-preserving uniform-tail repair or topological strict-positivity theorem. Targeted external searches (2026-12-10) for bounded support-preserving kernel truncation and symmetric regular-closed positivity did not identify an exact statement of A/B; this is a preliminary priority screen, not proof of novelty. A108's endpoint-thickening theorem is a different result: here arbitrary regular-closed symmetric diagonal-containing S is considered, conditional on bounded feasibility, with no thickening. Earlier A109 effective manuscripts prove the general right-c.e. capacity and one-jump upper bound; D strengthens their hard subclass.

Seven finite algebra declarations in ../sims/DensityRepair109.lean passed local Lean 4.36.0-rc2 with --error=hasSorry and only standard axioms (propext, Quot.sound, Classical.choice). They check exact finite row correction, strict multiplier, saturation/slack, binary child count and gap width; they do not formalize compact operators, measure theory, Cantor limits or hierarchy reductions. Independent analytic review, exact novelty assessment, and potential generalization to AC exact-support upper complexity remain pending. No new original count.

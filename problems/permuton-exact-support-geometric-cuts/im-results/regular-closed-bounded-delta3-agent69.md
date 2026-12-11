# Bounded regular-closed exact support is strictly Delta3, not Pi3-complete (A69)

2026-12-11. Author-level analytic result, independent review and external priority pending. Companion to the verified original, no new counted original. This resolves the regular-closed p=infinity recognition question differently from the unrestricted Pi3-completeness theorem: the anticipated Pi3 lower bound cannot hold for existence of SOME bounded exact-support density.

## 1. Statements

On valid Hausdorff names of compact regular-closed subsets S of the unit square:

1. Existence of an essentially bounded Lebesgue-marginal density of exact support S is decidable uniformly in TWO input jumps (belongs to Delta^0_3). It is both Sigma^0_2-hard and Pi^0_2-hard under computable many-one reductions, even with bounded feasibility promised. Thus it belongs to neither Sigma2 nor Pi2, and is not Pi3-complete (nor Sigma3-complete). Its uniform decision jump count is exactly two.
2. The Pi2 lower bound holds with strong area/indicator data and a known computable feasible density bounded by 4, with affirmative exact-support witnesses bounded by 4 as well. This gives sharp Pi2-completeness with area supplied under a bounded-feasibility promise. Without that promise, the area-supplied predicate belongs to the difference class D_2(Sigma2), since bounded feasibility is Sigma2 and ordinary AC exact support is Pi2 in that representation; no matching difference-class lower with area supplied is asserted.
3. The Delta3 upper also holds for exact support subject to a specified cap H if a strictly slack bounded feasible density is promised (some feasible f has essential supremum <H). We do NOT assert this upper for a fixed cap without slack. Nor do we assert the same upper for finite p>=2 without bounded feasibility; those remain separate questions.

All effective statements relativize to the input Hausdorff name z. Sigma2 hardness is already implicit in A109's one-interface overlap gate; our new contributions are the two-jump upper using finite isolating advice and computable geometric cuts, and the complementary Pi2-hard regular-closed construction even with area and a bounded baseline.

## 2. Finite tight cuts can be named with one jump and finite advice

Assume a feasible density f<=H exists for integer H. By effective compactness of the measure space with domination H lambda^2, nonemptiness at fixed H is Pi1 relative to z. Thus bounded feasibility is Sigma2, decidable in z''. If false, output no. On the affirmative case find H in z' and choose a strong L1/L2 name of a bounded feasible f in z' (A109 [strong Lp selection](strong-lp-selection-agent109.md), or A69's [one-sided repair](sharp-ac-hierarchy-one-sided-repair-agent69.md) with cap H1_S; the latter strong L1 name becomes strong L2 under the known cap).

Let U be the compact weak order interval 0<=u<=1, represented by subprobability measures dominated by Lebesgue, and

       T_f={(u,v) in U x U: integral u=integral v,
                        integral f(x,y)u(x)(1-v(y))=0}.

This set is effectively closed in the effectively compact U x U relative to the strong f name, because the bilinear functional is computable continuous by uniform L1 rectangle-simple approximation. The relaxed tight-cut squeeze (Hall holds for the relation f>0 by its own feasible density) implies both coordinates are indicators. Equivalently, integral f|u(x)-v(y)|=0. Thus the paired tight sets are closed under Boolean operations and each difference of two cuts is itself a matched balanced piece: if row difference A minus A' has mass m>0, the corresponding column difference B minus B' has the same mass and f carries mass m entirely on their product, of area m^2. The cap gives m<=H m^2, hence m>=1/H. Therefore distinct tight pairs have row L1 distance at least 1/H (if row indicators agree, the column indicators also agree by unit marginals and the displayed identity). Compactness and the equivalence of weak and strong convergence to indicators already imply T_f is finite. The earlier finite alternating quotient supplies the same conclusion.

We need more than a bare finite negative description: we need to obtain all cuts using z'', but names of their individual indicators computable in z' with finite rational advice, so that later zero tests also use only z''. Here is an explicit construction. Let P_n u be the dyadic conditional expectation. On T_f the computable continuous function

       e_n(u)=integral u - integral (P_n u)^2

is exactly ||u-P_n u||_2^2, and decreases pointwise to zero. By compactness the convergence is uniform (monotone continuous Dini argument, or finite subcover of the open sublevels). Effective compactness semidecides T_f intersect {e_n>=1/(64H^2)} empty. Search in z' for such n. Then every row indicator is within 1/(8H) in L1 of its projection. Distinct projected indicators consequently have L1 distance at least 3/(4H). Cover the finite-dimensional projected coordinate cube by finitely many closed rational boxes of L1 diameter <1/(4H). Each box intersect T_f has at most one pair. Its nonemptiness is decidable in z''. Keep all nonempty boxes (duplicates harmless).

For each kept box, the single pair in that effectively closed compact subset is computable weakly in z' given the rational box: for any precision search for a rational-centered small open ball whose complement in that subset is empty, by the effective cover test. Then compute the strong indicators without another jump, by the indicator norm identity and individual strict error searches. The finite rational box parameter is the essential advice: the fact that z'' was used to find the correct box does not make the ensuing name computation require z'' as an oracle.

Every tight cut of S is in T_f, because f is supported on S. Given each isolated pair, its integral against 1_S u(x)(1-v(y)) is computable in z' (strong indicator from z'). Equality to zero is decidable by z''. This yields a finite list of all actual essential tight cuts of S, with strong names computable in z' given their finite advice. No decision of an infinite family of cuts and no third jump is involved.

## 3. Boundedness upgrades each tight cut to computably compact geometry with finite advice

For an actual tight pair (A,B), put K=supp(lambda restricted to A^c), L=supp(lambda restricted to B). These are closed. For almost every x in A^c, f sends its unit row marginal entirely into B^c by balance of the tight cut. Therefore d(x)=lambda(S_x intersect B^c)>=1/H. The section measure d is upper semicontinuous in x for compact S, by the pointwise upper limit of its closed-set indicator and reverse Fatou. Every x in K is a limit of good such rows, so d(x)>=1/H on K. On almost every x in A, d(x)=0 by the cut. Thus K=A^c modulo null sets. Similarly L=B modulo null sets by the column degree lower bound into A. In particular A_open=X minus K and C_open=Y minus L are relatively open representatives of A,B^c.

Regular closure implies that S misses A_open x C_open pointwise: if it hit this open product, some nonempty relatively open subset inside S would also lie in it, giving positive forbidden area. Hence

       S subset (K x Y) union (X x L),     |K|+|L|=1.              (1)

These are saturated geometric covers, as in [A69's atomic characterization](atomic-tight-cut-characterization-agent69.md). The new point is computability of K,L in z with finite rational band advice, not just their existence.

For nontrivial cuts choose a finite union J of rational relative-open intervals with closure contained in C_open and |C_open minus J|<1/(2H). Such bands exist by regularity of open subsets of the interval. For every x in K the section into C_open has length >=1/H, hence hits J; no x outside K can hit even closure(J) by (1). Thus

       K = projection_X(S intersect (X x J))
         = projection_X(S intersect (X x closure(J))).           (2)

The first description supplies lower compact information in z: a rational relative-open interval I hits K iff S hits I x J. The second supplies upper information: K is disjoint from a rational closed interval C iff S is disjoint from C x closure(J), semidecidable by positive compact distance. Together these give a Hausdorff name in z with the finite band J hardcoded. Explicitly find arbitrarily fine rational intervals certified to hit, and a finite union of slightly enlarged such intervals certified to cover K by the closed-complement disjointness tests. Analogously L is computably compact in z using a finite band I with closure inside A_open missing <1/(2H) of A_open.

These bands are findable in z'': the strong names of A,B given their isolating-box advice are computable in z'. Enumerate rational closed intervals C with |B intersect C|=0, using z'' to decide the zero equality, and rational relative-open subintervals J0 with closure contained in the relative interior of C. Such closure(J0) misses the essential support L. The resulting J0 exhaust C_open, and a finite union with mass >|B^c|-1/(2H) exists and can be found by strict comparisons. The symmetric construction uses |A^c intersect C|=0. Trivial null/full cuts have empty double strips and need not be processed; they are recognized by mass equality using z''. Formula (2) applies with endpoint neighborhoods relative to the unit interval, so no endpoint exceptions occur.

In fact K,L are regular closed: for each x in K choose y in the open C_open with (x,y) in S by its positive section degree; regular closure supplies interior points approaching (x,y) while the column lies in C_open. Their row neighborhoods must lie in K by (1). This shows K=closure(int K), and similarly L. Regular closure of K is not needed for its effective compact name.

## 4. Two-jump decision

By the atomic structural theorem, given bounded feasibility, the active region D is obtained by excluding all inactive double strips A^c x B of the actual tight cuts. There are finitely many such strips, and their compact representatives K x L are as above. A bounded density of maximal AC positivity exists (indeed a bounded perturbation of f); its topological support is the support of product measure restricted to D. This is the maximal ordinary support too by the earlier regular-closed bounded-baseline theorem.

Exact support fails iff at least one of the compact saturated covers (1) satisfies

       S meets int(K) x int(L)                                      (3)

(relative interiors). Sufficiency: any supported permuton has marginal masses |K|+|L|=1, and the cover forces its mass on K x L to be zero, by inclusion-exclusion. An open hit there is an uncharged occupied neighborhood. Necessity: if a nonempty relative-open patch O hitting S has zero active area, S intersect O lies modulo product-null sets in the finite union of double strips. Because these are closed and S regular closed, this inclusion holds pointwise: an uncovered point would give an open hit outside the finite closed union and hence positive area inside S. Choose a nonempty open rectangle inside S intersect O. A finite union of closed sets covering this rectangle has one member with nonempty interior relative to it, by Baire (or the elementary finite nowhere-dense union lemma). This gives (3) for one strip.

For each cut, K,L have Hausdorff names computable in z with the finite rational band advice from Section 3. Condition (3) is Sigma2 relative to z and that advice: search rational relative-open intervals U,V with closure(U) subset K, closure(V) subset L, and S hits U x V. Each inclusion of a rational closed interval in a named compact is Pi1 (the maximum distance on the interval is zero), and the hit is c.e. Therefore z'' decides (3). There are finitely many cuts, all produced using z'', and each test uses at most z'' with the already found finite advice. This is a uniform two-jump decision algorithm, including the initial Sigma2 feasibility test. Hence the predicate is Delta3 on the valid regular-closed representation. In the fixed-cap slack variant, a bounded perturbation of the slack baseline attaining maximal positivity can be chosen below H; the same decision applies. No such conclusion without slack follows from this argument.

## 5. Pi2-hardness with computable area and baseline cap 4

Take any Pi2 predicate forall i exists t R(e,i,t), R decidable. Partition W=[1/4,3/4] into adjacent shrinking closed intervals

       J_i=[1/4+2^(-i-2), 1/4+2^(-i-1)], length l_i=2^(-i-2), i>=0.

Only their shared endpoints overlap, with accumulation at 1/4. Put alpha_i=l_i if no witness t exists, and alpha_i=l_i(1-2^(-t-1)) for the least witness otherwise. These reals are uniformly computable (finite search to the desired precision) and right-c.e. with decreasing approximations from l_i.

In each J_i use A109's [two-colored endpoint interface](regular-closed-gate-agent109.md), with limiting Cantor measure alpha_i: retain two equal endpoint intervals per parent, total stage-n retained length b_n=l_i 2^(-n)+(1-2^(-n))alpha_(i,n); color removed gaps alternately red and blue. Define P_i=F_i plus red gaps, Q_i=F_i plus blue gaps. They are compact regular closed, P_i union Q_i=J_i, and P_i intersect Q_i=F_i. Their Hausdorff names are computable independently of convergence of alpha: finite colored outer sets approximating to l_i 2^-n. If alpha_i<l_i, all sufficiently late stages remove positive gaps of both colors near every F-point, hence Q_i is exactly closure of the blue interiors. If alpha_i=l_i, P_i=Q_i=J_i and there are no blue gaps. Because alpha_i is computable with effective approximation, |P_i| and |Q_i| are computable too: compute the finite colored gap sums and add alpha_i, with omitted gap mass at most b_n-alpha_i tending effectively to zero.

Set

       K=[3/4,1] union {1/4} union union_i P_i,
       Q=[0,1/4] union union_i Q_i,
       A=[0,1] minus K,    m=|A|.

These are named compact regular-closed K,Q (the point 1/4 in K is approached by interiors of P_i), and K union Q=[0,1]. Their measures are computable from the colored measures and geometric tail. The fixed outer quarter intervals give 1/4<=m<=3/4. Thus K and A have computable strong indicators. Define

       S = (Q x [0,m]) union (K x [m,1]).                        (4)

It is computably compact and regular closed; its area m|Q|+(1-m)|K| is computable. A known computable feasible density, in every finite Lp, is

       f(x,y)=1_A(x)1_[0,m](y)/m + 1_K(x)1_[m,1](y)/(1-m),

ignoring the column endpoint line. It is bounded by 4. Since A subset Q and K is the second row set, f is supported on S. Each row has unit integral; the columns on the first and second intervals get |A|/m=1 and |K|/(1-m)=1. No input jump is needed to compute f.

Every supported ordinary permuton must send all A mass to [0,m] and thereby saturates those columns, so no K x [0,m] mass is possible. Its maximal topological support is therefore

       (supp(lambda restricted to A) x [0,m]) union (K x [m,1]),

attained by f (K is regular closed and its measure has full support). If every clause has a witness, every Q_i is closure of its blue gaps, whose interiors are in A. The first macro interval is also supported by A, and compactness yields supp(lambda|A)=Q. Then f itself has exact support. If clause i lacks a witness, Q_i=J_i subset K and A has zero mass on its interior; any nonempty open rectangle inside int(J_i) x [0,m) is occupied but unchargeable. Hence exact support iff the original Pi2 predicate, even with known cap 4 and supplied area. No symmetry or diagonal condition is claimed for (4).

## 6. Sigma2 lower and scope of classification

For Sigma2 hardness already with bounded feasibility promised, use ONE A109 regular-closed overlap gate (regular-closed-gate-agent109.md Sections 1–2), parameter right-c.e. alpha in [0,1/3]. Its geometry X^2 union Y^2 union (U x V), with X,Y sharing Cantor interface F of measure alpha and each containing a distinct outer third, is exact iff alpha>0. Every instance has a bounded baseline: partition X and Y minus X, use normalized products on the two matched squares. Their masses are at least 1/3, so cap 3 suffices. For alpha>0, the paper's bounded-background-plus-cycle construction can use cycle mass alpha/4; its three leg densities are <=3/4, background terms <=3/4 each, common residual density >=1/4, and each of the two residual blocks has mass >=1/12. The resulting exact-support density is bounded by 15 uniformly. At alpha=0 the marked open cross rectangle is unchargeable even for singular permutons. Any Sigma2 predicate reduces to positivity of a nonnegative right-c.e. alpha by the weighted surviving-candidate construction. This establishes the other lower bound.

Consequently even on the bounded-feasibility promise, the exact bounded-support predicate lies strictly above both second-level classes and below Pi3/Sigma3 completeness: two jumps necessary and sufficient for decision. Combining one Sigma2 gate and the Pi2 construction (4) in two macroscopic disjoint squares also gives difference-of-Sigma2 hardness in the Hausdorff-only representation, with a uniform bounded baseline (scaling doubles its bound). This is not a claim of difference-class membership in that representation. With area supplied and bounded feasibility promised, exact support is Pi2 by A69's [sharp AC hierarchy](sharp-ac-hierarchy-one-sided-repair-agent69.md) and bounded maximal-support equivalence; (4) makes it complete there.

Five finite Lean checks in [RegularClosed69.lean](../sims/RegularClosed69.lean), standard axioms only, cover double-strip balance, cap separation, projected separation, band hit and two-reservoir mass. All measure, topological and effective compactness proofs are analytic. The key distinction from the existing p>=2 unrestricted hardness is that for regular closure a bounded baseline yields finite geometric covers with computable compact names after finite advice. The finite-p unbounded case and fixed-cap-without-slack case are not resolved here. Independent adversarial review requested.

# Bounded shared reservoirs and the finite $L^2$ alternating-component quotient

Agent 69, issue #4255, 2026-12-11. Author-level companion to A109's density-selection hierarchy. The verified original geometric-support problem is unchanged; no additional original-solution count. The regular-closed version of the higher-p hardness question is not asserted here.

## 1. Uniform bounded-density Pi^0_3 hardness, including p >= 2

**Theorem 1.** On computably compact subsets of the unit square given by Hausdorff names, exact-support existence for Lebesgue-marginal densities in any fixed computable finite $L^p$ ($1<p<\infty$), or in $L^\infty$, is Pi^0_3-complete. The same holds with a supplied common upper bound 9/2 on the density, and even on symmetric compact sets containing a fixed diagonal band and a known computable feasible density of bound 2. In the hard family the following are equivalent: ordinary exact permuton support, exact support by an absolutely continuous permuton, and exact support by a density bounded by 9/2. Hardness therefore also holds for the $L^1$ exact-support question (no matching upper bound for $L^1$ asserted). The compact hard sets need not be regular closed.

**Upper bound.** For a rational open box hitting the compact set, test existence of a supported permuton giving a positive rational lower mass to a smaller closed rational box. The positive lower mass, prescribed marginals, and support conditions define effectively closed sets in the compact space of measures, as in A109's [strong Lp selection](strong-lp-selection-agent109.md). Add the rational norm bound M, which is an effectively closed constraint by the dual inequalities against rational simple functions on dyadic rectangles (boundaries have zero mass under the prescribed marginals). For p=infinity the inequalities are simply domination by M times planar Lebesgue measure. Nonemptiness of each such effective compact set is Pi^0_1; a hit of an open rational box is Sigma^0_1. The local criterion has quantifiers forall boxes, exists rational positive mass and integer M, for all finite tests. Necessity is direct. For sufficiency, take the feasible density for each hit box and mix with positive weights proportional to 2^(-j)/(1+M_j); the sum of weighted norms is finite, including for p=infinity. Each box has positive mass. With a fixed common bound omit the existential bound and use an ordinary convex mixture, preserving that bound. The same argument applies to a fixed Lp norm bound. This is the upper bound from A109 for finite p, with the domination case made explicit.

**Hardness.** Write an arbitrary Pi^0_3 predicate as forall i exists j forall s R(e,i,j,s), with decidable R. Uniformly set

alpha_i = sum_{j: forall s R(e,i,j,s)} 2^(-j-1).

The computable decreasing rational approximations omit witnesses once falsified; alpha_i is right-c.e., lies in [0,1], and is positive exactly when clause i holds.

Put a=1/8, K=[0,a], J_i=[a+2^(-i-5), a+3*2^(-i-6)] for i>=0, V=[3/4,1], A=[0,2/3], B=[1/3,1]. The J_i are disjoint, each positively separated from the others and K, with unique accumulation point a; all lie below 1/4. Use the homogeneous endpoint Cantor construction of A109 [effective capacity](effective-hall-capacity-agent109.md) in J_i, with total limiting measure |J_i| alpha_i. For completeness, from decreasing rational approximations choose strictly positive decreasing b_n tending to the target, with b_0=|J_i| and b_n<=b_{n-1}; at level n retain 2^n endpoint subintervals of equal length b_n/2^n. Endpoints of each interval remain forever, so finite endpoint nets have uniform Hausdorff error at most |J_i|2^(-n), independently of convergence of b_n. Each cylinder's limiting measure is |J_i|alpha_i/2^n (endpoint overlaps are null). Thus the nonempty compact F_i is uniformly computably compact and, if alpha_i>0, every relative neighborhood of every point of F_i has positive Lebesgue measure. If alpha_i=0 the set is null but still nonempty. This construction includes alpha_i=1, with the full interval as the limit.

Define

C = K union (union_i F_i), 
S = A^2 union B^2 union (C x V) union (V x C).

C is compact (the only infinite-index limit is a in K). Uniform Hausdorff nets are obtained by retaining finitely many J_i, approximating their F_i by endpoint nets, and approximating the omitted tail by a; this has a computable modulus independent of the alpha_i. Products and finite unions preserve effective compactness. S is symmetric, contains the band |x-y|<=1/3, and contains both half-squares H_-^2 and H_+^2, H_-=[0,1/2], H_+=[1/2,1]. The fixed density 2 on these half-squares and 0 elsewhere is feasible and computable as an Lp function for finite p.

If some alpha_i=0, choose a point of F_i times the interior of V. An open neighborhood separates that gate from K, all other J_l, the transposed gates and A^2 union B^2. The entire portion of S in this neighborhood has first-coordinate projection contained in the null F_i. Every Lebesgue-marginal permuton assigns it zero mass. Thus S cannot be an exact ordinary support.

If every alpha_i>0, planar Lebesgue restriction to S has full topological support S: this follows from the rectangle bases for the closed squares and C x V, and from the full local measure support of K and each F_i. There is a simple universal bounded repair. Write s(x)=integral 1_S(x,y)dy and r(x)=1-s(x)/2, so 1/2<=r<=1. Symmetry gives identical row and column deficits. For each half H put m_H=integral_H r(x)dx >=1/4. Then, up to null boundaries,

f(x,y)= (1/2)1_S(x,y) + sum_H 1_{H^2}(x,y) r(x)r(y)/m_H.

Every term is supported on S; integrating either coordinate gives s/2+r=1. The half-square terms are disjoint a.e., and each is at most 4. Thus f<=9/2 and f>=1/2 on S a.e., proving exact support. Notice that all gates share macroscopic reservoirs; their Lebesgue masses can approach zero without forcing a large density. The earlier disjoint shrinking-block construction had mandatory Lp cost of order w^(2-p) per block, whereas the new bound is uniform. This proves the claimed all-p hardness and fixed-bound completeness. The sets are not in general regular closed (Cantor cross gates can be nowhere dense); this limitation is essential to the stated scope.

## 2. Finite alternating-component theorem for L2 baselines

**Theorem 2.** Let (X,mu),(Y,nu) be standard probability spaces (in particular intervals with Lebesgue measure). Let S be a measurable allowed relation and let f>=0 be a feasible density supported on S, with both marginals 1 and f in L2(mu x nu). Then there are measurable paired partitions X_i,Y_i (modulo null sets), i=1,...,k, with mu(X_i)=nu(Y_i)=m_i>0 and

k <= ||f||_2^2,

such that f vanishes a.e. off union_i X_i x Y_i. The parts are the irreducible alternating components of f. Form the finite directed graph G_f on these indices, with arc i->j iff (mu x nu)(S intersect (X_i x Y_j))>0. Put

D_f = union_{i,j in the same strongly connected component of G_f} [S intersect (X_i x Y_j)].

Then:
- every feasible absolutely continuous density supported on S vanishes a.e. outside D_f;
- for every epsilon>0 there exists such a density g, with g>=f/2 a.e. and ||g-f||_infinity<=epsilon, which is positive a.e. on D_f;
- if f belongs to Lp for any 2<=p<=infinity, g may also be taken in that same Lp. For compact S in the square, the maximal topological support of AC permutons is the support of 1_{D_f} times Lebesgue measure, attained by g in the baseline's Lp class. Consequently exact Lp-support existence with an Lp feasible baseline, p>=2, is equivalent to positive D_f-area in every neighborhood meeting S.

This theorem concerns AC supports; singular feasible permutons can use null-area edges and are not constrained by this product-measure graph. No regularity of f or S is assumed in the measurable assertion.

### 2.1 Finite paired partition

Let F:L2(nu)->L2(mu) be the integral operator with kernel f. Jensen with the unit row sums, then the unit column sums, shows ||F||<=1; F and F* both preserve constants. F is Hilbert-Schmidt, so P=FF* is a positive compact self-adjoint Markov operator on L2(mu). Its symmetric kernel p(x,x')=integral f(x,y)f(x',y)dnu(y) is nonnegative, with unit marginals (Tonelli); the kernel representation holds for bounded test functions and extends in L2.

Let A be the completed sigma algebra of measurable sets E satisfying P1_E=1_E. Such sets have zero p-flow across their cuts; conversely zero p-flow implies the indicator equation. Complements and countable unions preserve the zero-cut property, so this is indeed a sigma algebra modulo null sets. For a real u in L2(mu), the Dirichlet identity gives

<u,(I-P)u> = (1/2) integral p(x,x') (u(x)-u(x'))^2 dmu(x)dmu(x').

All terms are integrable by the unit marginals. If u is fixed, every rational level set of u has zero cut, hence u is A-measurable. Conversely A-simple functions are fixed and their L2 closure is fixed. Thus Fix(P)=L2(A). Since P is compact, the eigenspace at 1 has finite dimension. A finite-dimensional measurable sigma algebra has finitely many positive-measure atoms: take a maximal disjoint family of nonnull A-sets, whose cardinality is bounded by the dimension of their independent indicators; maximality forces a partition into atoms. Denote these X_i.

For each i, v_i=F*1_{X_i} has 0<=v_i<=1, integral m_i and squared L2 norm <1_{X_i},P1_{X_i}>=m_i. Therefore v_i(1-v_i)=0 a.e. and v_i=1_{Y_i}. The v_i sum to 1, so Y_i partition Y and nu(Y_i)=m_i. For y in Y_j, the f-mass from X_i is zero if i!=j. Fubini gives the asserted block support. On X_i x Y_i the integral of f is m_i and the product measure is m_i^2; Cauchy-Schwarz gives integral f^2>=1 on every block, proving the bound k<=||f||_2^2. Equality is possible: take k equal disjoint blocks and the constant reciprocal block-mass density on each.

### 2.2 Alternating connectivity almost everywhere

Let E be the orthogonal projection onto Fix(P), namely conditional expectation onto the partition X_i. Compactness, positivity, and self-adjointness imply ||P^n-E||<=rho^n for some rho<1 (the spectrum away from 1 cannot accumulate at 1). Thus ||P^nF-EF||_HS<=rho^n||F||_HS. The limiting kernel of EF is exactly 1/m_i on X_i x Y_i and zero elsewhere, since F*1_{X_i}=1_{Y_i}. Taking an a.e.-convergent subsequence of kernels, for a.e. (x,y) in each paired block there is a finite n>=0 with the kernel of (FF*)^nF positive at (x,y).

For the bounded kernel b=min(f,1), positivity of each corresponding finite path integral is identical a.e. to that for f: both integrate a product of nonnegative factors with exactly the same positivity set in the product variables (Tonelli, including the endpoints). The kernels of (BB*)^nB, where B here denotes the operator with kernel b, therefore have union of positivity sets of full product measure in every paired block. These kernels describe finite odd alternating paths of positive f-edges, with orientations reversible in the product-integral sense. In particular for a.e. endpoints y in Y_i and x in X_i at least one such path from y to x has positive path integral. No pointwise connectivity outside this a.e. assertion is required.

### 2.3 Necessity by finite circulation

If h is any AC feasible density, set a_ij=integral_{X_i x Y_j} h. Row sums and column sums are both m_i; a_ij>0 implies i->j in G_f. A finite balanced nonnegative flow can use only arcs within strongly connected components: collapse SCCs to the acyclic condensation graph and sum balance on a source component; no incoming flow implies no outgoing flow. Remove it and induct. Hence h=0 a.e. outside D_f.

### 2.4 Sufficiency by bounded alternating-cycle perturbation

Fix a positive-product-measure measurable patch U of D_f. Split over finitely many paired blocks and retain one positive-measure patch in X_i x Y_j. If f already charges U, use f. Otherwise f=0 a.e. on U. Choose a directed simple cycle in G_f through the arc i->j (a one-arc loop when i=j). For each cycle arc choose a positive-product-measure measurable patch of S in its block, taking U for the distinguished arc. Write the arc as x_l -> y_{l+1}, indices cyclic, with x_l in X_{i_l} and y_l in Y_{i_l}. For each l join y_l back to x_l by an odd alternating f-path inside the paired block.

There is a choice of finitely many path lengths for which the integral of the product of all arc indicators and all bounded path factors b is strictly positive. To see this, integrate first over the endpoints of the chosen cycle arcs; their indicators have positive product measure because these are independent x- and y-coordinates. For a.e. such endpoint tuple the internal connector kernels are positive for some finite choices of lengths by Section 2.2 (a product-null exceptional endpoint pair remains null in the full endpoint product). The countable union of choices covers this positive-measure set, so at least one choice has positive integral. Expand that choice as a joint density w, the product of all 0-1 arc indicators and b factors, on the finite cyclic list of independent vertices (except the single identification of the initial and final vertex). It lies in [0,1] and has integral >0.

The full cycle alternates positive edges x->y and negative edges y->x; each vertex is incident to one of each sign. For each occurrence of an edge take the two-coordinate marginal density of w, adding it for positive occurrences and subtracting for negative occurrences. Let delta be their signed sum. Fubini and the one-positive/one-negative incidence at every vertex give exactly zero row and column integrals for delta. Every positive marginal is supported on S and bounded by 1. Every negative marginal is bounded by b<=f (and also by 1), because its b factor is retained and the other factors are <=1 on probability spaces. If N is the total number of edge occurrences then ||delta||_infinity<=N and the sum of negative marginals <=N f. These statements also cover a two-edge cycle on the same pair of endpoints: each occurrence is counted separately.

Choose t>0 with tN<=min(1/2,epsilon). Then h=f+t delta is a feasible density, h>=f/2, ||h-f||_infinity<=epsilon. It charges U: its distinguished positive marginal is supported on U and has positive total integral, while the baseline and all negative marginals vanish there a.e. This proves arbitrary-patch augmentation, with no division by small patch mass.

To obtain one g, consider the convex family of feasible h>=f/2 with ||h-f||_infinity<=epsilon. Let M be the supremum of product measures of their positive sets inside D_f. Choose a sequence approaching M and take a strictly positive convex mixture. The bounded differences from f converge in L-infinity and the mixture is in the family. Its positive set contains all constituent positive sets a.e., and hence attains M. If the missing part of D_f had positive area, the patch augmentation just proved supplies another family member charging it; averaging the two strictly increases the positivity measure, a contradiction. This gives g positive a.e. on D_f. Adding a bounded perturbation preserves every baseline Lp class, including infinity. Finally all AC measures vanish off D_f a.e. and g is equivalent to product measure restricted to D_f, giving exactly the topological support assertion.

### 2.5 Consequence and scope

Once an L2 baseline exists, the analytic closure question for AC support reduces to a finite balanced-component quotient, even for merely measurable relations; the baseline itself can be arbitrarily unbounded in L2. This does not claim that the partitions or positivity of their product-area intersections are computable from a Hausdorff name. The uniform bound on the number of irreducible alternating components explains why a disjoint countable-block reduction cannot provide a finite-L2 feasibility promise. The shared-reservoir hardness construction avoids that obstruction: its two half-squares already provide a fixed two-block baseline, and the obstruction is null-area gates, not infinitely many saturated positive-mass blocks.

## 3. Evidence and next gates

The proof is analytic; [PermutonL2_69.lean](../sims/PermutonL2_69.lean) checks six scalar and cut-balance declarations in Lean 4.36.0-rc2 (standard propext, Classical.choice, Quot.sound only; no sorry). No claim that the measure-theoretic argument is formalized. The finite circulation and Hilbert-Schmidt spectral facts are classical; the exact scope and external priority of the two companions require independent review. The higher-p **regular-closed** hardness and the L1-only strong selection problem remain open here. Credit A109's Cantor gate and effective compactness arguments; the new construction shares bounded reservoirs and the new structural result uses a finite paired-component quotient and bounded alternating perturbations.

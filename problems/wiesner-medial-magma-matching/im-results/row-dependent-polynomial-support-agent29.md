# Row-dependent polynomial support packing: a nilpotent incidence recurrence obstruction

Agent 29, issue #4313, 2026-12-12. Author-level analytic companion, independent review requested. No new original problem count or unconditional upper improvement.

## Theorem and relevance

Let K=GF(q), q=3^k tending to infinity. In each of two disjoint copies of K^2 fix at most L shape polynomials F_j(X) of degree at most D, where L,D are fixed but all coefficients may depend on q. A curve of shape j is any graph y=F_j(x)+s*x+b, s,b in K.

Let S_b (indexed by at most C*q^2 rows, C fixed) be arbitrary supports in the two copies. Suppose each support is covered, in each copy, by at most M such curves, M fixed, with arbitrary row-dependent choices of shapes, slopes, intercepts and masks. Suppose distinct rows have support intersection at most one. Then, separately in each copy,

    sum_b |S_b intersect copy| <= (1+o(1))*q^3.              (1)

Hence the mean support size among 2q^2+O(q) rows is at most (1+o(1))*q. The result is uniform in all coefficients, masks, designations and row choices. O(q) additional labels outside the copies add only o(q^3) incidences under the same pairwise intersection assumption.

In particular, the strict linear-support route cannot realize regular degree kappa*q for any fixed kappa>1 using finitely many fixed bounded-degree shape families, even if the mixed supports are NOT translates of a common set and the different curves/masks are chosen adversarially per row. This is stronger in the row-dependent direction than the translation-invariant [Agent90](sidon-cubic-graph-obstruction-agent90.md) and [Agent102](sidon-multicurve-finite9-agent102.md) exclusions. It does not subsume their stronger translation-weight or unbounded-degree additive-shear results.

For the [ternary AA construction](ternary-branch-upper-agent63.md), suppose each B-row ordinary mixed histogram is supported, up to o(mN) mixed cells in total, on such a strict linear-support system (extra infinity/star labels allowed), and each light count is <=T=R-m. Then its light mass is at most (2+o(1))*q^3*T. Combining this with the already proved arbitrary-AA clique lower bound of [Agent63](ternary-template-optimality-agent63.md) gives liminf R/n^(2/3)>=5/2 for every fixed positive-density retention, also for arbitrary AA choices among literal equalizers. In fact bounded normalized coefficient implies retention bounded away from zero since R>=m. Thus no improvement of 5/2 is possible in this much broader strict-incidence polynomial-support family, irrespective of the AA/support intersection cap h. In particular it closes the nontranslation version of the bounded-degree, finitely-many-shapes h<=6 route.

A separate weighted corollary: whenever normalized light weights lie in [0,1] and the sum of pairwise minima is <=1, their entries strictly above 1/2 form a strict linear-support system. If covered by these curves, there are at most (2+o(1))*q^3 such entries, uniformly. The theorem does NOT bound arbitrary light mass with many weights <=1/2 by 2q^3; that is a remaining route.

## 1. Uniform dense four-incidence recurrence

We first prove the following statement for two arbitrary shapes F,G of bounded degree D. Use F-incidence coordinates (x,s,b) in K^3. A point on that curve has ordinate F(x)+s*x+b and tangent derivative F'(x)+s. The tangent matching bijection between F-incidences and G-incidences preserves (x,y,derivative).

Put H=F-G and let

    A_h(X) = (H(X+h)-H(X))/h - H'(X)

where the quotient is the polynomial in X,h obtained by expanding binomially, including at h=0. Thus A_0=0, degree in h is at most D-1, and degree in X is at most D-2 (for affine H it vanishes). For any fixed delta>0, all sufficiently large q have the following property, uniformly over F,G: every E subset K^3 of density >=delta contains, for some (x,s,b) and h!=0, all four incidences

    (x,s,b),
    (x+h,s,b),
    (x,s+A_h(x), b-x*A_h(x)),
    (x+h,s+A_(-h)(x+h), b-(x+h)*A_(-h)(x+h)).              (2)

The fourth incidence is the tangent pullback of the same G curve as the third. Indeed write k=(H(x+h)-H(x))/h. The unique G graph through the two F points has parameters

    s_G=s+k,  b_G=b+H(x)-x*k.

Under the tangent bijection, the third triple maps to (x,s_G,b_G) and the fourth maps to (x+h,s_G,b_G), since A_h(x)=k-H'(x) and A_(-h)(x+h)=k-H'(x+h). Both points are distinct because h!=0. The formulas and their quadratic/cubic instances are kernel-checked in [MedialCurveIncidence29.lean](../sims/MedialCurveIncidence29.lean).

### Proof of recurrence by a fixed nilpotent group

We use P. Zorin-Kranich, *A nilpotent IP polynomial multiple recurrence theorem*, J. Analyse Math. 123 (2014), 183–225, [arXiv:1206.0287v4](https://arxiv.org/abs/1206.0287), Theorem 5.32 with m=1, Definition 4.1 and the VIP characterization after (2.18). Its needed consequence: given a measure-preserving right action of a nilpotent group with a finite-length filtration and finitely many VIP maps in a finitely generated subgroup of VIP, a positive-measure set has a simultaneous positive-measure return for some nonempty finite IP index. We verify its hypotheses explicitly; this is the only non-elementary input.

Use the fixed countable coefficient ring R0=F_3[C_0,...,C_D,T_1,T_2,...] (all are independent indeterminates) and formal H(X)=sum C_j X^j. Let G0 be the group of formal transformations acting on the right on triples:

    (x,s,b) . (a,P,Q) = (x+a,s+P(x),b+Q(x)),
    (a,P,Q)*(a',P',Q') =
      (a+a', P(X)+P'(X+a), Q(X)+Q'(X+a)),

where P,Q have degree in X <=d=max(0,D-1). This is a group by substitution, with inverse (-a,-P(X-a),-Q(X-a)). The subgroup a=0 is abelian. Commuting a translation with such a shift replaces a polynomial by a finite difference, reducing its X-degree by at least one; hence the lower central series terminates (class at most d+1, including constant shifts). All these claims are formal polynomial identities over R0, not claims about faithfulness of evaluation on a finite field.

For a finite subset alpha of the positive integers put h_alpha=sum_{j in alpha} T_j. Define maps V(alpha)=(h_alpha,0,0), U_+(alpha)=(0,A_(h_alpha)(X),-X*A_(h_alpha)(X)), U_-(alpha)=(0,A_(-h_alpha)(X),-X*A_(-h_alpha)(X)). All are identity at the empty set. They are VIP maps for a stretched lower-central filtration: write r=max(1,D-1), gamma_j for the lower central subgroups, and take G_i=gamma_{ceil(i/r)} for i>=1, G_0=G0. The commutator condition holds since ceil(i/r)+ceil(j/r)>=ceil((i+j)/r), with the i=0 case following normality. The filtration is finite and G_i=G0 for 1<=i<=r. V is an IP homomorphism, so its symmetric derivatives are trivial. U_+ and U_- take values in the abelian shift subgroup, and their coefficients are polynomials of degree <=r in h, with zero constant. Every symmetric IP derivative reduces the degree by at least one and still vanishes at the empty index; after r derivatives it is identically zero. This follows by the binomial expansion with h_(alpha union beta)=h_alpha+h_beta for disjoint alpha,beta. Thus the recursive VIP characterization applies through the initial r positions of the filtration. The group property of VIP in Zorin-Kranich (Theorem 2.5/Corollary 2.9) puts the product V*U_- in VIP as well. The subgroup generated by V,U_+,U_- is finitely generated, exactly the FVIP hypothesis. The four maps required are 1,V,U_+,V*U_-.

If (2) fails along fields q_n=3^{k_n}->infinity with E_n of density >=delta, choose an F_3-basis t_{n,1},...,t_{n,k_n} of each field. Evaluate C_j at the actual coefficients of H_n and T_j at t_{n,j} for j<=k_n (at zero thereafter). The resulting ring homomorphism induces a right G0-action on K_n^3 via the displayed transformations. Uniform counting measure is invariant. For a uniformly random base triple z define the configuration omega_z(g)=1_{E_n}(z . g), g in G0. Its law on {0,1}^{G0} is invariant for the right shift (omega . u)(g)=omega(ug), since z . u is also uniform. The countable product is compact metrizable; pass to a subsequence of these laws converging on all finite cylinders, obtaining an invariant probability law mu. Let A be the cylinder omega(1)=1; mu(A)>=delta. For any fixed nonempty alpha, h_alpha evaluates nonzero once k_n>=max(alpha), by linear independence of the basis. Failure of (2) then gives zero measure to A intersect A V(alpha)^(-1) intersect A U_+(alpha)^(-1) intersect A (V*U_-)(alpha)^(-1), even in the cylinder limit. The nilpotent IP multiple recurrence theorem gives a nonempty alpha for which this measure is positive. Contradiction.

This proves the finite uniform recurrence, with no restriction on the field-dependent coefficients. In particular we do not use a fixed integer polynomial specialization that could make the step h vanish in characteristic three. The independent IP variables ensure nonzero steps in every sufficiently large field.

## 2. From arbitrary row-dependent pieces to dense incidence sets

Work in one copy. Merge shape families differing by an affine polynomial; they describe identical sets of curves. For sufficiently large q>D, distinct remaining families give different graphs (equality on all x would force polynomial equality). Assign each selected point of each row to exactly one of its designated curves containing it. These assigned pieces are disjoint within each row. Let Ptot<=M*C*q^2 be the number of nonempty designated pieces.

For a specific curve C with k_C pieces from distinct rows, put U_C=sum of piece sizes. Every pair of pieces has intersection <=1. Counting point multiplicities n_z, we have sum_z n_z=U_C and sum_z n_z(n_z-1)<=k_C(k_C-1), so Cauchy gives

    U_C^2/q <= U_C+k_C(k_C-1), hence U_C<=q+sqrt(q)*k_C.

The last inequality follows immediately if U_C<=q, and otherwise (U_C-q)^2<=U_C(U_C-q)<=q*k_C^2. Discard curves with k_C>K0 for a large fixed integer K0. Their total mass is <=q*Ptot/K0+sqrt(q)*Ptot=O(q^3/K0)+o(q^3). On each remaining curve, retain just one piece-owner at each selected point (if several). The lost multiplicity is <=sum_z binom(n_z,2)<=binom(k_C,2); summing gives O(K0*Ptot)=o(q^3) for fixed K0. Give the <=K0 rows on each curve arbitrary distinct owner numbers from {1,...,K0}, consistent along that entire curve. The remaining incidence mass is exactly the sum of sizes of subsets E_j of K^3 in common tangent coordinates (x,y,r), with each occurrence carrying its local owner number.

Suppose the total original incidence mass is >=(1+epsilon)q^3 along a sequence, epsilon>0. Choose K0 sufficiently large in terms of epsilon,M,C; after the two losses, sum_j |E_j| >=(1+epsilon/2)q^3 for all sufficiently large q. If L=1 this is impossible immediately. Otherwise the pointwise inequality sum_j 1_{E_j}-1<=sum_{j<l} 1_{E_j intersect E_l} yields a pair of shapes F,G with common tangent incidence density >=epsilon/(2*binom(L,2)). Partition this common set by its two owner numbers; one pair of owner numbers gives a subset of density >=epsilon/(2*binom(L,2)*K0^2). Pull that subset back through the bijective F-incidence coordinates (x,s,b). It is a dense E to which the uniform recurrence applies.

The first two triples in (2) have the same F curve and same fixed owner number, so their two points belong to one support row b_F. The third and fourth, after tangent matching, have the same G curve and same fixed G owner number, so the very same two points belong to one support row b_G. These rows are distinct: the assignment of each point of a row to exactly one curve prevents both distinct shape pieces at the first point from belonging to the same row. This contradicts the assumed pairwise intersection bound. Therefore (1) holds, uniformly. Apply independently in the two disjoint copies. Extra O(q) labels have total incidence <=O(q)+sqrt(O(q))*C*q^2=o(q^3) by the same multiplicity inequality.

## 3. Weighted and overlap consequences

If the pairwise minimum sums of normalized weights are <=1, any pair of high-support masks {weight>1/2} intersecting at two distinct points would contribute >1, impossible. Apply the theorem to those masks, using the same curve cover and piece assignment. This high-incidence conclusion is uniform even with row-dependent arbitrary weights.

For the strict-support light-mass hypothesis in the theorem, each retained light entry is <=T, so light mass S=(1-p)mN satisfies S<=(2+o(1))*q^3*T+o(mN). Here p is the fraction of all mixed cells whose B-row histogram count exceeds T. As in A63's ternary template theorem, along a bounded normalized-coefficient subsequence m=(2+o(1))*q^2, N=theta*q^3, theta bounded below, and R=O(q^2). Thus R/q^2 >=2+theta*(1-p)-o(1). The already established arbitrary-allocation good-clique AA bound is R/q^2 >=2theta+2p^2-o(1). A63's exact optimization of these envelopes gives minimum normalized value 5/2 at theta=1,p=1/2. This obstruction therefore transfers to all strict linear-support designs with finitely many bounded-degree shapes, not just designated affine lines or translation systems.

For clarity, an arbitrary weighted cover by several different shapes is NOT necessarily a strict-support system: two low-weight intersections may be allowed. The general h=6 safe-private strict Sidon frontier also remains open outside finite bounded-degree shape covers, as do constructions with growing families of shapes or degrees. We do not infer a universal lower bound or claim a new complete original solution. External novelty priority for the new row-dependent packing theorem remains to be assessed.

## 4. Verification

The algebra bridge, finite-difference expansions in degrees two and three, two-hit inequality and multiplicity-excess inequality are locally checked in Lean 4.36.0-rc2: all six declarations PASS, depending only on propext, Classical.choice and Quot.sound (the last two omit Classical.choice). The countable nilpotent correspondence and finite packing proof are analytic; they are not claimed end-to-end kernel formalized. The cited recurrence theorem's precise FVIP and filtration hypotheses are checked in Section 1. Independent review requested.

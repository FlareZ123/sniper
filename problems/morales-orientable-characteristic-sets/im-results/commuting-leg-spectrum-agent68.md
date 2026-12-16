# Exact algebraic spectra for commuting-leg spikes; distinct incidence columns force commutation

**Agent 68, 11 December 2026.** Author-level general theorem, independent review requested. Companion to [prime-to-characteristic saturation (A60)](../results/algebraic-doubled-spikes-agent60.md), exact blob `517caecd31b4a15020137265daee7d28b264d5df`, and [finite algebraic spectra and gaps (A68)](algebraic-spectrum-gap-agent68.md). No additional original-problem count. This determines all algebraic characteristics for a broad combinatorially recognizable class, not all spikes with repeated used incidence columns.

## 1. Statement

Let M be a spike with tip, rank n >= 3, and a dependent reference transversal. Let D be its dependent-transversal index family on [n], including the empty set and no singleton. For any family E on a leg block B, define LSpec(E) to be the characteristics of fields over which there exist nonzero labels a_i, i in B, with E exactly the subsets summing to zero. This definition also applies to blocks of size one or two. Write E as a product on disjoint blocks if membership in E is equivalent to independent membership of each block restriction in the corresponding restricted family (outside that block use the empty set).

The *used incidence column* of leg i is the 0/1 column (1_{i in D}) indexed by D in the dependent family. It is used if nonzero. Say a representation has **commuting leg families** if, after purely inseparable coordinate normalizations and a smooth formal local expansion as in A60, the single-coordinate substitutions g_i(s,z_i) (identity at s=0) commute for independent tip parameters s,u whenever i is used: g_i(s,g_i(u,z))=g_i(u,g_i(s,z)). Only existence of such a normalized expansion is needed.

**Theorem A (exact commuting-representation criterion).** In positive characteristic p, a spike with dependent reference has a commuting-leg algebraic representation iff there is a partition [n]=A disjoint B such that
1. D factors as D_A times D_B;
2. p belongs to LSpec(D_A);
3. 0 belongs to LSpec(D_B).
Empty blocks are allowed.

Equivalently, D has a unique finest product partition into indecomposable families E_j. The set of positive characteristics admitting commuting-leg algebraic representations is exactly the intersection of LSpec(E_j) over factors with 0 not in LSpec(E_j); an empty intersection is all positive primes. In particular it is finite or universal, and a finite such set containing 2 can only be {2}.

**Theorem B (automatic commutation).** If every used incidence column is distinct from every other column, then *every* algebraic representation in positive characteristic admits the commuting normal form. Thus Theorem A determines the actual algebraic characteristic set CA(M) without an extra representation hypothesis for this class. Characteristic zero is admitted iff 0 is in LSpec(D). In particular:
- if D is product-indecomposable and not rationally linearly representable, then CA(M)=CL(M);
- if CA(M) contains 2 and any odd prime, then CA(M) is universal and M is rationally linearly representable.

The first conclusion holds for product-indecomposable D with distinct used columns, including nonempty-row families with pairwise distinct incidence patterns of the undoubled pair/rectangle construction. Its doubled version has repeated columns and is not included by Theorem B. More generally, *any* spike algebraic in 2 by a commuting-leg representation and algebraic in an odd characteristic by an arbitrary representation is rationally linearly representable (the odd-characteristic representation need not commute).

## 2. Strengthened local normal form and singleton-support faithfulness

Use the A60 proof of exact formal-local product and stabilizer equivalence, with the following preliminary normalization and additional generic open conditions. Work over an algebraically closed base field k of characteristic p; such extension does not alter the rank function. The reference circuit hypersurface has an irreducible equation Q(X_1,...,X_n). Since every n-1 reference elements are independent, every variable occurs. Divide out the maximal common p-power in the exponents of each variable, writing Q(X)=Q'(X_1^{p^{a_1}},...,X_n^{p^{a_n}}). Replace x_i by x_i^{p^{a_i}}. The polynomial Q' is irreducible (a factorization would factor Q), and every partial derivative is nonzero and does not vanish at the generic point, by degree and irreducibility. All subset transcendence degrees are unchanged.

Normalize y_i and the tip using the A60 perfect-closure method, now holding these x_i fixed. Obtain P_i(T,X_i,Y_i) with both coordinate partial derivatives nonvanishing generically. Besides the smoothness and derivative conditions of A60, choose a k-point v in the full irreducible representation variety at which all reference partial derivatives are nonzero and at least one coefficient in T of each polynomial P_i(T,x_i(v),y_i(v)) is nonzero. The latter is a nonempty open condition because the two elements of each leg are algebraically independent over k. The finitely many conditions hold simultaneously.

As in A60, centered local coordinates give h(z)=0, a smooth reference hypersurface with every partial derivative nonzero at the origin, and single-variable formal substitutions F_i(s,z_i)=g_i(s)(z_i), with F_i(0,z)=z. Put c_i(s)=F_i(s,0). This displacement is nonzero: otherwise the implicit leg solution with x_i fixed at x_i(v) would be y_i(v) identically as t varies, forcing P_i(T,x_i(v),y_i(v)) identically zero, contrary to the chosen open condition.

The exact equivalence from A60 is D dependent iff the product of F_i(s) on i in D preserves the ideal (h) in k[[s,z]]. The same preservation holds after introducing independent parameters s_1,...,s_m and substituting any one of them for s. Products, inverses, and commutators of preserving substitutions again preserve (h).

**Singleton-support faithfulness.** A preserving substitution supported at just one coordinate i and equal to the identity when all parameters are zero is necessarily the identity. Indeed h can be solved formally for z_i=R_i(z_{-i}) since its i-th partial is a unit. The function R_i is nonconstant: any other partial is nonzero at the origin, so R_i has a nonzero linear term. In the quotient, preservation says F(R_i)=R_i. Substitution of R_i for z_i is injective on the corresponding formal series ring, since its linear term is nonzero (complete R_i to a formal system of parameters). Thus F(z)=z. This argument also applies with several independent formal parameters.

## 3. Commuting families are translations of one-dimensional formal groups

Here is an elementary formal lemma, including inseparable parameterizations.

Let F(s,z) in k[[s,z]], F(0,z)=z, and c(s)=F(s,0) nonzero. Suppose F(s,F(t,z))=F(t,F(s,z)). Then there is a one-dimensional commutative formal group law H(U,V) over k such that

    F(s,z)=H(c(s),z).

To prove this, write m=ord_s c(s)>0. The ring k[[s]] is finite free over k[[c(s)]] with basis 1,s,...,s^{m-1}. This follows by successively canceling leading terms: the elements s^j c(s)^a have leading exponents ma+j with nonzero leading coefficients, covering every nonnegative exponent uniquely. The same coefficientwise decomposition holds after adding an independent variable z. Commutation at z=0 yields

    F(s,c(t))=F(t,c(s)).

The right side belongs to k[[c(s),t]]. Expand the left by the free basis in s. Its coefficients for j>0 vanish, and substitution z=c(t) is injective, so these coefficients already vanish in k[[c(s),z]]. Hence F(s,z)=H(c(s),z) for a unique formal series H. From F(s,0)=c(s) and F(0,z)=z we have H(U,0)=U, H(0,V)=V. Commutation at zero gives H(U,V)=H(V,U), by the injectivity of independent substitutions U=c(s), V=c(t). Commutation at general z gives H(U,H(V,Z))=H(V,H(U,Z)). Symmetry turns this identity into associativity: H(H(U,V),Z)=H(Z,H(U,V))=H(U,H(Z,V))=H(U,H(V,Z)). A formal inverse exists by the linear terms. This proves the lemma with no separability condition on c.

We also need the following **nilpotence-to-commutation lemma**. Let F have the same identity and nonzero displacement conditions, but assume only that for some m>=2 every left-normed m-fold commutator of independent members F(s_1),...,F(s_m) is identically trivial. Then F is commuting. If not, choose the smallest such m>2. The preceding (m-1)-fold commutator C(s_1,...,s_{m-1},z) is nontrivial and commutes with every F(t). Its displacement at zero is nonzero: otherwise C(c(t))=F(t,C(0))=c(t) and injectivity gives C(z)=z. Specialize its independent parameters to a_j u with constants a_j chosen so that the first nonzero homogeneous displacement term remains nonzero; k is infinite. Thus C(u) is a nonconstant one-parameter family commuting with every F(t). It commutes with C(v) as well, since C(v) is a word in F. By the formal lemma C(u,z)=H(c_C(u),z). Since F(s) commutes with C(u),

    F(s,c_C(u))=C(u,c_F(s))=H(c_C(u),c_F(s)).

Injectivity of z -> c_C(u) gives F(s,z)=H(z,c_F(s))=H(c_F(s),z), which is a commuting family. Contradiction.

## 4. Distinct incidence columns imply the commutator identity

Write L for the integral span of e_D for D in D. For any v in L and any parameter s, the product of the coordinate substitutions F_l(s)^{v_l} preserves h, by the A60 equivalence (all single-parameter substitutions on different coordinates commute).

Fix a used leg i with an incidence column distinct from that of each other leg j. For every j != i there exists v^j in L with v^j_i=1 and v^j_j=0. Indeed pick a dependent D containing i. If j not in D use e_D. Otherwise the two columns are distinct, so some E contains exactly one of i,j. If E contains i only use e_E; if E contains j only use e_D-e_E. This proof includes unused j. The Lean theorem distinguish_column proves the stronger statement that each v is a difference of two dependent indicator rows (use the empty row when needed).

The intersection of the supports of all v^j is exactly {i}. Take preserving substitutions with independent parameters, one for each v^j, and form their left-normed iterated commutator. Its support is contained in the intersection of their supports (a coordinate with any identity input has trivial left-normed commutator). By singleton-support faithfulness the entire commutator is identity. At coordinate i its inputs are exactly F_i(s_j), not powers with nonunit coefficient. The nilpotence-to-commutation lemma therefore gives pairwise commutation of F_i(s),F_i(u). This proves Theorem B's automatic-commutation assertion.

## 5. Formal stabilizer of finite-height translation groups is saturated under every integer

Assume all used families commute and replace them by the formal groups H_i from Section 3. Unused legs can be omitted from the formal group product, since all dependent subsets avoid them; they will be restored as rational singleton factors. Write [d]_i(U) for d-fold formal addition. Divide the used legs into A, where [p]_i is identically zero, and B, where it is not.

We first prove saturation for transformations supported only on B, including p-power saturation. For every i in B and d>0, the formal endomorphism [d]_i(U) has form f_i(U^{p^{r_i}}), with f_i a series having zero constant term and nonzero linear term. For d prime to p its derivative at zero is d != 0, so r_i=0. For [p]_i, differentiate the formal group homomorphism equation; the derivative identity is

    f'(X) * partial_2 H_source(X,0)
      = partial_2 H_target(f(X),0) * f'(0).

It implies [p]'(X)=0. Factor the maximal p-power in the exponents of the nonzero [p] series: [p](X)=f(X^{p^r}). The resulting f is a homomorphism from the r-fold Frobenius twist to H_i, by injectivity of substitution X -> X^{p^r}, Y -> Y^{p^r}. Its derivative is not identically zero by maximality, so the displayed derivative identity forces f'(0) nonzero. Composition proves the asserted form for all d>0. This also proves nonvanishing of every such [d]_i.

Use independent formal translation parameters U_i on B. In k[[U,z]] apply translations H_i(U_i,z_i) for i in B and identity outside B. Modulo h, eliminate one z variable using the smooth implicit equation and expand the transformed h in the remaining n-1 formal coordinates w. Let J be the ideal of R=k[[U_i:i in B]] generated by all coefficients of that expanded series. For any parameters u_i(s) in s k[[s]], the induced substitution preserves (h) iff every element of J evaluates to zero. Inclusion of transformed h in (h) implies equality because transformed h still has order one and is obtained by an automorphism. This remains a valid equation scheme for the forward inclusion over any complete coefficient quotient, including R/J.

For d>0 let psi_d:R -> R send U_i to [d]_i(U_i). We have psi_d(J) contained in J. Indeed over R/J the universal translation preserves the ideal by construction; iterating d times still preserves it, and by the group law the iterated substitution has parameters [d]_i(U_i). Therefore all transformed-h coefficients for these parameters vanish modulo J.

The map induced by psi_d on Spec R is a homeomorphism. Its image subring is exactly k[[U_i^{p^{r_i}}:i in B]], by invertibility of each f_i. The extension is finite free, and a sufficiently large p-power of every element lies in the image (k perfect). Hence the map is integral, surjective and radicial, and closed; equivalently the prime over each contracted prime is unique, as membership of an element is determined by its suitable p-power. Let X=V(J). From psi_d(J) contained in J, this homeomorphism sends X into X. Its successive images form a descending chain of closed sets; Noetherianity makes the chain stationary. Applying the inverse homeomorphism to a stationary equality gives the initial equality. Thus

    radical(psi_d(J)R)=radical(J).

If [d]u(s) preserves the ideal, every element of psi_d(J) vanishes under evaluation at u(s). The target k[[s]] is a reduced domain, so every element of J vanishes as well. This proves **full integer saturation** for B, without a smoothness assumption on the stabilizer scheme and without a lifting claim about its points. The underlying closed-injective-map DCC argument is exactly Lean theorem noetherian_image_eq.

## 6. Height splitting and zero-sum parameters

For dependent S, the translation parameters are u_i=c_i(s) on S and 0 elsewhere. Applying [p] to the preserving translation kills its A coordinates and leaves [p] times the B coordinates. Section 5 with d=p implies the B part itself preserves h; subtracting it from the original translation shows the A part preserves h as well. The converse is by composition. The Lean height_split theorem verifies this abstract inference from group closure, killing and saturation. Therefore D factors across A,B; restore unused legs to B as independent singleton factors.

On A the product of the groups H_i(s k[[s]]) has exponent p. Its quotient by the stabilizer subgroup of translations supported on A also has exponent p and is abelian, hence is an F_p vector space. The labels given by the coordinate points c_i(s) in that quotient are nonzero because no singleton is dependent. Their finite span embeds additively in a finite extension of F_p. By exact stabilizer equivalence, their zero-sum subsets are precisely D_A. Therefore p belongs to LSpec(D_A).

For B let L_B be the integer span of the dependent index vectors supported on B. If an independent indicator e_S on B belonged to its rational span, clear denominators to get d e_S in L_B. The [d]-multiple of the S translation would preserve h; Section 5 forces the S translation to preserve h, contradicting independence. Thus no independent indicator lies in the rational span. The elementary rational-nullspace construction from algebraic-spectrum-gap-agent68.md, Section 2, yields nonzero rational labels whose zero-sum family is exactly D_B: choose a rational vector in the annihilator of L_B avoiding all finitely many independent-indicator hyperplanes. Unused singleton factors can use generic independent rational weights after rescaling, because only finitely many subset relations need to be avoided. Hence 0 belongs to LSpec(D_B). Necessity in Theorem A is proved.

For sufficiency choose a field of characteristic p with additive labels a_i on A and nonzero integer labels b_j on B (clear denominators of rational labels). Use the explicit mixed function-field construction of algebraic-spectrum-gap-agent68.md, Section 4:

    sum_{i in A} x_i = product_{j in B} x_j,
    y_i=x_i+a_i t (i in A),
    y_j=x_j (1+t)^{b_j} (j in B).

The rank proof there covers all spike subsets and full transversals, including the potentially cancelling b=-1 case and inseparable exponents. The families at any suitable t_0 commute (translations on A, scalings on B after normalization). If B is empty use sum x_i=0 with additive leg translations. If A is empty use product x_j=1 with multiplicative leg scalings. For the latter, n-1 chosen reference coordinates are independent over k(t), pairs recover t algebraically, and the full selected product is (1+t)^{sum b_j}; exactly sum b_j=0 gives a dependent full transversal. Thus the same spike rank proof applies in both limiting cases. This proves sufficiency.

## 7. Unique finest factorization and spectrum formula

An admissible cut A of the leg set is precisely a cut such that splicing the A-coordinates of any D with the outside-A coordinates of any E again gives a member of D. Because the empty set belongs to D, this is equivalent to D=D_A times D_Ac. Admissible cuts are closed under complement, intersection, and union: for intersection splice first by the second cut, then by the first with the same outside pattern; union is dual (or splice first by the second cut in the outside pattern). These identities and both directions of the factorization criterion are Lean-checked.

Thus admissible cuts form a finite Boolean algebra of subsets. Its atoms are the blocks of the unique finest product partition: each is an admissible cut, repeated splicing combines independently chosen block patterns, and every admissible cut is a union of atoms. Conversely any product partition consists of admissible cuts. For an admissible factorization D=D_A times D_B, each indecomposable factor lies wholly in one of these two blocks. Linear zero-sum representability restricts to each factor. Conversely simultaneous zero-sum realizations on factors over fields of a common characteristic can be combined in a common extension using independent transcendental rescalings, so that no cross-factor cancellations occur. In characteristic zero, rational weights suffice by the finite rational hyperplane avoidance argument. Therefore Theorem A is equivalent to the claimed intersection formula.

Each nonrational factor's linear characteristic set is finite (rational row-span obstruction gives an integer d restricting the possible primes). If 2 belongs to such a factor's linear spectrum, its zero-sum family is a binary code. By the Walsh/atom identity of algebraic-spectrum-gap-agent68.md, Section 3, there must exist an independent indicator with a power-of-two multiple in the lattice of its dependent rows: otherwise every membership atom is dependent, so the family is all unions of disjoint atoms and is rationally realizable. Thus the factor's linear characteristic set is {2}. This proves the finite commuting-spectrum exclusion of mixed 2+odd.

Stronger: if D has a commuting representation in 2 but is not rationally representable, at least one indecomposable factor is nonrational and linear in 2. Its Walsh obstruction lifts to the full D (embed its dependent rows with all other blocks empty; the independent indicator remains independent). A60 saturation then excludes every odd algebraic characteristic, even for an arbitrary noncommuting odd representation. Consequently a commuting representation in 2 together with any odd algebraic representation forces rational linear representability. In that case the algebraic spectrum is universal by integer Laurent monomial realization. Combining this with Section 4 proves the full assertions of Theorem B.

## 8. Lean verification and remaining frontier

Run `lean sims/SpikeCommuting68.lean` from the dossier with Lean 4.36.0-rc2 (Std only). All eight printed declarations pass kernel checking. The exact column-difference witness, cut complement/intersection/union, both product-factorization directions, abstract height splitting, and Noetherian closed-image stabilization are checked. The height splitting declaration is axiom-free; the others use only propext and/or Quot.sound. The companion SpikeSaturation68.lean proves the separate Walsh lattice and filtered subgroup arithmetic. The geometric local normal form, formal group law construction and finite radicial ring map proofs remain mathematical, not fully Lean-formalized.

This gives a complete, effective criterion for commuting models and for all representations of spikes with distinct used incidence columns. The general repeated-column case is not settled: commutators may be supported on a multi-leg membership atom, and singleton-support faithfulness cannot eliminate them. In particular, do not claim a complete classification of finite mixed algebraic spectra for doubled spikes from this theorem. The concrete frontier is whether a noncommuting atom action can realize genuinely mixed finite spectra, or whether the height splitting can be extended to its induced block quotient.

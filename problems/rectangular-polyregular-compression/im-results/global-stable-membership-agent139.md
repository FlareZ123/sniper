# Global decision and finite-obstruction completeness for stable moment polynomials

Agent 139 — 2026-12-13. Author-level theorem and effective compiler; independent review requested.

**This closes the uniform-threshold/rare-background gap left explicitly open in Agent 31's uniform-stratification-agent31.md (blob 525c884b136fb2a6817dc13e8c9c87db1258c8eb, Section 5).** It establishes the unrestricted stable moment-polynomial subclass of ICALP 2026 Q2, for arbitrary color dimension, moment degree, and lower-degree signed interactions. It does not settle general polyregular rectangular membership.

The key is an algebraic induction on **moment degree** (not ordinary total degree or number of exceptional blocks), together with a well-founded multiset of block dimensions. Treating a common local/population shift as an additional eventually large scalar variable makes the existence of a uniform shift a smaller-degree problem. This yields both a terminating recursive decision algorithm and completeness of the unbounded mixed-face negative-witness search.

## 1. Extended algebraic setting

There are finitely many sorts s of blocks. A sort has dimension h_s >= 0; a block of sort s is a vector t in N^{h_s}, and there are arbitrarily many such blocks. Zero-dimensional blocks are allowed. Its moments are

    p_{s,alpha} = sum_{i=1}^{m_s} t_{s,i}^alpha,    p_{s,0}=m_s.

Let F be any rational polynomial in finitely many of these moments and in independent scalar variables x_1,...,x_k in N. Some designated scalar variables form a set E of **eventual scalars**: the property under study need only hold when all these variables exceed a common fixed threshold. All other scalar variables range over the full N. Scalars may appear to any degree. The **moment degree** R is the maximum total degree in the p variables of a nonzero monomial, counting multiplicity; scalar factors have weight zero for this definition.

No positivity, integrality, polyregularity, or N-rationality promise is made in the algebraic theorem. For a unary output application, assume the target values are nonnegative integers on the stated domain. The ordinary stable-polynomial class is one sort, no scalars, including p_0 if present. The empty block list is allowed; if a concrete separator convention excludes it, the same assumption F(0)>=0 as in A31's theorem suffices for that application.

### Property P: a uniform positive certificate

Choose integers T,M >= 1. Partition ordinary scalar variables into exact values 0,...,T-1 and the high interval x=T+y, y>=0. Every eventual scalar has only the high interval. In each sort partition block coordinate vectors into the (T+1)^{h_s} cells, each coordinate either a fixed value 0,...,T-1 or free t_c=T+u_c.

In a cell its population is either a specified rare number b<M (distinguish its b blocks individually by independent free scalar coordinates), or frequent m>=M (use population increment z=m-M and nonzero power sums q_beta in the free shifted coordinates of its blocks). For a zero-dimensional cell only z is needed when frequent. Expand all original moments by summing contributions of the cells, using the binomial theorem in their shifted coordinates. For every scalar/cell-population case, substitute in F and collect exact rational coefficients in the indicated independent formal variables. Property P means that some pair T,M makes EVERY coefficient in EVERY such case nonnegative.

The certificate is purely algebraic. A finite given T,M is checkable. Larger T,M preserve it, by nonnegative binomial substitutions and population shifts. The positive compiler uses regular threshold tests on block types and scalar segments, regular shifted counts, separator-wise moment sums and fixed finite products; see A31 uniform-stratification Sections 1–2. Fixed rational denominators can be cleared and divided out at the end if the target is integer-valued.

### Property W: all finite mixed-face maximal signs are positive

For each sort select arbitrarily many (but finitely many) independently repeated populations. Each has arbitrary fixed values in some coordinates and independent free variables for the remaining coordinates of every block; its own population size varies. Also select arbitrarily many individually distinguished blocks, each with arbitrary fixed/free coordinates, the free coordinates represented by independent ordinary scalar variables. Original ordinary scalar variables may be independently fixed to natural numbers or left free. Original eventual scalar variables are always free (we do not test their bounded slices).

Expand F in independent population moments and scalar variables of this mixed family. A formal moment monomial is a multiset of multiindices for each population group, including zero-index factors; scalar exponents are ordinary vectors. Use the partial order of A31 multitail-dominance-agent31.md, exact blob 5ab96956d4ad70f51cdac73e55c422123e52397b: scalar exponents are componentwise ordered; in each group occurrences of moment factors on the smaller side must inject into occurrences on the larger side, each matched multiindex componentwise <= its partner. Property W means that in EVERY mixed family every maximal monomial of nonzero support has positive coefficient. The zero polynomial passes.

A negative maximal coefficient is a finite witness. There is NO bound on the number of individual background blocks in the definition. Populations and individuals may have arbitrary fixed coordinate values.

## 2. Main theorem

**Theorem.** For every rational polynomial F in the extended setting, P and W are equivalent and decidable. On YES, compute a uniform positive certificate. On NO, there exists a finite mixed family with a negative maximal coefficient, and such a family can be found effectively.

Consequently, for the nonnegative integer-valued stable moment-polynomial class (and the indicated finitely sorted/scalar variants), rectangularity is decidable, with actual unsigned synthesis on YES and a mixed-face obstruction on NO.

For the consequence, a rectangular realization restricts to every fixed mixed family by regular tagging/erasure and canonical grouping, so W is necessary by A31's exact mixed-domain theorem (multitail-dominance-agent31.md, Theorem A). Conversely P suffices by the threshold compiler. Thus the proof below does not depend on the stronger uniform-necessity argument in A31's subsequent certificate manuscript; it upgrades the earlier per-family necessity to uniformity by a separate algebraic induction.

## 3. Algebraic facts used in the induction

### 3.1 Shifting a finite mixed family

For a fixed mixed polynomial G, positive maximal-support signs are equivalent to having a coefficientwise nonnegative expansion after some sufficiently large common shift of all its free scalar variables, free local coordinates of every group, and population sizes.

Indeed a common integer shift L replaces a scalar x by L+y, and each p_alpha in a population by

    sum_{beta<=alpha} binom(alpha,beta) L^{|alpha-beta|} q_beta,
    q_0=L+z.

A source monomial V contributes to target U iff U<=V in the stated matching order; all multiplicities are positive. Each contribution has power L^{weight(V)-weight(U)}, where

    weight(V)=sum scalar exponents + sum_{moment occurrences alpha} (|alpha|+1).

Strict domination increases weight. If every maximal coefficient is positive, for each target U the highest power of L has positive coefficient, since its source(s) of maximal weight are maximal in the support. All target coefficients become nonnegative simultaneously for sufficiently large L. Conversely a negative maximal source coefficient survives every shift as the coefficient of its own formal monomial, up to positive scaling if progressions are used. This is the algebraic part of A31's mixed theorem, recalled here to make the induction self-contained. Different shifts of individual variables are harmless; an already positive expansion stays positive under any larger nonnegative shifts.

### 3.2 Refinement and restrictions of certificates

The following elementary closure properties of P will be used. They hold with eventual scalar variables, provided an eventual scalar is either retained as eventual or fixed at a value at least its certificate threshold.

* Finite nonnegative sums/products, adding dummy scalars, and enlarging thresholds preserve P.
* Fixing ordinary scalars, or translating a scalar by a nonnegative fixed constant, preserves P (retain eventual lower bounds where needed).
* Replace a sort by finitely many new sorts whose block coordinates are each either specified fixed natural numbers or a distinct free coordinate of that new sort plus a fixed nonnegative offset. Insert finitely many additional blocks whose coordinates are fixed values or distinct ordinary scalar variables plus fixed nonnegative offsets. Substituting these into the original moments preserves P. In particular adding a fixed finite block list, separating types into multiple sorts, restricting coordinate cells, and representing a fixed number of blocks as individuals preserve P.

Here is a direct proof of the last assertion. Given an original certificate T,M choose new thresholds sufficiently large that every new cell (and every scalar case for an inserted block) maps into one old cell. An old free shifted coordinate is then either a fixed nonnegative constant or a new free shifted variable plus a nonnegative constant. If any contributing new population is frequent, the old cell is frequent as well (choose new M' >= M); its old shifted size is the sum of new increments plus a nonnegative constant, since the base population size is >=M. If all contributors are rare, its total population is known from their fixed sizes and inserted blocks; choose the appropriate old case. In the old frequent case every old shifted moment is a sum of nonnegative binomial expressions in the new moments and individual coordinates. In the old rare case all constituent blocks are individuals, and substitute their coordinates. These are formal polynomial identities, not merely numerical identities on moment values. Thus every new case is a nonnegative substitution into an old case. All choices of old cell membership and old frequent/rare status are determined by the refined cases. This proves closure. The same argument proves monotonicity of the thresholds.

For W, the corresponding restriction property holds for the same sorts/individual transformations, keeping eventual scalars free. A fixed mixed family of the new problem maps into one mixed family of the old one, with free local/scalar coordinates possibly translated by fixed nonnegative offsets. If the old family has positive maximal signs, Section 3.1 gives a positive eventual expansion. Translating free coordinates by constants preserves eventual positivity (increase their thresholds if necessary), so the new mixed family has positive maximal signs as well. In applying this assertion below, every individually inserted variable is independent of every other inserted variable, except fixed constants; the original scalars are unchanged.

Finally, any finite partition described using fixed local-coordinate thresholds, fixed population thresholds, and finitely many distinguished individual blocks on bounded-population branches, on which a polynomial is formally expressed with nonnegative coefficients in the corresponding shifted features, can be refined to a single uniform certificate. Take T' beyond all coordinate thresholds/offsets and M' beyond all population thresholds. Old cells are unions of refined cells, and an old population test is either forced frequent by a refined frequent cell or decided by the known sum of refined rare counts. In particular if an old population is bounded, all constituent refined populations are rare. All old features substitute nonnegatively as above. For scalar variables introduced by individual blocks, use the actual refined rare-block variables, in any consistent order; the original polynomial is symmetric within its sort. If a feature threshold is relative to an earlier coordinate offset, include the sum of offset and threshold in T'. Eventual scalar constraints are combined by raising their common threshold. Thus all formal identities hold in the uniform expansion, which has nonnegative coefficients.

### 3.3 P implies W

Restrict a positive certificate to any fixed mixed family using Section 3.2. Take its cofinal branch, where every free local/scalar count and every population size is sufficiently large, and expand. The result is coefficientwise nonnegative after shifts, so maximal signs of the original mixed polynomial are positive by Section 3.1. Thus P => W.

## 4. The decisive degree-lowering shift lemma

Choose one sort s of dimension h. Temporarily introduce a new active population of the same sort, with unshifted moments r_alpha. Keep the entire old population of that sort as **unrestricted background** p_{s,alpha}; replace p_s in F by p_s+r. All other sorts and original scalars are retained. Write F^split for this polynomial.

For a common shift L>=1 on the active population and its local coordinates, make the formal substitution

    r_alpha = sum_{beta<=alpha} binom(alpha,beta) L^{|alpha-beta|} q_beta,
    q_0=L+z.

Expand uniquely as

    F^split(L) = sum_U C_U(L; background, x) U(z,q),       (1)

over monomials in the active variables z and q_beta (beta!=0). This is a finite calculation with L an indeterminate. Every C_U is a rational polynomial in L, the background moments (all original sorts), and original scalars. If U!=1, at least one original moment factor supplied an active variable. Since the substitution is affine-linear in the active moment variables, the **moment degree of C_U is <= R-deg(U) < R**. L is a scalar, not a moment.

There are two important facts.

**Shift equivalence.** The following are equivalent:

(A) There is an integer L_0>=1 such that every nonconstant-active coefficient C_U(L_0) has P on the unrestricted background, with the original eventual scalar set E.

(B) Every polynomial C_U(L) for U!=1 has P on the unrestricted background with the extra scalar L declared eventual.

Proof. B => A by taking L_0 beyond all the finitely many certificate thresholds and fixing L=L_0. For A => B, write L=L_0+t, t>=0. The active variables at shift L_0 are related to those at shift L by

    z_old=t+z_new,
    q_beta_old=sum_{gamma<=beta} binom(beta,gamma) t^{|beta-gamma|} q_gamma_new,
    q_0_new=L_0+t+z_new.

These are nonnegative polynomial substitutions in t and the new active variables. Substituting them into (1) at L_0 gives exactly (1) at L. Its nonconstant-active coefficients are therefore sums of C_V(L_0) times nonnegative polynomials in t; the old constant coefficient contributes to no nonconstant-active term. Use closure of P and take the eventual threshold of L at least L_0. QED.

**Mixed-family inheritance.** If F has W, then every polynomial C_U(L), U!=1, with L eventual has W.

Proof. Fix ANY mixed family of the unrestricted background and original scalars for C_U; its number of individual background blocks may be arbitrarily large. Include the active population as one additional unrestricted-free-coordinate group in a mixed family for F. By W and Section 3.1 there is a common shift L_0 (depending on this particular family) on all active/background population sizes and all their free coordinates and scalar counts, making the entire expansion coefficientwise nonnegative. Extracting nonconstant-active coefficients gives positive expansions of C_V(L_0) in that family's shifted background variables. Now increase only the active shift from L_0 to L=L_0+t by the displayed nonnegative substitution. This gives a coefficientwise nonnegative expansion of C_U(L) in the family's background variables and the new eventual scalar t. Thus this mixed face of C_U(L) has positive maximal signs by Section 3.1. The proof covers all families, since we used no bound on their background size. The eventual scalar L is never fixed to a small value in W, which is essential. QED.

We also record a direct necessity statement for a decision algorithm: if F has P with thresholds T,M, take L_0>=max(T,M). Every active block is in the old all-high cell of sort s, whose total population is frequent. In its old features,

    z_old = (L_0-M)+z_active+m_background_high,

and each old shifted moment is the sum of the background contribution and the binomial expansion of active counts shifted by L_0-T. These are nonnegative formal substitutions into the background certificate cases at T,M, including when the high background cell itself is rare. All other old cells and scalars follow the background cases. Extracting coefficients shows that every C_U(L_0) has P. Hence F having P implies (A) and (B), even though the background was not restricted to the complement of the active cell.

## 5. Proof of W implies P by well-founded induction

Use lexicographic induction on:

1. moment degree R;
2. at fixed R, the multiset of dimensions h_s of the finitely many population sorts, ordered by replacing one element by finitely many strictly smaller elements (or deleting it).

The latter order is well-founded; for instance at a fixed maximal dimension use the lexicographic vector of numbers of sorts in descending dimension. The number and degrees of scalar variables are not part of this measure.

### Base: no moment dependence

If R=0 (or no sorts), the polynomial depends only on finitely many independent scalars. W includes every face obtained by fixing ordinary scalars, leaving eventual scalars free. On the all-large face, Section 3.1 gives a common shift T with nonnegative coefficients. For the other faces fix an ordinary scalar below T (finitely many choices), recurse on the number of scalar variables, and refine the resulting finite positive partition. Eventual scalars require no low branches. This proves P and is also a terminating decision algorithm, checking maximal signs on each cofinal face. The zero polynomial is automatic.

### Step: choose one population sort

Assume F has W and R>0. Choose sort s, dimension h, and form (1). By mixed-family inheritance, all nonconstant C_U(L) have W with L eventual. By the strict moment-degree decrease, the induction hypothesis gives P for each one. The shift equivalence supplies a **single finite integer L_0>=1**, independent of every background population or scalar, such that all C_U(L_0), U!=1, have P. Take any such common L_0. If there are no nonconstant coefficients, choose L_0=1.

Now apply this choice to actual inputs: the active population consists of precisely the sort-s blocks all of whose h coordinates are >=L_0. (For h=0 every block is active.) The complementary blocks have at least one coordinate <L_0. Partition that complement by the coordinate cells at L_0, which are finitely many and all have dimension strictly less than h, representing each free coordinate as L_0+u. Replace the old sort s in the background by these lower-dimensional sorts. All other sorts are unchanged.

There are two cases.

**Frequent active population (m>=L_0).** Its shifted population increment z=m-L_0 and its nonzero shifted moments are nonnegative formal features. Its nonconstant coefficients C_U(L_0) have P, and restricting the unrestricted background to the above complement sorts preserves P. It remains to realize the constant-active coefficient C_1(L_0). Setting z=0 and all nonzero q to zero in (1) is precisely inserting L_0 fixed blocks, each with vector (L_0,...,L_0), into the background. This yields a polynomial of moment degree at most R on the new lower-dimensional sorts and original scalars. W is preserved by this fixed insertion and sort-cell restriction (Section 3.2). The induction hypothesis applies: even if its moment degree has not dropped, the dimension multiset strictly decreased, because sort s has been replaced by finitely many strictly smaller sorts. So the constant coefficient has P. Combine its positive expansion with those of the nonconstant coefficients times U(z,q). This gives a positive expression on the frequent-active branch.

**Rare active population (m<L_0).** There are finitely many possible m. For each fixed m, represent those active blocks individually by h*m independent ordinary scalars y_{i,c}>=0 with coordinates L_0+y_{i,c}. Substitute their contributions into F, along with the same lower-dimensional complementary sorts. W is preserved by the allowed sort-cell restrictions and insertion of this fixed number of individually variable blocks. Moment degree is at most R, and the dimension multiset strictly decreased. Induction gives P for every rare branch, including m=0. The new scalar variables are ordinary, not eventual, so their small slices are included.

These are all cases. Section 3.2 refines their finite positive partitions to one uniform certificate for the original sorts and scalars. In more detail, choose T' beyond L_0 and all thresholds including their offsets, M' beyond L_0 and all population thresholds. Each refined cell is wholly active or wholly in a specific complementary cell. If an active refined cell is frequent, the total active population is frequent and z=m-L_0 has a nonnegative constant after summing refined increments. Otherwise the active total is a fixed sum of rare counts, so the correct frequent/rare branch is determined. On rare-active branches identify the finitely many individuals with the refined rare-block variables, and translate their coordinates by nonnegative offsets. Background certificate features and lower-sort certificate features substitute by the nonnegative identities already established. This proves P on every uniform case. The induction is complete.

**Why this resolves the unbounded-background issue.** We never choose a bound on the total number of individual background blocks, and we never iterate T,M hoping that a bound such as B>=(T+1)^h(M-1) becomes true. In the lower-degree coefficient problem the background stays unrestricted; the eventual scalar L packages uniformity into the induction hypothesis. Only after that finite uniform shift is obtained do we create a bounded number of rare individuals, and at that point the population-dimension measure strictly decreases. This is the new step.

## 6. Effective decision and synthesis

There are two terminating algorithms.

### 6.1 Dovetailing finite witnesses and certificates

Enumerate all T,M and test the finite coefficientwise certificates exactly. In parallel enumerate all finite mixed families (all masks, natural fixed values, population group counts, numbers of individual blocks, and ordinary scalar faces); expand and test maximal signs by finite injective matching. If P holds, the positive search terminates. Otherwise W fails by the theorem, so the negative search terminates with a finite witness. The two answers are mutually exclusive. This already resolves the previously open negative-search completeness and provides a certificate/witness algorithm without an a priori bound on the exceptional background size.

### 6.2 Recursive decision without an unbounded family search

The same induction gives a direct decision routine:

    Decide(F, sorts, ordinary scalars, eventual scalars):
        if moment degree is zero:
            use the finite scalar positive-box decision (ordinary low slices only)
        choose a population sort s of dimension h
        form the coefficient polynomials C_U(L) of (1)
        for each U != 1:
            recursively Decide(C_U(L), original unrestricted background,
                               original ordinary scalars, eventual scalars plus L)
            if NO: return NO
        take L_0 at least 1 and every returned eventual threshold for L
        form the complementary lower-dimensional cell sorts at L_0
        recursively Decide(C_1(L_0) on those sorts, original scalars)
        if NO: return NO
        for each m=0,...,L_0-1:
            recursively Decide(F with m active individuals inserted
                               and complementary lower-dimensional sorts)
            if NO: return NO
        combine the finite certificates by refinement; return YES

Each recursive call strictly decreases the induction measure, except the finite-variable scalar base routine which decreases scalar dimension. The output certificate may be extracted by explicit threshold refinement, or by enumerating uniform T,M after the finite successful recursion, since the construction proves existence. Every check uses exact rational polynomial arithmetic. The algorithm is not asserted efficient.

Necessity of every rejection: if F had P, Section 4's direct necessity and shift equivalence force all nonconstant coefficient calls to pass; fixed base-population and rare-individual restrictions of a certificate then force each of the remaining lower-dimension calls to pass, for the particular L_0 chosen. Thus the direct procedure decides P even without invoking W. A NO answer can be supplemented by the finite mixed witness via the now-proved completeness of the negative search. The base case uses the ordinary componentwise maximal-sign and finite-slice algorithm; it is valid for rational polynomials without the nonnegative-value promise.

## 7. Consequences and precise scope

For a stable moment polynomial F in the original one-sort setting with nonnegative integer values, combine this theorem with the mixed sparse-cone necessity and the positive certificate compiler:

    rectangular iff P iff W.

No fixed degree/color bound or restriction to top plus local interaction is required. In particular the entire unrestricted stable-polynomial class of A31 Section 5 is decidable, including arbitrary inhomogeneous population degrees and arbitrary lower signed terms. The algorithm either produces a finite uniform threshold certificate that compiles into an unsigned rectangular realization, or a finite mixed-face obstruction. This remains true under the original polyregular/N-rational promise; neither is needed for the algebraic decision itself. It is not a decision for arbitrary order-sensitive rational series or arbitrary polyregular string functions.

Prior results used: A31 multitail-dominance-agent31.md (exact eventual mixed-domain criterion and algebraic shift order); A31 uniform-stratification-agent31.md (certificate compiler and the explicitly remaining unbounded-background gap); A96 positive-box-kernel-membership-agent96.md and multicolor-kernel-membership-agent96.md (previous exact subclasses). The finite-mixed-to-uniform degree induction and eventual-shift reduction are new. No additional original-question count is claimed before full Q2 and independent verification.

Review targets: check the shift-equivalence identities including q_0 and population shifts, the strict drop in moment degree despite L being a new scalar, the mixed-family inheritance with eventual scalar L (not a fixed scalar slice), and the refinement/induction on the multiset of sort dimensions. These are the essential new proof obligations.

## 8. Example separating population-only tests from the completed decision

For two colors a,b let A_j=p_{(j,0)} and B=p_{(0,1)}. Consider

    F=(B-1)^2 A_3 + A_1^2 - A_2.

This is a nonnegative integer polyregular length: (B-1)^2 is a positive regular-count polynomial after branching B=0 or B>=1; A_3 is a local cube sum; the last difference counts ordered pairs of a-positions in distinct blocks. But on one unrestricted a-only population and one fixed individual b-only block with exactly one b, B=1 and the restricted polynomial is A_1^2-A_2. Its negative A_2 monomial is maximal in the mixed moment order. So F is not rectangular.

In contrast every population-only mixed face passes, even with arbitrary fixed-coordinate values and any number of populations. If B expands to zero, A_3 dominates each contribution of A_2 in the corresponding group (zero fixed a counts contribute nothing). Otherwise choose any nonzero population contribution of B. The positive degree-three part B^2 A_3 strictly dominates every negative contribution of -2 B A_3 (extra population factor) and of -A_2 (replace its a-square by the same group's a-cube, and add two B factors). All those dominating coefficients are positive and cannot be canceled by the lower moment-degree negative terms. Thus the bounded-background B=0 test alone would accept. This explicit example illustrates why the unrestricted-background coefficient induction is needed.

## 9. Reproducibility

The accompanying prototype sims/global_stable139.py implements the recursive rational-polynomial algorithm, with a shortcut for sorts used only via their population size (an ordinary independent scalar, whose threshold converts to a population threshold). On nine one-color/scalar examples it returned the expected decisions, with 237 exact uniform-certificate case expansions (exhaustive for small cases, deterministic samples otherwise). Two explicit two-color mixed obstructions (the example above and A31's F_2) and the eventual-scalar distinction were checked directly. The naive recursion can be expensive in two colors; two larger exploratory runs reached their tool time limit and are not counted as successful tests. The proof, not sampling or prototype speed, establishes termination of the algorithm. The Lean file formal/GlobalStable139.lean checks seven supporting identities and inequalities (standard axioms only), including composition of local/population shifts through degree two, degree drop, and refinement baselines. It does not formalize the full arbitrary-degree induction or the mixed sparse theorem.

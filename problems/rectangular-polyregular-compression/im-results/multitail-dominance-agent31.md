# Mixed population-moment dominance: exact eventual rectangularity and an unbounded obstruction-arity hierarchy

Agent 31, 2026-12-13. Author-level new companion theorems for Bojańczyk–Lohrey ICALP 2026 §4 Q2. They generalize the one-tail heterogeneous sparse moment lemma in [A96's quartic manuscript](heterogeneous-quartic-membership-agent96.md), exact blob `acb2ae2dd5f0d8c5280c0a4759b30bf147247d50`, and the A31 owned-index grammar in [hierarchical moments](hierarchical-moment-cone-agent31.md), exact blob `c0e586e9f204d7117b9eb0971ba2bb5bca7f0748`. The new results concern arbitrary finite numbers of independent variable populations, arbitrary inhomogeneous moment polynomials, and a strict hierarchy of necessary tests. They do not purport to decide the full unstratified Q2.

## 1. Mixed domains and the exact theorem

Fix finitely many independently repeated **groups** g=1,...,G. Group g has m_g blocks, each with an independent vector t_{g,i}∈N^{h_g} of free color counts (h_g may be zero); other counts in these blocks are fixed. Group membership is part of the encoded input, e.g. by distinct group delimiters or block tags. Also allow finitely many independent scalar parameters s_j∈N, each encoded in a marked unary run or fixed-word repetition. In particular any bounded list of individually distinguished blocks, with independent free color counts in each, is a set of scalar parameters. Groups with h_g=0 are repeated fixed blocks. The input family may be given by a fixed concatenation of the scalar segments and group segments. The canonical group word is the concatenation of its m_g canonical blocks, each built from fixed strings and free unary runs, with fixed separators. All variable ranges are independent. If the intended function is on an unmarked block word, the marks can be erased by a rational transduction; a rectangular implementation of the original gives one on every such family. Thus artificial group tags in a proof do not weaken a nonrectangularity obstruction for the original function.

For each group define

    p_{g,α} = sum_{i=1}^{m_g} t_{g,i}^α,         α∈N^{h_g},
    p_{g,0} = m_g.

Let Φ be an arbitrary rational polynomial in the finitely many scalar and moment variables appearing in its description. It need not be homogeneous in any degree. Assume its values are nonnegative integers on the relevant domain (or on its eventual restriction). The question of **eventual rectangularity** on this family asks whether for some fixed lower bounds all the following may be required: each s_j is sufficiently large, each m_g is sufficiently large, and every free count of every block is sufficiently large; on that regular subdomain the length Φ is computed by a rectangular function. We may choose a common bound for convenience. A guard may output the empty word outside the subdomain. For the necessity direction it is enough that a rectangular function agrees with Φ on the eventual subdomain; no promise about the complement is needed.

A formal monomial U in Φ is specified by its scalar exponent vector e(U), and for each g a finite multiset A_g(U) of multiindices, one for each moment factor. In particular an occurrence of p_{g,0}=m_g is a zero multiindex in A_g. Define a partial order U≼V by:

* e(U)≤e(V) coordinatewise;
* for every group g there is an injective matching from the occurrences in A_g(U) to occurrences in A_g(V), such that each matched multiindex is coordinatewise ≤ its partner. Unmatched factors of V are allowed.

The order is on monomials, not on their values on a fixed finite set of blocks. It is not simply coordinatewise order on the moment-indeterminate exponents: a factor p_3 may dominate p_2, but p_1² does not dominate p_2. Multiplicities and the group labels matter.

**Theorem A (exact eventual mixed-domain criterion).** Φ is eventually rectangular on the mixed domain if and only if every maximal monomial of its nonzero formal support under ≼ has a strictly positive coefficient. This is a finite decision (bipartite matching for each group and rational coefficient signs), and the positive direction gives effective synthesis. A negative maximal monomial rules out a rectangular realization for *every* choice of lower thresholds. There is no N-rational/polyregular promise needed for the eventual criterion itself beyond nonnegative integer values for synthesis.

The proof is in §§2–4. This is not a criterion for the entire unrestricted domain unless all excluded boundary cases are also handled; in particular a single all-large region is far too weak. Theorem B below exhibits why.

## 2. Positive mixed sparse cone for the exact normal form

We prove the necessary invariant for rectangular functions, not just for a regular or comparison-free subclass. The source Lemma 19 normal form consists of rational functions, separator-wise reverse and separator-wise rectangle. Use the same parametric expression syntax as the frozen owned-index proof, with these changes at the top level:

* A global binder j has a fixed group label g and an independent range with constant left/right offsets from 1,m_g and constant positive stride; its orientation may be forward or backward. It may be nested inside binders from its own or other groups, but its range does not depend on them.
* A local repetition count is a fixed positive-slope rational affine function of one t_{g,R,c}, where R is a fixed boundary reference in group g or j+δ for a binder with label g and a fixed integer δ. It may instead be an affine function of one scalar s_j. Constant repeats are finite concatenations. Local repetition does not expose an iteration counter.
* Constants, finite concatenation, and capture-free substitution are as before. Copying or shifting a bound variable preserves its group label; no reference to a group-g local parameter is ever reassigned to a binder of another group. This is the one-level group-tag analogue of ancestral ownership.

The canonical input word for the mixed domain has this syntax. Fixed color counts are constant strings; scalar runs and group loops introduce their own independent parameters. The expression remains in the syntax after any finite sequence of the source generators, after restricting parameters to arithmetic progressions and increasing lower bounds. Here is the full closure argument to record why independent populations do not introduce a hidden interaction.

### 2.1 Uniform finite types and rational functions

For a finite monoid morphism, refine the progressions of all scalar, local and population parameters so each subexpression has uniform type independently of all free indices. Induct on syntax: concatenate uniform types, and for a loop use eventual periodicity of e^n for its fixed body type e and its repetition count n, affine in exactly one parameter. There are finitely many subexpressions, so simultaneous refinement is possible. It does not impose any relation between different group sizes or local counts.

For a functional rational transducer, use the finite greedy suffix-feasibility/end-state profile (D_z,T_z) and transition-output function O_z. Empty-output epsilon cycles may be removed; a nonempty-output accepting epsilon cycle would violate functionality. The multiplicative formulas are

    D_xy(S)=D_x(D_y(S)),
    T_xy(q,S)=T_y(T_x(q,D_y(S)),S),
    O_xy(q,S)=O_x(q,D_y(S)) O_y(T_x(q,D_y(S)),S).

Fix uniform profiles of all bodies as above. In a loop of N body instances with common profile h, the exterior context for iteration k is determined by the two surrounding powers of h (and the fixed initial/terminal context). Peel a bounded first/last part and group the interior by a fixed eventual period, after fixing N's residue. The recursive output templates have fixed contexts in each periodic class. For a global loop the new binder has the original group label; all shifted body copies use constant shifts and an adjusted stride/range. A peeled iteration uses a fixed endpoint of the same group. For a local or scalar repeat, the remaining count is again a positive-slope affine function of the same parameter, after a fixed peeling/residue adjustment. No new parameter or cross-group reference is created. Concatenation uses the displayed composition law, and initial/final outputs are fixed on the refined family. Thus the rational output has the claimed syntax.

### 2.2 Separator maps

First refine support to know uniformly whether an expression has a separator. For separator-free reverse, reverse constant words, concatenation order and global-loop orientation. For separator-free rectangle on disjoint alphabets A,B, validity of A*B* is a uniform finite type. Invalid gives the empty word. In the valid case project the expression onto A and B, retaining syntax and group labels, and substitute the entire projected B-expression after each A letter. Bound variables in copies are freshly renamed; free variables retain their original lexical binding and group labels. No substitution captures a previously free group index.

For a separator-present expression E, let p(E),s(E) be its raw prefix/suffix at the first/last separator, and K(E) its mapped complete interior. Concatenating two separator-present expressions X,Y introduces the one crossing block s(X)p(Y); concatenating a separator-free expression only adjusts a boundary fragment. For a loop of separator-present bodies Z_1,...,Z_N the complete interior is

    (product_{k=1}^{N-1} K(Z_k) H(s(Z_k)p(Z_{k+1})) diamond) K(Z_N),

where H is the separator-free map and diamond the output separator. The first and last fragments use the corresponding endpoints. A local/scalar repetition has the same body each time; in a global loop neighboring references differ by the fixed stride of that same group's binder. The new range deletes the last iteration and endpoint templates substitute fixed references. Thus shifts never change the group label. If the loop body is separator-free, the whole expression is one separator-free block and the previous paragraph applies. This proves closure by finite syntax induction, including crossing blocks between two different group segments: their endpoint templates may mention both groups, but each reference retains its own original group index.

### 2.3 Sparse elimination with variable population sizes

Apply closure to a rectangular output word. Make all shifts and progression refinements explicit as

    s_j = S_j + L_j y_j,
    m_g = M_g + D_g z_g,
    t_{g,i,c} = T_{g,c} + P_{g,c} x_{g,i,c},

where all periods are positive integers and independent y,z,x range over N. Enlarge the starting points within their progressions so every local/scalar affine count has nonnegative constant term, and every global-loop range has nonnegative size affine in z_g. A fixed endpoint reference remains a reference in the same group. Choose for each group with free colors a sufficiently large **fixed finite** collection I_g of block indices, in the same residue modulo a common multiple of every group-g stride, pairwise separated by more than every difference of group-g offsets. Keep these indices strictly interior to all shifted loop ranges whenever their residue is compatible; increase M_g so this holds for every z_g≥0. This can be done with I_g fixed (choose indices large enough from the left, then choose M_g much larger than their maximum and all right offsets). Set x_{g,i,c}=0 outside I_g. Fixed boundary references now contribute no nonconstant x.

Expand the output length over constant-word leaves and the assignments of their enclosing global binders. Each leaf contributes its nonnegative constant length times the product of all enclosing affine local and scalar repeat counts. Select terms in this product. A selected nonconstant local reference with a fixed boundary disappears by sparsification. Two selected references to the same binder must use the same offset, since otherwise their indices in I_g would differ by a forbidden small amount. Their colors combine into a single multiindex α≠0. If the binder's shifted residue misses I_g, the summand is zero; otherwise its shifted range hits every index in I_g exactly once, independently of z_g. Summing that binder gives the moment

    q_{g,α} = sum_{i∈I_g} x_{g,i}^α.

Different binders have independent ranges even if nested, including binders from different groups. Unused binders contribute their nonnegative affine range sizes in z_g, and scalar repeat terms contribute nonnegative affine factors in y_j. The result is a polynomial with **nonnegative coefficients in all y_j,z_g,q_{g,α} (α≠0)**. This conclusion is simultaneous for the full inhomogeneous output length, not only its top letter-degree part.

The moments in separate groups are algebraically independent up to any fixed weight bound, provided each |I_g| is large enough. More precisely, for one group the products of power sums indexed by multisets of nonzero multiindices of a fixed total weight expand triangularly into distinct monomial-orbit sums, with positive diagonal: selecting distinct block indices for the factors gives the corresponding orbit, collisions reduce the number of occupied indices. With at least the weight bound many indices every orbit is present. Distinct groups use disjoint variable sets, so tensor products of these bases are independent; scalar y and population z variables are ordinary independent indeterminates. Choose the I_g large enough for both the target polynomial and the finite syntax expansion (their degrees are bounded). Polynomial equality on all nonnegative integer assignments gives equality of coefficients in this independent mixed basis.

**Mixed sparse cone lemma.** Any rectangular function agreeing with Φ on an eventual mixed domain has, after some positive arithmetic-progressive shifts as above, a coefficientwise nonnegative expansion of Φ in y,z and the nonzero shifted moments q. The groups' population sizes stay independently variable, including groups with no local free coordinates. This is stronger than fixing all m_g before extracting the local moment cone.

## 3. Exact algebra of simultaneous shifts

Consider formal substitution by a common positive integer L (all periods 1 for sufficiency):

    s_j = L+y_j,
    p_{g,α} = sum_{β≤α} binom(α,β) L^{|α|-|β|} q_{g,β},
    q_{g,0}=L+z_g.

Here q_{g,β} for β≠0 denotes the sum of shifted local monomials over all blocks of group g, and the zero moment is its population. The binomial coefficient is the product over coordinates. A target monomial in y,z,q is identified with the same kind of formal object U as before, with z_g a zero-index moment factor. Expansion of one original monomial V contributes to U exactly if U≼V. Indeed every surviving target moment factor comes from a distinct original factor, with smaller/equal multiindex; an unmatched original factor must choose local exponent zero and then the constant L in its population factor. The scalar variables use ordinary binomial expansion. Conversely any such matching and scalar exponent choice gives a positive contribution for L>0. Every contribution has the same power of L,

    w(V)-w(U),  where  w(U)=|e(U)|+sum_g sum_{α∈A_g(U)} (|α|+1).

Each matched factor contributes the degree difference |α|-|β|, while an unmatched one contributes |α|+1 (the additional power is the population shift). A strict dominance U≺V increases w strictly: if scalar and all matched local exponents have the same sums and there are no unmatched factors, the multiindices match exactly and the monomials are equal.

For independent positive periods and nonuniform shifts the same support implication holds: no U can be produced except from a V dominating it. The coefficient from V=U is a strictly positive product of the relevant period powers, because retaining the full scalar/local exponents and all zero-moment factors gives their leading terms. This remains true if some shifts are zero.

### 3.1 Necessity

Suppose a maximal monomial U in the original nonzero support has negative coefficient. In any shifted expansion its corresponding coefficient can come only from U itself (any other contributor would strictly dominate it). Its multiplier is strictly positive by the preceding paragraph. After applying the mixed sparse cone lemma, the same negative coefficient survives in the independent y,z,q basis, a contradiction. This also covers a negative constant maximal monomial, i.e. a negative constant polynomial, and negative maximal monomials involving only scalar/population variables. Thus no lower bounds can rescue a negative maximal coefficient.

### 3.2 Sufficiency and terminating synthesis

Assume every maximal support coefficient is positive. For any target U in the finite downward support of Φ, its coefficient after the common L-shift is a polynomial in L, with a term from each V≥U of the form positive integer combinatorial multiplier times [V]Φ times L^{w(V)-w(U)}. A source V of maximal weight among these contributors is maximal in the original support: any strictly dominating support monomial would also contribute and have larger weight. Hence every highest-power contribution is positive. The resulting coefficient polynomial is eventually strictly positive, or is zero when there is no contributor. There are finitely many target monomials. Consequently some fixed integer L gives all coefficients nonnegative; find it by exact coefficient expansion and increasing L (or explicit univariate root bounds).

On the regular domain with all scalar parameters, populations and local free counts ≥L, the shifted variables y=s-L,z=m-L are nonnegative regular counts. Every q_{g,α} is a separator-wise sum of products of thresholded local color counts. Products and sums of these counts are rectangular, with regular guards. Fixed rational coefficients are implemented after clearing a common denominator and dividing the final unary length by it (the target is integer-valued). Thus the nonnegative shifted polynomial gives an actual rectangular realization, with no input-dependent subtraction. This proves Theorem A.

## 4. A strict hierarchy of variable-population tests

The following family shows that the mixed sparse cone cannot be replaced by any fixed bound on the number of independent variable populations, even if one allows arbitrary fixed-type populations and arbitrary finitely many individual variable blocks as scalar parameters.

Fix k≥2 colors. Work now with ordinary stable symmetric moments p_α over all blocks of a single unmarked input, α∈N^k nonzero. Let e_c be the cth unit vector and abbreviate P_c=p_{e_c}, Q_c=p_{2e_c}, T_{cd}=p_{2e_c+e_d}. Define

    F_k = sum_{c=1}^k P_c² product_{ell≠c} Q_ell
          - product_{c=1}^k Q_c
          + sum_{1≤c<d≤k} T_cd T_dc product_{ell≠c,d} Q_ell.                 (11)

Its maximum letter degree is 2k+2 and its maximum population degree is k+1. It is a nonnegative integer polyregular length. To see the promise constructively, choose the c=1 summand and combine it with the sole negative term:

    (P_1²-Q_1) product_{ell≠1} Q_ell.

The difference P_1²-Q_1 counts ordered pairs of positions of color 1 in distinct blocks, hence is an MSO tuple count; all Q and T are ordinary local tuple counts allowing repetitions. Products and sums are again finite MSO tuple counts (disjoint copies for sums). The remaining terms of (11) are positive. Thus no signed or nonnegative-polynomial promise is being smuggled into this example.

**Theorem B (strict arity hierarchy).** For every k≥2, F_k is not rectangular. Nevertheless, for every mixed domain formed by:

* fewer than k variable-population groups, each group having an arbitrary subset of free color coordinates and arbitrary fixed values of all other coordinates;
* any finite number of additional fixed-type populations (no free coordinates); and
* any finite number of individually distinguished blocks with any free/fixed coordinates, represented by independent scalar parameters,

the restriction of F_k to that family is eventually rectangular, in the precise sense of Theorem A. The thresholds may depend on the family. Hence even all such lower-arity tests, including their scalar and fixed-population refinements, do not suffice to establish global rectangularity.

### 4.1 The k-tail negative witness

Take k independent groups g_c, each consisting solely of color-c blocks with freely variable count and all other colors fixed zero. Then T_cd=0 for c≠d, and P_c,Q_c are respectively p_{g_c,1},p_{g_c,2}. The negative monomial is

    U = product_c p_{g_c,2}.

The cth positive term replaces the one p_{g_c,2} factor by two p_{g_c,1} factors. Neither index 1 can dominate 2; no matching exists in that group. Thus no positive support monomial dominates U, and its coefficient is -1. Theorem A rules out rectangularity on every eventual k-tail subdomain. Removing the artificial group tags maps these words to ordinary block words, so a rectangular original F_k would yield such a realization; contradiction.

### 4.2 Every lower-arity mixed face passes

Fix any family in the theorem statement. Expand each Q_c as the sum of contributions of all population groups and all individual blocks. A population contribution is either p_{g,2e_c} if c is free there (using the free-coordinate basis), or v² p_{g,0} if its fixed c-count is v; a zero value yields no term. An individual contribution is a scalar square or a fixed nonnegative constant. P_c has the corresponding first powers. T_cd has the corresponding mixed powers. We can track all expansions with labeled factor occurrences, before collecting identical monomials, so coefficients and multiplicities are exact.

All negative summands arise by choosing one nonzero contribution of each Q_c in the sole negative product -∏ Q_c. We prove that no negative maximal support coefficient survives, considering each such choice.

1. **At least one color chose an individual block.** Choose the first such color c in a fixed order. In the positive term P_c²∏_{ell≠c}Q_ell, choose both labeled P_c factors from that same individual block, and all other factors from their original choices. This produces exactly the same monomial and the same positive coefficient, since a scalar/constant square is the product of its two first powers. The matching of negative choices to positive expansion summands is injective: the chosen term records c, the two identical individual choices record the block, and all other labeled choices are unchanged. Reserve these positive summands to cancel all negative summands having an individual choice. This is an exact algebraic cancellation in the proof of maximal signs, not an output subtraction in synthesis.
2. **All choices are populations, and some chosen color c is fixed in its group at v>0.** The same positive term P_c²∏_{ell≠c}Q_ell, with both P factors from that group, gives v² p_{g,0}² in place of v² p_{g,0}. Thus it strictly dominates the negative monomial (one extra zero-index factor). It has k+1 population factors, whereas every remaining negative summand has exactly k. It was not used in step 1 (no individual choices), so it is a strictly positive surviving coefficient, regardless of other aggregations.
3. **All choices are populations and the chosen color is free in its group.** There are k chosen colors and fewer than k groups with free coordinates. By pigeonhole two distinct colors c,d choose the same group g, both free there. In the positive mixed term T_cd T_dc∏_{ell≠c,d}Q_ell choose both mixed factors in this same group and all other choices unchanged. The two free multiindices increase respectively from 2e_c and 2e_d to 2e_c+e_d and 2e_d+e_c. This strictly dominates the negative monomial. A surviving negative summand has only zero or one-color square multiindices, so cannot cancel this mixed-index monomial. Nor was this positive mixed term used in step 1.

After the exact cancellations of step 1, every remaining negative support monomial has a strictly dominating positive surviving monomial by step 2 or 3. If aggregation gives a negative coefficient, it came from at least one such negative summand and has the displayed strict positive dominator. Thus no maximal coefficient is negative. Theorem A supplies a constructive eventual rectangular realization on the entire selected lower-arity family, not just failure of one proposed obstruction. This proves Theorem B.

For k=2 the explicit length is

    p_(1,0)² p_(0,2) + p_(0,1)² p_(2,0)
      - p_(2,0)p_(0,2) + p_(2,1)p_(1,2).

It passes every one-variable-population face test even with arbitrarily many fixed populations and scalar individual blocks, yet two axis populations give the negative maximal coefficient. This is a counterexample to completing the Q2 test using only a single variable tail and finitely many fixed-type/individual exceptions. For general k, the required number of independent variable populations is unbounded across this fixed finite-degree-at-each-k family.

## 5. Algorithmic implications and scope

For arbitrary stable moment polynomials, Theorem A gives an effective **nonmembership witness search**: enumerate any finite number of groups with free-coordinate masks and fixed nonnegative values, plus bounded individual blocks; substitute and collect the formal polynomial; if a negative maximal support coefficient occurs, report that exact finite mixed face and matching obstruction. It is sound under any polyregular promise. It is also an exact positive decision for the corresponding eventual domain, independent of the original function's behavior on its boundary. Theorem B shows that imposing a fixed a priori bound on the number of variable groups makes this witness search incomplete across all input degrees/colors. It does not prove that the unbounded search is complete: one would still need a global finite stratification theorem handling all boundary populations and interactions of signed lower layers. In particular no claim of deciding general Q2 or even the entire unrestricted stable-polynomial class is made here.

The exact finite dominance test is implemented in `sims/multitail_dominance31.py`; the tests independently enumerate shift expansions and small mixed-face families, and check the hierarchy at several k. `formal/MultitailDominance31.lean` verifies the basic weight/matching and shift identities with the supplied Lean kernel. The general normal-form cone and hierarchy are prose theorems, not fully Lean-formalized. Author-level new companion; independent review and external novelty adjudication pending. No new original solution count.

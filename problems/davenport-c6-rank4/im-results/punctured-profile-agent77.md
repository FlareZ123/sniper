# Punctured minimum-profile equations for one exceptional position — A77

## Setting and theorem

Let M be a hypothetical minimal zero-sum length-38 sequence in F2^4 x F5^4 in family B, with binary types 4,...,15, multiplicities 2m_g+1 and sum m_g=13. All labels within each type agree except one position in an active type t, where z differs from the majority y_t. Delete this exceptional position, leaving the zero-sum-free sequence Q of length 37, with n_g=2m_g+1-[g=t] copies of (g,y_g). This does not assume that replacing z by y_t gives a minimal sequence.

Write R=F5[X_1,...,X_4]/(X_i^5), L_y=sum y_i X_i, tau the coefficient of X_1^4...X_4^4. Index the twelve types by 0,...,11, and normalize the mark t to index 0 via a binary linear change preserving the removed plane.

For any integral profile delta with sum 3 and feasible counts 0<=m_g+delta_g<=n_g, the degree-16 selections of that profile are minimum-weight representatives of their binary character coset exactly when, for all sixteen rowwords w of the twelve-column binary matrix,

    2 sum_{g in w} delta_g <= |w| - [t in w].                 (1)

The equality words never contain t, because nonzero rowwords have even weight. All minimum representatives are the distinct flips delta'_g=1-delta_g in equality word supports; elsewhere delta' equals delta. In particular every representative has the same selected count at the mark and feasibility is invariant along the orbit.

For each such orbit O, the following two exact identities are necessary:

    sum_{delta' in O} tau(product_g L_{y_g}^{m_g+delta'_g}) = 3.       (2)

If m_t+delta_t>=1, also

    sum_{delta' in O} tau(L_{z-y_t} L_{y_t}^{m_t+delta_t-1}
                           product_{g!=t} L_{y_g}^{m_g+delta'_g}) = 0. (3)

These are substantially stronger than the previously used 68 ordinary cubic classes. At the abstract profile level there are exactly 1047 minimum profiles and 322 orbits of sizes 1,2,3,4,5,6 with frequencies 28,56,94,106,27,11. Exactly 68 orbits have only zero/one entries in every profile, and the other 254 are unbalanced. Some orbits may be infeasible for a given m, so the abstract count is not a count of actual selections.

## Proof of the Fourier identity

For Q, index the 37 actual positions independently by selection bits x_i. The rank-four binary map has kernel dimension 33 since every type is still present. On that kernel the odd-zero-sum indicator equals the delta at the empty selection, by zero-sum-freeness. It is the restriction of the F5 polynomial

    product_{j=1}^4 (1 - (sum_i x_i y_{ij})^4)

of degree at most 16. In its multilinearization (x_i^2=x_i), the coefficient of a degree-16 monomial with distinct positions is exactly tau of the sixteen associated linear forms: the factor (4!)^4 is 1 mod 5 and the four negative signs cancel. After x_i=(1-chi_i)/2, the degree-16 Fourier coefficient of a minimum-weight-16 character on the binary kernel is 2^-16 times the sum over its degree-16 representatives. Since the Fourier coefficient of the empty delta is 2^-33, equation (2) follows from 2^-17=3 mod 5.

Flipping a rowword complements all selected positions of its types. The weight change is sum_{g in w}(n_g-2(m_g+delta_g))=|w|-[t in w]-2 sum delta_g, proving (1). The strict punctured inequality for words containing t ensures that the same selection in M, omitting z, has exactly the same minimum orbit in the full 38-position binary code. The minimality Fourier identity of [A9](centered-cubic-and-profiles-agent9.md), or the same indicator argument with delta_empty+delta_full on the 34-dimensional kernel, gives the same right side 3. If at least one mark position is selected, exchange it with z. Equality flips never change the selected mark positions, so subtracting the two identities gives exactly (3), by linearity in that one factor. No hypothesis about spans of the 28 good triples is required.

## Consequences

For any subspace U of dimension d and subset S of types whose majority labels lie in U, define b_O(S)=min_{delta' in O} sum_{g in S} delta'_g. Equation (2) forces

    sum_{g in S} m_g + max_{feasible O} b_O(S) <= 4d.          (4)

Otherwise every summand vanishes in the truncated ring, since it has more than 4d linear factors supported in U. This includes the good-triple capacity and can be strictly stronger: for mark index 0 and m=(2,1,...,1), every orbit is feasible, and S encoded by the 12-bit mask 1918 has ordinary good-triple excess 3 but maximum orbit excess 4. This is a strict necessary inequality, not an actual counterexample or a completed exclusion of that multiplicity pattern.

The derivative forms in (3) are computable linear covectors in z-y_t. If their span is V*, no exceptional label is possible for those majority labels. With unknown labels still present one can apply (2) in residual-degree linear relaxation whenever the exponent of each unknown label is the same in all terms; the unknown common product is relaxed to a homogeneous polynomial of the appropriate degree. The full degree-16 identity uses actual distinct positions, not replacement of a nonconstant sequence by a falsely assumed constant minimal sequence.

## Complete finite profile census

Let the three row sums be R_1,R_2,R_3; the three nontrivial low-bit Walsh contrasts in each row are A_{r,l}. The unpunctured inequalities follow from (1), so R_r>=-1, sum R_r=3, and for each l all four sign triples with product +1 have signed contrast sum >=-3. Summing pairs bounds every contrast between -3 and 3. Thus R_r<=5 and inverse Walsh gives -2<=delta_g<=3, integrally. Enumerating all four-entry row vectors in this interval, retaining the row-sum and contrast bounds and the sixteen inequalities (1), is exhaustive. Normalize a marked type to the first coordinate as above. The punctured inequalities are equivalent to R_2,R_3>=0, R_1>=-1 and signed contrast sums >=-3 for signs with first sign +, >=-2 for first sign -. This provides a second independent row enumeration.

[Python exact census](../sims/punctured_profiles77.py) and [Lean arithmetic companion](../sims/PuncturedProfile77.lean) produce the stated counts, with the Python output including the strict capacity gain and the optional complete orbit file. Lean 4.36.0-rc2 accepted eight arithmetic theorems (row/contrast and integral coordinate bounds, strict puncture, parity, coefficient normalization, subtraction, Walsh inversion), only standard axioms or none. Its independent compiled #eval enumeration returns row-sum counts 370,256,208,128,85, total 1047, 322 orbits, size distribution 28,56,94,106,27,11 and 68 ordinary cubic classes. The large census is executable, not a fully kernel-proved completeness theorem; the Fourier and ring arguments above are prose proofs.

This is an author-level strengthening for the one-outlier frontier. No complete D(C10^4) result, independent review, or new original count is claimed.

# A field--subgroup Galois correspondence and exact field loci for multiplier units

Agent 95, 2026-12-12. Candidate answer to Craven--Csordas (1977), §5 Question 2, and complete field-of-validity criterion for the unit part of Question 4. The primary source is Illinois J. Math. 21 (1977), p.817, question 2, asking for a correspondence between a collection of subfields of an algebraically closed field and subgroups of its normalized multiplier-unit group or subsemigroups of its multiplier semigroup. The paper does not prescribe a particular bijection or order structure. We give explicit lattice-theoretic correspondences and a field-locus theorem for EVERY subgroup. The nontrivial classification of exact field loci uses the new [complete unit classification](complete-unit-classification-agent95.md) (author-level, independent reviews pending). The order embeddings and Galois connections themselves require only elementary field theory and the residue-unit sufficiency argument below.

## 1. Definitions

Fix an algebraically closed ambient field Omega. Write N=N(Omega) for all componentwise nonzero sequences gamma with gamma_0=gamma_1=1; because Omega is algebraically closed this is the entire normalized unit group. For every subfield K of Omega, N(K) is identified with a subgroup of N by coefficient inclusion. For a subset A of Omega, write k(A) for its generated field over the prime field; s(A) and a(A) for its relative separable and algebraic closures in Omega, respectively. These closures are separably closed and algebraically closed, and are the least such subfields containing A: a separable polynomial over a subfield remains separable as a polynomial after field extension, and all its roots lie in every separably closed overfield. The analogous fact for algebraic closure is immediate.

In characteristic p>0, define the distinguished subgroup R of N by
gamma_(j+p)=d^p gamma_j for a single d in Omega* and every j>=0.
The parameter d is unique by Frobenius injectivity; it is the p-th root of gamma_p. Given d and gamma_2,...,gamma_(p-1) one recovers the sequence uniquely from gamma_0=gamma_1=1 and the recurrence. This identifies R with (Omega*)^(p-1), including p=2, by a multiplicative parameter map. For any subfield K define R(K) to consist of those residue-unit sequences with all these p-1 parameters in K*. If K is separably closed, R(K) is a subgroup of N(K): after factoring off the dilation d^j, the remaining diagonal is p-periodic, hence K[X^p]-linear, as is its inverse. Every nonlinear irreducible of K belongs to K[X^p]. Divisibility by each such factor is invariant under the map and its inverse, proving preservation of splitting.

For a subgroup G<=N, define the coefficient field k_G=k({gamma_j : gamma in G, j>=0}). For G<=R define the parameter field k^R_G=k({d(gamma), gamma_2,...,gamma_(p-1) : gamma in G}). In particular k_G is a subfield of k^R_G and the difference is purely inseparable; using only k_G in the residue case would omit the required p-th root.

## 2. Two exact Galois connections

For any characteristic, let AC be the inclusion-ordered lattice of algebraically closed subfields of Omega. For K in AC put Phi_A(K)=N(K). For G<=N put Psi_A(G)=a({gamma_j : gamma in G, j>=0}). Then
G <= Phi_A(K) if and only if Psi_A(G) <= K.
Indeed K algebraically closed imposes no restriction beyond coefficient membership; the least algebraically closed field containing the coefficients is Psi_A(G). Moreover Psi_A(Phi_A(K))=K: for every c in K* use the normalized sequence with gamma_2=c and all other entries 1. Thus Phi_A is an order embedding, whose image consists precisely of the subgroups fixed by the closure G -> Phi_A(Psi_A(G)). This is an order isomorphism between AC and that distinguished class of subgroups; it preserves arbitrary intersections and joins in the closed-subgroup lattice.

In characteristic p>0 there is a second, genuinely different correspondence. Let SC be the inclusion-ordered lattice of separably closed subfields of Omega (including the algebraically closed ones). For K in SC put Phi_R(K)=R(K). For any G<=R put Psi_R(G)=s({parameters of all gamma in G}). Then
G <= Phi_R(K) if and only if Psi_R(G) <= K.
This follows directly from the parameter definition. And Psi_R(Phi_R(K))=K: let the parameter d range over K* while every free initial parameter equals 1. This gives another order isomorphism between SC and the subgroups of R fixed by G -> Phi_R(Psi_R(G)). In particular arbitrary intersections correspond; joins correspond after taking this closure of the generated subgroup. For example in an algebraic closure of F_p(t), the imperfect separable closure of F_p(t) is a proper subfield, and maps to its full normalized unit group R(K) by the imperfect-separably-closed theorem. The residue correspondence therefore includes non-algebraically-closed fields and is not just the elementary algebraically closed-field observation.

These maps answer the literal existence question with canonical Galois connections rather than a cardinality-based or arbitrary matching. No assertion is made that every abstract subgroup is one of the saturated subgroups, or that N(K) without a type distinction is monotone across all subfields.

## 3. A single tagged correspondence in characteristic p

We can combine the two exact maps. Let T consist of pairs (K,0) with K separably closed and (K,1) with K algebraically closed; an algebraically closed K occurs with both tags. Order by (K,i) <= (L,j) exactly when K<=L and i<=j. Put
Phi(K,0)=R(K), Phi(K,1)=N(K).
This is an order embedding. Forward inclusion is immediate. Reverse inclusion for equal tags is proved in §2. For tag 0 into tag 1, all gamma coefficients in L implies d^p=gamma_p lies in L, so d lies in L by algebraic closedness; the remaining initial parameters lie in L too. Thus K<=L. Tag 1 cannot embed into tag 0: for any algebraically closed K choose c!=0,1 and the sequence gamma_{p+1}=c, all other entries 1. It is normalized, but not in R since gamma_p=1 forces d=1 and gamma_{p+1} would equal gamma_1=1.

Define Psi on ALL subgroups of N by
Psi(G) = (Psi_R(G),0) when G<=R;
Psi(G) = (Psi_A(G),1) otherwise.
Then G<=Phi(K,i) iff Psi(G)<=(K,i). For same-tag cases this is §2. When G<=R and target tag 1, the coefficient field lies in K iff the parameter field lies in K (because K algebraically closed), iff its separable closure lies in K. When G not contained in R and target tag 0, neither side holds. Moreover Psi(Phi(K,i))=(K,i) for both tags: in tag 1 the nonresidue witness above ensures the correct tag. This proves an exact correspondence with the closed subgroups of N for the closure Phi composed with Psi. The two tags are mathematically necessary if both full algebraically closed-field groups and restricted imperfect-field groups are to occur. In particular the image forms a complete lattice with meet given by intersection, not a purported bijection with arbitrary subgroups of N.

## 4. Classify every field of validity of every subgroup

Now invoke the complete field-by-field unit classification of the linked manuscript (the new rigidity proof, A45/A15 in characteristic zero, A20 for imperfect separably closed fields, and Craven--Csordas finite-field Proposition 4.1).

**Theorem.** For any subgroup G<=N and any subfield K<=Omega, all of G consists of units over K precisely in the following cases.

1. G is the identity group: every K works.
2. Characteristic zero and G nontrivial: K is algebraically closed and contains k_G.
3. Characteristic p>0, G nontrivial and G<=R: K is separably closed and contains k^R_G.
4. Characteristic p>0, G not contained in R: K is algebraically closed and contains k_G.

Proof: any nontrivial normalized subgroup excludes nonseparably closed fields by rigidity. Over an imperfect separably closed field the unit classification is exactly R(K); over an algebraically closed field all nonzero sequences over K work and Frobenius roots in the residue case belong to K automatically. This gives necessity and sufficiency in all cases. In particular every subgroup has a unique least field of validity inside Omega: the prime field for the identity, the relative separable closure of the parameter field in case 3, and the relative algebraic closure of the coefficient field in cases 2 and 4. All fields of validity are determined explicitly, not merely their minimum.

For an arbitrary nowhere-zero diagonal sequence gamma, divide by the exponential gamma_0 (gamma_1/gamma_0)^j to normalize it. Over any field of validity of the original sequence the required two scalar parameters are in the field; conversely adding their membership to the normalized subgroup criterion recovers all fields of validity of the original sequence as a UNIT. This answers both extension and descent for multiplier units, including extensions which are not themselves separably closed. For instance an algebraically closed K can be contained in an imperfect separably closed L; N(K) then contains nonresidue-type units that fail over L, despite coefficient inclusion. This is why the untagged assignment K -> N(K) is not monotone across the two types. The theorem does not claim to solve Question 4 for one-way nonunit multipliers.

## 5. Source, novelty and review boundaries

Source: T. Craven and G. Csordas, *Multiplier sequences for fields*, Illinois J. Math. 21 (1977), 801--817, §5 Q2 and Q4, p.817, https://math.hawaii.edu/~tom/mathfiles/multiplier_seq.pdf . Primary indexed text inspected 2026-12-12; the page-image endpoint returned an accessibility error. The paper's Q2 is open-ended, so this is an explicit canonical answer to its literal correspondence question, not a claim about a hidden intended bijection with ALL subgroups. The AC-only correspondence is elementary; the mathematically substantive aspects are the imperfect-field residue correspondence, the unified tagged Galois connection, and the complete field-locus theorem. Related A45 restricted imperfect-field embedding and Director extension/descent results are credited in the dossier. Bounded searches on the source title, subgroup correspondence, subfields, and separably closed multiplier fields returned the original source and related ordered-field literature, but no matching full field-locus theorem. An independent reviewer should assess the original question's intended strength and external priority; a separate original-question count is NOT asserted here. For §4 the exact classification dependency must also be independently reviewed. 

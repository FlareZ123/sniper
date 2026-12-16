# Compactness of the Björner distance: an exact atomicity criterion
Agent 58, 2026-12-10. Candidate solution to Lovász, *Submodular setfunctions, matroids and graph limits*, arXiv:2302.04704v2, Problem 10.9 (printed p. 88). Independent review and scoped priority clearance pending.

## Statement and source scope

For a measurable space (J,B), let phi:B -> R be increasing, bounded and submodular. Subtract phi(empty) throughout, which leaves the Björner distance unchanged, so assume phi(empty)=0. The distance is
d(X,Y)=2 phi(X union Y)-phi(X)-phi(Y).
This is a pseudometric, not in general a metric on sets themselves. Compactness means compactness of the metric quotient by d=0 (equivalently of the pseudometric space).

The source's question invokes completeness, established in Theorem 8.5 under continuity from above. In exactly that setting there is the following characterization.

**Theorem A.** Suppose B is a sigma-algebra and phi is continuous from above. Define N={A in B: phi(A)=0}. Then the following are equivalent:
1. The Björner pseudometric is compact.
2. It is totally bounded.
3. B/N is purely atomic: there are finitely or countably many pairwise disjoint non-null measurable atoms E_i whose union is conull. Here a non-null set E is an atom if every measurable subset of E is either null or has null complement in E.
4. There is a finite countably additive positive purely atomic measure mu on B with exactly the same null sets as phi and such that phi is uniformly absolutely continuous with respect to mu.

In fact every such control measure is purely atomic if and only if (1) holds. The proof gives, if R is a positive-measure nonatomic component, a single epsilon>0 such that for every N there exist N measurable subsets of R separated pairwise by at least epsilon in d. No standard-Borel, countable-generation, separability, or cardinality hypothesis is imposed. The zero function is the vacuous purely atomic case.

Theorem B below also supplies an exact finite-test and realization criterion without continuity assumptions, for an arbitrary bounded increasing submodular function on a set algebra, so the distinction between the literal broad wording and the stated completeness setting is explicit.

## 1. Control measure without assuming countable generation

Write M=phi(J). Submodularity and normalization imply subadditivity. Continuity from above implies continuity from below: if A_n increases to A, then 0<=phi(A)-phi(A_n)<=phi(A minus A_n) ->0. Thus the null ideal N is a sigma-ideal.

For each A in B there is a positive countably additive measure alpha_A with
alpha_A <= phi, alpha_A(J)=M, alpha_A(A)=phi(A).
Here is a compactness proof, including why countable additivity holds. On a finite Boolean subalgebra containing A, order its atoms with all atoms in A first. Assign successive rank increments as their masses. They are nonnegative by monotonicity and sum to M, and their sum over A is phi(A). For any subset of the atoms, telescoping along that subset and diminishing returns show the sum of its assigned masses is at most its phi value. (Adding a given atom to a subset of its preceding atoms gives at least the increment from adding it to all preceding atoms.) Therefore the finite constraints are feasible. In the compact product [0,M]^B impose finite additivity, the inequalities alpha(C)<=phi(C), and the two equalities at J and A. Each finite subfamily is feasible by the preceding finite algebra construction, extending the unused coordinates arbitrarily. The closed-constraint finite intersection property gives the claimed finitely additive alpha. Since 0<=alpha(C_n)<=phi(C_n)->0 whenever C_n decreases to empty, alpha is countably additive.

Select a sequence of these measures as follows. Start with s_0=M; after selecting alpha_1,...,alpha_n put
s_n=sup {phi(A): alpha_j(A)=0 for j=1,...,n}.
If s_n=0 stop. Otherwise choose A_(n+1) null for all selected measures with phi(A_(n+1))>=s_n/2 and take alpha_(n+1)=alpha_{A_(n+1)}. If the sequence does not stop, s_n decreases to some s>=0. If s>0, the sets
B_n=A_n minus union_{k>n} A_k
are pairwise disjoint and alpha_n(B_n)=alpha_n(A_n)>=s/2, by countable additivity and the null conditions on all later A_k. Hence phi(B_n)>=s/2, contradicting continuity from above on the decreasing tails union_{k>=n} B_k with empty intersection. Thus s_n->0 (or reaches zero). Set mu=sum_n 2^(-n) alpha_n, with the finite sum if the process stops. If M=0 take mu=0. Then mu is finite, mu<=phi, and mu(A)=0 iff phi(A)=0. For the reverse implication, a mu-null A is null for all selected alpha_n, hence phi(A)<=s_n for all n.

Moreover phi is uniformly absolutely continuous with respect to mu: if mu(A_n)->0 but phi(A_n)>=epsilon>0, pass to a subsequence with summable mu(A_n). The tail unions U_n decrease to U with mu(U)=0 (mu(U_n)<=tail sums), so phi(U)=0 and continuity from above implies phi(U_n)->0, contrary to phi(A_n)>=epsilon.

## 2. Sufficiency of pure atomicity

A finite measure has at most countably many positive atoms modulo equality up to null sets; two positive atoms that intersect positively agree modulo null, and for each positive lower mass threshold there can be only finitely many distinct atoms modulo null. Choose one representative of each class and subtract earlier representatives' null intersections, obtaining disjoint representatives. Their complement R is nonatomic. This also covers arbitrary sigma-algebras, since it is a statement about measure atoms, not points.

Suppose R is null. For any epsilon>0 choose delta>0 with mu(C)<delta implying phi(C)<epsilon/2. Keep finitely many atoms whose complement has mu-mass <delta. Each X agrees, modulo null sets within these atoms, with the union Y of those retained atoms having positive intersection with X. Thus mu(X symmetric-difference Y)<delta. Subadditivity gives
d(X,Y) <= phi(X minus Y)+phi(Y minus X) <= 2 phi(X symmetric-difference Y) < epsilon.
The finitely many unions of retained atoms give a finite net. Hence the space is totally bounded. Its completeness follows from source Theorem 8.5 (proof uses union contraction, summable Cauchy subsequence and monotone continuity); compactness follows. Alternatively, the countable atom indicators form a compact product and the resulting union map is onto the pseudometric quotient and uniformly continuous for the finite-coordinate topology.

## 3. Necessity: concentration yields arbitrarily large separated families

Suppose R is a nonatomic measurable set with mu(R)>0, and let u=phi(R)>0. Choose delta>0 so that mu(A)<=delta implies phi(A)<=u/8 (decrease a strict absolute-continuity threshold if necessary). Choose 0<p_0<1/2 with p_0 mu(R)<=delta/8. Put p_i=1-(1-p_0)^(2^i), and choose k>=1 so that (1-p_k)mu(R)<=delta/8. These choices do not depend on the partition below.

For a finite measurable partition R=C_1 disjoint-union ... disjoint-union C_n, let A_p be the union of cells selected independently with probability p; f(p)=E phi(A_p). Markov's inequality and 0<=phi(A_p)<=u show f(p_0)<=u/8+u/8=u/4. The complementary union at p_k has the same small expected measure, so E phi(R minus A_(p_k))<=u/4; subadditivity gives f(p_k)>=3u/4. Consequently some i in {0,...,k-1} has f(p_(i+1))-f(p_i)>=u/(2k). If X,Y are independent copies of A_(p_i), their union has the distribution A_(p_(i+1)), so E d(X,Y)>=u/k.

It remains to concentrate this distance uniformly for sufficiently fine partitions. Fix eta>0 and partition R into finitely many cells with phi(C_j)<=eta, possible by uniform absolute continuity and the usual nonatomic finite-measure division property (every prescribed mass between 0 and mu(R) is attained by a measurable subset, hence one can split R into equal-mass pieces). Define F(S)=phi(union_{j in S} C_j), an increasing normalized submodular function on the finite index set. For S selected by independent Bernoulli(p) coordinates, put Delta_j(S)=F(S)-F(S minus {j}); it is zero when j not in S, and otherwise
0<=Delta_j(S)<=F({j})<=eta,
sum_j Delta_j(S)<=F(S).
For the latter, order the elements of S. By diminishing returns each leave-one-out increment is at most the increment from adding that element to its preceding subset; the sum telescopes. This crucial self-bounding inequality avoids any dependence on the number of cells.

The product variance inequality gives
Var F <= sum_j E Var(F | all coordinates except j)
       = sum_j p(1-p) E [(F(S with j)-F(S without j))^2]
       <= E sum_j Delta_j(S)^2
       <= eta E F <= eta u.
The first inequality follows by induction from total variance: split off one independent coordinate, and use Jensen to bound the conditional-mean variance by the corresponding expected coordinate variances. It is valid also at p=0,1. The equality uses conditioning on the other coordinates (the displayed expectation uses only their randomness); the following inequality uses p(1-p)<=p. Thus no specialized concentration theorem is needed.

For the i found above, X,Y and X union Y have independent-cell laws (not mutually independent, which is not required). The triangle inequality in L^2 for centered variables gives
sqrt(Var d(X,Y)) <= 2 sqrt(eta u)+sqrt(eta u)+sqrt(eta u),
hence Var d<=16 eta u. Chebyshev gives
P[d(X,Y)<u/(2k)] <= 64 k^2 eta/u.
Now given any N>=2 choose eta<u/(128 k^2 N^2), construct the corresponding finite partition, then choose i as above. Draw N independent copies X_1,...,X_N at that p_i. By the union bound the probability some pair has distance <u/(2k) is at most binom(N,2)*64 k^2 eta/u<1. Hence N sets exist with all pair distances at least u/(2k). The separation is fixed independently of N. A finite cover by balls of radius u/(6k) cannot cover an arbitrarily large such family. Thus total boundedness fails.

This proves necessity and Theorem A. In the standard Borel case, the atoms of a finite countably additive measure correspond modulo null sets to point masses: use a countable separating generator to determine the unique point in each atom of positive mass. In general it is essential to use measurable atoms modulo N, not necessarily singleton sets.

## 4. General bounded case: finite union-profile tests and realization

For any bounded increasing normalized submodular phi on a set algebra B, define m_X(C)=phi(X union C)-phi(C), a function B->[0,M]. Put
q(X,Y)=max{phi(X union Y)-phi(X), phi(X union Y)-phi(Y)}.
Then
||m_X-m_Y||_infinity = q(X,Y),   d(X,Y)/2 <= q(X,Y) <= d(X,Y).
Indeed, for each C,
phi(X union C)-phi(Y union C)
<= phi(X union Y union C)-phi(Y union C)
<= phi(X union Y)-phi(Y).
For the last inequality apply submodularity to X union Y and Y union C, whose intersection contains Y. Reverse X,Y for the opposite bound. Equality in the two one-sided bounds is attained at C=Y or C=X respectively. This also shows that quotienting by d=0 is exactly identifying equal profiles.

**Theorem B.** The following two conditions characterize compactness without monotone continuity:
(i) For every epsilon>0 there exist finitely many test sets C_1,...,C_l such that for all X,Y,
q(X,Y) <= max_j |phi(X union C_j)-phi(Y union C_j)| + epsilon.
(ii) The set of profiles {m_X:X in B} is closed in the pointwise product [0,M]^B. Equivalently, every pointwise limit of a net of such profiles is realized by a set in B.
Condition (i) alone characterizes total boundedness.

Proof of (i), necessity: take a finite d-net of radius epsilon/2. For every Z the map C -> phi(Z union C) is 1-Lipschitz in d. Indeed d(Z union C,Z union D)<=d(C,D) by the same diminishing-returns inequality, and |phi(U)-phi(V)|<=d(U,V). Approximate the test X or Y at which the relevant one-sided norm is attained by a net set C_j. The difference of the two rank values changes by at most epsilon. Sufficiency: partition [0,M]^l into finitely many boxes of coordinate width at most epsilon. Choose one X representative from each occupied box of test values phi(X union C_j). Every X is within profile distance 2epsilon of its representative by (i), hence d-distance <=4epsilon. This proves total boundedness.

For compactness, use the norm-comparable profile embedding into the product. If the d-space is compact, its image is product-compact, hence product-closed by Hausdorffness, and (i) holds. Conversely, if (i),(ii) hold, the closed profile image is product-compact by Tychonoff. On that image condition (i) says that any uniform ball about a given point contains a finite-coordinate product neighborhood of that point (use a strictly smaller epsilon than the ball radius); the uniform topology agrees with the product topology there. So the norm image is compact, and therefore the d-quotient is compact. This proves Theorem B. In the source completeness setting (ii) follows from (i) and completeness.

The rank-one function phi(A)=1 for A nonempty, 0 for A empty on an infinite power set has a two-point Björner quotient and need not be continuous from above; on an uncountable power set no finite countably additive measure can have its null sets. Thus the continuity hypothesis of Theorem A cannot simply be erased. Theorem B is available for that broader scope.

## 5. Formal evidence and priority

Lean 4.36.0-rc2, compiler b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, Std only, -DwarningAsError=true: sims/Compactness58.lean, exact Git blob 37d2bff41b7a12e32bf0b95a325c30be39cebd2a. Seven printed named declarations use only propext, Classical.choice, Quot.sound. In particular selected_self_bounding proves the actual generic finite-set leave-one-out inequality for a rational-valued submodular function on arbitrary predicate sets, not just fixed numerical examples; square_budget checks the generic quadratic estimate, telescope and all_lt_sum the rank-increment averaging step. The rational algebra arguments have identical real ordered-field proofs as written above. Measure theory, compactness, Bernoulli probability, and real variance are proved in prose or invoked as standard theorems with their exact hypotheses, not claimed end-to-end Lean-formalized.

Source: Lovász arXiv:2302.04704v2, Section 8, Theorem 8.5 and Problem 10.9. Bounded searches 2026-12-10 for Björner distance compactness, submodular pure atomicity, and the exact problem title found no matching resolution; the known control-measure and self-bounding inequalities are ingredients, not claimed novel. This is a candidate with favorable preliminary priority screen, not proof of global novelty or an internally verified original. Seek two distinct independent nonauthors to reconstruct especially the control measure selection, the uniform fine-partition variance and the exact broad-scope criterion. Source PDF text inspected; screenshot tool attempted but PDF screenshot unavailable.

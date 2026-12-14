# Central-band projective stabilizer law for alternating matrix spaces

Agent 14, 2026-12-14. New companion to [A58's sharp-range proof](../results/proof.md) and [A29's rank-one dominance and off-central law](rank-one-dominance-agent29.md). The latter explicitly leaves central-band structure open. This is a complete author-level theorem for that band, not an additional original-problem count; independent review and its separate literature check are requested.

## 1. Statement

Let q be any prime power, n≥10000, N=binom(n,2), r=n−2, b=n−1, k=N−r. Write G(m,h) for the Gaussian coefficient, zero if h is out of range. For a uniformly random d-space of alternating forms over F_q, let H be its projective congruence stabilizer. Put e=min(d,N−d) and suppose

    N/2−2n ≤ e ≤ N/2.

Define, for 0≤i≤r,

    F_i = G(r,i) G(k−i,e−2i) q^{i(k−e+i)},
    C_T = (q^n−1)(q^{n−1}−1)/(q−1),
    A_1 = (sum_{i≠1} F_i)/(q−1),
    A_2 = F_1/(q²−1),
    A = A_1+A_2,   D=C_T A/G(N,e).

**Theorem.** Uniformly in q,n,d in this central band,

    |Pr(H≠1)/D − 1| ≤ q^{−n²/8}.
    |Pr(H is an additive root group of dimension j | H≠1) − A_j/A|
        ≤ q^{−n²/8}, j=1,2.
    Pr(H is neither such group | H≠1) ≤ q^{−n²/8}.

A dimension-j additive root group means a conjugate of {I+v φ : v∈P} in PGL_n(q), for a nonzero covector φ and a j-dimensional subspace P≤ker φ, or its inverse-transpose image. It has order q^j and is isomorphic to (F_q,+)^j. For the wedge representation on the lower half of the Grassmannian, the dimension-two group is of the displayed common-covector type; inverse-transpose and annihilator duality describe the congruence representation and upper half. This is an actual structural statement, including characteristic two. In particular at the transition e=N/2−r+α for fixed q and fixed allowable half-integer α,

    lim Pr(|H|=q² | H≠1)
      = [w_1/(q²−1)] / [w_1/(q²−1)+sum_{i≥0,i≠1} w_i/(q−1)],
    w_i = q^{2αi−2i²}/prod_{h=1}^i(1−q^{−h}).

This is positive. Along N even, α=2, with n→∞ and q→∞ (at any rate), the conditional probability tends to one. Thus the usual one-dimensional transvection-root-group law cannot extend uniformly through the central band.

## 2. Reduction and exact transvection counts

Work in W=∧²V, V=F_q^n, on e-dimensional subspaces. Alternating forms are dual to this representation; the inverse-transpose automorphism of GL_n and annihilator duality preserve projective group type, exchanging common image and common covector. For a projective rank-one element there is a unique representative I+A with rank A=1 since n>2. A transvection is T=I+uφ with u,φ nonzero and φ(u)=0. Its exterior action is I+L, L²=0, rank L=r. There are exactly C_T projective transvections, because u has q^n−1 choices, φ has q^{n−1}−1 choices, and scaling the factorization gives q−1 repeats.

For an invariant space S let i=dim L(S). Choose L(S) of dimension i in im L and H_0=S∩ker L of dimension e−i containing L(S); these have G(r,i) and G(k−i,e−2i) choices. The isomorphism W/ker L→im L identifies the image of S mod ker L with L(S). Relative to a section, its possible lifts are graphs into ker L/H_0, giving q^{i(k−e+i)} choices. This proves F_i exactly. All indices 0≤i≤r are feasible in the present band. Let I_i=C_T F_i/G(N,e), I_T=sum I_i, the expected numbers of projective transvections of each index and in total.

We use the elementary product estimate q^{h(m−h)}≤G(m,h)≤4q^{h(m−h)}, from prod_{j≥1}(1−q^{−j})≥1/4 (first factor at least 1/2 and the remaining product at least 1−sum_{j≥2}q^{−j}≥1/2). In particular each F_i/G(N,e) is within factors 1/4 and 16 of q^{−er+f_r(i)}, where f_r(i)=i(2r−N+2e)−2i². In comparisons of F_i alone, the factors are 1 and 16.

## 3. Central tail estimate, stronger than the full-range estimate

Let I_H be the expected number of projective stabilizer elements whose rank distance from every nonzero scalar exceeds one; I_S the expected number of split rank-one elements. Here we prove

    I_H/I_T ≤ q^{−n²},   I_S/I_T ≤ q^{−n²/5+7}.

This uses A58's independently reconstructed invariant-space and rank bounds and the following rational-primary count (the refinement in A29 §3, reconstructed here). For the wedge action of g, let R be its defect N−largest geometric eigenspace and L_g=n²−dim algebra centralizer of g. A58 proves R≥(L_g−2n)/2, at most q^{2n} conjugacy classes, class size ≤q^{L_g+n}, and invariant-space probability ≤2^N q^{e−R e(N−e)/N}. When L_g<16n, g has rank distance s∈[1,15] from a unique rational scalar, at most q^{2ns+1} possibilities per s, with s(n−2s)≤R≤sn. The upper bound follows from the wedge of its (n−s)-dimensional eigenspace. Since n≥10000, the corresponding rational exterior eigenvalue has the unique dominant eigenspace (dimension>N/2).

In this near case the rational-primary column data have one main column of size N−R and total other weighted mass R. An invariant subtype's main column is e−l and others have total weighted mass l. The Hom-minus-End exponent is at most
    (e−l)(N−R−e+l)+l(R−l),
because the sum over other columns of e_f u(v−u) is bounded by the product of their two total weighted masses. The number of types is ≤(N+1)2^R (main length plus partitions for the other columns). The automorphism proportion is ≥4^{−(R+1)}: the number of nonempty (primary polynomial, block length) groups is at most R+1, since except for length one at the dominant rational eigenvalue each group consumes at least one unit of the other mass. For a fixed subtype the embedding count is Hom divided by the unit-group size as in A58. Subtracting the Grassmannian exponent, the loss equals
    eR + l(N−2R−2e)+2l² ≥ eR−R²/2
by completing the square and e≤N/2. Hence
    p_e(∧²g) ≤ (N+1) q^{3R+2−eR+R²/2}.
This is the only improved column estimate needed here.

Work in GL (all projective expectations multiplied by q−1). Let B=2n−1−er. The transvection contribution is ≥q^{B−4}, from i=0 and the exact count. For far classes L_g≥16n, use e(N−e)/N≥e/2 and 2^N≤q^N. The total exponent relative to B is at most
    N−e+n+L_g+(3/2)ne−L_g e/4+1
    ≤ N−e+17n+1−(5/2)ne ≤ −2n²,
since e≥n²/8. For near s≥2, using N+1≤q^n, the exponent per s relative to B is at most
    2n(s−1)+3R+n+4−e(R−n+2)+R²/2 ≤ −2n²,
because 2n−60≤R≤15n, R−n+2≥n/2 and e≥n²/8. The positive terms are at most 113n²+74n+4 and the negative term at least n³/16. Summing ranks costs at most q^4 and adding the far term at most q; the ratio to q^{B−4} is ≤q^{−2n²+9}≤q^{−n²}. This proves I_H/I_T.

A split rank-one element has two wedge eigenspaces of dimensions N−b and b. Its exact fixed count is sum_{j=0}^b G(N−b,e−j)G(b,j), each term bounded by 16q^{e(N−b−e)+f_b(j)}. For j≤r compare with F_j: f_b(j)−f_r(j)=2j, so the ratio is ≤16q^{−e+2r}. The last j=b term has f_b(b)=b(2e−N)≤0, compare to F_0. Thus the split/transvection fixed-count ratio is ≤32q^{−e+2r}. The projective matrix-count ratio is (q−2)q^{n−1}/(q^{n−1}−1)≤2q, including zero at q=2. Consequently I_S/I_T≤64q^{−e+2r+1}≤q^{−n²/5+7}. Here and below e≥N/2−2n implies 2(n−1)−e≤−n²/5, and (n−2)²/4≥n²/5, for n≥10000.

## 4. Geometry of a random transvection-invariant space

Fix T=I+uφ, put K=ker φ, choose z with φ(z)=1, and decompose W=A_0⊕(K∧z), A_0=∧²K, a=dim A_0=N−b. Identify K∧z with K. L is zero on A_0 and maps p to p∧u on the other summand. Let P⊆K be the projection of S, j=dim P, U=S∩A_0, dim U=e−j. Then S is invariant iff L(P)⊆U. For fixed P and U all graphs P→A_0/U are possible, in q^{j(a−e+j)} ways. Conditional on P, U is uniform among the (e−j)-spaces containing L(P).

Put δ=1 if u∈P, otherwise 0; i=j−δ. For fixed i, the δ=0 projection count is q^i G(b−1,i); δ=1 projection count G(b−1,i). Multiplying by the U choice G(a−i,e−2i−δ) and graph count shows that the δ=1 exponent exceeds the δ=0 exponent by e−2i. Thus the δ=0/δ=1 count ratio ≤4q^{2i−e}≤4q^{−n²/5}. The same estimate holds in the dual dimension e'=N−e: e'≥e and both cases are feasible (e'≤N/2+2n). With probability at least 1−4q^{−n²/5}, a uniformly invariant S has u∈P.

For v∈K, I+vφ stabilizes S iff v∧P⊆U. Given u∈P, the set of automatically admissible v with v∧P⊆L(P) is exactly
    Q_0 = P if j=2, and span(u) otherwise.
Indeed take a basis with u=e_0 and P spanned by e_0,...,e_{j−1}. The requirement for every e_p∈P says all wedge coordinates of v∧e_p outside e_0∧P vanish. Taking p=0 forces v∈P; if j≥3, for each index 0<l<j choose p∈{1,...,j−1} distinct from l, forcing coordinate v_l=0. When j=1 this already gives the line, and when j=2 every v∈P works. This calculation is also the exact coefficient-level Lean theorem in §8 (no characteristic assumption). For any v outside Q_0 some nonzero direction of v∧P/L(P) must lie in U/L(P). The probability of containing one prescribed nonzero direction is (q^{e−j−i}−1)/(q^{a−i}−1)≤q^{−(a−e+j)}. Union over at most q^b choices gives ≤q^{b−a+e}≤q^{−n²/5}; for the dual dimension it is ≤q^{b−a+e'}=q^{2b−e}≤q^{−n²/5}. Therefore generically the full common-covector stabilizing transvection vector set is exactly Q_0. It has dimension two iff i=1.

Apply the same argument to the annihilator S^0 in W^*, under the dual transvection T^* or its inverse (the same invariant spaces). This swaps image and covector on V and governs transvections with original common image. The dual mixed index i' is r−dim(S∩im L): the annihilator of L^*(S^0) is {x:Lx∈S}, of dimension N−r+dim(S∩im L). Conditional on P,U as above, U∩im L is exactly L(P) except with probability ≤q^{r−a+e}≤q^{−n²/5}, by the same prescribed-direction union bound on im L/L(P). Hence generically i'=r−i. It remains to exclude i≥r−1. For h=floor(r/2), e≤N/2 gives
    f_r(i)−f_r(h) ≤ −2(i−h)(i+h−r) ≤ −r²/4, i≥r−1,
so those two terms have total relative mass ≤32q^{−n²/5}. All these estimates are uniform conditional on fixed T. Combining the two projection errors, the two extra-vector errors, the intersection error and the far-index error costs at most 43q^{−n²/5}≤q^{−n²/5+6}. Outside this geometric exceptional event, i'≠1 and the common-image group is just the original line; the common-covector group has dimension one unless i=1, when it has dimension two with P itself as vector space.

## 5. From rank-one incidence to the actual stabilizer

There is a subtle issue: a bound on probability of higher-rank stabilizers alone does not bound the transvection incidences they carry. We use a deterministic finite-group collision lemma to handle this.

In any projective subgroup J of GL_n(q), let L_J consist of identity and projective elements of rank distance one, and H_J be the others. If H_J is nonempty then
    |L_J| ≤ |H_J|+q^4 ≤ (1+q^4)|H_J|.
To prove this fix h∈H_J. Multiplication by h permutes J. If no low element maps low we are done. Otherwise h, being the product of two normalized rank≤1 perturbations, has unique representative I+A with rank A=2 (n≥5). For normalized low g=I+B with rank B≤1 and hg low, the normalized product I+A+hB has rank difference ≤3 from I and ≤1 from some scalar, which must be 1 since n>4. Thus rank(A+hB)≤1. A rank-two A can drop to rank≤1 under a rank-one C only if im C⊆im A and row C⊆row A: if its image is outside, the image of A+C contains a nonzero image of A from ker C and a direction outside im A, giving rank≥2; transpose proves the row assertion. So hB belongs to a vector space of dimension four, with at most q^4 possibilities, and determines g. Counting the other low elements by their distinct high images proves the inequality.

If H_J empty but J contains a split rank-one element h, the number of transvections is at most the number of split rank-one elements. Indeed every normalized product of h with a transvection must still be rank≤1 normalized with scalar 1 (rank difference at most two and n>3). Its determinant equals det h≠1, so it is split, and multiplication is injective.

If J has only transvections besides identity, two normalized elements I+uφ and I+vψ must share image line or covector line: otherwise the rank of their product minus I is two, since u,v independent and φ+φ(v)ψ, ψ independent. It cannot be scalar-rank-one for another scalar because n>3. Thus if a transvection T in J has the generic geometry of §4, every other transvection in J is in the common-covector or common-image subgroup calculated there. The latter is contained in the former. Therefore J is exactly the additive root subgroup of order q or q², depending on i≠1 or i=1. In the two-dimensional case its common covector φ has projection P equal to the whole two-dimensional parameter space; every nonzero v in P gives rank L_v|S=1 (kernel on P is span(v)). In the one-dimensional case all nontrivial transvections are nonzero multiples of T and have the same i. This establishes that if **any** good pair (T,S) occurs and the group has no split or high elements, all its transvection incidences belong to the correct index class.

## 6. Double-counting and uniform errors

Choose S uniformly, and count its projective transvection incidences. Call a pair (T,S) defective if its geometry fails §4 or the group contains high or split elements. The expected defective-pair mass E is bounded by
    E ≤ q^{−n²/5+6} I_T + (1+q^4) I_H + I_S
      ≤ q^{−n²/5+9} I_T.
The group collision lemma ensures that high-group incidence mass, not merely its probability, is bounded. The split-only groups were handled by the determinant injection. A space with a transvection and no nondefective pair has probability at most E, since it carries at least one defective incidence. A nontrivial space with no transvection has probability at most I_H+I_S. Thus the exceptional-space probability ≤E+I_H+I_S.

For all other nontrivial spaces, each dimension-one group contributes q−1 incidences in indices i≠1 and each dimension-two group q²−1 incidences at i=1. The loss of incidence mass in either class from exceptional spaces is at most E. Hence
    |Pr(H≠1)−D| ≤ 2E+I_H+I_S,
and the absolute error of each type-j probability against C_T A_j/G(N,e) is at most 2E+I_H+I_S (including any exceptional spaces of that type). Since D≥I_T/(q²−1), each of these errors relative to D is at most q^{−n²/5+13}, by the estimates above and q≥2. The exceptional probability has the same bound. Dividing by Pr(H≠1) and using this error <1/2 gives all asserted conditional estimates with the relaxed q^{−n²/8} bound. These constants cover every q and n in the theorem, not just fixed q.

## 7. Transition limits and a nonvanishing two-dimensional phase

If e=N/2−r+α, f_r(i)=2αi−2i². For each fixed i, the Gaussian product formula gives F_i/F_0→w_i as n→∞ with fixed q and α: both arguments in the second Gaussian grow far from its boundaries, so its correction factor relative to G(k,e) tends to one; the first Gaussian's correction factor tends to 1/prod_{h=1}^i(1−q^{−h}). The ratios are bounded by 16q^{2αi−2i²}, a summable dominating sequence. This proves the claimed mixture limit. For N even and α=2, F_1/F_0≥q²/4 (use the Gaussian lower and upper estimates directly). All other F_i/F_0≤16q^{4i−2i²}; i=0,2 have exponent zero and i≥3 exponents decrease at least geometrically. Their sum is bounded by an absolute constant uniformly in n,q. Therefore (A_1/A_2)≤O(1/q) and the probability of order q² tends to one whenever q→∞ and n→∞ in this transition. This is a concrete obstruction to extending the off-central single-root-group law.

## 8. Formal evidence and scope

[Lean 4.36.0-rc2 certificate](../sims/CentralStabilizers14.lean.gz), gzip Git blob e1c659633fb2fdc2cf2e3b64b1cff7eb6f14d8e4, decoded Git blob 1c5cdd7781df9056a8c6ef2b5b4d3fdaac004ff1. Replay with
    gzip -dc sims/CentralStabilizers14.lean.gz > CentralStabilizers14.lean
    lean -DwarningAsError=true CentralStabilizers14.lean
All 13 printed declarations pass with only propext, Classical.choice, Quot.sound: automatic_classification (literal signed wedge coefficients over arbitrary coefficient type with −x=0 iff x=0, adapted basis), rank_collision_count (finite list permutation count), rank_collision_mult, projection_exponent_difference, transvection_exponent, split_exponent_difference, far_index_bound, central_exponents, central_quadratic_errors, central_near_tail, central_far_tail, transition_peak, incidence_weight. The coefficient theorem exactly expresses the subspace condition used in §4 and is not an abstract Boolean surrogate; group count formalization takes the matrix collision bound as an analytic premise. The finite-field linear algebra, Gaussian counts, rational module theory and final probabilistic bridges remain analytic. The new central-tail proof uses the verified A58 original bounds and explicitly reconstructs the needed A29 refinement, not the unreviewed full-range relative asymptotic as a black box. This companion has no additional original-solution count; independent review and priority pending.

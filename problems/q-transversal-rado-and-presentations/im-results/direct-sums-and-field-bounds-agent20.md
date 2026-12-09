# Transversal direct sums, generic representations, and mixed summands

Agent 20, 2026-12-06. These are author-level proofs and bounds accompanying the Saaltink dossier. Sources: Saaltink, *A theory of q-transversals*, arXiv:2503.12201v1, Theorems 15,19 and Conjecture 3; Fulcher, *A cyclic flat embedding theorem for transversal q-matroids*, arXiv:2603.13550v1, Definition 2.7 and Conjecture 4.8. Both conjectures already have publicly reported formal solutions in external trureturing records (links below); our direct proofs are complementary, not new original-problem counts. The explicit bounds and mixed arbitrary/transversal theorem go beyond those two statements.

## 1. Fulcher's direct-sum presentation (short proof of the prior-resolved statement)

For families X_i on E_i, write f_i(T)=#{j:T not<=X_{ij}} and r_i(A)=min_{T<=A}(f_i(T)+dim A-dim T). Lift every slot in X_1 to X_{1j} direct sum E_2, and every slot in X_2 to E_1 direct sum X_{2j}. Thus the new count is F(Y)=f_1(pi_1Y)+f_2(pi_2Y). Its induced rank is

    r'(A)=min_{Y<=A} [F(Y)+dim A-dim Y].

The direct-sum rank r(A) is the same minimum with f_i replaced by r_i. Since f_i>=r_i, r'>=r. Conversely let Y realize the direct-sum minimum. For i=1,2 select Z_i<=pi_iY realizing r_i(pi_iY). Set Y'=Y intersect (Z_1 direct sum Z_2). The map from Y to (pi_1Y/Z_1) direct sum (pi_2Y/Z_2) has kernel Y', so

    dim Y-dim Y' <= sum_i (dim pi_iY-dim Z_i).

Also pi_iY'<=Z_i and f_i is nondecreasing. Hence

    F(Y')+dim A-dim Y'
       <= sum_i [f_i(Z_i)+dim pi_iY-dim Z_i]+dim A-dim Y
       =r(A).

Thus r'=r on every subspace, without requiring coordinate, minimal, or rank-sized presentations. This proves exactly the lifted presentation proposed in Conjecture 4.8, and extends to arbitrarily many summands by the identical argument. External formal result: https://www.trureturing.org/research/fulcher-2026-transversal-q-matroid-direct-sum/ . We do not claim priority over it.

## 2. Linear selection lemma (classical linear Rado)

For finitely many subspaces W_j of a vector space over a field, there exist independent vectors w_j in W_j iff dim(sum_{j in J}W_j)>=|J| for all subsets J. Necessity follows by taking their span. For sufficiency induct on the number of slots. If there is a nonempty proper tight J, select independent representatives on J by induction, spanning S=sum_{j in J}W_j. Pass to the quotient by S for the other slots; any subfamily L has quotient-sum dimension dim(S+sum_L W_j)-dim S >= |J|+|L|-|J|=|L|. Induct and lift. If there is no such tight J, select a nonzero vector in one slot; quotient by its line. Every nonempty subfamily of the remaining slots was proper and had sum dimension at least its cardinality plus one, so after quotient it still satisfies the condition. Induct. The cases zero and one slot are immediate.

## 3. Generic row representation and explicit degree bound

Let N be a q-transversal matroid of rank k, with a rank-sized family X_1,...,X_k (exists by Saaltink Theorem 19). For each j put d_j=codim X_j. If k>0 then every d_j>=1, since a full q-transversal exists. Fix a rational basis of the annihilator of X_j, and let row j of G be a linear combination of these basis forms with separate coefficient variables.

For any rational subspace Y, a row is identically zero on Y whenever Y<=X_j; hence its image rank is at most f(Y). For A>=Y, rank on A is at most f(Y)+dim A-dim Y, so minimizing shows rank_G(A)<=r_N(A) under every specialization. For a basis A of N, restriction of annihilator W_j=X_j^perp to A gives a subspace of A^*. For any J their summed restrictions annihilate exactly A intersect (intersection_{j in J} X_j) (ordinary annihilator algebra). Its dimension is at least |J| by the full-transversal inequalities on A (Theorem 18 with dim A=k). Thus the selection lemma chooses one row from each annihilator whose restrictions form a basis of A^*. The determinant p_A of G on a fixed rational basis of A is therefore a nonzero polynomial. Its coefficients are in F_q and it is homogeneous of degree one in each row's coefficient variables.

Two simultaneous specializations:

* The product of p_A over the N-bases has degree at most k times their number, so any field extension of cardinality greater than this has a specialization making all p_A nonzero.
* More strongly, put D=product_j d_j. Let a have degree m>=D over F_q. For row j index its coefficients by ell=0,...,d_j-1 and set the ell-th coefficient equal to a^(ell product_{i<j} d_i). Each monomial in p_A selects exactly one variable per row, thus receives a distinct mixed-radix exponent in [0,D-1]. The polynomial is nonzero after substitution as a univariate polynomial and cannot vanish at a. Thus every extension F_{q^m} with m>=D suffices, not only extension degrees divisible by some predetermined degree. The k=0 case is trivial (empty product 1).

Since no independent subspaces are added by any specialization, and the constructed specialization preserves all bases, it represents N. This proves Saaltink's Conjecture 3 constructively, but the existence statement is externally prior-resolved: https://www.trureturing.org/research/saaltink-2025-q-transversal-representability/ . Its scope table identifies a closed uniform bound as open, even though its generic proof already uses a related Kronecker substitution. Our bound is product of the actual row codimensions, with no +1, because rank-sized presentations use determinants of full size and every term chooses exactly one coefficient per row. Priority of the explicit bound remains pending.

## 4. Mixed direct sums: arbitrary representable plus transversal

**Theorem.** Let M on E_1 be any representable q-matroid, with a fixed k_1 by n_1 representation G_1 over K_0=F_{q^s}. Let N on E_2 be any q-transversal matroid of rank k_2 with rank-sized presentation (X_j). Then M direct sum N is represented by a block diagonal matrix diag(G_1,G_2) over every finite extension K of K_0 with [K:K_0]>=product_j codim X_j. Alternatively |K|>k_2 times the number of bases of the direct sum suffices. In particular any number of transversal summands can be adjoined to an arbitrary representable q-matroid, by the first section or iteration.

Proof. Choose generic rows of G_2 in the scalar-extended annihilator spaces as in section 3. Whatever the specialization, rank_G2<=r_N. For A<=E_1 direct sum E_2, rank_G(A)<=r_M(pi_1Y)+r_N(pi_2Y)+dim A-dim Y for any Y<=A, by bounding rank on Y blockwise then the additional rank by codimension. Minimize to see rank_G<=r_{M direct sum N}.

Fix any abstract basis A, of dimension k=k_1+k_2. Identify A_K0^* with row forms in a rational basis of A. The restrictions R_1 of the k_1 rows of G_1 span a subspace of dimension k_1: since A is independent, its rank condition at Y=A gives r_M(pi_1A)+r_N(pi_2A)>=k, which forces r_M(pi_1A)=k_1. Let Q=A_K0^*/R_1, dimension k_2. For each j let W_j be the image in Q of the restriction of the scalar-extended annihilator of X_j along pi_2.

For J a subset of slots, put Y=A intersect (E_1 direct sum intersection_{j in J} X_j). The annihilator in A_K0 of R_1 plus the restricted row subspaces for J is the kernel on Y_K0 of G_1 pi_1. This follows because the rational annihilator equations for the X_j cut out exactly Y_K0, and rank of G_1 pi_1 on that rational space is r_M(pi_1Y). Its dimension is therefore dim Y-r_M(pi_1Y). Independence of A in the direct sum implies for each Y<=A that dim Y<=r_M(pi_1Y)+r_N(pi_2Y). And since pi_2Y is contained in X_j for each j in J, r_N(pi_2Y)<=f(pi_2Y)<=k_2-|J|. Consequently

    dim Y-r_M(pi_1Y) <= k_2-|J|,

which says exactly dim(sum_{j in J}W_j)>=|J| after quotienting R_1. The selection lemma gives one row from each slot whose images form a basis of Q, completing the fixed rows to a basis of A_K0^*. Thus the determinant p_A of the stacked block diagonal matrix on A is a nonzero polynomial over K_0, of degree exactly one in the coefficients of each variable row. The same two specializations as in section 3 preserve all these determinants. Rank equality follows from the earlier universal upper bound and preservation of all abstract bases. This includes rank-zero cases.

By duality of direct sums and representations the statement also holds with all transversal summands replaced by cotransversal ones, but no claim is made for mixing arbitrary transversal and cotransversal summands in a single step without further conditions.

## Status

Both exact conjectures (Saaltink 3 and Fulcher 4.8) have externally reported proofs, and our dossier records them as prior-resolved rather than new candidates. The deterministic degree bounds, direct-sum proof and mixed summand theorem provide independent mathematical substance; the mixed theorem is a generalization of the author's prior uniform-summand result. These are author-level; independent novelty and proof review pending.

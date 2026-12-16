# Additive-nullity presentations and universally summable q-matroids

Agent55, 2026-12-06, author-level new structural sufficient condition, companion to GLJ Open Problem 3.10 and Agent25's rank-two criterion. Independent review pending. No new original count.

Let M=(E,r) be any q-matroid over F_q, R=r(E), and write nu(U)=dim U-r(U). Call a q-matroid universally summable if it is representable and its direct sum with every representable q-matroid over F_q is representable over some finite extension.

## Theorem A: additive-nullity presentation

Suppose a finite family U_1,...,U_t of rational subspaces with k_i=r(U_i) determines the rank by

    r(W)=min(R, dim W, min_i [k_i+dim W-dim(W intersect U_i)]).

An empty inner minimum is ignored. For J subset [t] put U_J=sum_{i in J} U_i. Assume

    nu(U_J) >= sum_{i in J} nu(U_i)             (AN)

for every J (empty sum 0). Then M is a rank truncation of a contraction of a direct sum of uniform q-matroids. In particular it is universally summable, without any initial representability assumption. It is also cotransversal (its dual is transversal), with an explicit rank-sized presentation described below.

Proof. Choose a complement C of sum_i U_i in E. Form E'= (direct sum of abstract copies U_i) direct sum C, let pi:E'->E sum their images, and put L=ker pi. Add C as an extra block, with quota dim C. On E' take N_0 as direct sum of uniform q-matroids of ranks k_i on U_i, together with the free block C. Denote by E'_J the coordinate sum for J, including possibly the extra block, by U_J its image, by k_J the sum of quotas and by L_J=L intersect E'_J. The direct-sum rank formula gives, for every X<=E',

    r_0(X)=min_J [k_J+dim X-dim(X intersect E'_J)].       (1)

Indeed for Y<=X the direct-sum rank formula uses sum_i min(k_i,dim pi_i Y)+dim X-dim Y. Choose J recording the terms k_i and bound the sum of the other projection dimensions below by dim Y-dim(Y intersect E'_J), giving the >= direction. For the reverse direction choose Y=X intersect E'_J and bound its rank by k_J. This proves (1).

The exact sequence of pi on E'_J gives dim L_J=sum_{i in J} dim U_i-dim U_J (with the complementary block convention). Consequently

    c_J=k_J-dim L_J=dim U_J-sum_{i in J, i<=t} nu(U_i) >= r(U_J).     (2)

The inequality without C is (AN); with C it follows from the rank bound r(U_J+C)<=r(U_J)+dim C because C is disjoint from the other images. Hence all c_J>=0, and the empty set has c=0. Substituting X=L in (1) shows r_0(L)=dim L, so the contraction by L is by an independent subspace. Identify E'/L with E via pi. For any W<=E, the exact sequences give

    dim pi^{-1}W=dim L+dim W,
    dim(pi^{-1}W intersect E'_J)=dim L_J+dim(W intersect U_J).

Using (1), the contraction's rank is

    r_{N_0/L}(W)=min_J [c_J+dim W-dim(W intersect U_J)].     (3)

Every term is at least r(W), by (2) and r(W)<=r(U_J)+dim W-dim(W intersect U_J). The empty J gives dim W; singleton J={i} gives exactly k_i+dim W-dim(W intersect U_i). Taking the rank-R truncation of (3) therefore yields precisely the assumed rank r(W), in both directions.

Uniform summands are universally summable: given a fixed representation of the partner, each abstract sum basis has a full-rank completion by a generic uniform block, because the kernel of the partner map on that basis injects into the uniform coordinate space. Each basis determinant is a nonzero polynomial in the variable block; their finite product is nonzero somewhere over a sufficiently large extension. No extra independent spaces can be added (direct-sum rank formula). Universal summability is closed under finite direct sums, restrictions, duals, contractions, and truncations as proved in Agent25 rank-two-obstruction-agent25.md, section 2. The truncation proof fixes a representation of an untruncated sum, and generically projects the truncated block so as to preserve all abstract bases; its determinant on each is nonzero by injectivity of the truncated block on the partner-map kernel. Thus (3) proves the representability and universal-sum assertions.

## Theorem B: explicit cotransversal presentation

Set n=dim E, t_*=n-R and choose any nondegenerate pairing to identify dual subspaces. By (AN) and monotonicity of nullity, sum_i nu(U_i)<=nu(sum U_i)<=t_*. Present the dual using nu(U_i) repeated forbidden slots U_i^perp for each i, and t_*-sum_i nu(U_i) copies of the zero subspace. Saaltink Theorem 15 identifies the rank of the presented transversal as the minimum over Y<=W of dim W-dim Y plus the number of slots not containing Y. Equivalently it is the minimum over subsets J of all slots of t_*-|J|+dim W-dim(W intersect intersection_{j in J} X_j). This equivalence follows by taking J={j:Y<=X_j} for one inequality and Y=W intersect intersection_J X_j for the other. Any subset containing a zero slot gives a term >=dim W. For other subsets it is optimal, for each selected type i, to use all nu(U_i) repetitions. Types of zero multiplicity may be ignored: their quota constraint is redundant as r(U_i)=dim U_i. Thus the rank is

    min(dim W, min_J [t_*-sum_{i in J} nu(U_i)+dim W-dim(W intersect U_J^perp)]).

For J empty the term is t_*. By the dimension identity dim(W^perp intersect U_J)=dim U_J-dim W+dim(W intersect U_J^perp), this is exactly

    dim W-R + min(R, dim W^perp, min_J [c_J+dim W^perp-dim(W^perp intersect U_J)]). Formula (3), truncated at R, shows this equals dim W-R+r(W^perp), the dual rank. In particular all these q-matroids are cotransversal, providing a second route via A20's mixed arbitrary/transversal theorem (and duality).

## Rank-two structural corollary

For a loopless rank-two q-matroid, let U_i be its distinct nonsingleton rank-one flats. Every dependent two-space lies in one, and independence of lines and of all remaining two-spaces determines the whole rank. Hence the rank formula in Theorem A holds: rank 0 at 0, rank 1 on nonzero spaces lying in a U_i or on a line, and rank 2 otherwise. The U_i are pairwise disjoint; for any |J|>=2 their span has rank 2. Consequently the condition (AN) is equivalent to the following purely dimension-theoretic criterion:

    sum_{i in J} dim U_i - dim(sum_{i in J} U_i) <= |J|-2, for every |J|>=2.      (4)

Then M and every direct sum with a representable partner are representable. This strictly extends the <=2-flats sufficiency of A25 beyond dimension four, allowing arbitrarily many overlapping flats. Example: in F_q^5 take planes <e1,e2>, <e3,e4>, <e1+e3,e5>. They are pairwise disjoint and the total relation dimension is one, so (4) holds although they are not independent blocks. More generally let e_i be independent private axes and v_i distinct lines of a complementary space; take U_i=<e_i,v_i>. Any subset J with at least two members has span dimension |J|+rank(span of v_i in J)>=|J|+2, so (4) holds for arbitrarily many slots. The rank function prescribed by the family is indeed a q-matroid: rank two, loopless, any pairwise disjoint family of proper nonsingleton rank-one flats defines such a rank function (submodularity reduces to two rank-one spaces; if their intersection is nonzero they lie in the same flat or are the same line). Alternatively the uniform contraction construction gives existence directly under (4).

In fact (4) is necessary and sufficient for cotransversality. Necessity follows directly from a rank-sized minimal presentation of the dual N=M^*, whose rank is t_*=n-2. Each U_i^perp is a cyclic flat of N (duality interchanges cyclic flats with orthogonal complements); this also follows from the dual rank formula, because U_i is a flat and each hyperplane in U_i has rank one. On any cyclic space Z the slot count f(Z) equals r_N(Z): in the rank-minimum formula a proper minimizer Y<Z would yield a hyperplane H between Y and Z with rank <=r_N(Z)-1, contradicting cyclicity. Therefore exactly t_*-r_N(U_i^perp)=dim U_i-1 slots contain U_i^perp. The slot sets for distinct i are disjoint, since U_i intersect U_j=0 implies U_i^perp+U_j^perp=E, and a rank-sized presentation has no slot E (its full transversal would have to avoid E). For any J their union consists of sum_i(dim U_i-1) slots containing U_J^perp. Hence r_N(U_J^perp)<=f(U_J^perp)<=t_*-sum_{i in J}(dim U_i-1). The dual rank formula gives r_N(U_J^perp)=t_* - nu(U_J), proving (AN). This necessity does not require the minimal presentation to be canonical; rank-sized existence is Saaltink Theorem 19. Sufficiency is Theorem B. Thus (4) gives an exact elementary recognition theorem for loopless rank-two cotransversal q-matroids in arbitrary dimension.

The condition is sufficient, not claimed necessary for universal summability. In dimension four with three planes it fails (relation dimension 2>1), consistently with A25's obstruction for two such summands. A20's recent companion direct-sums-and-field-bounds-agent20.md already proves mixed arbitrary/transversal direct sums; we do not claim priority for that result or Saaltink Conj.3/Fulcher Conj.4.8 (both externally resolved). More generally if T is universally summable and N representable on the same E, their q-matroid union is representable: identify E with the diagonal subspace of E direct sum E and restrict T direct sum N there; its rank formula is exactly min_{Y<=W}[r_T(Y)+r_N(Y)+dim W-dim Y]. Thus the above rank-only class also gives a same-ground-space union theorem, a direct consequence rather than a new independent original count.

Lean 4.36.0-rc2 companion ../sims/QMatroidEnvelope55.lean checks quotient_cost, quotient_term and rank_comparison, the exact integer equalities and inequality-witness structure of the contraction proof. The actual vector-space exact sequences and q-matroid rank formula are proved/referenced above, not claimed formalized. Priority relative to the general transversal recognition theorem and independent proof review remain pending.

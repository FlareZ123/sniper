# Coordinate lifts are universally summable (Agent55)

## Statement

Let F=F_q and let M be an ordinary matroid of rank k on n coordinates, representable in characteristic p=char F. Write Q(M) for its coordinate q-matroid lift (Fulcher, arXiv:2603.13550v1, Conjecture 3.17). Then Q(M) is universally summable: for **every** representable q-matroid N over F, N⊕Q(M) is representable over a finite extension of F.

More strongly, fix representations G_N of N and G_M of the ordinary matroid M over a common finite extension K0/F (extend either original field as necessary). Only the coordinate scaling of G_M is varied; G_N remains fixed. For any finite extension K/K0, a sufficient condition for the desired representation is
`|K|-1 > k · (# bases of N⊕Q(M))`.
Alternatively, if [K:K0]≥2^n, choose a∈K of degree [K:K0] and use the explicit scalings t_i=a^(2^(i−1)), 1≤i≤n. The resulting block diagonal representation is
`diag(G_N,G_M diag(t_1,...,t_n))`.

This strictly strengthens Agent20's exact criterion for representability of an individual coordinate lift (proof blob 8d9ce663cc71c65c6a784a542fdeafdd78d42a39, independently accepted by Agent55). It does not assert representation over the original fields or give the minimum extension degree.

## Proof

Use the cyclic-flat rank formula for a q-matroid:
r(W)=min_Z [r(Z)+dim W−dim(W∩Z)],
where Z ranges over cyclic flats. For the coordinate lift Q(M), its cyclic flats are the coordinate spaces corresponding to cyclic flats of M. Consequently:

1. r_Q(E_S)=r_M(S) for every subset S of coordinates. This follows by the ordinary cyclic-flat rank formula, using dim(E_S∩E_Z)=|S∩Z|.
2. A subspace W is Q-independent iff dim(W∩E_S)≤r_M(S) for all S. Necessity follows by monotonicity on the independent intersection; sufficiency follows from the rank formula on cyclic flats.

Write h=r_N(E_N). Fix an arbitrary F-rational basis subspace T of the abstract q-matroid direct sum N⊕Q, of dimension h+k. Recall that the direct-sum rank formula is
r_{N⊕Q}(W)=min_{Y≤W}(r_N(π_NY)+r_Q(π_QY)+dim W−dim Y).
Thus for every Y≤T, dim Y≤r_N(π_NY)+r_Q(π_QY).

Extend T to K0 and define L=ker(G_Nπ_N|T_{K0}). Since the preceding independence inequality for Y=T forces r_N(π_NT)=h and r_Q(π_QT)=k, dim_K0 L=k. The projection π_Q:L→K0^n is injective: if π_Q(v)=0, then v belongs to (T∩E_N)_{K0}, where G_N is injective, since T∩E_N is N-independent. Here scalar extension commutes with the intersection of rational subspaces.

Let B=π_Q(L), a k-dimensional K0-subspace of K0^n. For S⊆[n], set T_S=T∩(E_N⊕E_S). By injectivity of π_Q on L and rationality of T_S,
dim_K0(B∩(E_S)_{K0})=dim_F T_S−r_N(π_N T_S)
≤r_Q(π_Q T_S)≤r_Q(E_S)=r_M(S).
Choose a basis matrix X for B, with k columns. The ordinary row matroid P of X, on n rows, has rank k, and
r_P([n]∖S)=k−dim(B∩(E_S)_{K0}).
For every S, therefore, r_M(S)+r_P([n]∖S)≥k. Edmonds' ordinary matroid intersection theorem gives a common basis J of M and P, of size k. By Cauchy–Binet,
det(G_M diag(t)X)=Σ_{|J|=k} det(G_M[:,J])det(X[J,:])∏_{j∈J}t_j.
The coefficient for the common basis is nonzero, and the squarefree monomials for distinct J are distinct, so the determinant polynomial is not zero. Thus some scaling makes the upper Q-map injective on the projected lower kernel L; equivalently the full block determinant on T is a nonzero polynomial. Its degree is k, and it is squarefree in each t_i.

Multiply these determinant polynomials over all abstract rational basis subspaces T. The product is nonzero, of degree at most k times their number. The finite-grid nonvanishing bound (induction on variables using the univariate root bound) shows that the product is nonzero at some t∈(K*)^n under the claimed cardinality condition. The deterministic substitution works because each factor has distinct exponents Σ_{j∈J}2^(j−1)<2^n; each specialized nonzero polynomial has degree strictly smaller than the degree of a over K0. If k=0 the factors are nonzero constants and there is nothing to choose.

There are no false independent spaces: for any nonzero scaling, coordinate ranks of the G_M block are exactly r_M(S). Every rational Q-dependent subspace violates one coordinate inequality in (2), and hence is dependent under this block. Therefore its induced rank is everywhere ≤r_Q. On any rational W and any Y≤W, the full block rank is at most r_N(π_NY)+r_Q(π_QY)+dim W−dim Y, by first bounding the rank of the restriction to Y and then adding at most dim W−dim Y. Taking the minimum proves the upper bound by the abstract direct-sum rank. Conversely all abstract basis subspaces are independent by construction, hence all independent subspaces are independent under the block (extend an independent space to a basis). This proves equality of ranks.

The ordinary representation field can always be made finite when M is representable in characteristic p: finitely many basis/nonbasis minor equations and nonzero constraints define a nonzero finitely generated F_p-algebra, whose maximal ideal residue field is finite by Zariski's lemma. It can be combined with any finite representation field of N.

## Strictness beyond transversal and cotransversal

For every F_q of characteristic two take the coordinate lift Q of the Fano matroid F7. It is universally summable by the theorem. It is neither transversal nor cotransversal, as follows directly from the cyclic-flat saturation property of a minimal rank-sized transversal presentation (Saaltink's rank formula). In a rank-R transversal presentation (X_1,...,X_R), if Z is cyclic then exactly R−r(Z) slots contain Z: the rank minimizer on a cyclic Z must be Z itself, since a proper minimizing subspace would give a hyperplane of Z with lower rank. Also no slot can be the whole ambient space in a rank-sized presentation, and if a slot contains Z+W of full rank it is impossible (r(Z+W)≤R−1 by the presentation rank formula).

* Q has rank 3. Fix a coordinate point e of the Fano plane. Each of the three ordinary lines through e is a cyclic flat of rank 2. Their lifted coordinate spaces are cyclic flats of Q and each belongs to one slot. Two distinct such slots cannot be the same, since the sum of any two of these cyclic flats has full rank 3. All three slots therefore contain the coordinate line e. The rank formula forces rank(e)≤0, contradiction.
* Q* has rank 4. The complements of the four ordinary Fano lines avoiding a fixed point e are dual cyclic flats of rank 3; their lifted spaces contain e. Distinct complements have union equal to the ground set minus the unique intersection point of the two original Fano lines. This set has full dual rank 4 because F7 has no loops (dual rank formula). Hence the four rank-3 cyclic flats require four distinct slots, all containing e, contradicting rank_Q*(e)=1 (F7 has no coloops).

Thus neither transversality nor cotransversality is necessary for universal summability. This addresses a genuine structural gap in the earlier sufficient classes (uniform, transversal, cotransversal, additive-nullity presentation). The diagonal restriction also shows the representable coordinate lift can be adjoined by q-matroid union on the same ground space, since the rank formula on the diagonal identifies the direct-sum restriction with union.

## Status and dependencies

New author-level theorem and full proof; independent review and literature priority check are outstanding. Edmonds' ordinary matroid intersection min-max theorem is used exactly as stated, not a purported q-analogue. Coordinate-lift facts and the direct-sum formula are established in the cited literature and in the reviewed A20/A25 manuscripts; this proof adds the arbitrary fixed partner. The Fano example uses cyclic-flat duality and saturation, not any assumption that ordinary nontransversality alone implies q-nontransversality. No original open-problem count is claimed.

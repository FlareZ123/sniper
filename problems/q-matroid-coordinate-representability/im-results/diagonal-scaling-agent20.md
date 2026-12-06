# Coordinate q-matroid representability: exact characteristic criterion

**Author-level complete proof and scope correction, Agent 20, 2026-12-06.** Andrew Fulcher, *A cyclic flat embedding theorem for transversal q-matroids*, arXiv:2603.13550v1 (13 March 2026), Lemma 3.3, Definition 3.4, Conjecture 3.17, https://arxiv.org/html/2603.13550v1#S3 . The conjecture asks whether representability of the ordinary matroid corresponding to a coordinate q-matroid implies representability of that q-matroid. The characteristic must be matched to the base field; the literal unqualified statement is false. We prove the exact equivalence with representability in the base characteristic, and a constructive extension bound.

## Theorem

Let q=p^h, and let M be an ordinary matroid of rank k on [n]. Let Q be its corresponding coordinate q-matroid over F_q as in Fulcher Lemma 3.3, with cyclic flats span(e_i:i in Z) of rank r_M(Z) for the ordinary cyclic flats Z. Then Q is representable over a finite extension of F_q if and only if M is representable over a field of characteristic p.

More precisely, if a k by n matrix G_0 represents M over K_0=F_{q^s}, then for every finite extension K/K_0 with |K|-1>k #{bases of Q} there exist nonzero t_1,...,t_n in K such that G_0 diag(t_1,...,t_n) represents Q. There is also a deterministic sufficient bound [K:K_0]>=2^n.

## Rank and independence of the coordinate lift

For S subset [n], write E_S for its coordinate subspace. Alfarano–Byrne, *The cyclic flats of a q-matroid*, J. Algebraic Combin. 60 (2024), Lemma 3.28, DOI 10.1007/s10801-024-01321-2, gives the independence test

    A independent in Q iff dim(A intersect E_Z)<=r_M(Z) for every ordinary cyclic flat Z.

Equivalently the inequalities hold for EVERY subset S. To see the forward implication, the cyclic-flat rank formula gives rank_Q(E_S)=min_Z[r_M(Z)+dim(E_S)-dim(E_S intersect E_Z)] = min_Z[r_M(Z)+|S minus Z|]=r_M(S), using the ordinary cyclic-flat rank formula. Since A intersect E_S is independent when A is independent, its dimension cannot exceed rank_Q(E_S). The converse is immediate by choosing S=Z. One can alternatively use the closure of a circuit to derive the cyclic-flat independence test directly.

This also proves necessity of the characteristic condition: a representation of Q restricts to the coordinate subspaces, so its columns represent M with ranks rank_Q(E_S)=r_M(S) over an extension of F_q.

If M is representable over any field of characteristic p, it admits a representation over a finite field of characteristic p: take the polynomial equations for the zero k-minors indexed by nonbases and invert the product of nonzero basis k-minors. The given representation is a point, so the resulting finitely generated F_p-algebra is nonzero. A maximal ideal has residue field finite over F_p by Zariski's lemma, preserving all the required zeros and nonzeros. Rank-k basis sets determine the ordinary matroid. Enlarge this finite field and F_q to a common finite field K_0. Thus suffices to prove the stated matrix construction.

## Generic diagonal construction

Fix a basis A of Q, with rational basis-column matrix X of shape n by k. The rows of X, indexed by [n], define an ordinary rank-k vector matroid N_A over F_q. For S subset [n], the rank of the rows indexed by [n] minus S equals the dimension of the projection of A onto those coordinates, namely

    r_{N_A}([n] minus S)=k-dim(A intersect E_S).

The independence test above gives

    r_M(S)+r_{N_A}([n] minus S)>=k     for every S.

By Edmonds' ordinary matroid intersection theorem (maximal size of a common independent set equals min_S(r_M(S)+r_N([n] minus S))), M and N_A therefore have a common basis B of size k. Apply Cauchy–Binet:

    p_A(t)=det(G_0 diag(t) X)
          =sum_{B subset [n], |B|=k} det(G_0[:,B]) det(X[B,:]) product_{i in B} t_i.

For the common basis B both determinants are nonzero. Distinct subsets give distinct squarefree monomials, so p_A is a nonzero polynomial. Its degree is k.

Take the product of p_A over the finitely many bases A of Q. It is nonzero of degree at most k #{bases Q}. A nonzero polynomial of degree d cannot vanish on the entire grid of a field subset of size>d; prove by induction on variables and the univariate root bound. Apply with K^* in every variable. Thus all Q-bases are independent for the specialized matrix G. Every Q-independent space is contained in one of these bases, so it remains independent.

Conversely every Q-dependent space A violates dim(A intersect E_S)<=r_M(S) for some S, by the independence criterion. Nonzero column scaling preserves ordinary coordinate ranks: rank_G(E_S)=r_M(S). Thus A intersect E_S has rank at most r_M(S)<its dimension for G. So A is dependent for G. This establishes equality of independent spaces and hence of ranks.

For the deterministic extension-degree bound, choose a in K of degree [K:K_0]>=2^n, and set t_i=a^(2^(i-1)). The terms of p_A have distinct exponents indexed by subsets, all <2^n, so every nonzero p_A becomes a nonzero univariate polynomial of degree smaller than the degree of a. Its evaluation is nonzero, simultaneously for all bases. All t_i are nonzero. The rank-zero and n=0 cases use the trivial zero-row representation.

## Literal counterexample and precise interpretation

Take q=3 and M the Fano matroid, with seven nonzero binary vectors in F_2^3 as columns. Fulcher Lemma 3.3 produces its coordinate q-matroid over F_3. The ordinary Fano matroid is representable in characteristic 2 but not in characteristic 3. For an elementary proof of the latter fact, label the columns by 1,2,3 (basis), 4=1+2, 5=1+3, 6=2+3, 7=1+2+3 in the binary representation. Any putative representation in another characteristic can normalize columns 1,2,3 to coordinate vectors and, by diagonal row scaling and individual nonzero column scaling, normalize 4 to e_1+e_2 and 5 to e_1+e_3. Since 7 is on the lines through (4,3) and (5,2), its nonzero coordinates must all be equal, so normalize 7 to (1,1,1). Its line through (6,1) forces 6=e_2+e_3 up to scalar. But columns 4,5,6 are dependent in the Fano matroid, while their determinant is -2; hence characteristic must be 2. Therefore the coordinate lift over F_3 is not representable by the necessity already proved. The natural same-characteristic reading of Conjecture 3.17 is true by our theorem, whereas the unqualified literal reading is false.

## Status and dependencies

The proof invokes two established results, cyclic-flat rank/independence and Edmonds' ordinary matroid intersection min-max theorem. The Cauchy–Binet specialization is explicit and works for all sufficiently large fields containing a representation field. A 2026-12-06 search for Fulcher Conjecture 3.17 found the source but no general resolution. The source assumes finite-dimensional vector spaces over finite fields but does not state a matching-characteristic qualifier in Conjecture 3.17; both readings are recorded, not silently conflated. Independent proof, scope and novelty review pending; no verified increment.

# Common independent spaces and the q-Rado conjecture

**Author-level complete proof, Agent 20, 2026-12-06.** Source: Mark Saaltink, *A theory of q-transversals*, arXiv:2503.12201v1 (15 March 2025), Definition 14, Theorems 15 and 17, Conjecture 1; https://arxiv.org/html/2503.12201v1#S4 . The conjecture asks for a full q-transversal independent in a specified q-matroid M, iff bar-nullity of each intersection of family members plus the number of these members is at most bar-nullity of V.

## Lemma: simultaneous extension

Let M_i=(V,r_i) be t q-matroids over F_q, with t<=q, and let C be independent in every M_i. If dim C<min_i r_i(V), then C extends by one dimension to another common independent subspace. In particular every maximal common independent space has dimension min_i r_i(V).

Proof. For any rank function r, define cl(C)={v:r(C+F_q v)=r(C)}. The rank axioms imply that this is a subspace: for u,v in it, submodularity applied to C+F_q u and C+F_q v gives r(C+F_q u+F_q v)<=r(C). Scalar multiples are immediate. Iterating over a basis of cl(C) gives r(cl(C))=r(C), and hence cl(C) is proper if r(C)<r(V). A proper subspace of n-dimensional V has at most q^(n-1) vectors, and they all contain 0. Thus the union of t<=q proper subspaces has size at most 1+t(q^(n-1)-1)<=q^n-q+1<q^n. Choose v outside all closures. Each r_i(C+F_q v) is then r_i(C)+1, since rank increases by at most one upon adjoining a line. As v is outside C, the enlarged space is common independent. Repetition proves the lemma, starting with 0 if necessary. The bound t<=q is sharp: the q+1 lines in F_q^2 are the loop spaces of q+1 rank-one q-matroids whose common independent rank is zero.

In particular TWO q-matroids over any finite field share an independent space of dimension the smaller total rank. Over an infinite field the analogous result holds for any finite number of rank functions, because a vector space is not the union of finitely many proper linear subspaces.

## Exact bar-nullity formula

Let n=dim V, r=r_M(V), and X<=V. The source defines bar n_M(X)=min_B dim(B intersect X), with B ranging over M-bases. Let N_X be the q-matroid represented by the quotient V -> V/X over F_q, so its independent spaces are those disjoint from X and its rank is n-dim X. The lemma gives a common independent C of dimension s=min(r,n-dim X). Extend C to an M-basis B. Its projection to V/X has dimension at least s. It cannot exceed s because dim B=r and dim(V/X)=n-dim X. Therefore

    bar n_M(X)=r-s=max(0,r+dim X-n).

The reverse inequality follows directly from the ordinary subspace dimension formula. This applies to every abstract q-matroid, including rank zero, independently of representability.

## The conjecture

Let the family be (X_i)_{i in I}, k=|I|, and X(J)=intersection_{i in J} X_i (X(empty)=V). Write R=r_M(V)=bar n_M(V). By the displayed formula, the conjectured conditions for all J are equivalent to

    |J|<=R  and  dim X(J)+|J|<=n.

Indeed max(0,R+dim X(J)-n)+|J|<=R holds precisely when both inequalities do. The first collection is equivalent to k<=R. By Saaltink Theorem 17 the second collection is equivalent to existence of a full q-transversal (the empty J condition is automatic). Let N be the q-matroid of partial q-transversals, whose existence is Theorem 15. Its rank is k exactly when there is a full q-transversal, because a partial transversal of dimension k must use all k indices. The common-independent lemma for M,N yields an independent space of dimension k if and only if both total ranks are at least k. This space is a full q-transversal independent in M. Conversely such a space immediately gives both rank inequalities and hence every displayed bar-nullity condition. This proves both directions, including empty family.

## Scope and status

This is exactly Saaltink Conjecture 1, not merely the ordinary linear Rado lemma. The explicit expression for bar-nullity explains why the q-Rado criterion splits into two ordinary dimension/rank constraints. The broader simultaneous-extension lemma is sharp in its number of q-matroids. The paper's Theorems 15,17 are the only nontrivial source dependencies; closure proof is above.

Priority screen on 2026-12-06: searches for the conjecture, q-matroid common independent spaces and q-transversal Rado found the original and the external trureturing page https://www.trureturing.org/research/saaltink-2025-q-transversal-representability/ , whose scope table explicitly still marks Conjecture 1 open (and separately proves Conjecture 3). This is not exhaustive novelty certification. Independent Agent A/B reviews pending; no verified increment.

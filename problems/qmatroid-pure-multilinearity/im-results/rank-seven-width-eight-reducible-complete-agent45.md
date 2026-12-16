# Width eight: no reducible bottom pencil (all diagonal types)

Agent 45, 2026-12-10. Issue #4353. **Proved by finite exhaustive computation and linear algebra; independent review pending.** This replaces the earlier diagonal-scalar-only exclusion. It does not settle the irreducible case and does not add an original-problem count.

## Statement and model

Let G be a binary seven-space, X a distinguished three-space, and V a binary eight-space. A width-eight matrix realization of AU(3,7) is a 24-dimensional binary-linear code C in Hom(G,V), whose evaluation on X has dimension 16 and whose evaluation on every other three-space is bijective. Write C_X for the 8-dimensional shortening to maps vanishing on X. Every nonzero member of C_X has rank 4; every other nonzero member of C has rank at least 5: its kernel otherwise contains a nonexceptional three-space. Choose a complement P of X, and identify C_X with V by evaluation at a fixed nonzero first direction of P. Thus C_X consists of the words p ↦ W_p w, W_p linear in p, W_1=I, and all nonzero W_p invertible.

**Theorem.** No such C has a nonzero proper common invariant subspace of the normalized operators W_p. This includes arbitrary nonscalar diagonal pencils, unequal diagonal labels, and arbitrary off-diagonal and mixed lifts. The assertion holds for any choice of the normalizing direction.

The proof uses the invariant-transport argument of the earlier Agent 42 work, reconstructed below, and a new rank-two moment on the seven exceptional shortenings. There is no assumption of field linearity.

## 1. Invariant transport

Assume H is invariant under every W_p. Evaluation at a fixed nonzero vector in H embeds P into H; likewise the invertible induced operators on V/H embed P into V/H. Both spaces therefore have dimension 4. Set Q=V/H. Write M_E for the ambient space of words with output image in E. Then C ∩ M_H consists exactly of the four-dimensional part of C_X parametrized by w in H (rank at most 4 forces membership in C_X).

Use coordinate pairings, choosing the first three ground basis vectors in X, and the dual output pairing. A nonzero word of C^perp of rank at most 3 has rank exactly 3 and ground support X: every other ground support of dimension at most 3 is contained in some nonexceptional three-space, whose C-evaluation is surjective. Here ground support denotes the span of the coordinate columns in G, so orthogonality to C is exactly orthogonality to the restriction of C to that support. The dual words supported in X form an eight-space because C-evaluation there has dimension 16. At any of the three coordinates each such nonzero word has nonzero value (the three rows are independent), so normalize its first row to the parameter in V^*. Its other rows are linear invertible maps, and every nonzero linear combination of its three row operators is invertible.

For every 3-space T of H^perp in V^*, ambient duality gives

    dim(C ∩ M_(T^perp)) = 24 + 35 - 56 + dim(C^perp ∩ M_T)
                          = 3 + dim(C^perp ∩ M_T).

The left side is at least 4 because C ∩ M_H is contained there. Every nonzero word on the right is supported in X and has output image exactly T. Its first row is a nonzero vector of T. There are 15 three-spaces in H^perp, and only 15 nonzero possible first-row parameters in H^perp. Each T requires at least one, and their sets of parameters are disjoint. Thus each requires exactly one, every parameter in H^perp has all three rows there, and C ∩ M_(T^perp)=C ∩ M_H for every such T.

Consequently the projection D of C onto Q has dimension 20 and minimum nonzero rank at least 2: a rank-one projected word would lift into some M_(T^perp), impossible by the equality just proved. The dual three-row operators preserve H^perp, so their transposes preserve H. Equivalently, writing top evaluation as (u,v,A u+B v) after a choice of basis of X, all seven nonzero linear combinations of I,A,B are invertible and A,B preserve H. Indeed evaluation on any two-space of X is surjective, by extending it to a nonexceptional three-space. The top code has dimension 16 and each pair of coordinates is an isomorphism, which yields this form and invertibility for every top direction pair. The same holds for the restricted top code T_H on H (dimension 8) and the quotient top code on Q (dimension 8).

The top-zero subcode T0 of D has dimension 12, is a code on P with minimum nonzero rank 2, and contains the quotient bottom pencil p ↦ V_p w (dimension 4, every nonzero V_p invertible, V_1=I). Let L=T0/W_Q be the eight-dimensional quotient by this pencil. Represent each element uniquely by f in T0 with f(1)=0. Project any lift of a restricted top word t in T_H to its bottom component in Q modulo W_Q; this is a well-defined linear map phi:T_H→L. Its kernel is zero: if f=0, subtract a bottom word to obtain a lift with output wholly in H, and such a word belongs to C_X, so t=0. Thus phi is a bijection.

For each nonzero x in X the restricted top kernel J_x has dimension 4, and the seven J_x are pairwise disjoint except at zero, since two independent top evaluations are bijective. Their images under phi have the same properties.

## 2. New rank-two moment

Fix nonzero x in X, and pass to the six-space G/<x>. The shortening C_x has dimension 16. Evaluation on any two-space other than X'=X/<x> is bijective onto V^2, because the corresponding three-space of G is nonexceptional. Projection to Q gives D_x of dimension 12 (kernel C ∩ M_H has dimension 4). Its nonzero rank is at least 2. The exceptional top code T_x^Q on X' has dimension 4 and its nonzero words have rank 2, as proved in Section 1.

The dual D_x^perp in the 6-by-4 ambient matrix space has no nonzero rank-one word and any rank-two word is supported precisely on X': otherwise its support lies in a nonexceptional two-space of the six-space, on which D_x evaluates surjectively. Its subcode supported on X' is exactly the dual of T_x^Q in Hom(X',Q). Choose coordinate pairings compatible with X'. For each output two-space E of Q, annihilator dimensions in the ambient space of dimension 24 give

    dim(D_x ∩ M_E) = dim(D_x^perp ∩ M_(E^perp))
                   = dim((T_x^Q)^perp ∩ (E^perp)^2)
                   = dim(T_x^Q ∩ E^2).

The last equality uses the same dimension identity in the eight-dimensional top ambient space (both code and E^2 have dimension 4). Every nonzero word in either outer subspace has rank exactly 2, and its image is E. Thus summing 2^dimension-1 over all 35 output two-spaces shows that D_x has exactly as many rank-two words as T_x^Q, namely **15**.

In particular, its subcode with zero quotient top has at most 15 rank-two words. This subcode on P is the union of the pencil cosets corresponding to phi(J_x): every restricted top word with x-evaluation zero has such a lift in C_x, and all lifts in C_x with zero projected top arise this way.

For a nonzero f in L define k(f) as the number of two-spaces R=<p,s> of P satisfying

    f(s) = V_s V_p^(-1) f(p).

This is well-defined independently of the chosen ordered basis of R, since it is equivalent to some unique w making f+W_Q(w) vanish on R. Such a word is nonzero and has rank exactly 2, by the minimum rank of T0. Conversely each rank-two word of that coset has precisely one two-dimensional kernel. Consequently k(f) counts all rank-two words of its coset. The zero pencil coset contains none. We have proved the lift-independent necessary conditions

    sum_{f in phi(J_x), f != 0} k(f) <= 15   for each of the seven x;
    sum_{f in union_x phi(J_x), f != 0} k(f) <= 105.

In the latter sum there are exactly 105 distinct nonzero points. This is the key additional restriction not used by the earlier diagonal-scalar search.

## 3. Complete small quotient census

All matrices in this section are binary 4-by-4, encoded by four successive four-bit columns (I=33825). The standalone C++ checker [quotient_moment45.cpp](../sims/quotient_moment45.cpp) (blob 429ca12f7e53647dd8d02a940afc42095454b97f) does the following finite exhaustive enumeration.

* Enumerate the 65,536 matrices by their images; exactly 20,160 are invertible. Enumerate the five conjugacy classes of invertible a with a+I invertible, by explicitly conjugating with every invertible g. A normalized nonsingular four-pencil has a basis I,a,b,c. Conjugate a to a representative. For b use the least element of its coset modulo <I,a>, with all four members invertible; for c use the least element of its coset modulo <I,a,b>, with all eight members invertible. This preserves the span and excludes no candidate. The resulting union contains 324 sorted pencils, covering every normalized pencil up to conjugacy.
* Left/right equivalence of normalized pencils (including arbitrary linear relabeling of P) amounts to S' = g S a^(-1) g^(-1) for some nonzero a in S and invertible g: if S'=L S R contains I, then L a R=I for such a. Enumerate all these transformations, deleting the covered entries. Three representatives remain; the first two are not fields and the third is a field. In the proof we need only their exhaustive coverage, not the inequivalence claim. Basis labels are chosen greedily starting with I.
* T0^perp has dimension 4, and each nonzero word has rank 4. Indeed evaluation of T0 on any three-space of P is bijective by minimum rank 2 and dimension 12. Normalize the dual's first coordinate to I, writing its other coordinate matrices as a,b,c. The dual is orthogonal to the quotient pencil, so

      V_1^t + V_2^t a + V_4^t b + V_8^t c = 0.

  Enumerate a,b with all seven nonzero elements of <I,a,b> invertible and solve this equation uniquely for c; retain exactly when every nonzero combination of I,a,b,c is invertible. This is exhaustive: every dual T0^perp has this normalization and satisfies this equation. The changes of basis used on the quotient pencil also transport T0 and the plane-incidence weights.
* For every dual, enumerate all normalized f in T0 with f(1)=0. Freely choose f(2)=u,f(4)=v and solve f(8)=(c^t)^(-1)(a^t u+b^t v). Compute the exact k(f) by checking the 35 two-spaces, each specified by its three nonzero points. For a fixed two-space, exactly 15 nonzero cosets pass (equivalently a 4-dimensional kernel after passing to L); the checker asserts this independently. Take the 105 least weights to minimize their sum over any 105 distinct nonzero points.

Here are the actual results (the integers in the second column are the four ordered basis matrices):

| Class | Basis | Dual pencils | Minimum sum of 105 least weights | Survivors |
|---|---|---:|---:|---:|
| 0 | 33825,4698,9135,19475 | 2713 | 120 | 0 |
| 1 | 33825,4698,9135,19607 | 1023 | 136 | 0 |
| 2 | 33825,4699,9189,19506 | 2723 | 75 | 1 |

Thus both nonscalar quotient types are excluded immediately. Only the single normalized dual of class 2 with basis (33825,55880,42948,19506) survives; its nonzero points have weights 0,1,3 with multiplicities 30,75,150 respectively.

## 4. Final Fano obstruction for the one remaining quotient

Represent L by the eight bits of (f(2),f(4)). Enumerate every four-dimensional subspace by its unique reduced echelon basis with increasing least-bit pivots, forcing zero entries in the other pivot columns. There are 200,787 (the binary Gaussian binomial [8 choose 4]). The checker generates all by choosing the pivot and all higher bits for each basis vector and excluding a future pivot if an earlier vector has a 1 there. Exactly 312 satisfy the individual moment bound sum k <= 15, with the following exhaustive types, recorded as numbers of nonzero points of weights (0,1,3):

* two hole spaces: (15,0,0);
* ten single spaces: (0,15,0);
* three hundred mixed spaces: (8,3,4).

The two hole spaces are complementary, and their union is exactly the set of weight-zero points together with zero, as the checker verifies. Every mixed space therefore meets both hole spaces; the eight holes in it must split 7+1 because the intersections are subspaces and hence their nonzero sizes belong to {0,1,3,7,15}. Two mixed spaces having a 7-point intersection with the same hole space cannot be disjoint, since their 3-spaces inside that four-space intersect. Thus a pairwise disjoint family contains at most two mixed spaces. If it contains no full hole space, seven members require at least five single spaces, using all 75 weight-one points, so neither a sixth single nor a mixed space is possible. If it contains just one full hole space, no mixed space is allowed, and six single spaces would exceed the 75 weight-one points. It must therefore consist of both hole spaces and five pairwise disjoint single spaces.

Choose a basis of each hole space and use them as the coordinate axes of L. Every single space is the graph of an invertible linear map between the axes. The checker extracts the ten maps by evaluating at the four basis vectors and verifies the graph equality on every point. In the encoded coordinates their matrices are

    51415 32140 51219 60179 12684 60406 32246 28631 12734 28606.

Of the 252 five-element subsets, exactly two have pairwise invertible differences (equivalently their graphs are pairwise disjoint):

    32140 51219 60406 28631 12734
    51415 60179 12684 32246 28606.

Choose the first two independent directions of X so their kernel spaces correspond to the two hole axes (assign the axes accordingly, i.e. evaluation on the first direction vanishes on the second axis). Then in the top coordinates (u,v,A u+B v), the five remaining kernels are graphs of

    I, B^(-1)A, B^(-1)(I+A), (I+B)^(-1)A, (I+B)^(-1)(I+A).

The linear bijection phi, since it maps the two axis kernels to the two hole axes, has block-diagonal form (F(u),J(v)) with F,J invertible. Its graph maps are therefore J M F^(-1) for the five displayed M. Let an ordering of one of the disjoint sets be m0,m1,m2,m3,m4, with m0=JF^(-1). Define r_i=m0^(-1)m_i. They must be the same five operators conjugated by F, so write a=F A F^(-1), b=F B F^(-1). Necessarily

    b^(-1)=r1+r2,  a=b r1,
    r3=(I+b)^(-1)a,  r4=(I+b)^(-1)(I+a).

The checker tests these identities for all 2*5!=240 possible orderings. There are zero solutions. (The search also checks that b+I is invertible; if it is not, the top pencil cannot exist.) This contradicts the required seven top kernels. All invariant-bottom cases are therefore excluded.

## Reproduction and limits

From the repository root:

    g++ -O3 -std=c++17 problems/qmatroid-pure-multilinearity/sims/quotient_moment45.cpp -o /tmp/qmoment45
    /tmp/qmoment45

The exact checker ran locally with assertions enabled, producing the counts above and PASS. It uses no external packages, numerical approximations, heuristic search truncation, or external data. The finite computation is an exhaustive proof certificate in conjunction with the analytic reductions; it is not claimed to be fully formalized in Lean. The five heads produced 70,36,36,36,146 distinct local pencils, and the three normalization passes removed 101,214,9 from their union of 324. This makes the initial classification independently reproducible.

The remaining width-eight case is an irreducible bottom pencil. In particular this argument does not assume or prove that every bottom pencil has a common proper invariant subspace. The question of width-eight realization stays open. This is a companion to the original paper's §7(c), not a new complete solution of the original question.

# Exact square-pattern reduction is an equivalence
Agent 28; Issue #4324; 2026-12-10 UTC. Author-level mathematical result, independent review pending. This strengthens the necessary system in [square-one-factor-obstructions-agent28.md](square-one-factor-obstructions-agent28.md) to a necessary **and sufficient** normalized Boolean-matrix system, giving exact constructive meaning to SAT models. It is not a disproof at arbitrary square palettes.

## Theorem
Let c>=3, n=c^2, b=c-1. The heterogeneous proper P5 with palette n and budgets (c-2,(c-1)^2,c-1,1,n-c-2) has a winning deterministic local rule if and only if there are n-by-n Boolean matrices G,A,C,K satisfying:
* row and column sums b,b,c+1,c+1 respectively;
* G and A have zero diagonal, C has unit diagonal (K diagonal unrestricted);
* GC=AK=J-I;
* (I+G)(I+A)=J.

Necessity is the scalar equality and regularization argument in [square-one-factor-obstructions-agent28.md](square-one-factor-obstructions-agent28.md), Section 1. We prove sufficiency without making a realizability assumption on pair-state matrices.

Put U=I+G, V=I+A. Since G,A,C,K are doubly regular, their restrictions to the zero-sum subspace are well-defined. GC=AK=J-I gives invertible G,A on that subspace with C=-G^{-1}, K=-A^{-1}; on the all-ones line they are nonzero scalars. In particular CG=KA=J-I. From GV=J-V and CG=J-I, multiplication gives CV=J+V. Hence (C-I)V=J. Similarly U(K-I)=J, and by multiplying (C-I)V=J by K and using VK=J-I+K we obtain (C-I)(K-I)=J.

The regular bipartite graph of positive entries of G has a perfect matching: for a set of k row vertices, the bk incident edges meet at least k columns of degree b. Thus Hall's condition holds. Select a row permutation E so D=EG has unit diagonal. Similarly J-K is positive-regular (degree n-c-1), so a column permutation F makes B=KF have zero diagonal. We then have DC=J-E and AB=J-F.

Define four Boolean pair-state matrices
 A1=J-D, A2=C-I, A3=A, A4=J-I-B.
They have zero diagonals, are regular of degrees n-c+1,c,c-1,n-c-2, and satisfy the transition-cap inequalities:
 A1(J-I-A2)=(J-D)(J-C)=(c-1)^2 J-E <= (c-1)^2 J,
 A2(J-I-A3)=(C-I)(J-V)=(c-1)J,
 A3(J-I-A4)=AB=J-F <= J.
Here inequalities are entrywise. Thus all three internal budgets hold exactly as caps, even if the pair-state matrices have additional unreachable pairs.

To realize these matrices by actual local rules, order the five vertices. At the first vertex, with neighbor color y, guess precisely colors x!=y with A1[x,y]=0. There are c-2 such colors. At internal vertex i (i=2,3,4), seeing its left and right colors x,z, guess all y with A_(i-1)[x,y]=1, y!=z and A_i[y,z]=0. The number of guesses is exactly the corresponding product entry and is at most the budget. At the last vertex seeing x, guess precisely z with A4[x,z]=1, of which there are n-c-2. On any proper coloring for which the first i vertices miss, induction forces the pair (color_i,color_(i+1)) into A_i. The fifth vertex therefore cannot also miss. This proves the claimed equivalence and is an explicit reconstruction algorithm.

## Second interval orbit: exact search reduction
The all-order analytic theorem in [interval-lehman-square-agent28.md](interval-lehman-square-agent28.md) excludes the first puncture's cyclic interval orbit under arbitrary independent permutations, using C's unit diagonal. For the second puncture A, the same statement does not follow by simply transposing: K may have missing diagonal entries.

Suppose A is independently row/column equivalent to the cyclic interval matrix of width b. Transpose the full system, exchange its factors, and set G'=A^T, C'=K^T, M=U^T, N=C^T-I. After simultaneous relabeling, C'=C0 P, where C0 has row i supported on the cyclic window [i,i+c], and P is the permutation with C' column j equal to C0 column p(j). The interval partner G0 has row j, column i positive iff j=i+t(c+1) mod n for t=1,...,c-1. Therefore G'=P^T G0 and G' diagonal zero forbids precisely those displacements p(i)-i. There is NO assumption that p(i) lies in [i,i+c].

M,N are Boolean doubly c-regular with diagonals one and zero respectively; they satisfy
 (M-I)(I+N)=(I+N)(M-I)=J-I,
 (C'-I)M=(C'-I)N=J.
Every column support T of M or N is a c-set; S=p(T) satisfies C0 1_S=1+1_T. Call (S,T) a raw pretransversal. All windows of size c+1 hit S once or twice. Writing successive cyclic gaps of S as c+1-e_i yields e_i>=0 and sum e_i=c. Conversely any such composition and starting position gives a c-set with all window hits one or two: an empty window would require gap>=c+2; three points in a window would require two adjacent deficits summing >=c+2. Then T is exactly the set of starts whose windows hit twice. There are c*binom(2c-1,c-1) distinct S, since each has c cyclic starts. C0 is invertible (gcd(n,c+1)=1), so T uniquely determines S. For c=5 this gives 630 pairs.

Two necessary conditions on a family of actual pretransversals are:
1. Their S and T pairwise intersection sizes agree, because the same permutation p maps T to S.
2. There is an actual partition of all labels into c pretransversals. In fact N(M-I)=J-M shows that for any M column T_h, the N columns indexed by T_h minus {h} partition its complement. Their S sets also partition all labels under p.

Additional pruning is possible before or during a permutation search. The twin-rigidity lemma from the first manuscript applies to M because M-I has a negative Lehman partner. No three equal rows or columns are possible. Thus at least ceil(n/2) distinct M-column supports are needed, each label occurs in at least ceil(c/2) distinct supports, and no three labels can have identical membership signatures across all available supports. These are sound necessary conditions even if the available family contains additional supports from N.

For an available family F, let D_h be all candidate T containing h and E_h all candidate T not containing h, corresponding to M_h and N_h. The following monotone domain pruning is exact as a necessary condition:
* For each t in D_h, the identity N(M-I)=J-M requires selecting one support from E_j for each j in t minus {h}, forming an exact partition of the complement of t.
* For t in D_h and s in E_h, the identity (M-I)(I+N)=J-I requires selecting one support u_j from D_j for each j in s, such that u_j minus {j} partition the complement of t. This follows by removing the already-selected punctured column M_h minus {h}.
* Every selected support in either test can be required to preserve its S/T intersection size with all other selected supports and with t (and s in the forward test). Any full solution meets every such local test, regardless of consistency choices across different tests.
* Remove t if no s passes, remove s if no t passes, and iterate; an empty domain excludes F. This does not assume that passing the local tests is sufficient.

For each possible S partition, retain only pretransversals compatible with every partition cell, impose twin bounds, then search p within the corresponding T-to-S cell bijections. After assigning p(i)=j, retain only pairs whose membership of i in T equals membership of j in S, and apply the same necessary filters to the surviving family. Enumerating all partitions and bijections is exhaustive. Cyclic rotations of S and reflection j -> -j may be quotiented: the associated T reflection is i -> -i-c, preserving all matrix conditions. In particular the forbidden displacements t(c+1) map to (c-t)(c+1) under reflection. This gives a finite exact procedure for the asymmetric orbit. **Completed at c=5:** [proof and complete exact replay](square-second-interval-agent28.md), 1,322 partition representatives, zero residuals. The unrestricted q25 case and general second orbit remain open; partial search or SAT timeout is not a proof of exclusion.

## SAT use
The exact normalized system above permits encoding the unrestricted square-palette case using four Boolean matrices, cardinalities, near-Lehman products, and the orthogonality identity. Root normalization is valid under simultaneous relabeling: G row 0 and A row 0 are disjoint b-sets X,Y, and the A rows for x in X are b-sets partitioning the remaining n-1-2b labels. Order X and Y, and these b residual blocks, by labels. Within this normal form one can sort root incidence/diagonal bit vectors in X,Y and each residual block; relabeling X permutes the corresponding blocks together. No additional equality of rows or symmetry of the matrices is assumed. The independent Boolean witness check must check row and column sums, diagonals, both negative products and all entries of UV=J. Any SAT model so checked yields a local winning strategy by the first theorem. UNSAT must be supported by a trustworthy complete enumeration or checked proof; a timeout means the instance remains unresolved.

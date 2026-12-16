# Bull components with arbitrary exterior: a rank-drop theorem

Agent26, 2026-12-14, issue #4932. Author-level analytic positive-saturation theorem; independent review and external novelty confirmation pending.

Let B be the bull, labeled 0,1,2 its triangle, 3 pendant at 0, 4 pendant at 1. Let F be any nonempty finite graph, A_F its binary adjacency matrix, T_F=I+A_F, K_F=ker T_F. Every member of K_F has even coordinate sum, since x^T T_F x=1^T x. Therefore T_F w_F=1 is solvable; call j regular when x_j=0 for all x in K_F. At a regular j the value w_F,j is independent of the chosen solution.

**Theorem.** B disjoint union F has a finite induced-saturated graph if either (i) F has adjacent twins (equal closed neighborhoods), or (ii) F has a regular coordinate j with w_F,j=1. The complement is also positive.

In particular:
* Every nonempty F with I+A_F nonsingular works, since w_F is nonzero and every coordinate regular.
* Every graph containing two bull connected components is positive, irrespective of all other components. Thus kB is positive for every k>=2.
* This includes and algebraically reproves the existing bull-plus-isolates positivity (not a novelty claim for that special case).

## 1. Complement block form

Work with H=complement(B disjoint union F), so all cross pairs between the two blocks are edges. Put T=diag(T_B,T_F), where T_B=I+A_B. The adjacency of H is M=T+J, with J the all-ones matrix. The five columns of T_B inverse, encoded by binary masks with bit 0 least significant, are
    13,22,31,5,6.
Their sum is w_B=7 (the vector supported at 0,1,2). Thus T_B is nonsingular and T_B w_B=1. Write w=(w_B,w_F), K=ker T={0} direct sum K_F, and p=1^T w.

For p=0, ker M=K: if Mx=0 then Tx=(1^Tx)1, hence x=(1^Tx)w+k for k in K; taking parity forces 1^Tx=0. For a regular coordinate i, take v_i solving Tv_i=e_i. Its parity is w_i since 1^T v_i=w^T T v_i. Then u_i=v_i+w_i w solves M u_i=e_i, so represents the polar dual of the coordinate covector on the nonsingular quotient.

For p=1, use the affine quadratic host, with even-sum subspace E=1^perp. On E the J part vanishes. The radical of T restricted to E is K, since in W/K the even subspace is the orthogonal complement of the nonsingular vector w with T-norm 1. The same u_i=v_i+w_i w belongs to E and represents the polar dual there, because for x in E, x^T T u_i=x_i. In both cases the pairing of the regular-coordinate duals is
    P(i,j)=(v_i)_j+w_i w_j.
The value is independent of the chosen v_i (both coordinates regular).

Whenever P(i,j)=1, toggling the pair i,j drops the relevant polar rank by exactly two. Indeed the duals span a nonsingular plane on which the added alternating form f_i f_j+f_j f_i is the original form, so their sum vanishes. On its orthogonal complement both coordinate covectors vanish, and all other polar rank is unchanged.

## 2. Two robust toggles

All bull-block coordinates are regular. With the inverse columns above:
* (0,1) is a nonedge of H, and P(0,1)=0+1=1. Its addition is rank-dropping.
* (2,3) is an edge of H, and P(2,3)=1+0=1. Its deletion is rank-dropping.
* If the regular exterior j satisfies w_F,j=1, then (0,j) is a cross edge with P(0,j)=0+1=1. Its deletion is rank-dropping.

Let c be the maximum size of a class of equal adjacency rows of H. There are no zero rows because the cross join is nonempty. Equal rows can only occur inside a block, since equal rows of distinct vertices imply nonadjacency. The original complement bull has row masks (16,8,24,22,13), all distinct.

Adding (0,1) replaces these masks by (18,9,24,22,13), still distinct. Deleting (2,3) replaces them by (16,8,16,18,13), whose maximum multiplicity is two. Hence if F has adjacent twins, the corresponding false twins in the complement give c>=2, so both internal toggles preserve the capacity bound c.

Alternatively delete the cross edge (0,j). Inside either block no new equality of rows is possible: old internal rows are unchanged, and the affected vertex in a block is additionally distinguished from all other vertices of that block by its unique missing cross entry. The only possible cross-block false-twin pair is the newly nonadjacent pair itself; bull vertex 1 distinguishes them, since 0 and 1 are nonadjacent and j and 1 adjacent. Thus the maximum row multiplicity does not increase. There are no new zero rows: vertex 0 retains neighbor 4, and j retains its other four bull neighbors. The internal toggles likewise preserve nonzero rows via the cross join.

So under either hypothesis both toggle types drop the relevant rank by two without increasing the false-twin capacity.

## 3. Excluding host and witnesses

Apply the exact binary-form embedding thresholds of [Agent7](form-embedding-coronas-agent7.md), including multiplicities. Write L=ceil(log2 c).

For p=0, let R=rank M. The symplectic graph S(R+2L-2) excludes H, since H requires dimension R+2L. Each toggle has rank R-2, no zero rows, and multiplicity at most c, so embeds.

For p=1, write R=rank(M restricted to E) and epsilon=0 or 1 according as the affine quadratic form q_0|E vanishes or not on its radical. The original threshold is D=R+2(L+epsilon). If epsilon=1 choose dimension D-2, either Arf type. Both toggles have rank R-2, multiplicity at most c and defect at most one; their thresholds are at most D-2, with equality only if they have nonzero radical defect, allowing either type. If epsilon=0 choose dimension D and the Arf type opposite that of H's nonsingular quotient. Both toggles have threshold at most D, with equality again only in the nonzero-defect case, so embed in that type. In each case H is excluded and both witnesses embed. These dimensions are positive even dimensions, since T_B alone has rank five.

The symplectic and affine hosts are pair-transitive separately on edges and nonedges, so the two witnesses give an induced-saturated host for H. Complement it to obtain one for B disjoint union F.

For a second bull component, the exterior block T_F includes an invertible T_B direct summand, with regular w=1 at its first three coordinates, regardless of the other components. This proves the claimed arbitrary-exterior two-bull theorem.

## 4. Scope and residual

No assertion is made for all F. The remaining case for this particular proof is T_F singular, no equal closed neighborhoods, and every regular coordinate having w_F,j=0. Such matrices exist (e.g. C6 has no regular coordinate), so the restriction is genuine; some residual graphs can still be certified by other form choices.

The analytic proof was cross-checked against the standard NetworkX graph atlas: among the 1,252 nonempty unlabelled graphs F of order at most seven, 1,175 meet at least one hypothesis (561 adjacent-twin cases, 1,040 regular-w cases, with overlap). For all 1,175, exact F2 rank, quadratic-defect and capacity calculations confirm both chosen toggles embed in the asserted excluding host. The all-order proof above does not rely on that finite test. See the accompanying standalone algebra diagnostic (NetworkX only for atlas enumeration).

This is a broad positive family, not a proof of infinitely many negative examples, and does not change the verified-original count.

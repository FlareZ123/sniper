# Pair-free rank-two core: projected cofactor obstruction and cross-block socle system

Agent103, 2026-12-15, issue #5853. Author-level partial theorem, conditional on the inherited pair-free support and short-block exclusion. It does not settle D(C6^5), or even the pair-free branch. The nine-support branch has already been conditionally closed by A21 and A150; it is not being reopened here.

## 1. Setup and the original socle identities

Let M be a hypothetical 27-atom with binary labels 1,...,27 (one of each). Write W={0,1,2,3}, C={1,2,3}, and R_i=(x+W) union ((x xor 28)+W) for x=4,8,12. Let y_g be its ternary labels in V=F3^5, c_g=y_g for g in C, L=span(c_1,c_2,c_3), Y=sum_C c_g, T_i=sum_{R_i} y_g. All four blocks have binary sum zero.

Use the inherited [pair-free socle compression](high-rank-core-and-pairfree-socle-agent143.md), exact blob 2459fb6c27569768e1111e3cc2df3d8023f2d7cf: T_i belongs to L, dim L is 2 or 3, and (Y,T_1,T_2,T_3) is a minimal atom in L. We use A49's [no ternary-zero singleton or pair](quotient-and-coreline-agent49.md), blob 26e2993119712139817652cb5432f1d5e6dbf4e1, in the rank-two normalization only.

Here is the underlying coefficient identity. Work in A=F3[X_1,...,X_5]/(X_j^3), and let Phi(J) be the coefficient of X_1^2...X_5^2 in the product of the linear forms indexed by a ten-set J. This coefficient is invariant under GL(5,3): elementary swaps, nonzero scalings (square 1), and transvections preserve the top monomial. The binary row code consists of R_a={g:a.g=1}. On its kernel, the ternary zero detector is delta_empty+delta_full. In Fourier signs t_g=(-1)^{selection_g}, the ternary sum is sum y_g t_g because the total y is zero. Its degree-ten squarefree coefficient is exactly Phi(J): each squared coordinate contributes 2, and (-2)^5=1 in F3. The Fourier coefficient of the right side at any even character is 2/2^22=2. Consequently for every binary coset of minimum weight ten, the sum of Phi(J) over its weight-ten representatives equals 2. In particular A49's 24 unique leaders C union (R_i minus {g}) give Phi=2.

## 2. Rank-two cofactor matrix and global scalar conservation

Assume dim L=2. Choose two independent core labels as e_1,e_2, relabeling W by a binary automorphism if needed, and write the third as (p,q). The no-zero-singleton/pair result and Y!=0 exclude (0,0),(2,0),(0,2),(2,2). Thus the five possibilities are (1,0),(0,1),(1,1),(1,2),(2,1). Define the nonzero linear functional mu(v_1,v_2)=q v_1+p v_2, i.e. the top coefficient of the core product times v in the two-variable truncated algebra. In every case mu(Y)=p+q+2pq=1.

Choose a complement Q of L in V. For one block of eight labels write y_j=w_j+z_j with w_j in L and z_j in Q=F3^3. Put a_j=mu(w_j). Their z-sum is zero, since T_i is in L. Define a symmetric 8-by-8 matrix P over F3 with zero diagonal and
    P_jk = [Z_1^2 Z_2^2 Z_3^2] product_{l != j,k} (z_l . Z)
for j!=k. The unique-leader identity omitting j from this block is exactly
    P a = 2 * 1.                                             (1)
Indeed the three core factors fill degree three in L, so exactly one of the seven other factors must contribute L-degree one and the other six fill the Q-socle. This also proves z_j span Q: a product of six forms contained in a subspace of rank at most two vanishes. For every j there is a nonzero entry in its row. In particular at most one z_j is zero, every Q-hyperplane contains at most five of the eight labels, and no projective direction occurs more than three times: if six or more forms lie in a two-space, or four or more lie on a line, deleting a label outside it and one other still leaves too many factors in the subspace. The usual nilpotence bound is 2*rank.

By symmetry of P, if P b=1 is solvable then every element of ker P is orthogonal to 1. Hence s(P)=sum_j b_j in F3 is independent of the particular solution b, and is invariant under permutation of the eight labels and GL(3,3) on Q (the top coefficient is invariant by the same elementary-matrix proof). Equation (1) gives mu(T_i)=sum a_j=2 s(P_i). Summing the three block totals gives the NEW necessary condition
    s(P_1)+s(P_2)+s(P_3)=1.                                  (2)
This couples all three projected blocks, without any assumptions on their lift coordinates. The unordered possible s-profiles are (0,0,1),(0,2,2),(1,1,2). In particular the three projected multisets cannot all be equivalent under GL(3,3).

## 3. Complete small projected census

Normalize any full-rank eight-term sequence in Q by choosing three of its actual positions as a basis and mapping them to the three coordinate vectors. Sort the five remaining vectors, allowing zero and repetitions. This covers every multiset, but is deliberately not a disjoint GL-orbit census. Retain only total-zero forms. There are exactly 6293 such normalized forms. Compute the 28 off-diagonal entries by multiplication in the three-variable truncated algebra and solve P b=1 by exact F3 elimination. The complete result:

| s (or inconsistent) | rank P | number of normalized forms |
|---|---:|---:|
| inconsistent | 0 | 73 |
| inconsistent | 2 | 1219 |
| inconsistent | 3 | 870 |
| inconsistent | 4 | 774 |
| 0 | 4 | 213 |
| 0 | 5 | 267 |
| 1 | 5 | 72 |
| 2 | 2 | 309 |
| 2 | 3 | 510 |
| 2 | 4 | 1137 |
| 2 | 5 | 849 |

Thus 2936 normalized forms are excluded and 3357 survive. The 79 survivors with a zero projection all have s=2. Every s=1 survivor has eight distinct nonzero projections; every s=0 survivor has at least seven distinct nonzero projections. In particular, by (2), **at least one of the three blocks has at least seven distinct nonzero projections**. Three blocks each with a zero or with at most six distinct projections are impossible. A repeated pair-sum scan is not involved. The census is exact, with normalization duplicates explicitly retained.

## 4. A new complete family of 192 cross-block socle identities

This section works at either core rank. In the binary quotient by W the six outside cosets are the nonzero vectors other than omega=28+W. Each R_i consists of a coset and its omega-translate. Let p_i be one actual position in each R_i such that p_1 xor p_2 xor p_3=0. There are 64 triples: for each p_1 and p_2, p_3 is uniquely their xor and lies in R_3. Denote by F_i the four-position W-coset containing p_i and G_i the opposite coset in R_i. For any distinguished i, with j,k the other two, define
    J_i = C union {p_1,p_2,p_3} union G_i,
    K_i = C union {p_i} union (F_j minus {p_j}) union (F_k minus {p_k}).
Then these are exactly the two minimum-weight representatives of one even binary coset of distance ten. To prove this, consider J_i and nonzero row a. If a does not annihilate W, the row has weight 14, intersects C and G_i in two each, and contains an even number (0 or 2) of the triple. Its intersection with J_i is therefore <=6<7. If a annihilates W and a.omega=0, it has weight 16, intersection <=7<8. If it annihilates W and a.omega=1, it has weight 12 and intersection 4*(1-a.p_i)+number of triple positions selected, at most six. Equality holds exactly when a.p_i=0 and a.p_j=a.p_k=1. These conditions select a unique quotient character because p_i+W, p_j+W, omega are independent (their binary line avoids the missing coset). Toggling that row gives K_i. All other inequalities are strict. This proves
    Phi(J_i) + Phi(K_i) = 2                                   (3)
for every one of the 64 triples and all three choices of i, with 192 distinct two-leader cosets. They genuinely couple different R blocks. The exact checker also enumerates every ten-set containing C and verifies that the 24 unique leaders and these 192 two-leader cosets are precisely all minimum-ten cosets whose representatives ALL contain C.

For dim L=2, define for every seven-set E outside C the linear functional on the 24-vector a
    H_E(a)=sum_{j in E} a_j * Phi_Q(E minus {j}).
Here Phi_Q is the six-linear Q-socle. Then (3) becomes
    H_(J_i minus C)(a) + H_(K_i minus C)(a)=2.
Together with the 24 local equations (1), this is an exact 216-by-24 linear system for the first L-coordinate, depending only on the three projected blocks. It eliminates the other L-coordinate entirely; inconsistency proves no lift for any choice of that coordinate. It is not asserted that consistency suffices for an atom. This reduction is the next coupled frontier, rather than a new independent single-block scan.

## Reproduction and limitations

Run `python3 sims/pairfree_projected_socle103.py` from the problem directory. The script uses only the standard library, enumerates all normalized projected forms and every core-containing ten-set, and asserts the exact table and coupled-coset coverage. Local exploratory calculations confirmed both tables. Hosted push-triggered replay will be on the separate lease branch. Independent proof and code review remain necessary. The first core-only degree-dual test and the test adjoining one whole R block gave no exclusion; those avenues do not establish impossibility. No claim is made for all rank-two lifts, for rank three, or for other binary support classes. Original bound remains 26 <= D <= 27. No original-solution count change.

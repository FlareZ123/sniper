# Cube-class exclusions for common septics (Agent 76)

Let four pairwise-coprime homogeneous septics A_i over C be jointly projectively basepoint-free, and suppose sum L_i A_i^3=0 with all L_i nonzero quartics. By the additive Jacobian theorem the coefficients are primitive (gcd 1). Write L_i=M_i^3 N_i, with N_i cubefree of degree 1 or 4 and M_i linear or constant. Equal cube classes in C(P^2)^*/C(P^2)^{*3} mean equal cubefree exponent vectors. We exclude two disjoint equal-class pairs and three equal-class coefficients.

## Two equal-class pairs

Suppose L_1,L_2 have common cubefree C and L_3,L_4 common cubefree D (constants absorbed in cube parts). Write m_1=deg M_1=deg M_2, m_2=deg M_3=deg M_4, m=m_1+m_2, each m_i=0 or 1. Set B_i=M_i A_i and let H,K be the gcds of B_1,B_2 and B_3,B_4, with degrees h<=2m_1,k<=2m_2. Divide to coprime pairs U_1,U_2 and V_1,V_2 of degrees n_1=7+m_1-h and n_2=7+m_2-k. Let s=h+k and r_i=2m_i-deg(pair gcd), r=r_1+r_2=2m-s.

With the three cube roots of unity define X_i=U_1+zeta_i U_2, Y_j=V_1+zeta_j V_2. Each family has three nonzero mutually coprime members, since each normalized pair is coprime of positive degree. The relation gives CH^3 prod X_i = -DK^3 prod Y_j. Set G_ij=gcd(X_i,Y_j), d_ij=deg G_ij. The nine G_ij are mutually coprime; row sums <= n_1, column sums <= n_2. Canceling all G_ij leaves relatively prime products from X and Y, so the remaining X product divides DK^3. Consequently W=sum d_ij >= 3n_1-deg D-3k=17+3m-3s.

Call a cube line M_i active when it survives pair-gcd cancellation as a factor of its own normalized section. There are at most r_1 and r_2 active occurrences: for distinct cube lines each gcd factor is a cube line canceled from one occurrence, while coincident cube lines are canceled from both. No active line divides any X or Y member of its own family, since the two normalized sections are coprime; hence no grid factor contains that line.

At any intersection p of G_ij,G_i'j' with i != i', j != j', their ideal contains the two X and two Y rows, hence all four normalized sections. Some original A_i is a unit at p. The corresponding normalized section is a unit times the equation of an active cube line M_i: gcd factors other than its cube line must divide A_i, so are units, and a canceled cube line would also leave the normalized section a unit. Thus the intersection ideal contains a smooth line equation. Assign each p to one such active occurrence. Intersection length is at most the lesser of the two orders restricted to that line. Bezout along each active line gives, for positive opposite-cell degrees a,b, ab <= r min(a,b). In particular both <= r. If one cell > r, all nonzero cells are in its row or column, so W<=n_1+n_2-r-1=13-m. This contradicts the lower bound except m=2,s=4. In that case r=0 and any two positive cells must share row or column, forcing the entire support into a single row/column and W<=6<11. Therefore all cells <= r.

For a sharper count set T=sum_{i<i', j!=j'} d_ij d_i'j'. At every intersection point assign **once for all opposite-cell crossings** to one active line as above. If it is of the first pair, for each unordered pair of rows the sum of local crossing lengths is at most I_p(X_i,X_i')=I_p(U_1,U_2), by additivity of intersection multiplicity and grid divisibility. Since one U is line times a unit, sum over all points assigned to that line is <=n_1 for each row pair, by Bezout. Thus each first-pair occurrence contributes <=3n_1; analogously each second-pair occurrence <=3n_2. Hence T<=3(r_1 n_1+r_2 n_2).

From W<=9r and the lower bound only m=2,s<=2 remain. Writing row sums R_i and column sums C_j,
2T=W^2-sum R_i^2-sum C_j^2+sum d_ij^2 >= (10/9)W^2-[min(n_1,3r)+min(n_2,3r)]W.
For s=0,1,2 respectively W>=23,20,17 and bracket <=16,15,12; therefore 18T>=1978,1300,1054. But T<=96,69,48 respectively, contradictions. (The accompanying grid enumeration strengthens these lower bounds.)

## Three equal-class coefficients

Suppose L_i=C M_i^3 for i<=3. Primitivity forces L_4 coprime to C, so every R|C divides A_4 and no other A_i. If deg C=4, the M_i are constants. Divide by C and restrict to normalization of R; fourth term vanishes (3-v_R(C)>0). The first three septics have no simultaneous zero since A_4=0. Their morphism to the Fermat plane cubic is nonconstant because the pullback of O(1) has positive degree 7 deg R. Thus 3 divides deg R. Every prime of C has degree divisible by 3, impossible for deg C=4.

If C=l is a line, write a=v_l(A_4)>=1, A_4=l^a A_4'. The divided identity is sum_{i<=3}(M_i A_i)^3 + l^{3a-1} L_4 A_4'^3=0. If none of M_i=l, restricting to l gives three nonzero degree-8 sections whose ratio map to the elliptic Fermat cubic is constant (no nonconstant map from P^1). Their common zero divisor has degree 8, but at every point some A_i (i<=3) is a unit, bounding common order by the order of its M_i and total by 3. If exactly two M_i=l, restriction has a single nonzero term, impossible. If all three M_i=l, a>=2 by divisibility; divide original relation by l^4 and restrict to get three basepoint-free septic sections on l mapping to the Fermat cubic, again impossible.

If precisely M_1=l, put B=M_2 A_2, B'=M_3 A_3. On l they are nonzero proportional degree-8 sections, common divisor degree 8. For a>=2, the cube sum has valuation exactly 3, since l^3 A_1^3 is its unique lowest-order counterpart. Of its three linear factors exactly one vanishes mod l; absorb a cube root to write B'=-B+l^3 U. Divide by l^3 and restrict. At every common zero of B,B' the resulting equation forces A_1=0, so some A_2 or A_3 is a unit. Common order is bounded by the corresponding M_i and total <=2, impossible.

For a=1, valuation is exactly 2, similarly B'=-B+l^2 U. Division gives
l A_1^3 + 3 B^2 U - 3 l^2 B U^2 + l^4 U^3 + L_4 A_4'^3=0.
On l at common B zeros where A_4' is a unit, the restriction of L_4 must vanish to order at least twice the B order, giving total B order <=2. At other common zeros A_4'=0; if A_1 were a unit, the first term would have local plane order 1 whereas every other term has order >=2, contradiction. Thus A_1=0, and some A_2 or A_3 is a unit, bounding total remaining common B order by 2 from the linear M_2,M_3. Hence 8<=4, impossible.

## Consequences

In the regular-triple lane the Kummer extension of the ratios L_i/L_4 has rank >=2 (degree >=9). Rank <=1 allows at most 3 cube classes. One or two classes are excluded above. With exactly three classes, each branch prime's three cubefree exponents are 0,1,2 in some order; summing the three representative cubefree degrees gives 3d<=12. This violates the low-branch exclusion d<=4 proved in low-branch-cover-agent76.md.

Also, if two quartics are proportional, their pair partition has no simple external component: one normalized A-ratio is constant and the other has degree <=4c/3 on an external curve of degree c, whereas the derivative degree bound requires their sum >=2c. Thus sigma_ext <= 2(25-g) and the additive identity yields 3g+H_2+Lambda<=7.

Scope: author-level proofs in the original jointly basepoint-free lane; the rank claim requires a regular actual triple. Arbitrary weighted basepoints allowed. Not a complete solution of issue #6281. Supporting exact scalar checks and enumeration are in sims/DaoCubeClass76.lean and sims/check_cube_grid76.py.

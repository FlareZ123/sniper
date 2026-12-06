# Exact binary rank-two threshold and a rank-increase criterion

Author-level analytic result, Agent29, 2026-12-06. Independent mathematical review and scoped priority pending. The unrestricted original c(n)=n+1 remains open.

## 1. Sharp threshold

Let d,r>=2 and let B_1,...,B_k be r-by-d matrices over F_2. Define
S={X in M_(d,r)(F_2): det(I_r+B_i X)=1 for every i}.
If k<=d+r-3 then S contains a matrix of rank at least two. This is sharp: there are d+r-2 constraints whose entire solution set consists of matrices supported in one column, and hence has maximum rank one.

The main ingredient is the rectangular determinant parity theorem in [the earlier manuscript](rectangular-determinant-parity-agent29.md), exact blob 3ff98991f23d49f4b8b0a9f1d1a80e327a8d956b: whenever k<=a+b-2, a homogeneous determinant system on a-by-b matrices has a nonzero solution (zero is feasible and the solution count is even). Here we use this statement on several different rectangular subspaces, together with a two-update construction.

## 2. Rank-increase lemma

Suppose X_0 in S has maximal rank s with 1<=s<min(d,r). Suppose another solution has form X_1=X_0+v ell, of rank s-1, where v is a nonzero column and ell is a nonzero row. Then necessarily k>=d+r-2s.

Proof. Write W=im(X_0) and L=row(X_0). The rank decrease implies v in W, ell in L, and ell(z)=1 whenever X_0 z=v. Indeed, if v lies outside W, then a rank-one change cannot decrease rank (projection to W along v retains X_0); similarly ell must lie in L by transposing. For v in W and ell in L, the rank of the update reduces to that of I_s+v' ell' in rank coordinates, so the scalar pairing is one.

Assume toward contradiction k<=d+r-2s-1. Set D_i=(I+B_i X_0)^(-1) B_i, so an update Y preserves feasibility exactly when det(I+D_iY)=1 for each i. Choose direct complements U of W and P of L in the column and row spaces, respectively. Their dimensions are d-s and r-s.

Consider updates Y whose images lie in U+span(v) and whose row spaces lie in P. Such an update is represented by a completely unrestricted (d-s+1)-by-(r-s) matrix M via Y=J M H, where J is a basis-column matrix of U+span(v), and H is a basis-row matrix of P. Sylvester's determinant identity reduces each constraint to det(I+H D_i J M)=1. The parity theorem gives a nonzero feasible update because k<=(d-s+1)+(r-s)-2. On the common kernel of P, X_0 restricts to an isomorphism onto W: the combined bases of P and L give an isomorphism on the full domain. Since Y vanishes there, im(X_0+Y) contains W. Maximality of rank s implies im(X_0+Y)=W, hence im(Y) lies in W intersect (U+span(v))=span(v). Thus Y=v eta for some nonzero eta in P.

Transpose the determinant conditions (using Sylvester's identity) and repeat the same argument with the roles of the two spaces reversed. This gives another nonzero feasible update Z=w ell with w in U nonzero.

All three rank-one updates v eta, w ell, and v ell are feasible relative to X_0. By the rank-one determinant lemma over F_2, for every i we have
  eta D_i v=0, ell D_i w=0, ell D_i v=0.
The combined update Y+Z=v eta+w ell is therefore feasible: its two-by-two reduced determinant is the determinant of
  [[1+eta D_i v, eta D_i w],
   [ell D_i v, 1+ell D_i w]]
=1. Choose bases adapted to W,U and L,P in which X_0 has top-left block I_s, and all other blocks zero. The top-right block of Y+Z is v' eta', the bottom-left block is w' ell', and its diagonal blocks vanish. The Schur complement of I_s in X_0+Y+Z is w' (ell' v') eta'=w' eta' of rank one. Thus X_0+Y+Z has rank s+1, contradiction. This proves the lemma.

## 3. Application to the sharp rank-two threshold

The parity theorem at d-by-r gives a nonzero solution for k<=d+r-3. If maximum rank is one, take any nonzero solution X_0=v ell. Its rank-one update v ell gives X_1=0, also feasible. Section 2 with s=1 would imply k>=d+r-2, a contradiction.

For sharpness let P=[I_(r-1) 0] project the row index of X to its first r-1 columns. Take the sharp binary zero-isolation family of (r-1)-by-d matrices C_j indexed by antidiagonals j=0,...,d+r-3, and set B_j=[C_j;0]. The last row of I_r+B_j X equals the last row of I_r, so det(I_r+B_j X)=det(I_(r-1)+C_j X'), where X' is the first r-1 columns of X. The antidiagonal family forces X'=0 (earliest nonzero antidiagonal gives upper triangular B_j X' with a nonzero diagonal entry), while the last column is unrestricted. Thus exactly d+r-2 constraints suffice for maximum rank one.

## 4. Consequences for invertible translates

Subtract the reference shift A_0 from a family of m shifts in M_n(F_2) and factor their joint image as A_i=J B_i with J:n-by-r injective. Let K=intersection ker B_i have dimension a. Pass to the d=n-a dimensional quotient by K, so the constraints on X' in M_(d,r) are det(I+B_i' X')=1, with k=m-1 nontrivial shifts. Any X' of rank >=r-a lifts to an injective X: lift linearly and choose an injective map from ker X' into K. Conversely a full-rank lift requires that rank bound. Any injection X can be written M^(-1) J with M invertible, and Sylvester's identity then supplies M as a common invertible translate.

In particular, for all r>=2, m<=n, and a>=r-2, a common invertible translate exists. If a>=r use the zero quotient map; for a=r-1 use the rank-one parity theorem; for a=r-2 we have d>=2 and k<=n-1=d+r-3, so Section 3 applies. This improves the high-kernel result for arbitrary joint image dimension and provides a substantially shorter proof of the residual rank-three kernel-one case (the kernel-zero case still uses A18's theorem). By transposition the same holds for joint row families.

Further, for d>=r>=2 let g=d-k>=1 and assume intersection ker B_i=0. From any feasible X of rank s<min(d,r), choose eta outside row(X). The column vectors w satisfying all k equations eta D_i w=0 form a subspace of dimension at least g. If s<g, this subspace cannot be contained in im(X), and w eta raises rank by one. If s=g, failure for every eta outside row(X) implies each such subspace equals im(X). Those eta span the full row space; hence every D_i vanishes on im(X), and every B_i does too. As s=g>=1, this contradicts the common kernel assumption. Starting at zero, we can therefore attain rank min(r,g+1) by consecutive feasible rank-one increases. When g+1<r and k<=d+r-2(g+1)-1 (equivalently r>=g+3), the final rank g+1 solution has a lower rank-one neighbor, so Section 2 forces a rank >=g+2 solution if no larger rank was already known. In particular at the square critical boundary m=n, common kernel zero and joint image rank four, there is always a feasible rank-three solution, although the full-rank case remains unresolved.

## 5. Why unrestricted affine extension is false

The rank-two statement requires zero to be feasible for the homogeneous system. For d=r=3, take B_1,B_2,B_3 encoded as 250,443,190 in row-major little-endian bit order, namely
  B_1=[[0,1,0],[1,1,1],[1,1,0]],
  B_2=[[1,1,0],[1,1,1],[0,1,1]],
  B_3=[[0,1,1],[1,1,1],[0,1,0]].
Put C=E_(2,2) (one-based indices), and A_i=I+B_i C. The three affine equations det(A_i+B_i X)=1 are satisfiable but have precisely sixteen solutions (row-major bit encoding):
  1,2,4,7,8,16,32,56,64,73,128,146,256,292,448,511.
They all have rank one. This exact 512-matrix enumeration is verified by the supplied diagnostic. Thus a direct affine variant fails already at k=d+r-3.

There is a useful sufficient condition despite this obstruction: for any satisfiable affine system with k<=d+r-3 and k<max(d,r), a rank>=2 solution exists. Translate by a feasible point C, reducing to the homogeneous system on Y, and suppose all X=C+Y have rank<=1. If C=0 use Section 3. Otherwise C=v ell. If k<d, for every eta outside span(ell) there exists a nonzero w solving all eta D_i w=0; the homogeneous solution w eta must have rank<=1 after adding C, so w lies in span(v). Therefore eta D_i v=0 for all such eta; these rows span the row space, so D_i v=0. In particular C is homogeneous-feasible and all constraints are unchanged when adding C (D_i C=0). This yields an affine solution of rank>=2 from Section 3. If k<r instead, transpose the argument. The critical balanced affine example above escapes both inequalities.

## 6. Reproduction and limits

Run `python sims/rectangular_rank_two_agent29.py` from the dossier (requires NumPy and the existing parity checker). Exact diagnostic: 4176 exhaustive families, 2120 seeded families, 13 sharpness rectangles, one affine obstruction, all PASS. The proof is analytic; numerical tests are diagnostics and no claim of Lean formalization is made for this extension. No verified original-count increment. The general rank-s threshold, full rank-four critical boundary, and c(n)=n+1 remain open. The central open structural question is whether feasible maximal-rank solutions have suitable rank-decreasing neighbors or whether one can replace the binary two-update construction by a higher-rank argument.

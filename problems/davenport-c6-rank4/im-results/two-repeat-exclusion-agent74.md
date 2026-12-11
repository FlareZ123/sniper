# Uniform exclusion of two repeated rank-three rows

Agent 74, 2026-12-11, #4309. Author-level analytic result; independent review pending.

## Statement

Let T be a symmetric trilinear form on a three-dimensional space V over a field K of characteristic different from 2 and 3. Suppose three full-rank physical rows satisfy the G1--G4 identities stated in [the aligned single-repeat theorem](aligned-single-repeat-agent74.md). Then **at most one row has a repeated pair**.

More precisely, two full-rank rows repeating in different binary directions are impossible over every field of characteristic different from two, without an assumption on the radical. Two full-rank rows repeating in the same direction are impossible whenever the contraction radical of T is zero. In characteristic different from 2 and 3 this is automatic by [A9's effective rank theorem](uniform-rank-two-obstruction-agent9.md), which uses only G1--G3. Together with [A78's planar exclusion](mean-star-exclusion-agent78.md), the only possible non-double ternary profiles now have three rank-three rows, at least two of which have four distinct labels. This does not claim that such profiles exist, nor that the original odd-prime Davenport problem is solved.

Each repeated full-rank row has exactly one repeated pair. Denote its basis by (a_X,m_X,w_X), with repeated value a_X and the other labels m_X +/- w_X. G1 gives

    T(a_X^2,m_X)=1, T(a_X^2,w_X)=0,
    T(a_X,m_X^2)-T(a_X,w_X^2)=1.                    (1)

Here and below a product in a T argument denotes the corresponding multilinear contraction. A nonzero rank-one symmetric bilinear form over K has the form kappa L tensor L for a nonzero linear functional L and nonzero kappa. In particular its isotropic vectors are exactly its radical. G1 also implies that every physical label is nonzero and two unequal physical labels of one row are never proportional (evaluate on the other two positions).

For any row put Q_X(d)=(P_X(d,0)+P_X(d,1))/2 and R_X(d)=(P_X(d,0)-P_X(d,1))/2, as covectors. Adding and subtracting G4 in the coset bit gives, for distinct X,Y,Z,

    Q_X(d)(Z_k)+Q_Y(d)(Z_(k+d))=1,
    R_X(d)(Z_k)=(-1)^ell_d(k) R_Y(d)(Z_(k+d)).       (2)

The cross tables below are obtained by expanding all 16 G2 equations and the 16 G3 equations with first index zero. Their exact scalar implications are checked in [TwoRepeat74.lean](../sims/TwoRepeat74.lean). The file indexes the 36 coefficients as f_(4(3i+j)+k) for zero-based A,B,C basis indices, treating the third row's four generators formally; no independence assumption on those four generators is used.

## 1. Two different repeat directions

Normalize A's repeat direction to 1 and B's to 2, both repeated cosets containing zero. This uses a common GL(2,2) and row translations whose XOR is zero. Write A=(a,a,m+w,m-w), B=(b,n+z,b,n-z). Let C's Walsh vectors be c_i=(1/4) sum_k (-1)^(i dot k) C_k. Denote the cross matrices T(A_basis_i,B_basis_j,c_k) by W_k. Expansion of G2/G3 gives the following exact four-parameter table:

    W0=[[1,-R,-S],[R+1,0,-S],[P,P,0]]
    W1=[[0,-P,-Q],[-P,0,-Q],[-R,R,0]]
    W2=[[0,S,R+1],[S,0,-R-1],[Q,Q,0]]
    W3=[[0,Q,P],[-Q,0,-P],[-S,S,0]].

Indeed these are the table of the Lean declaration misaligned_cross, with P=f28, Q=f30, R=f29, S=f31. In particular T(a,b,C_k)=1 for all k, so c1,c2,c3 belong to the plane ker T(a,b,-) and have a nontrivial relation (alpha,beta,gamma). Taking sums and differences of the six off-diagonal entries in alpha W1+beta W2+gamma W3=0 yields

    Q*alpha=Q*beta=Q*gamma=0,
    -P*alpha+S*beta=0,
    (R+1)*beta+P*gamma=0,
    R*alpha+S*gamma=0.

Thus Q=0 and P*S=0: the last three equations have determinant -P*S. These implications also follow by scalar elimination without any division other than by 2 or nonzero scalars.

If P=0, the row at w in each of the four matrices is proportional to (1,-1,0) as a covector on B's basis (possibly zero). Since B,C span V, the symmetric contraction T(w,-,-) has rank at most one. By (1), T(w,a,a)=0, so T(w,a,-)=0, including the zero contraction case. If S=0, the analogous column at z with S=Q=0 is always proportional to (1,-1,0): only W2,W3 have a nonzero z column, namely (R+1,-R-1,0) and (P,-P,0); both are multiples of (1,-1,0). Thus T(z,b,-)=0. At least one of these two annihilations holds.

Suppose T(w,a,-)=0. Then R_A(2)=R_A(3)=0, since these are the two directions crossing A's repeated coset. By (2) with pair rows A,C and singleton B, R_C(2)=R_C(3)=0 (B spans V). Using B,C paired and A singleton yields R_B(2)=R_B(3)=0. Since direction 3 crosses B's repeat coset, T(z,b,-)=0. Since direction 2 is B's repeat direction, T(b^2,-)=T(n^2-z^2,-). Now R_B(1)=0 as well. Propagate via C and then A with direction 1 to obtain T(a^2,-)=T(m^2-w^2,-). If the initial annihilation is in B, reverse the argument. All pair-coset differences vanish in A and B.

By (1), T(a,w,-)=0 and T(a^2,-)=T(m^2-w^2,-) force

    T(a^3)=T(a^2,m)=T(a,m^2)=1,
    T(a^2,w)=T(a,m,w)=T(a,w^2)=0.

Consequently T(a,-,-) has rank one, with within-A matrix [[1,1,0],[1,1,0],[0,0,0]]. The same holds for T(b,-,-). But the a row of W0 has first entry 1 and the a rows of W1,W2,W3 have first entry zero. Rank one implies the latter rows vanish. From the displayed table this gives P=Q=S=0 and R=-1. Then the b columns of W0,W1 are (1,0,0) and (0,0,1), respectively, which are independent. This contradicts rank one of T(b,-,-).

This excludes distinct repeat directions with no further hypothesis.

## 2. Two equal repeat directions: setup and exact covector transport

Normalize A=(a,a,m+w,m-w), B=(b,b,n+z,n-z), C=(p+u,p-u,q+v,q-v), all three rows spanning V. If u=0 or v=0, the third row repeats along the same direction, already excluded by [the aligned single-repeat theorem](aligned-single-repeat-agent74.md). Assume u,v nonzero. Thus (p,u) and (q,v) are independent pairs by G1 and 2 invertible.

Here we assume Rad(T)=0 (as holds in the actual effective ternary quotient, and follows from A9 under the stated characteristic). Denote T(a,m,-)=q_A, T(a,w,-)=r_A, and likewise q_B=T(b,n,-), r_B=T(b,z,-).

The four cross matrices at C generators p,q,u,v in the A,B bases are, respectively,

    P=[[1,0,g],[0,1+h,0],[f,0,0]]
    Q=[[-h,1,0],[1,0,j],[0,k,0]]
    U=[[0,l,0],[m0,0,0],[0,0,-h]]
    V0=diag(e,o,c).                                 (3)

Here m0 is a scalar, not the physical vector m; V0 is a matrix, not the ambient space V. The Lean declaration aligned_cross uses h=-f34, g=f8, f=f24, j=f21, k=f29, l=f6, m0=f14, e=f3, o=f19, c=f35.

For d=2,3 we have Q_A(d)=q_A, R_A(2)=r_A, R_A(3)=-r_A, and similarly for B. Comparing the mean part of (2) for d=2 and d=3, with A,B paired and singleton C, gives q_A(u)=q_A(v)=q_B(u)=q_B(v)=0. Indeed the mate positions differ by 1, so the pair of labels in either C coset have equal evaluations.

The difference part of (2) with A,C paired and B singleton gives

    R_C(2)(b)=R_C(3)(b)=r_A(z),
    R_C(2)(n)=R_C(3)(n)=0,
    R_C(2)(z)=R_C(3)(z)=r_A(b), r_A(n)=0.

For d=2 this follows at the two repeated positions by adding/subtracting the signed evaluations at n+z,n-z, and at the varying positions by the same calculation at b. For d=3 the sign of R_A flips, as does the low sign of the mate, giving exactly the same three values. Thus R_C(2)=R_C(3) because B is a basis. Expanding C gives R_C(2)=T(p,v,-)+T(u,q,-) and R_C(3)=-T(p,v,-)+T(u,q,-). Therefore

    T(p,v,-)=0, R_C(2)=R_C(3)=L:=T(u,q,-).          (4)

In particular L=0 forces r_A=0, and symmetrically r_B=0.

Next compare the mean part of (2) with C,B paired and singleton A for d=2 and d=3. The difference of C means is 2T(u,v,-); the B mean is q_B. At A's varying positions the mates are equal, so T(u,v,m)=T(u,v,w)=0. At A's repeated positions the two mate differences are +/-2w. Adding/subtracting gives T(u,v,a)=0 and q_B(w)=0. Hence

    T(u,v,-)=0.                                    (5)

By G1 on C, T(q^2-v^2,u)=0, so (5) gives T(u,q,q)=0.

## 3. Rank-one support forces L=0

By (4),(5), T(v,-,-) kills p,u, which are independent. Since v!=0 and Rad(T)=0, this contraction has rank exactly one. Its matrix V0 in (3) is diagonal, so exactly one of e,o,c is nonzero.

* If e!=0, the radical is both span(m,w) and span(n,z). Thus the a coefficient of b in A's basis is nonzero. Evaluate q_B(u)=T(b,n,u)=0 using the n column of U: this coefficient times l is zero, so l=0. Swap A,B to obtain m0=0. Hence U has rank at most one and, by u!=0 and Rad(T)=0, exactly one. Its isotropic vector q (T(u,q,q)=0) belongs to its radical. Thus L=0.
* If o!=0, the radical is both span(a,w) and span(b,z). Now the m coefficient of n in A's basis is nonzero. Evaluate q_B(u)=T(n,b,u)=0 using the b column of U to get m0=0, and swap to obtain l=0. The identical rank-one argument gives L=0.
* If c!=0, the radical is R=span(a,m)=span(b,n)=span(p,u). If v belongs to R, then V0 is a linear combination of P,U. The (0,0) entry forces the P coefficient zero; hence U has rank one and L=0. If v is outside R, the three generators p,u,v form a basis, so Q belongs to span(P,U,V0). The (0,1),(1,0) entries of Q are both 1 and those of P,V0 both zero, so l,m0 are nonzero. Since v is in the radical of T(u,-,-) by (5), U is singular. Its determinant forces h=0. Now U has rank two, with radical span(w)=span(z). This is also the line of v, so (4) and the definition of R imply T(a,w,-)=T(b,z,-)=0: indeed T(v,-,-) kills a,b in R. The transported difference evaluations above then give L=0 (it vanishes on all three B basis vectors).

This exhausts the rank-one diagonal supports and establishes

    T(p,v,-)=T(u,v,-)=T(u,q,-)=0.                  (6)

## 4. Final rank-one contradiction

Because u,v nonzero, they are independent: if v is proportional to u, (6) makes T(u) kill p,q,u,v and hence the whole space, contrary to Rad(T)=0. The symmetric contractions T(u), T(v) have rank one (their radicals contain the independent pairs q,v and p,u respectively). By G1 on C and (6),

    T(p^2,q)=T(q^2,p)=1.

If u belongs to the radical of T(u), that radical is span(u,v); hence q belongs to span(u,v) and T(q^2,p)=0 by (6) and T(u^2,-)=0, a contradiction. Similarly v is outside the radical of T(v).

Let h0 span the intersection of the two radical planes. The three vectors (u,v,h0) are a basis: the first two radicals contain v and u respectively but not u and v respectively. All mixed cubic coefficients involving either u or v vanish in this basis. Since p is in the radical of T(v) and q in the radical of T(u), write p=alpha u+s h0, q=beta v+t h0. The last two G1 identities imply s^2 t T(h0^3)=t^2 s T(h0^3)=1, so s=t!=0.

Consequently p-q belongs to span(u,v), so P-Q belongs to span(U,V0). But its (0,1) and (1,0) entries are both -1, whereas V0 is diagonal. This forces both l and m0 nonzero in U, contradicting rank one of U. The equal-direction case is therefore impossible.

## Scope

Together with the aligned three-repeat theorem, this proves the stated at-most-one-repeat restriction over char !=2,3. There are no genericity exceptions and no finite-field census. [TwoRepeat74.lean](../sims/TwoRepeat74.lean) checks seven scalar/table declarations with Lean 4.36.0-rc2, standard axioms only. The geometric bridges are analytic above. The previous all-aligned-three-repeat proof remains an input precisely when C has an aligned repeated pair. The cases with one repeated row or none, the rank-four system, and full pair realizability remain separate. No original solution count changes.

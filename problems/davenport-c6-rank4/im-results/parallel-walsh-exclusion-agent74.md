# Uniform exclusion of proportional nonzero Walsh difference modes

Agent74, 2026-12-11, #4309. Author-level analytic result; independent review requested.

**Theorem.** Let K have characteristic different from 2 and 3. Suppose each of three four-element physical rows A,B,C spans the same three-dimensional space V, has distinct vectors within that row, and satisfies G1--G4 of [A17's source system](rank3-cubic-normal-form-agent17.md). Then no two distinct nonzero-index Walsh vectors of any row are proportional if both are nonzero.

This strengthens the [one-repeat exclusion](one-repeat-exclusion-agent74.md), [two-parallelogram exclusion](two-parallelograms-agent74.md) and [common-Q exclusion](common-walsh-exclusion-agent74.md). In the residual all-Walsh-modes-nonzero profile, every complementary mode pair is independent. The common-Q theorem then forces three complementary planes with a common nonzero vector at some nonzero index. A single absent Walsh vector remains possible by this theorem alone; rank four and pair realization remain separate. No original count change.

The proof below uses no absence-of-opposites assumption across rows and no finite-field enumeration. Rad(T)=0 follows from the uniform effective-rank-at-least-three theorem of [A9](uniform-rank-two-obstruction-agent9.md) (G1--G3 in dimension three). Characteristic 3 is excluded only for this cited input.

## 1. Normalization and exact identities

Use H=F_2^2 and physical index 2s+i, s,i in {0,1}, where s is the coset bit and i the sign bit. Label the dual Walsh indices so that character 1 is (-1)^s, character 2 is (-1)^i, and character 3 is their product on physical index 2s+i (the numerical dual labels need not use the same bit order as physical indices). Use Xhat_t=(1/4) sum_k chi_t(k) X_k. A common invertible binary relabeling and row permutation allow Ahat_3=lambda Ahat_2 with c=Ahat_2 nonzero and lambda nonzero. Distinctness of A's four physical labels gives lambda != +/-1: if two difference modes are equal or opposite, one pair of physical labels repeats. Since A spans V, the vectors Ahat_0,Ahat_1,c form a basis. Write
    A_(2s+i)=P_s+(-1)^i alpha_s c,
    P_s=Ahat_0+(-1)^s Ahat_1,
    alpha_0=1+lambda, alpha_1=1-lambda.
Then P_0,P_1,c form a basis, both alpha_s are nonzero, and alpha_0^2 != alpha_1^2. The remaining rows are
    B_(2s+i)=u_s+(-1)^i x_s,
    C_(2t+j)=v_t+(-1)^j y_t.
All centers u_s,v_t and differences x_s,y_t are nonzero, and each center and its own difference are independent. Indeed any proportional distinct physical labels in the same row contradict G1 on that pair and the other two labels, and these statements follow by the invertible sum/difference change of coordinates.

Set H_c(w,w')=T(c,w,w'). We write H_c(w^2) for H_c(w,w). The bilinear form H_c is nonzero by Rad(T)=0.

### 1.1. Cross block zeros and good-triple identities

G3 implies the Walsh zero T(Ahat_i,Bhat_j,Chat_k)=0 for i+j+k=0 (XOR) except the all-zero triple. For i=2 and i=3, using Ahat_3=lambda c with lambda nonzero, this kills all center--difference and difference--center cross entries. Thus
    H_c(u_s,y_t)=H_c(x_s,v_t)=0 for all s,t.                   (1)
For z=s XOR t, expand G2 at the four independent sign choices sigma,tau in {+1,-1}:
    T(P_z+sigma*tau*alpha_z c, u_s+sigma x_s, v_t+tau y_t)=1.
Using (1), the four coefficient equations are
    T(P_z,u_s,v_t)=1-alpha_z H_c(x_s,y_t),
    T(P_z,x_s,y_t)=-alpha_z H_c(u_s,v_t),
    T(P_z,u_s,y_t)=T(P_z,x_s,v_t)=0.                            (2)
If z != s XOR t, average G3 over the common sign flip. The remaining common coset flip takes (z,s,t) to (1-z,1-s,1-t), which is a matched triple. The constant terms of the two sign averages sum to 1 and the difference--difference terms sum to 0; all center--difference H_c terms are zero by (1). Substituting (2) for the matched triple gives
    T(P_z,u_s,v_t)=alpha_(1-z) H_c(x_(1-s),y_(1-t)),
    T(P_z,x_s,y_t)=alpha_(1-z) H_c(u_(1-s),v_(1-t)).             (3)
In particular the mismatched formulas use the opposite cosets of BOTH other rows.

### 1.2. G4 constraints at singleton A

For binary pairing direction 1, pair covectors of B are
    Pi_B^s=T(u_s^2-x_s^2,-),
and similarly C, A. In G4 the A singleton and its mate have the same center P_z and opposite signs of alpha_z c. Subtract the sign choices: Pi_B^s(c)=Pi_C^(1+s+z)(c). As s,z range freely, all four values are the same scalar mu.

For direction 2 the half-sum of pair covectors is T(u0 u1+x0 x1,-), and direction 3 gives T(u0 u1-x0 x1,-). In the first direction the singleton's coset flips and its sign does not; in the second both flip. In each direction compare the two sign choices in G4 averaged over the pair coset. The sign coefficients of the two equations with z=0,1 have determinant up to sign alpha0^2-alpha1^2. Since it is nonzero, the two half-sums for each row vanish on c. Adding and subtracting the two directions yields
    H_c(u0,u1)=H_c(x0,x1)=H_c(v0,v1)=H_c(y0,y1)=0,
    H_c(u_s^2)-H_c(x_s^2)=H_c(v_t^2)-H_c(y_t^2)=mu.           (4)
No diagonal norm is assumed to vanish.

For later use put U_B=T(u0,x1,-), V_B=T(u1,x0,-), and U_C=T(v0,y1,-), V_C=T(v1,y0,-). The half-differences of pair covectors in directions 2 and 3 are respectively U_B+V_B and -U_B+V_B. The difference form of G4 is R_B(Z_k)=(-1)^ell_d(k) R_C(Z_(k+d)). For direction 2, ell_d(2z+i)=i; comparing the constant coefficient in the sign (-1)^i gives
    (U_B+V_B)(P_z)=alpha_(1-z)(U_C+V_C)(c).
For direction 3, ell_d(2z+i)=i+z; the mate's sign flips, hence
    (-U_B+V_B)(P_z)=-(-1)^z alpha_(1-z)(-U_C+V_C)(c).
Solving gives
    U_B(P0)=alpha1 V_C(c), V_B(P0)=alpha1 U_C(c);
    U_B(P1)=alpha0 U_C(c), V_B(P1)=alpha0 V_C(c),               (5)
and the analogous equations interchanging B and C. These and (2),(3) are the only scalar cross formulas needed in the final split-plane argument.

## 2. Rank of H_c is exactly two

Use the quotient by its radical. Because each row spans V, the rank of the matrix of H_c between the two B,C four-vector lists equals rank(H_c). By (1) this matrix is block diagonal, center--center and difference--difference. Write their ranks m,n, each at most two.

If rank(H_c)=3, the block ranks are (1,2) or (2,1). Nondegeneracy and the cross orthogonalities imply that the center spans of B,C have dimension m and the difference spans dimension n. For example, orthogonality and the fact the opposing row spans V imply the center and difference spans intersect trivially, and the block ranks equal the corresponding dimensions. If m=1, the nonzero centers of each row lie in one isotropic line by their orthogonality in (4). The B difference plane is the perpendicular of the C center line, so its restricted form has rank one. But x0,x1 form a basis of that plane and (4) makes their Gram matrix diagonal with equal diagonal entries (because both center norms are zero). Its rank is zero or two, contradiction. Interchange centers/differences if n=1.

If rank(H_c)=1, exactly one block is nonzero. If it is the center block, all B,C differences belong to the radical. By (4) each row's two centers have equal norms and are orthogonal. In a rank-one symmetric form a vector of zero norm belongs to the radical; orthogonality forces one center into the radical, and equality of norms forces both into it. This contradicts the nonzero center block. The other block choice is identical.

Thus rank(H_c)=2. Its radical is a line R=Kr, with r nonzero and T(c,r,-)=0 by symmetry. Work in the nondegenerate two-dimensional quotient V/R.

## 3. One of the two cross blocks has rank zero

### 3.1. Only the center block is nonzero

All B,C differences are nonzero multiples of r. The coefficient identities (2), for both choices of matched parity and every center, imply T(P_z,r,u_s)=T(P_z,r,v_t)=0 for z=0,1: use the mixed center--difference zeros and the nonzero difference scalars. Since P0,P1,c form a basis and T(c,r,-)=0, the bilinear form T_r=T(r,-,-) kills every center. G1 says Pi_B^0(x1)=0, hence
    T(r,u0^2)-rho0^2 T(r^3)=0, with x0=rho0 r, rho0!=0.
The first term vanishes, so T(r^3)=0. As the B row spans V by its centers and r, T_r is identically zero, contradicting Rad(T)=0.

### 3.2. Only the difference block is nonzero

All centers are nonzero multiples of r. By (2) T(P_z,r,x_s)=T(P_z,r,y_t)=0 for both z and all s,t, hence T_r kills every difference. The B difference span and C difference span have dimension two (their images span V/R). Write u0=rho0 r,u1=rho1 r. G1 says Pi_B^0(u1)=1, giving rho0^2 rho1 T(r^3)=1. Thus T_r is nonzero with T(r^3)!=0 and radical E a plane, equal to both difference spans and containing c. The line R is not in E. Consequently H_c restricted to E is nondegenerate.

The matched and mismatched difference identities (2),(3) now have zero right-hand side for every s,t,z, because H_c kills the centers. Hence T(P_z)|E x E=0 for z=0,1. For e in E, expressing e in the basis P0,P1,c shows T(e)|E x E is a scalar multiple of H_c|E x E. Choose e independent of c in E. Symmetry gives T(c,e,w)=T(e,c,w), so the two rows of H_c|E x E in basis c,e are proportional. This contradicts its nondegeneracy. This case does not require the prior two-parallelogram exclusion.

## 4. Both cross blocks have rank one: nonisotropic lines

The center and difference spans project in each row onto distinct lines. Indeed the opposite block's nonzero rank and (1) force each projection span to have dimension one; they are distinct since each row spans the quotient. A B center line is perpendicular to the C difference line, and vice versa.

If one of a row's two lines is isotropic and the other is nonisotropic, the two vectors in the nonisotropic line's block cannot both project nontrivially by (4). Exactly one projects nontrivially, yielding unequal norms. The isotropic block has both norms zero, contradicting the common difference mu in (4). Thus both lines are isotropic or both nonisotropic. Orthogonal complementation in a nondegenerate two-dimensional form preserves isotropy of lines, so B and C have the same case.

Suppose both lines nonisotropic. Each row has exactly one radical center and one radical difference, by (4). They occur in opposite cosets, since the center and difference in the same coset are independent. Let the radical center indices of B,C be s,t, their radical centers r_B,r_C, and their radical differences rho_B r_B,rho_C r_C in the opposite cosets, with rho_B,rho_C nonzero.

Use Q_X=(Pi_X^0+Pi_X^1)/2 and d_X=(Pi_X^0-Pi_X^1)/2 for direction 1. G1 in B gives Pi_B^(1-s)(r_B)=1, and Pi_B^s(r_B)=0 (evaluate it on the complementary radical difference). In particular Q_B(r_B)=1/2 and d_B(r_B)=-(-1)^s/2, and analogously for C.

G4 averaged over the pair coset, with B singleton, gives (Q_A+Q_C)(r_B)=1 on the radical center and (Q_A-Q_C)(rho_B r_B)=0 on the radical difference. Therefore Q_A(r_B)=1/2, and similarly Q_A(r_C)=1/2. Since both lie on R, r_B=r_C; replace r by this common vector. Difference G4 at the radical center of B gives d_A(r)=(-1)^s d_C(r)=-(-1)^(s+t)/2. Put z=s XOR t. Then Pi_A^z(r)=0, so T_r(P_z^2)=0 since T_r(c,-)=0.

Let U,U' be the nonradical centers of B,C and W,W' their nonradical differences. The pair of nonradical centers has matched coset parity z and their differences are rho_B r,rho_C r. Equations (2) give
    T(P_z,r,U)=T(P_z,r,U')=0,
    rho_B rho_C T(P_z,r^2)=-alpha_z H_c(U,U')!=0.
The nonzero follows because both center projections are nonzero and the center cross block has rank one. The pair of radical centers also has parity z; its mixed equations give T(P_z,r,W)=T(P_z,r,W')=0.

The nonzero covector T(P_z,r,-) thus kills U,W, which are independent since B spans V by U,W,r. It kills P_z and c, which are independent. Its kernel is therefore span(P_z,c)=span(U,W). On this plane T_r is identically zero because T_r(P_z^2)=0 and T_r(c,-)=0.

Now Pi_B^s(r)=0 gives T_r(r^2)-T_r(W^2)=0, so T_r(r^2)=0. But Pi_B^(1-s)(r)=1 gives T_r(U^2)-rho_B^2 T_r(r^2)=1, impossible. This excludes the entire nonisotropic case.

## 5. Both cross blocks have rank one: isotropic lines

The quotient is split, and its two distinct isotropic lines lift to planes E,F with E intersect F=R. Relabel the two lines so
    u0,u1,y0,y1 in E; v0,v1,x0,x1 in F.
Indeed opposite mixed blocks are orthogonal, and an isotropic line in dimension two is its own perpendicular. Choose nonzero quotient coordinates pi_E,pi_F on the two lines normalized so H_c(e,f)=pi_E(e)pi_F(f) on E x F. Write
    b_s=pi_E(u_s), d_t=pi_E(y_t), h_t=pi_F(v_t), a_s=pi_F(x_s).
Each of the four scalar pairs (b0,b1),(d0,d1),(h0,h1),(a0,a1) is nonzero as a pair, by the nonzero block spans. A zero scalar means the corresponding nonzero vector lies on R.

For z=0,1 let S_z(e,f)=T(P_z,e,f), and let M_z be its evaluation matrix on the four listed E vectors and the four F vectors. Each has rank at most two. We will use three identities for each matched pair (s,t), z=s XOR t, with bar s=1-s, bar t=1-t:
    S_z(u_s,v_t)=1-alpha_z a_s d_t,
    S_z(y_t,x_s)=-alpha_z b_s h_t,                              (6)
    T(P_z,u_s,y_t)=T(P_z,x_s,v_t)=0.                          (7)
These are (2), and
    S_z( (u_s,y_t), (v_bar_t,x_bar_s) )
        = alpha_(1-z) [ d_t ; b_s ] [ a_bar_s , h_bar_t ].     (8)
Here (8) denotes the entire 2 x 2 evaluation block in the indicated row and column order. Its top-left and bottom-right entries are exactly (3). The other two entries are (5): for z=0, s=t and U_B(P0)=alpha1 V_C(c), V_B(P0)=alpha1 U_C(c); for z=1, t=1-s and U_B(P1)=alpha0 U_C(c), V_B(P1)=alpha0 V_C(c). Interchanging B,C gives the bottom-left entries. This proves (8) including the signs and swapped coset indices.

Call the E group (u_s,y_t) and the F group (v_t,x_s) the matched groups at (s,t). The opposite matched groups are at (bar s,bar t), of the same parity. The block in (8) couples an E group to the opposite F group, with projection scalars swapped within each group.

A useful consequence: if the E group is dependent with y_t=k u_s, b_s nonzero, and the opposite F group has at least one nonzero projection, (8) forces k^2=1, since d_t=k b_s and the second row of the block must equal k times the first. Similarly, if the F group has x_s=l v_t, h_t nonzero, and the opposite E group has a nonzero projection, then l^2=1. These sign conclusions do not apply to a group lying on R, or to an opposite group with both projections zero.

## 6. The matrix ranks cannot be zero or one

Rank zero of M_z would force alpha_z a_s d_t=1 by (6) at both matched pairs. Then all a0,a1,d0,d1 are nonzero; the top-left entry of either (8) is nonzero, contradiction.

Suppose M_z has rank one. Factor its entries as row scalars times column scalars. If two listed vectors on the same side are proportional nonzero vectors, their factors are proportional by the same nonzero ratio (because the matrix is nonzero).

First show neither matched group has both projections zero. Suppose the E group at (s,t) has b_s=d_t=0. Its two vectors are on R, and the matched center entry in (6) equals 1. Hence both E factors and the v_t column factor are nonzero. The matched difference entry is zero, hence the x_s column factor is zero. The opposite block (8) from this E group vanishes, so both opposite F factors vanish. The opposite E group has both b_bar_s,d_bar_t nonzero since each original scalar pair is nonzero. The matched F group cannot have both h_t,a_s zero: otherwise v_t lies on R, (7) for u_s,y_t makes T(P_z,r^2)=0, contradicting the matched center value 1. Therefore the other off block, from the opposite E group to the matched F group, is nonzero. Its two column factors are proportional to (a_s,h_t), by (8). Since the x_s factor is zero, h_t=0, so v_t lies on R, again contradicting (7) and the matched center value. This excludes an E group of zero projections.

For a matched F group with both projections zero the argument is symmetric: both F factors and the u_s row factor are nonzero by the center entry 1, the y_t factor is zero by the difference entry, and the block from the opposite E group vanishes. The opposite F group has both projections nonzero; the matched E group cannot have both zero by (7). The other off block forces its row factors proportional to (d_t,b_s), so b_s=0. Then u_s is on R, while (7) for x_s,v_t makes T(P_z,r^2)=0, contradicting the center entry. Thus all four matched groups have nonzero projection pairs.

Both off blocks (8) are now nonzero. In the rank-one factorization, the E factors of a matched group (s,t) are a nonzero multiple k_(s,t) of (d_t,b_s), and the F factors of the same matched group are a nonzero multiple l_(s,t) of (a_s,h_t), from the opposite off block. Inserting in (6) and writing k l=gamma gives
    (gamma+alpha_z) a_s d_t=1,
    (gamma+alpha_z) b_s h_t=0.
Hence a_s d_t !=0 and b_s h_t=0 at both matched pairs. In particular all a0,a1,d0,d1 are nonzero, while the nonempty b and h supports must each be singletons, at a pair (s,t) of opposite parity z'=1-z where b_s h_t!=0. Matrix M_z' cannot be rank one by the same argument (it would require b_s h_t=0), and cannot be rank zero; it has rank two.

At that matched pair (s,t) of parity z', its opposite E group consists of u_bar_s on R and y_bar_t outside R, so it is independent. The opposite F group similarly has v_bar_t on R and x_bar_s outside R, hence independent. Since the off blocks (8) have rank at most one, rank two of M_z' forces the matched E and F groups at (s,t) both dependent: if the E group and the opposite F group were both independent they would be bases of E,F and represent the full rank-two restriction by a rank-one block, contradiction; similarly with the other block. Their nonzero projections and the opposite nonzero projections force y_t=k u_s and x_s=l v_t with k^2=l^2=1 by the sign observation. But (6) would then give
    k l (1-alpha_z' (l h_t)(k b_s))=-alpha_z' b_s h_t,
or k l=0 after using the two squares, impossible. This excludes rank one of either matrix.

## 7. Both ranks two force an impossible complementary checkerboard

Thus rank(M0)=rank(M1)=2; in particular each side's combined four vectors span its plane.

First, the matched E and F groups cannot both be dependent at any (s,t). If so write y_t=k u_s, x_s=l v_t with k,l nonzero. If b_s h_t=0, (6) gives k l=0 immediately, since a_s d_t=k l b_s h_t. Otherwise all four projections at this pair are nonzero. If both opposite groups have a nonzero projection, the sign observation gives k^2=l^2=1, and the same displayed equation gives k l=0. If the opposite F group has both projections zero, it lies on R. By (7) at the opposite matched pair, T(P_z,r^2)=0. The block (8) is zero, so S_z(u_s,r)=0. Since u_s is outside R, E=span(u_s,r), hence S_z(E,r)=0, which forces rank(M_z)<=1, contradiction. If the opposite E group has both projections zero, interchange the two sides. This covers all exceptions to the sign observation.

Define E(s,t) to mean that u_s,y_t are dependent, and F(s,t) that v_t,x_s are dependent. We just proved E(s,t) and F(s,t) cannot both hold. Since each (8) has rank at most one and M_z has rank two,
    E(s,t) or F(bar s,bar t) holds at every pair.
If E(s,t) fails, F(bar s,bar t) holds and E(bar s,bar t) fails. The converse follows by applying the same implication to the opposite pair. Thus E is constant on opposite pairs, and F is precisely its complement. E cannot hold at all four pairs, since all four E vectors would be collinear, nor fail at all four, since all F vectors would then be collinear. Consequently the E groups are dependent exactly on one parity and the F groups exactly on the other. By translating both A and C by the high coset bit, which preserves G1--G4 and swaps alpha0,alpha1, arrange E dependence at s=t.

We can write
    y0=k0 u0, y1=k1 u1, x0=l0 v1, x1=l1 v0
with all four coefficients nonzero, and u0,u1 and v0,v1 bases of E,F. Applying (3) at z=0,s=1,t=0 and (6) at z=0,s=t=0 gives
    k0 l1 S_0(u0,v0)=alpha1 b0 h1,
    S_0(u0,v0)=1-alpha0 l0 k0 b0 h1.
If b0 h1=0 these force k0 l1=0. Hence b0,h1 nonzero. At the opposite pair the same argument gives b1,h0 nonzero. All projections are therefore nonzero. The sign observation applies to every dependent group, giving k_i^2=l_i^2=1.

Finally use the matched difference and mismatched center entries at z=0:
    -alpha0 b0 h0 = S_0(y0,x0)
                  = k0 l0 S_0(u0,v1)
                  = k0 l0 alpha1 a1 d0
                  = alpha1 k0^2 l0 l1 b0 h0.
Cancel the nonzero b0 h0 and use the square identities to get alpha0^2=alpha1^2, contrary to section 1. This exhausts the isotropic case and proves the theorem.

## Verification and remaining frontier

[ParallelWalsh74.lean](../sims/ParallelWalsh74.lean), Lean 4.36.0-rc2, verifies 12 scalar declarations (plus a private cancellation helper), all using only propext, Classical.choice, Quot.sound: nonzero unequal-square coset scales, transverse determinant, sign coefficient extraction, mismatch formula, G4 offblock signs, dependent-group sign constraint, rank-one support, matched dependence and final checkerboard contradiction. The rank and tensor arguments above are analytic, not claimed end-to-end formalized.

Thus a four-distinct full-rank ternary profile with no missing Walsh vector must have pairwise independent nonzero-index Walsh modes in each row, and the preceding common-Q theorem forces a common line of three complementary planes for at least one index. The single-missing-mode case is not settled by the present proof (lambda=0 would make the two coset scales equal). Independent review requested; no full original resolution or count change.

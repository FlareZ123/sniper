# Uniform exclusion of the positive row-product robust rank-one branch

Agent 18, issue #4309, 2026-12-13. **New conditional complete sign-branch exclusion, every characteristic >=5.** Under the simultaneous full unsigned span, contraction rank four, actual-singleton and pairing-independence hypotheses of [A41](robust-plane-uniform-agent41.md), a robust planar line-plus-outlier fiber in the rank-one stable-swap branch cannot have all three row-sign products t_R=+1. This closes the remaining two-/three-dependent off-pair cases of [the preceding positive-sign reduction](robust-sign-swap-agent18.md) (blob 6657e77423ddfcf8ec6556a2cdf0240d42e36e28). The proof uses the centered cubic on explicit cross-row slices and exact top-class equations. There is no prime cutoff or field census. The mixed row-product branch and the deficient-span/rank assumptions remain.

## 1. Inputs and cross-slice identities

Use (I)–(III) of [the nonsingular outlier contraction proof](robust-outlier-nonsingular-agent18.md), blob 39e84c47293e5e7561d53e19e30d0727b6e2468a. Write C for the binary trilinear form, B for the binary bilinear form, and M=C(s,-,-) for the outlier contraction, nonsingular with B(s,-)=0 after the canonical shear. Write h_R2=h_R3=e_R=+/-1 since t_R=1. Normalize the marked type's h-value to +1 and name it index 2 of its row. The previous positive-sign theorem excludes fewer than two dependent off pairs; the all-off equations force the dependent pairs to be q_R0=a_R, q_R1=eps a_R for a common eps=+/-1. All off labels are nonzero and span the binary plane (rank-zero section of the nonsingular proof).

Normalize the centered cubic by a nonzero scalar to have top part 3K x²+3x B(w,w)+C(w³). Its x=1 slice R(w) has the form C(w³)+3B(w,w)+linear+constant, because the K(x²-1) term vanishes. Define effective support averages and half-differences

    u_R=e_R(w_R2+w_R3)/2,
    d_R=e_R(w_R2-w_R3)/2.

On x=1 exactly two effective support signs h_i chi_i are negative. If they belong to distinct rows Y,Z, with missing row X, the supported transverse contribution is u_X +/- d_Y +/- d_Z, all four sign choices realized by the four pairs of supported positions. None is the distinguished nonzero word: at the all-plus or all-minus word the effective negatives occur in whole rows, since h is constant within each supported row. Thus R vanishes on all these cross-row slices.

For each fixed pair of negative support positions, the eight off-sign choices are described by a common row parity v=+/-1 and three individual row signs subject to one product equation. More explicitly the off-pair product of signs is v in the missing row, -v in the other two. This follows from the binary kernel: the high-bit constraints equate the three full-row sign products; the low-bit constraint fixes the product of the three off second-position signs once support signs are fixed. A dependent pair (a_R,eps a_R) contributes either +/- a_R when its sign product is eps, or zero otherwise. Whenever one dependent row is inactive, its free sign can satisfy the product equation, leaving the active row signs independent.

For any center z and offsets +/-p+/-q, the four zeros of R imply

    Q_z(p,q)=0,   R(z)+3Q_z(p,p)+3Q_z(q,q)=0,
    Q_z = B+C(z,-,-).

For the two zeros at z+/-p the corresponding second equation is R(z)+3Q_z(p,p)=0. These follow from the even part of the cubic; the mixed difference of three independent sign choices is 48 C(v1,v2,v3), a unit multiple in characteristic >=5. We will apply these identities at all four centers and average their linear Q_z equalities to obtain Q_X=B+C(u_X,-,-). The same-row equations (II), after averaging, say

    Q_R(a_R,a_R)=eps e_R          (dependent row),
    C(d_R,a_R,a_R)=0.

For an independent row with off labels U+V, eps(U-V), the corresponding averaged equation is Q_R(U,U)-Q_R(V,V)=eps e_R.

## 2. Three dependent off pairs

Name the mark A, with off labels a,b,c in the three rows (their second labels are eps times these). All-off gives C(a,b,c)=1. For the cross support pairs with missing row X, the offsets are

    +/- a_X, and +/- a_Y +/- a_Z,

all independent signs in the two-active-row set. This holds for either eps, by choosing v=eps for the first and v=-eps for the second. Consequently

    Q_X(a_Y,a_Z)=0,
    Q_X(a_X,a_X)=Q_X(a_Y,a_Y)+Q_X(a_Z,a_Z)=eps e_X.        (4)

Taking the triple mixed difference with d_Y,a_Y,a_Z on the two-active-row set, and doing the same for each missing row, gives C(d_R,a_R,a_Q)=0 for every Q!=R. Together with the same-row difference and the full off span, this proves C(a_R,d_R,-)=0 for each R.

The marked off direction a is isotropic for M, and a,s are independent. In basis a,s write coordinates (y,z) with

    C(w³)=alpha y³+3 gamma y z²+delta z³, gamma!=0;
    B=b0 y².

Here C(a²,s)=0 by the marked equation, and gamma!=0 by nonsingularity of M. The contraction C(a,-,-) has diagonal entries alpha,gamma, so d_A is zero if alpha!=0 and belongs to span(a) otherwise. The other marked supported vector w_A3 is on the M-perpendicular line of a, which is span(a). Hence u_A=kappa a in all cases. Write b=(b_y,b_z), c=(c_y,c_z). From (4), Q_A(b,c)=0, Q_A(a,a)=eps and all-off:

    kappa+b0 b_y c_y=0,
    alpha kappa+b0=eps,
    alpha b_y c_y+gamma b_z c_z=1.

Thus b0 gamma b_z c_z=eps, so b0,b_z,c_z are all nonzero. Neither b nor c is parallel a.

The marked orthogonality also gives M(u_B,c)=M(u_C,b)=0. As B(s,-)=0, equation (4) gives Q_B(s,c)=Q_B(a,c)=0, so c lies in the radical of Q_B. Similarly b is in the radical of Q_C. Since Q_B(b,b)=eps e_B!=0, b,c cannot be parallel. Thus all three directions are distinct. As C(b,d_B,-)=0 and M(d_B,c)=0, the vector d_B is M-orthogonal to both b,c, and hence is zero. Similarly d_C=0.

The quadratic Q_B has rank one with radical c; (4) gives Q_B(a,a)=Q_B(b,b)=eps e_B. Comparing squares of determinants against c yields det(b,c)²=c_z². Likewise Q_C gives det(b,c)²=b_z². Introduce

    U=b_y/b_z, V=c_y/c_z, d=V-U!=0,
    sigma=c_z/b_z in {+1,-1}.

Then d²=1/b_z²=1/c_z², b_z c_z=sigma/d². The preceding equations become

    alpha U V+gamma=sigma d²,
    b0=eps(1+alpha U V/gamma), kappa=-eps U V/gamma.

Write u_B=(Y_B,Z_B), u_C=(Y_C,Z_C). The exact rank-one forms are Q_B=eps e_B(y-V z)² and Q_C=eps e_C(y-U z)². Comparing matrix entries with B+C(u_R) gives

    b0+alpha Y_B=eps e_B,
    Z_B=-eps e_B V/gamma,
    Y_B=(eps e_B/gamma)(V²+delta V/gamma),              (5)

and the C-row identities with V,e_B replaced by U,e_C.

All actual L_R in (I) satisfy

    L_R=C(u_R,u_R,-)+2B(u_R,-).

Indeed the omitted term is -C(d_R,d_R,-); it vanishes for B,C as d_B=d_C=0, and for A because d_A=0 or alpha=0 with d_A parallel a and C(a,a,-)=0. Applying (I) on a gives

    (L_B-L_A)(a)=-C(c,c,a),
    (L_C-L_A)(a)=-C(b,b,a).                            (6)

### 2a. alpha!=0

Using (5) and b0+alpha kappa=eps, the difference
alpha(Y_B²-kappa²)+2b0(Y_B-kappa) is zero (subtract the two squared first entries and divide by alpha). The same holds for C. Equation (6) therefore gives

    (d²+alpha gamma)V²+gamma²=0,
    (d²+alpha gamma)U²+gamma²=0.

Their coefficient d²+alpha gamma is nonzero, so V²=U². As d!=0, V=-U and U!=0.

If either e_B or e_C is +1, (5) forces delta=0. If one is -1, its first equation forces alpha delta V/gamma²=2b0/eps (or the same with U), nonzero. Both negative are impossible since U=-V and the right sides agree; exactly one negative is impossible by delta=0 from the positive row. Hence e_B=e_C=1 and delta=0. Consequently

    u_A=(kappa,0), u_B=(kappa,Z), u_C=(kappa,-Z),
    kappa=eps U²/gamma, Z=eps U/gamma !=0.

Use any good cross triple with supported A,B positions and off C0. Its value 1, using K_C0=1-L_C(c), says

    C(u_A,u_B,c)+B(u_A+u_B,c)-L_C(c)=0.

The left side is -gamma Z² c_y+3 gamma kappa Z c_z, hence Z V=3kappa. But V=-U implies Z V=-kappa, contradiction 4kappa=0.

### 2b. alpha=0

Now b0=eps and (5) gives e_B=e_C=1. Equation (6), without dividing by alpha, says

    (3V²+2UV+2 delta V/gamma)/gamma=-sigma,
    (3U²+2UV+2 delta U/gamma)/gamma=-sigma,

since gamma=sigma d². Subtract and divide by d to obtain delta/gamma=-3(V+U)/2. Thus

    Y_B=-eps(V²+3UV)/(2gamma), Z_B=-eps V/gamma,
    Y_C=-eps(U²+3UV)/(2gamma), Z_C=-eps U/gamma.

The same good cross equation as in 2a holds after averaging the two good choices of supported A index (change B support index to keep C0 fixed). It is linear in the A supported label; both B supported labels have the same w,h, and their K coordinates do not enter. Use L_C=Q_C(u_C,-)+B(u_C,-), Q_C=eps(y-Uz)², and gamma Z_B=-eps V. Dividing the resulting identity by eps c_z gives

    V(Y_B-Y_C) - (Y_C-U Z_C)(V-U)=0.

Substitute the displayed Y,Z values and divide by -eps d/(2gamma): the identity becomes

    V(V+U)+U²-3UV=(V-U)²=0,

contrary to d!=0. This completes the three-dependent case.

## 3. Exactly two dependent off pairs

Name them A,B, with first labels a,b. Write the independent off pair of row C as U+V, eps(U-V); U,V form a basis. All-off gives

    C(a,b,U)=1, C(a,b,V)=0.

For missing row A the cross-slice offsets are +/-a +/-V and +/-b +/-U. To see this, choose v=eps: A is active, B inactive, and the independent C pair contributes +/-V; the inactive B sign leaves the two active signs free. For v=-eps, B is active, A inactive, and C contributes +/-U. Similarly missing B gives +/-b +/-V and +/-a +/-U. The even identities give

    Q_A(a,V)=0, Q_A(b,U)=0,
    Q_B(b,V)=0, Q_B(a,U)=0,
    Q_A(a,a)=eps e_A, Q_B(b,b)=eps e_B.                (7)

In particular neither a nor b is parallel V. Let J_C be the swap of row C; it has eigenvalues eps on U and -eps on V. Equation (I) on C gives L_C-L_A=l_B J_C and L_C-L_B=l_A J_C. On row A, (L_C-L_A)(a)=-eps l_B(a). Thus l_B((J_C+eps I)a)=0 and hence l_B(U)=0 because a is not parallel V. Similarly l_A(U)=0. Consequently N=C(U,-,-) satisfies

    N(a,a)=N(b,b)=0, N(a,b)=1.

This already implies a,b independent. In their basis write

    U=u a+v b, V=r a+t b, Delta=u t-v r!=0.

We have r,t!=0 because V is parallel neither a nor b. Equation (7) implies u,v!=0 as well: if v=0 then Q_A(b,U)=0 forces Q_A(a,b)=0, contradicting Q_A(a,V)=0 with r Q_A(a,a)!=0; the other case is symmetric.

Put F=C(a,a,b), E=C(a,b,b), A0=C(a³), B0=C(b³). The all-off and N equations give

    F=t/Delta, E=-r/Delta,
    A0=-v F/u, B0=-u E/v.

In particular both contractions C(a,-,-), C(b,-,-) are nonsingular: in basis a,U the first is diagonal with entries A0,v, both nonzero; in basis b,U the second has entries B0,u.

Taking triple finite differences on the missing-B grid +/-d_A, +/-a, +/-U proves C(d_A,a,U)=0. The same-row equation gives C(d_A,a,a)=0, hence d_A=0 by nonsingularity. Likewise d_B=0. For d_C use the missing-A grid +/-a +/-V and missing-B grid +/-a +/-U; these give C(d_C,a,V)=C(d_C,a,U)=0, hence d_C=0. Thus the two effective supported labels in every row coincide.

### 3a. Mark in a dependent row

Name the mark A. The marked identity C(s,a,a)=0 and C(a,a,-) nonzero with kernel span(U) force s parallel U. By d_B=0, both supported w-vectors of B coincide, and the marked cross orthogonality puts them perpendicular under nonsingular M to both independent off vectors of C. Hence u_B=0, Q_B=B. Equation (7) now gives B(b,b)=eps e_B!=0 and B(b,V)=0. Canonical B has radical s parallel U; it has rank one since B(b,b)!=0. Therefore V parallel U, contradiction.

### 3b. Mark in the independent row

Normalize e_C=1. Its other supported w-vector is zero, so d_C=0 gives u_C=0 and L_C=0. The same-row and mixed equations (II) give

    B(U,U)-B(V,V)=eps,
    B(a,a)+B(b,b)=eps.                               (8)

By the marked cross orthogonality, M(u_A,b)=M(u_B,a)=0. Hence Q_A(s,b)=0 and Q_B(s,a)=0. If s and U were independent, Q_A(b,U)=0 from (7) would force Q_A(b,-)=0. But Q_A(a,V)=0 with r!=0 and Q_A(a,a)!=0 forces Q_A(a,b)!=0. Thus s parallel U, M proportional to N, and the canonical B has rank one with radical U by (8). Since a,b are the two isotropic lines of N, u_A=lambda b and u_B=mu a.

The marked equation l_C(s)=0 implies l_C(U)=0. From the L differences already found and the eigenvalue -eps on covectors annihilating U,

    L_B-L_A=eps(l_A-l_B).

Comparing (I) on a,b gives l_C(a)=l_B(a)-l_A(a) and l_C(b)=l_A(b)-l_B(b). As l_A(U)=l_B(U)=l_C(U)=0 and u,v nonzero, these imply l_A(a)=l_B(a) and l_A(b)=l_B(b). In particular A0=E, or u r=v t.

Use the good cross triples with C supported (zero w) and one dependent-row supported and the other off. If eps=-1, the two opposite off vectors give values e_A(1+H)=1 and e_A(1-H)=1 for the same scalar H (K_off=1-L_off(q)), so e_A=1, and similarly e_B=1. Now use the good triples with A,B supported and C off. With

    H=C(u_A,u_B,-)+B(u_A+u_B,-),

their equations are H(U+V)=H(eps(U-V))=e_A e_B-1 (since L_C=0). If eps=+1, they give H(V)=0 and H(U)=e_A e_B-1; if eps=-1, e_A=e_B=1 gives H(V)=H(U)=0. But C(a,b,V)=0 and B has radical U, so H(V)=0 implies lambda b+mu a parallel U, i.e. mu v=lambda u. Also H(U)=lambda mu. If lambda mu=0, both are zero (u,v!=0), so L_A=L_B=L_C=0, contrary to (I) on row C and l_B!=0.

We must therefore have eps=+1 and e_A e_B=-1. Finally add the two same-row equations from (7):

    e_A+e_B = B(a,a)+B(b,b)+lambda F+mu E.

Here lambda F+mu E=(lambda t-mu r)/Delta=0 by mu v=lambda u and u r=v t. The right side is +1 by (8), whereas the left side is zero. Contradiction.

## 4. Conclusion and scope

The previous swap-involution theorem excluded zero or one dependent off pair under t_A=t_B=t_C=1. Sections 2–3 exclude every remaining case, so the positive row-product branch is now uniformly impossible. The proof uses only the actual centered cubic, the exact 116-class consequences (I),(II), the good cross triples, and the marked outlier equations after the nonsingular contraction theorem. It does not use a finite-field cutoff, nor the transverse quartic coefficient, nor population counts. The only possible row-product pattern remaining is one positive and two negative (up to row permutation). The entire robust planar branch, deficient-span/rank gates, and D(C10^4) verification are not asserted solved here. Independent review requested; no change in original solution count.

# Analytic elimination of the five nonzero one-double relations

Agent 13, 2026-12-14/15, issue [#5262](https://github.com/FlareZ123/sniper/issues/5262).

## Result

Let V have dimension four over a field of characteristic different from two. Let T be a symmetric trilinear form, with rows A,B,C indexed by F2², satisfying the normalized G1–G4 identities below. Suppose A is a double row and B,C have rank at least three, with A+B and A+C spanning V.

**Theorem.** If B has rank three, its two difference vectors along A's repeated-pair direction are either (i) one zero and one nonzero, or (ii) both nonzero proportional vectors in the radical of T. In particular, if contraction by T is injective, B has exactly one repeated pair in that direction. The same holds for C if its rank is three.

This replaces the five nonzero normalized relation cases of [A103, section 4](one-double-complete-agent103.md) (blob 8f1dfe4c2e6e4400e51160b783822db6dbddfeed) by a characteristic-independent argument. Its rank/union hypotheses are those established in A103 section 3, not new assumptions on a hypothetical atom. It applies to the suitable full-rank compression in the [alternative integration](alternative-c10-integration-agent13.md). The zero-relation extension/terminal and basis-pair obligations are not claimed solved here. No new original problem or whole-original ACCEPT.

## 1. Notation and consequences of G1–G4

Use integer indices 0,1,2,3 in H=F2², with xor addition; let i=2j+h (j,h in {0,1}). Write

- A=(a,a,b,b), a_0=a, a_1=b;
- B=(u+v,u−v,w+x,w−x), means (u_0,u_1)=(u,w), differences (v_0,v_1)=(v,x);
- C=(s+p,s−p,t+q,t−q), means (s_0,s_1)=(s,t), differences (p_0,p_1)=(p,q).

Write T(y,z) for the covector T(y,z,−), and H_y for the symmetric contraction T(y,−,−).

G1 says T on any three distinct positions in one row is 1. G2 says T(A_i,B_j,C_(i xor j))=1. G3 says the sum over the four simultaneous xor translates of any triple (i,j,k) is 2. For G4, for d≠0 put ell_d(k)=0 on {0,d} and 1 elsewhere, and write P_X(d,c)=T(X_i,X_(i xor d)) for the pair of coset c=ell_d(i). With singleton Y_k and the other rows X,Z, G4 is

    P_X(d,c)(Y_k)+P_Z(d,1 xor c xor ell_d(k))(Y_(k xor d))=1.

These are precisely the identities used in A103. We give all consequences needed below, including their sign conventions.

Vary the two low signs independently in G2: for g=j xor k,

    T(a_g,u_j,s_k)=1,
    T(a_g,v_j,s_k)=T(a_g,u_j,p_k)=T(a_g,v_j,p_k)=0.

For g≠j xor k, two simultaneous translates in G3 are good and contribute 2; the other two have both low signs reversed, so their sum gives mean-mean plus the signed difference-difference equal to zero. Vary their sign product. Thus for all g,j,k,

    T(a_g,u_j,s_k)=1_{g=j xor k},
    T(a_g,v_j,p_k)=0.                                      (1)

The mean cross matrices for a,b are I,J respectively, with J the exchange matrix. In particular each means pair is independent.

Put P=T(a,b), L_B=T(u,w), M_B=T(v,x), L_C=T(s,t), M_C=T(p,q). A cross-group B pair with d=2 or 3 is

    L_B+delta M_B+sigma(T(v,w)+delta T(u,x)),
    delta=(-1)^(d−2), sigma=(-1)^h

where h is the low bit of its group-zero position. With C singleton in G4, its other pair is an A cross pair P; varying its coset changes the sign sigma, so T(v,w)+delta T(u,x) vanishes on C. With A singleton and a fixed C pair, flipping its low bit changes the B pair coset, while A's value and C's covector do not change; hence the same expression vanishes on A. The assumed full span of A+C, and both signs delta, give

    T(v,w)=T(u,x)=0,   T(p,t)=T(s,q)=0.                   (2)

The C equalities follow by interchanging B,C and using A+B.

G1 in B now implies

    T(u,u,w)=T(u,w,w)=1,   T(v,v,x)=T(v,x,x)=0,           (3)

by comparing the two signs of the third position in triples containing a whole repeated-direction pair, and using (2). The corresponding identities hold in C.

Cross-direction G4 with C singleton now reads

    P(s_j+sigma p_j)+(L_B+delta M_B)
                       (s_(1−j)+delta sigma p_(1−j))=1.

Average/difference in sigma and then use both signs delta. This gives

    P(s_j)+L_B(s_(1−j))=1,   M_B(s_j)=0,
    L_B(p_j)=0,              P(p_j)=−M_B(p_(1−j)).        (4)

Interchange B,C to get the analogous equations. Cross G4 with A singleton similarly gives

    L_B(a_g)+L_C(a_(1−g))=1,
    M_B(a_g)+M_C(a_(1−g))=0.                             (5)

Finally d=1 G4 with singleton C in group j and A pair in group g uses the B pair in group k=1 xor g xor j. Its B covector is T(u_k,u_k)−T(v_k,v_k). Comparing low signs,

    T(a_g,a_g,s_j)+T(u_k,u_k,s_j)−T(v_k,v_k,s_j)=1,
    T(a_g,a_g,p_j)=T(u_k,u_k,p_j)−T(v_k,v_k,p_j).          (6)

The analogous equations with B singleton use the C pair. No rank or coordinate enumeration is used in (1)–(6).

## 2. Rank-three relation and elimination of the shear

Suppose B has rank three. Swap its groups if needed (a compatible binary relabeling of another row preserves all identities) so that u,w,v are independent. Write x=r u+r' w+z v. Applying T(u,w,−) to x, (2)–(3) give r+r'=0, hence

    x=r(u−w)+zv.                                         (7)

If z=0, T(a,x,t)=0 and (1) imply r=0. We first exclude r≠0, so z≠0. The good mixed equations of G2 and (7) give the following cross matrices on a,b versus s,t:

    T(v,−,−): [[0,r/z],[r/z,0]],
    T(x,−,−): [[r,0],[0,r]].

Both are invertible. For the first matrix, use T(v,a,s)=T(v,b,t)=0 directly and substitute x in T(x,a,t)=T(x,b,s)=0. For the second, substitute (7) in the two remaining entries.

We show M_C=0. If C has rank four, (2) and (3) show M_C vanishes on its basis s,t,p,q. If C has rank three, choose p outside the means plane by exchanging its groups if necessary; this can be done without exchanging the B groups, by simultaneously exchanging the A groups. The displayed invertibility for H_v and the difference-difference equations in (1) show that the coefficients of s,t in q must vanish. Thus q=z'p. (Equivalently this holds in either orientation of the C groups.) If z'=0, M_C=0. Otherwise suppose M_C≠0. From (2)–(3), T(p,s)=T(p,t)=0 and T(p,p,p)=0. Therefore M_C=z'T(p,p) vanishes exactly on the three-space spanned by s,t,p. By the exchanged (4), u,w lie in this space. There is some a_g outside it, since A+C spans V. For that a_g, T(p,p,a_g)≠0. The good mixed equations, using q=z'p≠0, give T(p,a_g,u)=T(p,a_g,w)=0. In the basis s,t,p this forces u,w into span(s,t). But T(v,w)=0 and the invertible cross matrix of H_v then force w=0, contradicting mean independence. This proves M_C=0.

M_B annihilates the B three-space by (2)–(3) and annihilates A by (5); hence M_B=0 as well.

Set l=u+(z/r)v and e=l−w, so x=r e. The three vectors l,e,v are independent. We have T(v,e)=0 from M_B=0, T(v,l)=0 from T(v,w)=0, and T(l,e)=0 from T(u,x)=0 and T(v,e)=0. Consequently H_v has kernel containing span(l,e), and H_x has kernel containing span(l,v). The two invertible cross matrices above show that both kernels have exactly dimension two. In each contraction, its covectors at a,b span its row space. Since (1) says T(a_g,v,p_j)=T(a_g,x,p_j)=0, both p,q belong to both kernels, hence to span(l).

At least one of p,q is nonzero, since C has rank at least three. If p≠0 then T(p,t)=0 implies T(l,t)=0; but T(a,l,t)=1 by the displayed cross matrix and (1). If q≠0 then T(s,q)=0 implies T(l,s)=0; but T(a,l,s)=1. Contradiction. Thus r=0 in (7).

## 3. Elimination of nonradical proportional differences

Now x=zv. If z=0 the row has exactly one repeated pair as desired. Assume z≠0. Equations (2)–(3) show

    T(v,u)=T(v,w)=0,    T(v,v,v)=0.

The good mixed identities for both groups, and the difference-difference identities, give

    T(v,a_g,C_i)=0 for all g,i.                           (8)

First suppose M_B≠0. Since M_B=zT(v,v) vanishes on the B three-space, this space is its kernel. The means s,t lie there by (4). Choose a_g outside the B three-space; then T(v,v,a_g)≠0. In the basis u,w,v, equation (8) puts s,t in U=span(u,w). The C means span exactly U by independence.

By (5), M_C≠0, so C cannot have rank four (the preceding rank-four argument is unconditional). By the shear exclusion already proved, its rank-three relation must be proportional; in the notation with p outside U we have q=z'p with z'≠0. In particular T(p,U)=0. If p belonged to the B three-space, write p=u_*+k v with u_* in U and k≠0. Then (1) and T(v,U)=0 imply k T(v,v,a_g)=0 for both g, contrary to M_B≠0 and full span. Thus

    V=U direct sum W,  W=span(v,p),  T(U,W)=0.             (9)

We next show that coinciding mean planes are impossible under (9). Express the C means as the B means times an invertible 2-by-2 matrix M, and put N=M^{-1}. The matrices of H_a,H_b on U are N,JN by (1). Symmetry forces N and JN symmetric, so write

    N=[[alpha,beta],[beta,alpha]], M=[[R,S],[S,R]].

By (3), L_B(u)=L_B(w)=1 and L_C(s)=L_C(t)=1. Consequently L_C(u)=L_C(w)=alpha+beta. Equations (4) and its interchange give

    P(u)=P(w)=1−(alpha+beta),
    (R+S)(1−(alpha+beta))+(R+S)=1.

Since (R+S)(alpha+beta)=1 and the characteristic is not two, R+S=alpha+beta=1. From (5) we have beta+R=1 and alpha+S=1 (the off-diagonal entries of the C contractions are those of M and MJ). Hence M=N. Then M²=I and R+S=1 imply 2RS=0, so M=I or J.

For M=I choose h=a; for M=J choose h=b. In either case H_h restricted to U is I. Apply (6) with g=0 in the first case and g=1 in the second: the B pair is in the group opposite to the B mean equal to s_j. By (3) its mean-square contribution is 1, and its difference-square contribution is zero by (9). Thus T(h,h,U)=0. Writing h=h_U+h_W according to (9), this says H_h(h_U,U)=0. Its restriction to U is nonsingular, so h_U=0. But (9) then gives H_h|_U=0, contradiction. This excludes M_B≠0.

Therefore M_B=0. The contraction H_v annihilates the B three-space, by (2) and z≠0. If H_v is nonzero it has rank one and kernel that three-space. Some a_g is outside the kernel. A nonzero symmetric rank-one form is a nonzero scalar times the square of a defining covector of its kernel; thus H_v(a_g,−) has exactly the same kernel and H_v(a_g,a_g)≠0. From (8) every C_i belongs to the B three-space. Use (6) with B singleton in the group whose difference is v, A pair in group g, and the corresponding C pair. Its difference equality gives

    T(a_g,a_g,v)=T(s_k,s_k,v)−T(p_k,p_k,v)=0,

since the C means and differences belong to the kernel of H_v. This contradicts H_v(a_g,a_g)≠0. Hence H_v=0: both proportional differences are in the radical. Injective contraction excludes this case. This proves the theorem.

## 4. Scope and effect on the proof chain

The proof uses only (1)–(6), the four-dimensional rank/union conditions and characteristic not two. It does not use centered linear coefficients, a particular finite-field ordering, pair-domain enumeration, contraction-rank assumptions for other compressions, or a zero-sum-free hypothesis beyond the established G-identities.

For p=5 and the injective initial compression, A103's normalized relation list was (r,−r,z) equal to (0,0,0), (0,0,1), (0,0,2), (1,4,1), (1,4,2), (2,3,1). All but (0,0,0) now have a uniform written exclusion. In the rank-three/rank-three branch both nondouble rows necessarily have exactly one aligned repeated pair. The rank-three/rank-four branch remains open *in this analytic replacement*; it was covered computationally in A103. This note does not claim that the 256 remaining moment tuples or their actual-position terminal are new. No external novelty or full formal verification claim.

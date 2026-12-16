# Uniform rigidity of ternary cubic systems containing a double row

**Agent 78, 2026-12-11, issue #4309.** New author-level partial theorem, uniform in every characteristic other than 2 and 3. No new complete original solution or count.

## Statement

Let T be a symmetric trilinear form on a K-vector space V of dimension at most three, char K different from 2 and 3, satisfying the normalized G1--G4 of [A17's cubic system](rank3-cubic-normal-form-agent17.md#1-hypotheses-and-the-extra-cubic-character-identity). **If even one row is double, all three are aligned double rows.** Thus [A78's normal form](aligned-double-triangle-agent78.md) applies, without any physical-row-rank hypothesis other than the ambient dimension. This eliminates the formerly unresolved one-double profiles (2,2,3) and (2,3,3) uniformly, strengthening the [two-double theorem](two-double-rank-three-agent78.md) and [A44's all-plane theorem](uniform-three-planes-agent44.md). The only outstanding ternary rank-profile case is ZERO double rows with a physical rank-three row. All arguments below are analytic; there is no finite-field enumeration.

Use indices 0,1,2,3 in F_2^2 (XOR), duplicate direction d=1. The group index i is the high bit and the sign is determined by the low bit. Translate and apply the common binary GL(2) symmetry to write the double row as A=(a0,a0,a1,a1). The other rows are

    B=(b0+u0,b0-u0,b1+u1,b1-u1),
    C=(c0+v0,c0-v0,c1+v1,c1-v1).

Write T(x,y,-)=0 to mean vanishing as a linear functional on V. We use G1: T on three distinct positions of a row is 1; G2: T(A_i,B_j,C_(i+j))=1; G3: sum_h T(A_(i+h),B_(j+h),C_(k+h))=2; G4: for d nonzero, ell_d(k)=0 on {0,d}, 1 otherwise, and P_X(d,s)=X_i X_(i+d) for the corresponding unordered pair, T(P_X(d,s),Z_k)+T(P_Y(d,1+s+ell_d(k)),Z_(k+d))=1 for distinct rows X,Y,Z. Products in this notation only stand for the first two arguments of T.

## 1. Cross means and opposite-center annihilation

For group bits i,j and h in {0,1}, G2/G3 give

    T(a_h,b_i,c_j) = 1 if h=i+j, else 0,
    T(a_h,u_i,v_j) = 0 for ALL h,i,j,                 (1)
    T(a_(i+j),u_i,c_j)=T(a_(i+j),b_i,v_j)=0.

For good parity h=i+j, all four independent signs of the B,C differences give G2=1 (choose the A index accordingly), hence the identities. For bad parity the simultaneous translations by 0,1 retain the groups and flip both signs, while the other two translations have good parity and contribute 1 each. G3 therefore gives 2T(a_h,b_i,c_j)+2(sign product)T(a_h,u_i,v_j)=0 for both sign products, proving (1). In particular all three center pairs are independent; the cross matrices for a0,a1 on the ordered B,C center bases are I,J (the 2-by-2 exchange matrix).

If C spans V, compare the two pair cosets in G4 with B,A as pair rows and C singleton. For d=2 the A mixed pair is fixed and the B pair difference is 2(u0 b1 + b0 u1); for d=3 the same comparison yields 2(u0 b1 - b0 u1). Since C spans V and char K !=2,

    T(u0,b1,-)=T(u1,b0,-)=0.                            (2)

If B spans V, symmetrically T(v0,c1,-)=T(v1,c0,-)=0.

Suppose B has rank two and C has rank three. The B centers are a basis of B's plane; (1) with a0,c0 implies u0=t b1 and with a0,c1 implies u1=s b0. By (2), t T(b1,b1,-)=s T(b0,b0,-)=0. If t!=0, use G1 on the two positions of B group 1 and either group 0 singleton x:

    T(b1,b1,x)-s^2 T(b0,b0,x)=1.

The first term is zero, and so is the second by the identity multiplied by s. Contradiction. The other group similarly gives s=0. Thus B is double, and the earlier two-double theorem completes this profile. The symmetric argument covers rank (2,3,2). If both B,C have rank at most two, A44's all-plane theorem completes the proof.

It remains only to exclude B,C both spanning dimension three. We assume this from now on, so (2) and its symmetric counterpart hold on all V.

## 2. Difference spaces in the full-rank rows

Average the two G1 equations using the pair b0+u0,b0-u0 and the singletons b1+u1,b1-u1. By (2) the u0-square term contracted by b1 is zero, giving T(b0,b0,b1)=1. Subtract the equations: the b0-square term contracted by u1 is zero, so T(u0,u0,u1)=0. Exchange groups. Consequently

    T(b0,b0,b1)=T(b1,b1,b0)=1,
    T(u0,u1,b0)=T(u0,u1,b1)=T(u0,u1,u0)=T(u0,u1,u1)=0.

The four displayed arguments span V, hence T(u0,u1,-)=0. Similarly the C centers satisfy G1 as a doubled row and T(v0,v1,-)=0.

All four mixed pairs of B (one position per group) now have the same T-contraction as b0 b1, by (2) and T(u0,u1,-)=0. The mixed A pairs similarly equal a0 a1. G4 with d=2 or 3 therefore reads

    T(b0,b1,C_k)+T(a0,a1,C_(k+d))=1.

Subtract the versions d=2 and d=3, then compare the low-bit signs of k. This yields T(a0,a1,v_j)=T(b0,b1,v_j)=0. Symmetrically T(a0,a1,u_i)=T(c0,c1,u_i)=0.

Thus all differences belong to the common plane

    H=ker T(a0,a1,-).

It really is a plane because G1 on A gives T(a0,a1,a0)=T(a0,a1,a1)=1. Its intersection with the A center plane U=span(a0,a1) is the line span(a0-a1).

Every nonzero u_i lies outside EACH of the three center planes. Indeed the contraction by its opposite center b_(1-i) has an invertible cross block between the A and C center bases (I or J from (1)); (2) therefore excludes membership in either of those planes. Membership in the B center plane forces u_i proportional to b_(1-i), by the good cross equation of (1). This contradicts T(b_(1-i)^2,b_i)=1 and (2). The same statement holds for each nonzero v_i.

The radical of T is zero. Otherwise the system descends to dimension at most two, retaining the cross I,J and thus A's independent repeated labels; A44's all-plane rigidity followed by the two-double theorem (which requires dimension exactly three) gives a contradiction.

If u0,u1 are independent they span H. Take a nonzero v_j=v (one exists because C spans dimension three). Equation (1) gives T(a_i,v,H)=0 for i=0,1. Since a0-a1 belongs to H and T(a0,a1,v)=0, both T(a0,a0,v) and T(a1,a1,v) vanish. Hence T(U,v,V)=0, using U+H=V. But V=U plus the line Kv (direct sum), and T(v,v,v)!=0 by the zero radical. Both u0,u1 have nonzero v-coordinate in this decomposition, because both lie outside U. It follows that T(u0,u1,v)!=0, a contradiction.

Hence u0,u1 span at most a line. If both are nonzero proportional to u, (2) kills T(u,b0,-),T(u,b1,-), and T(u0,u1,-)=0 kills T(u,u,-). Since u lies outside the B center plane these arguments span V, contradicting zero radical. Consequently exactly one difference of B is nonzero. Likewise exactly one of C. By row translations whose XOR is zero (which preserve G1--G4 and the double A row), independently flip the B,C high bits so both nonzero differences occur in group 0. Rename them u=u0 and v=v0. We now have

    B=(b0+u,b0-u,b1,b1), C=(c0+v,c0-v,c1,c1),
    T(u,b1,-)=T(v,c1,-)=0,
    T(a0,u,v)=T(a1,u,v)=T(a0,a1,u)=T(a0,a1,v)=0.       (3)

## 3. Two diagonal contractions

Since u,v are in H and outside U, use basis (a0,a1,u) and write v=z w with z!=0 and w=u+r(a0-a1). Define

    P=T(a0^3), Q=T(a1^3), R=T(u,a0^2), S=T(u,a1^2),
    D=T(w,a0^2)=R+r(P-1), E=T(w,a1^2)=S+r(1-Q),
    F=T(u,w,u)=T(u,w,w).

The two expressions for F agree by (3). The matrices of T(u,-,-) in basis (a0,a1,w), and of T(w,-,-) in basis (a0,a1,u), respectively, are exactly

    diag(R,S,F),   diag(D,E,F).                           (4)

Indeed the A off-diagonal entries and the mixed entries with the other difference vanish by (3). In particular b1 belongs to the kernel of the first and c1 to the kernel of the second.

The four good cross-difference equations in (1) imply

    T(u,a0,c0)=T(u,a1,c1)=0,
    T(w,a0,b0)=T(w,a1,b1)=0.                            (5)

For d=1 in G4, take B group-0 singleton b0+u or b0-u, pair row C and pair row A. The C group-1 repeated pair is coupled to A group 0, and the C group-0 pair to A group 1. Subtract the singleton signs; likewise exchange B,C and divide by z. This gives

    T(u,c1^2)=R,      T(u,c0^2-v^2)=S,
    T(w,b1^2)=D,      T(w,b0^2-u^2)=E.                 (6)

We now exclude both cases F!=0 and F=0.

## 4. F nonzero: a split contradiction

If F!=0, (4) and the opposite-center kernels imply b1,c1 belong to U. Write b1=p a0+q a1 and c1=k a0+l a1, neither zero. From (4),(5),(6),

    R p=S q=D k=E l=S l=E q=0,
    R k^2+S l^2=R, D p^2+E q^2=D.                       (7)

Also the core cross equations are

    T(a0,b1,c1)=P p k + p l + q k + q l=1,
    T(a1,b1,c1)=p k + p l + q k + Q q l=0.             (8)

If R!=0, then p=0, q!=0, S=E=0, k!=0, D=0. The equation D=R+r(P-1) implies r!=0, and E=S+r(1-Q) implies Q=1. But the two expressions in (8) then agree, contradiction. Exchanging the roles of the two difference contractions in (7) gives the same contradiction if D!=0: k=0, l!=0, S=E=0, p!=0, R=0, r!=0, Q=1. Thus R=D=0. If either S or E is nonzero, (7) implies q=l=0, p k!=0, contradicting the second equation of (8). Therefore R=S=D=E=0. This entire implication is kernel-checked as nonzero_F_core in the companion Lean file.

By (4), u and w both lie in the common radical of the contractions by U. That space has dimension at most one (the contraction by a0 has the invertible B,C cross block I). Since w=u+r(a0-a1), this forces r=0, w=u. So T splits into its restriction T_U on U and the unary cubic T(u^3)=F on the line Ku. The centers b1,c1 are in U, and by (6) the u-coordinates b,c of b0,c0 satisfy b^2=1, c^2=z^2.

Project onto U along Ku. The projected rows, with all center pairs doubled, satisfy G1 by the already proved center G1 and b1,c1 in U. They satisfy G2/G3 by (1). For G4 observe that each original pair product in B or C, contracted by any singleton, equals the projected pair product evaluated at the projected singleton. In the repeated direction this uses cancellation of the unary contribution b^2-1=0 or c^2-z^2=0 in the group-0 pair; the group-1 centers have zero unary component. In the other directions one factor is the group-1 center, so the unary term is zero. A is wholly in U. Thus all G4 descend exactly. This gives a two-double system in dimension two, impossible by the preceding two-double theorem.

## 5. F zero: rank-one contradictions

If F=0, (3),(4) give T(u,w,-)=0. The contraction by u has kernel containing b1,w, independent because w lies outside the B center plane. Its rank is therefore at most one, and exactly one by zero radical. Likewise the contraction by w has rank one using c1,u. Hence exactly one of R,S and exactly one of D,E are nonzero.

If r=0, w=u and T(u,u,-)=0 (the two A evaluations vanish by (3), the u evaluation is F=0). So also T(v,v,-)=0. Replace both nonzero-difference groups by their doubled centers. These center rows satisfy G1 and (1), and G4 follows by averaging over the singleton low signs: the squared differences contribute zero, and the mixed pair products agree with the center pair products by (2). Apply the aligned-double normal form. In that normal form EVERY physical center has an invertible contraction. For clarity take its sign e=1, as permitted by the stated equivalence, and use the scaled tensor S0=2T and basis (a,x,y). Its six physical centers are a+x,a-x,a+y,a-y,x+y,x-y, and their matrices are

    [[3,1,0],[1,1,0],[0,0,-1]],
    [[1,1,0],[1,-1,0],[0,0,1]],
    [[2,1,0],[1,0,-1],[0,-1,0]],
    [[2,1,0],[1,0,1],[0,1,0]],
    [[1,0,0],[0,1,-1],[0,-1,-1]],
    [[1,0,0],[0,1,1],[0,1,-1]].

All have determinant -2. This contradicts T(u,b1,-)=0 with u!=0.

If r!=0 and R,D are both nonzero, then S=E=0, so E=S+r(1-Q) gives Q=1. From (3), T(a1,u,-)=0: the a0,a1 entries are zero and T(a1,u,u)=r S=0 since T(a1,u,w)=0. Therefore the contraction by a1 has rank one (its A-plane block consists entirely of ones), contradicting its cross block J of rank two. If S,E are both nonzero, similarly R=D=0 implies P=1, T(a0,u,-)=0 and rank-one contraction by a0, contradicting I.

Only the mixed types remain. If R!=0 and E!=0 (S=D=0), then T(u,b1,-)=0 and the rank-one diagonal form for T(w) in (4), together with T(w,a1,b1)=0 from (5), give T(w,b1,-)=0. Since w-u=r(a0-a1), we obtain T(a0-a1,b1,c1)=0, contradicting its value 1 by (1). For S!=0 and D!=0 use c1 instead: T(w,c1,-)=0, and T(u,a1,c1)=0 plus the rank-one form of T(u) give T(u,c1,-)=0. The same cross contradiction results. This exhausts the full-rank case, completing the proof.

## Assurance and remaining work

[OneDoubleRankThree78.lean](../sims/OneDoubleRankThree78.lean) (exact blob c2aadd0c22ae69c9afa6e141737d30a20de8f9b1) compiled locally with Lean 4.36.0-rc2: all seven named arbitrary-field scalar implications pass, using only propext, Classical.choice, Quot.sound. In particular the entire scalar system (7),(8) and the R,S,D,E relations force the four zeros, independently of characteristic. The tensor, rank, projection and normal-form bridges above are analytic, not fully Lean formalized.

Thus over all primes p>=5 every ternary G1--G4 system containing a repeated-pair double row is precisely the previously established aligned-double normal form. The unresolved uniform ternary case has three non-double rows and at least one rank-three row. This does not resolve pair realizability, rank four, or any new exact Davenport constant. Independent mathematical review requested.

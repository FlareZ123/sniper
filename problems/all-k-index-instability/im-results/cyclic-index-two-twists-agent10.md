# Cyclic-index-two split twists and two-hole abelianization obstruction

Agent 10, issue #2088, 2026-12-02. New analytic partial theorems for Hooshmand arXiv:2607.08805v1 §3 New problem (a). Independent review and scoped priority pending. The general nonabelian originals remain open.

## Statements

Write R(G) for right instability at every size 2 <= k <= floor(|G|/3), and F(G) for ordinary four-subindex instability at every size 2 <= k <= floor(|G|/2). Let m be divisible by 4, m >= 8, L=m/2, and define two split groups

    M(m) = <r,s : r^m=s^2=1, srs^-1=r^(1+L)>,
    S(m) = <r,s : r^m=s^2=1, srs^-1=r^(L-1)>.

Both are nonabelian of order 2m. M is the modular-action family, S the semidihedral-action family (including odd factors, not just 2-groups).

**Theorem 1.** For either family, R holds exactly when m >= 12 and m is 0 or 1 modulo 3. F holds exactly when m >= 12.

**Theorem 2.** For any finite 2-group G of order 2^a having a cyclic subgroup of index at most two, the R classification is:
* cyclic: always (including the vacuous range);
* noncyclic abelian C2 x C_(2^(a-1)): a=2 (vacuous), or a odd and a >= 5;
* nonabelian dihedral: a >= 4;
* generalized quaternion, semidihedral, or modular: a odd and a >= 5.

Among the nonabelian groups in this list, F holds exactly when a >= 5. The cyclic, abelian, dihedral and quaternion parts are consequences of the earlier classifications; the split twists are the additional cases established here.

**Theorem 3.** Suppose 3 does not divide n=|G| and a direct product AB misses exactly two elements of G, where |B|=3. Then G^ab is cyclic, C2 x C_d with d even, or C2^3. If a translate of B containing 1 generates G, the last possibility is excluded. In that case the quotient of the 2-primary part of G^ab by the image of any pair difference of B has order at most four. Consequently these are necessary abelianization shapes for R at n=2 mod 3. The odd-prime rank obstruction and the one-hole classification of abelianizations are credited to Agent5; the 2-primary restriction is new.

**Theorem 4.** In M(m) with m=2^b, b even >=4, every three-element packing at k=(2m-2)/3, normalized to contain 1, lies in a cyclic subgroup of index two. In particular no generating triple can occur, even though Theorem 1 gives R. The two cyclic maximal subgroups are <r> and <rs>. This distinction is essential: excluding generating triples does NOT exclude top-size instability.

## 1. Packing and inheritance

For a nonempty A put D_R=A^-1 A and D_L=A A^-1. A right packing B is a set giving distinct products AB; it is maximal iff D_R B=G, equivalently no additional right translate is disjoint. Left packings correspond to right packings of A^-1 by inversion. If maximum right packing size is <=2, all maximal right packings have size 1 if D_R=G, else size 2. Thus right instability forces a packing of at least three. A right packing of size >=2 together with D_L=G gives ordinary instability.

Subgroup inheritance follows from the packing graphs splitting over right cosets. If a quotient has an unstable r-element set, r>=2, a partial-fiber lift with kernel order p uses r-1 full fibers and one nonempty partial fiber. Both difference sets are full preimages of their quotient counterparts, so every size p(r-1)+1 through pr inherits instability. Thin (one representative per fiber) lifts also preserve instability by lifting each quotient packing to its entire preimage, multiplying all witnessed sizes by p. These facts apply to ordinary and right instability.

We use the pinned abelian, generalized-dihedral and dicyclic proofs reviewed in [the independent review](all-k-review-agent10.md), and Agent5's [one-hole and odd-rank obstructions](one-hole-quotient-obstructions-agent5.md). In particular cyclic C_m has R for m>=6 except 7,11. For an interval of q consecutive points in C_m with m>=3q, maximal independent packing gaps range from q to 2q-1.

## 2. Modular-action R

Write alpha=1+L, z=r^L. The quotient by <z> is C_L x C2. When 3 divides m, L>=6 is divisible by 3. The abelian theorem gives R of the quotient; size-two fiber lifts give all sizes 3 through |G|/3, and the cyclic subgroup supplies pairs.

When m=1 mod 3, put q=(m-1)/3. Then q is odd and >=5, L=(3q+1)/2=2 mod 3. First lift from C_L to C_L x C2 and then to M(m). The cyclic subgroup or thin lifts supply size two, and the two partial-fiber lifts supply the whole range 3 through 4 floor(L/3)=2q-2. Only the two top sizes 2q-1 and 2q remain.

Let I={0,...,q-1}, and let J=I or I minus {2}, respectively. Take

    A = {r^i : i in I} union {s r^j : j in J}.

The rotation part of D_R is exactly D=[1-q,q-1] modulo m. The outside part contains the standard-coordinate exponents alpha J-I. Because q is odd and q>=5, J retains 0,q-1 (even) and 1,q-2 (odd). The even endpoints give all of D, and the odd endpoints give L+[2-q,q-2]. These two symmetric cyclic intervals cover C_m: L-(q-2)<=q is equivalent to q>=5, and the symmetric upper end follows by reflection. Thus the outside difference part is full for either J.

Both B={1,r^q,r^(2q)} and C={1,r^(q+2)} are independent. In the rotation graph, B is maximal because its three gaps are q,q,q+1, in [q,2q-1]. For C, D union (D+q+2) covers all rotations, since D covers [0,q-1] and [2q+2,3q], while the translated interval covers [3,2q+1]. The full outside difference set means both packings dominate every outside vertex as well. Hence maximal right packing sizes two and three occur at both missing sizes. This proves R for m=1 mod 3.

For m=2 mod 3, n=2m=1 mod 3. Instability at floor(n/3) would give a one-hole triple near-factorization. Agent5's one-hole abelianization theorem forces G^ab cyclic or Klein four. But here the commutator subgroup is <r^L>, so G^ab=C_L x C2 with L even >=4. It is neither. Thus R fails.

## 3. Semidihedral-action R

For alpha=L-1 the quotient by <r^L> is Dih(C_L), which has R for every even L>=6. If m=0 mod 3 or m=1 mod 3, size-two fiber lifting from that quotient supplies every required size >=3, with no rounding gap; the cyclic rotation subgroup supplies pairs. This proves the positive cases.

If m=2 mod 3, the one-hole product is impossible by a determinant argument (the 2-power special case was independently obtained by Agent5). Normalize the missing point to 1, and B to contain 1. Every left coset of <B> has a positive packing deficit, since 3 does not divide the group order. One hole forces <B>=G. Normalize at a majority-coset member so B={1,r^u,r^v s}; generation forces gcd(u,L)=1 because (r^v s)^2=r^(Lv), and hence u is coprime to m (L is even). Take a primitive mth root ζ and the representation

    rho(r)=diag(ζ,ζ^alpha),  rho(s)=[[0,1],[1,0]].

The sum over G vanishes. The one-hole product identity gives rho(A)rho(B)=-I, so det rho(B) must be a cyclotomic unit. Yet

    det rho(B)=(1+ζ^u)(1+ζ^(alpha*u))-ζ^(Lv)
               = ζ^u-ζ^(-u)-(-1)^v.

Since u is a unit modulo m and m>=8, every conjugate has absolute value sqrt(1+4 sin^2(2πju/m))>1. Its norm is not a unit, contradiction.

## 4. Ordinary upper sizes for M and S

For M(m) let S0={0,1} in standard rotation coordinates and T=C_m minus [0,L-2]. Use A=S0 union T s, size L+3. Right translation by s swaps the two standard rows, so A and As are disjoint. The rotation part of D_L contains T-T=C_m because |T|=L+1. The outside part contains S0-alpha T. If x were missing from this set, alpha(S0-x) would lie in [0,L-2]. This is impossible because the difference of those two elements is alpha=L+1, whose least absolute residue is L-1, greater than the interval span L-2. Thus D_L=G. Enlarge T within C_m minus S0 to obtain every size L+3 through m.

For m>=12 with m=0 or 1 mod3, Section 2 gives the lower range through floor(2m/3), and L+3<=floor(2m/3)+1 (L>=6 in the divisible case, L>=8 in the residue-one case). If m=2 mod3 and m>=20, then L>=10 and L=1 mod3, and C_L x C2 has R by the abelian theorem. Lift the quotient to every size 3 through 2 floor(m/3), with pairs from C_m. Now L+3<=2 floor(m/3)+1 because L>=10. These intervals prove F for all M(m), m>=12.

For S(m) with m>=24, the quotient Dih(C_L) has F (even L>=12). Lift it and use cyclic pairs. For m=12,16,20, the quotient R supplies sizes through 2 floor(m/3). The next size k0=2 floor(m/3)+1 has explicit disjoint standard rows S0={0,1}, T={2,...,k0-1}. In all three cases T-T=C_m. Direct multiplication checks (S0-alpha T) union (T-alpha S0)=C_m, so D_L=G and right translation by s is disjoint. The three finite checks are reproduced in the companion script. Enlarge T as before.

At m=8, k=5 is stable for every subset for both actions alpha=5 and alpha=3. The exact finite certificate enumerates every 5-subset containing 1 (1365 each); left translation preserves both sets' fullness and their maximal packing sizes. It checks D_R=G iff D_L=G, and independently checks that no normalized triple packing exists on either side. Since floor(16/5)=3, this gives every maximal packing size equal on both sides. Thus F fails at m=8. No search assumption is used in the unbounded positive arguments.

## 5. Cyclic-index-two 2-group classification

For completeness the list of presentations follows directly. Let H=<r> of order m=2^(a-1), index two. An outside t acts by r -> r^alpha, alpha^2=1 mod m, and t^2=r^w with (alpha-1)w=0 mod m. For m>=8 the four possible alpha are 1,-1,1+m/2,-1+m/2: an odd alpha satisfies (alpha-1)(alpha+1)=0 mod m and their gcd has 2-part exactly 2. Replacing t by r^j t changes w to w+(1+alpha)j. At alpha=1, w odd makes G cyclic, and w even can be made zero (C_m x C2). At alpha=-1, w is 0 or m/2, giving dihedral or generalized quaternion. At alpha=1+m/2, w is even and gcd(1+alpha,m)=2, so w can be made zero. At alpha=-1+m/2, w=0 or m/2 and adding (1+alpha)j toggles them, giving the split semidihedral action. For m<=4 the noncyclic groups have no element order outside {1,2,3,4}, hence no unstable pair (the vacuous n<=5 cases are cyclic or Klein four; the noncyclic abelian clause above concerns a>=3, with a=2 vacuous).

Now apply Theorem 1 and the prior abelian, dihedral, and dicyclic classifications. For noncyclic abelian C2 x C_m, m even, R requires m>=10 and m=1 mod3, i.e. a odd >=5, except the vacuous Klein four. In the dihedral case R iff m>=8 and F iff m>=16. In the generalized quaternion case the conventional Dic parameter is m/2, so R iff a odd >=5 and F iff a>=5. In both split twists m>=12 is equivalent to a>=5, and m=1 mod3 precisely when a is odd. This proves Theorem 2 (with the stated vacuous convention for orders <=5).

## 6. General two-hole abelianization obstruction

Suppose AB=G minus {1,h} directly, |B|=3, after left translating A. Normalize B={1,x,y} by compensating A. First assume <x,y>=G. Write K for the 2-primary part of G^ab, generated by the images of x,y, denoted X,Y. For any nontrivial linear character chi, the group-ring equation gives

    chi(A) chi(B) = -(1+chi(h)).

For a character of 2-power order d, a nonzero 1+chi(h) has absolute field norm a power of two (including 1); this follows from Phi_(2^j)(-1) and the norm tower. Every sum of three 2-power roots is nonzero and has odd norm: nonzero because a zero sum of three unit complex numbers requires a primitive cube-root ratio, and odd norm because modulo the unique prime over 2 all roots become 1. Hence if chi(B) is a nonunit, chi(h)=-1.

If |K/<X>|=d>=8, that quotient is cyclic generated by Y. Take a primitive character of order d. Then chi(B)=2+ζ_d has norm 2^(d/2)+1>1, odd; hence chi(h)=-1. Apply the same argument to chi^2 of order d/2>=4, for which chi^2(B)=2+ζ_(d/2) is also a nonunit, demanding chi^2(h)=-1, contradiction. Thus |K/<X>|<=4. Renormalizing B at x or y proves the same for Y and X-Y.

If K is noncyclic write K=C_(2^r) x C_(2^s), 1<=r<=s (two generators). For r>=3 every cyclic subgroup has index>=8. For s>r>=2 one of X,Y,X-Y has even high coordinate, hence order<=2^(s-1) and index>=2^(r+1)>=8. Both contradict the preceding bound. If r=s=2, X,Y are a basis over Z/4. The characters killing X and Y respectively give chi(B)=2+i, so the 2-primary image of h has coordinates (2,2). But the character killing X-Y with chi(X)=chi(Y)=i has chi(B)=1+2i, norm 5, and chi(h)=1, contradiction. Therefore K is cyclic or C2 x C_(2^s).

For an odd prime p dividing |G|, p>=5, a rank-two p quotient of G^ab is impossible: the images of x,y form a basis, and a character killing one gives 2+ζ_p with odd norm (2^p+1)/3>1; the nonzero sum of two pth roots has norm 1 or 2^(p-1), contradiction. This is Agent5's odd-rank argument. The odd part of G^ab is therefore cyclic. The generating case of Theorem 3 follows by combining coprime factors.

If <B>=J has index greater than one, each left J-coset has positive deficit, totaling two. Thus [G:J]=2 and each slice gives a one-hole triple near-factorization in J. Agent5's one-hole abelianization theorem says J^ab is cyclic or Klein four. Its image in G^ab has index at most two. If cyclic, the abelian invariant-factor theorem gives cyclic or C2 x C_d, d even. If elementary abelian of order at most four, G^ab has order at most eight, giving the same possibilities or C2^3. This finishes Theorem 3.

## 7. Generating top triples in modular 2-groups are impossible

Let m=2^b with even b>=4, L=m/2>=8. Suppose a direct two-hole product AB exists, B generates after normalization. Normalize the holes to {1,h}, and at a majority-coset member of B set B={1,r^u,r^v s}; generation implies u odd since (r^v s)^2 has even rotation coordinate. Automorphisms r->r^j for odd j let us take u=1. If v is odd, renormalize at r and invert the rotation generator, changing v to 1-v. Thus v is even. Write h=r^x s^y, y=0 or 1.

### 7.1 Character filter

For d dividing L, d>=4, the two characters with chi(r)=ζ_d, chi(s)=+/-1 are valid (the commutator is r^L). Put λ_+=1+ζ_d+ζ_d^v, λ_-=1+ζ_d-ζ_d^v. By Section 6, if either is a nonunit, the corresponding value on h must be -1.

For d>=8, at least one of λ_+,λ_- is a unit only if v=0 or 2 modulo d/2. To see this, reduce the powers in the integral basis 1,ζ,...,ζ^(d/2-1), using ζ^(d/2)=-1. If v=0 mod d/2, the two values are ζ and 2+ζ; exactly one is a unit. Otherwise the three reduced support points are 0,1,v mod d/2, with unique odd point 1. A unit λ has λ/bar(λ) a root of unity by Kronecker's theorem, and the roots of unity of the 2-power cyclotomic field are the powers of ζ. Thus reflection of its signed basis support modulo d/2, a -> j-a, preserves the support. Parity forces j even, then the unique odd point fixes j=2 mod d/2. The two even points cannot both be fixed, so they are exchanged: v=2 mod d/2. In that case exactly the sign giving 1+ζ+ζ^2 is a unit, because this is (1-ζ^3)/(1-ζ), a cyclotomic unit, whereas 1+ζ-ζ^2 has all conjugate moduli sqrt(1+4 sin² θ)>1. The same collapsed-support calculation at d=4 shows precisely one nonunit, λ_+ if v=0 mod4, λ_- if v=2 mod4.

Take d=L. If both values are nonunits, their conditions force y=0 and x=L/2 mod L. The order-four character then has value 1 on h for either sign (L/2 divisible by four), contradicting its nonunit condition. Thus v modulo L is one of 0,2,L/2,L/2+2. The first and third are 0 mod4; the order-four nonunit λ_+ forces x=2 mod4, but the order-L condition forces x=0 or L/2 mod L, impossible. In the remaining two cases v=2 mod4, and the order-four condition forces y=1. At order L the nonunit sign then determines x:
* v=2 mod L: x=0 mod L;
* v=L/2+2 mod L: x=L/2 mod L.

### 7.2 Local binary contradiction

Use indicators f_j,g_j of A's standard rotation and outside rows, indices mod m. Since v is even, alpha v=v. The exact product coverage equations are

    f_j+f_(j-1)+g_(j-v)=1-[j=0],
    g_j+g_(j-1-L)+f_(j-v)=1-[j=x].

Aggregate antipodal positions: F_j=f_j+f_(j+L), G_j=g_j+g_(j+L), now mod L. Then

    F_j+F_(j-1)+G_(j-v)=2-[j=0],
    G_j+G_(j-1)+F_(j-v)=2-[j=x mod L].

Their sum and difference diagonalize under the cyclic Fourier transform. The multipliers 1+ζ +/- ζ^v are nonzero for every Lth root ζ since L is a power of two. If v=2 mod L and x=0 mod L, the difference equation forces F=G. If v=2+L/2 and x=L/2 mod L, the sum is invariant under shift L/2 and the difference is anti-invariant, by uniqueness of the solution to each equation. Therefore G_(j+L/2)=F_j. In either case put c=0 or L/2 respectively. Substituting gives

    F_j+F_(j-1)+F_(j-2)=2-[j=0].

Its unique solution is F_j=0 for j=0 mod3 in the canonical range 0<=j<L, and F_j=1 otherwise. Indeed L=2 mod3, so at j=0 the sum is 1, at j=1 it is 2, and at every other j it is 2. Uniqueness follows from absence of a third root of unity of order dividing L.

Reindex the outside row g'_j=g_(j+c), so both aggregate rows have exactly this same 0/1 pattern. Write v=2+c+eta L modulo m, eta in {0,1}. The cross terms in the rotation and reindexed outside equations become g'_(j-2-d_R L), f_(j-2-d_O L), where d_R=eta+2c/L modulo 2, d_O=eta. Both holes lie over residue 0 mod L.

For each i in {1,2,4,5}, there is one chosen position per row over residue i; write a_i,b_i in {0,1} for their two lift bits. Use XOR, denoted ⊕. At target j=2 or 5, the cross term is zero and the two other terms must occupy opposite lifts. The outside predecessor is shifted by L. Thus

    a_j ⊕ a_(j-1)=1,   b_j ⊕ b_(j-1)=0.

At target j=3 or 6, the current row term is zero and the other terms must occupy opposite lifts:

    a_(j-1) ⊕ b_(j-2)=1⊕d_R,
    b_(j-1) ⊕ a_(j-2)=d_O.

At j=2,3 this implies a_1⊕b_1=d_R=d_O. If c=L/2 the two d's differ, contradiction. Otherwise write d for their common value. At j=4 the preceding row term is zero, so

    a_4⊕b_2=1⊕d,   b_4⊕a_2=1⊕d,

giving a_4⊕b_4=a_2⊕b_2=1⊕d. But j=5,6 imply a_4⊕b_4=d, contradiction. All indices 1 through 6 are below L and no equation hits a hole. This rules out every generating triple.

As in Section 6, any remaining normalized triple generates an index-two subgroup J, whose slices give one-hole products. In M(m) the three index-two subgroups are <r>, <rs>, and <r^2,s>; this follows by the three nonzero mod-2 characters of its rank-two abelianization. The first two are cyclic of order m (the square of rs is r^(2+L), of order m/2), the third is abelian C_L x C2, hence has no one-hole triple factorization by the abelian one-hole lemma, with slice size (m-1)/3>1. Thus J is one of the two cyclic subgroups, as asserted. Section 2 constructs the actual unstable witnesses without needing a generating triple.

## 8. Reproduction and scope

Run python3 ../sims/all_k_agent10.py from this directory. The independent script generates dihedral and dicyclic witnesses, verifies 30,465 prior normalized dihedral exclusions, 2,730 new twisted-group exclusions at order 16, 20 new modular top witnesses for m<=128, 30 modular upper witnesses and three semidihedral upper witnesses. It also checks all 34,860 normalized generating triple/hole pairs at m=16,64,256 by exact F2 group-ring inversion, followed by literal distinct products. No candidate even has the required size in this census. The unbounded results are analytic, not inferred from these finite checks.

The original v1 source explicitly asks three broad classifications; see the independent review for scope. No claim is made that these additional subclasses constitute distinct solved originals. The 2-primary character filter and local binary obstruction are new mathematical work here; priority beyond the credited near-factorization and earlier repository work remains to be independently assessed. General two-hole nonabelian groups of other structures, and the nonsolvable-kernel lifting question, remain open.

# A uniform third-row rank obstruction for two aligned double rows

Agent 33, 2026-12-15, issue #5262. **New author-level algebraic theorem.** It removes the finite rank-four C-row exclusion in the rank-four A/B-union branch of A29/A13, without any contraction-rank or centered lower-degree hypothesis.

## Theorem

Let V be a four-dimensional vector space over a field of characteristic different from two. Let T be symmetric trilinear, and suppose three rows A,B,C indexed by F_2^2 satisfy G1–G4 as in [A29](two-double-rows-agent29.md). If A and B are double rows and their union spans V, the four labels of C are linearly dependent. In fact there is a linear functional P taking value 1 on every C label, so their affine hull has dimension at most two and avoids zero.

This is a statement about the normalized G-identities over arbitrary fields of odd characteristic. Its application to the family-B compression at p=5 is unconditional on the cubic contraction rank. It does not by itself exclude an original atom or give a new original count.

## 1. Literal consequences of the G-identities

Distinct double-row matching directions are impossible: for each fixed C index, G2 would visit all four pairs of A/B values, making every cross term 1, contrary to G3's sum 2. Relabel the common direction as 1. Write

    A=(a,a,a',a'), B=(b,b,b',b'),
    C=(c+u,c-u,e+v,e-v).

Here (a,a',b,b') is a basis. For vectors x,y write T(x,y) for the covector T(x,y,-), and H_x=T(x,-,-). Put L_A=T(a,a'), L_B=T(b,b'), P=T(c,e).

G2 gives the good entries in the cross matrices of c and e; G3 adds the bad pair values to zero, since two simultaneous translates are good. Thus

    H_c((a,a'),(b,b'))=I, H_e((a,a'),(b,b'))=J,       (1)

where J exchanges the two coordinates. It also gives H_u(a,b)=H_u(a',b')=H_v(a,b')=H_v(a',b)=0 from the individual good entries. No assertion that the other cross difference entries vanish is needed.

For d=2,3 both double-row pair covectors are independent of their coset bits. G4 with C singleton gives L_A(C_k)+L_B(C_(k xor d))=1. Comparing the two d values and both signs gives

    L_A(u)=L_A(v)=L_B(u)=L_B(v)=0,
    L_A(c)+L_B(e)=L_A(e)+L_B(c)=1.                    (2)

With singleton A or B and cross-direction C pair, G4 gives the same value for each of the four C cross pairs on every fixed A or B label. The A/B labels span V. Averaging and differencing gives

    T(u,e)=T(v,c)=T(u,v)=0,
    P(a)=1-L_B(a'), P(a')=1-L_B(a),
    P(b)=1-L_A(b'), P(b')=1-L_A(b).                   (3)

G1 on C, using the three zero covectors in (3), gives T(c,c,e)=T(c,e,e)=1. Thus

    P(c)=P(e)=1, P(u)=P(v)=0.                        (4)

In particular P(C_i)=1, independently of the rank of C. G1 on the double rows gives L_A(a)=L_A(a')=L_B(b)=L_B(b')=1.

G4 with C singleton and d=1, comparing the two signs of each pair, gives

    H_u(a,a)=H_u(b',b'), H_u(a',a')=H_u(b,b),
    H_v(a,a)=H_v(b,b), H_v(a',a')=H_v(b',b').

Together with (1),(2) this means H_u has two symmetric equal-diagonal 2-by-2 blocks on the index pairs (a,b') and (a',b), and no entries between the blocks; H_v has the analogous blocks on (a,b) and (a',b').

The companion [dyadic replay](../sims/two_double_third_rank33.py) checks these consequences directly from all 236 literal G rows in the free eight-slot tensor space, with row operations dividing only by powers of two. After the justified extension of the three vanishing covectors from the A/B basis to V, it checks (4). It does not use a characteristic-five census or assume injectivity of T.

## 2. The quotient forced by a hypothetical C basis

Suppose, for contradiction, that (c,e,u,v) is a basis. Both L_A and L_B vanish on D=span(u,v).

They are independent. If L_B=k L_A, then k is nonzero. If k=1, (3) and G1 make P zero on the A/B basis, contradicting (4). Otherwise (2) forces L_A(c)=L_A(e)=r and (1+k)r=1. By (4) and the C basis, P=(1+k)L_A. Evaluating at a gives 1+k=1-k, impossible.

Write r=L_A(c), s=L_B(c). By (2) the values on e are 1-s and 1-r. The determinant (r-s)(1-r-s) is nonzero, since L_A,L_B are independent on V/D. From (4),

    P=(L_A-L_B)/delta, delta=r-s.

Let x=L_B(a), x'=L_B(a'), y=L_A(b), y'=L_A(b'). By (3),

    1-x=delta(1-x'), 1-x'=delta(1-x),
    y-1=delta(1-y'), y'-1=delta(1-y).

If delta^2 is not 1, these equations make x=x'=y=y'=1, again making L_A=L_B on the A/B basis. Thus delta=+1 or -1. Interchanging A,B if necessary gives delta=1, so

    P=L_A-L_B, x=x', y+y'=2,
    L_A=(1,1,y,y'), L_B=(x,x,1,1)                   (5)

in the A/B basis.

Consequently d_0=a-a' belongs to D. Write d_0=f+g, f=lambda*u, g=mu*v. Both scalars are nonzero: by (1),(3),

    H_f(c,b)=1, H_f(c,b')=-1,
    H_g(e,b)=-1, H_g(e,b')=1.                       (6)

Indeed H_g c=0 and H_f e=0, so these are precisely the cross mean differences on d_0.

## 3. Complementary signed kernels

H_f annihilates span(e,v), hence has rank at most two. By (6), both of its equal-diagonal blocks are nonzero, so each has rank one. Its kernel is exactly span(e,v). Similarly H_g has two rank-one blocks and kernel span(c,u). A nonzero rank-one block with equal diagonals is a nonzero multiple of [[1,s],[s,1]] with s=+1 or -1.

In A/B coordinates (z_1,z_2,z_3,z_4), write their kernels as

    K_f: z_1+eps*z_4=0, z_2+eta*z_3=0,
    K_g: z_1+rho*z_3=0, z_2+sig*z_4=0,

where eps,eta,rho,sig are signs. These planes are complementary because C is a basis, so eps*eta=-rho*sig: eliminating z_1,z_2 from a common vector shows that equality would give a nonzero common vector.

We have f in K_g, g in K_f, and f+g=(1,-1,0,0). This determines f uniquely, since the kernels are complementary. There are exactly two alternatives.

* If eps=sig and eta=-rho, then f=-a'+sig*b', g=a-sig*b'. By (2),(5), L_A(f)=L_B(f)=0 yields y'=x=sig and y=2-sig. For sig=1 both covectors are equal. For sig=-1, f=-a'-b' and H_f(a,b)=-T(a',a,b)-T(b',a,b)=-y-x=-2, contrary to the zero between its two blocks.
* If eps=-sig and eta=rho, then f=a-rho*b, g=-a'+rho*b. Again L_A(f)=L_B(f)=0 yields y=x=rho and y'=2-rho. For rho=1 both covectors are equal. For rho=-1, f=a+b and H_f(a',b')=T(a,a',b')+T(b,a',b')=y'+x=2, again contrary to its zero between blocks.

Every case is impossible in characteristic different from two. Therefore C has rank at most three. Combined with (4), its affine hull has dimension exactly rank(C)-1, at most two. QED.

## 4. Actual-support consequence and precise scope

In an actual family-B atom, if the eight A/B fibers are constant and their four values independent, every C transversal is an actual compression with the same A/B basis. The theorem therefore forbids every independent four-element C transversal, including replacements that change cubic rank or double-row status. Rado's independent representative criterion implies that some nonempty subset I of the four C fibers has joint support span dimension less than |I|. Thus either all C actual labels lie in a hyperplane, or a deficient pair or triple of fibers is present. Nonzero labels exclude a deficient singleton. A deficient pair must consist of two constant equal fibers: G1 excludes unequal proportional choices in a row. A deficient triple lies in a plane. This is a uniform geometric restriction with no initial 357-case census.

The existing A13 terminal proves more at p=5 (including its 162 all-distinct rows with every triple independent, and 195 aligned-repeat rows). The present proof replaces only the rank-three upper bound and affine-plane property, not the exact p=5 classification of those subcases or the pair-factor terminal. External priority for the new abstract theorem and independent review remain open; the whole-original C10 candidate status is unchanged by this lemma alone.

## Reproduction

Run python3 problems/davenport-c6-rank4/sims/two_double_third_rank33.py. The replay generates 236 literal G rows, proves 38 first consequences using dyadic rank 58, then adds the span-justified covector equalities (rank 66) and proves four final consequences. It checks all eight complementary sign charts over the integers. This supports the algebraic proof; it is not an end-to-end Lean formalization.

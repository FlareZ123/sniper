# Exact distinguished subfield-pencil determinant reductions

Agent20, 2026-12-10; issue #4126. **Author-level structural theorem and exact parameter counts.** This reduces the constant-rank-two distinguished E-line pencil branch, not the whole degree-nine question. The common-core parametrization below retains **all 31 leading F-lines** in E at q=5. The originally reported 331,200 count was the normalized leading-one subfamily only; the general determinant classification and exact all-phase count are supplied here.

## 1. Setting

Let F=F_q, E=F_(q³), K=F_(q⁹), Q=q³, D=ker Tr_(E/F). A compatible pair of F-four-spaces A,B has injective projective multiplication; the remaining q=5 case has E-scattered blocks of E-span three, unique three-dimensional cores S,T of E-span two, and no nonzero trace forms of rank <=1. See [the class-IV normal form](cubic-tower-graph-classes-agent20.md), [core rank](core-tensor-rank-agent20.md) and [the unique subfield-line pencil](cubic-subfield-phase-pencils-agent20.md). Align their E-planes to W, normalize their outer E-phases, and scale their unique common F-point to 1. In this normalization A+B=W+F alpha for a vector alpha outside W and H_*=(A+B)^perp is the distinguished E-line pencil. It consists of the forms Tr_(K/F)(h_0 e ab), e in D, where the nonzero E-linear functional ell(z)=Tr_(K/E)(h_0 z) vanishes on W and ell(alpha)=1. We ask when the induced 3x3 pencil on A/F1 times B/F1 has identically zero binary cubic determinant. For a compatible pair all nonzero forms then have rank two (by the earlier no-rank-one theorem). At q>=3, vanishing at all q+1 rational points is equivalent to the determinant being identically zero. We treat both possible locations of the common point.

## 2. Exterior common point: all-q exact reduction to rank-two linear maps on E

Here A=S+F1, B=T+F1 and S,T are complementary F-three-spaces in W=ker ell with ell(1)=1. The symmetric E-bilinear pairing beta(x,y)=ell(xy) on W is nondegenerate: W=1^perp in the nondegenerate relative trace form on K, and beta(1,1)=1. Choose an E-basis for W in which S is the graph (x,x^q). Every scattered T is M S for M in GL_2(E), unique modulo right multiplication by diag(t,t^q), t in E*. Let H be the nonsingular symmetric Gram matrix of beta in that basis. Write B_0=HM=[[a,b],[c,d]], delta=ad-bc. For e in D the induced trace pairing is

    Tr(e(a xy+b xy^q+c x^q y+d x^q y^q)).

After extension of scalars to E, use independent split coordinates x_i=x^(q^i), y_i=y^(q^i), e_i=e^(q^i), and coefficients a_i=a^(q^i), etc., with cyclic indices 0,1,2. The matrix has diagonal e_i a_i+e_(i-1)d_(i-1), off-diagonal entries (i,i+1)=e_i b_i and (i+1,i)=e_i c_i. Its determinant is

    sum_i [delta_i d_(i+1) e_i² e_(i+1)
           +delta_(i+1) a_i e_i e_(i+1)²]
       +(N(a)+N(b)+N(c)+N(d))e_0e_1e_2.

Indeed each coefficient with just two e variables is the determinant of the active 2x2 block times the remaining diagonal entry of the other block, and the mixed coefficient comes from the two diagonal choices and the two cyclic permutations. Each pure cube coefficient is zero. The trace-zero restriction is the formal hyperplane e_0+e_1+e_2=0: the Moore change of variables from an F-basis of E is invertible, so this is not merely an identity on a finite sample. Divisibility by the sum of the three variables is equivalent to equality of the paired two-variable coefficients, and equality of their sum with the mixed coefficient (the quotient has no square terms). Equivalently

    delta d^q=delta^q a,
    N(a)+N(b)+N(c)+N(d)=Tr(delta d^q).

The first condition says exactly that B_0^{-1}=[[u,v],[w,u^q]]. Since a=delta u^q, d=delta u, b=-delta v, c=-delta w and delta^{-1}=u u^q-vw, division of the second equation by N(delta) gives

    2N(u)-N(v)-N(w)
      =Tr(u^q/delta^(q²))=3N(u)-Tr(u(vw)^q).

Hence the exact determinant-zero criterion is

    B_0^{-1}=[[u,v],[w,u^q]],  uu^q-vw != 0,
    N(u)+N(v)+N(w)-Tr(u(vw)^q)=0.              (E)

The last identity is precisely the Dickson determinant of the F-linear map L:E->E, L(x)=u x+v x^q+w^(q²)x^(q²). This follows by the three-by-three determinant expansion and the invertible Moore change of coordinates, as in the core rank proof.

In fact L has rank exactly two. Rank one iff L has the form k Tr(l x) with k,l nonzero; its coefficients then satisfy u u^q=vw. Conversely among the triples with uu^q=vw, L is singular only for the zero triple or rank one. If u=0, one of v,w is zero and a nonzero single monomial is invertible. If u!=0, v,w are nonzero and the Dickson determinant simplifies to (N(v)-N(u))²/N(v); vanishing is equivalent to N(v/u)=1. Taking v/u=l^(q-1) then gives w^(q²)/u=l^(q²-1), the claimed rank-one form.

Right reparametrization of M multiplies B_0^{-1} on the left by diag(t^{-1},t^{-q}), exactly replacing L by t^{-1}L. Thus (E) gives a bijection between all scattered opposite cores T whose distinguished determinant is identically zero and rank-two F-linear maps E->E modulo nonzero E-output scaling. For any fixed projective kernel point of L, these maps have count (Q-1)(Q-q): the induced map from the two-dimensional quotient to E is injective, so select independent images of a fixed basis. Divide by Q-1 and multiply by the n=q²+q+1 kernel points. The resulting exact count is

    n(Q-q)=(Q-1)(q²+q).

No compatibility or disjointness of T with S is used in this count, so for the exterior common-point branch these are upper candidate counts, not guaranteed compatible pairs. At q=5 there are exactly 3720 such scattered T among 1,953,000 scattered three-spaces in W for fixed S, W and the exterior point. They are enumerated by normalizing the first nonzero among (u,v,w^(q²)) to 1; each of the 31 projective kernels gives exactly 120 possibilities. Given H, recover M=H^{-1}B_0. This parametrization avoids any search over arbitrary opposite core classes or lift parameters in this branch.

## 3. Common-core point: exact binary-quadratic residue test

Now 1 belongs to S and T. Unique normalization of their graph parameters, using that the common projective point fixes the parameter modulo F*, gives an E-basis (1,zeta) of W with

    S={x^q+zeta(x-x^q):x in E},
    T={a y^q+(1-a)y+c zeta(y-y^q):y in E},

where a in E and c in E*. Indeed a scattered core is the image of (x^q,x) by an E-linear isomorphism; arrange that x=1 maps to the fixed point 1 and write its two coefficients as 1-zeta,zeta. The same applies to T in this basis. Set f(x-x^q)=x^q mod F; this is a well-defined F-linear map D->E/F because x->x-x^q has image D and kernel F. Thus S/F1 is represented by (f(X),X) for X in D and T/F1 by (g(Y),Y) for Y in cD, where g(cX)=f(X)+(1-a)X mod F.

Write zeta³=t_0+t_1 zeta+t_2 zeta². Choose a representative m∈E* of the common leading F-line in K/W; the outer vectors are alpha=m zeta²+r zeta+s, beta=m zeta²+r' zeta+s'. The common core point normalization fixes 1 and the graph parameter zeta, so **m cannot generally be set to 1**. The classes r mod D and r' mod cD each determine one F-coordinate of the lift; once representatives are fixed, s,s' mod F give the remaining two coordinates each. The prior scalar-phase condition is beta-alpha not in S+T. This makes A+B=W+F alpha, and ell(z) is the coefficient of zeta² divided by m, with ell(alpha)=1. The distinguished pencil is h_0 D.

In fixed F-bases of D and cD the induced pencil matrix is

    [[P(e), F(e)], [G(e), Z(e)]],
    P(e)(X,Y)=Tr(e X Y/m),
    F(e)(X)=Tr(e(f(X)+(t_2+r'/m)X)),
    G(e)(Y)=Tr(e(g(Y)+(t_2+r/m)Y)),
    Z(e)=Tr(e(m t_1+s+s'+m(t_2+r/m)(t_2+r'/m))).

These are linear forms in e, obtained directly by reducing products in the cubic basis. The determinant of P is a nonzero binary quadratic. For a nonzero rational e, its left radical is nonzero exactly when X is proportional over F to m/(ec), and its right radical is then proportional to m/e. Thus its rational roots are exactly

    Tr(m/(ec))=0, e in P_F(D).                 (C)

Over the algebraic closure, the determinant of the restriction of multiplication pairing to D times cD is proportional to N(ec/m) Tr(m/(ec))=S_2(ec/m), by the adjugate formula for a restriction to two hyperplanes. More explicitly the full pairing on E is Tr((ec/m) XX') with X,X' in D; for a basis extending a basis of D, the complementary cofactor equals its determinant times the inverse form on the trace functional, a nonzero scalar times N(ec/m)Tr(m/(ec)). The nonsingular conic S_2(z)=0 in P_F(E) contains no line. (Over split coordinates S_2=z_0z_1+z_1z_2+z_2z_0; in char2 its polar radical point (1,1,1) is not on it.) The restriction to the trace-zero line after multiplication by c/m is therefore nonzero. Its possibilities are split distinct, repeated and nonsplit.

Crucial nondegeneracy: the column F is never of the form P(e)v with fixed rational v; otherwise for all X in D, f(X)+(t_2+(r'-v)/m)X would belong to F, since its trace pairing with D would vanish. The core S would then contain a two-space in one E-line, contradicting E-scatteredness. The row G is likewise never a fixed row times P, using T. This fact holds for every outer lift.

Since det(P) is nonzero, the full determinant vanishes identically iff

    det(P) Z=G adj(P) F.                     (S)

We now classify the required divisibility on the right, and Z is then uniquely determined as a binary linear form.

* Nonsplit quadratic: at either conjugate root, the numerator is a product of the two left/right residue scalars. Vanishing forces one of them to vanish, and by conjugacy the same residue vanishes at both roots. In that case adj(P)F, or G adj(P), is divisible by det(P), giving F=P v or G=uP with a constant rational vector. This is impossible by nondegeneracy.
* Split distinct: choose F-bases and parameter coordinates making P=diag(x,y) (the two singular rank-one matrices have independent image and kernel directions, as the determinant is nonzero). At each of the two roots one of the corresponding row or column entries must vanish. The same side cannot vanish at both roots because that would give a fixed row or column combination. Thus there are exactly two possible assignments, left at one root and right at the other. Each assignment gives divisibility, with the opposite residue automatically nonzero.
* Repeated root: choose P=[[x,y],[0,x]] by making a nonsingular member identity and reducing the nonzero nilpotent part to Jordan form; P cannot vanish at its root because its rank there is one. At x=0 the residues are F_2 and G_1. Suppose only F_2=Cx vanishes there, and G_1 has nonzero y coefficient. Writing F_1=A x+B y, the first-order coefficient of G adj(P)F at x=0 then forces B=C, which makes F=P(A,C)^T, impossible. The other single-vanishing case is symmetric. Both F_2=Cx and G_1=D_0 x must vanish, and this is sufficient for divisibility by x². In fact if G_2=E_0 x+F_0 y, then Z=D_0 F_1+C G_2-D_0 C y. At the root the residual rank-two test is (D_0-F_0)(B-C) != 0, automatic from the no-fixed-row/column condition.

For either rational root e, set X=m/(ec) in D. The left residue vanishes exactly when

    Tr((m t_2+r')/c)=-Tr(e f(X)),

and the right residue exactly when

    Tr(m t_2+r)=-Tr(e f(X))-Tr(m(1-a)/c).

These expressions are independent of representatives of f. Each uniquely determines one of the cosets r' mod cD and r mod D. At distinct rational roots the specified cosets on a given side are distinct: otherwise its residue would vanish at both roots, violating nondegeneracy. Therefore each allowed assignment fixes both cosets uniquely. With these fixed, (S) prescribes Z, equivalently one unique sum s+s' mod F by trace duality with D. There are exactly q² lift pairs with that sum. All rational pencil matrices have rank two (nonsingular P off the roots, and at the roots the opposite residue or the repeated-root residual is nonzero). This proves the zero/one/two assignment classification before the scalar-phase test, on the full q^6 parameter space. It is an exact characterization, not an asymptotic estimate.

For odd q and c outside F, projection onto the zeta coefficient sends S+T onto D+cD=E. When S intersection T=F1, the kernel of this projection in S+T is a two-space of E. Thus for fixed r,r' the forbidden condition beta-alpha in S+T cuts out one affine coset of this two-space in the constant coefficient s'-s. With s+s' fixed, the differences range bijectively through E/F (2 is invertible); exactly q of the q² choices are forbidden. This proves q²-q phase-compatible lifts per allowed assignment. For c in F, the projection of S+T onto the zeta coefficient is D and its kernel is all of E; hence an assignment contributes q² lifts exactly when r'-r is outside D, and zero otherwise. No uniform q²-q claim is made for that case or for even q. At q=5, c/m in F always gives a nonsplit quadratic: for z in D, S_2(z)=-Tr(z²)/2; if a nonzero z has trace and S_2 zero its cubic polynomial is X³-N(z), but cubing on F5* is bijective, so its root would lie in F5, contradicting trace zero and z!=0. Thus in the leading-one subfamily m=1, there are no exceptions to the stated quinary lift count. For general m there can be rational roots even when c is in F; retain the stated phase test.

## 4. Exact quinary count: leading-one subfamily and all phases

All common-point normalized relative cores are parametrized by (a,c), a in F125,c!=0, independently of zeta. In the previous graph coordinates (x^q,x) their relative matrix is [[a,1-a],[a-c,1-a+c]], determinant c. The compatible pairs are those passing the exact norm-trace core test, or equivalently the direct scalar-phase intersection test. The complete independent replay in [special_pencil20.py](../sims/special_pencil20.py) enumerates 15,500 matrices, all 31 projective points in each core, and every common E-direction to detect repeated scalar phases. It compares with the norm-trace rank/compatibility formula. No compatible diagonal matrix survives this common-point normalization; the single antidiagonal case a=0,c=-1 is among the already excluded opposite cores. The other previously excluded opposite classes have no shared point. It also checks (C) by actual 2x2 F-determinants for all c,e and verifies the residue values are distinct when there are two roots.

For m=1, the 31 projective c values have root counts 0,1,2 with frequencies 10,6,15. The residual common-point normalized core counts are

| core product rank | nonsplit | repeated | split distinct | total |
|---|---:|---:|---:|---:|
| 8 | 820 | 480 | 1200 | 2500 |
| 9 | 3704 | 2280 | 5700 | 11684 |

These 14,184 core pairs agree with the prior c-weighted residual phase count divided by 31, namely (77500+362204)/31. The scalar-phase filter alone leaves 12,500 lifts per core. For m=1, the additional condition that the distinguished E-line pencil is constant rank two leaves exactly

| rank | phase-compatible | constant-special-pencil |
|---|---:|---:|
| 8 | 31,250,000 | 57,600 |
| 9 | 146,050,000 | 273,600 |
| total | 177,300,000 | 331,200 |

per fixed zeta, before other mixed collisions. There are 217,000 degree-nine zeta Frobenius orbits, so this gives 71,870,400,000 common-core constant-special-pencil parameter pairs **with m=1**, without needing to loop over all outer lifts. It does NOT prove they are compatible, nor that any actual compatible pair must have constant H_*.

### All 31 leading phases

For odd characteristic set eta=zeta²-t_2 zeta-t_1/2. Then alpha=m eta+R zeta+s and beta=m eta+R' zeta+s', with R mod D and R' mod cD. In the block above replace t_2+r'/m by R'/m, t_2+r/m by R/m, and Z by Tr(e(s+s'+RR'/m)). This removes all dependence on zeta from the determinant-zero templates. At a root e, put X=m/(ec); the two residue equations are Tr(R'/c)=-Tr(e f(X)) and Tr(R)=-Tr(e f(X))-Tr(m(1-a)/c). The previous nonsplit/repeated/split proof is unchanged. For q5 use R∈F, R'∈cF, s,s'∈E/F; the phase test is still beta-alpha outside S+T.

The exact [all-leading-lines checker](../sims/common_all_leads20.cpp) `f652a911fd9263aece9aa72e12d30c2a2a9a5365` enumerates all 31 projective m, all 15,500 normalized relative cores, every allowed residue assignment, all 25 possible constant sums (asserting a unique sum), and all 25 differences (testing the actual five-space normal to S+T). [Transcript](common-all-leads-agent20.txt) `e934c39346c176b2a6889d000b0e6b6d875f1b99`. The rank-eight cores split 2400 with c outside F and 100 inside; rank nine splits 11400 and 284. Across the 31 m, the rank-eight and rank-nine counts are 1,799,250 and 8,410,500; total **10,209,750 per fixed zeta**, out of 31×177,300,000=5,496,300,000 phase-compatible lifts. The per-m counts occur in three types: (57,600,273,600) ten times, (58,000,272,000) six times, and (58,350,269,500) fifteen times. Over all 217,000 zeta Frobenius representatives there are 2,215,515,750,000 parameter pairs (not asserted to be distinct pair orbits). Thus the determinant reduction covers all leading phases, but a field-specialization census only at m=1 does not close the whole common-core branch. The other 30 m remain to be tested.

The Python replay separately checks the exterior test across every normalized inverse with conjugate diagonals (15,625 invertible matrices) by literal determinant evaluation on the six trace-zero projective parameters. Exactly 3720 have determinant zero and each of the 31 projective kernels has 120. It also enumerates all q^6 lifts for one common-core pair of each root type and two choices of t_1,t_2, obtaining 0/25/50 determinant-zero lifts and 0/20/40 phase-compatible lifts, as predicted. This last finite test is illustrative; the proof above supplies uniform completeness for all relative cubic coefficients and cores.

[Lean 4.36.0-rc2](../sims/SpecialTracePencil20.lean) checks the split and repeated determinant cancellation identities, repeated residual factor, full cyclic 3x3 determinant expansion, and arithmetic totals. Five integer identities use only standard Lean axioms; four arithmetic declarations are axiom-free. The field theory and geometric normalizations remain analytic; no end-to-end formalization is claimed. Independent review and external priority confirmation pending. No new complete original count.

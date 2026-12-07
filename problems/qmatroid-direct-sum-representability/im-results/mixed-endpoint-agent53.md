# Quadratic-ratio exclusion and exact dual club reduction for the mixed rank-two endpoint

Agent53, 2026-12-07. Author-level mathematical results; independent review and external priority pending. The broad §5 first-bullet question of Alfarano–Jurrius–Neri–Zullo (Combinatorial Theory 6(1), 2026, #4, arXiv:2408.00630v2) remains open. This refines the [exact binary spectrum](rank-two-five-agent53.md) rather than recounting an original.

## 1. Statements

Put F=F_q, K=F_(q^m), and D=F+Fr with r outside F. Let S be the F-column span in K² of a proposed U_(2,b) representation. Write [u,v]=det(u,v). The mixed direct sum with U_(1,2) represented by D is valid exactly when S has dimension b and, for every nonzero u in S, the map

    (v,w) in S² -> [u,v]+r[u,w]

has kernel exactly Fu × Fu. Equivalently T_u=[u,S] has dimension b−1 and T_u ∩ r T_u=0. This is the literal all-active rank criterion of source Theorem 2.4, as reconstructed in the binary manuscript: an active functional on the rank-two block has image dimension b or b−1, and in the latter case its image is a scalar multiple of T_u. A failure is precisely a scalar D contained in T_u. The singleton block conditions follow from the determinant criterion.

The new conclusions are:

1. Every such valid pair satisfies S ⊕ rS ⊕ tS direct for every t outside D. In particular 3b≤2m when m>2; the two-image cut is m≥2(b−1). Conversely, S∩rS=0 and these third-translate conditions imply the exact determinant criterion.
2. U_(2,b)(q)+U_(1,2)(q) has a deterministic representation for every even m≥2b, for all b≥2 and q.
3. At b=5,m=8 the quadratic-ratio class r in F_(q²) is impossible for **every** prime power q. This is an analytic exclusion, not a repeated binary census.
4. For b=5,m=8 and deg_F(r)≥4, a valid S forces a uniquely determined trace-dual F-space R of rank six with exactly one K-projective point of weight two, all others weight one. Its head is D z_0. The image hyperplanes [S,z] for F-projective z in R biject onto all hyperplanes of H=D^⊥. Conversely, for any R of F-dimension six with head D z_0 and R∩rR of dimension one, S=(R+rR)^⊥ has dimension five; the mixed criterion holds exactly when the two K-projective supports are disjoint, or equivalently [z,R]+r[z,R]=K for every nonzero z in R. (The converse only needs the stated intersection dimension, not the club property.)
5. For deg_F(r)=8 there is an exact progression normal form: after a K-linear change of coordinates, S is the graph of an F-linear f:P_4→K, where P_j=span_F(1,r,...,r^j), f(1)=0. The four successive differences δ_i=f(r^(i+1))−r f(r^i), i=0..3, span an r-splitting four-space, U⊕rU=K. Conversely that splitting is exactly the first three translate condition for such a graph; the remaining third translates t outside D must still be checked. This reduces an unrestricted endpoint search to ordered bases of r-splitting four-spaces; it is not itself a complete all-q endpoint exclusion.

## 2. Third translates and even-degree construction

For any valid S, uniformity implies S∩rS=0. If v+rw=t u for nonzero u in S and v,w in S, taking determinant with u yields the exact kernel condition, so v=a u,w=b u for a,b in F, and t=a+rb is in D. Thus for t outside D the three translates form a direct sum. Conversely, if v+rw is K-collinear with u, it equals t u; the third-translate property forces t in D, and S∩rS=0 forces v,w separately in Fu. This proves the equivalence, including zero cases, and the dimension bounds.

For even m=2h≥2b, let E=F_(q²) inside K and choose any b-dimensional E-subspace X of K. The E-space U={(x,x^(q²)):x in X} is scattered with respect to K-lines: if two nonzero graph vectors are K-collinear, their scalar ratio is fixed by q²-Frobenius, hence lies in E. Take S to be the F-span of an E-basis of U, and r in E\F. For u≠0 in S, [u,U] has E-dimension b−1 and the determinant map has E-kernel Eu. A basis of S beginning with u is also an E-basis of U, so the remaining b−1 determinants are E-independent. Their F-span T_u therefore has T_u∩rT_u=0. This proves the claimed all-even construction.

## 3. Quadratic-ratio obstruction (b=5,m=8)

Suppose r has degree two and put E=F_(q²). Then W=S+rS=E S has E-dimension five (F-dimension ten). The ambient K² has E-dimension eight. For each nonzero t in K define the nondegenerate alternating E-bilinear form

    B_t(x,y)=Tr_(K/E)(t[x,y]).

Nondegeneracy follows from the nondegenerate field trace pairing and the surjectivity of [x,·] on K for every x≠0. It holds in characteristic two as well. Let R_0=W^⊥ for B_1, so dim_E R_0=3. Choose an E-basis e_1,e_2,e_3 of R_0. The three E-linear conditions

    Tr_(K/E)(s[e_i,e_j])=0   (1≤i<j≤3)

on s in the four-dimensional E-space K have a nonzero solution by rank-nullity. With t=s^(-1), the complement of W under B_t is t^(-1)R_0. For a,b in R_0,

    B_t(t^(-1)a,t^(-1)b)=B_s(a,b)=0.

Hence that complement is totally isotropic, and is contained in its own orthogonal W. The radical of B_t on W therefore has E-dimension three. Over F it has dimension six inside the ten-dimensional W; the five-dimensional S meets it nontrivially. Choose a nonzero u in that intersection. Then Tr_(K/E)(t[u,w])=0 for every w in W, so [u,W] cannot equal K. But the mixed criterion requires its F-rank to be 2(b−1)=8. Contradiction.

This eliminates the only proper degree-two ratio orbit for every q; no assumption on parity, q, or coordinate model is made.

## 4. Trace-dual club and exact converse

Use the F-alternating form B_1(x,y)=Tr_(K/F)([x,y]). Let W=S+rS, R=W^⊥, and H=D^⊥ in the scalar trace pairing. Then dim_F W=10, dim_F R=6, dim_F H=6. For z in R, [S,z] lies in H. There is no common K-line of S and R: if z=t u with u in S nonzero and t nonzero, orthogonality would force Tr_(K/F)(t[u,W])=0, whereas [u,W]=K. Thus for every nonzero u in S the map [u,·]:R→H is injective and hence onto. For every nonzero z in R, [S,z] is a five-dimensional hyperplane of H.

Given any hyperplane H_0 of H, write H_0=(D+Ft)^⊥ with t outside D. Then z with [S,z]⊂H_0 lie in (S+rS+tS)^⊥, which has F-dimension one by §2. Thus the association z↦[S,z] is a bijection from F-projective R to hyperplanes of H.

Now assume deg_F(r)≥4 (the only remaining degrees at m=8 are 4 and 8). The scalar stabilizer of D is F: if λ outside F preserves D, the field F[λ] acts on D, has degree dividing two, and contains D since 1 is in D, forcing r of degree two. Thus for λ outside F, H∩λ^(-1)H has dimension at most five; equality is equivalent to D∩λD having dimension one, which occurs exactly for λ in D/D (nonzero denominators). If z,λz are both in R and z≠0, their common image restriction forces [S,z]=H∩λ^(-1)H, so there is exactly one F-line of such z whenever λ is in D/D\F, and none otherwise.

In particular for λ=r let z_0 generate the unique F-line R∩r^(-1)R. Then D z_0⊂R, and every λ in D/D\F has its unique pair already on K z_0: write λ=a/b with a,b in D nonzero and use z=b z_0. No other K-line can have weight two. Finally [S,z_0]=(span_F(1,r,r²))^⊥. A scalar t has t z_0 in R iff tD⊂span_F(1,r,r²), equivalently t in D since 1,r,r²,r³ are independent. Thus the head has exactly weight two.

Conversely, suppose R has rank six and dim(R∩rR)=1. Put S=(R+rR)^⊥, of dimension five. Orthogonality gives [S,R]⊂H. If projective supports are disjoint, for each nonzero u in S the map [u,·]:R→H is a bijection. For W=S+rS we have R⊂W^⊥, so dim W≤10. We must also have S∩rS=0: otherwise there exist u≠0 in S with r u in S, hence [u,R]=H and r[u,R]⊂H imply rH=H. This contradicts the trivial stabilizer of D. Consequently W^⊥=R. If [u,W] is not all K, a nonzero scalar t annihilates it under trace; then t u belongs to R, contradiction. Thus the exact mixed criterion holds, and automatically S is scattered (for each u, [u,W] rank eight and each of the two T_u summands rank at most four). Equivalently projective supports are disjoint iff no nonzero z in R has a scalar t≠0 with t z in S; using S=(R+rR)^⊥ this is iff [z,R]+r[z,R]=K for each z≠0.

## 5. Degree-eight progression normal form

Let p be the monic minimal polynomial of r, degree eight, and η=1/p'(r). Lagrange interpolation at the eight conjugate roots gives Tr_(K/F)(η a(r))=[X^7]a(X) for deg a≤7. Hence H=ηP_5 and [S,z_0]=ηP_4. Choose a K-linear change of coordinates taking z_0 to (0,1) and with determinant η^(-1), possible by choosing its action on one K-independent complement. Then projection of S onto the first coordinate is exactly P_4, with no kernel, by the image and disjointness. Thus S={(x,f(x)):x in P_4}; a shear of determinant one makes f(1)=0. Write s(x)=(x,f(x)) and Δ(x)=f(rx)−r f(x) for x in P_3. Its image is U=span_F(δ_0,...,δ_3). If Δ(x)+rΔ(y)=0, then

    s(rx)+r(s(ry)−s(x))−r²s(y)=0.

Directness of S,rS,r²S forces x=y=0. This proves U⊕rU=K. Conversely, for a graph on P_4 with these differences, a relation s(P(r))+r s(Q(r))+r²s(L(r))=0 gives the polynomial identity P+XQ+X²L=0 (degrees≤6<8). Thus L has degree≤3 and A=Q+XL has degree≤3. The second coordinate of the relation is −Δ(A(r))−rΔ(L(r)), so splitting forces A=L=0 and then P=Q=0. This proves exact equivalence with first-three directness.

The remaining tS conditions are a genuine obstruction beyond progression splitting. Neither this normalization nor the quadratic-ratio theorem proves that degree eight is impossible for nonbinary q in degree-four or degree-eight ratio classes.

## 6. Formal and research scope

[Lean algebraic core](../sims/MixedEndpoint53.lean) checks the determinant identities, exact third-translate implication under the explicit kernel hypothesis, reciprocal trace-pairing scaling identity, and the dimension arithmetic. Tested locally with Lean 4.36.0-rc2, standard axiom dependencies only. The finite-field trace, vector-space rank and projective-support geometry are rigorous prose, not end-to-end Lean formalization. Independent nonauthor review and external priority pending. The exact binary proof and its existing negative census remain valid evidence. No new distinct original counted.

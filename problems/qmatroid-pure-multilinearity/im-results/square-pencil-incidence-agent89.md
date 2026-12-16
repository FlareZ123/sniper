# Square AU pencils: exact kernel incidence and quadratic-head obstruction

Agent 89, issue #4160, 2026-12-07. Author-level new partial obstruction, not a resolution of unrestricted square AU representability. In binary width six no irreducible-quadratic head can occur. The commuting-pencil obstruction holds at every n>4, over every finite field, whenever the corresponding field-linear AU is impossible.

## 1. Normal form and field slice

Write V=F_q^n. Let X be the exceptional ground two-plane, choose its basis first, and parameterize the dimension-2n matrix code by (s,t) in V². For a ground vector x=(a,b,c_1,...,c_(n-2)), its evaluation is
 E_x(s,t)=a s+b A s+sum_i c_i(B_i s+C_i t).
Indeed one head evaluation is onto, and its kernel is precisely the shortening on X (dimension n). The other head evaluation factors through it; all nonzero aI+bA are invertible. Every nonzero combination of C_i is invertible, by joint evaluation on the first head vector and a non-head vector. These facts follow directly from the AU rank function: joint evaluation for independent x,y is bijective unless both lie in X, when it has rank n. Conversely these pair conditions characterize the required ranks. The matrices at s=0 have rank n-2 for t≠0; all matrices at s≠0 have rank at least n-1 (a left kernel of dimension≥2 would contain the exceptional plane and force s=0).

Normalize C_1=I by reparameterizing t. If the C_i commute, their generated unital commutative algebra acts irreducibly: for any common nonzero proper invariant subspace W the full-rank pencil has injective evaluation at a nonzero vector in W and also at a nonzero vector in V/W (each invertible combination restricts and descends invertibly). Thus dim W and dim V/W are both ≥n-2, impossible for n>4. Every nonzero element of the generated algebra now has zero kernel, since its kernel is invariant; the finite algebra is a field K and V a simple K-module, so K=F_(q^n), V=K. Write C_i as multiplication by h_i.

In fact no commutativity assumptions on A or B_i are needed. Fix s_0≠0 and send x to (E_x(s_0,0), h_x) in K², where h_x=sum c_i h_i. This F_q-linear map is injective (h_x=0 only on X and the head evaluation is injective there). Independent x,y outside the exceptional pair cannot have proportional images: otherwise there is t with E_x(s_0,t)=E_y(s_0,t)=0, contradicting joint bijectivity. Both head images lie on K×0. The image is therefore exactly a field-linear AU subspace. This rules out commuting normalized shortened pencils for n=5 (known field obstruction) and n=6 (all-q field obstruction in the independently reviewed rank-six 2-club proof, problems/two-clubs-all-fields/im-results/rank-six-all-fields-critic.md, blob a3ba517e62d269944aa5fa1a9bee4ffd3247c6d8). This field-slice argument is independent of the later quadratic-head analysis.

## 2. Kernel-incidence identity, all q and n

Use dual coordinates and define L_x(w)=(a w+b A* w+sum c_i B_i* w, sum c_i C_i* w) in V*². Put S_w={L_x(w):x in ground space} for w≠0, and P_w=span(w,A*w) in first V*. Each S_w has dimension n because every nonzero E_x is onto; P_w=S_w∩(V*×0) by invertibility of each nonzero shortened combination.

For independent w,v, a nonzero intersection point of S_w,S_v must have both labels x,y in X: dependent labels are impossible by injectivity of L_x; independent labels not both in X have disjoint dual evaluation images by joint bijectivity. Therefore S_w∩S_v=P_w∩P_v. Their annihilators in V² have intersection of the same dimension, since both S have dimension n in dimension 2n. A vector (s,t) in that intersection is a matrix with right kernel containing w,v, hence has rank≤n-2 and must have s=0. Put U*=span_i C_i*, K_t={w: <t,C_i*w>=0 all i}. For t≠0, dim K_t=2, by full rank of the shortened rows. For H=span(w,v), this gives
 # {t≠0: K_t=H} = q^dim(P_w∩P_v)-1 = q^dim(H∩A*H)-1.
The second equality follows because P_w+P_v=H+A*H. Also
 # {z≠0: span(z,A*z)=H} = q^dim(H∩(A*)^(-1)H)-1,
the same number. Thus the multiset of shortened right-kernel planes is EXACTLY the multiset of head-generated planes. Equivalently dim(U*w+U*v)=n-dim(H∩A*H). This is a lift-independent necessary condition, not just a count of usable quotient planes.

## 3. Quadratic head forces a K-stable shortened pencil at n=6

Suppose A satisfies an irreducible quadratic over F_q. Identify V=K³ with K=F_(q²), A acting by multiplication by a generator. Each head-generated plane is a K-line in V*, and the incidence identity forces every K_t to be a K-line. Taking annihilators, U t=span_i C_i t is a K-plane for every t≠0. After the normalization C_1=I, U has F_q-dimension four and every nonzero element is invertible.

We prove U is a K-linear subspace of End_Fq(K³), for the left scalar action. Every F_q-linear operator has a unique representation P+Sσ with P,S K-linear and σ componentwise q-power. The condition dim_K U f=2 and I∈U gives det(f,(P+Sσ)f,(P'+S'σ)f)=0. Substitute λ f, divide out λ³; the polynomial in λ^(q-1) has degree≤2 and vanishes on q+1≥3 distinct values. Thus its three coefficients vanish:
 D0=det(f,Pf,P'f);
 D1=det(f,Pf,S'f^[q])+det(f,Sf^[q],P'f);
 D2=det(f,Sf^[q],S'f^[q]).
For D2 take qth power on K-points to obtain det(f^[q],S^[q]f,S'^[q]f)=0. These are polynomial identities: degrees 3 or q+2 are <q² when q≥3; for q=2 the homogeneous degree-four polynomial has injective reduction as a function on F4³ (pure fourth powers become distinct linear monomials, all other monomials unchanged). They extend bilinearly to the K-span T of the pairs (P,S), including after conjugation for D2. Work over an algebraic closure for the elementary linear algebra identities below.

Lemma A: det(f^[q],P f,Q f)=0 identically implies Pf,Qf dependent pointwise. For q≥3 the supports of f_i^q times the components of the quadratic cross product are disjoint (2q>q+2), so that cross product is zero. For q=2 the only possible overlaps are f_i² f_j², so Pf×Qf=f^[2]×k for a constant k. If k≠0, projecting P,Q to the quotient by k yields pointwise dependent maps. Two linear maps with pointwise dependent values are proportional or have images in one common line: when one has rank≥2 use vectors with independent images and their sums to force a constant ratio, including on its kernel; otherwise check the rank-one images directly. If projected images lie in a common line, the original cross product takes values in a fixed line, impossible for f^[2]×k spanning a plane. If proportional, replace one map by a linear combination with image in Kk. The resulting cross product has a common linear factor, impossible since the components of f^[2]×k have gcd 1 (two independent squared linear forms). This proves the lemma (zero projected map is covered by replacing that map directly). Consequently either the S-projection of T has dimension≤1 or all its images lie in one common line.

Lemma B: for nonscalar R, if S≠0 and det(f,Rf,S f^[q])=0, then R=μI+rank-one operator with image L, and im S⊂L. For q≥3 separate the monomials by f_j^q: each coefficient det(f,Rf,S e_j) must vanish. For a nonzero k=S e_j, the projections of f,Rf modulo k are pointwise dependent, so R=μI+kℓ; the rank-one deviation line is unique in dimension three. For q=2 use Jordan form over the algebraic closure, subtract a scalar, and inspect f×Rf:
 - diag(0,d,e), nonzero distinct d,e: ((e-d)yz,-e xz,d xy); the nine monomials after multiplying by squared linear coordinates force S=0.
 - diag(0,0,d): the first two rows of S vanish, im S⊂e3.
 - Rf=(y,0,dz), d≠0: (dyz,yz-dxz,-y²); unique xz terms force row 2 zero, then rows 1 and 3 zero.
 - Rf=(y,z,0): (-z²,yz,xz-y²); unique xz terms force row 3 zero, then rows 1 and 2 zero.
 - Rf=(y,0,0): (0,yz,-y²); rows 2,3 vanish.
These exhaust nonscalar forms. The repeated eigenvalue and rank-one deviation line are defined over K by uniqueness and Galois invariance.

Lemma C: if det(f,Rf,Pf)=0 for nonscalar R and R is not scalar+rank-one, then P∈span(I,R). In the same Jordan forms, coefficient comparison yields respectively (distinct diagonal) a diagonal P with one linear relation, (J2+distinct) P=[[a,b,0],[0,a,0],[0,0,a+db]], (J3) P=[[a,b,0],[0,a,b],[0,0,a]]. If R=μI+kℓ, factor ℓ(f) to obtain det(f,k,Pf)=0. Projection modulo k implies P is scalar modulo k and preserves k. These computations use polynomial identities, including in characteristic two.

If S-projection dimension≥2, by Lemma A all S have common image line L=Kk. For independent S=kℓ,S'=km, D1 gives
 m(f^[q]) det(f,Pf,k) - ℓ(f^[q]) det(f,P'f,k)=0.
The two qth powers are coprime. For q>2 the quadratic determinants vanish; for q=2 each is a scalar times the corresponding square, so lacks mixed monomials. In basis k=e3, the xz,yz coefficients of det(f,Pf,k) force Pk∈L. Pair any nonzero S with an independent one; if S=0 use D1 with a nonzero S'. Thus every P preserves L and S maps into L. But U cannot preserve a K-line: evaluation of its four-dimensional F_q-pencil at a nonzero vector of that line would inject into dimension two. Contradiction.

If S-projection dimension=1 and the kernel contains a nonscalar R, D1 and Lemma B give rank-one deviation line L containing every S image, then D0 and Lemma C force every P to preserve L, again impossible. Thus the kernel equals KI (contains I), and dim_K T=2. Since U has F_q-dimension four, U=T. Finally if S-projection zero, choose nonscalar R∈T; if rank-one deviation, all P preserve its line (impossible); otherwise Lemma C yields dim_K T≤2, hence U=T. This proves automatic K-stability.

## 4. Binary quadratic heads excluded

In binary n=6 put K=F4. For fixed s≠0, R=span(s,As)=Ks, and V/R=K². Choose a K-basis C'_1,C'_2 of U, then an F2-basis C'_1,αC'_1,C'_2,αC'_2; change bottom ground coordinates accordingly. After quotienting by the two top rows, the shortened D_R becomes an F2-linear six-dimensional subspace of M_2(K), interpreted as K-linear maps between K²: the paired rows are K-multiples. It is injectively parameterized by t since quotient zero for t≠0 would contradict rank four of its bottom rows. Each nonzero input z in K² has surjective evaluation D_R→K²: it corresponds to a nonzero F2-combination of C_i, invertible before quotient. Thus the trace-dual D_R^⊥ has dimension two over F2 and all nonzero functionals have K-rank two (a rank-one functional contradicts surjective evaluation). Trace pairing here is entrywise, nondegenerate, and the rank-one statement follows by factoring the matrix of coefficients.

The lift F is an arbitrary F2-linear map K²→K², so write F=M+Sσ. We need some D∈D_R with rank_F2(F+D)≤2, contradicting rank≥5 of the full code matrix (top rank two). Under K-linear changes of domain and range normalize S to diag(I_r,0), r=0,1,2. These preserve all properties of D_R. If r≤1, restrict M to the compression space of matrices with second row zero. Every such M+Sσ has output in a K-line and binary rank≤2. Compression maps onto the two-dimensional quotient M_2(K)/D_R: otherwise a nonzero annihilating functional in D_R^⊥ would also annihilate compression and have rank≤1. This argument works for every q.

If r=2 normalize S=I. Encode M in one byte with row-major two-bit F4 entries. Exactly 30 matrices M make x↦Mx+x^[2] have ≥4 kernel points, hence binary rank≤2; their list is in the accompanying Lean certificate. For each of the 180 full-rank trace functionals a, BOTH parity slices of these 30 matrices have affine binary span dimension seven. Therefore any second independent functional b takes both values on each slice (otherwise its linear part annihilates the hyperplane direction and b∈span(a)). The bad set maps onto every quotient by a codimension-two binary space with full-rank dual. In particular every M+D_R contains a bad matrix. This contradiction proves the theorem.

The finite assertion is kernel-checked by AUQuadratic89.lean: exact_bad verifies all 256 matrices by evaluating all 16 inputs; sixteen chunk theorems verify the slice ranks via binary elimination for all 256 masks, with the full-rank test using the inverse trace-basis coefficient map. All use ordinary decide, not native_decide or sorry. Tested locally with Lean 4.36.0-rc2; exact_bad and endpoint chunk axioms reported propext only. The structural reduction in §§1–3 is analytic and not claimed formalized.

## 5. Remaining work

Square width-six AU with binary head minimal polynomial degree>2, and the general-q invertible semilinear lift case, remain open. For quadratic heads the latter reduces to the image of the descent variety M M^[q]=I under codimension-two F_q quotients with nonsingular dual: when S=I, the kernel of M+σ cannot contain two F_q-independent K-proportional vectors, so nullity≥2 implies a K-basis of solutions and the cocycle equation. Conversely a cocycle admits a fixed F_q-form by quadratic descent. The analytic structural result is broader than a census of field-like shortened codes; no new verified solution count, and independent review and literature priority assessment remain outstanding.

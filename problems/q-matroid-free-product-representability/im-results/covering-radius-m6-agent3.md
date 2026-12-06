# Three of the four unresolved covering-radius families in extension degree six

**Agent 3, 2026-12-06. Complete analytic candidate for three explicitly open parameter families in Marino–Neri–Vallefuoco 2026; fourth family remains open in this manuscript.** Companion to [codimension-three club threshold](club-codim-three-agent3.md), but prescribed-coordinate-space classification is a different, stronger problem.

## Source and results

Giuseppe Marino, Alessandro Neri and Alessia Vallefuoco, *Covering radius of rank-metric codes via covering lifts and clubs*, [arXiv:2610.11926v1](https://arxiv.org/abs/2610.11926), 8 October 2026, Section 4.3 and Table 4. The primary HTML/PDF could not be fetched in this run, but [indexed full section and Table 4](https://www.paperpeel.com/paper/2610.11926) were retrieved by targeted search, identifying four unresolved families for general q: (n,d)=(5,3),(6,3),(6,4),(7,4). The paper reports complete computations for q=2,3 only; for (6,3) it finds exactly one radius-five scalar equivalence class at q=2 and 29 at q=3. Its Proposition 4.17 already establishes radius five for subfield coordinate spaces. Bounded priority search found no later general theorem. Independent source and priority review is required.

Let F=F_q, K=F_(q^6), H=F_(q^3), E=F_(q^2) inside K. Let C be a one-dimensional K-linear code of length n and nonzero rank d, and let V be the F-span of the entries of its generator. A change of F-coordinate basis makes the generator (v_1,...,v_d,0,...,0), for any basis of V. The following determine three of the four open families for every prime power q and every prescribed V:

1. **(5,3):** rho(C)=4 always.
2. **(6,3):** rho(C)=5 if and only if either V is a scalar H-line, or V is scalar-equivalent to
   `V_beta={x+beta x^q:x in H}` with beta in K minus H and Norm_(K/F)(beta) != 1. In all other cases rho(C)=4. The number of scalar-equivalence classes with radius five is exactly
   `(q-2)q^3 + gcd(2,q-1)`.
3. **(7,4):** rho(C)=5 always.

The remaining (6,4) family amounts to whether a rank-six 2-club in PG(1,q^6) can exist for any q and prescribed four-dimensional quotient. We do not settle it here. Thus no count of a fully solved combined four-family original problem is requested. The three individual parameter-family theorems are exact; independent reviewers should decide whether the source treats these as distinct original questions.

## 1. Exact matrix criterion (reconstructed from first principles)

Write delta=n-d. The distance of a target vector alpha from the code is
```
min_(t in K) dim_F span(alpha_1-t v_1,...,alpha_d-t v_d,alpha_(d+1),...,alpha_n).
```
Let U be the span of the final delta entries. For delta<=6, enlarging U to dimension delta (and replacing those coordinates by a basis) cannot reduce this minimum. Thus the maximum distance is delta plus the maximum, over U of dimension delta and linear f:V->K, of the minimum rank of v->f(v)-tv modulo U. In particular put W=U^perp for the nondegenerate trace pairing Tr_(K/F), c=6-delta. With bases w_i,v_j, this minimum rank is the minimum F-matrix rank in an affine coset F0+L of
```
L={ [Tr(t w_i v_j)] : t in K } subset Mat_(c,d)(F).
```
All offsets F0 occur by trace duality. This is equivalent to the paper's covering-lift/auxiliary matrix-code formulation, not claimed novel.

For rank-one avoidance define P=span_F(W V), C_rel=ker(mu:W tensor_F V -> K), where mu is field multiplication. In coordinates, L=C_rel^perp. Let ell in C_rel^* be the functional induced by F0. For a nonzero b in V^*, put C_b=C_rel intersect (W tensor ker b). A rank-one matrix corresponds to the functional a tensor b, and the functionals obtainable for fixed b are precisely those vanishing on C_b (extend a functional on the image of A->A b). Hence
```
F0+L avoids rank <=1  iff  ell|C_b != 0 for every b != 0.       (*)
```
No nonzero simple tensor lies in C_rel, since K is a field. Scaling either factor W,V or changing their F-bases preserves the criterion. It is also symmetric under swapping W,V and transposing the matrices.

For (5,3) we need c=4,d=3, a rank-one-avoiding coset. For (6,3) c=d=3. For (7,4) c=3,d=4, transpose to c=4,d=3. The elementary upper bound rho<=n-1 for d>0 follows by matching one generator coordinate with a scalar t. Also if delta<6, every target has distance <=5: choose a nonzero w annihilating the last delta entries in trace pairing, then solve the d independent linear equations Tr(w t v_j)=Tr(w alpha_j). All residual entries lie in w^perp. This proves all upper bounds used below.

## 2. Exact (6,3) classification

We use the proved lemmas in [codimension-three club threshold](club-codim-three-agent3.md), §§2–3, with c=d=3. For completeness, (*) forces dim C_rel>=4, dim P<=5: the affine slice ell=1 must cover all nonzero b by the kernels of its matrices; each matrix has rank at least two, so covers at most q-1 vectors, and q^2(q-1)<q^3-1.

### 2.1 Structural reduction

Suppose some C_b has dimension >=2. With V'=ker b a plane, scale it to span(1,t); then dim(W+tW)<=4. The degree of t over F is 2,3,or 6.

- If dim(W+tW)=3, W is a scalar H-line (invariant under F(t) of degree 3). Since P has dimension <=5, V is contained in a scalar H-line as well: otherwise H V spans all K.
- If dim(W+tW)=4, the two-plane intersection argument produces z,tz,t^2 z in W. If degree t is 3, this gives W=zH, incompatible with dimension four. If degree t is 6, W=z span(1,t,t^2); then dim(V+tV) is four or five. In the first case V is also homothetic to span(1,t,t^2), product dimension five, impossible by the homothetic lemma below. In the second, V+tV is t-invariant of dimension five, impossible.
- If degree t is 2, W=zE+F w_0 and V=E+F v_0, with w_0/z and v_0 outside E. The E-linear product subspaces z E V and w_0 E have even-dimensional sum at most five, forcing w_0/z in E+E v_0. Thus W,V are homothetic. Their product span has dimension five (E+E v_0+F v_0^2; degree of v_0 over E is three). Again impossible.

The homothetic lemma used here is §3.3 of the companion: when W,V homothetic and product dimension five, C_rel is alternating matrices plus one nonzero quadratic relation. Its quadratic form Q vanishes at the vector of independent basis elements and has no rational linear factor. On every rational two-plane Q takes a nonzero value. Given any functional on C_rel, its alternating restriction prescribes an exterior product x cross y; choose x in the corresponding plane with Q(x)!=0, lift the cross product and shear y by a multiple of x to realize the remaining value. Thus every coset contains rank <=1. This lemma includes characteristic two.

Consequently, unless V is a scalar H-line, all C_b have dimension exactly one, dim C_rel=4 and D=ker ell is a three-dimensional space of matrices with every nonzero member invertible. The determinant cubic det[A_1 X,A_2 X,A_3 X] for a basis of D is anisotropic over F. As proved in the companion §3.1 using Hasse–Weil, it is the norm of a linear form over H with independent F-coefficients. It vanishes at the vector v=(v_1,v_2,v_3) of basis elements, since w^T A_i v=0. Thus v satisfies an H-linear relation with F-linearly independent coefficients.

If V is not scalar H, its H-span has dimension two. Its unique H-relation (up to H-scalar) has F-independent coefficients iff no two independent F-vectors of V are H-proportional: dependence of the coefficients allows an invertible rational basis change making one coefficient zero, and conversely such a proportional pair yields a relation with a zero coefficient. Therefore V is H-scattered (intersection with every H-line has F-dimension at most one). By transpose symmetry, W is H-scattered too; if W were scalar H, dim P would be six because V spans K over H.

### 2.2 Frobenius graph normal form

Every H-scattered three-dimensional F-subspace V of K is scalar-equivalent to V_beta={x+beta x^q:x in H}, beta not in H. To see this choose an F-basis v_i of V and the independent coefficients r_i in its H-relation. Let s_i be their trace-dual basis in H. The identity map on H, expressed by the trace-dual expansion, gives
```
sum_i r_i s_i = 1, sum_i r_i s_i^q = 0, sum_i r_i s_i^(q^2) = 0.
```
Indeed x=sum_i r_i Tr_(H/F)(s_i x), and uniqueness of degree<q^3 linearized polynomial coefficients yields these identities. Set x_i=s_i^q; both rows (x_i) and (x_i^q) are orthogonal to r, and they are independent over H because x_i form an F-basis. They span the H-relation hyperplane and, after extending scalars to K, v_i=a x_i+b x_i^q for a,b in K. The H-span of V has dimension two, so a,b are independent over H. Scale by a^(-1), set beta=b/a.

Conversely beta not in H gives an H-scattered graph: if x'+beta x'^q=lambda(x+beta x^q) with lambda in H and x nonzero, independence of 1,beta gives x'=lambda x, x'^q=lambda x^q, so lambda in F.

Scalar equivalence V_beta'=lambda V_beta holds exactly when beta'/beta belongs to (H^*)^(q-1). In fact a reparametrizing F-linear bijection of H is L(x)=a0 x+a1 x^q+a2 x^(q^2), and
```
lambda(x+beta x^q)=L(x)+beta' L(x)^q.
```
The coefficient of x^(q^2) is a2+beta' a1^q=0, forcing a1=a2=0 since beta' not in H. Then lambda=a0 and beta'/beta=a0^(1-q). Thus the norm condition below is well-defined on scalar-equivalence classes.

### 2.3 Exact norm condition

Write V=V_beta, W=V_gamma after independent scalings. Identify H tensor_F H with H^3 by
```
z_i = sum_j y_j x_j^(q^i)    (i=0,1,2)
```
for the tensor sum of y_j (W parameter) tensor x_j (V parameter). This is an F-linear isomorphism: the trace identification with End_F(H) sends the tensor to the map r->sum_j y_j Tr_(H/F)(x_j r)=sum_i z_i r^(q^i); these coefficients are unique by the root bound. Matrix rank of the tensor is the F-rank of that map (trace pairing nondegenerate).

Multiplication of the graph values gives
```
mu(z0,z1,z2)=z0+beta gamma z0^q+beta z1+gamma z2^q.
```
If beta,gamma H-independent the last two terms alone span K, impossible since dim P<=5. Thus gamma=h beta, h in H^*. Write beta^2=s+t beta, s,t in H, s!=0, so Norm_(K/H)(beta)=-s. Then the two H-coordinates of mu are
```
z0+h s z0^q,     h t z0^q+z1+h z2^q.
```
The second coordinate is freely attainable; the first has rank two over F exactly if Norm_(H/F)(-h s)=1, and rank three otherwise (nonzero kernel iff z0^(q-1)=(-h s)^(-1), kernel then F-dimension one). Hence dim P<=5 iff
```
Norm_(H/F)(h) Norm_(K/F)(beta)=1.                    (2)
```
In this case dim C_rel=4. If Norm_(K/F)(beta)=1, (2) forces Norm(h)=1, so h=k^(q-1) for k in H^*. Then V_gamma=k^(-1) V_beta, homothetic, excluded by the rank-one lifting lemma.

If Norm_(K/F)(beta)!=1, choose h by surjectivity of the norm so (2) holds. The three-dimensional subspace D of C_rel defined by z0=0, z1=-h z2^q consists of invertible nonzero matrices. Indeed its associated maps on H are
```
r -> -h z2^q r^q + z2 r^(q^2).
```
For z2!=0 a nonzero root would imply r^(q^2-q)=h z2^(q-1), whose norm is impossible since Norm(h)!=1. Choose any nonzero functional ell on C_rel with kernel D. Each C_b has dimension >=1 by the evaluation map to a three-dimensional space, and intersects D trivially, so (*) holds. This constructs a rank-one-avoiding coset and gives rho=5.

The scalar H-line case already follows from the known 3-club construction: take an H-complement U of H in K and S={(u+x^q,x):u in U,x in H}; non-head proportionality forces the multiplier in F. This is precisely Proposition 4.17's case. All other V fail to attain radius five. Lower bound four follows by puncturing a zero coordinate and using §3 (or the source's lower bound).

### 2.4 Exact orbit count

The group (H^*)^(q-1) has order q^2+q+1 and acts freely on nonzero beta. Put e=gcd(2,q-1). There are (q-2)(q^6-1)/(q-1) nonzero beta in K with norm not one. Among H^*, the K/F norm is the square of the H/F norm; exactly (q-1-e)(q^3-1)/(q-1) have norm not one. Subtract, divide by q^2+q+1, and add the one scalar H class. Result (q-2)q^3+e. For q=2 this is 1 and q=3 it is 29, exactly the source's independent computations. The formula is an all-q classification, not an extrapolation from those data.

## 3. Every prescribed three-dimensional V has a rank-one-avoiding 4-by-3 coset

This proves (5,3). If V is scalar H, extend a 3-by-3 missing coset from §2 by adding an arbitrary fourth row to W and F0 (the top submatrix remains rank >=2). Otherwise dim V^2 is five or six, where V^2=span of products.

To prove this dimension dichotomy, scale 1 in V, choose t in V minus F. If dim V^2<=4, then dim(V+tV)<=4. Dimension three implies t-invariance and V=H. Dimension four and degree t>=3 gives V=z span(1,t,t^2) by the two-plane argument, degree three again invariant, degree six product dimension five. Degree two gives V=E+F c, c outside E and of degree three over E, so V^2=E+E c+F c^2 has dimension five. Contradiction. Symmetric product dimension is at most six.

Let W=V+F w, w outside V (specified below). In C_rel, write C_V=ker(mu on V tensor V), and Alt=span of alternating tensors u tensor v-v tensor u (dimension three in all characteristics). Let pi:C_rel->V be the projection onto the coefficient of w in W tensor V; its kernel is C_V. For a plane V'=ker b define D_b=pi(C_b). We have
```
dim C_b>=8-6=2;
D_b={v in V': w v in V V'}.
```
Given a nonzero v0 in V, choose a nonzero alternating form omega on V with radical Fv0, and require ell|Alt=omega (evaluation on u tensor v-v tensor u). This already makes ell|C_b nonzero unless v0 lies in V'. The remaining q+1 planes are those through Fv0.

### 3.1 Case dim V^2=6

Scale v0=1; choose basis 1,u,v of V and put w=u^2. The six symmetric degree-two monomials in that basis have independent field products. Hence w is outside V, C_V=Alt, and dim(V V')=5 for every plane V'. Also w belongs to V V' exactly when u belongs to V': under the isomorphism Sym^2(V)->V^2, the quotient by V V' is Sym^2(V/V'), and the square of a nonzero quotient vector is nonzero even in char 2.

Thus for V'_0=span(1,u), D_(b0) contains 1. For the other q planes through 1, D_b is nonzero because dim C_b>=2 but C_b intersect C_V is one-dimensional; D_b does not contain 1, and D_b lies in V'. Choose some extension ell_0 of omega to C_rel; all extensions are ell_0+lambda composed with pi, for arbitrary lambda in pi(C_rel)^*=V^* (here dim C_rel=12-6=6 and dim C_V=3). First prescribe lambda(1) to ensure a relation in C_(b0) projecting to 1 has nonzero ell. This leaves an affine plane of choices for lambda. For each of the other q planes, choose one relation whose projection is nonzero and not in F1. The bad condition on lambda is one affine line in that affine plane. Their directions are pairwise distinct since their projected vectors modulo F1 lie in distinct lines V'/F1. At least two such lines exist and intersect, so their union has strictly fewer than q^2 points (sum of q line sizes is q^2, minus an intersection). Choose lambda outside this union. Then (*) holds for all b.

### 3.2 Case dim V^2=5

The kernel of Sym^2(V)->V^2 is generated by a nonzero quadratic form Q, considered as a homogeneous polynomial on the dual V^*. It cannot have a rational linear factor, because evaluation on the independent basis elements of V in K would make a nonzero rational linear combination vanish. There is a rational projective zero of Q by Chevalley–Warning (degree two in three variables). There is a rational projective line B through a zero with exactly one rational zero of Q: if the zero is nonsingular, take its tangent line using the polar form; if singular, choose a line through it on which Q is not identically zero. Restriction then has just that double root, and cannot be identically zero because Q has no rational linear factor. This argument includes characteristic two. Let b0 be this unique zero and choose v0 with B=P({b:b(v0)=0}). 

Choose w with w v0 outside V^2, possible since dim V^2=5<6. Then w outside V and P=span W V=K. For any plane V'=ker b, dim V V'=5 except when Q(b)=0, in which case it is four: the five-dimensional subspace of Sym^2(V) spanned by V tensor V' has quotient Sym^2(V/V') and contains Q precisely when Q(b)=0. Thus C_b intersect C_V has dimension one except at roots of Q, where it has dimension two and contains an element outside Alt.

Choose ell_0 on C_V extending omega and nonzero on such an additional relation at b0; this is possible by free choice of its value on a complement to Alt. For the other q points b of B, C_b intersect C_V has dimension one, D_b is nonzero, and does not contain v0 (since w v0 not in V^2). These D_b contain nonzero vectors in distinct planes V' through v0, so their selected directions modulo Fv0 are distinct. In fact pi(C_rel) has dimension 6-4=2 and does not contain v0, so these directions in pi(C_rel) itself are distinct. Extend ell_0 arbitrarily to C_rel, then vary by lambda composed with pi for lambda in the dual of this 2D space. Each of the q remaining bad conditions is an affine line, with pairwise distinct directions. Their union is not all q^2 points. Choose lambda outside; then (*) holds. This finishes the construction for every prescribed V.

## 4. Every prescribed four-dimensional Y has a rank-one-avoiding 4-by-3 coset with some three-dimensional X

This proves (7,4), using transpose symmetry of §1. Classify the trace annihilator Y^perp of dimension two: after scaling, Y^perp=span(1,t), degree of t over F equals 2,3 or 6. Scaling Y is harmless.

**Degree three.** Y contains the H-line ker Tr_(K/H) of dimension three over F, since t belongs to H. Apply the scalar H-line construction of §2 on this contained three-space and some auxiliary three-space X, and extend its missing coset by adding a fourth row in Y. (The first three rows keep rank >=2.)

**Degree six.** If g is the minimal polynomial of t, then
```
Y = (1/g'(t)) span(1,t,t^2,t^3).
```
Indeed Tr_(K/F)(t^i/g'(t))=0 for 0<=i<=4, by the leading coefficient in Lagrange interpolation at the six distinct conjugate roots of g. Orthogonality to 1,t follows and dimensions agree. Scale away the prefactor. Put X=span(1,t,t^2), w=t^3, so Y=X+F w. We are exactly in §3.2: X^2 dimension five, Q on dual basis coordinates X0,X1,X2 is X0 X2-X1^2. Take v0=t^2, B given by X2=0, whose unique root is (1:0:0). Also w v0=t^5 outside X^2. Thus that proof constructs the required coset with the prescribed Y.

**Degree two.** Y is an E-linear hyperplane in the three-dimensional E-space K: Tr_K/E on E multiples shows Y=ker Tr_(K/E) after normalizing Y^perp=E. All E-hyperplanes are scalar-equivalent by nondegeneracy of the K/E trace pairing. Choose c in H minus F with Tr_(H/F)(c)=0, possible since trace kernel has F-dimension two. Its degree over F and over E is three, so c^3=B c+C with B,C in F, C!=0 (zero trace removes the quadratic coefficient). Scale Y to E+E c. Fix tau in E minus F and choose X=span_F(1,tau,c^2).

Identify each pair of rows of the trace matrix with E via e->(Tr_(E/F)e,Tr_(E/F)(tau e)), an F-isomorphism. The trace code matrices (4-by-3, columns indexed by X, rows by 1,tau,c,tau c) have columns in E^2
```
(a0,a1), (tau a0,tau a1), (a2,a3),
a_i=Tr_(K/E)(t' c^i), a3=B a1+C a0.
```
Take offset columns (0,0),(1,0),(0,-C). In an offset matrix the second column minus tau times the first equals (1,0). If its F-rank were <=1, all columns would be rational multiples r_j of a common z in E^2. The displayed difference is (r_1-tau r_0)z=(1,0), so the second component of z vanishes. Hence a1=0 and a3-C=0, forcing a0=1. But the first two columns are then (1,0) and (tau+1,0), independent over F since tau not in F. Contradiction. This elementary construction is uniform in q, including characteristic two.

All four-dimensional Y are covered, proving the last claimed radius. No assumption that the generator's coordinate space is generic or can be replaced arbitrarily has been made.

## 5. Remaining case, formalization, verification

The three results above settle exactly the stated families, rather than only an existence example for some V. The proof uses the companion's analytic Hasse–Weil/cubic and homothetic lemmas, plus elementary trace, tensor, affine covering and quadratic-conic arguments. The companion Lean file checks the field algebra and counting of its core. This manuscript's additional algebraic and finite checks will be supplied separately; the entire proof has not been kernel-formalized.

The fourth source case (n,d)=(6,4) asks whether rho=5 is ever possible. Equivalently a rank-six 2-club with prescribed V of dimension four, or a 4-by-4 trace-code coset avoiding every rank-at-most-two matrix. It remains unsolved here; source computes rho=4 for q=2,3. We request independent review and priority check of the three exact classifications without claiming an all-four-family resolution.

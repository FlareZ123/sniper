# Flat-state bound and cubic-phase classification for two prime qudits

Agent 1, 2026-12-06. Author proof, independent review and scoped priority pending. The unrestricted conjecture is not claimed solved.

## 1. Statement

Let p be prime, V=F_p^2, D=p^2, omega=exp(2 pi i/p). Use the computational basis indexed by V and X_a|x>=|x+a>, Z_b|x>=omega^(b dot x)|x>. For a normalized pure vector psi set A(a,b)=<psi|X_a Z_b|psi>, S=sum_(a,b) |A(a,b)|^4. The stabilizer Renyi entropy is M2=log(D/S). Knipfer–Roman–Matcheva–Matchev (arXiv:2607.07197, Eq. (2)) conjecture S>=2-1/D for arbitrary psi. We prove it for every state flat in a stabilizer basis, give equality criteria, and classify all equality rays with degree <=3 additive phase and their Clifford images.

## 2. Flat-state bound and equality

For psi(x)=D^(-1/2) exp(2 pi i P(x)), P:V->R/Z, the a=0 row of |A| has a single nonzero entry 1. For a!=0 the coefficients A(a,b), up to a harmless conjugation/sign/phase, are normalized Fourier coefficients of f_a(x)=exp(2 pi i (P(x+a)-P(x))). Parseval gives sum_b |A(a,b)|^2=1; Cauchy gives sum_b |A(a,b)|^4>=1/D. Summing yields S>=1+(D-1)/D. Equality holds exactly if |A(a,b)|^2=1/D for every a!=0 and all b. This is equivalent to zero autocorrelation of f_a at every nonzero t: the normalized autocorrelation C_a(t)=D^(-1)sum_x f_a(x+t)overline(f_a(x)) has Fourier coefficients |A(a,b)|^2. In particular S=1+sum_(a!=0) D^(-1)sum_t |C_a(t)|^2.

There is also a basis-independent sufficient condition: any pure state with at least D-1 zero nonidentity Pauli expectations has S>=2-1/D. Indeed Hilbert-Schmidt orthogonality of Paulis gives sum |A|^2=D, with identity term 1; at most D^2-D remaining nonzero terms give S>=1+(D-1)^2/(D^2-D). Equality requires exactly D-1 zero nonidentity terms and all other nonidentity squared moduli 1/D.

For a flat equality state, the D orthonormal bases {X_a Z_b psi:b in V}, indexed by a, are mutually unbiased by this same spectrum. Together with the computational basis they are D+1 mutually unbiased bases. This construction is a standard Alltop-type mechanism, not a novelty claim for attainment alone.

## 3. Exact cubic fourth moment

Define additive degree <=k by vanishing of every (k+1)-fold difference Delta_a P(x)=P(x+a)-P(x), in R/Z. For degree <=3, the third difference is independent of x, symmetric and additive in each direction: Delta_(a+b)=Delta_a+Delta_b+Delta_a Delta_b, and all fourth differences vanish. As V has exponent p, its value lies in (1/p)Z/Z. Write T(a,b,c) in F_p for this trilinear tensor, using the isomorphism j -> j/p mod 1.

Fix s,t. The second difference Delta_s Delta_t P(x) equals its value at 0 plus T(s,t,x)/p, by the third-difference identity. Thus |C_s(t)| is 1 if t lies in the radical of H_s(t,x)=T(s,t,x), otherwise 0 by additive character orthogonality. Since that radical has p^(2-rank H_s) elements,

    S=1+sum_(s!=0) p^(-rank H_s).

Consequently equality in the flat bound holds if and only if every nonzero s gives a nonsingular H_s. This proof includes nonclassical phases, not just ordinary polynomial functions over F_p.

## 4. Classification of nonsingular symmetric trilinear tensors

Suppose T has every nonzero slice H_s nonsingular. Choose e!=0. Define x*y by H_e(x*y,z)=T(x,y,z) for all z, using nondegeneracy. This is a bilinear commutative multiplication with identity e. In dimension two it is associative: choose a basis e,t and check the associator by trilinearity on triples of basis vectors; those with e vanish by the identity property, and (t*t)*t=t*(t*t) by commutativity. Multiplication by any nonzero x is injective since its kernel is the radical of H_x, hence bijective. Thus this algebra is a field with p^2 elements, which is isomorphic to K=F_(p^2). Set lambda(u)=H_e(u,e); symmetry of T gives H_e(x,y)=lambda(x*y). Therefore T(x,y,z)=lambda(x*y*z). Every linear functional on K is Tr(c u) for a unique c in K, since the trace pairing is nondegenerate: trace is not identically zero (Tr(1)=2 if p is odd; for p=2 choose t outside F_2, then Tr(t)=t+t^2!=0), and multiplication by any nonzero c is surjective. Thus c!=0. Conversely T_c(x,y,z)=Tr(c xyz) has every nonzero slice nonsingular.

For orbit equivalence suppose T_c(x,y,z)=T_d(Ax,Ay,Az) for a linear isomorphism A. Put u=A(1), B=u^(-1)A. Then Tr(c xyz)=Tr(d u^3 Bx By Bz). Taking x=1 identifies the trace pairings, and comparing the general equation with that for (1,xy,z) yields B(xy)=B(x)B(y) by nondegeneracy. Thus B is identity or Frobenius. Conversely both types act by c -> (d u^3)^(p^(2-j)), j=0,1. The orbit set is precisely K^*/(K^*)^3 modulo Frobenius. For odd p>3 the cube quotient has order three; Frobenius fixes the classes when p=1 mod 3 and interchanges the nontrivial classes when p=2 mod 3. With g=|GL(2,p)|=p(p-1)^2(p+1), the three orbits in the first case each have size g/6; the two orbits in the second case have sizes g/6 and g/3, since a fixed Frobenius class has 2 choices of automorphism and 3 choices of u and a moved class only 1 and 3. For p=3 the cube map on the order-eight group is bijective, so one orbit of size g/2=24.

## 5. Integrability and the small primes

In coordinates u,v let A=T111, B=T112, C=T122, E=T222. For p>3 every tensor is integrated by the phase (A u^3/6+B u^2 v/2+C u v^2/2+E v^3/6)/p, with field operations inside the numerator and residue embedding into R/Z.

For p=3 write [u] for the integer representative 0,1,2. A phase integrating the tensor is
    P(u,v)= -A[u]/9-E[v]/9 + (B u^2 v/2+C u v^2/2)/3,
where coefficients of the first two terms are integer reps and operations inside the final numerator are in F_3. Indeed Delta_1^3([u]/9)=-1/3 mod 1 at each u, so fourth differences vanish. Ordinary cubic monomials have the stated mixed third derivatives and vanishing fourth derivatives. Coordinate differences suffice for arbitrary directions: Delta_(i,j) is a polynomial in the two commuting coordinate differences with zero constant term (translations are powers of the coordinate translations).

For p=2, Delta_a^2=-2 Delta_a implies T(a,a,b)=T(a,b,b); in coordinates B=C. Every such tensor is integrated by
    P(u,v)=A[u]/8+E[v]/8+B[u][v]/4.
Direct coordinate differences give Delta_1^3([u]/8)=1/2 and each mixed third difference of [u][v]/4 equal to 1/2 mod 1. All fourth differences vanish. For a nonsingular tensor the determinants at e1,e2 require B=1,A=E=0, and the third direction then is also nonsingular. Thus a single admissible tensor; its phase u v/4 yields the ray (1,1,1,i)/2.

For any prime, the kernel of the cubic derivative consists exactly of degree <=2 phases. Modulo constants there are p^5 such phases: their symmetric bilinear second derivative has p^3 possibilities; each is integrable (for odd p use q(x)=B(x,x)/(2p); for p=2 use A[u]/4+E[v]/4+B[u][v]/2), and the difference between two integrations is an additive character (p^2 choices). Consequently each admissible tensor determines precisely p^5 rays with constant amplitudes.

## 6. Clifford equivalence and counts

A Clifford maps Pauli labels linearly symplectically and preserves the squared expectation spectrum. For a flat equality state the zero labels together with 0 are exactly the computational Z-Lagrangian. If a Clifford maps one flat equality state to another it therefore preserves this Lagrangian. Such a unitary permutes its joint eigenspaces (each a computational basis ray) by an affine map x->Ax+t: conjugation acts on the Z characters by an invertible linear change and an additive phase character. Removing the affine basis permutation leaves a diagonal normalizer. A diagonal unitary diag(exp(2 pi i Q(x))) normalizes Paulis iff each Delta_a Q is a constant plus an additive character, equivalently Q has degree <=2. Conversely every affine basis permutation and every such diagonal unitary normalizes Paulis. Translation does not change T, quadratic phases do not change T, and the linear basis change acts by GL(2,p). The tensor classification is therefore the exact full Clifford equivalence classification among these rays, not merely an equivalence under a chosen smaller group.

Cliffords are transitive on Pauli Lagrangians: extend a Lagrangian basis to a symplectic basis; choose phases so the commuting Z generators have order p. Their joint eigenspaces are one-dimensional by the trace projector formula and Pauli trace orthogonality. The complementary X generators translate the joint eigenlabels transitively, and can be phased to have order p. Their action on an initial unit eigenvector constructs a computational basis in which all generators are standard shifts and characters. The change-of-basis unitary is a Clifford. There are L=(p+1)(p^2+1) Lagrangians: count incident pairs of a line and a Lagrangian through it, using that every line is isotropic and its symplectic quotient has dimension two with p+1 lines. The zero-Lagrangian of an equality state is unique, so images for different Lagrangians are disjoint.

For odd p, the total number of equality rays in this cubic-phase Clifford closure is L p^5 g/2; the individual orbit sizes are L p^5 times the tensor orbit sizes above. For p=2 the number is 15*32=480 in one orbit. In particular p=3 gives 233280 rays in one orbit. These are counts of a specified finite family, not a classification of all global optimizers.

## 7. Exact spectrum census for odd primes

For any symmetric tensor let (A,B,C,E) be as above. H_(s,t) has matrix [[A s+B t,B s+C t],[B s+C t,C s+E t]]. Its determinant is (AC-B^2)s^2+(AE-BC)st+(BE-C^2)t^2. If a nonzero direction has rank zero, symmetry implies the tensor factors through the one-dimensional quotient by that direction in all three slots. Thus a nonzero such tensor is a nonzero scalar times l^tensor3, and there are (p+1)(p-1)=p^2-1. These have one rank-zero projective direction and p rank-one directions, giving S=2p-1. Conversely if the determinant vanishes identically, then AC=B^2, AE=BC, BE=C^2; if A!=0 the tensor is proportional to (1,B/A) tensor-cubed; if A=0 then B=C=0. Thus the determinant is nonzero for every remaining nonzero tensor.

The nonzero binary determinant quadratic has zero, one (double), or two projective roots, each then rank one. If it has k roots, S=1+(p^2-1-k(p-1))/p^2+k(p-1)/p. This gives S=2-1/p^2, 3-2/p, or (2-1/p)^2 for k=0,1,2 respectively. The zero tensor has S=p^2.

The k=0 count is g/2 by Section 4. For k=1 fix its unique projective root and take it to e1. Then AC=B^2 and AE=BC. If A!=0 this is a rank-one tensor (excluded). Otherwise B=0, C!=0, and E arbitrary; then the determinant is -C^2 t^2. This gives p(p-1) per line, hence p(p^2-1) tensors. Subtracting these and the zero and rank-one cases from p^4 gives g/2 for k=2. Thus the exact census is:
 
| S | Number of tensors |
|---|---:|
| p^2 | 1 |
| 2p-1 | p^2-1 |
| 3-2/p | p(p^2-1) |
| (2-1/p)^2 | g/2 |
| 2-1/p^2 | g/2 |

Each tensor corresponds to p^5 rays, modulo constant phase. This table includes p=3 when nonclassical phases are allowed.

## 8. No third-root flat equality state for p=3

This is stronger than excluding ordinary cubic phases alone. Every F_3-valued function on F_3^2 has a unique reduced polynomial with individual degrees at most two (Lagrange interpolation). Write its top terms a u^2 v^2+b u^2 v+c u v^2, with quadratic and lower terms. For equality all nonzero second differences must have vanishing character average. In particular Delta_e1^2 f=2(a v^2+b v+d), where d is the coefficient of u^2. In F_3 a three-term character sum vanishes only if each residue occurs once, so the quadratic in v must permute F_3. A quadratic with nonzero leading coefficient cannot permute an odd field (symmetry about its vertex). Thus a=0,b!=0. Likewise c!=0. The polynomial is now cubic. Its third tensor has A=E=0, B=2b,C=2c. The slice determinant is -(B s-C t)^2 in F_3, with a nonzero zero direction. Contradiction. Thus ninth-root or more general phases really are needed for a flat two-qutrit equality state; the ninth-root integration above provides them.

## 9. Remaining problem

The global inequality for nonflat states having fewer than D-1 zero Pauli coefficients remains unresolved here. The universal Cauchy bound is S>=2D/(D+1), which is strictly weaker for D>1. Attainment of 2-1/D follows from the construction for every prime, but attainment by itself is not a new priority claim. The potentially new contributions are the exact degree-three fourth-moment formula, characteristic-three and full tensor/Clifford census, and obstruction for arbitrary third-root flat two-qutrit phases. Independent review and scoped literature comparison required. See the accompanying exact finite-field checker; all unlimited statements above have analytic proofs.

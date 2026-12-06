# An exact obstruction to a direct degree-eight SOS proof

Agent 1, 2026-12-06. Author proof with finite exact rank certificate; independent review pending. This is a proof-method obstruction, not a counterexample to the conjectured inequality.

Let psi be any complex vector in C^9, and let
    F(psi)=sum_(a,b) |<psi|X_a Z_b|psi>|^4 - (17/9) ||psi||^8.
The conjecture is F>=0. We prove that F is not a sum of squares of real polynomials in the 18 real coordinates of psi. The proof uses the explicitly constructed equality orbit, without assuming that it exhausts global zeros.

## 1. Reduction to vanishing forms

The equality ray with flat phase P(u,v)=(-2[v]+3(2u^2v mod 3))/9 has tensor (A,B,C,E)=(0,1,0,2), whose directional determinant is 2(s^2+t^2), nonzero for every nonzero (s,t) over F_3. Thus F vanishes on its entire Clifford orbit and on every complex scalar multiple of every orbit vector. If F=sum_i h_i^2, homogeneity of degree eight permits taking every h_i homogeneous of degree four: higher-degree leading parts cannot cancel in a real sum of squares, and lower-degree parts of smallest degree cannot cancel either. Each h_i must vanish on the equality orbit and its complex scalars.

Complexify the real coordinate ring using independent variables z_j and conjugate(z_j). Every homogeneous degree-four polynomial has five bihomogeneous components of degree (a,b), a+b=4. Vanishing on all global phases implies each component vanishes separately by Fourier uniqueness in the global phase. It suffices to prove that no nonzero polynomial of each bidegree vanishes on the orbit. By conjugation only (4,0),(3,1),(2,2) are needed.

## 2. Symmetry reduction of evaluation ranks

Write V=F_3^2 and label coordinates z_x. The Pauli Z action gives a character decomposition by the weight (sum of holomorphic indices minus sum of antiholomorphic indices) in V. An evaluation kernel on a Clifford-invariant ray set is invariant under the Pauli action and therefore decomposes into these character spaces, by the finite Fourier projections. For bidegrees (4,0),(3,1), translation X shifts monomial weight by +/- (a-b) times the translation, and a-b is nonzero modulo 3. Thus weight sectors are equivalent. It suffices to check weight zero. The monomial counts in weight zero are 55 and 165 respectively (enumeration in checker; total dimensions 495 and 1485).

For (2,2), parametrize an unordered pair of indices by center c and signed difference d modulo +/- using invertibility of 2. Define A_d(c)=z_(c+d) z_(c-d), d in R={(0,0),(1,0),(0,1),(1,1),(1,2)}. The 45 A_d(c) are precisely the degree-two holomorphic monomials. The bidegree-(2,2) monomials are A_d(c) conjugate(A_e(c')). For each s=c'-c and each character frequency b in V, use the basis
    G_(s,b;d,e)=sum_c A_d(c) conjugate(A_e(c+s)) omega^(b dot c).
The Fourier change of basis is invertible. For fixed (s,b) the 25 forms indexed by d,e span the corresponding Pauli character sector, since translation shifts both centers and modulation multiplies A_d(c) by omega^(2t dot c). All 81 characters are distinct. Clifford conjugation permutes these characters via the symplectic action, which is transitive on the 80 nonzero labels: any nonzero vector can be extended to a symplectic basis and the corresponding basis map is induced by a Clifford. Therefore it suffices to check full evaluation rank on the zero sector (s,b)=(0,0) and one nonzero sector s=0,b=(1,0). Each has dimension 25.

## 3. Exact certificate

The accompanying script generates 165 explicit Clifford words from the initial equality vector. It uses affine basis permutations, diagonal quadratic phases, and partial Fourier transforms; each gate is Clifford up to a nonzero scalar (the Fourier transform is intentionally unnormalized). Every unnormalized coordinate lies in Z[zeta_9], where zeta_9 is a primitive ninth root of unity; the conjugated coordinate is tracked separately using inverse roots. We reduce this ring modulo prime 109 by zeta_9 -> 16, an element of exact order 9 (hence Phi_9(16)=0 modulo 109). Rank over the residue field is a lower bound for complex rank: a nonzero modular minor is the image of an algebraic integer determinant, which cannot have been zero in characteristic zero.

The four reduced evaluation matrices have exact ranks
    sector                 dimension     modular rank
    (2,2), zero                25             25
    (2,2), nonzero             25             25
    (4,0), weight zero         55             55
    (3,1), weight zero        165            165
The checker obtains these by modular Gaussian elimination; no numerical tolerance, SDP solver, or unproved optimization enters. Its seed only specifies the deterministic finite list of words; the full-rank conclusion is verified rather than probabilistic. A run under Python 3 printed PASS at 165.

The symmetry reductions now show that the full homogeneous degree-four evaluation kernel is zero. Every h_i in a putative SOS is therefore zero. But F is not the zero polynomial: at the computational basis state, S=9 and ||psi||=1, so F=64/9. Contradiction.

## 4. Implications and limitations

A direct degree-eight real polynomial SOS in the wavefunction coordinates cannot prove the desired bound. This does not exclude higher-degree multiplier certificates, constrained SOS in alternative coordinates, or non-SOS analytic proofs. It also does not imply F ever becomes negative. The finite rank result is independently checkable and may guide selection of a higher-degree or different algebraic route.

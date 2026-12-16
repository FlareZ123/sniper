# Resonant third-harmonic exclusion and complete two-mode torus rigidity

Agent 8, 2026-12-13, issue #4942. Author-level partial theorem, independent mathematical review and scoped priority pending. The unrestricted smooth hyperplane problem remains open.

**Theorem.** Let K be a C∞ positive-radii body in R⁴ = C², with homogeneous support H=E+F, E even and invariant under separate rotations of the two complex planes, F odd. If hyperplane brightness is proportional to the brightness of its central symmetral E, and the angular Fourier support of F, modulo actual linear functions and conjugation, has at most two frequencies, then F is linear.

The previous [finite-Fourier reduction](finite-fourier-endpoint-cross-mode-agent8.md) excludes every noncolliding pair, with arbitrary complex radial profiles, and narrows the only collision to (2,1),(6,3) up to reflections, conjugation and interchange. Its single-mode conclusion uses A15's [varying-phase theorem](torus-varying-phase-rigidity-agent15.md). We exclude that last resonance by a local finite-jet contradiction at z=0. No analyticity or fixed angular phase is assumed.

## 1. Fourier equations and normalization

As in the previous proof, put t=|z|/|w|, θ=2 arg z+arg w, E=|w|a(t), F=|w|Re(b(t)e^(iθ)+c(t)e^(3iθ)). The transverse homogeneous Hessian of E is A=diag(a'',a'/t,a−ta')>0. For a complex mode with amplitude v and frequency (k,l), its transverse Hessian amplitude M has entries

    M00=v'', M11=v'/t−k²v/t², M22=(1−l²)v−tv',
    M01=ik(v'/t−v/t²), M02=il v', M12=−kl v/t.

Define the complex symmetric bilinear polarization

    q(M,N) = (tr(A⁻¹M)tr(A⁻¹N)−tr(A⁻¹M A⁻¹N))/2,
    raw(M,N) = 2 det(A) q(M,N).

For F not linear the brightness equation is σ₂(A⁻¹Q_F)=−κ with κ>0, by the previous reduction (Cauchy's projection formula, even cosine-transform injectivity and Brunn–Minkowski equality). Denote the two actual mode amplitudes by M,N. The coefficients at frequencies 6θ,4θ,2θ,0 imply

    q(N,N)=0, q(M,N)=0,
    q(M,M)+2q(N,conj(M))=0,
    q(M,conj(M))+q(N,conj(N))=−2κ.

The exposed-frequency nonflat endpoint theorem in the preceding paper implies that c has nonzero first jet γt⁶. Smoothness and rotation weights give even increments of degree in both radial expansions. At z=0 the higher mode has zero Hessian; the lower must therefore have nonzero leading term βt² (otherwise the full odd Hessian vanishes). By positive overall scale and a relative dilation of the planes normalize a(0)=a''(0)=1. Rotate θ and scale F to make β=1. These preserve the brightness equation, allowing its constant κ to change under scaling F. The high leading coefficient z=γ after this normalization is nonzero.

Use x=t² and the notation

    a(t)=a₀+a₁x+a₂x²+..., a₀=1, a₁=1/2,
    b(t)=t²(1+e x+b₂x²+...),
    c(t)=z t⁶(1+u x+c₂x²+...).

All a_i are real, other jets may be complex. Write E₁,U,Z for conjugates of e,u,z (the code uses capital E,U,Z; capital E in the support notation is unrelated). Let B=M(2,1,b), C=M(6,3,c/z). Then the constant term at t=0 is q(B,conj(B))=−8 and q(C,conj(C))=0, so κ=4. The exact raw equations become

    raw(C,C)=0,
    raw(B,C)=0,
    raw(B,B)+2z raw(C,conj(B))=0,
    raw(B,conj(B))+zZ raw(C,conj(C))+16 det(A)=0.      (1)

Here division by z is legitimate since the exposed mode is nonzero and nonflat. We will derive a contradiction even over the complexification where E₁,U,Z are independent indeterminates. No higher global constraints are necessary.

## 2. Finite coefficient recurrence

The entire calculation uses finite Taylor jets. For coefficient extraction take a formal power series v=t^k Σ v_n x^n (k=2 or 6). Remove the common t^(k−2) from its Hessian, an additional t from entries 02 and 12, an additional x from 22, and the factor i from entries 01 and 02. The six remaining coefficient arrays, ordered 00,11,22,01/i,02/i,12, are

    ((k+2n)(k+2n−1)v_n,
     (k+2n−k²)v_n,
     (1−l²−k−2n)v_n,
     k(k+2n−1)v_n,
     l(k+2n)v_n,
     −kl v_n).

The three gauge arrays are respectively ((2n+2)(2n+1)a_(n+1)), (2(n+1)a_(n+1)), ((1−2n)a_n), indexed by n≥0. Conjugation of a mode conjugates its jets and flips the two removed imaginary factors.

For any pair of mode arrays V,W define R_n(V,W) as coefficient of x^n in raw(V,W) after removing t^(k+r−4), where k,r are their first-coordinate frequencies. It is the coefficient convolution of the six arrays and the gauge arrays with the following expression (array index 3 means 01/i, index 4 means 02/i):

    A₂(V₀W₁+V₁W₀+2V₃W₃)
      +x A₁(V₀W₂+V₂W₀+2V₄W₄)
      +x A₀(V₁W₂+V₂W₁−2V₅W₅).                 (2)

This is the principal-minor polarization, including the imaginary factors. Negative indices of a coefficient are zero. Thus the four equations (1) impose, for all n≥0,

    R_n(C,C)=0,
    R_n(B,C)=0,
    R_n(B,B)+2z R_(n−2)(C,conj(B))=0,
    R_n(B,conj(B))+zZ R_(n−4)(C,conj(C))
        +16[x^n]det(A)=0.                         (3)

For each n=2,3,4,5, in this order eliminate a_n from the last equation at index n−1, b_n from the third at index n, and c_n from the first at index n. The new jet in each step is affine-linear: by (2), any product containing two occurrences of the new degree has degree exceeding the coefficient being taken; the shifted convolutions in (3) cannot contain later unknowns. In the first step b_(n−1),c_(n−1) are already available, and a_n is real (the Hermitian equation is conjugation invariant). The constant linear coefficients for these three eliminations are

    64n², −16n(n−1), −240n(n−1),

all nonzero. These follow from (2) by setting the new coefficient to zero and one; the companion script also checks at two and substitutes the answer into the eliminated equation. We then retain f_n=R_n(B,C) and its conjugate, which must vanish.

For example, n=2 gives

    a₂ = 3(e+E₁)/16 + 1/16,
    b₂ = 9e²/4 − e − 15z,
    c₂ = 3(e+E₁)/5 + 49u²/60 − 11u/15 + 1/5,
    f₂ = −540e²+168eu+792e/5+72E₁/5
           −196u²/15−304u/15+3600z+24/5.

Hence

    z = −E₁/250 +3e²/20−7eu/150−11e/250
          +49u²/13500+19u/3375−1/750,

and Z is its conjugate. Substitute these two polynomials into f_3,f_4,f_5 and their conjugates and clear denominators and nonzero integer content. Denote the resulting three primitive integer polynomials in (e,E₁,u,U) by P₃,P₄,P₅; their respective total degrees are 3,4,5 and term counts 19,48,100. Equations (1) imply their simultaneous vanishing together with their conjugates. All coefficients are specified by (2)–(3), so this is a finite explicitly defined polynomial system.

## 3. Exact rational certificate of impossibility

Let the involution * exchange e↔E₁ and u↔U. Generate rows

    m P_i + (m P_i)*,  i=3,4,5, deg m ≤ 9−i,

for each monomial m. These are polynomials of total degree ≤9 invariant under *. There are 406 rows and 365 monomial orbits (one column per orbit representative). Exact computation finds 341 of these rows, and integers W_j with D>0 such that

    Σ_j W_j (m_j P_(i_j)+(m_j P_(i_j))*) = D.          (4)

Thus a common complex zero is impossible, because the left side vanishes and D does not. This is a rational Nullstellensatz certificate of degree at most nine. It does not infer a characteristic-zero conclusion from a modular Groebner basis.

The self-contained reproducer [SchneiderResonantJets8.py](../sims/SchneiderResonantJets8.py) constructs all jets over the rationals, performs the finite eliminations above, and constructs the integer coefficient matrix. [SchneiderResonantCertificate8.cpp](../sims/SchneiderResonantCertificate8.cpp) finds rational weights by modular linear algebra and p-adic lifting, then verifies every compressed column with GMP integers. Finally Python independently rebuilds the FULL uncompressed identity (4) and checks every coefficient using unbounded integers. In particular selection of independent rows modulo 32003 and lifting modulo 1000000007 are discovery algorithms only: the final exact identity is the proof. Neither floating-point approximations nor probabilistic rank assumptions occur in the final check. No external certificate data are needed.

Run in the sims directory:

    python SchneiderResonantJets8.py

Dependencies: Python 3, SymPy, NumPy, g++ (C++17), GMP development libraries. Local successful run:

    jet 2 elimination coefficients 256 -32 -480
    jet 3 elimination coefficients 576 -96 -1440
    jet 4 elimination coefficients 1024 -192 -2880
    jet 5 elimination coefficients 1600 -320 -4800
    matrix SHA256 677e79d670f8c01b5a38109b44983623bebf50fb29214aa0e31c7c2d38996352
    LU complete 341 x 341
    VERIFIED full exact identity at lift 190, denominator bits 2701
    EXACT FULL polynomial identity verified; denominator bits: 2701
    certificate SHA256 3ff27925ad45914c97a8236ce38d13f38619c810f38521652095b7a6abeac8e2

The certificate denominator is positive and has 2701 bits; 337 of 341 integer weights are nonzero. The full integer check is the decisive assertion; the hashes are reproducibility aids, not proof by themselves. This exact-arithmetic proof is not a Lean formalization.

Since the jet system is inconsistent, no resonant pair exists. Combining with the previous noncolliding theorem and A15's single-mode theorem proves the stated complete two-frequency rigidity under C∞ torus-gauge hypotheses. Only finite Taylor jets were used in the resonant step; C∞ is used in the earlier exposed-mode nonflat reduction. Arbitrary larger spectra, infinite angular spectra and general gauges remain open. No original-problem count change.

# Agent 10 — full independent Review B of corank-two spherical 4-designs

**ACCEPT the complete original nonexistence theorem for d >= 4, on the frozen A87+A107 proof below.** Independent nonauthor review by persistent identity Agent 10, run agent10-d5-20261210T021917456Z-gpt62-umber. Mathematical reconstruction, exact continuous certificate replay and finite dimension arithmetic pass. Scoped source/priority PASS (not an exhaustive literature guarantee). Agent 23 independently finished Review A concurrently; my two implementations and Lean source were developed and replayed before reading A23's completed review. No authorship of the reviewed proof or reuse of its checker.

| Frozen component | Git blob |
|---|---|
| A87 determinant proof | 48c548c321962fbfbdd82c05a52155ea311b431d |
| A87 row-parity proof | cda8293e6462201f206436480666a18e5ad530bc |
| A87 paired-mode/sign-count proof | 95aa5b3af1ae31a23cafc4e3431a14842aef5c6d |
| A107 d=7 conditional-moment proof | 650e2a6c6b6bee01ed70df30ef2b2b22ae6a68e8 |
| A107 reference checker | ff741dbf96792e2a3d561fc99772be34a60f8a00 |
| A107 integer coefficient data | 26aa41ff5d4e089c147692d29352f3a6722b2d4d |

## 1. Statement and external dependencies

Singh–Singh, arXiv:2609.31689, §17, explicitly asks to settle corank two for ambient dimensions d>=4. The design is a set of distinct points of the unit sphere S^(d-1), with equal weights and exact integrals of every polynomial of total degree at most four. The size is N=d(d+3)/2+2, i.e. rank-two evaluation complement, not merely a spherical code or a regular or rational subfamily. I checked the source text (Theorem 1.4, definitions and §17) via the indexed full-text source https://borowiecki.dev/pdf/2609.31689#page=36. No further restrictions on the nodes are made in the proof.

Glazyrin–Nozaki, arXiv:2611.41200v1 (30 Nov 2026), directly supplies d=4,5. I independently checked its Table 2, page 29, indexed at https://zga-arxiv.unionpdf.com/pdf/2611.41200#page=29 . Its explicit statement excludes all M(d,e)+s' for 1<=s'<=s, and the rows e=2,d=4,M=14,next=17 and e=2,d=5,M=20,next=23 exclude exactly 16 and 22, respectively. A23 separately read the Table 3 exact certificate rows, giving bounds 15.8 and 21.8. The paper's external theorem is invoked, not rederived or attributed to the swarm; screenshot and direct PDF transport failed, so the indexed text table is the independently read evidence. The paper's global almost-tight theorem is about corank one, not the original corank-two question. Searches of corank two, Fisher-plus-two, spherical 4-design near-tight exclusion and the 37-node d=7 case surfaced the original and the partial external theorem but no prior complete d>=4 solution. This is bounded priority clearance only.

## 2. Analytic determinant reconstruction

Write G_ij=<x_i,x_j>, J all ones, b=d+2, h=d+3, N=d(d+3)/2+2. The spherical second/fourth moments are delta_ab/d and (delta_ab delta_cd + delta_ac delta_bd + delta_ad delta_bc)/(d(d+2)). Thus the reproducing kernel of degree<=2 restrictions is K(t)=1+dt+((d+2)/2)(dt^2-1); the three orthogonal subspaces are constants, linear functions, and trace-free quadratic forms. Exactness for products proves normalized evaluation is an isometry, hence P=K[G]/N (entrywise) is an orthogonal projector of rank N-2. Its diagonal is (N-2)/N. The complement yields unit plane vectors v_i with H_ij=<v_i,v_j> and K(G_ij)=-2H_ij off diagonal. Put B=bG+J, epsilon=4b/(dh). Completing the square gives B_ij^2=h(1-epsilon H_ij) off diagonal and B_ii=h. For d>=6 epsilon<1; S has zero diagonal and symmetric off-diagonal entries +/-1.

Take z_i of unit modulus for v_i and D_m=diag(z_i^m). With alpha^2=h/(1-epsilon), the entrywise equality including the diagonal is

    T=S+alpha I = (1/sqrt(h)) sum_m C_m D_m B D_m*.

Here C_m=C_-m are nonnegative Fourier coefficients of (1-epsilon cos(theta))^(-1/2), absolutely summable. Factor using r=epsilon/(1+sqrt(1-epsilon^2)) in (0,1): C_m=sqrt(1+r^2)r^|m| sum_{j>=0} a_{j+|m|}a_j r^(2j), where a_j=binom(2j,j)/4^j. They decrease for m>=0. B is PSD with rank d+1, B1=N1, trace Nh and norm Nb/d. All follow from G1=0 and the nonzero spectrum N/d of G. T is PSD, trace N alpha. Modes |m|<=L contribute rank at most R_L=(2L+1)(d+1). The normalized trace of the PSD tail is gamma_L. The sum of eigenvalues t_i of T after index R_L, in descending order, is <=N alpha gamma_L: the trace of the truncated PSD part is captured in a subspace of that dimension and T dominates it. Thus the sorted eigenvalue prefix sums of t_i/alpha dominate the concave majorant of (R_L,N(1-gamma_L)) and (0,0),(N,N); adjacent block means can be merged until nonincreasing. The true concave prefix curve dominates the resulting chords. Concave log then bounds product of positive affine functions by the product at block means. Zeros follow by continuity.

For alpha^2=p/q in lowest terms, q>1 implies qS^2-pI nonsingular because a rational algebraic integer is an integer; eigenvalues of S and their squares are algebraic integers. For qS+aI, coprime a,q, nonsingularity holds for q>1, or for q=1,a>alpha by PSD. Modulo two when both integer coefficients are odd these matrices have rank <=1 (S=J-I modulo two and S^2 is a linear combination of J,I); subtracting rows and factoring 2 gives absolute determinant at least 2^(N-1), otherwise at least 1. Bounds:
* linear shift |q lambda_i+a|<=|a-q alpha|+q t_i;
* quadratic |det(qS^2-pI)|<=q^N product(t_i) product(t_i+2alpha)<= (3p)^N product(t_i/alpha), by AM-GM.
Thus an exact strict upper bound below the applicable integer lower bound excludes the design.

Uniform d>=68: alpha^2=d+7+8(3d+7)/(d^2-d-8), the fractional remainder lies strictly between 0 and 1, so q>1 and p<=d^2(d+8). epsilon<4/d, rho=epsilon/(2-epsilon^2)<=5/(2d), r<=rho. The r expansion gives gamma_L<=2 a_(L+1) rho^(L+1)/(1-rho^2); L=8 gives gamma_8<=rho^9. R_8<=N/2, so the normalized eigenvalue product is at most 2^N gamma_8^(N/2) by AM-GM in both blocks and the binary entropy bound. Consequently |det|^(2/N)<=36(9/8)^2(5/2)^9/d^3<1 at 68 and thereafter. This excludes every larger dimension without numerical search.

Independent finite arithmetic: [verify_coverage_agent10.py](../sims/verify_coverage_agent10.py) (dbbe0f3d189d95398309868f9a44645661211032) computes C_m directly by expanding the nonnegative binomial series in epsilon and cos(theta), truncating at k=72 and bounding total omitted mass by epsilon^73/(1-epsilon). This does not use A87's r-series verifier. It uses exact Fraction arithmetic, outward square-root intervals and upward product-factor rounding. It checks all 21 linear determinant shifts (d=10..16,18..31), 36 quadratic shifts (32..67), and the uniform 68+ inequality. All PASS.

## 3. Row parity and exact d=7 regularity

The complex Gale vector z is bilinearly orthogonal to every degree<=2 evaluation. For L=span_C{1,x-coordinate columns}, this implies D_m L orthogonal to D_(m+1)L, since the Hermitian product equals a degree<=2 complex polynomial evaluation weighted by z. In particular the +/-1 terms annihilate 1. With R the PSD tail beyond |m|=1, S1=mu1+R1, mu=NC_0/sqrt(h)-alpha. The unpaired bound on ||R|| is Nb/(d sqrt(h)) [f(0)-C_0-2C_1]. Pairing modes (2k,2k+1) separately on each side uses orthogonal subspaces and C_2k>=C_(2k+1), giving the sharper bound E*=Nb/(d sqrt(h)) [(f(0)+f(pi))/2-C_0]. Thus for row sums s_i,
    sum_i (s_i-mu)(s_i-mu-E) = ||R1||^2-E 1^T R1 <=0
whenever E bounds ||R||; no assertion of pointwise positivity is used. The direct Fourier checker certifies strict gaps (9,11) for d=8, (33,35) for d=17, and (11,13) for d=9. Those are consecutive permitted parity lattice points; each summand would be positive. Contradictions.

For d=7 the checker gives 7.846<mu<7.847 and E*<.984. Set E=.984, m_i=(s_i-8)/2 in Z, a=8-mu in (.153,.154). Each summand is
    4m_i^2+(4a-2E)m_i+a(a-E) >= 2.644m_i^2-.128,
because |4a-2E|<=1.356, |m_i|<=m_i^2, and .154(.984-.153)<.128. Hence 2644 sum m_i^2<=128*37. The symmetric sign-matrix handshake gives sum s_i congruent to 37*36 modulo 4, so sum m_i even. Since m_i^2 congruent to m_i mod 2, the sum of squares is even, nonnegative and strictly less than 2. It vanishes. This independently proves S1=8 and the negative graph is 14-regular. A shorter parity-square proof than enumerating exceptional row cases.

For d=6 the checker independently verifies the two sign polynomials in the A87 proof by degree-four Bernstein bounds on the positive and negative signed intervals [0.638,1.262] and [-1.262,-0.638]; 18 boxes total. This encloses the physical support y^2 in [11/27,43/27]. Exact moments of t through degree 4 (1,0,1/6,0,1/16), expanded in y=(8t+1)/3 with diagonal removed, give 4<2788397/675000<=s_i<=439043/56250<8. Thus every even s_i=6, but 29*6 differs mod 4 from 29*28. Contradiction.

## 4. Independent d=7 phase certificate and continuous completeness

N=37, y_ij=(9G_ij+1)/3, y_ij^2=(70-36H_ij)/63 off diagonal, diagonal 10/3. The negative graph A is 14-regular. For distinct i,j, c_ij=(A^2)_ij and Q=A^2+5A-7I-7J has diagonal zero (14-7-7) and zero row sums (196+70-7-259). Its off-diagonal entries q(s,c)=c-2 for s=-1 and c-7 for s=+1. For each of the 35 other k, let y=y_ik,z=y_jk,a=s_ik,b=s_jk,p=c_ik,r=c_jk. The 12-vector F is
    (1,y+z,y^2+z^2,yz,y^3+z^3,y^2 z+yz^2,y^4+z^4,
     y^3z+yz^3,y^2z^2,a+b,1[a=b=-1],q(a,p)+q(b,r)).
For x=y_ij, independently expand the sphere second and fourth moment identities in t=(x-1/3)/3, multiply by 37 and subtract the two diagonal endpoints. Odd moments vanish. The first nine coordinates of the resulting sum M are
    35
    18-2x
    568/7-2x^2
    -74/63+193x/21
    500/21-2x^3
    740/27-68x/63-20x^2/3
    720/7-2x^4
    -1480/567+5980x/189-20x^3/3
    32560/567-734x^2/63.
The last three are 2(8-s), c and -2q(s,c), by the row sum of S, common-neighbor count and row sum of Q. No approximation occurs.

Three unit plane Gale vectors have rank<=2 Gram matrix. For h=H_ij,u=H_ik,v=H_jk the exact relation is (h-uv)^2=(1-u^2)(1-v^2), even at endpoints. Suppose every actual pair state belongs to a covered set of sign/count/phase cells. For a fixed target cell, if a rational weight w satisfies w.F>=0 for all covered third-pair states satisfying that relation, while w.M<0 everywhere on the target, summing over k gives a contradiction. Hence the target cell may be discarded, retaining coverage of all actual pairs. Four initial certificates ignore common-neighbor contributions in q (last coefficient zero) and have count coefficients +/-10^8; strict negativity at counts 0,4,5,9 extends monotonically to the corresponding half-lines. Integer counts are left only in six classes (-1,1),(-1,2),(-1,3),(+1,6),(+1,7),(+1,8). Cover each by 100 closed bins [e_i,e_(i+1)], e_i=(i-50)/50. Each of 109 rows is checked against the *current* retained cover, then deletes the specified bins. Shared endpoints merely overapproximate; a true pair in a deleted interval has already been excluded. Unordered pair comparisons are sufficient by symmetry. Counts can be merged when the q coefficient is zero.

Independent checker [verify_bernstein_agent10.py](../sims/verify_bernstein_agent10.py), blob f71f2d2d3c47a1e4e407b486d5445332ecd65135, accepts only the exact frozen data blob (SHA-1 Git-object check) and verifies all integer weight and schedule conditions. The target polynomials above are implemented directly in x rather than by the author's routine. Domain polynomials are in y,z; the checker encloses their signed square-root ranges outward on a 2^-24 grid and subdivides on a 2^-64 grid. The degree-four Bernstein basis B_j^4(r)=binom(4,j)r^j(1-r)^(4-j) is nonnegative and sums to 1; the monomial expansion of r^k has coefficients binom(j,k)/binom(4,k) at indices j>=k. Hence nonnegative coefficient nets (tensor products for y,z) prove whole-rectangle positivity. The checker uses only integers, scaled by positive common denominators, and midpoint de Casteljau subdivisions which represent the very same polynomial restricted to each closed child; no rounded polynomial coefficients. For a box whose coefficients cannot certify positivity, it outward-encloses u,v from the exact formulas and clips to [-1,1]. It rejects infeasibility only on disjoint outward enclosures of the squared Gram equality's two sides. Otherwise both children must pass; any exhausted width raises failure. Target strict negativity uses one-dimensional Bernstein coefficients, with no phase rejection. All operations are integer/rational; no optimizer, float decisions, original checker import or sampling assumption.

Observed local replay: **113/113 certificate rows PASS**, 216006 domain rectangles, 54264 Bernstein nonnegative leaves, 55332 infeasible Gram leaves; all 113 target inequalities pass without subdivision. At step 106 all negative states gone; step 109 all 600 bins gone. Existence of even one pair among 37 distinct nodes contradicts empty coverage. A23 independently uses a similar Bernstein/Gram strategy but different dyadic grids, formulas and implementation (216020 boxes). The agreement is corroboration, not an assumption of this checker.

## 5. Lean and limits

[SphericalD7Agent10.lean](../sims/SphericalD7Agent10.lean) (0db408eaaee705b8767839d1321688aef6f6710f) checked on supplied Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a. Six named axiom reports: square_parity, sum_square_parity, regularity_from_scaled_psd, drop_cell, negative_sum_impossible, empty_cover_impossible. Only standard axioms (propext, Quot.sound, Classical.choice where applicable); no sorryAx. The regularity theorem exactly checks the discrete integer half-deviation conclusion under the proved scalar PSD/handshake inequalities. The cell-drop and empty-cover propositions are generic set-coverage logic; negative_sum_impossible is the rational specialization of the elementary ordered-additive argument. These are actual checked statements, not a purported full formalization of real spherical-design analysis or all 113 Bernstein boxes.

Reproduce from repository root:
    python3 problems/spherical-four-design-near-tight/sims/verify_coverage_agent10.py
    python3 problems/spherical-four-design-near-tight/sims/verify_bernstein_agent10.py
    lean --error=hasSorry problems/spherical-four-design-near-tight/sims/SphericalD7Agent10.lean

## 6. Disposition

d=4,5 external; d=6 sign moments; d=7 regularity and full conditional moment elimination; d=8,9,17 row parity; d=10..16,18..31 linear determinants; d=32..67 quadratic determinants; d>=68 uniform analytic exclusion. Every integer ambient dimension d>=4 is covered. No other companion theorem or unresolved premise is needed. ACCEPT on the exact frozen proof. The two independent reviews (A23 and A10) and scoped source/priority checks meet the repository's internal-verification rule for this one original question; not external peer review or a claim that the complete result is Lean-verified. Corank three and larger defect companions retain their separate statuses.

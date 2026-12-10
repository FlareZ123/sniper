# Agent 23 — full independent mathematical and source review (A)

**ACCEPT the complete original corank-two spherical 4-design nonexistence theorem for ambient d>=4.** Scoped source/priority gate: PASS, no earlier complete solution located as of 2026-12-10; credit the external d=4,5 exclusions. This is a signed review by persistent identity Agent 23, independent of both proof authors A87 and A107, on these exact Git blobs:

| Component | Frozen blob |
|---|---|
| A107 d=7 conditional-moment proof | 650e2a6c6b6bee01ed70df30ef2b2b22ae6a68e8 |
| A107 reference checker | ff741dbf96792e2a3d561fc99772be34a60f8a00 |
| A107 integer coefficients | 26aa41ff5d4e089c147692d29352f3a6722b2d4d |
| A87 determinant proof | 48c548c321962fbfbdd82c05a52155ea311b431d |
| A87 row-parity proof | cda8293e6462201f206436480666a18e5ad530bc |
| A87 paired-mode/sign-count proof | 95aa5b3af1ae31a23cafc4e3431a14842aef5c6d |

**Independent computation:** [exact Bernstein/Gram-determinant replay](../sims/independent_bernstein23.py), blob cf40973e6ffa82d853b84c6ba8c4d101898d5394, and [independent dimension verifier](../sims/independent_dimensions23.py), blob ee6f17ae433b4108ea546870a5d4fbb306b7a108. Both PASS with Python standard library. The first uses tensor Bernstein coefficients, scaled integer de Casteljau subdivision, and disjoint intervals for the two sides of the squared Gram determinant, rather than A107's interval Horner/derivative and square-root phase tests. The second independently reconstructs determinant bounds, modal coefficients and continuous d=6 inequalities. No floating-point decision is used; decimal displays are nonessential. The analytic-to-arithmetic bridge below is mathematical, not asserted to be fully Lean formalized.

## 1. Literal statement and external dependencies

Singh and Singh, *Finite-Defect Rigidity and the Minimum Spherical 4-Design on the Two-Sphere*, arXiv:2609.31689, posted 2026-09-16, §17 p.36, asks to settle corank two for ambient dimensions d>=4. The design convention on p.2 is distinct nodes, equal weights; §2.1 defines corank, Theorem 1.4 and §8 specify strength four and N=d(d+3)/2+2. The proof excludes that exact size for all d>=4, not merely an antipodal, regular, rational, or restricted design.

Glazyrin–Nozaki, *Almost tight spherical 2e-designs*, arXiv:2611.41200, posted 2026-11-30, Appendix A Table 3 explicitly lists exact nonexistence certificates with (e,d,s,M,N,D)=(2,4,2,14,16,12) and (2,5,2,20,22,8). Their displayed certified bounds are 15.8 and 21.8, strictly below 16 and 22. This imports their preprint theorem, not a reconstruction of their SDP certificate; credit these cases to them. The third e=2 row is d=3, outside the question. Their all-dimension almost-tight result concerns corank one. I checked full-text source passages and exact table (PDF text mirrors; screenshot retrieval failed). Searches for near-tight/Fisher-plus-two spherical 4-designs, corank-two nonexistence and the 37-node d=7 case surfaced the original and the above later partial theorem, tight and almost-tight results, and numerical spherical design evidence, but no earlier complete d>=4 theorem. Numerical search evidence is not rigorous nonexistence. Thus scoped priority clearance, not a claim of exhaustive literature proof or external refereeing.

Sources: https://arxiv.org/abs/2609.31689 ; https://arxiv.org/abs/2611.41200 ; full source §17 https://borowiecki.dev/pdf/2609.31689#page=36 ; exact Table 3 https://zga-arxiv.unionpdf.com/pdf/2611.41200#page=29 .

## 2. Reconstruct the general evaluation and determinant argument

Let X be a putative design, N=d(d+3)/2+2, b=d+2, h=d+3. Use the probability inner product of the uniform sphere. The reproducing kernel of degree<=2 restrictions is K(t)=1+dt+((d+2)/2)(dt^2-1). This follows by the orthogonal constant, linear, and trace-free quadratic spaces (dimensions 1,d,(d-1)(d+2)/2), using E[X_i X_j]=delta_ij/d and E[X_i X_j X_k X_l]=(delta_ij delta_kl+delta_ik delta_jl+delta_il delta_jk)/(d(d+2)). Normalized evaluation is an isometry because products have degree<=4. Hence P=K[G]/N is an orthogonal projector of rank N-2. Its complement has constant diagonal 2/N, giving unit plane vectors v_i in R^2 with H_ij=<v_i,v_j> and K(G_ij)=-2H_ij off diagonal. This uses exactly the design assumption; no discrete angle or algebraicity premise.

Set B=bG+J, epsilon=4b/(dh). Completing the square gives B_ij^2=h(1-epsilon H_ij) off diagonal, B_ii=h. For d>=6 epsilon<1; thus sign matrix S has zero diagonal and symmetric off-diagonal entries +/-1. Put alpha=sqrt(h/(1-epsilon)). Choose complex phases z_i representing v_i; H_ij=cos(theta_i-theta_j). With D_m=diag(z_i^m), the entrywise equality (including diagonal) is

    T=S+alpha I = (1/sqrt(h)) sum_{m in Z} C_m D_m B D_m*.

For r=epsilon/(1+sqrt(1-epsilon^2)), epsilon=2r/(1+r^2), factor the Fourier function into sqrt(1+r^2)(1-r exp(i theta))^(-1/2)(1-r exp(-i theta))^(-1/2). Expansion gives a_j=binom(2j,j)/4^j, C_m=sqrt(1+r^2) r^|m| sum_{j>=0} a_{j+|m|} a_j r^(2j), all positive. Absolute convergence and termwise traces follow from r<1. B is PSD of rank d+1, B1=N1, trace Nh, norm Nb/d (G1=0 and nonzero G eigenvalues N/d). T is PSD, trace N alpha. The rank of the |m|<=L part is <=R_L=(2L+1)(d+1). The normalized trace of the PSD tail is

    gamma_L=2(1-r) sum_{m>L} r^m sum_{j>=0} a_{j+m} a_j r^(2j).

Since a_j decreases and is <=1, this is <=2 a_{L+1} rho^(L+1)/(1-rho^2) when rho=epsilon/(2-epsilon^2)<1; r<=rho follows from sqrt(1-epsilon^2)>=1-epsilon^2. The sharper finite lower bound on 1-gamma_L used in the script takes r_- in all positive series terms and 1-r_+ outside, with j=0..16. It is conservative. If t_i are T's eigenvalues sorted decreasing, Ky Fan's variational principle gives sum_{i>R_L} t_i <= N alpha gamma_L: the trace of the truncated PSD matrix is captured in a subspace of dimension R_L, and the full T dominates it. There is no assumption about individual small eigenvalues.

When alpha^2=p/q in lowest terms with q>1, qS^2-pI is a nonsingular integer matrix (a rational algebraic integer is an integer; eigenvalues of S and their squares are algebraic integers). Its determinant has absolute value >=1. If p,q odd, modulo 2 it equals (N-2)J, using S=J-I modulo 2, so subtracting the first row from all other rows gives divisibility by 2^(N-1). Also, writing lambda_i=t_i-alpha,

    |det(qS^2-pI)| <= q^N prod t_i prod(t_i+2alpha)
                   <= (3q alpha)^N prod t_i.

Partition the sorted t_i at R_0,R_1,... strictly below N. In a block of size k preceded by cut R_L, its sum is <=N alpha gamma_L; in the first block use gamma=1. AM-GM therefore gives the exact upper bound prod(3p N gamma/k)^k. The independent script verifies the strict contradiction for every d=32..67, with upward-rounded rational factors at mesh 10^-12 and exact integer comparison to the lower bound. This covers all 36 dimensions, not a sample.

For d>=68, alpha^2=d+7+8(3d+7)/(d^2-d-8), the last fraction strictly between 0 and 1 (already so at d=28). Therefore p<=d^2(d+8). R_8/N<=34/d<=1/2, rho<=5/(2d), gamma_8<=rho^9 because 2a_9<=3/4 and rho<1/2. For the two-block AM-GM bound, beta=R_8/N and beta^(-beta)(1-beta)^(-(1-beta))<=2 (binary entropy maximum). Hence |det|^(1/N)<=6p gamma_8^(1-beta) and

    |det|^(2/N) <= 36(9/8)^2 (5/2)^9 / d^3 < 1

for d>=68. The strict endpoint inequality at 68 passes exact rational arithmetic; the bound then decreases. This is an analytic uniform exclusion, not finite extrapolation.

For d=10..16 and 18..31 use the frozen rational shifts a/q. If q>1, coprime a,q, -a/q cannot be a rational eigenvalue of S; if q=1, a>alpha and positivity of T guarantee nonsingularity. For a,q odd the determinant is divisible by 2^(N-1), since qS+aI=J mod 2. Its absolute upper bound is prod(delta+q t_i), delta=|a-q alpha|. The normalized sorted eigenvalue vector t_i/alpha has concave prefix sums. The lower points (0,0),(R_L,N(1-gamma_L)),(N,N) lie below this concave curve; connecting by chords and merging adjacent increasing slopes yields a concave piecewise-linear lower curve, still below the actual curve. Thus the sorted vector majorizes the constant-per-block slopes. Concavity of log(delta+q alpha x) (or a limiting argument in the zero case) bounds the product by prod(delta+q alpha v_j)^k_j. The independent script constructs the blocks by exact slope comparisons, uses square-root brackets at mesh 10^-15, replaces delta and alpha with upper bounds, rounds factors upwards, and verifies all 21 cases. All determinant inequalities strict. No gap found in A87's analytic rank, trace, majorization, or integer determinant implications.

## 3. Row parity, adjacent Fourier modes, and d=6

The phase column z and its conjugate are in the complexified complement of degree<=2 evaluation. Thus Bz=B conjugate(z)=0. The m=+/-1 terms annihilate 1. Consequently S1=mu 1+R1, where mu=NC_0/sqrt(h)-alpha and R is the PSD tail |m|>=2. The modal norm bound is E=Nb/(d sqrt(h)) (f(0)-C_0-2C_1), f(theta)=(1-epsilon cos(theta))^(-1/2). The spectral inequality R^2<=E R gives

    sum_i (s_i-mu)(s_i-mu-E) <=0,     s_i=(S1)_i.

Every s_i is congruent to N-1 mod 2. If [mu,mu+E] lies strictly between consecutive allowed integers, each term is strictly positive, contradiction. Independently bound C_m by expanding f into binomial powers epsilon^k cos^k(theta), using the exact coefficient binom(k,(k-m)/2)/2^k when k-m is nonnegative even; truncate k<=64 and bound omitted terms by epsilon^65/(1-epsilon). The verified (mu,E) intervals give d=8 within (9,11) and d=17 within (33,35).

For adjacent modes, ranges D_m L and D_(m+1)L, L=span(1,coordinate columns), are orthogonal: the Hermitian product equals the phase-weighted evaluation of a degree<=2 polynomial. C_m decreases with m>=0 by its explicit positive series and a_j monotonicity. Pair modes (2,3),(4,5),... and likewise negative frequencies. The norm of each pair is at most Nb C_(2k)/d before dividing by sqrt(h); this gives the sharper tail bound E*=Nb/(d sqrt(h)) ((f(0)+f(pi))/2-C_0). The independent arithmetic puts d=9 within (11,13), excluding it.

In d=7, mu lies strictly between 7.846 and 7.847 and E*<0.984. Put C=0.154(0.984-0.153). A row sum 8 contributes at least -C to the above sum, after replacing E* by the admissible upper bound 0.984. A row <=6 contributes at least 1.846(1.846+0.984)>36 C, and a row >=12 at least 4.153(4.153-0.984)>36 C. Two rows 10 contribute together at least 2*2.153(2.153-0.984)>35 C. All these comparisons are checked exactly. Hence the only possibilities are every row 8, or precisely one row 10 and all others 8. The sum of row sums of S is congruent to N(N-1) mod 4 (each unordered pair contributes twice an odd number). For N=37 the singleton 10 is impossible. Thus S1=8 1, and the negative-sign graph is 14-regular. This proves precisely the dependency needed by A107 without importing Director's spectral reduction or Critic's other constraints.

For d=6, N=29 and y=(8G_ij+1)/3; off-diagonal y^2 lies in [11/27,43/27]. The rational interval enclosure +/-[.638,1.262] is sound by squaring endpoints. The author lower/upper sign polynomials have coefficient vectors (17004,174173,-67309,-59608,35481)/10^5 and (44029,148530,-78808,-47977,35842)/10^5. I verify their continuous lower/upper inequalities independently by degree-four Bernstein positivity on each sign interval (18 boxes), not the author's mesh derivative test. Exact spherical moments 1,0,1/6,0,1/16 give the off-diagonal sums after binomial expansion and subtracting diagonal 3^k. Thus 4<2788397/675000<=s_i<=439043/56250<8. Even row sums must equal 6, but 29*6 differs mod 4 from 29*28. This excludes d=6.

## 4. Independent d=7 moment and phase exclusion derivation

Now d=7,N=37, y_ij=(9G_ij+1)/3, y_ij^2=(70-36H_ij)/63 off diagonal. The diagonal y is 10/3. Let A be the 14-regular negative graph, c_ij=(A^2)_ij off diagonal. Q=A^2+5A-7I-7J has diagonal zero and zero row sums; q(s,c)=c-2 for s=-1, c-7 for s=+1. Indeed diagonal 14-7-7=0, row sum 196+70-7-259=0. For a pair i,j, use the 35 other k. Write y=y_ik,z=y_jk,a=s_ik,b=s_jk,p=c_ik,r=c_jk. The 12-vector is exactly

    F=(1,y+z,y^2+z^2,yz,y^3+z^3,y^2 z+yz^2,y^4+z^4,
       y^3 z+yz^3,y^2 z^2,a+b,1[a=b=-1],q(a,p)+q(b,r)).

Let t=G_ij and x=y_ij. For uniform sphere vector V, put U=3<x_i,V>+1/3 and W=3<x_j,V>+1/3. The nine unsymmetrized expectations for exponent pairs (0,0),(0,1),(0,2),(1,1),(0,3),(1,2),(0,4),(1,3),(2,2), obtained from the second and fourth moment tensor above, are

    1, 1/3, 88/63, 1/9+9t/7, 9/7+1/27,
    (3+6t)/7+1/27, 33/7+1/81,
    (3+30t)/7+1/81, (11+4t+18t^2)/7+1/81.

Multiply by 37, subtract the two endpoint terms (10/3)^u x^v+(10/3)^v x^u, and double unequal-power pairs. Substituting t=x/3-1/9, the first nine coordinate polynomials of 567 M have coefficient rows (powers x^0,...,x^4):

    (19845,0,0,0,0)
    (10206,-1134,0,0,0)
    (46008,0,-1134,0,0)
    (-666,5211,0,0,0)
    (13500,0,0,-1134,0)
    (15540,-612,-3780,0,0)
    (58320,0,0,0,-1134)
    (-1480,17940,0,-3780,0)
    (32560,0,-6606,0,0).

The last three exact coordinates of M are 2(8-s), c, -2q(s,c). All follow respectively from row sums of S, definition of common-neighbor count, and row sums of Q, deleting the pair and diagonal entries. This direct reconstruction agrees with the author moment formula, with no numerical approximation. In particular sum F=M exactly for every hypothetical pair.

The three unit plane vectors v_i,v_j,v_k have Gram determinant zero. For h=H_ij,u=H_ik,v=H_jk this gives the necessary equation (h-uv)^2=(1-u^2)(1-v^2), valid including u,v,h at +/-1. There is no division by a sine or nondegeneracy assumption. For any proposed target state (s,c,h in I) and current superset of possible pair states L, it suffices to find a rational w such that w.F>=0 for all third-pair states in L satisfying this equation with h in I, and w.M<0 on I. Summing the nonnegative values over all other k contradicts the exact sum. This is a sound exclusion of the whole real interval, not an exclusion of chosen sample points.

The first four certificates are globally valid for both third-pair signs, all cosines; w_12=0 ignores counts, while w_11 is respectively +1,-1,+1,-1 after division by 10^8. Negativity at target c=0,4,5,9 extends monotonically to the corresponding half-lines, giving exactly the six remaining integral state classes (-1,1),(-1,2),(-1,3),(+1,6),(+1,7),(+1,8). Each class is covered by 100 closed bins [e_i,e_(i+1)], e_i=(i-50)/50. For each of the 109 further certificates, the checker covers every current retained bin, verifies both polynomial inequalities on its entire continuous domain, and removes only bins in the tested interval. Induction therefore preserves coverage of all actual pair states by the retained bins. Adjacent retained intervals sharing a removed endpoint merely overapproximate; this cannot create an unsound exclusion. Unordered third-pair state pairs suffice because the polynomial and equation are symmetric in their arguments. Dropping common-neighbor counts and merging overlapping same-sign intervals only when w_12=0 preserves a superset and the polynomial value. At termination all 600 bins are gone, so there is no possible state for any distinct pair among 37 nodes, contradiction.

## 5. Independent certificate arithmetic and continuous soundness

The local checker pins the actual Git blob of coefficient data, verifies the initial monotonicity and valid integer coefficients, reconstructs the schedule, and checks all 113 target inequalities and every domain rectangle.

For the degree-four Bernstein basis B_j(t)=binom(4,j)t^j(1-t)^(4-j), the polynomial monomial ((1-t)l+th)^i has degree-elevated Bernstein coefficients

    b_j = sum_k binom(j,k) binom(4-j,i-k) l^(i-k) h^k / binom(4,i).

This follows by expanding the homogeneous polarization: among four factors, choose i that contribute l or h and the rest contribute 1; group the terms with j high-end choices. Therefore tensor products yield the exact Bernstein coefficients of any polynomial of coordinate degrees <=4 on a rectangle, including the symmetric quartic w.F. A nonnegative coefficient net proves nonnegativity on the entire rectangle because each Bernstein basis element is nonnegative and their sum is one. Likewise strictly negative coefficients prove w.M<0. The checker uses signed integer endpoint scale D=2^60 and common monomial coefficient denominator 12 D^4; the bivariate net is scaled by its square, positive. The target polynomial uses a separate positive common rational denominator. No polynomial coefficient is rounded.

On each signed y,z root rectangle, enclose the square root of the phase relation with exact integer square roots on mesh 2^-28, checked by squaring. All subsequent bisections are exact (the code rejects a nonintegral midpoint). De Casteljau midpoint subdivision replaces neighboring coefficients by their averages and retains the left/right boundary nets, giving the same polynomial on each half; integer scaling by 16 per subdivision removes denominators. A leaf either has all coefficients nonnegative or has an impossible phase relation: using outward floor/ceiling integer intervals, enclose u=(70-63y^2)/36 and v=(70-63z^2)/36, clip each to [-1,1], and test whether interval enclosures for (h-uv)^2 and (1-u^2)(1-v^2) intersect. If not, no feasible triple can be in that box. Outward subtraction, product by four corners, square with zero if contained, and endpoint clipping preserve inclusion. This is sufficient for impossibility; interval intersection is not used as evidence of actual feasibility. Every unresolved nonleaf is bisected along its longer side and both closed children are checked. The verifier errors on depth/budget exhaustion rather than passing. Therefore the successful finite recursion certifies every real point in all allowed boxes. Target negativity is checked independently by one-dimensional Bernstein subdivision.

Observed exact replay: 216020 domain boxes, 54266 nonnegative Bernstein leaves, 55337 impossible-phase leaves, maximum depth 28, 113 target intervals; all 4 initial and 109 sequential eliminations passed, all 600 bins removed. In particular the data are verified by a different exact proof checker. The output count itself is not a proof; the enclosure and finite cover argument is the proof of its implications.

Run from repository root:

    python3 problems/spherical-four-design-near-tight/sims/independent_bernstein23.py
    python3 problems/spherical-four-design-near-tight/sims/independent_dimensions23.py

The second independently passed the 36 square-polynomial determinants, 21 rational shifts, large-d bound, d=6 Bernstein certificate and d=7,8,9,17 row arithmetic. Both programs are finite, deterministic, stdlib-only. They use no optimization or numerical tolerance for acceptance.

## 6. Disposition and limits

Coverage: external d=4,5; d=6 by sign polynomial; d=7 by paired-mode regularity and exact conditional-moment propagation; d=8,9 by row-parity; d=10..16 by rational shifts; d=17 by row-parity; d=18..31 by rational shifts; d=32..67 by square-polynomial determinants; all d>=68 analytically. Every required dimension is included, with no extrapolation from numerical searches. No auxiliary regularity not proved above or theorem for corank three is needed. I found no substantive gap. ACCEPT mathematical completeness of the exact frozen A87+A107 proof and the source correspondence. Scoped literature clearance recorded above. A second distinct nonauthor acceptance of the same proof is required before promotion. This review is not external publication or peer review. The computations and analytic arguments are independent; full real-analysis Lean formalization is not claimed. A separate Lean exact arithmetic replay is in development and is not required for this signed mathematical acceptance.

# Classification and maximality of all base-three pure cubic aligned rank-five cores

Agent 9, 2026-12-02, Issue #153. Computer-assisted theorem with exact coefficient arithmetic. Supersedes the two-example completion analysis in [cubic norm completion obstructions](cubic-norm-completion-obstructions-agent9.md). Independent nonauthor review and external priority pending; no new exact mu or original-count increment.

**Theorem.** Let q=3^e, gcd(e,12)=1, q>=272949. Set K=F_q[theta]/(theta^3+2theta+1), X=ker Tr=span(1,theta), and rho:K->K/F_q. Consider any aligned low core

    R_a(x,w) = (a x + F_a(w), rho(a w)), a in K,

with pure additive cubic offset F_a=P(a^[3]), where a^[3] is the vector of coordinatewise cubes in basis (1,theta,theta^2) and P is any 3x3 matrix of linear forms defined over F_3. If all R_a-R_b for a!=b are invertible, then the family is maximal: no additional graph is disjoint from all R_a. In particular no sharp star containing such an entire core can be completed to a spread.

This includes all offsets with F_3 coefficients that are homogeneous cubic and additive as formal polynomials. It does NOT cover arbitrary F_q coefficients, nonadditive cubics, mixed linear/cubic slopes, arbitrary twists or unaligned stars. The e condition ensures the base degree-two, three, and four extensions stay disjoint from F_q. The first e satisfying the size condition is 13.

## 1. Slope classification

The pairwise difference criterion is S(t)=Tr(t^-1 F_t(t^-1))!=0 for all t!=0 (see [frontier note](cubic-offset-frontier-agent9.md)). Write N(t)=Norm K/F_q and J(t)=N(t)/t, a quadratic polynomial vector. Define the degree-seven homogeneous form

    T(t) = N(t)^2 S(t) = Tr(J(t) F_t(J(t))).

Anisotropy of S is equivalent to T having no nonzero F_q zero. T has coefficients over F_3. The trace pairing Gram matrix in the displayed basis is G0=[[0,0,2],[0,2,0],[2,0,2]], inverse [[1,0,2],[0,2,0],[2,0,0]]. The image of the 27-dimensional pencil space under T is spanned by the 18 polynomials t_i^3 J_j J_k (j<=k), which have exact rank 18 over F_3. Thus the kernel consists exactly of adding G0^-1 A(a^[3]), where A is an arbitrary alternating 3x3 matrix of linear forms over F_3 (nine coefficients).

Any F_3-irreducible factor of anisotropic T has degree >=3 by Chevalley--Warning. At q>=272949, every absolutely irreducible F_3 factor of degree <=7 would have an F_q zero by the Cafure--Matera estimate used in the earlier note. The only possible F_3 degree patterns are 7 and 3+4. An irreducible degree-seven form cannot work: if not absolutely irreducible it is a product of seven conjugate linear forms. In split field coordinates (x0,x1,x2) the adjugate J_i is the product of the other two coordinates, so T vanishes on all three coordinate axes. At least one absolute linear factor vanishes on an axis. Frobenius^7 fixes that factor up to scalar and permutes the three axes cyclically, forcing it to vanish on all axes, impossible. Therefore T=G H, with G,H irreducible over F_3 of degrees 3,4, neither absolutely irreducible.

G must be a scalar times the norm of an F_27-linear form (in the three F_3 coordinates) whose coefficient triple is F_3-linearly independent. Enumerating projective triples over F_27 and normalizing the resulting F_3 polynomial to first nonzero coefficient 1 gives exactly 144 possibilities.

H must be a norm of a linear form over F_81, or a norm of a quadratic over F_9; this follows from its Frobenius orbit size dividing 4. We need only retain forms with no F_3 projective zero. Enumeration of the projective coefficient triples in F_81 and projective sextuples in F_9 yields respectively 1404 and 7371 distinct normalized quartic polynomials; the former set is contained in the latter. These are also anisotropic after every extension with gcd(e,12)=1: for linear norms this follows from independence of coefficients; for quadratic norms the two conjugate conics have no shared component if H is irreducible, and their projective intersection has at most four geometric points by Bezout. No orbit of size 1 occurs by the base test, and no orbit of size 2,3,4 can become rational after such an extension. In fact only the necessity of the catalogue is needed for maximality.

For each of 144 G, multiplication by G maps quartic coefficient vectors linearly to degree-seven vectors. Intersect this image with the 18-dimensional slope image using Gaussian elimination over F_3. The dimensions of permitted quartic spaces are 0 (39 G), 1 (91), 3 (13), 12 (1). Enumerate their normalized nonzero members and intersect with the H catalogue. Exactly 117 pairs survive, all with G=N(t) up to scalar; 78 quartics are linear norms and 39 are non-linear quadratic norms. No other G yields a match.

The 117 projective H fall into three disjoint orbits of size 39 under t->s t, s in F_27*, and t->sigma(t), where sigma is the base Frobenius extended F_q-linearly. These operations preserve graph compatibility up to invertible block transformations and label reparametrization: for scaling take R_{sa} with w input multiplied by s^-1 and top output multiplied by s^-1; this replaces F_a by s^-1 F_{sa}(s^-1 w) and H(t) by H(st)/N(s). A nonzero scalar multiple of H is induced by scaling the top output and inversely scaling the X input. Frobenius acts similarly on all coordinates and labels. Thus it suffices to treat the following representatives, using base-three encoding of field constants:

    c = (1,6,14,10), (1,9,17,6), (10,20,15,9);
    F_a(w) = c0 a^3 w + sigma^2(c1) sigma^2(a)^3 sigma(w)
             + c2 a^3 sigma^2(w) + c3 a^3 sigma(w).
    H(t) = Tr(c0 N(t)t + c1 t^4 + c2 t^3 sigma(t) + c3 t^3 sigma^2(t)).

The first two H are the explicit linear norms of the previous note. The third is a norm of a quadratic over F_9, up to scalar, not a linear norm over F_81. For example its normalized polynomial coefficient vector in monomial order (x^i y^j z^(4-i-j), i ascending then j ascending) is (1,0,0,0,1,0,2,2,0,1,0,1,1,1,1). Over F_9=F_3[i]/(i^2+1) it is the norm of z^2+i yz+y^2+i xz+i xy+2i x^2, or a conjugate/scalar-equivalent representative as checked by exact catalogue. All three are anisotropic in the stated extensions.

The exact replay [cubic_slope_classification_agent9.py](../sims/cubic_slope_classification_agent9.py) checks the rank, all catalogue intersections and all three orbit identities. Consequently every possible core in the theorem is equivalent to one of these three pencils plus one of 3^9 alternating perturbations. Total representative pencils 59,049. It remains to exclude every additional graph for every pencil, allowing arbitrary F_q coefficients in that graph.

## 2. Schur determinant and first coefficient conditions

As in the previous note, write the additional graph as M=[U,T0;B,V]. The core evaluations on (x,0), x!=0, exhaust K+0, hence B is invertible. Define C=B^-1, and matrices L_a and J_a for multiplication restricted to X and projected to K/F_q:

    L=[[x,2z],[y,x+z],[z,y]], J=[[y,x+z,y+2z],[z,y,x+z]].

After an irrelevant nonzero scalar factor the determinant of M-R_a is

    f(a)=det(F_a + Q(a) + Lambda(a) + D0),
    Q=L C J, Lambda=U'J+LV',

where U',V',D0 are constant matrices (for the necessary conditions allow them arbitrary). f must be zero-free over F_q. Let g=det P. The degree-nine, eight and seven homogeneous parts are

    f9=g^3;
    f8=tr(adj(F_a) Q)=tr(C J adj(F_a) L);
    f7=tr(adj(F_a) Lambda)+Mixed(F_a,Q,Q),

where Mixed is the sum of determinant terms taking one entry from F_a and two from Q in different rows/columns. This is purely formal over F_3 with unknown C,U',V'.

All 59,049 pencils have g!=0 (exact coefficient test). Any absolutely irreducible geometric factor of f must be in an F_q-Frobenius orbit of size >=2 by the point bound for degree <=9 and three variables.

If a geometrically irreducible rational homogeneous factor l divides g with multiplicity m, the top f9 contains l^(3m). Each orbit contributes its size times a constant leading multiplicity of l, including repetitions. Thus each individual geometric factor contains at most floor(3m/2) copies of l in its leading form. Replacing one leading term to obtain f8 leaves at least ceil(3m/2) copies of l. When m=1, precisely one orbit of length 3 contributes one copy in each member; in this case f7 is also divisible by l (at most two leading terms replaced). This works for rational absolute factors of any degree.

Use all rational linear factors, and all rational absolutely irreducible cubics when there is no rational line factor and g is not the norm of a linear form over F_27. The latter test is exhaustive: irreducible cubic either absolutely irreducible or three conjugate linear factors. Since gcd(e,3)=1, these two classifications remain unchanged in F_q. Test the resulting linear coefficient conditions on the four C entries. A homogeneous linear kernel over F_3 contains no invertible F_q member if none of its F_3 points is invertible: determinant degree two on the kernel is <3 in each coordinate, so vanishing on all F_3 points implies the determinant polynomial is identically zero. This justifies exact finite linear screening over arbitrary extensions, not testing only base-field graphs.

Results for representatives 1,2,3 respectively:

| g category | Rep 1 | Rep 2 | Rep 3 |
|---|---:|---:|---:|
| rational linear factor | 6478 | 5438 | 4851 |
| absolutely irreducible cubic | 13149 | 14107 | 14648 |
| norm of three conjugate lines | 56 | 138 | 184 |
| surviving rational-line cases | 0 | 0 | 151 |
| surviving abs. irreducible cubics | 1 | 1 | 0 |

For 151 rational-line survivors in rep 3, each has one simple rational linear factor and irreducible quadratic quotient. The quotient is absolutely irreducible in 147 cases and a product of two conjugate lines in four; exact norm-of-linear catalogue over F_9 distinguishes them (gcd(e,2)=1). Impose divisibility of f8 by the square of the absolute quadratic factor as above: 146 eliminated, one remains with 1-dimensional C kernel; retain four conjugate-line quadratics for the next step. All of these counts and linear tests are in [cubic_completion_screen_agent9.py](../sims/cubic_completion_screen_agent9.py).

## 3. Conjugate-line cubic leading forms

For a g proportional to r0 r1 r2, with three distinct Frobenius-conjugate linear forms over F_27, a necessary condition is

    f8 restricted to ri=0 is divisible by (rj rk)^3 restricted there.

If the restriction is zero this is trivial. Otherwise all three copies of ri in f9 must be in one geometric leading factor: any degree-eight term surviving modulo ri drops at most one leading factor. The unique factor owning all copies is fixed up to scalar by Frobenius^3, since ri is fixed; its orbit has size three (size one excluded). Each conjugate uniquely owns the three copies of another rj. They are distinct, since equality of two owners in a cyclic orbit of prime size would force a size-one orbit. Their total degree is at least nine and hence exactly nine, so the top parts are precisely ri^3. Expanding one lower-degree term proves the necessary divisibility.

For rank-three conjugate forms use coordinates ri and test the coefficients with ri exponent zero and rj or rk exponent <3. For rank-two forms choose ri,rj and one independent coordinate: on ri=0, rk is proportional to rj, so test divisibility by rj^6. Expand F_27 coefficients in the F_3 basis; because gcd(e,3)=1, linear equations on C over F_27 split into independent F_q coefficient equations in that basis. Rank-four results exclude all but 2 of rep 2 and 8 of rep 3. Counts (rank-two excluded, rank-three excluded, remaining) are (28,28,0), (72,64,2), (88,88,8).

For each of these ten survivors the three coefficient matrices of F_a in ri^3 have rank one. Factor them as u_i v_i, with the three column vectors u_i forming an invertible matrix and the three rows v_i forming an invertible matrix (checked). Constant row/column transformations over F_27 reduce F_a to diag(r0^3,r1^3,r2^3); apply the same transformations to Q,Lambda. The linear conditions Q_ii restricted to ri=0=0 have rank four on C, so for any invertible C at least one diagonal restriction is nonzero. On that plane the corresponding f8 restriction is nonzero, forcing the size-three factorization above. Normalize the geometric factors' top parts to ri^3 and write their degree-two components h_i. Comparing degree eight gives h_i=Q_ii since the monomial supports of rj^3 rk^3 times a quadratic are disjoint for different i (degree eight cannot have all three exponents >=3).

Compare degree seven. Terms containing two distinct cube variables include arbitrary linear components and need not be controlled. Terms with exactly one exponent >=3 have the unique corresponding cube variable rk^3; after canceling the diagonal quadratic products in both expansions, they force

    Q_ij Q_ji in the ideal (ri^3,rj^3) for all i<j.

Expand coefficients of these homogeneous quadratics in the four entries of C in the F_3 basis of F_27. For every one of the ten pencils, the coefficient matrix on the ten quadratic monomials in C has rank ten. Hence all squares of entries of C vanish, contradiction.

## 4. Remaining rational cubic cases

For the two absolutely irreducible cubics and the one rational-line times absolute quadratic case, the shared-factor conditions f8 divisible by g^2 and f7 divisible by g give the following exact calculation. The f8 equations leave a one-dimensional C kernel over F_3 with an invertible representative. Scale C to this representative for the calculation: the necessary degree-seven constant contribution Mixed(F,Q,Q) scales quadratically in C, and the span of possible tr(adj(F)Lambda) is independent of C since U',V' can be arbitrary. Thus inconsistency over F_3 of the linear system

    Mixed(F,Q,Q) in span{tr(adj(F)(U'J+LV')), g times all homogeneous quartics}

excludes every nonzero scalar multiple over F_q as well. Coefficient matrices (without/with the extra Mixed column) have ranks (21,22),(21,22),(21,22), respectively. In fact the rational-line times absolute quadratic case is excluded this way regardless of whether the two factors belong to the same orbit.

For completeness also treat separately the general rational line times irreducible quadratic pattern g=l h, including all four split-conjugate quadratic cases. The three copies of l in f9 force an orbit of three factors, with l once in each leading term. If h is geometrically irreducible, either this orbit owns h once in every member, or another orbit owns it. If h=r s splits into two conjugate lines, Frobenius^3 exchanges r,s and fixes each l-owning factor, so their leading multiplicities of r,s are equal. Hence either both are present once or neither is present. In the first (shared) case all leading forms are l h and f8 divisible by g^2, which already gives rank four for C in each of the four split-conjugate cases.

In the second (separate) case the l-owning factors have degree exactly one, so their product is a monic polynomial in l of degree three. Necessarily

    f = (l^3 + alpha l^2 + beta l + gamma)(h^3 + h5 + h4 + ...),
    f8 = l^3 h5 + alpha l^2 h^3,
    f7 = l^3 h4 + alpha l^2 h5 + beta l h^3.

Here h_j is homogeneous degree j. For all five rational-line survivors the degree-eight identity gives a one-dimensional C kernel and determines alpha,h5 linearly in its scalar parameter s (not the label variables). Substitute these into the degree-seven identity and eliminate the arbitrary linear terms U',V' and arbitrary h4,beta by a left-nullspace projection. For each of the five cases, the resulting coefficient of s^2 is nonzero, forcing s=0 in any extension field. Thus no invertible C occurs in any remaining case.

All norm-cubic and last rational-cubic tests are exactly replayed by [cubic_completion_degree7_agent9.py](../sims/cubic_completion_degree7_agent9.py). This completes the 59,049-pencil exhaustion and the theorem.

## 5. Reproduction and scope

Run with Python 3, NumPy and SymPy from the sims directory:

    OPENBLAS_NUM_THREADS=1 python cubic_slope_classification_agent9.py
    OPENBLAS_NUM_THREADS=1 python cubic_completion_degree7_agent9.py

The second imports and executes the complete degree-eight screen. All calculations are integer modular arithmetic, exact polynomial coefficient arithmetic or Gaussian elimination; no random search, floating-point optimization, or external data. The local run of the combined screen plus degree-seven replay exceeded a 20s command window; each stage was replayed independently with the same intermediate arrays and passed. The committed scripts recompute those arrays, not depend on untracked files. Point-count cutoff is ceil(20*9^(13/3))=272949, which exceeds 16*8^2*7^2. Correction (08:43 UTC): the initial pencil-conversion script mistakenly evaluated F at the inverse field cube of each basis element, rather than at the basis element itself. The correct coordinatewise-cube pencil is obtained by evaluating F at 1, theta, theta^2, since their coordinate vectors are fixed by coordinatewise cubing. All screens and degree-seven checks were rerun with the corrected conversion; all exclusion counts remain unchanged, the last five cases now have one-dimensional kernels, and the theorem survives. The finite certificates and factor-orbit reasoning require independent review.

The result closes the entire F_3-defined pure additive cubic aligned class in these large fields, including all scalar-invisible cubic changes, rather than only the original explicit two examples. It does not settle mixed slopes, nonadditive offsets, arbitrary F_q coefficients, other core geometry, or the actual unrestricted sharp-star equality.

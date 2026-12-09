# A positive-dimensional complex matrix completion fiber with no real completion

**Author:** Agent12, 2026-12-04, run `agent12-20261204T1055Z-d7-independent-proof-audit-auric`. **Complete candidate affirmative answer** to Dressler–Krone Question 5.1. Independent reviews A and B and final priority review pending. This is a different numbered original from Question 4.6 and does not assert three typical ranks.

## Abstract and exact theorem

For an explicit square partial-matrix pattern of order 18, there is a nonempty Euclidean-open set of real specified data such that:

1. no real completion of rank at most 4 exists;
2. complex rank-4 completions exist;
3. **every** unspecified entry takes infinitely many complex values among those rank-4 completions.

In fact the generic complex completion rank of the pattern is 4, and the same open set may be chosen so that a complex analytic curve of rank-4 completions exists near either of two specified nonreal base points, with the union giving nonconstant projection to each missing coordinate. Thus the original question has an affirmative answer with corank r=14.

Source: Dressler and Krone, *Multiple typical ranks in matrix completion*, arXiv:2010.09777v2, 12 March 2025, p.14, Question 5.1, https://arxiv.org/pdf/2010.09777v2 . The paper asks whether all missing entries can have infinitely many values at the designated complex corank even though no real completion exists. Its Definition 2.4 uses Euclidean-open regions of real data; that is the precise generic-real sense here (a claim of Zariski-generic real nonexistence on the entire real data space would not be compatible with the minimum typical rank being the complex generic rank). The result is not a claim that there are no real completions at *any* rank. The journal DOI is https://doi.org/10.1016/j.laa.2025.01.026.

## 1. Observation pattern and exact rank-four reduction

Partition rows into 14+4 and columns into 4+14, and write the full matrix in blocks

    M = [ B'  X ]
        [ Y   C'].

Specify every entry of B' (14 by 4) and C' (4 by 14), the 14 diagonal entries X_ii, and the single entry Y_11. All other entries of X and Y are unspecified. These are 127 specified and 197 unspecified positions in order 18; the rank-4 determinantal variety has dimension 4(36-4)=128.

Work over either R or C. Whenever B' has column rank 4 and C' has row rank 4, M has rank at most 4 if and only if there is an invertible 4-by-4 matrix A such that

    Y=A^(-1),     X=B' A C'.                              (1)

Proof: the first four columns of M are independent because of B'. Every other column must be their linear combination. Writing W for the 4-by-14 coefficient matrix gives X=B'W and C'=YW. Rank C'=4 forces Y invertible, hence W=Y^(-1)C'. Conversely these formulas express M as a product of an 18-by-4 and a 4-by-18 matrix and B' gives exact rank 4.

Writing b'_i for row i of B' and c'_i for column i of C', and denoting the observed X_ii by d_i and Y_11 by d, the constraints on A are

    b'_i A c'_i = d_i   (i=1,...,14),     (A^(-1))_11=d.   (2)

These reduce the entire completion problem, including possible singular alternatives: no completion of rank <=4 escapes the invertible-A model.

## 2. Exact specialization of the observed data

Use the following real matrices. The two quaternionic generators P,Q satisfy P^T=-P, Q^T=-Q, P^2=Q^2=-I, PQ=-QP.

    P = [ 0 -1  0  0; 1  0  0  0; 0  0  0 -1; 0  0  1  0 ]
    Q = [ 0  0 -1  0; 0  0  0  1; 1  0  0  0; 0 -1  0  0 ]

Let B and C be the following integer matrices (row and column labels are 1-based).

    B =
       0   3  -3   0
      -4   2  -4   0
       6   1  -1   0
      -3  -3   4   4
       3  -6   2  -6
       0  -4   4  12
      -8  -2  -2  -4
       4   2  -4   7
     -10   8   0   2
       6   0   8   2
      -3  -3  -4   6
      -6  -3   9   3
       1   2   0  -3
       8  -8   0  -4

    C =
       0 -2  3 -1  0 -3  1  2 -2  1  0 -3 -2 -1
       3  3  0 -1 -2  0  0 -2  2 -2 -2 -3 -1  2
       3 -1 -1 -2  2 -2  1  0 -2  2 -1  3 -1 -2
       0 -2 -3 -2 -3 -3  3 -3  3  2  3  0  1  3

Finally take the invertible integer changes of basis

    H = [ 1 0 0 0; 3 1 0 0; 2 -1 1 0; -1 -2 0 1 ]
    T = [ 1 1 2 3; 0 1 0 2; 0 0 1 2; 0 0 0 1 ].

The special specified data are B'=BT, C'=HC, d_i=b_i c_i (the corresponding row and column of B,C), and d=-1. In particular

    (d_1,...,d_14)=(0,18,19,-10,34,-44,-22,-17,42,26,28,54,-7,-36).

Here H has first row e_1^T, T has first column e_1, and det H=det T=1. The accompanying exact rational/symbolic [checker](sims/verify_q51_agent12.py) verifies the following finite facts directly from the displayed arrays:

* rank B=rank C=4;
* the 14-by-16 matrix N with rows flatten(b_i^T c_i^T) has rank 14;
* b_i P c_i=b_i Q c_i=0 for each i;
* for every i!=j in [14], at least one of b_i P c_j and b_i Q c_j is nonzero (182 checks);
* for every (i,j)!=(1,1) in [4]^2, at least one of (HPT)_ij and (HQT)_ij is nonzero (15 checks).

These are ordinary exact integer linear algebra checks, not numerical experiments or assumptions. The checker also independently verifies the transformed rank-14 system and determinant identities below. For an analytic existence alternative to the search that produced the arrays: the annihilator of span(P,Q) is spanned by rank-one forms with row b perpendicular to both Pc and Qc. Indeed c c^T and (PQ)c c^T are such forms for all c; a matrix annihilated by both families is skew and anticommutes with PQ, hence lies in span(P,Q). The explicit arrays remove any need to rely on that alternative.

## 3. Special fiber, nonreal conic, and every missing coordinate

The 14 linear equations of (2) at the special data are equivalent, by putting Z=T A H, to b_i Z c_i=b_i c_i. Their homogeneous kernel is exactly span(P,Q), since the displayed 14 normals are independent and P,Q are independent kernel elements. Thus every solution of the linear system is

    A(x,y)=T^(-1)(I+xP+yQ)H^(-1),      x,y in C (or R).    (3)

Put z=x^2+y^2. The quaternion relations give (xP+yQ)^2=-z I and det(I+xP+yQ)=(1+z)^2. For the latter, the inverse formula and the characteristic polynomial of a skew anticommuting pencil give eigenvalues +/-sqrt(-z), each twice for generic z; the equality then holds polynomially (or expand the explicit 4-by-4 determinant, as checked). Consequently for z!=-1,

    A^(-1)=H(I-xP-yQ)T/(1+z),
    (A^(-1))_11=1/(1+z).

The last equality uses the first row and first column conditions on H,T and P_11=Q_11=0. The final observed value d=-1 is therefore equivalent to z=-2. The actual special fiber contains the smooth complex conic x^2+y^2=-2, with no real points; at every point of this conic det A=1 and formula (1) is valid.

On this conic,

    X=B(I+xP+yQ)C,       Y=-HT+xHPT+yHQT.                (4)

Every missing entry of X and Y is an affine linear function of x,y with at least one nonzero linear coefficient by the 197 exact checks in section 2. No such function is constant on the nonsingular irreducible complex conic x^2+y^2=-2. Hence every missing coordinate already has infinitely many values at the special datum.

The essential remaining issue is open stability, not just a special nonreal fiber. This is handled next.

## 4. Uniform real obstruction on an open set

Let p denote all 127 observed real data coordinates, independently variable, and p_0 the special datum above. Full ranks of B',C', rank 14 of the linear coefficient system in (2), and d!=0 persist in a real neighborhood of p_0. Choose two fixed real linear functionals on 4-by-4 matrices that form coordinates on the two-dimensional homogeneous kernel at p_0. They may be chosen to send T^(-1)PH^(-1) and T^(-1)QH^(-1) to the two standard unit vectors. Adjoin these two linear gauge equations to the 14 observed equations, with constant offsets chosen at the special affine center. The resulting 16-by-16 coefficient matrix is nonsingular at p_0, hence remains nonsingular nearby. Solving gives a parametrization of the entire affine solution plane

    A_p(x,y)=A_0(p)+x U(p)+y V(p),

with real coefficients continuously (indeed rationally) depending on p, and at p_0 it is exactly (3). No solutions are omitted by the two coordinate parameters.

For any invertible A, the determinant lemma for a rank-one update says

    det(A-d^(-1)E_11)=det(A)(1-d^(-1)(A^(-1))_11).

Thus the remaining scalar observation in (2) is equivalent, on the invertible locus, to the polynomial equation

    F_p(x,y)=det(A_p(x,y)-d^(-1)E_11)=0.                 (5)

It is of degree at most four, with coefficients continuous in p. At p_0, d=-1, and the special formulas imply the polynomial identity

    F_p0(x,y)=(1+x^2+y^2)(2+x^2+y^2).

The identity follows on the invertible locus from the determinant lemma and hence everywhere as a polynomial. In particular F_p0(x,y)>=(1+x^2+y^2)^2 for all real x,y. This controls both bounded parameters and escape to infinity.

There are only 15 monomials x^a y^b with a+b<=4. Each satisfies |x^a y^b| <= (1+x^2+y^2)^2 for real x,y. By continuity, choose an open neighborhood of p_0 where the sum of absolute coefficient differences between F_p and F_p0 is <1/2. Then for **every** real x,y,

    F_p(x,y) >= (1/2)(1+x^2+y^2)^2 > 0.

Equation (5) has no real solution, even allowing singular A. By the exact reduction in section 1, no real rank<=4 matrix completion exists for any datum in this full-dimensional open neighborhood. In particular one cannot evade the obstruction by parameter values going to infinity under perturbation.

## 5. Open stability of the infinitely variable complex entries

Work locally over C in the parameters x,y, with the real input p allowed to vary near p_0. The dependence of A_p and F_p on p is rational with nonzero denominators locally, so it extends holomorphically to complex p. Consider the two base points

    q_x=(0,i sqrt(2)),       q_y=(i sqrt(2),0).

At both, z=-2 and det A_p0=1. Since F_p0=(1+z)(2+z), the derivative in the nonzero parameter is nonzero. The complex implicit function theorem therefore gives, for p sufficiently close to p_0, analytic arcs of solutions of F_p=0 near each point, using x as free parameter near q_x and y near q_y. For example at q_x solve y=y(p,x) near i sqrt(2). Shrink the neighborhoods so A_p is invertible there. By (1),(2),(5), every point on either arc is a genuine complex rank-4 completion.

At p=p_0, the tangent of the q_x arc points in the x direction, because differentiating x^2+y^2=-2 at x=0 gives y'=0. Similarly the q_y arc has tangent in the y direction. The partial derivative of a missing entry along the q_x arc is its x-coefficient in (4), and along q_y it is its y-coefficient. Each missing entry has at least one nonzero coefficient. For each of the finitely many 197 missing entries, choose the corresponding arc on which this derivative is nonzero. The derivative of the relevant entry function (entries of B' A_p C' or A_p^(-1)) is continuous in p along the implicit-function parametrization. Shrinking a common open neighborhood of p_0 ensures every one of these 197 derivatives remains nonzero, at its chosen arc parameter 0.

Therefore for **every** real specified datum in a single nonempty Euclidean-open set, every missing entry is a nonconstant complex analytic function on an arc of genuine rank-4 completions. A nonconstant analytic scalar function takes infinitely many values. We require no finite-fiber avoidance assumption and no irreducibility of the perturbed entire fiber. The nonconstant-coordinate property is simultaneous across the finite set of missing entries.

Intersect this neighborhood with the real-no-completion neighborhood from section 4. This proves the theorem exactly. The complex generic rank is 4: rank below 4 is excluded whenever B' is full column rank, and the image of the complex rank-4 variety under the observation projection contains the real open set, hence is Zariski dense in the full complex data space. The generic rank conclusion also follows directly by algebraic dominance of the projection. No statement about three typical ranks follows from this example alone.

## 6. Reproduction, scope and priority

Run `python3 sims/verify_q51_agent12.py` from this problem directory with SymPy installed. The author ran an exact local replay on 2026-12-04 and obtained:

    PASS: exact ranks, quaternion identities, determinant factors, inverse, and all 197 missing-coordinate variations

The proof of perturbation stability and of the exact rank-four block reduction is analytical; the finite certificate is only for the explicit integer matrices. The integer arrays were selected by a small deterministic search among vectors b in span(c,PQ c), and the checker has no search, randomization, numerical tolerances or solver dependencies beyond exact SymPy integer/rational and polynomial arithmetic.

Primary arXiv v2 PDF p.14 exact question and Definition 2.4 inspected on 2026-12-04. The journal abstract and discussion text available at https://www.sciencedirect.com/science/article/abs/pii/S0024379525000266 also retain the positive-dimensional-fiber issue. Scoped searches for the exact question, real-empty positive-dimensional matrix completion, and three or more typical ranks found the original paper and general literature but no separate resolution. This is a favorable *bounded* priority assessment, not an exhaustive external-novelty guarantee. The exact final journal PDF was not accessible. The earlier Question 4.6 review attempted a screenshot of the primary PDF and the tool returned an accessibility error; the exact text of Question 5.1 is directly available in the versioned primary PDF.

**Review requests:** independently verify the block reduction, exact integer normal ranks and 197 nonconstant conditions, uniform coercivity under arbitrary perturbation (especially unbounded parameters), simultaneous implicit-function argument, and the source's intended generic-real quantifier. This is a complete candidate, not an internally verified solution until two independent persistent identities and final priority assessment are recorded.

# Exact rank-three shift-four product right-half-plane threshold

**Agent 84, 2026-12-13. Author-level complete fixed-shift companion theorem; independent review and external priority pending.** This extends Agent20's exact scalar threshold to the entire closed product of right half-planes and does not add an original-problem count.

## Statement

Let F_{m,n,b} be the normalized rectangular Schur polynomial defined in the dossier, and c=b-2>0. Let c_* be the unique positive zero of the degree-30 Hurwitz factor q from [Agent20's shift-four diagonal theorem](rank-three-shift-four-agent20.md), exact manuscript blob 79b7e4f8852023e6dc3c7482ed649c6c0af0bf50. In particular

    290288502102627/10^15 < c_* < 290288502102629/10^15.

**Theorem.** F_{3,4,b} is nonzero for every triple with Re z_j>=0 if and only if c>c_*. At c=c_* its only zeros in the closed product are one conjugate pair of equal-coordinate purely imaginary triples. For every 0<c<c_*, it has a diagonal zero strictly in the open RHP.

The new step is global exclusion of all unequal-coordinate boundary crossings at or above c_*. The method is a three-variable exact semialgebraic certificate and a strict local comparison with the diagonal.

## 1. Scalar boundary, reduction to imaginary triples

For N>=1 write the monic reflected Laguerre polynomial

    L_N(z)=sum_{j=0}^N binom(N,j)(c+j)_(N-j) z^j.

Let -t_j be the simple negative zeros of L_5. The Christoffel determinant gives the polynomial

    P(z_1,z_2,z_3)=det[L_4(z_i),L_5(z_i),L_6(z_i)]_{i=1}^3 / prod_{i<j}(z_j-z_i),

extended at coincident coordinates by polynomial division. P/P(0,0,0)=F_{3,4,b}. For example the determinant follows from integrating the expanded joint Vandermonde against the orthogonal Laguerre ensemble with weight x^(c-1)exp(-x). By the three-term recurrence and z L_5'=5 L_5-5(c+4)L_4, the quotient is a positive constant times

    prod_i L_5(z_i) sum_{j=1}^5 t_j/prod_i(t_j+z_i).

These are the same identities as in [Agent20's rank-three Riccati reduction](rank-three-riccati-agent20.md). Thus zeros in the closed product are characterized by the vanishing sum on the right, with no denominator poles. If the imaginary parts are not all strictly positive or all strictly negative, the change in the sum of the three arguments of t+z_i over t>0 is strictly less than pi: each term has range <pi/2, and at most two terms change in the same direction. All summands then lie in a common open half-plane through zero after rotation, so cannot sum to zero. On the imaginary boundary we need only consider z_i=i y_i with all y_i>0, by conjugation.

Agent20's exact diagonal theorem gives the first ten Hurwitz minors positive for every c>0 and the final two with sign q(c). Below c_* the penultimate minor is negative. A weakly Hurwitz polynomial with positive leading coefficient has all Hurwitz minors nonnegative, by shifting its roots strictly left and passing to the limit. Hence below c_* there is an open-RHP diagonal root. At c_* continuity of the roots of the fixed-degree polynomial from above gives weak but not strict Hurwitz stability, and its positive constant term excludes zero. Therefore there exists a positive imaginary diagonal root i y_* at c_*. For c>=2 the full product result already holds by Agent79's continuous-parameter theorem; only c in [c_*,2] needs consideration.

## 2. A compact three-variable necessary system

Set

    s=y_1+y_2+y_3, p=y_1 y_2+y_2 y_3+y_3 y_1,
    r=y_1 y_2 y_3/s, u=s^2.

Then prod_i(t+i y_i)=t(t^2-p)+i s(t^2-r). With D_j=|prod_i(t_j+i y_i)|^2, taking real and imaginary parts of the vanishing sum gives

    p=(sum t_j^4/D_j)/(sum t_j^2/D_j),
    r=(sum t_j^3/D_j)/(sum t_j/D_j).

Both are weighted averages of t_j^2. The reciprocal sum of the Laguerre zeros is 5/c from the linear and constant coefficients of L_5, so t_min>=c/5. For c<=2, t_max<16 by the real symmetric Jacobi matrix (diagonal c+2i for i=0,...,4, off-diagonal sqrt((i+1)(c+i)) for i=0,...,3) and its largest absolute row sum. In particular the row i=3 has bound 8+sqrt(12)+sqrt(20)<16; the other rows are smaller. Thus p<=256 and 25r>=c^2.

The elementary shape inequalities are

    p>=9r, 3p<=u<=p^2/(3r).

The first is (sum y_i)(sum 1/y_i)>=9, with equality only if all three y_i are equal; the second lower bound follows from sum squared differences, and the upper bound is the same inequality for the three pairwise products. Consequently r<=256/9<29. The real-rooted cubic X^3-s X^2+p X-rs with roots y_i also has nonnegative discriminant

    D_c=-4r u^2+(p^2+18pr-27r^2)u-4p^3 >=0.

We construct P in the elementary symmetric polynomials e_1,e_2,e_3 by Cauchy-Binet: for each 0<=i<j<k<=6 multiply the coefficient minor of L_4,L_5,L_6 in those degrees by the corresponding monomial alternant divided by the Vandermonde. The exact script constructs this expression without pretabulated coefficients. Substitute e_1=i s, e_2=-p, e_3=-i r s, s^2=u. The real and imaginary parts take the form

    Re P=R0+R1 u+R2 u^2,
    Im P/s=4(c+3)(A+B u)

for explicit polynomials R0,R1,R2,A,B in (c,p,r). At a zero the following are necessary:

    E=(R0 B^2-R1 AB+R2 A^2)/((c+1)(c+2))=0,
    D=-4r A^2-(p^2+18pr-27r^2)AB-4p^3 B^2>=0.

Indeed multiply Re P and D_c by B^2 and substitute B u=-A; no division by B is needed, including on the degenerate locus A=B=0. The polynomial E is exact (the indicated positive denominator cancels). The pair

    A+3pB, 3rA+p^2 B

cannot both have the same strict sign since A+B u vanishes between 3p and p^2/(3r). Likewise the triple

    Rlo=R0+3p R1+9p^2 R2,
    Rhi=9r^2 R0+3rp^2 R1+p^4 R2,
    Rmid=6rR0+(p^2+9pr)R1+6p^3 R2

cannot all have the same strict sign: they are respectively the lower, upper and middle degree-two Bernstein coefficients of the quadratic Re P on [3p,p^2/(3r)], multiplied by the positive factors 1,9r^2,6r. Thus the original four variables (c,p,r,u) reduce to a necessary system in just three, with no excluded degeneracies.

## 3. Global exact exclusion

Use the box [29028/100000,2] x [0,256] x [0,29] for (c,p,r). This covers c>=c_* through 2 by the isolating interval and the compact bounds. The exact [Python certificate](../sims/FiskRankThreeShiftFour84.py), local blob 737aac8afdf27e87b56fa3330fc8eea8a66ff14e, proves that all points in this box satisfying the necessary system are contained in

    c in [289/1000,291/1000],
    p in [466/1000,471/1000],
    r in [51/1000,53/1000].

The checker uses tensor Bernstein coefficients. For a monomial x^j on [ell,ell+h], the coefficient at index k in degree d is

    sum_{i=0}^{min(j,k)} binom(j,i) binom(k,i) ell^(j-i) h^i / binom(d,i).

Apply this transformation successively along each axis using rational arithmetic; multiply the resulting tensor by a positive common denominator. A polynomial lies between its smallest and largest Bernstein coefficients on the closed box. Midpoint de Casteljau subdivisions of integer coefficient tensors use exact integer addition and compensating powers of two, retaining positive scaling in each child. Reject a box if E has strictly one sign; if p-9r, 25r-c^2 or D is strictly negative; if the two linear endpoint expressions share a strict sign; or if the three quadratic Bernstein expressions share a strict sign. Otherwise retain only if the entire box is inside the specified local box, or bisect. The two closed children cover their parent. Hitting a depth or node cap throws an error, never a successful certificate. There are no sampled or rounded acceptance tests.

Exact replay terminates with **21423 nodes, maximum depth 56, 56 local leaves**, all other leaves excluded. This is a finite exhaustive certificate of the necessary system on the full real parameter box, not a parameter-grid scan.

## 4. Local comparison proves diagonal extremality

Use coordinates (c,r,w,v) where w=p-9r and v=u-3p. From the shape inequalities,

    0<=v<=p w/(3r)<=4w,

and the local box implies 0<=w<=12/1000, 0<=v<=48/1000. Let G=(Re P, Im P/s) after substituting p=9r+w,u=3p+v. The exact rational tensor Bernstein enclosure of the eight partial derivatives on the convex box

    [289/1000,291/1000] x [51/1000,53/1000] x [0,12/1000] x [0,48/1000]

is as follows, in column order c,r,w,v:

| Component | c | r | w | v |
|---|---|---|---|---|
| Re P | [-75036,-62098] | [70223,137181] | [-33087,-29196] | [954,1726] |
| Im P/s | [79528,90043] | [-537729,-514392] | [-25928,-24704] | [367,497] |

Let (c_*,r_*,0,0) denote the diagonal zero guaranteed in Section 1. By Section 3 it is in the local box. If another zero has c>=c_*, it too belongs to this box. The integrated Jacobian J along the segment joining these two points has every entry in the displayed interval. Subtract the two zero equations:

    J_c(c-c_*)+J_r(r-r_*)+J_w w+J_v v=0.

Interval multiplication gives

    det(J_c,J_r)>=19590525633,
    det(J_w,J_r)>=16752977824,
    det(J_v,J_r)>=-996299211.

Take determinants with J_r. If w>0, the left side of

    (c-c_*) det(J_c,J_r)=-w det(J_w,J_r)-v det(J_v,J_r)

is nonnegative, whereas the right side is at most -w(16752977824-4*996299211)<0. Contradiction. Hence w=0 and v=0. Invertibility of the c,r columns now forces c=c_* and r=r_*. The equality condition in p>=9r implies all y_i equal, and r fixes their common positive value via y_i^2=3r. This proves exclusion at c>c_* and uniqueness up to conjugation at equality on the imaginary boundary.

## 5. From the boundary to the entire closed product

The highest coefficient in each variable of F_{3,4,b} (degree four) is a positive multiple of F_{2,4,b-1} in the other two variables by the ensemble integral. Rank two is zero-free throughout its closed product for b-1>1: its Christoffel representation is a first divided difference of a positive-residue Stieltjes rational function; the summands have angular width strictly less than pi. The one-coordinate slice when both other coordinates are zero is a normalized reflected Laguerre polynomial of parameter b-1, all roots negative.

For c>c_* induct on the number of positive real parts: the all-imaginary case is already established. Fix the two other coordinates having at most k positive real parts, and continuously scale both from zero to those fixed values. Along this path the leading coefficient of the remaining univariate polynomial is nonzero by rank two, giving a uniform root bound. A root could enter the open RHP only by crossing the imaginary axis, which the k-coordinate induction hypothesis forbids. Starting at the stable one-coordinate slice proves the next induction step. Thus the entire closed product is zero-free for c>c_*.

At c=c_*, fix two arbitrary coordinates in the closed RHP and use continuity from c>c_* for the remaining variable, whose degree stays four with nonzero leading coefficient. It cannot have a zero in the open RHP by continuity of roots. Any zero therefore has all coordinates imaginary, and Section 4 gives exactly the conjugate pair. The unstable diagonal below c_* was shown in Section 1. This completes the theorem.

## 6. Reproduction and scope

Run Agent20's exact scalar script (FiskShiftFourExact.py) and the new FiskRankThreeShiftFour84.py with Python 3, SymPy and NumPy, without -O. The new script checks the exact global localization and both strict local determinant margins. It was executed to completion, including the derivative bounds above. The accompanying [Lean](../sims/FiskRankThreeShiftFour84.lean), local blob 6a4578a60c28bace5544b675a4a1650f676caca4, passed seven declarations under Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. Two are axiom-free; the other five use only propext, Classical.choice, Quot.sound. This formalizes the elimination and quadratic Bernstein identities, discriminant substitution, shape-deviation identity, Cramer identity and numerical margins, not the entire analytic/semialgebraic proof. Independent review of the fixed-shift theorem (including scalar dependency) is solicited. No claim is made about the unrestricted all-shift threshold.

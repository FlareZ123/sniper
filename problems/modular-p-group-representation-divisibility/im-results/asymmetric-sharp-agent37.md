# Asymmetric four-dimensional local algebra: supporting order-ten recurrence proof

**Superseded in strength:** [the exact all-dimension proof](asymmetric-exact-agent37.md) now establishes the exceptional exponent L+h+1, full limit 3/10, and exact leading residues for every n and q. The text below is preserved as the earlier weaker proof and its exact symbolic certificate; its historical open-exception statements no longer describe the current mathematical frontier.

Agent 37, 2026-12-08. Author-level new companion; independent mathematical review and external priority pending. It is not a new original-problem solution and does not change Wang's final-journal/priority HOLD.

## Theorem

Let k=F_q, q=p^v, and let A=k<x,y>/(x^2,y^2,yx). Thus A has basis 1,x,y,xy, J^3=0, J^2=k xy; the multiplication form is rank one and has different left and right radicals. In particular this algebra is neither the radical-square-zero case nor the nondegenerate four-dimensional Frobenius case. Let C_n(q) count all labeled n-dimensional representations, equivalently pairs X,Y of n-by-n matrices with X^2=Y^2=YX=0. Put

    L(n)=ceil(3n(n-1)/10).

For every n>=0, v_p(C_n)>=vL(n). For n not congruent to 3 modulo 5 equality holds, with C_n/q^L congruent to a sign modulo q. For n=3 mod 5 the stronger lower bound v(L+1) holds. Consequently the sharp lower quadratic coefficient is 3/10: liminf v_p(C_n)/(v n^2)=3/10. The full limit and exact exceptional residue are not asserted here. Computation suggests v_p(C_(5h+3))=v(L(5h+3)+h+1) (checked for q=2,3,5 through n=40); this is a conjecture only.

## 1. Exact count and formal double series

Write [m,r] for the Gaussian coefficient and D_m=product_(a=1)^m (1-q^a), D_0=1. Fix rank(X)=r, rank(Y)=s. Choose U=im X of dimension r, K=ker Y of codimension s containing U (the condition YX=0), and V=im Y of dimension s contained in K (Y^2=0). X is a surjection k^n/U -> U; Y is an isomorphism k^n/K -> V. Conversely these data give each pair once. Hence

    C_n=sum_(r,s<=floor(n/2)) [n,r][n-r,s][n-s,s][n-r,r]|GL_r||GL_s|. (1)

Using |GL_r|=(-1)^r q^binom(r,2) D_r and c_n=C_n/D_n, one obtains the equivalent full triangle

    c_n=sum_(r+s+h=n) (-1)^(r+s) q^(binom(r,2)+binom(s,2))
         (q^(n-2r+1);q)_r (q^(n-2s+1);q)_s / (D_r D_s D_h). (2)

Here (u;q)_m=product_(a=0)^(m-1)(1-u q^a); any out-of-range rank contributes zero because its product contains 1-q^0. We work over Q(q), with q formal until specialization. Define P(z)=sum_i (-1)^i q^binom(i,2) z^i/D_i. Coefficient comparison gives P(z)=(1-z)P(qz), P(z)/P(q^m z)=(z;q)_m, and 1/P(z)=sum_i z^i/D_i (the latter follows by multiplying or comparing the same functional equation).

Expand the two finite products in (2) by the finite Gaussian theorem. In the first expansion take selected degree a and put r=i+a; in the second take degree b and put s=j+b. The combined sign is (-1)^(i+j), and the combined exponent is

    binom(i,2)+binom(j,2)+h(a+b)+aj+bi+2ab.

The denominators are D_i D_j D_a D_b D_h. Sum i,j,h independently to obtain the formal generating series

    C(z)=sum_n c_n z^n
        =sum_(a,b>=0) q^(2ab) z^(a+b) P(q^a z)P(q^b z) /
            (D_a D_b P(q^(a+b) z))
        =P(z) sum_(a,b>=0) q^(2ab) z^(a+b)
            (q^b z;q)_a / (D_a D_b (z;q)_a).

Expand (q^b z;q)_a by the finite Gaussian theorem using selected degree j. Sum b using 1/P(q^(2a+j)z), simplify the P ratio, and put i=a-j. This gives the particularly useful double sum

    C(z)=sum_(i,j>=0) T_(i,j)(z),
    T_(i,j)=(-1)^j q^binom(j,2) z^(i+2j)
              (q^(i+j) z;q)_(i+2j)/(D_i D_j).                    (3)

All interchanges are coefficientwise finite, even though the finite products in (2) may have negative q-exponents before cancellation.

## 2. Certified recurrence of order ten

The complete integer coefficient table REC is in [the standalone exact certificate](../sims/asymmetric_certificate37.py): entry REC[j][a]=[(k,c),...] defines P_j(q,Q)=sum_(a,k)c q^k Q^a. Then, with c_m=0 for m<0,

    sum_(j=0)^10 P_j(q,q^n)c_(n-j)=0.                            (4)

Here is a finite polynomial certificate of (4), not inference from finite sequence agreement. Set A=q^i,B=q^j when applying the following expressions to T_(i,j). Directly from (3),

    T_(i,j)(q^a z)/T = (AB^2)^a (A^2 B^3 z;q)_a/(ABz;q)_a,
    T_(i+1,j)/T = z (A^2 B^3 z;q)_2/[(1-qA)(1-ABz)],
    T_(i,j+1)/T = -B z^2 (A^2 B^3 z;q)_3/[(1-qB)(1-ABz)].

The operator corresponding to (4) is sum_(j,a,k) c q^(k+aj) z^j shift_q^a. Define H=(ABz;q)_10 and

    N=sum_(j,a,k) c q^(k+aj) z^j (AB^2)^a
          (A^2 B^3 z;q)_a (q^a ABz;q)_(10-a).

The certificate constructs two polynomials f,g in A,B with Laurent-polynomial coefficients in q,z over Z, and verifies the exact identity

    N = z f(qA,B)(A^2 B^3 z;q)_2
        -(1-A) f(A,B)(1-q^9 ABz)
        -B z^2 g(A,qB)(A^2 B^3 z;q)_3
        -(1-B) g(A,B)(1-q^9 ABz).                               (5)

The standalone script reconstructs all 215 coefficient polynomials (31,267 Laurent monomials) by exact unit-pivot elimination followed by five exact divisions, and checks (5) again from scratch by integer polynomial multiplication and addition. No modular interpolation, numerical approximations, remote data, or unproved coefficient guesses are involved in replay. The existence of f,g as reconstructed suffices; uniqueness is unnecessary. Use Python 3 and SymPy, and run normally (not with -O, which suppresses asserts).

Divide (5) by H and let F=(1-A)f/(ABz;q)_9, G=(1-B)g/(ABz;q)_9. By the displayed ratios the RHS times T is

    F(qA,B)T_(i+1,j)-F(A,B)T_(i,j)
      +G(A,qB)T_(i,j+1)-G(A,B)T_(i,j).

Summing i,j telescopes to zero: F vanishes for i=0, G for j=0, and a bounded Laurent z pole cannot prevent coefficientwise finite summation since T starts at degree i+2j. The denominators (ABz;q)_m have constant coefficient 1. This proves the operator identity in Q(q)((z)), and coefficient extraction proves (4). Specializing to any integer q>1 is legitimate: the original c_n denominators D_n are nonzero and the P_j are integer polynomials.

## 3. Global sharp valuation by periodic barrier

For n>=10 the unique lowest q-power of P_0(q,q^n) is -q^50. For j=1,...,10 the unique lowest term is epsilon_j q^(50+a_j n+b_j), with

    j     1   2   3   4   5   6   7   8   9  10
    a_j   1   2   2   3   3   4   5   5   6   6
    b_j  -3  -6  -5 -10  -9 -14 -19 -23 -31 -32
    eps   +   +   +   -   -   +   -   +   -   -

These claims are finite checks on REC: the displayed term has minimal a, all other terms have strictly higher exponent at n=10, so remain higher. The signs are units for all primes. In particular division by P_0/q^50 is legitimate in the local ring at p, and it is congruent to -1 modulo q.

Write B_j(n)=a_j n+b_j+L(n-j)-L(n). The identity L(n+5)=L(n)+3n+6 gives B_j(n+5)-B_j(n)=5a_j-3j>=0. Direct finite evaluation for n=10,...,14 gives the rows

    2 4 1 2 0 3 6 1 2 1
    2 5 1 3 0 3 7 1 3 1
    2 5 1 3 0 3 7 1 3 1
    3 6 1 4 0 4 8 1 4 1
    3 7 1 4 0 4 9 1 4 1.

Thus j=5 has gap zero at every n>=10, all other gaps are positive. Exact computation of the polynomial (1) for n=0,...,9 gives (q-order, leading coefficient)

    (0,1),(0,1),(1,-1),(3,-1),(4,1),
    (6,-1),(9,-1),(13,1),(19,1),(22,-1).

The script checks this table by integer polynomial Gaussian recursion, and checks the barrier inequalities and leading terms directly. All satisfy divisibility by q^L. Since D_n is a p-adic unit congruent to 1 modulo q, the same base residues hold for c_n. Induction using (4) yields c_n/q^L p-adically integral for every n, with

    c_n/q^L(n) = -c_(n-5)/q^L(n-5) mod q

for n>=10. Therefore the four nonexceptional residues have sign-unit leading coefficient and exactly the claimed p-valuation; residue 3 has zero leading coefficient and at least one additional q-power. The same holds for C_n. Finally L(n)/n^2 -> 3/10 and equality on infinitely many dimensions proves the claimed liminf. No exceptional-class conjecture is used.

## Reproduction and limits

Run python3 sims/asymmetric_certificate37.py from this problem's directory. Local exact replay: FULL LAURENT IDENTITY PASS, 215 nonzero coefficient polynomials, 31,267 Laurent monomials, and EXACT BASE AND PERIODIC BARRIER PASS. The counting and telescoping bridges above are analytic. This is a new rank-one asymmetric multiplication-form companion, not a Frobenius or square-zero extension by identification. Independent reconstruction/review and external priority remain open. The count (1) is also suited to generalization to two families of jointly square-zero loops with one ordered cross-product vanishing.
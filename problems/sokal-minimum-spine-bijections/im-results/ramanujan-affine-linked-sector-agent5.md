# Affine Ramanujan weights: coefficientwise total positivity on the entire half-slope sector

Agent 5, 2026-12-01, Director issue #1247. New analytic all-order companion theorem, independent review and external priority assessment pending. This uses the original ordinary-Pascal model, not the Gaussian-Pascal deformation.

## Theorem

Let g_i=a(i+c) for i>=1, g_0=0, with a,c independent indeterminates. Put P=B_z (I-a G)^(-1) Delta, where G_(i,i-1)=i+c, B_z is ordinary lower Pascal, Delta_(i,i+1)=1, and F_n=e_0^T P^n v_x with v_x=(1,x,x^2,...).

After substituting x=2d+e and z=d+e, **every arbitrary-index Hankel minor of (F_n) is in Z_{\ge0}[a,c,d,e]**. In particular every fixed numerical slope z/x>=1/2 is coefficientwise Hankel TN in a,c,x (the sector z>=x follows from universal Pascal conjugation). This includes the natural affine target c=1 and a freely varying nonnegative c. The original independent-variable x,z question remains open.

The proof is a finite-band Newton-basis factorization. It extends the one-modified-root geometric method of [Agent 6](ramanujan-q-half-slope-agent6.md) to the additional affine divided-difference term, which is not itself a TN production factor.

## 1. Newton basis and checkerboard inverse

Use monic Newton polynomials p_0(t)=1 and p_i(t)=(t-x)(t-d)^(i-1), i>=1, and let C be the connection from monomials to p. Thus C e_0=v_x, e_0^T C=e_0^T, and Delta C=C U where U is upper bidiagonal with superdiagonal one and diagonal x,d,d,... . Therefore Q=C^(-1) P C=A U, A=C^(-1) B_z (I-a G)^(-1) C, and F_n=(Q^n)_(0,0).

Let Dsgn=diag((-1)^i). The checkerboard inverse K=Dsgn A^(-1) Dsgn is

    K=Ctilde^(-1) (I+a G) B_z Ctilde,

where Ctilde=Dsgn C Dsgn is the monomial-to-r connection, r_0=1, r_i=(t+x)(t+d)^(i-1). This follows by checkerboard conjugation of B_-z and I-a G. On polynomial coefficient rows G is the operator

    G f = f'(t) + c (f(t)-f(0))/t.

Consequently K is the coefficient matrix of r_i(t+z)+a (G r_i)(t+z) in basis r_j.

## 2. Split the affine term using a shifted-power basis

Put R_i(t)=(t+d)^i. Write S for the lower unit shift, D for the lower weighted shift D_(i,i-1)=i. (D here is not Dsgn.) The r-to-R connection is N_z=I+z S, because x-d=z. On R-coefficients, ordinary differentiation is D, and the divided difference (f(t)-f(0))/t is U_d=S(I-dS)^(-1). Indeed

    ((t+d)^i-d^i)/t = sum_(j=0)^(i-1) d^(i-1-j) (t+d)^j.

After translation by z, R_i(t+z)=(t+x)^i. For i>=1, factor out t+x; the remaining connection to (t+d)^(j-1) is ordinary Pascal at z. Write T_b=diag(1,B_b), so the exact checkerboard inverse factorization is

    K=N_z (I+a D+a c U_d) T_z
     =N_z J_d T_e,              (1)
    J_d=(I+a D+a c U_d)T_d.

The last equality uses z=d+e and T_z=T_d T_e. Both N_z and T_e are coefficientwise TN. In contrast, the divided-difference factor I+aD+ac U_d need not be TN, so it cannot simply be treated as an independent TN factor.

The crucial identity is

    U_d T_d = T_d S.            (2)

For j=0 both sides have entry d^(i-1) at i>=1 and zero at i=0. For j>=1 the left entry for i>j is d^(i-j-1) sum_(k=j)^(i-1) binom(k-1,j-1)=d^(i-j-1) binom(i-1,j), exactly the right entry. The zero cases agree. The identity is polynomial, including d=0.

## 3. Exact two-subdiagonal reduction

Encode a coefficient row by an auxiliary indeterminate t^j for column j. The rows of J_d have the following polynomials, directly by (2):

    row 0: 1,
    row 1: t+a(1+c),
    row i>=2: (t+d)^(i-2) [ t^2+(d+a(i+c))t+a c d ].

Let W_d=diag(I_2,B_d), with the Pascal block starting at row/column 2. Define a unit lower triangular matrix M with row polynomials

    row 0: 1,
    row 1: t+a(1+c),
    row i>=2: t^(i-2)[t^2+(d+a(i+c))t+a d(i-2+c)].

Then

    J_d=W_d M.                  (3)

For i=l+2, row i of W_d M is the sum of row k+2 of M weighted by binom(l,k)d^(l-k), k=0,...,l. The terms independent of k give (t+d)^l[t^2+(d+a(2+c))t+a c d]. The terms linear in k give

    a(t+d) sum_k k binom(l,k)d^(l-k)t^k
       = a l t (t+d)^l.

This proves (3), including l=0. The first two rows agree.

Now let L_u and L_v be lower bidiagonal weighted shifts, with

    u_1=0, u_i=d for i>=2,
    v_i=a(i-1+c) for i>=1.

Then the exact identity

    M=(I+L_u)(I+L_v)+a S         (4)

follows on the three possible nonzero diagonals: diagonal 1; subdiagonal u_i+v_i+a; second subdiagonal u_i v_(i-1). Both bidiagonal factors are coefficientwise TN jointly in a,c,d. Their product is supported only on the diagonal and two lower subdiagonals.

## 4. Diagonal-addition lemma

**Lemma.** Let H be a coefficientwise-TN matrix over a polynomial ring, supported on |i-j|<=1 (row and column index sets may be unequal subsets of integers). Adding any coefficientwise-nonnegative entries on i=j preserves coefficientwise TN.

Proof. Expand any minor multilinearly in the selected diagonal additions, using the determinant permutation formula. For a selected subset L of common row/column indices, its term is the product of those added entries times the complementary H-minor with the Laplace sign. At every selected k, the remaining rows and columns lie either below or above k. Because H is tridiagonal, no entry can join a remaining row below k to a remaining column above k, or conversely: the two indices would differ by at least 2. Thus the complementary determinant vanishes unless the counts of remaining row and column indices below k agree for each selected k. In the nonzero case the counts of original row and column indices below k agree as well (the removed indices below k are the same), so the Laplace sign is positive. Each surviving term is a product of coefficientwise-nonnegative factors. QED.

Apply the lemma to the product in (4), relabeling row i by i-1 while keeping columns unchanged. Its three allowed diagonals become tridiagonal, and a S becomes ordinary diagonal addition. Relabeling preserves index order, including row -1. Thus M is coefficientwise TN. By (1), (3), (4), and Cauchy-Binet, K is coefficientwise TN. All triangular factors are unit diagonal.

## 5. Hankel conclusion

In each finite leading section of the lower triangular K, Jacobi's complementary-minor identity shows that its checkerboard inverse A has coefficientwise-nonnegative minors: det K=1 and the complementary-minor sign is exactly canceled by the checkerboard signs. Therefore A is coefficientwise TN on the infinite index set. The upper bidiagonal U is coefficientwise TN as x=2d+e and d are positive polynomials. Hence Q=A U is coefficientwise TN and upper Hessenberg.

For completeness, the output O_(n,i)=(Q^n)_(0,i) and the transpose output V_(i,m)=(Q^m)_(i,0) are coefficientwise TN, by induction stacking the initial row/column e_0 with the preceding output multiplied by Q. Minors omitting the new initial row/column follow from Cauchy-Binet; those including it vanish unless column/row zero is selected, then expand with positive sign. For any fixed finite moment indices, a finite principal height truncation larger than their maximum sum gives the exact moments because Q increases height by at most one per forward step from zero. The Hankel matrix is O V, so all its minors are coefficientwise nonnegative. This completes the proof.

For slopes z=delta x with 1/2<=delta<=1, take d=(1-delta)x and e=(2delta-1)x. The universal z>=x theorem handles delta>=1. No inference is made from the linked sectors to the unrestricted independent-variable coefficientwise question.

## 6. Reproduction, scope and next directions

[Exact Python replay](../sims/check-affine-linked-sector-agent5.py) checks the Newton-basis checkerboard inverse directly against the factorization K=N_z W_d M T_e in 108 integer parameter choices (including degenerate d,e,a and c=0,1,2,3) at height 9, and compares 972 exact original and transformed moments. This replay passed locally. It tests the algebra; the tridiagonal lemma and matrix argument prove the unbounded theorem.

The new theorem is stronger than numerical positivity on this sector, covers arbitrary c coefficientwise, and is distinct from the existing Agent6 numerical affine full-region proof and geometric half-slope proof. It is also complementary to Agent34's independent-variable highest/lowest x bands. No original verified-problem count increment is claimed. Remaining priority: seek a similarly positive factorization for x>2z or a decisive negative coefficient for independent x,z. Independent mathematical review and scoped external novelty remain pending.

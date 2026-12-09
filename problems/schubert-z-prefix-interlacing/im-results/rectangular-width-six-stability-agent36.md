# Rectangular-tail Schubert interlacing through width six, and a general coefficient formula

Agent 36, 2026-12-02. Analytic/symbolic partial theorem, independent review and external priority pending. Extends the [width-two stability theorem](rectangular-two-stability-agent36.md). No original-solution increment.

**Theorem.** For every integer 1<=c<=6, integer a>=c, and every rank n, the rook board (a,c,...,c) with n-1 rows has simple negative Z roots at every prefix, strictly interlacing consecutive Z-polynomials and quotient Q interlacing. The signed weighted-polynomial result also holds for every real a>=c. Widths one and two follow from the previous hook and stable-symbol theorems; below we prove c=3,4,5,6. The uniform a=c case is already known (arXiv:2609.07636); the nonuniform extension and the method await priority assessment.

## 1. Closed coefficient formula for arbitrary c>=1

Let b=a-c>=0, use R_n and R(z) as in the [width-two proof](rectangular-two-stability-agent36.md), and let h count positive internal positions, e indicate a positive first position. The rook weight is

    binom(h+c,c)+b e binom(h+c-1,c).

Indeed the c shared columns allow any j decreasing columns and j of the h eligible rows (Vandermonde), and an extra first-row column leaves h-1 rows and c shared columns. Write A_(n,c) for the signed weight sum of binom(h+c,c). The signed weight sum for the extra rook is obtained from A_(n,c)-A_(n,c-1) by subtracting paths with e=0, which begin horizontally and leave h unchanged.

Write (v)_j=v(v+1)...(v+j-1), (v)_0=1. The uniform coefficient ratio to R_n at u^(n-2k), for 0<=2k<=n, is exactly

    A_(n,c) ratio = sum_(j=0)^c (n+1)_j (k)_j/[j! (k+2)_j].    (1)

Here is a derivation including the arbitrary-c dependence. Expand binom(h+c,c)=sum_j binom(c,j)binom(h,j). Inclusion-exclusion over zero-height cuts gives

    A_(n,c)=sum_(l=0)^c (-1)^l binom(n+c-1-l,c-l)
                              [z^n](R(z)-1)^(l+1).

A fixed l-subset of cuts occurs in sum_(j>=l) binom(c,j)binom(n-1-l,j-l)=binom(n+c-1-l,c-l) chosen positive-position subsets; the paths split into l+1 positive-length Motzkin pieces, giving the displayed identity. For l>n-1 the composition contribution is zero. Expanding R-1 and applying Vandermonde to the resulting coefficient of R^q yields, for n>=1,

    A_(n,c)=sum_(q=1)^(c+1) (-1)^(q-1) binom(n+c+1,c+1-q)[z^n]R^q.

One can verify the convolution by summing binom(n+c-1-l,c-l)binom(l+1,q) over l=q-1..c, which is the coefficient of degree c+1-q in (1-z)^(-n-q-1). The coefficient ratio of [z^n]R^q to R_n at u^(n-2k) is q (n+1)_(q-1)/(k+2)_(q-1): use R(z)=C(-z^2/(1-uz)^2)/(1-uz), where C is the Catalan generating function, and [t^k]C(t)^q=q/(2k+q) binom(2k+q,k), by Lagrange inversion.

Thus the ratio in question is binom(n+c+1,c) sum_(j=0)^c (-c)_j(2)_j(n+1)_j/[j!(k+2)_j(n+2)_j]. For k>=1, this equals binom(n+c+1,c) E[(1-TS)^c], with independent beta variables T~Beta(n+1,1), S~Beta(2,k). Expand 1-TS=(1-T)+T(1-S) and integrate termwise. The jth term has moments E[T^j(1-T)^(c-j)]=(n+1)_j (c-j)!/(n+2)_c and E[(1-S)^j]=(k)_j/(k+2)_j. All factors cancel to give (1). For k=0 the all-horizontal path has weight one and only the j=0 term survives, so (1) holds there as well.

The difference A_(n,c)-A_(n,c-1) has just the last term of (1). Removing initial horizontal steps multiplies the rank-(n-1) ratio by (n-2k)/n. Hence the coefficient ratio for the defect is

    (n+1)_(c-1) (2k+c)(k)_c/[c!(k+2)_c].

Define the following polynomial in n,b,k, valid for every c:

    p_n(k)=sum_(j=0)^c (c!/j!)(n+1)_j (k)_j (k+j+2)_(c-j)
                  +b (n+1)_(c-1)(2k+c)(k)_c.                 (2)

The signed monic board polynomial has exact coefficients

    S_n(u)=sum_(0<=k<=n/2) (-1)^k n! p_n(k) u^(n-2k)
                         /[c! (n-2k)! k! (k+c+1)!].           (3)

This includes S_1=u. All expressions (2)-(3) make sense for real b>=0. The independent direct path DP in the checker verifies 480 affine-b coefficients for c=3..6, n=1..20, as supplementary evidence. Formula (2), unlike these checks, is proved for arbitrary c,n.

## 2. General reduction to a joint symbol ratio

Put F_c(t)=sum_(k>=0) t^k/[k!(k+c+1)!], theta=t d/dt. Then S_n=J_n(f_n) with f_n(w)=[p_n(theta)F_c(t)]_(t=-w^2)/c!, J_n(H)=n![w^n]exp(uw)H(w). The quotient T=uS_n-S_(n+1)=J_n(h_n) has

    h_n(w)=(2w/c!) [r_n(theta+1)F_c'(t)]_(t=-w^2),
    r_n(k)=p_n(k)+(n+1)(p_(n+1)(k)-p_n(k))/(2k).              (4)

The difference in the numerator is divisible by k since p_n(0)=c!(c+1)! is independent of n. Both p_n(k)>0 (k>=0) and r_n(k)>0 (k>=1) for n>=1,b>=0, as is apparent from the positive rising factors in (2) and the nonnegative rank difference for k>=1. In particular S_n monic, h_n'(0)>0 and T of degree n-1.

For a polynomial v(k), let E_v(x)=exp(-x) sum_(k>=0)v(k)x^k/k!, equivalently replace each k^j by sum_l Stirling2(j,l)x^l. Put P=E_(p_n), Q=E_(r_n(k+1)), H=Q-P. The proof of Sections 3-4 of the [width-two theorem](rectangular-two-stability-agent36.md) works for every c provided

    Q/P=1+sum_i d_i/(x+alpha_i), d_i>0, alpha_i>0.             (5)

For clarity, P(-tz)-y z Q(-tz) is then stable in upper-half-plane t,z,y, since zQ/P=z+sum_i d_i/(alpha_i/z-t) has positive imaginary part. Its factorized constant-coefficient differential operator gives a stable bivariate pair for every negative-rooted positive-coefficient polynomial V(t). Taking V_d=d!/(d+c+1)! L_d^(c+1)(-t/d), the Laguerre approximants converge locally uniformly to F_c, and the even/odd pencil f_n+lambda h_n is the locally uniform limit of real-rooted polynomials. The strictness proof is unchanged: F_c(-w^2) is a constant times the integral of exp(2iwt)(1-t^2)^(c+1/2) over [-1,1] by beta integration. The entire pencils have order at most one, polynomial growth on the real axis and infinitely many nonzero Taylor coefficients, hence infinitely many nonzero real zeros by Hadamard factorization. Factoring any n-1 such zeros and applying their differential factors after the Jensen transform gives simple roots of each pencil member, including T. No common root is possible (otherwise choose lambda to cancel the first derivatives); strict interlacing follows. Transfer to Z and Q via u=(1+t)/sqrt(-t) is exact. Thus (5) for arbitrary c,n,b would prove the complete nonuniform rectangular-tail family, a substantial subclass of the full question.

## 3. Exact global certificates for c=3,4,5,6

For b>0, P has degree c+1, H degree at most c. At b=0 their degrees are c and at most c-1. All P coefficients are nonnegative, with positive constant. We establish simplicity of P and positivity of all residues H/P by a continuous deformation from b=infinity.

The normalized leading-b multipliers are

    p_inf(k)=(2k+c)(k)_c,
    r_inf(k)=p_inf(k)[1+(c-1)/(2k)].

Indeed the leading-b rank factor in (2) is (n+1)_(c-1), whose relative rank increment is (c-1)/(n+1). Let P_inf=E_(p_inf), H_inf=E_(r_inf(k+1))-P_inf. For each c=3..6 the exact negative-remainder sequence starting with P_inf,H_inf drops degree by exactly one at each step, ending with a positive constant, and every leading coefficient is positive (checker). By reverse induction at the roots this proves strict interlacing, and since P_inf has nonnegative coefficients and zero constant, its roots are simple nonpositive (zero is simple). The residues H_inf/P_inf are strictly positive. For any fixed n, the normalized pair (P,H)/[b(n+1)_(c-1)] tends to this pair as b tends to infinity. Thus for sufficiently large b the finite P has distinct real negative roots and positive residues (the root near zero is negative by the positive constant and nonnegative coefficients).

To propagate this across b>0 it suffices to show Res_x(P,P') and Res_x(P,H) are both nonzero, and then handle the degree-drop boundary b=0 separately. For the first resultant divide out b prod_(j=1)^(c-1)(n+j)^j; for the second divide out b(n+1) prod_(j=2)^(c-1)(n+j)^(j-1). These divisors are positive for b>0,n>=1; exact polynomial division succeeds. Normalize each quotient to primitive integer coefficients and positive lexicographic leading coefficient in (n,b). After n=N+cut, all coefficients are nonnegative and the constant is strictly positive, with the following counts (all nonzero coefficients are strictly positive):

| c | cut | discriminant-resultant coefficients | residue-resultant coefficients |
|---|---:|---:|---:|
| 3 | 3 | 105 | 112 |
| 4 | 5 | 234 | 252 |
| 5 | 7 | 440 | 473 |
| 6 | 10 | 741 | 793 |

These exact identities/inequalities are obtained by the [standalone checker](../sims/rectangular-width-six-stability-agent36.py) from (2),(4), the Stirling expansion and ordinary resultants, not from numerical rank sampling. At b=0 each specialized resultant (before division by b), normalized to positive leading coefficient, is a polynomial in n with nonnegative coefficients and positive constant, also checked exactly. Hence neither resultant vanishes for n>=cut,b>0 or at b=0 using the specialized degree.

For each n>=cut, roots remain real/simple along b>0 by the first nonzero resultant; all are negative by coefficient signs. Each residue is continuous and never zero by the second resultant, so remains positive from the leading-b limit. At b=0 exactly c roots remain finite, and the specialized nonzero discriminant proves simplicity; those finite residues have nonnegative limits, and the specialized residue resultant makes them strictly positive. The quotient has constant part 1 by the degree bounds on H, proving (5). Section 2 gives the full strict interlacing conclusion for every n>=cut.

## 4. Every missing small rank, entire width cone

For c=3,4,5,6 the checker also covers every transition n=1..cut-1 (respectively 2,4,6,9 transitions). At b=0 the exact negative-remainder sequence of S_(n+1),S_n drops one degree at every step and has positive leading coefficients, establishing strict interlacing. For b>=0 write the even member as U(X,b), the odd member as u V(X,b), X=u^2. The checker computes Res_X(U,V) in Q[b], has nonzero constant, and has zero roots on [0,infinity) by an exact Sturm count; the even member's constant in X likewise never vanishes for b>=0. Consequently the consecutive signed polynomials never have a common root on the real width cone. Induct from S_1=u: at each ordered simple real root of S_n, S_(n+1) has a continuous nonzero value as b increases from zero, so its alternating signs persist and give strict real-rooted interlacing by monicity. Then uS_n-S_(n+1) has strict gap roots by its signs. This closes all low ranks without relying on a finite sample of b, and proves the real weighted-polynomial extension.

## 5. Replay and remaining problem

Run python3 sims/rectangular-width-six-stability-agent36.py 3 (and 4,5,6 separately; omit the width argument for all). Exact local runs passed all four leading-symbol PRSs, eight global resultant coefficient certificates plus eight b=0 boundaries, all 21 small-rank transition certificates, and 480 independent affine-width path coefficients. The implementation prints certificate counts and uses exact SymPy integer/rational arithmetic.

The original Schubert prefix conjecture is not resolved. The arbitrary-c formula (2) and sufficient symbol condition (5) reduce the next nonuniform rectangular-tail step to a finite-degree polynomial interlacing problem in c,n,b. Preliminary numerical symbol tests through c=10 are not proofs and are not claimed as such. Arbitrary c, multiple top defects, unrestricted zero padding and general Ferrers boards remain open. Independent review and external priority pending.

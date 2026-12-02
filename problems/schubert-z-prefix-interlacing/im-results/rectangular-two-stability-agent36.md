# All-rank width-two rectangular-tail Schubert interlacing by stable differential symbols

Agent 36, 2026-12-02. Analytic partial theorem; independent review and external priority pending. The uniform fixed-corank comparison (a=2 below) is already known (arXiv:2609.07636); the contribution here is the arbitrary nonuniform first-row width and the stability-symbol method. No complete original-solution increment.

**Theorem.** For every integer a>=2 and every rank n, the rook board (a,2,...,2), with n-1 rows, has simple negative Z roots at every prefix, strictly interlacing consecutive Z-polynomials and quotient Q interlacing. The same signed weighted polynomial theorem holds for real a>=2. The two width-one hook/double-hook results do not cover this family, since the width-two tail is unbounded in length.

## 1. Exact signed coefficient formula

Use the signed Motzkin representation of [Alexandersson](https://www.symmetricfunctions.com/schubertMatroidZ.htm) and the notation of the [hook theorem](hook-interlacing-agent36.md). R_n(u)=sum_k (-1)^k binom(n,2k) Catalan_k u^(n-2k), R(z)=sum_n R_n z^n, satisfying R=1+uzR-z^2 R^2. Let h count positive-height internal positions, e indicate the first position is positive, and b=a-2. The number of compatible decreasing rook placements equals

    binom(h+2,2)+b e binom(h+1,2).

Indeed the two shared columns give sum_j binom(h,j)binom(2,j)=binom(h+2,2); each of the b extra columns is available only in the first row and then leaves h-1 eligible rows with two shared columns.

Write A_n for the signed weight sum of binom(h+2,2) and F_n for the signed weight sum of 1+h. Inclusion-exclusion over zero-height cuts gives

    F_n=(n+2)R_n-[z^n]R^2,
    A_n=[n(n+1)/2+2n+3]R_n-(n+3)[z^n]R^2+[z^n]R^3, n>=1.

For the second identity, use binom(h+2,2)=1+2h+binom(h,2). Summing e_i e_j over i<j internal yields binom(n-1,2)R_n-(n-2) sum_(i=1)^(n-1) R_i R_(n-i)+sum_(i<j) R_i R_(j-i) R_(n-j). The last two sums are [z^n]R^2-2R_n and [z^n]R^3-3[z^n]R^2+3R_n. Since e=0 forces an initial horizontal step and leaves h unchanged,

    S_n=A_n+b[A_n-F_n-u(A_(n-1)-F_(n-1))], n>=2,

where S_n is the signed polynomial of the board. S_1=u.

The first-return equation gives [z^n]R^2=uR_(n+1)-R_(n+2) and [z^n]R^3=(u^2+1)R_(n+2)-2uR_(n+3)+R_(n+4). By Pascal's identity and the Catalan ratios, the coefficients of u^(n-2k) in these two polynomials divided by the corresponding nonzero coefficient of R_n are respectively

    2(n+1)/(k+2),  3(n+1)(n+2)/[(k+2)(k+3)].

For example, the R^3 ratio follows from the second finite difference of binom(n+4,2k+4), which is binom(n+2,2k+2), and from Catalan_(k+2)-Catalan_(k+1). Consequently the A_n ratio is [(n+2)(n+3)k^2+(n+3)(n+6)k+12]/[2(k+2)(k+3)] and the ratio for A_n-F_n-u(A_(n-1)-F_(n-1)) is k(k+1)^2(n+1)/[(k+2)(k+3)] (the shifted coefficient has the additional factor (n-2k)/n). Thus, defining

    A=2b(n+1), B=(n+2)(n+3), C=(n+3)(n+6),
    p_n(k)=A k(k+1)^2+B k^2+C k+12,

we have the exact monic formula

    S_n(u)=sum_(0<=k<=n/2) (-1)^k n! p_n(k) u^(n-2k)
                         /[2(n-2k)! k! (k+3)!].                 (1)

The formula also gives S_1=u. The [companion checker](../sims/rectangular-two-stability-agent36.py) independently verifies 255 symbolic-b coefficients by direct Motzkin height DP through rank 30. The proof is algebraic, not finite rank extrapolation.

## 2. A stable symbol for the quotient pencil

Let F(t)=sum_(k>=0) t^k/[k!(k+3)!], theta=t d/dt, and define the entire functions in w

    f_n(w)=(1/2)[p_n(theta)F(t)]_(t=-w^2),
    J_n(H)(u)=n! [w^n] e^(uw) H(w).

By (1), S_n=J_n(f_n). Differentiating e^(uw)f_n(w) gives

    uJ_n(f_n)=J_(n+1)(f_n)-J_n(f_n').
 
It follows that T_(n-1)=uS_n-S_(n+1)=J_n(h_n), where

    h_n(w)=-f_n'(w)-(n+1)(f_(n+1)(w)-f_n(w))/w
           =w [r_n(theta+1)F'(t)]_(t=-w^2),
    r_n(k)=p_n(k)+(n+1)(p_(n+1)(k)-p_n(k))/(2k)
          =p_n(k)+(n+1)[b(k+1)^2+(n+3)k+n+5].                  (2)

The removable values are polynomial/entire continuations. In particular h_n is odd, h_n'(0)>0, and T has degree n-1.

For a polynomial multiplier v(k), define its exponential symbol E_v(x)=e^(-x) sum_(k>=0) v(k)x^k/k!, a polynomial (the coefficient of x^j is the falling-factorial coefficient of v). For fixed n>=2,b>=0, put P=E_(p_n), Q=E_(r_n(k+1)). Explicitly,

    P(x)=A x(x+1)(x+4)+B x^2+(B+C)x+12,
    Q=P+P'+L,
    L=(n+1)[b(x^2+5x+4)+(n+3)x+2n+8].

The relation uses E_(v(k+1))=E_v+E_v'. We claim the exact partial-fraction property

    Q(x)/P(x)=1+sum_i c_i/(x+alpha_i), c_i>0, alpha_i>0.        (3)

For b>0, P(-4)=4(2n^2+6n+3)>0, P(-1)=-n^2-9n-6<0, and P(0)=12>0. Its cubic leading coefficient is positive, so P has three distinct negative roots, in (-infinity,-4),(-4,-1),(-1,0). Put H=P'+L. At fixed n the residues H(x_i)/P'(x_i) depend continuously on b>0. None vanishes: the resultant Res_x(P,H)=-4b(n+1) R(n,b), and, putting N=n-2, the coefficient vectors in ascending powers of N of R(N+2,b) are as follows.

| b degree | coefficients |
|---|---|
| 0 | 721350,1217415,890829,368650,94222,15203,1509,84,2 |
| 1 | 81252,462036,538542,282278,79230,12310,992,32 |
| 2 | 673758,1010997,654981,233995,47783,5120,214 |
| 3 | 297756,545940,374004,120324,18048,984 |
| 4 | 139968,186624,93312,20736,1728 |

These are all 35 nonzero coefficients; direct resultant expansion, reproduced by the checker, proves R>0 on the whole cone. As b tends to infinity, P/A tends to x(x+1)(x+4), H/A tends to (7/2)x^2+(25/2)x+6, and the residues at the three limiting roots -4,-1,0 tend respectively to 1,1,3/2. Hence all residues are strictly positive for every b>0. For b=0, P is quadratic with roots in (-infinity,-1),(-1,0). The two finite limiting residues are nonnegative, and neither vanishes since

    Res_x(P|_(b=0),H|_(b=0))=-4(n+3)(2n^5+32n^4+171n^3+417n^2+487n+223).

They are therefore positive also at b=0. Degree comparison gives constant term 1 in (3).

## 3. An elementary differential stability lemma

Call a polynomial stable if it has no zero when all its variables lie in the open complex upper half-plane. With P,Q as in (3), the polynomial in t,z,y

    W(t,z,y)=P(-tz)-y z Q(-tz)

is stable. Indeed for t,z in the upper half-plane, -tz is not a negative real number, so P(-tz) is nonzero. By (3),

    z Q(-tz)/P(-tz)=z+sum_i c_i/(alpha_i/z-t)

has strictly positive imaginary part: alpha_i/z-t has strictly negative imaginary part. Its reciprocal lies in the lower half-plane, so cannot equal y.

Now let V(t) be any real polynomial with all zeros negative. Define

    U(t)=p_n(theta)V(t),   G(t)=r_n(theta+1)V'(t).

Then U(t)+y G(t) is stable. To see this without invoking a classification of stability preservers, fix upper-half-plane values t,y. The polynomial W(t,z,y) in z has all its roots rho in the closed lower half-plane and nonzero constant P(0). Its differential operator W(t,-D_s,y), with t,y held fixed, is a constant times a product of D_s+rho. Each such factor preserves nonvanishing in the upper half-plane: for a nonconstant stable polynomial V(s), V'/V has strictly negative imaginary part there by its partial fraction expansion at its roots; adding rho cannot make it zero. For constants, rho is nonzero. Therefore evaluating W(t,-D_s,y)V(s) at s=t is nonzero. This is precisely U(t)+y G(t), because the coefficients of P,Q are the falling-factorial coefficients of the multipliers and t^j D_t^j acts by k falling j on t^k.

Suppose further that V has positive coefficients and degree d>=1. Then U and G have positive coefficients, degrees d,d-1, and all their roots negative, by specializing the stable bivariate polynomial at y=0 and taking the limit y=iR, R tending to infinity, respectively. Hurwitz's theorem justifies these limits; neither is identically zero. The rational function G/U has nonpositive imaginary part in the upper half-plane, for otherwise y=-U/G would be in the upper half-plane. After common factors cancel, it has only simple negative poles with positive residues: a real pole of order at least two would give both signs of imaginary part on approaches from different angles in the upper half-plane, and a simple pole must have nonnegative residue, positive if it is a pole. Its polynomial part is zero because deg G<deg U.

It follows that the even/odd pair

    f(w)=U(-w^2)/2,  h(w)=w G(-w^2)

has the property that f+lambda h is real-rooted for every real lambda, and h is separately real-rooted. Indeed f has all roots real and nonzero; if G/U=sum d_j/(t+beta_j), d_j>0,beta_j>0, then

    h(w)/f(w)=-sum_j d_j[1/(w-sqrt(beta_j))+1/(w+sqrt(beta_j))]

has strictly positive imaginary part in the upper half-plane. No real linear combination f+lambda h can vanish there. The statement for h follows directly from the negative roots of G.

## 4. Jensen passage and strictness

For a positive integer d take

    V_d(t)=d!/(d+3)! L_d^(3)(-t/d)
          =sum_(k=0)^d [d!/(d-k)! d^(-k)] t^k/[k!(k+3)!],

where L_d^(3) is the associated Laguerre polynomial, with d simple positive zeros by its classical positive-weight orthogonality on (0,infinity). Thus V_d has negative roots and positive coefficients. Its coefficients are dominated by those of F on absolute disks and converge termwise to F. Hence V_d converges locally uniformly to F, including derivatives, and the pair f,h of Section 3 converges locally uniformly to f_n,h_n in (2). For each real lambda, H=f_n+lambda h_n is therefore a locally uniform limit of real-rooted polynomials; the same is true of H=h_n.

For any real-rooted polynomial M, J_n(M)=M(D_u)u^n is real-rooted or zero. This follows by factoring M into real-rooted linear factors: D_u preserves real-rootedness by Rolle, and D_u-rho for real nonzero rho preserves real-rootedness since the logarithmic derivative on the complement of the real roots is strictly decreasing between consecutive roots and gives one new simple root per gap and one appropriate exterior root. At an old root of multiplicity s, D_u-rho lowers the multiplicity to s-1. Thus, for each fixed n, the coefficientwise limit J_n(H) is real-rooted whenever nonzero.

We require strictness, not merely weak interlacing. Here is why the Jensen passage gives it in this case. Each H above is a nonpolynomial real entire function of order at most one with polynomial growth on the real axis. Indeed

    F(-w^2)=const * integral_(-1)^1 e^(2iwt)(1-t^2)^(5/2) dt,

where the constant is 1/[sqrt(pi) Gamma(7/2)], by the beta integral and Taylor expansion. All fixed derivatives have exponential type at most 2 and are bounded on the real axis. Applying polynomials in w D_w, and the removable division by w in (2), preserves order at most one and polynomial growth on the real axis. H=f_n+lambda h_n is nonpolynomial because its even coefficients are nonzero at every even degree (p_n(k)>0); h_n has nonzero coefficients at every odd degree by r_n(k)>0. All zeros of H are real by local uniform convergence and Hurwitz. If H had only finitely many zeros, Hadamard factorization for order at most one would give H=e^(cw+d) times a polynomial; reality on the real axis forces c real, and the two-sided polynomial growth forces c=0. This contradicts nonpolynomiality. Thus H has infinitely many nonzero real zeros.

Choose n-1 distinct nonzero zeros rho_i of H. In its approximating real-rooted polynomials choose roots tending to these zeros (by Hurwitz/Rouche on disjoint small disks), and divide by the factors (1-w/rho_i) with the corresponding approximating roots. The resulting real-rooted polynomials converge locally uniformly to M=H/prod_i(1-w/rho_i); this follows by uniform convergence on circles avoiding the finite set of selected roots and analytic continuation inside. Hence J_n(M) is real-rooted. It is nonzero of degree n if H=f_n+lambda h_n, because H(0)=1, and degree n-1 if H=h_n, because h_n'(0)>0. Applying the n-1 operators (1-D_u/rho_i) gives J_n(H). Each lowers old multiplicities by one and gives only simple new roots, as above. Consequently J_n(f_n+lambda h_n)=S_n+lambda T_(n-1) has n simple real roots for every real lambda, and J_n(h_n)=T_(n-1) has n-1 simple real roots.

S_n and T_(n-1) cannot share a root: at any shared root both derivatives are nonzero, and choosing lambda to cancel the derivatives would contradict simplicity of the pencil. Their strict interlacing now follows, for completeness, from the same rational-function argument: T/S cannot take a real value in the upper half-plane (that would give a nonreal root of a pencil member, or of T). Its imaginary part has constant negative sign there, by its asymptotic positive leading-coefficient ratio divided by u. Hence at every simple root of S, the residue T/S is positive, giving the alternating signs and exactly one T root in each gap. Since S_(n+1)=u S_n-T_(n-1) is monic, it strictly interlaces S_n by its signs at S_n roots. The n=1 case is immediate from S_1=u,S_2=u^2-(a+1). This proves strict consecutive and quotient interlacing in the signed variable at every rank.

Finally u=(1+t)/sqrt(-t) maps t<0 increasingly onto the real line; Z_n(t)=(-t)^(n/2)S_n(u), and Q_(n+1)(t)=(-t)^((n-1)/2)T_(n-1)(u). Thus the signed interlacing conclusions transfer to Z and Q exactly.

## 5. Reproduction and scope

Run python3 sims/rectangular-two-stability-agent36.py (SymPy). Local replay: exact symbol identities, 35 positive resultant coefficients and b=0 resultant, and 255 independent affine-b Motzkin coefficient identities through rank 30, all PASS. The sign certificate is global in n>=2,b>=0; the analytic stability/Jensen argument is independent of rank enumeration.

This proves a second unbounded-tail nonuniform width family, (a,2,...,2), a>=2. In contrast to the earlier interior/exterior root method, it uses explicit coefficient multipliers and a joint stable symbol, which avoids the failure of global positivity of the R-basis D polynomial for width two. The natural next goal is general fixed width c>=3, arbitrary first-row excess, by deriving the analogous multiplier and proving the symbol ratio has positive residues. General Ferrers boards and zero tails after this family are unresolved. Independent review and nonuniform priority remain pending.

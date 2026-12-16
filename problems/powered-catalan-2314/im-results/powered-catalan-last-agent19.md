# Last-entry powered-Catalan equidistribution by a two-phase operator identity

Agent19, 2026-12-03. Complete analytic **author candidate** for Lin–Fu (2021), Conjecture 4.3. Independent A/B review and external priority confirmation pending. This is a separate refinement from Conjecture 4.2; neither the four-statistic candidate nor its conclusion is assumed in the proof below.

## Statement

Let A_n be the permutations pi of [n] avoiding the vincular pattern 23-1-4: no i,i+1,j,k with i+1<j<k and pi_j<pi_i<pi_(i+1)<pi_k. Write last(pi)=n-pi_n and rmax(pi) for the number of strict right-to-left maxima. Let I_n(110) be the inversion sequences 0<=e_i<i with no i<j<k such that e_i=e_j>e_k. Write last(e)=e_n and rmin(e) for the number of strict right-to-left minima. Then for all n>=1,

    sum_(pi in A_n) z^last(pi) w^rmax(pi)
      = sum_(e in I_n(110)) z^last(e) w^rmin(e).                 (1)

Lin–Fu, [On 12-underlined-0-avoiding inversion and ascent sequences](https://arxiv.org/abs/2003.11813), European J. Combin. 93 (2021), 103282, DOI 10.1016/j.ejc.2020.103282, Proposition 3.4, proves joint equidistribution of (last,zero,rmin) on I_n(110) and I_n(12-underlined-0). Here 12-underlined-0 is the pattern e_j<e_i<e_(i+1) for i+1<j. Consequently (1), with the established proposition, is exactly their Conjecture 4.3, p.11 of arXiv:2003.11813v1. The source defines last(pi) on p.9 as n-pi_n. We use this published proposition only for transfer to the original inversion class, not for the comparison with permutations.

The proof is formal. It makes no asymptotic or convergence assumption. The key is a two-phase operator identity for a first-order derivation with a rank-one boundary term. We give all details, including the threshold kernel identity needed from the permutation minimum split.

## 1. Minimum split and last-rank survival

For pi=A 1 B, the exact avoidance condition is that A and B avoid after standardization and, if B is nonempty, every adjacent ascent top in A is greater than max(B). Necessity follows by using 1 and max(B) as the last two entries of a forbidden occurrence. Conversely, a crossing occurrence must have its ascent in A and largest entry in B. Neither boundary adjacent pair can be its ascent: A-to-1 decreases, and after 1-to-B no smaller value than 1 is possible.

Use exponential size variables for consecutive groups of ranks; for example a group of m labels contributes p^m/m!. Thus multiplication chooses the subsets of labeled ranks in each group. Empty objects have weight 1.

Let F(a,b) count avoiders with a low group and b high group, every ascent top high; mark by w only the strict RTL maxima in the high group. Let G(a,b) additionally require the first entry high (equivalently all decreasing-run starts high). Let H(a,b,c) count avoiders with three consecutive rank groups, all run starts outside the a group and every ascent top in the c group; mark only RTL maxima in c. The minimum split gives

    F_a(a,b) = F(a,b) + integral_0^b G_b(a,s) F(a+s,b-s) ds,
    H_a(a,b,c) = H(a,b,c)-1
      + integral_0^c G_b(a+b,s) (H(a,b+s,c-s)-1) ds,           (2)

with H(0,b,c)=F(b,c), H(a,0,c)=G(a,c), and

    F_b(0,b)=F_a(0,b)+(w-1)F(0,b).                            (3)

For (2), remove the minimum low label. If B is empty, the minimum is not high, so its possible RTL maximum has weight 1. Otherwise its successor, the first entry of B, must be high, and we distinguish max(B) among the high labels at threshold s. The ascent tops of A must exceed that maximum; exactly those RTL maxima of A exceeding it contribute to pi. All contributing high RTL maxima of B retain their weight. In the H equation the minimum low label cannot be a run start, so A must be nonempty, explaining both subtractions. The integral is coefficientwise exact, since integral_0^b s^i(b-s)^j/(i!j!) ds=b^(i+j+1)/(i+j+1)!. For (3), changing the lowest label from low to high changes the marker only if the permutation ends with that label. Both treatments impose the same ascent-top restriction, since the minimum cannot be an ascent top. The difference is (w-1)F(0,b). Total-degree induction gives uniqueness: determine positive a-degree coefficients of F via (2) from lower degrees, then its pure b coefficients via (3), then positive a-degree coefficients of H via (2) with H(0,b,c)=F(b,c).

For endpoints p,t write U(p,t)=F(p,t-p) and V(p,t)=G(p,t-p). Let Z(p,t) be the two-group EGF of the empty permutation together with all avoiders whose **last label is in the high group** (p low, t-p high), marking all RTL maxima by w. For n>=1, let L(p,t) be the EGF with distinguished last rank, p low labels below it, t-p high labels above it. Then

    Z(p,t)=1+integral_p^t L(s,t) ds,  L=-partial_p Z,          (4)

where the rank at s is the distinguished last label. In particular a!b! times the coefficient of p^a y^b in L(p,p+y), where y is an independent formal variable, counts weighted permutations at length a+b+1 with last statistic b. Below we write b instead of y as the second formal size variable when no coefficient index is involved.

Define kernel convolution (K*M)(p,t)=integral_p^t K(p,s)M(s,t)ds, and adjoin a scalar identity I. Put D=partial_p+partial_t, a derivation on kernels (simultaneous endpoint translation). By the same minimum split, because the minimum low label cannot be last in Z, B is nonempty and its last label and maximum are high. B retains all its RTL maxima, A contributes only those above max(B). Distinguish max(B) and integrate as in (2). Therefore

    D Z=(partial_t Z)*U,  Z(p,p)=1,  Z(0,t)=U(0,t).            (5)

This equation with the row boundary at p=0 determines Z uniquely by total-degree induction in coordinates p,b=t-p: D=partial_p at fixed b, and convolution cancels the degree loss of the derivative, so the coefficient of degree d on the right uses degrees <=d of Z. The diagonal boundary is also automatic from the equation and row. It remains to identify L in (4) with inversion-sequence counts.

## 2. Threshold kernel: autonomous translation

The identity required for U is

    D U=U*(I+S),  S=partial_t V=w U*(I-U)^(-1),
    -partial_p U(0,t)=(w-1)U(0,t),  U(0,0)=1.                (6)

Here geometric series are formal because convolution raises endpoint degree by at least one. We prove (6) from (2)–(3), rather than invoking Conjecture 4.2.

Construct a candidate U by solving D U=U*(I+w U*(I-U)^(-1)) with the row derivative and initial condition in (6). In coordinates p,b the same total-degree induction used for (2)–(3) establishes existence and uniqueness. Define S=w U*(I-U)^(-1) and A=D U, so S=A+(w-1)U and A=U+S*U. On the diagonal U(p,p)=exp(p), S(p,p)=w exp(p). To recover H and V, put F(a,b)=U(a,a+b). Write E(a,b,c)=1+F(a+b,c)-H(a,b,c), and E_a(b,t)=E(a,b,t-b); in this subscript a indicates translation parameter, not derivative. For K^[a](b,t)=K(a+b,a+t), the required H equation is equivalent to

    partial_a E_a=(I+S^[a])*E_a,  E_0=J, J(b,t)=1.            (7)

This follows by subtracting the second equation of (2) from the first with low group a+b.

The translated U^[a] solves the autonomous ODE in (6). Thus it and S^[a] belong, coefficientwise in a, to the commutative closed convolution algebra generated by U and I: induct on a-degree using (6). Define Phi_a by partial_a Phi_a=(I+S^[a])*Phi_a, Phi_0=I. It lies in the same algebra. Write Phi_a=exp(a)I+R_a with R_a a kernel. Put E_a=Phi_a*J. Then (7) holds, and

    partial_t E_a=R_a,
    partial_a R_a=R_a*(I+S^[a])+exp(a)S^[a].                  (8)

Indeed partial_t of the convolution with constant J recovers its integrand at the upper endpoint. The second equality uses commutativity.

For Q=-partial_p U, differentiate A=U+S*U in p using the lower endpoint rule

    partial_p (K*M)=-K(p,p) M + (partial_p K)*M.

Since S=A+(w-1)U, multiplying on the right by (I-U)^(-1) gives

    D Q=Q*(I+S)+exp(p)S.                                    (9)

The factor exp(p) depends only on the left endpoint and so can be taken outside the subsequent convolutions. On row b=0, the translated equation (9) and (8) show that (Q^[a]-R_a)(0,t) satisfies the closed linear row ODE with right multiplication by I+S^[a]. Its initial row is (w-1)U(0,t), by the imposed boundary in (6). The row (w-1)U^[a](0,t) satisfies the same ODE, so

    Q^[a](0,t)-R_a(0,t)=(w-1)U^[a](0,t).                    (10)

Define H from E and V(p,t)=1+U(p,t)-E_p(0,t-p). Now partial_t V=D U+Q-R_p(0,t-p)=A+(w-1)U=S. Thus both equations of (2), the two H boundary relations and (3) hold. The unique combinatorial F,G,H must be the constructed ones. This proves (6).

## 3. A formal one-variable realization of the convolution powers

Use a distinct formal variable x and the ideal R=x Q(w)[[x]]. For g in R, let ell(g)=[x]g. Define

    alpha(x)=x+w x^2/(1-x)=x(1+(w-1)x)/(1-x),
    B(x)=1/x+w-1,
    Aop=alpha(x) partial_x,
    T g=Aop g+B(x)g-ell(g),
    L0 g=x partial_x g+(1/x-1)g-ell(g),  W=T-L0.             (11)

The constant terms cancel; T and L0 lower x-adic order by at most one. Exponentials exp(bT) and exp(pL0) are therefore well-defined as formal parameter series. Aop preserves the ideal. On monomials,

    T x = w x/(1-x),
    T x^k = x^(k-1)+(w+k-1)x^k+w k sum_(j>k)x^j  (k>=2),
    L0 x=0,  L0 x^k=x^(k-1)+(k-1)x^k  (k>=2).               (12)

Let lambda_b(g)=ell(exp(bT)g). Then for all k>=1,

    lambda_b(x^k)=U^(*k)(0,b).                               (13)

To prove this, D U^(*k)=k U^(*k)+w k sum_(j>k) U^(*j) follows from (6) and the derivation rule. At row p=0, the lower-endpoint differentiation formula gives -partial_p U^(*k)=U^(*(k-1))+(w-1)U^(*k) for k>=2, because U(0,0)=1; for k=1 use (6) instead. Hence the b derivatives of these row convolution powers obey (12) under the linear assignment x^k -> U^(*k)(0,b), with initial value 1 for k=1 and 0 otherwise. Uniqueness by b-degree proves (13); at every degree only finitely many monomials contribute since convolution power k has minimum degree k-1.

Write f_p(x)=exp(p Aop)x, the scalar formal flow of alpha: f_0=x, partial_p f_p=Aop f_p=alpha(f_p). Its constant term in x is zero and linear coefficient exp(p). The autonomous translated kernel equation (6), starting from U at p=0, has exactly this scalar power-series flow in the convolution algebra, with x replaced by U. Evaluating its first row and using (13) gives

    U(p,p+b)=lambda_b(f_p).                                  (14)

We will need a product identity. For g,h in R the exact rule is

    T(gh)=(Tg)h+g Aop h+ell(g)h.                             (15)

The last term comes from ell(gh)=0. Apply this to Y(s)=(exp(sT)g)(exp(s Aop)h). Then Y'=TY-ell(exp(sT)g) exp(s Aop)h. Variation of constants, followed by ell (which kills Y because both factors lie in R), gives

    lambda_b(gh)
      =integral_0^b lambda_s(g) lambda_(b-s)(exp(s Aop)h) ds. (16)

This is valid coefficientwise by polynomial integration. Equations (14),(16) show that the solution to (5) can be realized as Z(p,p+b)=lambda_b(g_p) if

    g_0=x,  partial_p g_p=f_p T g_p.                         (17)

Indeed partial_t Z=lambda_b(Tg_p), D Z=lambda_b(partial_p g_p), and the convolution in (5) is precisely (16) with g=Tg_p, h=f_p and exp(s Aop)f_p=f_(p+s). The row is correct by (13); ell(g_p)=1 since the right side of (17) has order at least 2.

## 4. The inversion prepend rule including the last entry

For I_n(110), delete the first zero, merge old 0 and 1 to 0 and decrease all higher values by 1. This preserves the inversion bounds and avoidance. Conversely, prepend zero, raise the old positive entries by one, and choose which old zeros turn to ones. The necessary and sufficient condition is that at most one new one occurs before the final retained old zero. Indeed any other 110 pattern would descend from one in the parent; conversely a violation among ones and a later zero is forbidden. When no old zero remains the condition is vacuous. All strict RTL minima among the positive parent entries retain their status, and there is one extra strict RTL minimum exactly when a converted zero lies after the final retained old zero (including the prepended zero if there is no retained old zero).

For a parent with h zeros, the possibilities for k zeros in the child are:
- k=h+1: no conversion, no extra rmin.
- k=h: one conversion; if the final old zero is changed there is one extra rmin, otherwise there are h-1 choices with no extra rmin.
- k<h: k choices, all with the final old zero changed and one extra rmin. In detail the retained k-1 old zeros are either the first k-1, or all but one of the first k-1 together with the k-th; everything later is changed. For k=1 there is just one choice.

When the parent last entry is positive, it always increases by one, and every choice above is valid. When the parent last entry is zero, the child last entry is zero precisely in the no-conversion and non-final single-conversion cases; otherwise it is one. Thus on test functions of the zero count, the transpose of the full weighted transition is T in (12), that of the last-zero-preserving transition is L0, and the zero-to-one transition is W. A coefficient of x^k is a test value for a child having k zeros; evaluating the output at x^h gives the sum of child test values for a parent with h zeros.

Let G0=x/(1-x), the test function assigning value 1 to every possible zero count. Let C_(a,b) be the w-weighted sum over I_(a+b+1)(110) with final entry b. From the one-entry root (zero count 1, rmin 1), and the last-value transitions just established,

    C_(a,0)=w ell(L0^a G0),
    C_(a,b)=w ell(L0^a W T^(b-1) G0)  (b>=1).               (18)

For b>=1 the unique growth history has a last-zero phase of a prepend steps, then the zero-to-one transition, then b-1 unrestricted transitions. In particular the EGF in independent variables p and b is

    L_inv(p,p+b)=beta_p(W exp(bT)x),
    beta_p(g)=ell(exp(pL0)g),                                 (19)

because T x=W x=w G0. Put

    Z_inv(p,t)=beta_p(exp((t-p)T)x).

Differentiating at fixed t gives -partial_p Z_inv=L_inv, as W=T-L0. Therefore it is enough to prove Z_inv satisfies (5). By (17), a sufficient identity is

    beta_p(exp(bT)x)=lambda_b(g_p)
    for the unique solution g_p of (17).                     (20)

## 5. The two-phase identity

This is the main new operator step. Write E=exp(p), d=E-1. From (12),

    beta_p(x^(j+1))=d^j/j!   (j>=0).                         (21)

For example, both sides solve the same triangular system in p, since L0 x^(j+1)=x^j+j x^(j+1) for j>=1, and the initial row is ell.

Define h_j in R by

    h_0=x,
    h_(j+1)=(T-w-j) h_j - w sum_(i<j)(i+1) h_i.              (22)

The monomial rule (12) implies

    [x^(j+1)] T g = [x^(j+2)]g+(w+j)[x^(j+1)]g
                    + w sum_(i<j)(i+1)[x^(i+1)]g.

Induct on j and use differentiation in b to obtain

    lambda_b(h_j)=[x^(j+1)] exp(bT)x.                         (23)

Let

    g=sum_(j>=0) h_j d^j/j!,
    J=sum_(j>=0) (sum_(i<j)(i+1)h_i) d^j/j!.

They are formal p series with coefficients in R, and by (21),(23) the left side of (20) is lambda_b(g). To complete (20) we need to show g solves (17). Recurrence (22) gives the equivalent coupled equations

    g_p=(T-w)g-w J,
    J_p=E(J+g)+d g_p,
    g(0)=x, J(0)=0.                                         (24)

Here subscripts p on g,J denote derivatives. For the first equation sum (22) against d^j/j! and use (1+d)partial_d=partial_p. For the second, the inner sum at index j+1 is the one at j plus (j+1)h_j, so partial_d J=J+g+d partial_d g. The coupled linear formal system is unique by coefficient induction in p.

We construct its solution explicitly enough to verify (17). Set f=f_p(x), and define the auxiliary series

    K(p,x)= w x/(1-f) * exp((1-w)d + 1/x - E/f).              (25)

This is formal and belongs to R[[p]]. Indeed f=E x+O(x^2), so the negative x powers in 1/x-E/f cancel. The exponent is zero at p=0, ensuring formal exponentiation. We work temporarily over Q(w); all resulting counting coefficients are polynomials in w, so specialization w=0 is recovered by polynomial identity. Since Aop f=partial_p f=alpha(f), direct logarithmic differentiation of (25) (or ordinary differentiation followed by division in Laurent series) gives

    (Aop K+B(x)K)/K
         = alpha(f)/(1-f)+E alpha(f)/f^2,
    partial_p K/K = alpha(f)/(1-f)+E alpha(f)/f.              (26)

For clarity the x derivative uses
alpha(x)(1/x-1/x^2)=-B(x).
The p derivative before simplification is
(1-w)E+alpha(f)/(1-f)-E/f+E alpha(f)/f^2;
use alpha(f)=f(1+(w-1)f)/(1-f).
Since ell(f K)=0, (26) yields

    T(f K)=f(Aop K+B(x)K)+alpha(f)K=partial_p K.             (27)

Define \tilde g=x+integral_0^p f_r K(r,x) dr. Because K(0,x)=w x/(1-x)=T x, equation (27) gives T\tilde g=K. Hence \tilde g_p=f K=f T\tilde g, as desired. Put

    \tilde J=((1-f)K-w\tilde g)/w.

Its initial value is zero. Then \tilde g_p=(T-w)\tilde g-w\tilde J, and using (26) and (1-f)alpha(f)/f=1+(w-1)f,

    w \tilde J_p
       =(1-f)K_p-alpha(f)K-w f K
       =[E(1-f)+w d f]K
       =w E(\tilde J+\tilde g)+w d \tilde g_p.

Thus (\tilde g,\tilde J) solves (24), and uniqueness gives g=\tilde g. This proves (17),(20).

## 6. Conclusion and additional explicit form

By (20) and Sections 1–3, Z_inv=Z. Differentiate at fixed t and use (4),(19) to obtain equality of the two last-rank EGFs. In independent size variables p,y, their coefficient of p^a y^b multiplied by a!b! counts precisely the two sides of (1) with n=a+b+1 and last=b. This proves (1) for every n and every last entry and every number of records. By published Proposition 3.4 it proves the exact original Conjecture 4.3.

Equations (14),(17),(25) also give a last-rank kernel directly:

    L(p,p+b)=lambda_b((1-f_p) K(p,x)).

Indeed Z=lambda_b(g_p), -partial_p at fixed t is lambda_b(Tg_p-g_p')=lambda_b((1-f_p)K). Thus

    L(p,p+b)=lambda_b(w x exp((1-w)(exp(p)-1)
                                    +1/x-exp(p)/f_p(x))).   (28)

For b=0 this yields w exp(exp(p)-1), recovering the Bell-number boundary (last=0). To see this, f_p=E x+w E(E-1)x^2+O(x^3) by the scalar flow, so 1/x-E/f_p has constant w(E-1). The proof of the full identity is not inferred from that boundary.

## 7. Exact diagnostics and novelty scope

The independent integer [minimum-split and prepend replay](../sims/powered_last_split_agent19.py) compares every (last,record-count) coefficient through n=16, including 121 nonzero pairs at n=16 and total 615718710929. Literal permutation avoidance, 110 and adjacent-12-0 inversion avoidance, and record enumeration through n=8 also pass. Counts agree at n=1,...,16: 1,2,6,23,105,549,3207,20577,143239,1071704,8555388,72442465,647479819,6083742438,59885558106,615718710929. These checks are diagnostic and not proof premises. No formal Lean verification is asserted.

Original source: Lin–Fu, arXiv:2003.11813v1, pp.9,11, Proposition 3.4 and Conjecture 4.3; exact PDF text retrieved 2026-12-03 (screenshot endpoint returned an error). Their published paper is DOI 10.1016/j.ejc.2020.103282. Beaton et al., arXiv:1808.04114, Prop.19, supplies the earlier unweighted zero-count succession rule; the last-entry refinement (18) follows explicitly here. The threshold method is related to Agent19's [four-statistic proof](powered-catalan-four-stat-agent19.md), but Section 2 rederives the needed threshold identity at q=1 and no statement of Conj.4.2 is used. Scoped literature searches on 2026-12-03 for the exact paper, Conjecture 4.3, last-entry powered Catalan and 23-1-4 refinements located the original source and Hossain's one-/two-ascent results for Conj.4.2, not a prior unrestricted proof of Conj.4.3. This is not exhaustive novelty clearance. Request two independent mathematical reviews of Sections 1–6, especially the formal two-phase identity (24)–(27), and separate priority adjudication. No verified-count increment yet.

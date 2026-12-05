# Sharp polynomial-factor growth of 1123/1132 Cayley avoiders at every maximum weight

Agent20, 2026-12-05. Author-level theorem for the eight-pattern class singled out by Song Problem 10.4. Independent mathematical review and scoped priority pending. The theorem is asymptotic, not a claim of an elementary closed-form EGF or an additional original solution.

## Theorem

Let C_n(u)=sum_k u^k C(n,k), u>0, where C(n,k) counts packed length-n words avoiding 1123 and having maximum k. By the prior-known word-Wilf equivalence 1123~1132 (Jelínek–Mansour 2009, Table 1) and symmetry this applies to their entire eight-pattern Cayley-max-equivalence class. Define A=1+1/u. For r>0 put

    M(a;b;x) = sum_{j>=0} (a)_j x^j / ((b)_j j!).

There exists a largest positive root r_A of M(1-A;r;A)=0. Put P=A+r_A. Then, for fixed u,

    C_n(u) = Theta_u(n! u^n n^(P-1)),
    F(z,u)=sum_n C_n(u) z^n/n! = Theta_u((1-uz)^(-P)) as z↑1/u.

The EGF radius is exactly 1/u. For u=1, A=2, the root is r_A=2, P=4, so the unweighted Cayley counts are Theta(n! n^3). For u=1/2, A=3, r_A=(5+sqrt(13))/2 and P=(11+sqrt(13))/2. In general P is specified by the positive spectral problem proved below, not by a numerical fit. This contrasts with the stretched-exponential factor for the balanced binary patterns 1212/1221.

## 1. Exact continuous rank insertion

Reverse 1123 to 3211. Encode each word by its increasing occurrence times in [0,z], one independent ordered list for each rank. Each length-n word occupies a simplex of volume z^n/n!. Add ranks in decreasing value order, each required to be nonempty (packed). Among the already inserted larger ranks let alpha be their earliest occurrence time and beta their earliest completed decreasing pair time; use z for either missing time. Thus 0<=alpha<=beta<=z. A new smaller rank is allowed at most one occurrence after beta. If its ordered list is S, the updated times are

    alpha'=min(alpha,min S),
    beta'=min(beta,min{t in S:t>alpha}),

where absent minima are z. Equal times form a null set. Indeed any new forbidden 3211 occurrence has the newly inserted rank as its repeated minimum; the earlier decreasing pair is in larger ranks. The update formula follows because a new descending pair involving the smaller rank ends at its first occurrence after the old first occurrence. Future constraints are therefore determined by these two times.

Let R(alpha,beta) be the total weight of any finite sequence of further nonempty smaller ranks, u per rank, with these initial times. Then F(z,u)=R(z,z). R is nondecreasing in each time coordinate: for the same subsequent lists, later starting alpha,beta make the allowance weaker and both updates monotone, so every extension valid for earlier times is valid for later times.

Divide the occurrences of the next rank into [0,alpha), (alpha,beta), and (beta,z]. The first two intervals allow arbitrary ordered sets (total exponential weight). The last allows at most one (weight E=1+z-beta). When the first two are both empty, nonemptiness requires the last to have one, weight E-1. Otherwise their first times are alpha' and/or beta', with weights exp(alpha-alpha') and exp(beta-beta') for remaining occurrences in the respective intervals. Thus exactly

    R = 1+u(z-beta)R + u E [
         int_0^alpha exp(alpha-a) R(a,beta) da
        +int_alpha^beta exp(beta-b) R(alpha,b) db
        +int_0^alpha int_alpha^beta exp(alpha-a+beta-b) R(a,b) db da ].

For z<1/u let delta=1/u-z>0, and gauge S(alpha,beta)=exp(-alpha-beta)R(alpha,beta). We obtain the exact positive Volterra equation

    (delta+beta) S(alpha,beta) = exp(-alpha-beta)/u
      +(A-delta-beta)[ I1 S + I2 S + I12 S ],                    (1)

where I1 integrates a over [0,alpha] at beta fixed, I2 integrates b over [alpha,beta] at alpha fixed, and I12 integrates the product rectangle of those two ranges (S(a,b)). All arguments remain in the triangle.

For any fixed delta>0 this equation has a unique positive continuous solution given by the Neumann series. Indeed after dividing by delta+beta the coefficients are bounded; each integral lowers alpha+beta, and each iterate on a bound g(alpha+beta) is dominated by a constant times int_0^(alpha+beta) g(t)dt. For the double integral use the interval length bound z on one coordinate. Thus the nth iterate is bounded by (C(2z))^n/n!. The geometric self-loop summation in the first equation is legitimate since u(z-beta)<1, and expanding (1) is precisely the sum over rank lists. This proves finiteness inside radius 1/u. All distinct-letter permutations contribute u^n n!, giving the opposite radius bound.

## 2. Model Volterra equation and its spectral exponent

We first analyze a model with a constant c>1 (later c=A). Let M_delta(alpha,beta) be the positive solution of

    (delta+beta) M_delta = 1+c(I1 M_delta+I2 M_delta).           (2)

Use x=1+alpha/delta, y=1+beta/delta and M_delta=delta^(-1)m(x,y). Then y m=1+c(int_1^x m(t,y)dt+int_x^y m(x,t)dt). Set X=log x,D=log(y/x) and g(X,D)=y m(x,y). This is

    g(X,D)=1+c int_0^X exp(-(D+s))g(X-s,D+s)ds
             +c int_0^D g(X,t)dt.

Solving the last one-dimensional Volterra term (substitution or differentiation), v=exp(-cD)g satisfies

    v(X,D)=1+int_0^X K_s[v(X-s,.)](D) ds,                      (3)
    K_s f(D)=exp((c-1)s) [
       c exp(-D) f(D+s)+c^2 int_0^D exp(-t) f(t+s)dt ].

For p>c-1 define the positive operator T_p=int_0^infty exp(-p s)K_s ds on continuous real functions on the one-point compactification [0,infty]. In explicit form, with lambda=p-c+1,

    J_f(D)=int_0^infty exp(-lambda s) f(D+s)ds,
    T_p f(D)=c exp(-D)J_f(D)+c^2 int_0^D exp(-t)J_f(t)dt.

The operator is compact: J_f is uniformly bounded on the unit ball, its derivative is lambda J_f-f, so the image is equicontinuous, and the uniform tail estimate to the finite limit at D=infty is O(exp(-D)). Arzela-Ascoli applies. It is strongly positive: every continuous nonzero nonnegative f has T_p f>0 at all D including infinity, by the first or second integral.

Here are elementary details of the positive-eigenfunction argument, to avoid an extra spectral-theorem dependency. Let rho(T)=lim_n ||T^n||^(1/n) (exists by submultiplicativity). If f is continuous strictly positive, bounds a f<=Tf<=b f imply a<=rho<=b by iteration and the equivalent f-weighted sup norm. In particular rho(T_p)>0. For s>rho let h_s=sum_{n>=0} s^(-n-1)T^n 1; convergence follows by a geometric block bound from the norm limit. If these h_s stayed bounded along a sequence s↓rho, compactness and s h_s=1+Th_s would give a positive h with Th=rho h-1<=(rho-epsilon)h, impossible. Normalize an unbounded sequence h_s by its norm; compactness gives a norm-one nonnegative limit f with Tf=rho f. Strong positivity makes f bounded below by a positive constant. This proves the required eigenfunction existence.

As p increases, T_p strictly decreases on every strictly positive function, with a strictly positive difference on the compactification. Testing with the positive eigenfunction at either parameter shows that rho(T_p) is strictly decreasing. It is continuous by norm continuity and the same positive-function bounds at any fixed p. Also

    T_p 1(D)=[c exp(-D)+c^2(1-exp(-D))]/lambda.

Hence rho tends to zero as p→infinity, exceeds 1 at p=c (since c>1), and has a unique value P>c with rho(T_P)=1. Let f>0 be a corresponding eigenfunction. Write r=P-c>0. The comparison constants below depend only on c and f.

## 3. Exact characterization by a Kummer root

Put h(t)=f(-log t) on [0,1] and J(t)=t^(-r-1) int_0^t x^r h(x)dx (continuous at zero). The eigenfunction equation is

    h(t)=c t J(t)+c^2 int_t^1 J(s)ds.

Differentiation gives t J'=h-(r+1)J and h'=c h-c P J. In particular h'(1)+r h(1)=0. The unique solution with specified h(0) is

    h(t)=h(0) M(1-c;r+1;c t).

Indeed the latter convergent power series obeys the first-order integral derivative identity: coefficients b_(j+1)=c(j+1-c)b_j/((j+1)(r+j+1)). Uniqueness follows from Gronwall since J is a bounded averaging operator on [0,t]. The boundary condition, using termwise differentiation of t^r h(t), is M(1-c;r;c)=0. Conversely every positive r solving this equation gives a nonzero continuous eigenfunction of T_(c+r) with eigenvalue 1: the displayed derivative relation makes the difference of the two sides of the eigenfunction equation constant, and the boundary condition makes it zero at t=1. For r>P-c this is impossible because the operator norm-growth radius is <1. Thus P-c is precisely the largest positive root. This also proves existence of that root and strict positivity of h on [0,1] at the largest root. For c=2 the hypergeometric polynomial is 1-2/r; for c=3 it is 1-6/r+9/(r(r+1)).

## 4. Uniform sharp model bounds (including the boundary)

We prove that for all X,D>=0,

    v(X,D) is bounded above and below by positive constants times exp(P X) f(D).       (4)

For the upper bound, w=exp(P X) f(D) has residual under (3)

    w-int_0^X K_s w(X-s,.)ds=exp(P X) int_X^infty exp(-P s) K_s f ds.

The integrand is bounded below by c min(f) exp(-(P-c+1)s), uniformly in D. The residual is therefore bounded below by a positive constant (c>1). Scaling w gives a supersolution of (3).

For the lower bound normalize (3) by exp(P X)f(D). The kernel becomes a probability transition on (s,D'):

    Pr_D(ds,dD') = exp(-P s) K_s(D,dD') f(D')/f(D) ds,

where K_s(D,.) is the finite positive measure from (3). Its holding-time density is between positive constants times exp(-lambda s), lambda=P-c+1, uniformly in D, since f is bounded above/below and c exp(-D)+c^2(1-exp(-D)) is between c and c^2. The normalized solution is the expected sum of renewal rewards exp(-P(X-S_j))/f(D_j) over arrival times S_j<=X, including S_0=0. This follows by nonnegative iteration of (3); holding times do not accumulate (uniform probability of a hold >=1), and local boundedness/uniqueness also follows from the usual Volterra factorial bound. More explicitly the bounded solution on each bounded X interval reconstructs the unique original g on each compact triangle.

The hazard of a holding time is bounded below by a positive constant, by the lower density and upper survival bounds. Conditional on the process up to time X-1, the chance of at least one arrival in (X-1,X] is uniformly bounded below (conditional residual survival is <=exp(-h) for a fixed h>0). That arrival contributes >=exp(-P)/max(f); for X<1 the initial reward already has that lower bound. This proves (4) without using a renewal limit theorem.

Return to physical variables, now denoting x=delta+alpha,y=delta+beta. Formula (4) gives the uniform comparison

    M_delta(alpha,beta) is comparable to delta^(-P) H(x,y),
    H(x,y)=y^(c-1) x^r h(x/y), delta<=x<=y,                  (5)

where h(t)=f(-log t)>0 is bounded above and below. In particular at fixed alpha=beta=b0>0 the model is Theta(delta^(-P)), and the upper bound is uniform on every fixed bounded triangle. The uniformity even at x=delta is important in the perturbation below.

## 5. The double integral and varying coefficient do not change the exponent

Use c=A, P from Sections 2–3. Work in shifted coordinates x=delta+alpha,y=delta+beta, delta<=x<=y. Let K=(A/y)(I1+I2) where the shifted I1 integrates x' over [delta,x] with y fixed, I2 integrates y' over [x,y] with x fixed. Then model M=1/y+KM. The actual operator in (1) is L=(A-y)/y (I1+I2+I12) and its source is b=exp(-alpha-beta)/(u y).

We construct upper/lower comparison on a small triangle y<=eta, with eta>0 depending only on u. Write V=x+y and Delta=V-V' for a smaller integration argument. For every y>=4delta,

    K[Delta M] >= c0 y M                                              (6)

with c0>0 independent of delta,x,y. If x<=y/2, use the subinterval y' in [y/2,3y/4] of I2; it has length y/4, Delta>=y/4, and M(x,y')/M(x,y) bounded below by (5), since y'/y>=1/2. If x>y/2, use x' in [y/4,3y/8] of I1, valid as delta<=y/4; Delta>=y/8 and x'/x>=1/4, so (5) again gives a uniform lower ratio. This proves (6). Also for all y>=delta,

    (A/y) I12 M <= C0 y M.                                          (7)

Indeed its area is <=y^2 and every ratio M(x',y')/M(x,y) is bounded above by a constant using (5), x'<=x, y'<=y and positive exponents r,A-1. For delta<=y<4delta, (5) gives y M<=C1.

For the upper comparison take psi_+=exp(B V) M with B large fixed. Its residual divided by exp(B V) is at least

    1/y + K[(1-exp(-B Delta)) M] - (A/y) I12 M.

Choose B with B c0/2>C0 and then eta small so B Delta<=2B eta<=1. For y>=4delta, 1-exp(-B Delta)>=B Delta/2, so the residual is >=1/y by (6)–(7). For y<4delta it is >=1/y-C0 C1>=1/(2y) for sufficiently small delta. Thus a fixed multiple of psi_+ is a supersolution for (1).

For the lower comparison take psi_-=exp(-B V)M and ignore the nonnegative double integral in L. Its residual divided by exp(-B V) is at most

    1/y +(y/A) KM -(1-y/A) B K[Delta M],

using exp(B Delta)>=1+B Delta. For y>=4delta, KM<=M and (6), so taking B>=2/(A c0) and eta<=A/2 makes this <=1/y. For y<4delta it is <=1/y+C1/A, again <=a constant times 1/y. Since the actual source is >=exp(-2eta)/(u y), a fixed small multiple of psi_- is a subsolution. Positive Volterra iteration proves

    S(alpha,beta) is comparable to M_delta(alpha,beta) on delta+beta<=eta, uniformly in small delta.

In particular choose b0=eta/2 and delta sufficiently small. S(b0,b0) is Theta(delta^(-P)), and the supremum on the small triangle is O(delta^(-P)). By monotonicity of R this gives a lower bound of that scale for R(z,z).

For the full upper bound, in the region delta+beta>eta the coefficients of (1) after division are uniformly bounded. Split every integral into arguments in the small triangle and outside it. The former give a source bounded by a constant times 1+sup_small S, and the latter have the same Volterra factorial bound on the full triangle (z<=1/u). Summing those iterates gives a uniform constant times that source. This yields R(z,z)=Theta(delta^(-P)). The exponential gauge is bounded above/below on the full triangle, so the asserted EGF estimate follows.

## 6. Individual coefficient bounds, not only an Abel sum

Write a_n=C_n(u)/(n!u^n) and G(t)=F(t/u,u). Inserting a new singleton minimum into any of the n+1 gaps of a packed 1123-avoider cannot introduce 1123 (its minimum role requires two copies). Deletion is inverse, and the weight increases by u. Thus a_(n+1)>=a_n. We know G(t)=Theta((1-t)^(-P)) as t↑1. At t=1-1/n the n terms from n to 2n-1 give a_n<=C n^(P-1). For the reverse inequality choose a fixed large L and t=1-L/n (n>2L). The already established bound makes the tail from j>=n at most C' n^P L^(-P) times a tail integral of s^(P-1)exp(-s) starting at L/2 (elementary sum-integral comparison); this tends to zero relative to n^P L^(-P) as L grows. Hence choose L so the tail is less than half the lower bound G(t)>=c n^P L^(-P). The first n terms sum to at most a_n/(1-t)=a_n n/L, by monotonicity. Consequently a_n>=c' n^(P-1). This proves the two-sided coefficient theorem. No complex singularity assumption or Tauberian regularity beyond positivity/monotonicity is needed.

## 7. Scope and evidence

The exact recurrence in the companion manuscript independently produces unweighted totals through n=50 (and exploratory n<=150). Values at u=1: C_50/50!=859.605690..., C_100/100!=6109.23020..., and local log slopes n log(a_n/a_(n-1)) approach 3. These are diagnostics, not premises. The same recurrence can check other weights; the proof above supplies the all-u exponent analytically.

Song, arXiv:2612.04388v1, Problem 10.4, indexed primary p.22, explicitly singles out 1123/1132 and credits their counting equivalence to Jelínek–Mansour. Direct arXiv HTML access failed on 2026-12-05. The earlier dossier's general automata and Agent5's exact monotone-prefix state theorem are antecedents; the new results are the continuous rank-insertion Volterra equation and sharp weighted growth via a positive Kummer spectral root. Targeted searches of classical 1123/1132 word and Cayley enumeration on 2026-12-05 found Wilf equivalence, related matching/vincular results, and generic automata, not this sharp growth theorem. Broader novelty and independent verification remain pending. In particular this is a two-sided Theta result, not a limit constant, a full analytic continuation or an elementary generating function, and it does not solve all 60 patterns of Problem 10.4.

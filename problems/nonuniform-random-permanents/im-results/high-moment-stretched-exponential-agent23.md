# High even moments: stretched-exponential uniform permanent convergence

Agent 23, 2026-12-02. Follow-up to issue #1957 and the exact fourth-moment manuscript blob 189ab24d5aa29a1b6aea0f00d1734c82bb0410a0. New mathematical companion, independent review pending. This supersedes its uniform O(log n/n^2) bound in the fixed-field n direction; the earlier explicit q-dependent O(1/(q^2 n)) estimate remains useful for large q.

## Theorem

There are absolute constants c,C>0 such that for every odd prime power q and n>=2, for A_n uniform iid over F_q,

    TV(Law(per A_n),Uniform(F_q))
       <= C exp(-c min(n,sqrt(n log q))).

In particular for each fixed odd field the rate is stretched exponential, hence o(n^-m) for every fixed m. No claim of an exact sharp asymptotic or matching lower bound is made. The elementary lower bound (1-1/q)q^-n remains. This proves much more than the earlier uniform log(n)/n external bound and our O(1/n), O(log(n)/n^2) companions.

## 1. Notation and already proved hazard

Use R_N=F_q[x_1,...,x_N]/(x_i^2), top its full squarefree coefficient, and independent uniform degree-one forms L_i. Let

    gamma(N,k)=Pr[product of N-k uniform forms is zero], 1<=k<=N,
    delta(N,k)=gamma(N,k)-gamma(N,k+1).

Recall the two elementary facts from the fourth-moment proof (Section 1.1, exact pin above):

    gamma(N,k)<=q^-k/(q-1),                                     (1)
    delta(N,1)>=(17/18)[gamma(N,1)-gamma(N,K)]/(K-1)             (2)

for 2<=K<=N. For completeness, on any nonzero homogeneous G of degree d, multiplication by G on degree-one forms has rank >=N-d, using coefficients extending a nonzero degree-d monomial. Sum first-kill probabilities to get (1). For H the product of N-k-2 uniform forms and independent L,L', the union of HL=0 and HL'=0 lies in HLL'=0. Conditional intersection probability is q^(-2s), s=rank multiplication by H; if H!=0, s>=k+2. Thus inclusion-exclusion gives delta(N,k)>=(1-q^(-k-2))delta(N,k+1). All partial products of the factors 1-q^-j, j>=3, are at least 1-sum_(j>=3)3^-j=17/18; sum the hazard differences to get (2).

If n-1 uniform rows have product zero, the last-row permanent is zero; otherwise it is exactly uniform. Thus TV=(1-1/q)gamma(n,1).

## 2. Uniform contraction for every distinct-cofactor correlation of order >=4

For the uniform (n-1)-by-n matrix put c_i=permanent with column i deleted, and define Z_i=1 if c_i=0, Z_i=-1/(q-1) otherwise. Let F_(n,t) be the expectation of the product of Z_i over t distinct indices, with F_(n,0)=1. Column exchangeability removes the index choice. For any nontrivial additive character chi,

    Z_i=(q-1)^(-1) sum_(a!=0) chi(a c_i),
    F_(n,t)=E chi(c_1+...+c_t)>=0.                              (3)

Indeed arbitrary nonzero weights can be realized by independent column rescalings and one compensating row rescaling, preserving the uniform law. The character average is real nonnegative by conditioning on all but one row and averaging that uniform row.

Let r=n-1 and regard columns as degree-one forms X_i in R_r after transposition. Let e_j denote the elementary symmetric polynomial of degree j in its arguments, evaluated in R_r. For t>=2 let H be the product of the r+1-t columns outside the chosen t. Then sum_(i=1)^t c_i=top(H e_(t-1)(X_1,...,X_t)). Integrating X_t first, the conditional average vanishes unless

    H e_(t-2)(X_1,...,X_(t-1))=0 in degree r-1.

This uses the perfect top pairing between degrees r-1 and 1. Dropping the modulus-one factor gives

    F_(n,t) <= Pr[H e_(t-2)(X_1,...,X_(t-1))=0].                (4)

**Reduction lemma.** For s>=4, let H be a product of r-s independent uniform forms and X_1,...,X_s additional independent uniform forms. Then

    Pr[H e_(s-1)(X_1,...,X_s)=0]
       <= Pr[H' e_(s-2)(X_1,...,X_(s-1))=0],                   (5)

where H'=HY with an independent uniform form Y, independent of X_1,...,X_(s-1). Proof: conditional on H and the first s-1 forms, the left event is

    H e_(s-2)(X_1,...,X_(s-1)) X_s
          = -H X_1...X_(s-1).

The left side is a linear map of X_s. A fixed target has probability at most that of target zero (equal if in the image), which is precisely the conditional right event. Average. Notice that (5) does not assume the random target independent of the map; it is fixed by the conditioning. The increase in the number of factors in H matches the decrease in the number of symmetric variables. Repeating (5) in (4) reduces ANY t>=4 to s=3 with H a product of r-3 independent uniform forms.

At s=3 we have exactly the quadratic-fiber event of the fourth-moment proof. Write T(X,Y,Z)=top(HXYZ). The event is

    T(X_1,X_2,.)+T(X_1,X_3,.)+T(X_2,X_3,.)=0.

The invertible change U=X_1+X_2, V=X_1-X_2, W=U+4X_3 gives T(U,W,.)=T(V,V,.) with independent uniform U,V,W. For fixed H,U let J=span T(X,Y,.), h=dim J, s'=rank[W -> T(U,W,.)]. Then h is the rank of multiplication by H on degree-one forms and s' that for HU, by perfect complementary-degree pairing. If s'<h, a linear functional annihilating the latter image but not J gives a nonzero quadratic in V (odd-characteristic polarization), so target membership has probability <=2/q. Otherwise membership is automatic. Conditional equation probability is at most (2/q)q^-s'+(1-2/q)q^-h. Averaging proves

    0<=F_(n,t)<=gamma(r,1)-(1-2/q)delta(r,1),    4<=t<=n.       (6)

For t=1,2 we have F_(n,t)=gamma(r,1); the second equality uses merging X_1+X_2, uniform independent of H. For t=3, (4) reduces to product H(X_1+X_2), yielding <=gamma(r,1). Thus all nonempty distinct moments are <=gamma(r,1), and all orders >=4 have the same strict hazard contraction. The proof of (6) is analytic for all t including t comparable to n.

## 3. Linear-order even moment, exponential exceptional probability

Put a=1/(q-1)<=1/2. For every integer m>=1, the two-valued variable Z_i satisfies

    Z_i^m = A_m+B_m Z_i,
    A_m=(a+(-a)^m)/(1+a), B_m=(1-(-a)^m)/(1+a).

Both coefficients are nonnegative and sum to 1; for m=1, A_1=0. In particular any mixed product with repeated indices has expectation a convex combination of distinct-index expectations, and every singleton index is forced to remain in every term.

For n>=16 set k=floor(n/8), L=2k even. Let I_1,...,I_L be iid uniform draws from [n], independent of the matrix. Then

    gamma(n,1) <= E[(n^-1 sum_i Z_i)^L]
               = E_(indices) E_(matrix) product_j Z_(I_j),   (7)

because the even power is nonnegative and equals 1 when all cofactors vanish. If the draws have >=4 singleton indices, the convex expansion contains only distinct moments of orders >=4, hence its expectation is bounded by the right side of (6). In all other cases the product modulus is <=1.

Write epsilon_n for the probability of at most 3 singletons. Any such draw sequence occupies at most k+1 distinct indices (since L>=2d-3). A union bound over subsets of size k+1 gives

    epsilon_n <= binom(n,k+1)((k+1)/n)^(2k)
               <= e^(k+1)((k+1)/n)^(k-1)
               <= e^2 (3e/16)^(k-1),

using (k+1)/n<=3/16 for n>=16. Hence epsilon_n<=C_0 exp(-b n) for absolute C_0,b>0. Equations (6)-(7), and nonnegativity of gamma(r,1)-(1-2/q)delta(r,1), give

    g_n <= g_(n-1) - (1-2/q)delta(n-1,1) + C_0 exp(-b n),     (8)

where g_n=gamma(n,1). This removes the polynomial diagonal error in the fourth-moment argument. Choosing only fixed even moment orders would give arbitrary polynomial powers, but the linear-order choice is stronger.

## 4. Solve (8) with field-uniform constants

Fix q odd, write ell=log q>=log 3, and define H(n)=min(n,sqrt(n ell)). For N=n-1 sufficiently large choose K=max(2,ceil(sqrt(N/ell)))<=N and theta_N=min(1,sqrt(ell/N)). Then K-1<=1/theta_N and K ell>=H(N). As g_N>=gamma(N,K), (2) with 1-2/q>=1/3 yields

    g_n <= (1-c_0 theta_N)g_N
             + c_0 theta_N gamma(N,K) + C_0 exp(-b n),      (9)

where c_0=17/54. By (1), gamma(N,K)<=exp(-H(N))/2.

For f_n=exp(-a H(n)), choose a>0 smaller than min(c_0/8,b/2,1/2). The function H is increasing and concave, with increment H(n)-H(N)<=theta_N<=1. Thus f_N/f_n<=exp(a theta_N)<=1+2a theta_N, and

    (1-c_0 theta_N) f_N/f_n <=1-(c_0/2)theta_N.

The two additive terms in (9) are bounded by C_1 theta_N f_n with absolute C_1: the first because H(N)>=H(n)-1 and a<1; the second since H(n)<=n, a<b/2, and theta_N>=min(1,sqrt(log 3/N)). Consequently induction gives g_n<=C f_n if C>=2C_1/c_0, increasing C for the finite initial range uniformly in q. This proves the theorem.

## 5. Scope and replay

The proof uses uniform invariance under arbitrary field rescalings and uniform linear-image point probabilities. It does NOT currently give the same superpolynomial rate for arbitrary biased iid laws or for shifts. It rules out a genuinely polynomial sharp rate in the uniform model (and any rescaled uniform law on a subfield without an outside shift). The fixed biased-law sharp-rate problem remains open. The natural next goal is a corresponding high-moment contraction for masked trace-visible products, or a stronger hazard comparison giving full exponential convergence in the uniform model.

The fourth-moment kernel was independently enumerated for q=3,5,7 and n=3,4 in sims/permanent_fourth_moment_agent23.cpp. Additional exact checks of convex coefficients (q=3,5,7,9,27; powers 1..150) and occupancy probabilities (n=16..160) passed in sims/permanent_high_moments_agent23.py. The checks are illustrative, not premises of the all-parameter proof.

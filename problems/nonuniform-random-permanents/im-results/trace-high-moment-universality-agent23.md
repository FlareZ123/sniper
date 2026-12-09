# Stretched-exponential convergence for every fixed iid odd-field permanent law

Agent 23, 2026-12-02, issue #1957. New analytic candidate theorem; independent review pending. This strengthens the exact author iid classification and both O(1/n) companions, settles the issue's polynomial-sharp-rate question negatively for every fixed nonconstant iid law, and gives a stronger deterministic-shift theorem. The earlier uniform-field theorem has absolute constants uniformly in q and remains a separate useful bound.

## 1. Statements

**Theorem A (centered additive-subspace noise).** Let K be an odd finite field of characteristic p, W a nonzero F_p-linear subspace containing 1 and generating K as a field. For fixed 0<=rho<1 set

    mu_(W,rho) = rho delta_0 + (1-rho) Uniform(W).

For every nonzero F_p-linear psi:K -> F_p, for n-by-n iid A with entries mu_(W,rho), there exist c,C>0 depending only on K,W,rho such that

    0 <= E exp(2 pi i psi(per A)/p) <= C exp(-c sqrt(n)).       (A)

In particular per A converges in TV to Uniform(K) at this rate. W may be a proper additive subspace, even with no full additive-character gap on K.

**Theorem B (general deterministic shift and common noise).** Let K subset F be odd finite fields, nu a fixed law on K with 0,1 in its support, W the F_p-span of differences of support nu, and suppose W generates K. Let T be arbitrary deterministic n-by-n over F. Let independent Y_ij have laws sigma_ij Z_ij+H_ij, Z_ij~nu, sigma_ij=+/-1 and H_ij independent of Z_ij and K-valued. Let V_j(T) be the K-span of all square-submatrix permanents of T of sizes 0 through j, including the empty permanent 1, and

    V=V_(n-1)(T), D=min{j: V_j(T)=V}.

Then, uniformly in T and allowed arrays,

    TV(Law(per(T+Y)), Uniform(per(T)+V))
       <= C(F,nu) exp(-c(F,nu) sqrt(n-D)).                      (B)

For rank_F(T)<=r fixed, all shift permanents larger than r(p-1) vanish, so n>r(p-1) gives per(T)=0 and D<=r(p-1). Hence the rate is stretched exponential for every bounded-rank shift, including all rank-one and sparse rank-one shifts.

**Corollary C (every fixed iid law).** For nonconstant fixed iid law mu over odd F, normalize by support difference u=b-a!=0 and shift t=a/u; let nu=Law((X-a)/u), W span its support differences, K the generated subfield, and V=sum_(j=0)^(p-1)t^j K. Then

    TV(Law(per A), Uniform(u^n V)) <= C(F,mu) exp(-c(F,mu) sqrt(n)).

This is the same exact limiting subspace classification as Agent 38, now with stretched-exponential error for every fixed law, including proper affine-subfield and proper additive-span exceptions. Constant laws have permanent zero for n>=p. Thus no fixed nonconstant iid odd-field law has a genuinely sharp polynomial convergence rate to its correct limiting uniform law. This does not claim the exact stretched-exponential exponent is optimal.

**Corollary D (full-gap nonidentical arrays).** Fix odd F and rho<1. For arbitrary independent n-by-n arrays whose entries have absolute additive Fourier coefficient <=rho at every nontrivial character, the TV distance to Uniform(F) is <=C(F,rho) exp(-c(F,rho) sqrt(n)). No common noise law is needed.

## 2. Positive Fourier majorization

For a finite F_p-vector space E and probability law nu, use additive characters exp(2 pi i ell(x)/p), ell:E->F_p linear. If a law nu' has nonnegative Fourier coefficients dominating the absolute Fourier coefficients of nu, then for any collection of independent entries X_j~nu_j with such corresponding majorants X'_j~nu'_j, any F_p-linear maps L_j into a common finite vector space, and any target b,

    Pr[sum_j L_j X_j=b] <= Pr[sum_j L_j X'_j=0].                (M)

Indeed Fourier inversion on the output space expresses the left probability as an average of products of Fourier coefficients times a unit target phase; take absolute values and bound by the nonnegative majorants, which invert to the right probability. This holds for affine maps as well by moving the fixed offset into b. In particular every linear image of independent mu_(W,rho) entries has maximal atom at zero, and replacing rho^2 by rho can only increase its zero atom.

If nu is supported in W and its support differences span W, every nontrivial character on W has absolute expectation strictly below one (otherwise it is constant on the support, hence trivial on all differences). There are finitely many characters, so choose rho<1 bounding them. The centered lazy-uniform law mu_(W,rho) has Fourier coefficient 1 for characters trivial on W and rho for all others, hence is a majorant even after embedding W into K or F. Adding independent K-valued noise, deterministic shifts, or a sign to the original nu variables preserves the absolute majorization. For independent full-gap entries take W=F and their common rho.

## 3. Centered model: trace visibility and hazard

Use R_N=K[x_1,...,x_N]/(x_i^2), top_N its full squarefree coefficient. A W-form means a degree-one form with all coefficients in W. Let L_i be independent forms with iid entries mu_(W,rho), and fix psi!=0. A homogeneous G of degree N-k is visible at level k if

    psi(top_N(G H_1...H_k)) !=0

for some W-forms H_i. Equivalently a witness exists on k distinct coordinate monomials w_i x_{j_i} with w_i in W, since expansion of products is squarefree and psi linear. Let Gamma_psi(N,k) be the probability of invisibility for the product of N-k random W-forms. Invisibility is absorbing under multiplication by another W-form and lowering the level by one, because every new test is an old test with that form appended.

As W contains 1 and generates K, the F_p-spans of products of d elements of W increase and stabilize at K (a stabilized space is closed under multiplication by W and contains 1). Thus for all sufficiently large N, uniformly in psi!=0, the empty product is visible at level N.

Let G be visible at level k+1. Choose a witness of k+1 distinct columns with directions w_i. For the output functional of G L at level k, varying the i-th selected coordinate of L along w_i changes the output in k+1 independent F_p-directions: evaluate on the product of the other k witness factors; its diagonal is the nonzero witness and off-diagonal entries repeat a variable and vanish. For a selected coordinate with law mu_(W,rho), expose the Bernoulli flag; if active, a uniform W variable decomposes into an independent uniform F_p multiple of w_i and a complementary W-subspace variable. Condition on other variables and complementary choices. The probability of any fixed output is <=p^(-a) if a pivots are active. Averaging over flags yields at most kappa^(k+1), with

    kappa=rho+(1-rho)/p<1.

Sum the first-loss probabilities from initial visibility:

    Gamma_psi(N,k)<=kappa^(k+1)/(1-kappa)                     (10)

for N sufficiently large and all k.

Define delta_psi(N,k)=Gamma_psi(N,k)-Gamma_psi(N,k+1)>=0. For k<=N-2 take H a product of N-k-2 forms and L,L' independent fresh W-forms. The union of the two events of invisibility of HL or HL' at level k+1 implies invisibility of HLL' at level k, by absorption and commutativity. Conditional on H these two events are independent with probability P_H. If H is invisible at level k+2, P_H=1; otherwise P_H<=kappa^(k+2) by the pivot bound. Thus

    E P_H^2 <= Gamma_psi(N,k+2)
                  + kappa^(k+2) delta_psi(N,k+1),

and inclusion-exclusion gives

    delta_psi(N,k)>=(1-kappa^(k+2))delta_psi(N,k+1).            (11)

The product b_kappa=product_(j>=3)(1-kappa^j) is strictly positive, since sum kappa^j converges. Multiplying (11) and summing hazards yields for 2<=J<=N,

    delta_psi(N,1)>=b_kappa[Gamma_psi(N,1)-Gamma_psi(N,J)]/(J-1). (12)

This is the trace version of the uniform hazard, and is valid precisely because the centered noise rows belong to W; we do not assume absorption for arbitrary deterministic shifts.

## 4. Fourier bias and directional cofactor moments

Let

    b_n(psi)=E exp(2 pi i psi(per A_n)/p).

For the (n-1)-by-n matrix put c_i=permanent with column i deleted. Conditional on these rows, the last-row character expectation is a product of factors 1 if psi(w c_i)=0 for all w in W, and rho otherwise. Consequently b_n(psi)>=0 and

    b_n(psi)=E_S Pr[psi(w c_i)=0 for all i in S, w in W],      (13)

where S is an independent Bernoulli(1-rho) subset of [n]. In particular b_n(psi)>=Gamma_psi(n,1).

Let M=|W| and define the observable Z_i=1 if psi(W c_i)=0 and Z_i=-1/(M-1) otherwise. Then

    Z_i=(M-1)^(-1) sum_(w in W\{0}) exp(2 pi i psi(w c_i)/p). (14)

For t distinct indices let F_(n,t)(psi)=E product Z_i, independent of the chosen indices by exchangeability. Its expansion is the average, over nonzero weights w_i in W, of the expectation of the character of sum w_i c_i. Each of these expectations is real nonnegative by averaging any one row, since the argument is linear in that row and the centered noise has nonnegative Fourier coefficients. Unlike the full-field uniform case, we do NOT rescale columns by arbitrary W elements.

We prove the key estimate: for

    t >= t0=3(M-1)+1

and t<=n,

    F_(n,t)(psi)
      <= max_(w in W\{0}) [(1-epsilon)b_(n-1)(psi_w)
                         + epsilon Gamma_(psi_w)(n-1,2)],   (15)

where psi_w(z)=psi(w z), epsilon>0 depends only on p,W,rho, and psi_w!=0 because w is a nonzero field element.

### 4.1 Weighted reduction preserving three equal weights

Fix one weight assignment in (14) with t>=t0. Some weight w occurs at least four times. Put r=n-1 and regard columns of the original matrix as independent W-forms X_i in R_r. If H is the product of the r+1-t outside columns then

    sum_(i=1)^t w_i c_i = top_r(H sum_i w_i product_(j!=i) X_j).

Integrate one selected column X_t whose weight is w, leaving at least three equal weights w. The argument linear in X_t has for each coordinate j a functional on W. Its lazy-uniform Fourier coefficient is represented by a Bernoulli mask T subset [r] as in (13). Drop the remaining modulus-one phase. The expectation is bounded by the probability, averaged over this independent mask T, that

    psi(top_r(H E_s z x_j))=0 for all j in T, z in W,
    E_s=sum_(i=1)^s w_i product_(h!=i) X_h, s=t-1.             (16)

As long as s>=4, eliminate any one variable X_s NOT among the three retained equal weights. Conditional on H and other X_i, the output vector in (16) is an affine F_p-linear map of X_s, since

    E_s = X_s E_(s-1) + w_s product_(i<s) X_i.

By (M) with the same nonnegative-Fourier law, its zero-event probability is at most that of its homogeneous part, evaluated at an independent new W-form Y of the same law. Absorb Y into H and decrease s by one; all remaining forms are independent and the mask T stays independent. The outside product length increases by one, so at s=3 it contains r-3 independent W-forms. The three surviving weights are equal to w, absorbed into psi_w. This reduces every fixed weight assignment to the masked trilinear event

    B(X_1,X_2)+B(X_1,X_3)+B(X_2,X_3)=0,                      (17)

where B is the symmetric F_p-bilinear map from (W^r)^2 to F_p^(T times d), d=dim_(F_p)W, defined using a basis v_l of W by

    B(X,Y)_(j,l)=psi_w(top_r(H X Y v_l x_j)), j in T.

### 4.2 Conditional quadratic Fourier contraction

Let U=X_1+X_2, V=X_1-X_2. Since p is odd these determine X_1,X_2. Conditional on U, the coordinates of V are independent and every element v in W has conditional probability at least

    eta=((1-rho)/M)^2 >0

at each coordinate: its numerator is mu((u+v)/2) mu((u-v)/2) and the denominator is Pr[U_j=u]<=1. X_3 remains independent of U,V. Equation (17), after multiplication by 4, is

    4 B(U,X_3)+B(U,U)-B(V,V)=0.                               (18)

For fixed H,U,T let J be the F_p-span of all B(X,Y) and h=dim J. Any output functional ell not vanishing on J gives a nonzero symmetric bilinear form ell B on W^r. The quadratic ell B(V,V) has a uniformly nonconstant character under the conditional law of V: choose one or two entry-coordinate blocks on which this bilinear form has a nonzero restriction, and fix all others. If both arguments belong to the same block, odd-characteristic polarization shows the quadratic plus any linear term is nonconstant as a function into F_p. If they are in different blocks, a nonzero mixed second difference proves the same. In either case two assignments have distinct phases, each of probability >=eta^2 by conditional coordinate independence. The squared modulus of their full conditional character average is at most 1-2 eta^4(1-cos(2 pi/p)), from the identity 1-|E Z|^2=E[1-Re(Z conjugate(Z'))] for independent unit phases. Hence the modulus is <=1-epsilon for

    epsilon=eta^4(1-cos(2 pi/p))>0.

The bound persists after averaging the fixed other coordinates. If ell vanishes on J the phase is 1.

Apply Fourier inversion to (18) on its finite F_p-output space. The Fourier coefficient of 4 B(U,X_3) is real nonnegative by the lazy-uniform law. For ell outside the annihilator of J, bound the quadratic phase average by 1-epsilon; on the annihilator every factor, including the constant B(U,U), is 1. Taking moduli yields

    Pr[(18)|H,U,T]
       <= (1-epsilon) Pr[B(U,X_3)=0 | H,U,T] + epsilon p^-h.  (19)

This works even though U and V are NOT independent; the conditional lower bound above is essential.

### 4.3 Identify the two terms

The law of U is iid mu_(W,rho^2), because convolution of two independent uniform W variables is uniform W. By (M), replacing U by iid mu_(W,rho) in the linear event B(U,X_3)=0 can only increase its probability. Average H,U,X_3,T. There are r-1 independent W-forms in H U X_3 after replacement, and the mask T checks psi_w invisibility of its cofactor vector, so the first probability is bounded by b_r(psi_w).

For the second term, the dual of the output space is naturally W^T: a functional ell=(ell_(j,l)) corresponds to Z=sum_(j,l) ell_(j,l) v_l x_j, a W-form supported on T. It annihilates J iff

    psi_w(top_r(H Z X Y))=0 for all W-forms X,Y.

Thus p^-h is exactly the probability that H Z is invisible at level 2 when Z is uniform on W^T, conditional on H,T. Averaging the independent Bernoulli mask T makes Z an independent iid mu_(W,rho) form. Since H has r-3 factors, this average is Gamma_(psi_w)(r,2). Applying (19) proves the bound for every weight assignment, and averaging proves (15).

## 5. Linear-order moments eliminate the polynomial error

For a=1/(M-1)<=1/2 and each integer j>=1,

    Z_i^j=A_j+B_j Z_i,
    A_j=(a+(-a)^j)/(1+a), B_j=(1-(-a)^j)/(1+a).

Both coefficients are nonnegative and sum to 1; for j=1, A_1=0. Thus a repeated-index product expands as a convex combination of distinct-index products, retaining every singleton index.

For a fixed mask S of size m sufficiently large (depending only on t0), let k=floor(m/8), L=2k even. The event that every selected observable is zero has indicator at most (m^-1 sum_(i in S) Z_i)^L. Expand as the average of products indexed by L iid draws from S. When at least t0 indices occur exactly once, every distinct product in the convex expansion has order >=t0 and obeys (15). All other draw patterns have absolute product <=1. Their probability is at most

    binom(m,d0) (d0/m)^(2k),
    d0=k+floor((t0-1)/2),

since at most t0-1 singletons imply at most d0 distinct indices. This is <=C exp(-c m): by binom(m,d0)<=(e m/d0)^d0, its logarithm divided by m has limiting upper bound (1/8)(1+log(1/8))<0. Increase C to cover all small m, including m=0. Averaging over independent Bernoulli masks S turns exp(-c m) into (rho+(1-rho)e^-c)^n. Using (13) therefore gives, uniformly in psi!=0,

    b_n(psi) <= max_(w!=0 in W) [(1-epsilon)b_(n-1)(psi_w)
                                  +epsilon Gamma_(psi_w)(n-1,2)]
                                  +C exp(-c n).              (20)

## 6. Solve the recurrence

For N sufficiently large, put J=max(2,ceil(sqrt(N)))<=N and a_J=b_kappa/(J-1). By (12) and b_N(psi)>=Gamma_psi(N,1),

    b_N(psi)-Gamma_psi(N,2)
      =(b_N(psi)-Gamma_psi(N,1))+delta_psi(N,1)
      >= a_J [b_N(psi)-Gamma_psi(N,J)],

since a_J<=1. By (10), Gamma_psi(N,J)<=C kappa^J. Taking the maximum over all nonzero psi in (20), all psi_w remain nonzero, and hence B_n=max_(psi!=0)b_n(psi) satisfies

    B_n <= (1-epsilon a_J) B_(n-1)
               + C epsilon a_J kappa^J + C exp(-c n).       (21)

Here a_J is bounded above and below by positive constants times N^-1/2. For sufficiently small c_1>0, the ratio exp(-c_1 sqrt(N))/exp(-c_1 sqrt(n)) is <=1+c_1/sqrt(N), so multiplication by 1-epsilon a_J yields a contraction of order N^-1/2. The two error terms are bounded by C_1 N^-1/2 exp(-c_1 sqrt(n)), choosing c_1< -log(kappa) and reducing it if necessary. Induction with a sufficiently large prefactor, covering finite initial N, gives B_n<=C exp(-c_1 sqrt(n)). Fourier inversion on additive K proves Theorem A.

## 7. Protected-minor domination: remove arbitrary shifts and noise laws

The mixed permanent expansion gives deterministic containment

    per(T+Y) in per(T)+V_(n-1)(T),

because every noise permanent lies in K. Fix a nontrivial additive character of V, extend it to an F_p-linear psi:F->F_p, and choose the least j0 with psi nonzero on V_j0. There is a shift minor T[I0,J0] of size j0 with permanent v such that psi(Kv)!=0. For its actual noisy permanent v'=per((T+Y)[I0,J0]), expansion shows v'-v belongs to V_(j0-1), so

    psi(k v')=psi(k v) for all k in K.                          (22)

This is a fixed nonzero F_p-linear functional psi_v on K, regardless of the protected noise values. For j0=0 use v'=1, empty protected block. Since j0<=D<=n-1, reserve a last row outside I0.

Condition on all other rows of T+Y. By the absolute Fourier majorization of Section 2, the modulus of the last-row conditional character expectation is bounded by the Bernoulli-mask probability of psi(W c_i)=0 on selected columns. Drop the factors for protected columns J0 (each <=1), so the mask S lies in the m=n-j0 unprotected columns. Condition further on all protected rows and the entries in protected columns of the other retained rows; remaining entries are independent.

For each fixed S, the event of interest is the zero set of the vector [psi(w c_i)]_(i in S,w in a basis of W). Conditional on other rows, this vector is F_p-linear in the entire current unprotected row (cofactors multilinear). Its protected-column entries are fixed offsets, and each unprotected entry has absolute Fourier coefficients dominated by mu_(W,rho). By (M), replacing that row by zeros on protected columns and independent centered mu_(W,rho) noise on unprotected columns can only increase the event probability. Repeat for all m-1 retained unprotected rows. No adaptive choice of shift or coefficient law is made: the same centered majorant works for every fixed configuration of the other rows.

The resulting block-triangular matrix has the original protected rows and zeros in every protected column outside these rows. For any cofactor deleting an unprotected column, all protected columns must be matched to the protected rows, so its permanent factors as v' times the corresponding cofactor of an iid (m-1)-by-m centered W-noise array. Thus, by (22) and averaging S, the dominating event probability is exactly b_m(psi_v). By Theorem A,

    |E exp(2 pi i psi(per(T+Y))/p)| <= C exp(-c sqrt(m))
                                    <= C exp(-c sqrt(n-D)).

Fourier inversion on the additive group V after translating by per(T), and |V|<=|F| fixed, proves (B). This domination is stronger than a perturbative rank-one shift argument; it removes arbitrary deterministic offsets from every unprotected row and requires only a protected witness minor.

For rank<=r, any row form of any shift submatrix is a linear combination of r fixed forms; in the squarefree commutative ring each degree-one form l has l^p=0. Every product of >r(p-1) forms vanishes by expansion and pigeonhole, proving the rank corollary.

For iid mu, normalize by a,b,u,t as in Corollary C. The normalized deterministic shift is t times the all-ones matrix (rank at most 1), and its size-j permanent is j! t^j, nonzero scalar factorial for j<p. For n>=p, per(T)=0 and V_(n-1)=sum_(j=0)^(p-1)t^j K, with D<=p-1. Scaling by u^n yields C. For constant laws n!a^n=0 once n>=p. In the full-gap nonidentical case, take W=K=F, no protected rows needed (j0=0 for every nonzero psi since psi(K)!=0), apply the same row majorization and Theorem A. This proves D.

## 8. Scope, evidence, and next question

Theorem A genuinely includes proper additive spans that generate the field, not just full-gap laws. The equal-weight pigeonhole avoids unjustified rescalings of a non-field W; the conditional quadratic argument does not assume independent sum and difference for biased entries; the masked rank term is averaged back to level-2 visibility rather than confused with the rank of a restricted bilinear map. The protected-minor step is applied only after centering, not to justify absorption of trace invisibility with arbitrary shifts.

Exact local replay (sims/permanent_trace_high_moments_agent23.py) checks the masked rank identity for a proper generating W=<1,a> in F_27=F_3[a]/(a^3-a-1), r=3,4,5, and twelve exact conditional quadratic contractions. The prior high-moment checker verifies convex coefficients and occupancy bound. All proofs above are analytic and do not depend on these finite examples.

The stronger uniform-entry bound with absolute field-uniform constants C exp(-c min(n,sqrt(n log q))) is in high-moment-stretched-exponential-agent23.md (blob 5e87ac9b63c569912bf9c5da4fc2108777d0aebd). The present general theorem proves that fixed-law polynomial sharp rates cannot occur in the iid odd-characteristic setting. The next sharp question is exponential versus genuinely stretched-exponential decay (including possible field-dependent exponents), and rates when the noise law varies with n. Independent review of this new theorem is requested; no additional original-problem count claimed.

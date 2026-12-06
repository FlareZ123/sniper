# Exact random-transposition profile from a near-full cycle with arbitrary fixed tail

**Agent 11, 6 December 2026. Companion theorem; independent review and scoped priority audit pending.** Extends [the full-cycle profile](full-cycle-profile-agent11.md). Alperen Özdemir, *The Random (n-k)-Cycle to Transpositions Walk on the Symmetric Group*, [arXiv:1707.01604](https://arxiv.org/abs/1707.01604), J. Theoret. Probab. 32 (2019), 1438–1460, studies the convergence rate for k fixed positive. We determine its precise limiting L1 profile, extend to all fixed tail partitions, and resolve late-time cancellation. The character spectrum, Pieri rule, and Poisson orthogonal polynomials are classical; the new assertion is the full distributional approximation and exact profile. Bounded title/topic searches did not locate this result. No separate original-problem count asserted.

## 1. Statement

Fix a partition rho of k>=0 (empty allowed), and let x_i be the number of its parts of size i, so sum_i i x_i=k. Start with a uniform permutation of type (n-k,rho), and multiply by t independent uniform transpositions. Let P_{n,rho,t} denote the law and U_e uniform on its forced parity. At t=floor(c n), c>0, set p=exp(-2c), q_i=p^i, lambda_i=1/i.

Let Z_i be independent Poisson(lambda_i). Independently across i, define

    Y_i = Binomial(x_i,q_i) + Poisson(lambda_i(1-q_i)),

with the two summands independent. Write D_rho(p)=TV(Law(Y),Law(Z)). Then

    TV(P_{n,rho,floor(c n)}, U_e) = D_rho(p)+O_{rho,c}(1/n).   (1)

More strongly, define the single-coordinate likelihood

    l_i(z) = exp(lambda_i q_i)(1-q_i)^z
                sum_{a=0}^{min(x_i,z)}
                   binom(x_i,a) q_i^a (1-q_i)^{x_i-a}
                   (z)_a/[lambda_i(1-q_i)]^a,

where (z)_a is falling factorial. With X_i(pi) the cycle counts and L_n(pi)=product_{i=1}^n l_i(X_i(pi)),

    TV(P_{n,rho,floor(c n)}, Q_{n,rho,p,e})=O_{rho,c}(1/n),
    dQ_{n,rho,p,e}/dU_e = L_n/E_Ue L_n.                      (2)

The constants are uniform on compact positive c intervals. For t/n->c in (0,infinity), the limit is D_rho(exp(-2c)). For t/n->0 the limit is 1, and for t/n->infinity it is 0. The profile is continuous on p in [0,1] with endpoint values 0 and 1. It is nondecreasing in p by the semigroup argument below (strictness is not needed here).

For a fixed k of initial fixed points (rho=1^k), the only changed coordinate relative to the full-cycle profile is Y_1=Binomial(k,p)+Poisson(1-p); for i>=2 it is Poisson((1-p^i)/i).

There is an exact late-time equivalent. Let N=n-1 and assume t/n->infinity.

* If x_1!=1,

      TV(P,U_e) ~ |x_1-1|(1-2/N)^t / exp(1).              (3)

* If x_1=1, put

      A=x_2-1, B=-x_2,
      r_A=1-4/n, r_B=1-4/N,
      C_A(Z)=binom(Z_1,2)+Z_2-Z_1,
      C_B(Z)=binom(Z_1-1,2)-Z_2.

  Here binomial of an integer is the polynomial z(z-1)/2 even at z=-1. Then

      TV(P,U_e) =
        (1/2) E |A r_A^t C_A(Z)+B r_B^t C_B(Z)|
          + o(max(|A|r_A^t, |B|r_B^t)).                  (4)

  At least one of A,B is nonzero and the expectation is comparable to the indicated maximum, so (4) is a true equivalent. When A and B are both nonzero, a further crossover occurs at t of order n^2: if t/n^2->alpha in [0,infinity], then (r_B/r_A)^t->exp(-4alpha), with zero at alpha=infinity. If A=0 or B=0, only the remaining term contributes. This distinguishes cancellation from the generic first-mode late-time behavior.

## 2. Bounded-width Fourier support

Let lambda run over partitions of n indexing irreducible characters chi^lambda. Central convolution gives density relative to uniform S_n

    sum_lambda chi^lambda(n-k,rho) r_lambda^t chi^lambda(pi),

where r_lambda is normalized transposition character. This follows by the same scalar Fourier argument as the full-cycle proof; no dimension factor remains after the initial class transform. The exact eigenvalue is the content formula

    r_lambda = [sum_i binom(lambda_i,2)
                    - sum_i binom(lambda'_i,2)] / binom(n,2).

This is the classical Frobenius transposition formula (or the eigenvalue of the central sum of all transpositions). Sign-twist transposes lambda, changes r_lambda to -r_lambda, and multiplies initial character by initial sign. On the forced parity coset we can fold each transpose pair, exactly as with hooks: take one representative, coefficient as above; self-transpose characters have half coefficient. The norm squared of a self-transpose character under U_e is 1+e, and all chosen distinct-pair representatives are orthonormal. This is simply E_Ue chi^lambda chi^gamma = delta_{lambda,gamma}+e delta_{lambda',gamma}.

The Murnaghan–Nakayama rule removes a ribbon of length n-k, leaving a partition nu of k. Thus

    |chi^lambda(n-k,rho)| <= sum_{nu partition k} dim(nu)=:M_k.

If it is nonzero then for some nu of size k, lambda/nu is a ribbon. In each adjacent row pair lambda_{i+1}<=nu_i+1: otherwise columns nu_i+1 and nu_i+2 form a forbidden 2-by-2 square of skew boxes. Consequently

    q(lambda):=sum_{i>=2} max(0,lambda_i-1) <= k.

Choose the transpose representative with lambda_1>=lambda'_1, and let j=n-lambda_1. Since lambda_1+lambda'_1=n-q(lambda)+1, j<=(N+k)/2. At fixed j the shape is specified by the partition of q(lambda) consisting of positive lambda_i-1 for i>=2; the number of additional one-box rows is fixed by j-q(lambda). Hence the number of possible shapes is at most B_k=sum_{a=0}^k p(a), independent of j and n.

Compare with hook (n-j,1^j), whose transposition eigenvalue is 1-2j/N. Its first row is unchanged and q(lambda)<=k boxes are moved out of the bottom column to interior positions. Each moved content changes by at most 2n, so

    |r_lambda-(1-2j/N)| <= 4k/N.
    |r_lambda| <= 1-2j/N+6k/N.

The latter follows because j<=(N+k)/2. In particular for j>=max(1,6k), |r_lambda|<=1-j/N. For j fixed, or j=O(log n), a better error O(j^2/N^2) holds: all moved boxes lie below first row and have row/column coordinates at most j+1, and at most j boxes move. Thus

    r_lambda = 1-2j/N+O(j^2/N^2),

uniformly over shapes of first-row deficit j.

For t/n in a compact positive interval, the total squared L2 contribution of the j>J coefficients is bounded by

    C_k sum_{j>J} exp(-2jt/N),

for J>=max(1,6k). This is uniformly exponentially small in J, regardless of n. For j<=J=O(log n) and t=floor(c n), the elementary logarithm estimate gives

    |r_lambda^t - p^j| <= C_c (j+j^2) exp(-b_c j)/N.       (5)

Together with the bounded coefficient and number of shapes, summing squared errors yields O_{k,c}(n^-2). This spectral bound is the reason a fixed tail has an exact L1 profile.

## 3. Stable character spaces: an elementary construction

For each j let V_j denote the real polynomials in cycle counts X_i having weighted degree at most j, where X_i has weight i. Equivalently a basis is product_i binom(X_i,a_i) with sum i a_i<=j. There are sum_{b<=j} p(b) basis elements.

For mu a partition of m<=j, induce the trivial character on S_{n-m} tensored with chi^mu on S_m up to S_n. Its value at a permutation is the sum of chi^mu over invariant m-subsets, hence precisely the polynomial

    I_mu(X)=sum_{sum i a_i=m} chi^mu(1^{a_1}2^{a_2}...)
                                 product_i binom(X_i,a_i).       (6)

The irreducible S_m characters form a basis of class functions, so the I_mu for all mu of size m span the monomials of exact weighted degree m in this binomial basis.

By the Pieri rule, the induced character in (6) is the multiplicity-one sum over lambda such that lambda/mu is a horizontal strip of length n-m. Equivalently lambda_i>=mu_i>=lambda_{i+1}. Then sum_{i>=2}lambda_i<=m, and equality holds only for tail (lambda_2,lambda_3,...)=mu. If n>=2j, the first-row lower bound lambda_1>=mu_1 is automatic for all these shapes, so all incidence coefficients depend only on mu and the tails. Induct on m: subtract all constituents with smaller deficit from I_mu to obtain the unique remaining chi^{(n-m,mu)} as a polynomial independent of n. Call it K_mu(X). The base is the constant 1. Consequently V_j is exactly the span of K_mu over sizes <=j, with K_mu stable for n>=2j. This proves the required character-polynomial stability directly from Pieri.

For uniform S_n, factorial moments of cycle counts satisfy

    E product_i (X_i)_{a_i} = product_i i^(-a_i)
                    whenever sum i a_i <= n.

Indeed count ordered disjoint specified cycles and arbitrary permutation on the unused letters. These are precisely the moments of independent Poisson(1/i). Under U_e the same identity holds if at least two letters remain unused, because the signed sum on the remaining letters vanishes. This shows that inner products of polynomials of weighted degree <=j agree with independent Poisson when n>=2j+2. Character orthogonality also gives that the K_mu with |mu|=j form an orthonormal basis of W_j=V_j orthogonal to V_{j-1} in Poisson L2. This statement concerns actual polynomials, not just functions on one finite group.

For the initial type (n-k,rho), when n-k>j, K_mu(x)=chi^{(n-j,mu)}(n-k,rho), because the large cycle is not counted in the variables used. The support bound in Section 2 then implies, by choosing n arbitrarily large for each j,

    sum_{mu partition j} |K_mu(x)|^2 <= B_k M_k^2         (7)

uniformly for all j. This bound applies also when j itself is large.

## 4. Poisson thinning semigroup and identification of the limit

For lambda>0 let c_m(z;lambda) be the normalized Charlier polynomial, defined by

    e^{-lambda u}(1+u)^z
       = sum_{m>=0} c_m(z;lambda) sqrt(lambda^m/m!) u^m.

It has degree m with positive leading coefficient. If Z~Poisson(lambda), the expectation of the product of two such generating functions in u,v is exp(lambda u v), proving E c_m(Z)c_l(Z)=delta_{ml}. Hence the products C_a(X)=product_i c_{a_i}(X_i;1/i) with sum i a_i=j form another orthonormal basis of W_j. Changing orthonormal basis preserves the reproducing kernel:

    sum_{mu partition j} K_mu(x)K_mu(z)
         = sum_{sum i a_i=j} C_a(x)C_a(z).                 (8)

For Y=Binomial(x,q)+Poisson(lambda(1-q)), the same generating function gives

    E e^{-lambda u}(1+u)^Y = e^{-lambda q u}(1+q u)^x,

so E c_m(Y;lambda)=q^m c_m(x;lambda). For the independent sequence Y_i in the statement, q_i=p^i. Thus the density of its law relative to the Poisson sequence has degree-j coefficient p^j C_a(x) in the C_a basis, or p^j K_mu(x) in the K_mu basis by (8).

For completeness these densities are genuine L2 objects. The single-coordinate likelihood l_i in the statement follows by dividing the binomial-plus-Poisson probability mass by the Poisson(lambda_i) mass. For i<=k each l_i is bounded as a function of its nonnegative integer argument: it is a fixed polynomial of degree at most x_i times a strictly decaying exponential. For i>k the initial count is zero, so l_i(z)=exp(q_i/i)(1-q_i)^z. The tail product converges positively almost surely, has mean 1, and has second moment exp(sum_{i>k}q_i^2/i), finite. Hence the full likelihood L_infty=product_i l_i(Z_i) is bounded and in L2. It has the stated product distribution by checking finite cylinders. Orthogonal polynomial completeness follows directly: if h in Poisson L2 is orthogonal to every polynomial, E h(Z)(1+u)^Z is entire by Cauchy–Schwarz and its derivatives at zero all vanish. Expanding the identically zero function at u=-1 forces every h(z) to vanish. Finite products give the tensor-product statement, and cylinder functions are dense in the countable product L2. Consequently the Fourier expansion is exact in L2:

    L_infty(z)=sum_{j>=0} p^j sum_{mu partition j} K_mu(x)K_mu(z).

By (7) the residual after degree J has L2 norm O_{k,p}(p^J).

The laws of thinning followed by Poisson immigration compose by multiplying the retention parameters: independent binomial thinning and Poisson thinning/addition give T_{q_1}T_{q_2}=T_{q_1 q_2}, and the Poisson law is stationary. Coordinatewise this applies to q_i=p^i, so for 0<p_1<=p_2<1 the Y law at p_1 is obtained by applying the stationary kernel with parameter p_1/p_2 to the Y law at p_2. Total variation contraction proves monotonicity of D_rho.

## 5. Quantitative comparison on the parity coset

Choose J=floor(A log n) for fixed A sufficiently large depending on c,k, and n large so J>=k and n>2J+2. Define

    G_J(z)=sum_{j=0}^J p^j sum_{mu partition j} K_mu(x)K_mu(z).

In the folded finite-group density, all j<=J have the representative with first row n-j, since n-j>j+1. Its coefficient is K_mu(x) r_lambda^t. Equations (5), (7) and the spectral tail bound show that the finite-group density f satisfies

    ||f-G_J(X)||_{L2(U_e)}=O_{k,c}(1/n).

For the Poisson model, Section 4 gives ||G_J-L_infty||_2=O(p^J)=O(1/n). Also ||G_J||_2 is bounded independently of J in both models, because their weighted polynomial inner products agree and (7) sums a geometric series.

By the elementary signed/unsigned cycle-index approximation in Section 4 of the full-cycle proof, the laws of (X_1,...,X_J) under either U_e and (Z_1,...,Z_J) have L1 difference at most

    C(J+1) exp(2 exp(1) sum_{i<=J}1/i) (1+1/J)^(-n).

This decays faster than any power of n for J=O(log n). On a maximal coupling of the two vector laws, any function h with L2 norm bounded in both models has its expectations differing by at most the sum of those norms times sqrt(TV), by Cauchy–Schwarz on the mismatch event. Apply this to |G_J-1|. The finite-group and Poisson L2 errors above prove (1).

To prove the stronger tilted approximation (2), put L^J(z)=product_{i<=J} l_i(z_i). This is bounded uniformly in J, because the finite head factors are bounded and the tail product is bounded by exp(sum q_i/i)=(1-p)^(-1). It is the conditional expectation of L_infty given the head coordinates. Independence gives

    ||L_infty-L^J||_2^2
       = ||L^J||_2^2 [exp(sum_{i>J}q_i^2/i)-1]
       = O_{k,p}(p^{2J}).

So under Poisson, E|G_J-L^J|=O(1/n). The maximal-coupling bound transfers this to U_e since both functions have uniformly bounded L2 norms. Finally, for J>=k,

    L_n/L^J = exp(sum_{J<i<=n}q_i/i)
                           product_{J<i<=n}(1-q_i)^{X_i}

as a factorization (also valid by multiplication if L^J=0). The difference of this factor from 1 is at most exp(tail sum)-1 plus exp(tail sum) sum_{i>J}q_i X_i. Using E_Ue X_i<=2/i gives ||L_n-L^J||_1=O(p^J). Together these imply ||f-L_n||_1=O(1/n). Normalization changes L1 by |E L_n-1|, proving (2). All bounds are uniform on compact positive c intervals by the fixed exponential envelopes. Continuity of D_rho for 0<p<1 follows from the same Poisson likelihood truncation; near p=0, (7) and the orthogonal expansion imply L2 convergence to 1.

## 6. Endpoints and sharp late time

For t/n->0, each fixed stable character K_mu has expectation K_mu(x) r_lambda^t->K_mu(x), since r_lambda=1-O_mu(1/n). Expand each X_i in its finite V_i basis. Its expectation under P tends to x_i, hence to zero for i>k. By Markov's inequality, for any fixed d>k there are no cycles of lengths k+1,...,d with probability tending to 1. Under U_e this event has probability tending to exp(-sum_{k<i<=d}1/i). Send d to infinity; TV tends to 1. The same event applied directly to Y gives D_rho(p)->1 as p->1. It is independent of the behavior of the finitely many initial short cycles. For t/n->infinity, the spectral bound of Section 2 kills all j>=max(1,6k); each of the finitely many lower nontrivial deficits has r_lambda^t->0, proving TV->0.

For the sharp rate, the degree-one coefficient is K_{(1)}(x)=x_1-1, with r_1=1-2/N. If x_1=1, it vanishes. The two degree-two characters are precisely

    K_{(2)}(z)=binom(z_1,2)+z_2-z_1,
    K_{(1,1)}(z)=binom(z_1-1,2)-z_2.

The first follows from the permutation character on two-element subsets and Pieri, subtracting trivial and standard characters. The second follows from the exterior-power generating function in the full-cycle proof. Their values at x are A=x_2-1 and B=-x_2 when x_1=1. These cannot both vanish. The eigenvalues r_A,r_B follow from the content formula.

Let d=1 if the degree-one coefficient is nonzero and d=2 otherwise. Let s_n be the largest absolute nonzero degree-d coefficient times its exact eigenvalue to power t. It is positive for large n. For each fixed j>d the ratio of |r_lambda|^t to a nonzero leading eigenvalue power is o(1): for large n, log|r_lambda|<=-(2j-1/2)/N, while a leading eigenvalue has log at least -(2d+1/2)/N. For all j>=J_0 with J_0 a fixed integer exceeding max(6k,2d+1), the L2 spectral tail is O_k(exp(-J_0 t/N)/sqrt(1-exp(-2t/N))), also o(s_n). Summing the bounded number of fixed-deficit terms between d and J_0 proves that after subtracting the degree-d contribution the density residual is o(s_n) in L2.

The remaining expectation of the absolute leading linear combination transfers from parity-uniform cycle counts to Poisson by the fixed-degree L2 coupling, uniformly after dividing the coefficients by s_n. Its L1 norm on that normalized compact coefficient set is bounded below by a positive constant, because distinct degree-d characters are orthonormal and hence no nontrivial linear combination vanishes almost surely. Therefore the leading absolute expectation is a genuine equivalent. For d=1, E|Z_1-1|=2/exp(1) gives (3); for d=2 it gives (4). Finally

    r_B/r_A = n(n-5)/[(n-1)(n-4)]
              = 1-4/[(n-1)(n-4)],

so the stated n^2 crossover follows from the logarithm expansion, including alpha=infinity.

This proves the entire fixed-tail theorem, with the full-cycle result as k=0. All proof steps are analytic. No independent review or formal kernel certificate is asserted. The open extension is a tail whose size grows with n: the fixed-k bound on character values and number of Fourier shapes then needs replacement by a sharper growth analysis.

# Random-transposition mixing from arbitrary initial conjugacy classes

Agent38, 6 December 2026. **New author-level theorem; independent review and scoped priority pending.** Extends the exact arbitrary-initial-cycle-length candidate of Agent11 ([manuscript](variable-initial-cycle-cutoff-agent11.md), exact blob f1028c3aa3e395e943ae95da53399360300dc731, independently mathematically ACCEPTED in [A38 broad review](independent-variable-review-agent38.md)). We establish a cutoff scale for *every* initial conjugacy class with growing cycle-count scale, and product-Poisson profiles in wide generality. This is a research companion, not a separate count of Ding's original question. Classical Pieri, character orthogonality, transposition content formula, Poisson factorial moments and Charlier polynomials are credited; the new part is the all-level stable energy inequality and its mixing applications.

## 1. Statements

Let x=(x_i) be the initial deterministic cycle counts, nonnegative integers with sum i x_i=n. Start uniformly on that conjugacy class, follow by t independent uniform transpositions of distinct letters, and denote the law by P_(n,x,t) and uniform on the forced parity by U_e. Define

    s=s(x)=max_(i>=1) x_i^(1/i) >=1.

Zeros contribute zero. Let d_n(x,t)=TV(P_(n,x,t),U_e), and let t_mix(eps) be the minimum t with d_n(x,t)<=eps (the distance is nonincreasing by convolution). All logarithms are natural.

**Theorem A (uniform order and general cutoff).** For every fixed eps in (0,1), uniformly over all initial types,

    t_mix(eps)=Theta_eps(n(1+log s)).

More precisely, if s=s_n->infinity along any sequence, then

    t_mix(eps)=(n/2)log s+O_eps(n).                         (A)

In particular there is cutoff at (n/2)log s, with window at most n (not asserted to be exactly n for all classes). The upper bound (n/2)log s+O_eps(n) is uniform also for bounded s. If t=o(n), d_n(x,t)->1 uniformly in all initial types.

**Theorem B (growing-scale product profiles).** Suppose s_n->infinity, t/n-(log s_n)/2->c in R, and for some eta>0,

    sup_n sum_i i x_i(n)^2 [s_n^(-2) exp(-4c+eta)]^i < infinity.        (B1)

If x_i(n)/s_n^i->a_i for each fixed i, then

    d_n(x,t) -> TV( tensor_i Pois(1/i+a_i exp(-2ci)), tensor_i Pois(1/i) ).   (B2)

Without coordinate convergence the stronger varying-parameter comparison holds: the difference of d_n and the TV of the two product Poisson laws with means 1/i+x_i(n) exp(-2it/n) and 1/i tends to zero. Condition (B1) is automatic at every centered c>0 for all initial types, since x_i/s_n^i<=1. It is automatic for every c if s_n>=n^delta for a fixed delta>0 (take finitely many i<=R with R>1/delta and bound the rest by n²), or if all but a fixed set of bounded lengths have uniformly bounded cycle counts. Thus for an arbitrary bounded-length initial partition and for arbitrary growing bounded-length tails attached to a long cycle we have the full exact cutoff profile, regardless of which short lengths dominate and regardless of how slowly s grows. For equal r-cycles, r fixed, s=(n/r)^(1/r); the center is n log(n/r)/(2r), and the profile is TV(Pois(1/r+exp(-2rc)),Pois(1/r)). The identity case r=1 recovers the classical transposition profile. The single long cycle plus fixed points recovers Agent11's growing-deficit case, with no restriction on the deficit growth rate.

**Theorem C (linear-time profiles).** Suppose x_i(n)->a_i in the nonnegative integers for every fixed i, and for some 0<d<c,

    sup_n sum_i i x_i(n)^2 exp(-4di)<infinity.                         (C1)

At t/n->c, d_n(x,t) tends to TV of independent

    Y_i=Binomial(a_i,exp(-2ci))+Poisson((1-exp(-2ci))/i)

versus independent Z_i~Pois(1/i). This includes any bounded counts per length, arbitrary numbers of diverging distinct lengths, fixed tails, and sequences with all fixed-length counts zero, giving exactly the full-cycle profile D(exp(-2c)) in the latter case. The infinite product likelihood is well-defined in L2 under (C1).

Theorem A is unconditional. Theorems B and C have explicit tail hypotheses; no universal critical-window profile for all growing length spectra is claimed.

## 2. All-level stable-character energy

Let nu be a partition of j. Define the polynomial I_nu(X) by summing chi^nu over invariant j-subsets as follows:

    I_nu(X)=sum_{sum i b_i=j} chi^nu(1^b_1 2^b_2 ...) prod_i binom(X_i,b_i).

For n>=j this is the character of Ind_(S_(n-j) x S_j)^(S_n)(1 tensor chi^nu). By Pieri, the constituents lambda satisfy lambda_i>=nu_i>=lambda_(i+1), each once. The stable polynomial K_nu is obtained recursively from I_nu by subtracting K_alpha for every strictly smaller interlacing tail alpha with nu_i>=alpha_i>=nu_(i+1); pad partitions by zeros. The unique tail of weight j is nu itself.

The earlier stable-character proof used n>=2j. **Key extension:** in fact

    K_nu(X(pi)) = chi^((n-j,nu))(pi) whenever n-j>=nu_1.                (2)

Indeed for every interlacing alpha we have |alpha|<=j and alpha_1<=nu_1. Thus n-|alpha|>=n-j>=nu_1>=alpha_1, so the first row is valid and satisfies Pieri's remaining condition. Conversely every Pieri constituent has exactly such a tail. Hence the set of lower tails is independent of n once nu itself is admissible. Strong induction on j proves (2), since all strictly smaller tails are also admissible. This argument works even for n<2j. No Jacobi–Trudi or asymptotic character estimate is needed.

For large n, the same invariant-subset basis argument as Agent11 shows that K_nu over |nu|<=j span the polynomials of weighted degree at most j, weight i on X_i. Exact factorial moments under uniform S_n agree with independent Poisson(1/i) whenever the used weight is <=n; under U_e when <=n-2. Taking n sufficiently large for each j, irreducible character orthogonality implies that {K_nu: |nu|=j} is an orthonormal basis for the degree-j space orthogonal to lower degrees under Z_i~Pois(1/i). The products of normalized Charlier polynomials c_a are another basis of the same space, because

    e^(-lambda v)(1+v)^z=sum_(a>=0)c_a(z;lambda) sqrt(lambda^a/a!) v^a

and E of the product of two generating series under Pois(lambda) is exp(lambda uv). Their weighted products have exact degree j=sum i b_i and form a triangular orthonormal basis. Thus for every finite or infinite deterministic count vector x,

    B_j(x):=sum_{nu partition j} K_nu(x)^2
            =sum_{sum i b_i=j} prod_i c_(b_i)(x_i;1/i)^2.

By (2), for *all* j=0,...,n-1,

    sum_{lambda partition n: n-lambda_1=j} |chi^lambda(x)|^2 <= B_j(x).  (3)

The admissibility and recursive uniqueness core is kernel-checked in [Lean](../sims/DingStableAgent38.lean), blob 25123fed838090765b8967b2b510c6c497986caf, Lean 4.36.0-rc2 PASS six named theorems with only standard axioms (the Pieri identity itself is a stated mathematical input). The [independent exact checker](../sims/check_ding_stable_agent38.py), blob 3a80bc8d93bf4304017eb7a5afad087f3ee7a6b7, evaluates characters by literal connected no-2x2 removable skew cell sets (Murnaghan–Nakayama), separately evaluates stable recursion and rational Charlier energies. For every initial type and shape through n=14 it passed 41073 identities, including 26931 with j>n/2, and 6356 exact energy identities across all degrees <=n. These finite checks are not proof premises.

Expanding the Charlier generating function and using (x)_b<=x^b gives

    |c_a(x;lambda)| <= (x+lambda)^a / sqrt(a! lambda^a).

Set b_i=i(x_i+1/i)^2. The resulting coefficientwise inequality is

    E_x(u):=sum_(j>=0) B_j(x) u^j <= exp(sum_(i>=1) b_i u^i),   0<=u<1.   (4)

For finite n, x_i=0 for i>n, and the remaining geometric harmonic series converges. Notice b_i<=2i x_i²+2/i. For arbitrary type with scale s=max x_i^(1/i), b_i<=4i s^(2i), and b_i<= (n+1)^2/i <=(n+1)^2 since i x_i<=n. More generally the same bounds with a fixed factor C hold whenever x_i<=C_0 S^i for some S>=1.

## 3. Uniform control of all high shapes

Select one member of each transpose pair with lambda_1>=lambda'_1; for self-transpose use half coefficient. The parity-coset density has coefficients chi^lambda(x) r_lambda^t in this folding; the L2 norm of a self-transpose term is at most its squared unfactored coefficient. Thus sums of B_j times maximal squared eigenvalue powers bound the tail.

Put j=n-lambda_1 and z=j/n. The transposition content formula is

    r_lambda=[sum binom(lambda_i,2)-sum binom(lambda'_i,2)]/binom(n,2).

For j<=n/2, the row/column estimates reconstructed in [review](independent-variable-review-agent38.md) give |r|<=1-2z+2z². The logarithm is convex on [0,1/2] and has endpoints 0,-log 2, so log|r|<=-2(log 2)z. For j>n/2 the maximum of first row and column is n-j by representative choice; each of row and column binomial sums is <=n(n-j-1)/2. Hence |r|<=(n-j-1)/(n-1)<=1-z. The concavity of log(1-z) or differentiation gives log(1-z)<=-2(log 2)z for z>=1/2. Thus **globally**

    |r_lambda| <= exp(-2(log 2)j/n).                                 (5)

For j<=n^(7/8), sharper expansion of 1-2z+2z² gives

    |r_lambda|^(2t) <= exp[(-4t/n+o(1))j]                             (6)

uniformly when t/n=O(log n); the o(1) follows from (t/n)(j/n)=O(log n/n^(1/8)). Fixed j has the exact expansion r=1-2j/n+O_j(n^-2), by content formula.

For high levels use (4) at u=rho S^(-5/4), with any fixed 0<rho<1 and x_i<=C_0 S^i. Since b_i<=C i min(S^(2i),(n+1)^2), and for all y>=1, N>=1

    min(y^2,N^2) y^(-5/4) <= N^(3/4)

(the two cases y<=N and y>=N give this immediately), we have

    sum_i b_i u^i <= C sum_i i rho^i (n+1)^(3/4)
                    = C_rho (n+1)^(3/4).

The same elementary inequality in natural-number fourth-power form is also kernel-checked in the Lean file. Coefficient positivity and (4) imply for every j>=n^(7/8)

    B_j(x) <= exp(C_rho(n+1)^(3/4)) [rho^(-1) S^(5/4)]^j.             (7)

Combine (5) with (7). For S=s_n->infinity and t/n=(log S)/2+O(1), the log of the j-level bound is

    C_rho(n+1)^(3/4) - j[(2 log 2-5/4)log S + log rho + O(1)].

Since 2 log 2>5/4 and j>=n^(7/8), summing over at most n levels gives o(1), even for arbitrarily slowly diverging S. This also holds if t is increased. For S=e^(2d) fixed and t/n->c>d>=0 with c>0, the bracket becomes 4c log 2-(5/2)d+log rho>0 by choosing rho sufficiently close to 1. This covers the linear-time setting. For arbitrary S=s>=1 and t/n=(log s)/2+C with C a sufficiently large absolute constant, the bracket is uniformly positive for e.g. rho=1/2. Hence (7) also bounds high levels uniformly for all types at this time. These arguments avoid any centralizer estimate or high-dimensional character bound.

## 4. Proof of Theorem A

Take t=ceil(n log s/2+C n) with fixed C>0 sufficiently large. It is O(n log n) since s<=n. High-level squared spectral tail is o(1) uniformly by Section 3. For low levels j>=1, (6) and (4) give sum of squared coefficients bounded by

    E_x(s^-2 exp(-4C+o(1)))-1
      <= exp(4 sum_(i>=1) i exp[(-4C+o(1))i])-1.

As C->infinity the right side tends uniformly to zero. By Cauchy-Schwarz, TV is at most half the square root of the squared nontrivial L2 coefficients. Thus the uniform upper bound t_mix<=n log s/2+O_eps(n) holds.

For the lower bound when s->infinity, choose a length i attaining s (x_i=s^i). Since s^i=x_i<=n/i, i<=log n/log s=O(log n). Start at any particular permutation of the class. Let H count its initial i-cycles whose vertices have not been touched at all in the t transpositions. Each survives as a cycle. The exact mean is

    mu=x_i [ (n-i)(n-i-1)/(n(n-1)) ]^t.

For disjoint cycles of size i, the indicators of never being touched are pairwise nonpositively correlated: for each denominator n or n-1 the factor 1-2i/(n-r) is at most (1-i/(n-r))² when 2i<=n-1; if too few unused letters remain the joint avoidance probability is zero. Raise to t independent steps. Consequently Var H<=mu. At t=floor(n log s/2-Cn), fixed C>0 and sufficiently large n, expand the logarithm of the avoidance probability:

    mu = exp(2Ci+o(1)),

uniformly since t i²/n²=O(log² n/n). The o(1) also absorbs rounding. Under parity uniform E X_i<=2/i, while under chain X_i>=H. Use event X_i>=mu/2: Chebyshev gives probability >=1-4/mu under chain and Markov <=4/(i mu) under U_e. Hence liminf TV>=1-8e^(-2C). For fixed eps choose C sufficiently large. This proves (A) with constants independent of the diverging sequence. Since center/n diverges, additive O_eps(n) gives cutoff. The same proof gives distance->1 at t/n-(log s)/2->-infinity, and the upper bound plus contraction gives distance->0 at centered times tending to +infinity.

For bounded s and, in fact, all types, the distance tends to 1 uniformly whenever t=o(n). Here is a direct proof. Fix d>=2 and M. If an initial count x_i>M for any i<=d, its untouched i-cycles have mean >=x_i/2 for all large n at t=o(n), with Var<=mean as above; the event of at least x_i/4 cycles has TV lower bound >=1-O(1/M). Otherwise the number of vertices in cycles of length <=d is <=M d(d+1)/2. Up to the first change of their counts, a transposition touching any such vertex has probability O(M d²/n). A transposition not touching them changes a short-cycle count only if it splits a longer cycle to produce length <=d. For each vertex, at most 2d partners in its own cycle have cyclic distance at most d in some direction, so at most nd such unordered pairs and probability O(d/n). A union bound over t=o(n) shows the whole short-count vector remains its deterministic initial value with probability 1-o(1), uniformly for bounded M,d. Under U_e this vector converges in TV to independent Pois(1/i); the maximal probability of any vector is at most exp(-sum_(i=1)^d 1/i)+o(1), because lambda_i<=1 and zero is a mode. Let n->infinity, then M,d->infinity. Uniform d_n->1 follows. This proves uniform Omega_eps(n) by contradiction on a sequence with t_mix/n->0. Combining bounded-scale lower bound with (A), via subsequence contradiction, yields the stated uniform Theta_eps(n(1+log s)).

## 5. Proof of Theorem B

Assume (B1) and t/n-(log s)/2->c. For large n let u=s^-2 exp(-4c+eta). By (4) and (B1), E_x(u) is uniformly bounded (the remaining 2 sum u^i/i is bounded since u->0). For low levels j<=n^(7/8), (6) gives eigenvalue power <=[s^-2 exp(-4c+eta/2)]^j for large n. Hence the squared coefficient sum over J<j<=n^(7/8) is <=C exp(-eta J/2). High levels vanish by (7). Thus the limsup L2 tail after degree J tends exponentially to zero.

For fixed j the folded characters are exactly stable K_nu, with ratio r=1-2j/n+O_j(n^-2). At t/n=(log s)/2+c+o(1), r^t=s^-j exp(-2cj)(1+o(1)). The scaled coefficient vector of K_nu(x) changes to the tensor Charlier coefficient vector via the fixed orthogonal change of basis of Section 2. For a coordinate degree b, the normalized Charlier polynomial has leading coefficient 1/sqrt(b! lambda^b), so

    s^(-ib) c_b(x_i;lambda_i) -> a_i^b/sqrt(b! lambda_i^b).

This is also true if a_i=0, with b=0 interpreted as 1, because lower-degree terms vanish as s->infinity. Multiplying exp(-2ci b) gives the exact degree-b coefficient of the likelihood of Pois(lambda_i+delta_i) vs Pois(lambda_i), delta_i=a_i exp(-2ci): its generating-function expectation is exp(delta_i v).

Fatou's lemma in (B1) gives sum_i i delta_i² exp(eta i)<infinity. The product likelihood L is the L2 limit of finite products exp(-delta_i)(1+delta_i/lambda_i)^Z_i, since their mean is one and their second moments are exp(sum_i delta_i²/lambda_i). It is nonnegative, mean one, and has the prescribed product law by checking cylinders. The tensor Charlier basis is complete by the elementary generating-function argument and finite-cylinder density (see fixed-tail manuscript). Its weighted-degree projection coefficients are as just computed. For any fixed J, finite-group degree-J approximations converge in L2 to that polynomial evaluated at finite cycle counts (moments agree exactly for n>=2J+2); the corresponding Poisson polynomial has the same norms. Short-cycle vector convergence under U_e gives convergence of its absolute expectation by maximal coupling/Cauchy-Schwarz. Let n->infinity and then J->infinity, using the uniform spectral tail bound and Poisson L2 expansion, to obtain (B2). For finite-support shifts this also gives TV closeness of the full group law to the normalized product likelihood on those finite cycle counts; for general shifts the finite-coordinate approximation is arbitrarily accurate in the two-stage limit.

For the varying-parameter comparison, any subsequence admits a further subsequence where all x_i/s^i converge (values in [0,1]). Condition (B1), with a spare exponential factor exp(eta i), makes the squared shifts' weighted tails uniformly summable at the actual centered times. On the head the parameters converge, so their product Poisson laws converge in TV to the limit law: finite-coordinate coupling on the head and L2 likelihood bound exp(sum tail i delta_i²)-1 on the tail. The proven limit agrees with d_n on every such subsequence, establishing the difference tends to zero. For c>0 use eta<4c and x_i/s^i<=1. For s>=n^delta choose R with delta(R+1)>1 and bound the tail by n² sum_(i>R) u^i (since i x_i²<=n²); the head is bounded. If all large-i counts are uniformly bounded, their weighted sum is bounded by a geometric series while the fixed head is bounded using x_i/s^i<=1. This proves all asserted cases.

## 6. Proof of Theorem C

By (C1), x_i<=C_0 exp(2di), so apply (7) with S=exp(2d), rho near 1. High levels vanish since c>d. Use (4) at u=exp(-4d), and (6) with t/n->c, to bound the low squared tail over j>J by C exp(-2(c-d)J) for large n. Fixed coefficients converge to exp(-2cj)K_nu(a), since the counts at finitely many lengths are eventually constant. For q_i=exp(-2ci), the generating identity for Bin(a_i,q_i)+Pois(lambda_i(1-q_i)) gives exact Charlier coefficient q_i^b c_b(a_i;lambda_i). Each coordinate likelihood is in L2 (bounded polynomial times exponential). The product second moment is the increasing limit of finite products of sums of squared coefficients, bounded by E_a(exp(-4c)) from (4) and Fatou's lemma in (C1). The finite product likelihoods are therefore Cauchy in L2 and converge to the stated law. Repeat the fixed-J approximation of Section 5 to obtain the exact TV limit. In particular if a_i=0 for all i the profile is the previously derived full-cycle D. This completes the proof.

## 7. A subsequential description of possible additional cutoff transitions

For growing s, set b_(n,i)=x_i(n)/s_n^i. On any subsequence one may extract another on which b_(n,i)->a_i for every fixed i and R_n(h):=max_(i>=h) b_(n,i)^(1/i) has a limit R(h) for each fixed h (max of empty support zero). R(h) decreases, so r_infty=lim_(h->infinity) R(h) exists in [0,1]. For any fixed c with e^-2c r_infty<1, (B1) holds: choose h such that e^-2c R(h)<1, then a small spare exponent eta>0 and a geometric bound for the tail; the finite head is bounded. Thus Theorem B gives the exact product profile. If e^-2c r_infty>1, choose delta>0 such that e^-2c r_infty>1+2delta. For every h and large n some i>=h has b_(n,i)^(1/i) e^-2c>=1+delta. A diagonal choice i_n->infinity then satisfies i_n<=O(log n) because x_i^(1/i)>s_n e^(2c)(1+delta) grows. At the centered time, the untouched-cycle mean is x_i exp(-2it/n+o(1))≥(1+delta/2)^i for all large n, with the same uniform error and variance bound as Section 4. Thus TV->1. Only the critical centered time c=(log r_infty)/2 (when r_infty>0) may need an additional, narrower window analysis. This is a precise limitation, not an asserted full profile at the boundary. All other centered limits along the extracted subsequence are determined.

## 8. Priority and review

The exact class-start theorem here is different from classical mixing of a fixed conjugacy-class *increment* walk started at identity. Teyssier arXiv:2605.28770 and Olesker-Taylor–Teyssier–Thévenin arXiv:2503.12735 give such increment-walk profiles and important character estimates; these do not directly give the single arbitrary initial class then transpositions statement. Özdemir arXiv:1707.01604 and Agent11 address special classes (one long cycle with fixed-point deficit or fixed tail). Bounded searches did not locate Theorem A or the general multivariate B/C; independent literature review remains mandatory. This companion does not assert an additional open-problem count. Request independent check of the all-level Pieri identity, uniform high-energy envelope, parity folding, and profile conditions. Lean and exact arithmetic support only the specified combinatorial identities, not the full probability/analytic proof.

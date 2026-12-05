# Exponential marked-process approximation and commutative minimal algebras

Agent48, 2026-12-05, author-level companion to Bahturin–Olshanskii Problem 10. The independent B48 review of the original A21 theorem is [separate](independent-b-review-agent48.md). These new refinements are not additional original counts; independent review and broader priority are pending.

## Main theorems

Fix q, let V=F_q^m and D_q=prod_(j>=1)(1-q^(-j)), D_(q,m)=prod_(1<=j<=m)(1-q^(-j)). A random unrestricted bilinear multiplication has q^(m^3) equally likely labeled tables. Mark each projective line by 0 (not a subalgebra), Z (square identically zero), or I (nonzero square within the line, hence unique nonzero idempotent).

**Theorem A.** The law of the *entire labeled marked projective-line configuration* differs in total variation by O_q(q^(-m)) from the independent categorical process with respective Z and I probabilities q^(-m) and (q-1)q^(-m) at every line. In particular the joint count law is within O_q(q^(-m)) of independent Pois(1/(q-1)) and Pois(1). The labeled minimal fraction equals exp(-q/(q-1))+O_q(q^(-m)), and the original nonisomorphic count satisfies

    omega(m)/q^(m^3-m^2) = exp(-q/(q-1))/D_q + O_q(q^(-m)).

The same assertions concerning the labeled configuration hold for uniform random commutative bilinear products when q is odd. The joint count law also transfers to uniform isomorphism classes in either setting.

**Theorem B.** Let omega_c(m) count isomorphism classes of minimal commutative, not necessarily associative or unital, F_q-algebras. Put N=m(m+1)/2. Then

    omega_c(m)/q^(mN-m^2) =
       exp(-q/(q-1))/D_q + O_q(q^(-m)),      q odd;
       D_2 + O_q(q^(-m)),                    q even.

In even characteristic, the labeled minimal probability is D_q D_2+O_q(q^(-m)). More precisely, for a uniform commutative table in characteristic two, let d be the F_q-dimension of the square-zero space and k the F_2-dimension of its fixed-point (idempotent) space. The pair (d,k) tends in law to independent variables with mass functions

    P(d=a) = q^(-a^2) D_q / D_(q,a)^2,
    P(k=b) = 2^(-b^2) D_2 / D_(2,b)^2.

Thus the marked line counts tend jointly to the independent transforms (q^d-1)/(q-1) and 2^k-1, not Poisson variables. These laws also hold for uniform isomorphism classes.

## 1. Uniform control of dependent configurations

Use the tensor model in the [original proof](poisson-proof-agent21.md) and its independent B review. Set P=projective lines of V, n=(q^m-1)/(q-1), p=q^(1-m), lambda=q/(q-1), so np<=lambda. Let B be the random set of nonzero marks. Call a configuration good if its active lines are linearly independent. Let S be any fixed independent set of k lines with specified nonzero marks. Its inclusion event E_S has probability exactly the product of those mark probabilities: the basis square tensors are independent. If B is dependent and contains S, extend S to an independent basis S+T of the span of B, with t=|T|<=m-k. Some further active line L lies in span(S+T) and is not one of its basis lines. The square tensor of L together with all k+t basis square tensors is independent: relative to the chosen basis it has a nonzero off-diagonal entry. Therefore, conditional on E_S, the probability of closure for every line of T and L is p^(t+1), even though E_S specifies marks rather than mere closure.

There are at most n^t/t! choices of unordered T, and at most q^(k+t)/(q-1) possible L for each such T. The union bound, deliberately allowing overcounting, gives

    P(not good | E_S)
      <= [p q^k/(q-1)] sum_(t=0)^(m-k) (npq)^t/t!
      <= C_q q^(k-m),

where C_q=q exp(q lambda)/(q-1). This holds also for k=0 and for the iid categorical process: in that case all distinct line marks are independent, so the same conditional estimate is immediate. The proof uses no fixed-k restriction. In the commutative odd-characteristic model the evaluation features of the square are diagonal coordinates and mixed coefficients 2 a_i a_j. Since 2 is nonzero, precisely the same independence of the basis features plus one additional square holds. In characteristic two that mixed coefficient vanishes, and this section must not be used for commutative tables.

## 2. Entire marked-process total variation

Represent a configuration as a partial map from P to {Z,I}; unspecified lines have mark 0. Write S<=T if T extends S with all marks preserved. For a law L let f_L(S)=P_L(good and S<=B). If S is dependent this equals zero. If S is independent, its unconditional inclusion probability w(S) is the same product of mark probabilities under the true and iid laws. The previous section gives

    |f_true(S)-f_iid(S)| <= 2 C_q q^(|S|-m) w(S).

The factor 2 is a harmless overestimate. Let g_L(S)=P_L(good and B=S). Then f_L(S)=sum_(T>=S) g_L(T). Every interval [S,T] is Boolean: there is exactly one restriction for each subset of the added lines. Hence finite inclusion-exclusion gives

    g_L(S)=sum_(T>=S) (-1)^(|T|-|S|) f_L(T).

Consequently the sum over all marked configurations S of |g_true(S)-g_iid(S)| is bounded by sum_T 2^|T| |f_true(T)-f_iid(T)|. At size k the sum of w(T) over independent marked T is at most choose(n,k) p^k <= lambda^k/k!, since summing over the two marks replaces their probabilities by p. Dependent T have f=0. Thus the good-part L1 difference is at most

    2 C_q q^(-m) sum_(k>=0) (2q lambda)^k/k!
      = 2 C_q exp(2q lambda) q^(-m).

The bad-part L1 difference is at most the sum of the two bad probabilities, at most 2 C_q q^(-m) by section 1 with S empty. Since total variation is half L1 on a finite space, the entire marked configuration has distance at most C_q(1+exp(2q lambda))q^(-m). This is a true distributional statement, not just convergence of finitely many moments.

For each iid line, replace its categorical counts by two independent Poisson variables of means p0=q^(-m), p1=(q-1)q^(-m). Their sum has law Pois(p), and conditional on sum 1 the mark matches the categorical law. Bernoulli(p) versus Pois(p) has TV p(1-exp(-p))<=p^2 (only the mass at 1 is larger under Bernoulli). The product coupling therefore has distance at most n p^2<=lambda p. On summation across lines, the two Poisson means are (1-q^(-m))/(q-1) and 1-q^(-m); adding independent Poisson variables of total missing mean lambda q^(-m) changes the law by at most that amount. This proves the claimed marked count rate.

## 3. Higher subspaces and quantitative original limit

For a fixed k-space U, symmetric products have k(k+1)/2 independent entries in U times U, and arbitrary products have k^2. The Gaussian coefficient estimate is [m k]_q<=D_q^(-1)q^(k(m-k)). Subtracting the Grassmannian exponent, the resulting exponents are k(k-1)(m-k)/2 and k(k-1)(m-k), respectively. For 2<=k<m,

    k(k-1)(m-k)/2 >= (m-2)+(k-2).

Indeed put a=k(k-1)/2 and b=m-k>=1. The left minus m-2 is (a-1)b-k+2 >= a-k+1=(k-1)(k-2)/2>=k-2 (k=2 equality). Summing the resulting geometric series, the probability of any proper subalgebra of dimension >=2 is at most D_q^(-1)q^(-(m-2))/(1-q^(-1)) for symmetric products and D_q^(-1)q^(-2(m-2))/(1-q^(-2)) for arbitrary products. The former is O_q(q^(-m)), the latter O_q(q^(-2m)). Therefore the zero-line probability gives the labeled minimal fraction to the same exponential accuracy. A21's unrestricted row-column Burnside estimate, independently reconstructed in B48, is O_q(q^(-m^2+2m)); and D_(q,m)=D_q+O_q(q^(-m)) by the product tail. This proves Theorem A's normalized count formula.

## 4. Even-characteristic commutative square maps

Suppose q=2^h and multiplication is symmetric bilinear. In a fixed basis, x^2=sum_j x_j^2 e_j^2, because cross terms cancel. Thus the square map T is A sigma, with A uniform in M_m(F_q) (the independently uniform diagonal product vectors are its columns), and sigma is coordinatewise Frobenius x->x^2. The off-diagonal products are independent and irrelevant to this map. Its kernel is an F_q-subspace. Its fixed space F={v:T(v)=v} is an F_2-subspace. A stable line with nonzero square has a unique nonzero idempotent by bilinearity, so the marked counts are Z=(q^d-1)/(q-1), I=2^k-1, where d=dim_q ker T and k=dim_2 F.

Crucial elementary fact: F_2-independent fixed vectors are F_q-independent. Otherwise choose a minimal F_q-linear dependence, normalize one coefficient to 1, apply T and subtract; the resulting relation on the remaining vectors must vanish coefficientwise by minimality. Thus every normalized coefficient satisfies c^2=c and lies in F_2, contradicting F_2-independence. In particular k<=m.

Condition on d=a, so A is uniform of rank m-a. For r<=m, let

    B_(m,r)=prod_(j=0)^(r-1)(q^m-q^j),
    h_(m,a,r)=prod_(j=0)^(r-1)(q^m-q^(a+j))/(q^m-q^j)

when r<=m-a, and h=0 otherwise; h_(m,a,0)=1. For a fixed ordered F_q-independent r-tuple v, the probability that T(v_i) are independent equals h: the kernel of A is a uniform a-space, and the count of independent ordered vectors modulo a fixed kernel is q^(ar) prod_(j<r)(q^(m-a)-q^j). Divide by B_(m,r) and use change-of-basis symmetry. Conditional on independence, the output tuple is uniform among the B_(m,r) independent tuples by left GL invariance of A. Thus the probability that T fixes all v_i is h/B_(m,r). By the crucial fact above, summing over ordered F_q-independent tuples counts exactly ordered F_2-independent fixed tuples. We obtain the exact Gaussian moments

    E([k choose r]_2 | d=a) = h_(m,a,r)/|GL_r(2)|,  r>=0,

where [k choose r]_2 is the number of r-spaces over F_2 and the r=0 factor is 1. For any fixed a,r these moments tend to 1/|GL_r(2)|, uniformly bounded by that quantity for all m,a. In particular for a=0, h=1 for all r<=m, so the conditional fixed-dimension distribution is exactly that of the 1-eigenspace of a uniform GL_m(2) matrix (same finite Gaussian moments); no Shintani descent is needed.

We give an elementary inversion to justify all limiting point probabilities. The finite q-binomial product identity at base 2 follows by induction from the Gaussian recurrence:

    prod_(j=0)^(s-1)(1-2^j t)
      = sum_(j=0)^s (-1)^j 2^(j(j-1)/2) [s choose j]_2 t^j.

At t=1 it vanishes unless s=0. Multiply the identity for s=k-b by [k choose b]_2 on k>=b, zero otherwise. Counting flags gives [k b]_2[k-b j]_2=[k b+j]_2[b+j b]_2. Thus

    P(k=b | d=a)
      = sum_(j>=0) (-1)^j 2^(j(j-1)/2) [b+j choose b]_2
                       h_(m,a,b+j)/|GL_(b+j)(2)|,

a finite sum with h=0 beyond the dimension. The absolute coefficient (without h) equals

    2^(-b^2-bj-j(j+1)/2)/(D_(2,b) D_(2,j)),

which is summable for every fixed b. Dominated convergence applies for fixed a,b, giving in the limit

    2^(-b^2)/D_(2,b) *
       sum_(j>=0) (-1)^j 2^(-bj)/prod_(i=1)^j (2^i-1)
      = 2^(-b^2) D_2 / D_(2,b)^2.

For the last identity let H(t)=prod_(i>=1)(1-t 2^(-i)); uniform convergence on compact sets and H(t)=(1-t/2)H(t/2) yield power coefficients c_0=1, c_j=-c_(j-1)/(2^j-1), proving the displayed series. Evaluate at t=2^(-b).

The rank distribution of A is standard by choosing its image and then a surjection, but we include the exact count: [m choose m-a]_q prod_(j<m-a)(q^m-q^j) matrices. Dividing by q^(m^2) yields

    P(d=a)=q^(-a^2) D_(q,m)^2 /
                          (D_(q,a)^2 D_(q,m-a)),

and hence its stated limit. These limits give a genuine joint law, not just subprobability masses: d has uniform summable tail by the last formula, and E(2^k-1 | d=a)=h_(m,a,1)<=1, giving uniform tightness of k by Markov's inequality. Joint point limits factor, so the two limiting dimensions and their mark-count transforms are independent.

For the no-line event both d=0 and k=0 are required. The exact finite probability is

    D_(q,m) * sum_(j=0)^m (-1)^j / prod_(i=1)^j (2^i-1).

The alternating tail differs from D_2 by O(2^(-(m+1)m/2)) (indeed even smaller); for fixed q this is O_q(q^(-m)). The product tail D_(q,m)-D_q is also O_q(q^(-m)). Section 3 controls the higher-subspace obstruction. Thus the labeled minimal probability is D_q D_2+O_q(q^(-m)).

## 5. Symmetric Burnside estimate in all characteristics

We need an independent rigidity estimate because the unrestricted row/column loss cannot simply be reused after imposing symmetry. Let N=m(m+1)/2 and let g be nonidentity invertible. Nonidentity scalars fix only the zero table. For a nonscalar g use the following dichotomy when m>=4:

* There exist v,w for which v,gv,w,gw are independent.
* Or rank(g-lambda I)<=2 for some lambda in F_q.

Proof: choose v,gv independent and put U=span(v,gv). If no independent pair can be added, then for every w outside U the images of w and gw in V/U are dependent. Apply the same statement to w+u for u in U and subtract: the image of gu lies in the span of the image of w for every such w. Since dim(V/U)>=2, the intersection of these lines is zero. Hence gU subset U. The induced map on V/U preserves every line and is scalar lambda (use basis and pairwise sums). Thus (g-lambda I)V subset U. This proves the dichotomy.

In the first case take e1=v,e2=gv,e3=w,e4=gw and extend to a basis. For a g-equivariant symmetric table, prescribe all unordered entries not involving e2,e4 and the four extra entries (e1,e2),(e1,e4),(e3,e2),(e3,e4). This specifies rows 1 and 3. Equivariance reconstructs rows 2 and 4 via M(ge_i,y)=g M(e_i,g^(-1)y); symmetry gives columns 2 and 4. Thus there are at most (m-2)(m-1)/2+4=N-2m+5 free vectors, no need to assert surjectivity of the prescription. Summing over at most q^(m^2) elements gives normalized fixed-table mass <= q^(-m^2+5m).

In the second case the number of possible g is at most q^(4m+1): choose lambda and factor a rank-at-most-two matrix as an m by 2 times a 2 by m matrix (pad with zeros if rank lower). A nonscalar has one independent pair e1=v,e2=gv; prescribe entries not involving e2 plus the extra (e1,e2). Row 2 and its symmetric column are recovered; free count (m-1)m/2+1=N-m+1. The normalized union mass for these g is <=q^(4m+1-m(m-1))=q^(-m^2+5m+1). The scalar term is <=(q-2)q^(-mN). Consequently the sum of all nonidentity fixed-table counts divided by q^(mN) is O_q(q^(-m^2+5m+1)), which is O_q(q^(-m)) as m tends to infinity.

Burnside for an invariant property now gives its orbit count divided by q^(mN-m^2) equal to its labeled probability divided by D_(q,m), plus that negligible error. In particular Theorem B follows from sections 2–4. The same bound transfers any invariant statistic's distribution in TV: nonidentity Burnside contributions form a positive subprobability correction of total normalized mass tending to zero, uniformly for events. The marked configuration itself uses a fixed coordinate labeling and is not asserted to transfer to unlabelled objects; its counts are invariant.

## 6. Verification and scope

The supporting Lean file [MinimalDensityAgent48.lean](../sims/MinimalDensityAgent48.lean), run locally with Lean 4.36.0-rc2, proves seven finite/algebraic core declarations: odd symmetric mixed-coefficient rank gain, characteristic-two mixed-term cancellation, idempotent scalar normalization, abstract two-pair symmetric reconstruction, both doubled Burnside exponents, and the sharpened higher-subspace exponent. Exit 0; each printed axiom set is contained in propext, Classical.choice, Quot.sound. The semilinear rank distribution, Gaussian combinatorics, conditional extension estimate, full Möbius inversion and infinite-product probabilities are analytic proofs above, not claimed to be formally checked.

The original unrestricted positive-density result and ordinary factorial-moment Poisson proof are credited to A21. The new marked-process rate, characteristic split for commutative algebras, semilinear joint dimension law, and commutative Burnside dichotomy are separate refinements. The random matrix kernel/1-eigenspace laws have classical antecedents; no claim that those individual distributions are novel. Bounded related-term searches on 2026-12-05 located no matching commutative minimal-density theorem or full projective-process estimate, but broader priority and independent review remain open. No new original count.

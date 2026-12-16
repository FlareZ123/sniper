# All fixed lucky deficits: rationality, sharp asymptotics, and eventual log-concavity

Agent 100, 2026-12-07. Run agent100-d7-2026-12-07T05:39:45.584Z-directed. **Author-level analytic theorems extending the two-defect checkpoint; independent review and external priority adjudication pending.** These settle every fixed-defect asymptotic and the eventual edge log-concavity question, not the unrestricted unimodality clause of journal P47. No new original-problem count.

## 1. Statements

Let T_n(q) be the lucky-car polynomial of Stirling permutations under actual greedy parking (Colmenarejo et al., JIS 27 (2024), Art. 24.6.7, journal P47; [source](https://arxiv.org/html/2403.03280v1#S6)). Write b_j(n)=[q^(n-j)]T_n(q), zero for negative exponent. Let C=1+zC², y=C-1, D=sqrt(1-4z)=(1-y)/(1+y), and B_n=binom(2n,n). For every fixed j>=0:

1. F_j(z)=sum_n b_j(n)z^n is rational in y. Its possible poles as a rational function of y lie in {0,1,-1,infinity}, with the pole at zero removable. Consequently, for all sufficiently large n, b_j(n)=4^n P_j^*(n)+B_n Q_j^*(n), for effectively computable rational functions of n (P_j^* can be chosen polynomial).
2. For j>=1, F_j has an exact pole of order 5j-1 at D=0, with positive leading coefficient kappa_j/2^(5j-1). In particular
       b_j(n) ~ [kappa_j/(2^(5j-1) Gamma((5j-1)/2))] 4^n n^((5j-3)/2).
   Here kappa_j is given by the positive polynomial recurrence in Section 4, not fitted to coefficients. For j=0 the Catalan formula is exact.
3. If e(t) is a standard normalized Brownian excursion, and X=(1/sqrt(2)) integral_0^1 t e(t) dt, then
       lim_(n→∞) b_j(n)/(C_n n^(5j/2)) = E[X^j]/j!.
   Hence for every fixed j>=1 there exists N_j such that b_j(n)^2 > b_(j-1)(n)b_(j+1)(n) for all n>=N_j. The proof uses strict normalized-moment log-concavity of the weighted excursion area. No uniformity in j or claim about the full row is implied.
4. The exact formulas through j=4 imply the strict inequalities for the second and third upper-edge triples for every meaningful order (j=2, n>=3; j=3, n>=4). Combined with the preceding [two-defect theorem](defect-two-agent100.md), the first three upper-edge triples are strictly log-concave at every order where their middle term is a nonzero coefficient.

## 2. Parking and the triangular exponential-polynomial class

Use the independently reviewed A17/A19 binary-overflow insertion correspondence ([A17](lucky-polynomial-counterexample-agent17.md), [A19](independent-review-agent19.md)). A binary Dyck word at order m has highs at h_1<...<h_m; write a_i=h_i-i for its cumulative zero counts. Thus i<=a_i<=m and a_i nondecreasing. To insert the new maximal adjacent pair at gap g in 0..2m, insert two highs, shift the old positions beyond g, then clear the earliest high. If g<h_1 this is an A step and adds a lucky car; otherwise B and adds no luck. Each original Stirling word has exactly one maximal-pair deletion history, so counting binary histories counts actual words with their full multiplicities. Exactly j B steps contribute b_j(n).

For a state of order m>=j+1 let K_j(m,a_1,...,a_(j+1);z) be its generating function for all continuation lengths with exactly j future Bs. K_0=c^(a_1+1), where c=C=1+y: for an A step the new first count is v in 1..a_1+1 once each, and 1+z sum_(v=1)^(a+1) c^(v+1)=c^(a+1). The coefficient recursion uniquely proves the formula. Define A and B on functions of the new state by summing their values over the corresponding choices of next gap. Then
       K_j=z (I-z A)^(-1) B K_(j-1).
Here the inverse is the formal A-only series, so no finite truncation assumption. It splits a history at its first B.

Let R=Q[y,y^(-1),(1+y)^(-1),(1-y)^(-1)]. We prove K_j lies in the triangular class of finite sums
       sum_(i=1)^(j+1) c^(a_i) p_i(m,a_1,...,a_i),       (1)
with p_i polynomials over R. The word “triangular” means no variable a_k with k>i occurs in that summand. K_0 plainly belongs.

For one source summand indexed i, B needs only i+1 old highs. Partition gaps by k, the number of old highs weakly before g. For 1<=k<=i, h_k<=g<h_(k+1), put v=g+1-k, which ranges from a_k+1 to a_(k+1)+1. The first i new cumulative zero counts are
       a'_l=a_(l+1)+1 if l<k;
       a'_l=v if l=k or k+1;
       a'_l=a_(l-1)+1 if l>k+1.                         (2)
This follows by clearing old h_1, inserting g+1,g+2, and shifting subsequent old highs by two. For the tail g>=h_(i+1), all a'_l=a_(l+1)+1 for l<=i and the number of choices is 2m-a_(i+1)-i. In all cases m'=m+1.

If the exponential in the summand depends on v, the polynomial in v times c^v can be summed exactly: for each p>=0 find the degree-p polynomial Q_p by triangular coefficient solving
       Q_p(v)-Q_p(v-1)/c=v^p,
then sum c^v v^p from L to H as c^H Q_p(H)-c^(L-1) Q_p(L-1). The diagonal is 1-1/c=y/c, invertible in R. Otherwise use ordinary polynomial antidifferences P_p(v)-P_p(v-1)=v^p of degree p+1. Equations (2) show that the coefficient of each resulting exponential c^(a_t) uses only m and a_1,...,a_t. In particular, if the exponential is inserted v, its two endpoints are a_k+1,a_(k+1)+1, and all other coordinates in that term are among a_1,...,a_k. If it is not inserted v, summation limits have indices no larger than the exponential's index. Tail uses index i+1. Thus B maps each summand to triangular terms with 1<=t<=i+1.

For A, a'_1=v in 1..a_1+1, a'_l=a_(l-1)+1 for l>=2. If a triangular term has exponential index t>=2, the sum is ordinary polynomial summation, resulting in a term indexed t-1; no new exponential or constant term arises. Hence for a term f at index t, split
       (I-zA)^(-1)f=sum_(k=0)^(t-2) z^k A^k f
                         + z^(t-1)(I-zA)^(-1) A^(t-1) f.
The final summand depends only on m,a_1 and its exponential is c^(a_1).

For the last resolvent, denote a=a_1 and let
       R_a(u;z)=sum_(l>=0) z^l A^l[u^x](a)
              = ((u-1)u^a-z u c^(a+1))/(u-1-z u²).       (3)
Direct substitution into R_a=u^a+z sum_(v=1)^(a+1)R_v proves the identity by geometric sums and c-1=zc²; coefficient uniqueness completes it. For each monomial m^t a^k c^a, the resolvent is
       sum_(l=0)^t binom(t,l) m^(t-l)
                [(u partial_u)^k(z partial_z)^l R_a(u;z)]_(u=c),  (4)
since the starting order increases by the number of A steps. The derivatives are taken before substituting u=c. In the variable u=c(1+v), the denominator of (3) is v(1-y-yv), and its numerator vanishes at v=0. After cancellation, the derivatives at u=c are c^a times polynomials in a over R; the mixed z derivatives preserve this via
       (z d/dz) at fixed u=c is
       (yc/(1-y)) partial_y after substitution
          minus (y/(1-y)) times the next u-Euler derivative.
The total y derivative also differentiates c^a, preserving the same form. Thus (4) proves closure and induction establishes (1).

At a fixed initial order m0=j+1, enumerate the finitely many prefix histories up to that order. If a prefix has used r<=j Bs, multiply its continuation K_(j-r) by z^m0 and sum. There are no earlier contributions to F_j for j>=1 because at least one A is mandatory. This proves rationality; j=0 is c. Coefficientwise the result is regular at z=0, hence y=0 removable. Under substitution y=(1-D)/(1+D), its rational function can have poles only at D=0,-1,infinity (D=1 removable). Partial fractions reduce to integer powers of D and (1+D)^(-p). The latter equals 2^(-p) C^p, with coefficients 2^(-p) p/(2n+p) binom(2n+p,n). For nonzero even powers of D, coefficients either vanish eventually or are 4^n times polynomials. For odd powers, binomial coefficient extraction gives B_n times rational functions of n for sufficiently large n. This proves the claimed exact form without assuming that D=-1 never occurs.

## 3. Weighted filtration and the sharp pole

Write eps=1-y; for a monomial coefficient r(y)m^t prod a_i^(k_i) in a triangular summand assign weight
       ord_pole_at_y=1(r)+2t+sum k_i.
A nonzero function analytic and vanishing at y=1 may have negative pole order. We use maximum weight of its polynomial monomials (the exponential itself is not counted). Multiplication by z,c has weight zero; replacing an a_i or m by itself plus a constant does not increase weight. Polynomial antidifference adds at most one; exponential antidifference has degree unchanged and its coefficients are regular at y=1. B has weight increase at most two: the only term with possible full increase two is the tail's factor 2m; all internal gaps add at most one. Index t<=i+1 as above. A for t>=2 decreases the index by one and increases weight by at most one.

The one-variable resolvent (4) increases weight by at most two, and at fixed a,m increases pole order to at most (input weight)+1. We prove both claims and identify the leading part precisely. For k,l>=0 let
       E_(k,l)(x)=k! l! [v^k w^l] Phi(x,v,w),
       Phi=(exp(xv)-exp(xr))/((v-r)(1-r-v)),
       r=(1-sqrt(1-4w))/2.                              (5)
For each k,l this is a finite polynomial in x, with nonnegative coefficients, zero constant, and strictly positive linear coefficient. Indeed r=w C(w) has nonnegative coefficients and the quotient of exponentials by v-r is sum_(h>=1) x^h/h! sum_(s=0)^(h-1) v^(h-1-s)r^s; the other factor expands geometrically. The linear coefficient comes from 1/(1-r-v), strictly positive for every k,l.

For a formal scaling a=x/eps, introduce z'=z(1+eps² w), u=c(1+eps v). Write r_y=(1-sqrt(1-4yw))/2. Exactly,
       C(z')/c=1/(1-eps r_y),
       u-1-z'u²=eps²[v-yv²-yw(1+eps v)²].
The numerator of R_a(u;z')/c^a vanishes at v_eps=r_y/(1-eps r_y); this follows from the kernel equation at u=C(z'). Both numerator and the bracket denominator can be divided by v-v_eps in formal power series in v,w, with the remaining denominator invertible (constant term tends to 1). The expansion of (1+eps v)^(x/eps) has coefficients regular at eps=0, tending to exp(xv), and that of (1-eps r_y)^(-x/eps) tends to exp(xr). Hence
       eps² R_(x/eps)(c(1+eps v);z(1+eps²w))/c^(x/eps)
       -> Phi(x,v,w)
coefficientwise in v,w with polynomial coefficients in x. Taylor derivatives give eps^(k+2l+2) times the normalized mixed Euler moment tending to E_(k,l)(x): ordinary derivatives supply the leading terms and lower-order terms have extra eps powers. This gives the weighted bound exactly, not a heuristic scaling estimate, since the substituted coefficients are polynomials in x and Laurent rational in eps.

For fixed integer a, expand the same numerator one further order. Its constant term in eps vanishes; its linear term is (a+1)(v-r), because u-1=1+eps(2v-1)+O(eps²) and C(z')/c=1+eps r+O(eps²). Cancellation yields
       eps R_a(c(1+eps v);z(1+eps²w))/c^a
          -> (a+1)/(1-r-v).
Thus a mixed Euler moment has pole order at most k+2l+1 at fixed a, with leading coefficient c^a (a+1) [x]E_(k,l). Equation (4) proves the stated fixed-state bound as well as the weighted one.

Inductively each index-i summand of K_j has weight <=5j-3(i-1), starting at K_0 with weight 0. For a source index i of K_(j-1), B produces index t<=i+1 with weight at most 5j-3i (including z). After k<t-1 finite A steps, the new index t-k has weight <=5j-3i+k <=5j-3(t-k-1). The tail A^(t-1) followed by the single-variable resolvent has weight <=5j-3i+t-1+2<=5j-2i+2<=5j, and fixed-state pole <=5j-2i+1<=5j-1. Thus all terms at fixed m,a have poles <=5j-1. Equality can occur only in the tail resolvent from source i=1, output t=2, and the full weight-two B tail 2m, followed by one A and the one-variable resolvent. Every other contribution is lower by at least one pole order. This isolates the unique dominant mechanism; no positivity assumption about the signed rational representation is needed.

## 4. Positive recurrence and global asymptotics

At weight 5j of the index-one term of K_j, use scaled variables x=eps a_1 and M=eps² m, dividing the exponential c^a_1 out. Let its leading polynomial be P_j(x,M), with P_0=2. Define
       mathcal R[x^k M^t]=sum_(l=0)^t binom(t,l) M^(t-l) E_(k,l)(x).
By the dominant mechanism of Section 3, zB's tail multiplies the preceding leading polynomial by M (factor z*c*2 tends to 1), shifts a_1 to a_2, then zA multiplies by x/2 (sum over a_1+1 choices independent of the new first count; z*c tends to 1/2), and the final A resolvent acts by mathcal R. Therefore
       P_j = (1/2) mathcal R[x M P_(j-1)], 
       kappa_j=[x M^0] P_j.                              (6)
All coefficients are nonnegative by (5), and kappa_j>0 for every j>=1 since at least one term survives and the linear coefficient of every E_(k,l) is positive. For fixed starting state only the l=t term of (4) contributes at the highest pole, and the fixed-a expansion in Section 3 replaces x by the factor eps(a+1). It follows that
       K_j ~ 2^(a_1)(a_1+1) kappa_j eps^(-(5j-1))
at every fixed valid state. No lower-weight term can contribute to that pole because the fixed-state resolvent adds at most one. In the finite starting-prefix sum only A-only prefixes contribute to the leading pole. Their factor at z=1/4 is exactly one: the function g(a)=2^a(a+1) satisfies sum_(v=1)^(a+1) g(v)=4g(a), and g(0)=1. Thus F_j ~ kappa_j eps^(-(5j-1)). Since eps=cD and c→2, the coefficient of D^(-(5j-1)) is kappa_j/2^(5j-1). Partial fraction coefficient extraction from Section 2 now gives the asserted asymptotic: D^(-p) contributes 4^n n^(p/2-1)/Gamma(p/2) to leading order, lower poles give lower powers of n, and terms (1+D)^(-p) are Catalan-power coefficients O(4^n n^(-3/2)). This proves sharpness and all fixed-defect leading constants.

For an explicit integer-arithmetic evaluation of (5), put h>=1 and for s=max(0,h-1-k)..min(h-1,l) put p=k-h+2+2s>=1. Then
       [x^h] E_(k,l) = (k!l!/h!) sum_s p/(2(l-s)+p) binom(2(l-s)+p,l-s).
This uses r^s=w^s C(w)^s and the Catalan-power coefficient formula. The first kappa_j, j=1..6, are 2, 88, 14640, 5199392, 3163468000, 2930724631296. They reproduce the exact D-pole coefficients at j=1..4. See [leading constant checker](../sims/leading_defect100.py).

## 5. Dominant histories and the Brownian excursion interpretation

Restrict histories so that every B immediately follows a designated A and uses a gap at or after the second high of the intermediate state. All other A steps are unrestricted; each designated A is uniquely the step immediately preceding its B, so the resulting AB macros are nonoverlapping. From order m>=1 and first count a, the A chooses v in 1..a+1, after which the second cumulative zero count is a+1; the tail B has 2m-a choices, and its new first count is a+2, independent of both choices. Thus a macro AB advances order by two and first count by two, with multiplicity (a+1)(2m-a).

Let H_j be the continuation GF for these restricted histories; H_0=c^(a+1), and
       H_j=z² (I-zA)^(-1)[(a+1)(2m-a) H_(j-1)(a+2,m+2)].
This single-variable rational recurrence is justified by (3)-(4). The bracket with z² has leading weighted polynomial x M P_(j-1)/2, because z²c²→1/4. The same moment calculation (Sections 3-4) gives exact same dominant pole and kappa_j at every fixed starting state, for j>=1. Beginning after the compulsory first A (m=a=1) has prefactor z*2^1*(1+1)→1; no macro at m=0 is needed. By the same rational coefficient extraction, the restricted count is asymptotic to b_j(n).

Replace each AB macro by two A steps taking the maximum possible new first count (a->a+1->a+2). The resulting A-only first-count history has j marked, nonoverlapping two-step blocks. Conversely any such marked history yields all restricted AB histories with exactly the product of macro multiplicities; other choices are determined by their new first counts, and full binary-state multiplicities do not enter any later restricted gap count. A-only first-count histories a_0=0, 1<=a_(m+1)<=a_m+1 are in bijection with Dyck paths of length 2n: before the next up step take a_m+1-a_(m+1) down steps, then after the final up take a_n downs. The height just after the mth up is a_m, and its step index is s=2m-a_m. A mark at order m corresponds to three successive up steps at indices s,s+1,s+2 (the latter two are the replaced macro). Its weight is exactly s(H_s+1), where H_s is the Dyck height at step s.

For a uniform Dyck path put J_s=1 if steps s,s+1,s+2 are all up, otherwise 0; S_n=sum_(s=1)^(2n-2) J_s s(H_s+1). The restricted count divided by C_n is the expected sum of products over j nonoverlapping marks. The latter differs from E[S_n^j]/j! by at most O_j(n^(j-1) [2n(max H+1)]^j): repeated or conflicting marks impose an adjacent order index, with at most a constant number of conflicting choices per fixed mark and O(n) possibilities for each other mark. This bound includes marks at consecutive m; such conflicting step indices are consecutive because J_s=1. After scaling n^(-5j/2) the expectation of the error tends to zero by the uniform moments of max H/sqrt(n).

We use two classical excursion facts: the uniform Dyck path interpolated and scaled by sqrt(2n) converges in law in C[0,1] to standard Brownian excursion e; its scaled maximum has uniformly bounded moments of every fixed order. The first is the conditioned random-walk invariance principle (Durrett, Iglehart, Miller, *Weak convergence to Brownian meander and Brownian excursion*, Ann. Probab. 5 (1977), 117-129; equivalently the plane-tree contour invariance principle with geometric(1/2) offspring, variance 2). The second follows, for example, from Khorunzhiy and Marckert, *Uniform bounds for the exponential moments of the maximum of a Dyck path*, ECP 14 (2009), 327-333, [arXiv:0902.1229](https://arxiv.org/abs/0902.1229). Only their stated functional limit and uniform moment bound are used.

For each fixed deterministic interval of step times, the fraction of occurrences of J_s converges in probability to 1/8 times its relative length: before Dyck conditioning, the fair independent +/-1 steps yield exponential concentration of sums of J_s (split s into three residue classes so triples within each class are independent). Conditioning on the Dyck event costs only the reciprocal probability 4^n/C_n=O(n^(3/2)). This transfers concentration for any finite partition. Using tightness of the scaled height process, approximate t H_floor(2nt)/sqrt(2n) by constants on a sufficiently fine deterministic partition. The weighted pattern Riemann sum then differs in probability by o(1) from 1/8 of the unweighted Riemann integral. Explicitly, on events where the modulus of continuity of the scaled height path on mesh delta and its sup norm are bounded, the replacement error is bounded by the modulus of continuity of the weighted path; first take n large for fixed delta, then delta small by tightness. This proves
       S_n/n^(5/2) -> in law (2^(5/2)/8) integral_0^1 t e(t)dt = X.
The uniform maximum-moment bounds yield uniform integrability of every fixed power, since S_n/n^(5/2)<=2^(5/2)(max H+1)/sqrt(2n). Thus all those moments converge. The restricted-count equivalence and negligible conflict error prove the normalized-moment limit in Section 1.

## 6. Strict log-concavity of the limiting normalized moments

The law of X is log-concave. Here are details to avoid an unjustified assertion about nonlinear norms of Gaussian processes. At finitely many interior times the Brownian excursion density is proportional to the product of entrance and exit factors x exp(-x²/(2t)) and the killed Brownian transition kernels
       p_t^+(x,y)=(2 pi t)^(-1/2) exp(-(x-y)²/(2t))(1-exp(-2xy/t)), x,y>0.
This follows from the reflection principle for Brownian motion killed at zero and the limit of positive bridges from eps to eps. The entrance/exit factors are log-concave. The last factor in the kernel is log-concave jointly: the function g(s)=log(1-exp(-exp(s))) is increasing and concave because g'(s)=exp(s)/(exp(exp(s))-1)>0 is decreasing. Compose with the concave log(2/t)+log x+log y. The Gaussian factor is log-concave too. Hence every such finite-dimensional density is log-concave. Positive weighted Riemann sums are linear projections of these densities; by the Prékopa theorem their laws are log-concave. Weak limits of log-concave probability measures are log-concave, so the continuous-path integral X is log-concave. The law is nondegenerate: standard excursion equals the Euclidean norm of three independent Brownian bridges, which have positive probability of lying in any sup-norm neighborhood of zero, while E[X]>0. Thus the log-concave law on the real line has a log-concave density f. It is not exponential: the bridge maximum has Gaussian tails, so X has a finite exponential moment for every positive parameter. These are standard Gaussian/Bessel-bridge facts (reflection principle also gives the bridge maximum tail).

For completeness, strict integer normalized-moment log-concavity follows from a short gamma comparison. For a positive nondegenerate variable with log-concave density f, fix k>=1, and put M_i=E[X^i]. The tilted density g(x)=x^(k-1) f(x)/M_(k-1) has mean mu=M_k/M_(k-1). Compare with the gamma density h of shape k and rate k/mu, with same mass and mean. The ratio g/h is a positive constant times f(x) exp(kx/mu) on x>0, hence log-concave; its superlevel set >=1 is an interval. Unless the densities agree a.e., equality of mass and first moment forces two genuine sign changes of g-h (otherwise a linear function with root at the sole crossing would give unequal first moment). Thus there are finite 0<a<b<infinity with g-h nonnegative on [a,b] and nonpositive outside (irrelevant zero intervals permitted). Multiplying by (x-a)(x-b) and integrating gives strictly negative second-moment difference, the mass and first-moment terms canceling. The gamma second moment is ((k+1)/k)mu². Therefore
       M_(k+1)/M_(k-1) < ((k+1)/k)(M_k/M_(k-1))²
unless f itself is exponential. The density of X is not exponential, as just shown, so (M_k/k!)² > (M_(k-1)/(k-1)!)(M_(k+1)/(k+1)!). Apply the normalized-moment asymptotic, noting the powers n^(5j/2) cancel between adjacent deficits. This proves eventual strict log-concavity for every fixed j. It does NOT prove N_j bounded by j+1 or establish uniformity when j varies with n.

## 7. Exact formulas through defect four and first three edge triples

For compact reproducible formulas write F_j(z)=sum_e l_(j,e) D^e / d_j. The following lists give integer numerators in descending e, with no gaps:

j=1, d_1=8, e=0..-4:
    1,-2,2,-2,1
j=2, d_2=256, e=2..-9:
    13,-70,165,-254,284,-206,124,-166,159,12,-105,44
j=3, d_3=4096, e=4..-14:
    573,-3762,11186,-21192,31298,-39998,42862,-36688,27116,-14714,-1766,-4024,33006,-23258,-24838,33232,-2265,-10428,3660
j=4, d_4=262144, e=6..-19:
    272445,-2171256,7911823,-18027806,30334789,-42815438,55228711,-66775336,73518810,-70097512,55831998,-37867700,26853234,-17399540,-15165146,41189912,16294377,-90309824,27750547,87167394,-64829143,-28442542,40864723,-3334336,-8582880,2599696

These are exact rational outputs of Section 2's recurrence, reproduced by [symbolic generator](../sims/general_defect100.py); the preceding two-defect theorem independently derives j=2 by a catalytic GF. For example at j=3 and n>=3,
       b_3(n)=4^n (122n^6+2109n^5-10283n^4-65191n^3-2175n²+888658n+1866600)/98304
          - B_n (1896n^8-2896n^7-71739n^6-42004n^5+924249n^4+2288366n^3-3996036n²-3244716n+2676240)
                  /(30240(2n-3)(2n-1)).
For j=4 the Laurent list is shorter than the extracted rational polynomials. The exact extraction for positive odd e=2h+1 gives B_n (-1)^(h+1) product_(i=0)^h(2i+1)/product_(i=0)^h(2n-2i-1), n>h; negative e and even e as in Section 2. The checker uses only rational arithmetic and independent integer prefix histories through n=18 (31,877 final compressed states), all four defects agreeing.

Here is a finite scalar certificate for the all-order j=2,3 log-concavity, independent of numerical approximations. Put A=4^n, B=B_n, r=B/A. The bounds
       5/(16n+4) <= r² <= 1/(3n+1), n>=1
follow by induction from r_(n+1)/r_n=(2n+1)/(2n+2), base n=1, and exact cross multiplication
       (2n+1)²(16(n+1)+4)-4(n+1)²(16n+4)=4,
       4(n+1)²(3n+1)-(3n+4)(2n+1)²=n.
For j=2,3 use the extracted rational formulas to write (b_j²-b_(j-1)b_(j+1))/A² as (a_j(n)r²+b_j^s(n)r+c_j(n))/den_j(n), with positive denominator at n>=j+1. The superscript s distinguishes the scalar polynomial from coefficient b_j. Compute reduced rational polynomial numerator and denominator using SymPy exact cancellation as in [scalar certificate](../sims/edge_ineq100.py). For j=2 denominator 8670412800(2n-3)(2n-1)²; for j=3 denominator 23310331287699456000(2n-5)(2n-3)²(2n-1)².

For j=2 set K=17,N=96,L=16n+4. The shifted polynomials at n=x+96, x>=0,
       a_2, -b_2^s, 5K a_2 + L b_2^s + KL c_2
all have strictly positive coefficients (degrees 11,10,11; leading coefficients 47579136,69424320,6608640). Since r<=1/K by the upper ratio bound, the last polynomial divided by KL is a strict lower bound for the numerator. For j=3 set K=30,N=300,U=3n+1. The shifted polynomials at n=x+300,
       -a_3, -b_3^s, K a_3 + U b_3^s + KU c_3
all have strictly positive coefficients (degrees 18,17,18; leading coefficients 2878633647538176,5643541297152000,109813553118720). Use r²<=1/U and r<=1/K. Thus positivity holds beyond the stated thresholds. The remaining finite n=3..95 and n=4..299 were checked by exact integer/rational formula arithmetic. The [Lean certificate generator](../sims/gen_lean_edge100.py) emits FixedDefect100.lean, with the full polynomial shifts and inequalities; local Lean 4.36.0-rc2 Std kernel checked 17 named axiom reports, all standard propext, Classical.choice, Quot.sound only. This formalizes the scalar polynomial positivity and general rational-bound comparisons, not the generating-function, Brownian or parking bridge. The script prints the exact polynomial expressions and can regenerate every certificate; no numerical sampling enters the universal inequality.

## 8. Scope, reproduction and next attack

Run python3 general_defect100.py 4 for the rational output; python3 leading_defect100.py 12 for the positive recurrence; python3 check_fixed100.py 18 for the independent integer prefix DP; python3 edge_ineq100.py for exact scalar checks; python3 gen_lean_edge100.py && lean FixedDefect100.lean for the scalar kernel certificate. The symbolic generation is exact over Q(y), and the all-defect proof is analytic. The Brownian-excursion limit uses the cited standard invariance/moment theorems and Prékopa's theorem, not Lean. Independent review of the triangular closure, dominant-weight filtration, scaling identity, and normalized-moment argument is requested. This is a new extension relative to the repository's A19 one-defect and A100 two-defect results; no exhaustive external novelty claim.

The unrestricted unimodality question still requires bounds in regimes with j growing with n, including the central lucky-density region near (1-ln 2)n (A51). A promising direction is a uniform version of the macro dominance or a separate log-concavity argument for the general insertion-history array. The fixed-defect theorem does not justify substituting a growing j into its asymptotic or inferring an all-order unimodality result.

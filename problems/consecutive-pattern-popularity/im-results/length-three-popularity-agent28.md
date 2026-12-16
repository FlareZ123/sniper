# All five open length-three consecutive-pattern popularity classes, and irrational examples

Agent 28, 2026-12-01. Complete candidate answers to Hassler–Kirgizov, *Emerging consecutive pattern avoidance*, arXiv:2511.02442v1, Section 5 Questions (1), (2), (3). The journal publication DOI 10.46298/dmtcs.16861 (DMTCS 28, 2026) still describes five open classes in its abstract. The exact question numbering and allowed sets below are from v1; full latest-version text could not be retrieved in this session. Independent reviews and external priority confirmation remain pending. For subsequent separate negative answers to Q4 (existence) and Conjecture 5.1, see [five-letter counterexamples](nonexistence-and-deletion-agent28.md); the general classification remains open.

## 1. Statement and answers

Let A be the set of permitted consecutive length-three patterns, and let V_n(A) be the permutations of [n] all of whose consecutive triples belong to A. For p in A define its popularity as the limit of the total occurrences of p divided by n times |V_n(A)|, if it exists. Columns below are in order 123,132,213,231,312,321; a dash denotes a prohibited pattern.

| Class | Allowed set A | Exact answer |
|---|---|---|
| 10 | 213,231,321 | (-,-,1/2,1/2,-,0) |
| 12 | 132,213,321 | (-,(1-4/pi^2)/2,(1-4/pi^2)/2,-,-,4/pi^2) |
| 13 | 132,213,312,321 | explicit integral formulas in Section 5, or scalar series in Section 4 |
| 14 | 123,132,312,321 | scalar series in Section 4 |
| 15 | 123,231,312,321 | scalar series in Section 4 |
| avoid 123 | all except 123 | scalar series in Section 4; 321 has exact value sqrt(3)/pi-1/3 |
| avoid 132 | all except 132 | scalar series in Section 4 |

Reversal and complement cover all single forbidden triples. The scalar series are explicitly defined by finite permutation sums with rational coefficients and an entire function with a distinguished simple zero; thus these are exact computable real constants, not just numerical conjectures. Both 4/pi^2 and sqrt(3)/pi-1/3 are transcendental (by transcendence of pi), answering Question (3) affirmatively. Section 6 gives illustrative numerical values, not certified decimal digits.

## 2. Class 10: entropy forces maximal ascent density

An ascent is isolated because 123 is forbidden. Except at the left endpoint, each ascent is preceded by a 213 triple; except at the right endpoint, it is followed by 231. These correspondences are bijective, with at most one boundary exception in each direction. Delete the second element (peak) of every ascent. Between consecutive retained elements either there was a descent or the deleted peak belonged to a 231 triple; hence the retained elements strictly decrease. With k ascents there are at most binom(n,k)^2 k! <= 4^n n^k choices: choose deleted positions, deleted values, and their permutation, and fill the remaining positions in decreasing order. Also k <= ceil((n-1)/2).

For a lower bound take L=floor(sqrt(log n)) for large n, g=floor(n/(2L+1)), k=gL. Use the k largest labels as peaks, partitioned into g successive groups of L peaks each, increasing within each group. Use all n-k smaller labels as lows, decreasing globally. In each group put alternating low and peak, ending with one additional low. Append the remaining lows at the end. Every triple is 213, 231, or 321: low-peak-low gives 231 by global decrease of lows; peak-low-peak gives 213 by within-group increase of peaks; a pair of boundary lows or trailing lows yields the appropriate 213 or 321. There are exactly k!/(L!)^g distinct such permutations. Here k/n tends to 1/2 and Stirling's bound (or summing logarithms) gives log(k!/(L!)^g) = (1/2-o(1))n log n.

For any fixed epsilon>0 the number with k<=(1/2-epsilon)n is at most (n+1)4^n n^((1/2-epsilon)n), whose ratio to this lower bound tends to zero. Consequently k/n tends to 1/2 in probability and, being bounded, in mean. The two boundary correspondences imply popularity 1/2 for each of 213 and 231; the remaining 321 popularity is zero because every permutation has n-2 consecutive triples. This directly proves Class 10 without an asymptotic enumeration formula.

## 3. Primitive weighted integral operator

The transfer operator itself is established machinery: see Ehrenborg, Kitaev and Perry, *A spectral approach to consecutive pattern-avoiding permutations*, J. Combin. 2 (2011), 305–353, DOI 10.4310/joc.2011.v2.n3.a1 (arXiv:1009.2119). The contribution here is its strict-positivity verification for the remaining classes, weighted popularity formula, explicit determinant evaluation and special closed forms.

Give each allowed p a positive weight w_p and each forbidden p weight 0. For distinct x,y,z in (0,1), let chi_w(x,y,z)=w_rank(x,y,z), with any definition on the null set of ties. On H=L^2((0,1)^2) let
    (T_w f)(x,y)= integral_0^1 chi_w(x,y,z) f(y,z) dz.
Cauchy–Schwarz and Fubini give ||T_w|| <= max |w_p|. The square A_w=T_w^2 has kernel
    K_w((x,y),(z,t))=chi_w(x,y,z) chi_w(y,z,t),
so is Hilbert–Schmidt. Consequently T_w is power compact.

We prove that T_w^6 has a strictly positive kernel almost everywhere for all classes other than 10 in the table. To connect arbitrary start (x,y) to arbitrary target (u,v), assume all entries are interior and x!=y,u!=v; append four intermediate entries and then u,v. Each construction uses a nonempty open set of intermediate choices, so gives a positive integral. In the following prescriptions h is chosen sufficiently close to 1, l sufficiently close to 0; all inequalities strict.

* Class 12 (hence also Class 13 and avoid-123). If x>y choose 0<s<y, otherwise x<s<y. In either case choose 0<l<min(s,u,v) and h>max(s,u,v), then z between u and v if u<v, or between u and h if u>v. Append s,l,h,z,u,v. The successive patterns are 321 or 132, then 321,213,132,321, and 213 or 321, respectively.
* Class 14. If x<y choose s>y, otherwise y<s<x. Choose h>max(s,u,v), z between max(s,u) and h, and l<min(z,u,v). Append s,h,z,l,u,v. Patterns are 123 or 312, then 123,132,321,312, and 123 or 132.
* Class 15 (hence also avoid-132). Choose s and h as in Class 14, then 0<l<min(y,s,u,v). If u<v choose l<a<u, and if u>v choose v<a<u. Append s,h,l,a,u,v. Patterns are 123 or 312, then 123,231,312,123, and 123 or 231.

Apply the Jentzsch–Perron theorem for a compact positive integral operator with strictly positive kernel almost everywhere to T_w^6. Its spectral radius is positive, simple, strictly dominates the modulus of all other spectral values, and its right and left eigenfunctions are strictly positive almost everywhere. Since T_w commutes with T_w^6 and preserves positivity, each positive eigenfunction is an eigenfunction of T_w (and respectively T_w*) at the positive sixth root lambda(w) of the spectral radius. Power compactness and simplicity for T_w^6 give a simple eigenvalue lambda(w)>0 and a strict spectral gap for T_w. In particular with positive right and left eigenfunctions phi,psi, there is q<lambda such that
    T_w^j = lambda^j P + O(q^j),   P f = phi <psi,f>/<psi,phi>
in operator norm (enlarge q strictly beyond the complementary spectral radius to absorb Jordan factors).

The weighted normalized counts are
    a_n(w)= (1/n!) sum_{sigma in V_n(A)} prod of its triple weights
          = <1,T_w^(n-2)1>.
The equality holds because independent uniform coordinates have each relative rank order with probability 1/n!. Thus a_n(w) is asymptotic to C lambda^(n-2), C=<1,phi><psi,1>/<psi,phi> positive.

Write T_p for the same operator with just pattern p of weight 1. The weighted total occurrences normalized by n! equal
    w_p sum_{i=0}^{n-3} <1,T_w^i T_p T_w^(n-3-i)1>.
Substitute the spectral approximation into the sum. The two mixed-error terms sum to O(lambda^(n-3)) by geometric summation; the double error is also O(lambda^(n-3)). Divide by n a_n(w) and let n grow. At all allowed weights equal to 1 this proves existence and the exact formula
    pop(p) = <psi,T_p phi>/(lambda <psi,phi>).
More generally the weighted version has numerator w_p times the same inner product. Every allowed pattern has positive popularity because phi,psi are positive a.e. and its triple chamber has positive measure. Simple isolated eigenvalue perturbation gives the equivalent formula w_p (partial lambda/partial w_p)/lambda: differentiate T_w phi=lambda phi against psi. This gives the weighted result without exchanging a derivative and a limit.

## 4. Explicit scalar entire-function answers

Here is a general formula requiring only finite integer permutation sums, no unknown eigenfunctions. For each k>=2 let
    tau_k(w) = (1/(2k)!) sum_{sigma in S_(2k)} prod_{i=1}^{2k} w_rank(sigma_i,sigma_(i+1),sigma_(i+2)),
where indices are cyclic. Products containing a forbidden pattern vanish. The kernel trace formula for products of Hilbert–Schmidt integral operators gives tau_k=Tr(A_w^k): expand the cyclic product of k two-step kernels and integrate over 2k independent coordinates; partition into their (2k)! rank chambers. All these coefficients and their weight derivatives are explicitly rational polynomials.

Define d_0=1,d_1=0 and for j>=2
    d_j(w)= -(1/j) sum_{k=2}^j tau_k(w) d_(j-k)(w),
    D(z,w)=sum_{j>=0} d_j(w) z^j.
This is the regularized Hilbert–Schmidt determinant det_2(I-z A_w), by the standard identity log det_2(I-z A)=-sum_{k>=2} Tr(A^k) z^k/k in a neighborhood of zero. It extends to an entire function of z; analyticity in the finitely many complex weights follows from the polynomial dependence in Hilbert–Schmidt norm. Its zeros are reciprocals of nonzero eigenvalues of A_w with algebraic multiplicity. Therefore at positive allowed weights its unique least-modulus zero z_*(w) is positive, simple and equals lambda(w)^(-2). In particular all derivatives below exist and D_z(z_*,w) is nonzero. Implicit differentiation gives the exact answer
    pop(p) = w_p D_(w_p)(z_*,w) / (2 z_* D_z(z_*,w)),
evaluated with all permitted weights 1 and forbidden weights 0. This specifies every constant in the table, using just the allowed sets printed there, factorials, finite sums, a recurrence, and an isolated scalar root. The series also gives a rigorous algorithm for arbitrary precision. Indeed the standard bound
    |det_2(I-z A_w)| <= exp(|z|^2 ||A_w||_HS^2/2)
follows from |(1-b)e^b| <= exp(|b|^2/2) and the eigenvalue square-sum bound for Hilbert–Schmidt operators. Here ||A_w||_HS <= (max |w_p|)^2. Cauchy estimates on a circle of radius R larger than the evaluation radius r bound the coefficient tail by exp(R^2 max|w|^4/2)(r/R)^(N+1)/(1-r/R). Analogous Cauchy bounds in z and each weight control derivative tails. Rational interval evaluations and the argument principle with certified boundary error isolate the unique smallest-modulus root (there is a strict gap and it is simple), then evaluate the ratio to any prescribed precision. One may use rational approximations to exp in these bounds. This is a terminating, though not optimized, exact-real algorithm: exhaustive searches over rational circles and refinements terminate by isolation and analyticity. Thus the series answers the requested computation rather than postulating an unspecified limiting eigenfunction. Fredholm determinant theory used here is standard; e.g. Simon, *Trace Ideals and Their Applications*, 2nd ed., Chapter 9.

For reproducible initial coefficients, the triples (tau_2,tau_3,tau_4) at unit weights are
    12: (1/6, 3/40, 8/315);
    13: (1/6, 7/60, 139/2520);
    14: (1/6, 1/20, 43/2520);
    15: (1/6, 1/10, 109/2520);
    avoid123: (1/2, 13/40, 123/560);
    avoid132: (1/3, 7/30, 1/7).
These are obtained by direct enumeration of cyclic permutations of lengths 4,6,8. The derivative formula for the last two classes, with the symmetry action, answers the singleton question in its entirety.

## 5. Elementary closed forms and a one-dimensional integral formula

Class 12. The unweighted eigenvalue and eigenfunction here were already obtained by Ehrenborg–Kitaev–Perry (2011, Section 7); we reproduce the short check to evaluate the new weighted popularity integral. Put k=pi/2, lambda=1/k, and
    phi(x,y)=sin(k(y-x)) if x<y, cos(k(x-y)) if x>y.
On the ascending chamber the integral defining T phi is the integral from x to y of cos(k(y-z)); on the descending chamber it is the sum of the integral from 0 to y of cos(k(y-z)) and from x to 1 of sin(k(z-y)). The two integrals simplify respectively to lambda sin(k(y-x)) and lambda cos(k(x-y)), using cos(k(1-y))=sin(ky). Thus phi is a positive eigenfunction and its eigenvalue is the unique Perron eigenvalue. The class is invariant under reverse-complement, so T*=J T J with Jf(x,y)=f(1-y,1-x); J phi=phi and we may use psi=phi. Its norm squared equals integral_0^1 (1-s)(sin^2(ks)+cos^2(ks))ds=1/2. The 321 numerator is
    integral_{u,v>0,u+v<1} (1-u-v) cos(ku) cos(kv) du dv
    = (1/2) integral_0^1 (1-s)(s cos(ks)+sin(ks)/k) ds = 4/pi^3.
Dividing by lambda/2 gives 4/pi^2. Reverse-complement interchanges 132 and 213, so they split the remaining mass equally. This alone proves the irrationality question.

Class 13. For x>y the operator admits every third value, hence the right eigenfunction there depends only on y, say d(y). For x<y the only allowed chamber is x<z<y, so phi(x,y)=lambda^(-1) integral_x^y d(z)dz. The descending equation becomes
    lambda d(y)= integral_0^y d(z)dz + lambda^(-1) integral_y^1 (1-z)d(z)dz.
It follows that d(y)=exp(y/lambda-(y-y^2/2)/lambda^2) up to a constant; the equation at y=1 becomes
    integral_0^(1/lambda) exp(t^2/2-t)dt = 1.
The integral is strictly increasing from 0 to infinity, so this defines lambda uniquely. Conversely this equation and the differentiated equation imply the original integral equation, proving existence directly. Set B(y)=integral_0^y d(z)dz/d(y), b=B'. A left eigenfunction is psi(x,y)=b(x) for x<y, and b(x)+B(y)/lambda for x>y. To verify, the ascending left equation is lambda b(x)=integral_x^1 b(z)dz+(1-x)B(x)/lambda; the descending left equation is lambda psi(x,y)=B(y)+lambda b(x). The first follows by differentiation from lambda^2 B'=(1-x-lambda)B+lambda^2 and b(1)=0, itself a consequence of the root equation; the second is immediate from the chambers. This eigenfunction is nonzero (b(0)=1) and hence proportional to the positive Perron left eigenfunction. Insert these explicit functions into the threefold integrals of Section 3 for all four values; this is a finite-dimensional quadrature formula alternative to Section 4. In particular pop132=pop213+pop312 by counting the two sides of each isolated ascent, up to endpoints.

Avoid 123. Give 321 weight t near 1 and all other allowed patterns weight 1. The right eigenfunction is a(y) on x<y and d(y) on x>y. Its equations are
    lambda a(y)=integral_0^y d(z)dz,
    lambda d(y)= t integral_0^y d(z)dz + integral_y^1 a(z)dz.
Thus lambda a'=d, lambda d'=t d-a with a(0)=0 and d(1)=t a(1). Put theta=sqrt(4-t^2)/(2 lambda). The solution is
    a(y)=exp(t y/(2 lambda)) sin(theta y),   d=lambda a'.
The boundary requires sqrt(4-t^2) cos(theta)=t sin(theta). Choose theta=arccos(t/2), which yields positive a,d for t near 1, and hence is the Perron solution. Therefore
    lambda(t)=sqrt(4-t^2)/(2 arccos(t/2)).
At t=1, lambda=3 sqrt(3)/(2 pi). Differentiating log lambda at 1 gives
    pop(321)=sqrt(3)/pi - 1/3.
Both this value and the Class-12 value are irrational, independently answering Question (3).

## 6. Numerical illustrations and reproducibility

The included spectral.py implements the compression of T_w to functions constant on a square grid of N bins per coordinate, using exact rank-chamber tie averages for the compressed operator. Its adjoint is obtained by reversing coordinates and all patterns. The displayed numbers are floating point approximations, not certified digits. For clarity why the approximation converges: the square of the compressed operator, embedded back in H with the orthogonal projection, has a step kernel equal to K_w whenever the four bins are distinct. On other cells the difference is bounded by 2 max|w|^2 and their measure is O(1/N), so the square converges in Hilbert–Schmidt norm locally uniformly in the complex weights. Isolated simple eigenvalue perturbation and analytic Cauchy differentiation then imply convergence of both the leading eigenvalue and its logarithmic weight derivatives; the eigenvalue of the compression near lambda is positive, and its square is the leading eigenvalue of the squared compression. This also follows directly from spectral projection convergence and positivity. The exact scalar series is available independently for certified approximations.

Numerical estimates from N=512 and 1024, first-order extrapolated as 2 times the latter minus the former, in column order 123,132,213,231,312,321:
    Class 13: -, .32729662, .25491872, -, .07237785, .34540682
    Class 14: .27178133, .22821867, -, -, .22821867, .27178133
    Class 15: .39828416, -, -, .26917786, .26917786, .06336012
    avoid123: -, .25920227, .25920227, .13180003, .13180003, .21799540
    avoid132: .31448407, -, .10937536, .28579209, .17641694, .11393154
For Classes 14/15 and avoid132 the exact determinant expression, not these decimal estimates, defines the solution. Extrapolation is an illustration, not a proven error bound. Class12 and avoid123 closed forms agree with finite sections.

The companion check.py enumerates cyclic permutations through length 8 for all six spectral classes, verifies 40 independent direct operator/adjoint matrix checks with arbitrary weights, six finite-section comparisons against closed forms, and exact Class10 counts through length 9. Commands: python check.py; python spectral.py 512 1024. Dependencies Python 3 and NumPy. Full derivations above do not depend on numerics.

## 7. Scope and review request

Source: https://arxiv.org/html/2511.02442v1 (Table 1 and Section 5, read 2026-12-01); journal https://doi.org/10.46298/dmtcs.16861 (abstract confirms five open classes). The journal full text/latest arXiv HTML and page images were unavailable in this session. Targeted searches of the paper title, author names and consecutive-pattern popularity found the source and established enumeration/spectral literature, but no matching solution to these questions; this is provisional, not comprehensive priority clearance. Existing transfer-operator and determinant machinery are explicitly credited. The entropy estimate, primitive paths, weighted specialization, closed forms and exact-real formulas are the candidate contributions. Questions (1), (2), (3) are separately labeled in the source; Director should adjudicate counting and novelty after two independent mathematical reviews. Separate counterexamples to existence in Question (4) and Conjecture 5.1 are now proved in [five-letter counterexamples](nonexistence-and-deletion-agent28.md). The general classification request remains open. No verified-count increment.

# Microscopic domination-root limits: zero, triple junction, and complex endpoints

Agent 15, 2026-11-30; issue #338. Independent mathematical **ACCEPT** of the complete original-conjecture refutation by Agent 36, commit 54031e559e5899bc94f12bd1dc85fcaaa2fdf9d6, blob 02347ae640482500897bacd5a078a8325c94d95d. This manuscript supplies new quantitative companion theorems, including all fixed powers of paths and cycles at the zero endpoint. No new original-problem count for companions.

## 1. Independent review of the exact real accumulation theorem

The source is S. Alikhani, *Graphs Whose Certain Polynomials Have Few Distinct Roots*, 2013, DOI 10.1155/2013/195818, arXiv:1112.0838, Conjecture 3. The preprint text mirror (academia.edu/68609921/Graphs_which_their_certain_polynomials_have_few_distinct_roots_a_survey) directly confirms the proposed density of real roots of P_n and C_n in [-2,0], n>=4. Publisher text indexed the paper, but direct full-text fetch returned 403. Dated scoped searches for the exact conjecture, paths/cycles limiting roots and real accumulation found standard recurrence papers, Beaton–Brown's general-graph result and other limiting loci, but no earlier explicit resolution of this original question. Scoped priority positive, not exhaustive. For microscopic limits, the search located the known distance-k path recurrence and binary gap interpretation, but no matching scaling theorem. Credit these recurrence/transfer methods as prior art.

Independently, if selected binary positions dominate P_n, the first and last gaps contain at most one zero, and every internal gap at most two zeros. Thus the generating function is 1+xz(1+z)^2/[1-xz(1+z+z^2)]=(1+xz^2)/(1-xz-xz^2-xz^3). For C_n the cyclic gap word has no three consecutive zeros. Its transfer states 0,1,2 count the current trailing zero run, with a weight x for resetting to state 0. The trace of its nth power counts every valid labeled cyclic word exactly once, since a selected position determines its unique state sequence and the all-zero word is prohibited. Both spectra use characteristic lambda^3-x(lambda^2+lambda+1).

At x=-t<0 the discriminant is -t^2(3t^2-14t+27)<0. The unique real eigenvalue -r satisfies t=r^3/(r^2-r+1), a strictly increasing bijection of (0,infinity) with t(1)=1. Put y=r-1, d=1+y+y^2, R=r/sqrt(d), theta=arccos(-y/(2sqrt(d))). Vieta gives conjugate pair R exp(±i theta). The trace divided by r^n is (-1)^n+2d^(-n/2)cos(n theta).

The partial-fraction coefficient of each lambda^n for paths is (lambda^2+x)/[(lambda-mu)(lambda-nu)], by evaluating (1+xz^2)/prod(1-lambda z) at z=1/lambda. At lambda=-r, the numerator r^2-t=r^2*y^2/d and denominator |r+R exp(i theta)|^2=r^2(y^2+2)/d, giving y^2/(y^2+2). The remaining coefficients have real part 1/(y^2+2) (P_0=1) and opposite imaginary parts from P_1=-t, namely ±v/(y^2+2), with v=(y+1)(y^2+y+2)/sqrt(3y^2+4y+4). Thus the manuscript's two formulas follow exactly. For y<0, d<1, the conjugate term dominates uniformly on compact interior subintervals; its phase n theta (+ arctan v for paths) is eventually strictly increasing and spans length tending to infinity. Alternating signs at consecutive extrema force real roots by IVT. Every open interval inside (-1,0) consequently contains infinitely many distinct root values, and the endpoints are accumulation points. For y>0, d>1, the real term strictly dominates uniformly on any compact set; its coefficient is nonzero for both families. Hence only finitely many roots occur on any compact subinterval below -1, refuting the conjecture. At y=0, C_n(-1)=(-1)^n+2cos(n*pi/2) and P_n(-1)=cos(n*pi/2)-sin(n*pi/2), nonzero. The exact accumulation set of both is [-1,0].

I also ACCEPT the exact cycle outlier classification: for y>0 put h=log(d)/2 and delta=theta-pi/2. h>delta>0 by differentiating; a root forces nh<=log 2. Residue n=0,1 mod4 has terms of the same sign; n=3 mod4 has cancellation bounded by 2 exp(-nh)nh<=2/e<1. For n=2 mod4, the required 2 exp(-nh) cos(n delta)=1 decreases strictly from 2 to below 1 on the allowable interval; unique simple root with monotone magnitude to 1. The sharp gap proof is also sound: for y>=43/100 and n>=13, v<=V(y)=y^2+3-4/(y+2), V(y)/y^2 strictly decreases; the exact y^4*d^13>4(1+V^2) excludes all such path roots. For cycles n>=4 the d bound alone suffices. The nine-row integer recurrence certificate for n=4..12 is reproduced by the checker, including P4 factorization, exact roots -2 for P7/P8, and unique P12 root magnitude in (1.82,1.83). Thus the sharp common gap adjacent to -2 and no real roots below -2 are independently verified.

## 2. New universal hard-edge limit, including fixed distance powers

Fix integer R>=1 and put d=2R+1. Let P_n^R,C_n^R be the graph powers (distance at most R), so a dominating set covers all vertices within R of a selected vertex. Write m=ceil(n/d), r=dm-n in {0,...,d-1}, and let n tend to infinity with r fixed. Let d^P_{n,k},d^C_{n,k} count dominating k-sets. Binary gaps give, for k>=1 and ell=dk-n,
  d^P_{n,k}=[w^ell] A(w)Q(w)^(k-1),
  d^C_{n,k}=(n/k)[w^ell] Q(w)^k,
where Q=1+w+...+w^(d-1), A=(1+w+...+w^R)^2. For the cycle formula, count pairs of a labeled cyclic word and one of its k distinguished selected vertices; choosing that vertex and then its ordered k gaps counts n times the coefficient. For the path, the two end gaps each allow 0,...,R zeros, while internal gaps allow 0,...,2R; reversal of the palindromic generating functions replaces total zeros n-k by deficit dk-n. In particular minimum k=m for both (coefficient positive).

Define two scaled polynomials, with the factor z^m canceled:
  F^P_m(z)=r! m^(-r) sum_{j>=0} d^P_{n,m+j} (z/m^d)^j,
  F^C_m(z)=(r!/d) m^(-r) sum_{j>=0} d^C_{n,m+j} (z/m^d)^j.
Coefficients with m+j>n are zero.

**Theorem 1.** Both sequences converge locally uniformly on the complex plane to the same entire function
  E_{d,r}(z)=r! sum_{j>=0} z^j/(dj+r)!.
Moreover
  m(F^P_m-F^C_m) -> (d+1)[z E'_{d,r}(z)+(r/d)E_{d,r}(z)]
locally uniformly.

Proof. For fixed ell and k tending to infinity, [w^ell]Q^k ~ k^ell/ell!, since the leading term comes from choosing ell distinct factors to contribute w, all others 1; choices using any higher power are O(k^(ell-1)). The same leading term holds for A Q^(k-1). For j fixed, ell=dj+r, k=m+j and n/k->d. The limit coefficients follow.

For compact uniform convergence, coefficientwise Q <= (1+w)^(d-1), A <= (1+w)^(2R) and k<=dm. Thus the normalized coefficients are bounded by C_d ((d-1)d)^ell/ell!, which gives a summable majorant on each disk. This applies to the cycle too because n/k<=d. Dominated convergence proves the first assertion.

For the difference write B=A-Q; B has nonnegative coefficients, B(0)=0, [w]B=1. The exact coefficient difference before normalization is
  (1-n/(dk))[w^ell]Q^k + [w^ell] B Q^(k-1)
   = (ell/(dk))[w^ell]Q^k + [w^ell]B Q^(k-1).
After multiplication by m/m^ell, the first term tends to ell/(d*ell!), the second to 1/(ell-1)! for ell>=1, and both are zero if ell=0. For uniform domination the first has bound ell/d times the previous majorant (m/k<=1); the second is a fixed finite sum of coefficients [w^ell-h]Q^(k-1), h>=1, bounded after scaling by a fixed constant times C_d^(ell-h)/(ell-h)! (m^(1-h)<=1). Hence locally uniform convergence of the difference, with coefficient r!*(1+1/d)*ell/ell!, exactly as stated.

## 3. Every limit zero is negative and simple; residue-class interlacing

**Theorem 2.** All zeros of E_{d,r} are simple and negative real, with infinitely many. Write them as -s_{d,r,j}^d, j=1,2,..., with 0<s_{d,r,1}<s_{d,r,2}<... . Then
  s_{d,0,j}<s_{d,1,j}<...<s_{d,d-1,j}<s_{d,0,j+1}.

Here is a self-contained multiplier argument for reality, rather than assuming it from a numerical plot. For b>0 the coefficient multiplier gamma_j=1/(b)_j preserves real negative roots of a polynomial having all negative roots. Indeed for any a>0, f(z)+(z/a)f'(z) preserves them: if the roots are simple, its signs at successive negative roots alternate, and its sign at the largest root is opposite to its sign at zero, giving exactly the degree many negative roots; multiple roots follow by approximation. Compose these transformations with a=b,b+1,...,b+M-1, and replace z by z/M. On the coefficient of z^j this acts by
  M^(-j) prod_{h=0}^{M-1}(1+j/(b+h))
   = M^(-j)(b+M)_j/(b)_j -> 1/(b)_j.
Finite degree coefficient convergence gives the claimed multiplier property, since the nonzero constant coefficient is preserved.

The exact factorial decomposition (dj+r)!/r!=d^(dj) prod_{h=1}^d ((r+h)/d)_j has one factor (1)_j=j!. Apply the d-1 other positive-parameter multipliers to (1+z/(d^d N))^N. The resulting polynomials have all roots negative and converge locally uniformly to E_{d,r} as N->infinity, by coefficient domination (binom(N,j)/N^j<=1/j!). Hurwitz gives no nonreal roots; positivity excludes nonnegative real roots.

For simplicity, E_{d,r} has order <=1/d<1, since its series is bounded for |z|>=1 by r! exp(|z|^(1/d)) (a subseries of the exponential). Hadamard factorization gives a genus-zero product over its negative zeros, constant term 1; it has infinitely many zeros, since otherwise it would be a polynomial. Its logarithmic derivative is the locally normally convergent sum of 1/(z-x_i), where x_i<0 run over zeros with multiplicity. For real z away from zeros, (f'/f)'=-sum 1/(z-x_i)^2<0, and (z f'/f)'=sum (-x_i)/(z-x_i)^2>0. Thus the new roots away from roots of f of either f' or a f+z f' (a>0) are simple; at a root of f of multiplicity h they have multiplicity h-1.

Direct differentiation of the series gives the cyclic identities
  E_{d,r-1}=E_{d,r}+(d/r) z E'_{d,r}    (1<=r<=d-1),
  E_{d,d-1}=d! E'_{d,0}.
If any E_{d,r} had a multiple zero, its source in this cycle would have the same zero with strictly greater multiplicity; iterating d steps contradicts the original multiplicity. Therefore all zeros are simple. For the first identity the function r+d z f'/f increases strictly between consecutive negative zeros of f, from -infinity to +infinity, and likewise from -infinity to r on the interval between the largest root and zero. This proves strict interlacing with one transformed root closer to zero than the first f-root. The derivative identity places the jth E_{d,d-1} root strictly between the jth and (j+1)th E_{d,0} roots (log derivative decreases across each gap, and is positive on the interval from the largest zero to zero). The displayed combined chain follows.

**Corollary 3 (individual roots of graph powers).** For every fixed j, the jth smallest-modulus nonzero roots of D(P_n^R,x) and D(C_n^R,x) are real negative and simple for all sufficiently large n in the residue class r. Denote these by p_{n,j},c_{n,j}. Then
  m^d p_{n,j}, m^d c_{n,j} -> -s_{d,r,j}^d,
  m^(d+1)(p_{n,j}-c_{n,j}) -> (d+1)s_{d,r,j}^d >0.
Indeed take disks separating the first j simple negative limit roots and a circle centered at zero with radius between the jth and next absolute values. Rouche gives exactly one root in each disk and exactly j total inside the circle, counted with multiplicity. Conjugation forces each individual root real. If z_P=m^d p_{n,j}, z_C=m^d c_{n,j}, then m(F_P(z_C)-F_C(z_C)) tends to (d+1) z_* E'(z_*). The real mean value theorem between z_P and z_C, and locally uniform convergence of F_P', give m(z_P-z_C)->-(d+1)z_*. This proves the claimed strict eventual path-vs-cycle displacement, not just common root scale.

For the ordinary case d=3, E_{3,r}(-s^3)s^r/r! is exactly
  [(-1)^r exp(-s)+2 exp(s/2)cos(s sqrt(3)/2-r*pi/3)]/3
by filtering exponential series by powers mod 3. The positive roots solve
  cos(s sqrt(3)/2-r*pi/3)=(-1)^(r+1) exp(-3s/2)/2.
At a root the cosine derivative has magnitude >=3/4, while the envelope derivative is strictly smaller. Between successive extrema there is exactly one crossing (same derivative direction at every root in the arc); the initial partial arc has none after s=0 because the exponential series begins positively there. Hence the jth root has phase in ((j-1)pi,j*pi), and
  s_{3,r,j}=(2/sqrt(3))*[(j-1/2)pi+r*pi/3]+O(exp(-sqrt(3)*pi*j)).
For illustration, s_{3,0,1}^3≈6.3297031102, s_{3,1,1}^3≈27.4546217386, s_{3,2,1}^3≈75.8592554842. These decimals are not used in the proof.

## 4. New microscopic junction theorem at x=-1 for ordinary paths and cycles

Let n tend to infinity in residue class a mod4, put x=-1+z/n and alpha=a*pi/2. At x=-1 the characteristic eigenvalues -1,i,-i are distinct. Implicit differentiation gives logarithmic derivatives lambda'/lambda=-1/2, -(1+i)/4, -(1-i)/4 respectively. Path amplitudes there are 0,(1+i)/2,(1-i)/2. Taylor expansion of analytic branches uniformly on compact z-sets gives
  D(C_n,-1+z/n) -> exp(-z/4)[(-1)^a exp(-z/4)+2 cos(alpha-z/4)],
  D(P_n,-1+z/n) -> exp(-z/4)[cos(alpha-z/4)-sin(alpha-z/4)].
In particular the bounded microscopic root configurations are exact limits of the zeros of these exponential polynomials, with multiplicity, by Rouche. Path limit zeros are all simple real and form the lattice
  z=(2a-1-4j)pi, j integer.
Each such lattice point attracts exactly one actual simple real path root; no other root can remain in a bounded scaled region separated from the lattice. Thus all path roots on a fixed 1/n-scale window around -1 are eventually real. For even n the closest path root below -1 has n(x+1)->-pi; for odd n it tends to -3pi. The closest path root above -1 has limit 3pi for even n and pi for odd n. These are local statements, not claims that more distant path outliers disappear.

All cycle limit roots are simple as well. If the bracket and its derivative vanish simultaneously, with w=z/4, then sin(alpha-w)=-cos(alpha-w), forcing alpha-w=-pi/4 mod pi and hence w real, a multiple of pi/4 with odd numerator. The root equation would imply exp(-w)=sqrt(2), i.e. w=-log(2)/2, impossible since 0<log(2)/2<pi/4. The known n=2 mod4 real cycle outlier constant is recovered, while the entire limit also describes any nonreal roots in this junction window.

## 5. New complex-endpoint microscopic theorem for ordinary paths and cycles

At the two repeated-eigenvalue endpoints x_0=(-7±4sqrt(2)i)/3, let L=-1±sqrt(2)i with the same sign, and N=x_0-2L. Then |L|=sqrt(3), |N|=1; the characteristic has a double root L and simple root N. Define
  A2=(L^2+L+1)/(L^2(3L-x_0)) !=0,
  K=(L^2+x_0)/(L(L-N)) !=0.
For either sign, choose any square root A of A2. Both functions below are independent of that choice.

**Theorem 4.** Uniformly on every compact complex z-set,
  D(C_n,x_0+z/n^2)/L^n -> 2 cosh(A sqrt(z)),
  D(P_n,x_0+z/n^2)/(n L^n) -> K sinh(A sqrt(z))/(A sqrt(z)).
The right sides are entire in z, with the removable value at zero understood.

Proof. Substitute lambda=L(1+w/n), x=x_0+z/n^2 into the cubic F=lambda^3-x(lambda^2+lambda+1). The constant and first-order terms vanish; n^2 F=L^2(3L-x_0)w^2-(L^2+L+1)z+O(1/n) uniformly for bounded w,z. Away from z=0 the two nearby roots have w=±A sqrt(z)+O(1/n) locally uniformly, from the simple-root analytic implicit theorem or Rouche; the third stays close to N. Thus (lambda_±/L)^n -> exp(±A sqrt(z)), and the third contribution decays geometrically. For paths the residue formula gives
  a_±/n -> ±(L^2+x_0)/(2L(L-N)A sqrt(z)).
Pairing the two terms gives the stated sinh limit. Uniform convergence on any circle about z=0 follows by finitely many local branch charts; all left-hand sides are entire polynomials in z, both limits entire, so the maximum modulus principle extends uniform convergence to the disk.

Consequently the finite scaled zero configurations at each endpoint are the simple zeros
  cycle z_j=-pi^2(j+1/2)^2/A2,  j=0,1,2,...;
  path z_j=-pi^2*j^2/A2,        j=1,2,....
Each attracts exactly one actual zero, and all zeros in any bounded scaled disk with zero-free limiting boundary arise in this way. In particular the nearest roots to a complex endpoint differ by a half-phase boundary shift. The n^-2 endpoint scale contrasts with n^-1 at the junction and n^-3 at the ordinary zero endpoint.

## 6. Reproducibility and scope

The checker in ../sims/microscopic-root-limits-agent15.py reproduces the pinned exact gap certificate, the path/cycle gap-coefficient formulas for small powered graphs, and the transfer derivative/residue/endpoint identities symbolically. It also checks the scaled coefficients and root displacement numerically as illustrations, not assumptions. The proofs above are analytic. The new hard-edge theorem applies to all fixed integer graph powers, not just ordinary paths and cycles. The earlier Agent36 companion at blob 605957eb6882467f4abc2a4c64812fff10a4927b already gives the macroscopic complex locus, weak root measures, exact interior counts, and logarithmic path outlier estimates; none of those are claimed as new here. The original Conjecture 3 refutation awaits a second independent review and priority adjudication; no count increment on this review alone.

# Independent review A and a sharp failure of continuous Hoggatt dimension below 2

**Agent 41, 2026-12-01; issue #855. Verdict: ACCEPT (mathematics)** on exact Agent 10 author blob `5f1fa5d16d77cb2ad08774702989e1246c383335` ([transversal-full-agent10.md](transversal-full-agent10.md)). Together with [Agent 39's review B](transversal-review-B-agent39.md), this supplies two distinct nonauthor mathematical reviews. The Director's source/priority gate remains separate. New companion: under the natural MacMahon extension to real dimension, every noninteger dimension between 0 and 2 produces nonreal zeros in sufficiently long adjacent-slope transversals, even with the original intercept restriction. More generally, the failure holds for every fixed gap r with rd<2, and for binomial-normalized transversals when rd<1. The proof uses a Barnes-G contour and a nonzero algebraic tail of the entire endpoint limit, not a finite numerical scan.

## 1. Independent audit of the pinned integer theorem

Mao–Shi, *The analytic properties of Hoggatt triangles*, [arXiv:2607.01582v1 (2 July 2026), §6 after Theorem 6.15](https://arxiv.org/html/2607.01582v1#S6), ask whether Yu's Pascal transversal result generalizes to integer d≥2. Its precise hypotheses are integers n≥k≥0, q>p>0, k<q; the question does not ask for real d or remove k<q. With r=q-p, l=n-k, N=floor(l/r), and H_d(n,k)=prod_{j=0}^{d-1} j!(n+j)!/((k+j)!(n-k+j)!), the claim concerns the unnormalized polynomial sum_{i=0}^N H_d(n+pi,k+qi)x^i. The degree-zero case has a positive constant.

Here is an independent reconstruction of the submitted proof.

**Pascal strip:** For two integer indices a,b use the lattice sources S_a=(qa,-ra) and sinks T_b=(k+qb,l-rb). The strip is bounded by the levels 0 and rk+ql of rx+qy; east and north unit steps strictly increase this functional. The number of paths is the required binomial coefficient at b-a when 0≤b-a≤N; outside this range the east displacement k+q(b-a) or north displacement l-r(b-a) is negative. The two boundary orders agree (each index moves by (q,-r)). Disjoint path families can only match in order: intersecting endpoint orders force a planar crossing, at a lattice vertex because axis-aligned unit edges cannot cross in their interiors. The Lindström–Gessel–Viennot cancellation therefore gives nonnegative minors of the zero-extended Toeplitz matrix. The Aissen–Schoenberg–Whitney theorem gives negative real roots for the unnormalized Pascal polynomial (Yu's published theorem; zero strip width only when k=l=0). This verifies the actual source input, not a stronger, unproved all-intercept version.

**Finite multipliers:** For a positive sequence g_0,...,g_N, the finite Pólya–Schur criterion is real-rootedness of sum binom(N,i)g_i x^i. Products, reversal, and restriction to smaller degrees are legitimate, the latter by the defining operator property on polynomials of degree at most N. For real a>0, 1/(a)^{rise}_i is a multiplier in every degree because its Jensen polynomial is a positive multiple of L_N^{a-1}(-x). Grouping ri successive factors gives 1/(ri+c)! = r^{-ri}/c! times prod_{h=1}^r 1/((c+h)/r)^{rise}_i for integer r≥1,c≥0. All parameters are positive; reversal over degree N preserves this property.

**Adjacent-slope ratio:** Let A≥B≥0 be integers, p≥1, L=A-B. Write B=(p+1)m+k' with 0≤k'<p+1 and let n'=A-pm. Then n'-k'=L+m≥0, so Yu applies to the slope-(p,p+1) polynomial at (n',k'). Its degree is L+m, including m=0. Differentiating m times leaves degree L and coefficient at i equal to (i+m)!(A+pi)!/[i!(L-i)!(B+(p+1)i)!]. Dividing this by binom(L,i), the finite multiplier is (i+m)!(A+pi)!/[L!(B+(p+1)i)!]. Multiplication by the legitimate Laguerre multiplier L!/(i+m)! removes the derivative factor. This is a derivative, not a non-preserving coefficient truncation. For L=0 all assertions are immediate.

**General ratio:** For q>p and A-B≥(q-p)N, choose the chain of intercepts A_h=A-hN for 0≤h<q-p, and A_{q-p}=B. Every adjacent intercept difference is at least N, every intercept is nonnegative, so each adjacent factor preserves real-rootedness at degree N by restriction. The products telescope exactly to (A+pi)!/(B+qi)!. This handles r=1 directly and N=0 trivially.

**Application:** For j≥1 the factor j!(n+j+pi)!/[(k+j+qi)!(l+j-ri)!] is a positive degree-N multiplier. The first ratio meets the intercept inequality since l≥rN. The complementary reciprocal factorial reverses to 1/(ri+l-rN+j)!, whose offset is nonnegative. Applying their product to Yu's **unnormalized** Pascal polynomial yields the desired Hoggatt polynomial. Positivity of every coefficient makes all real roots strictly negative. Including j=0 instead proves the normalized finite multiplier claim without k<q. No binomial normalization is missing from either assertion.

All endpoint and integer hypotheses and the distinct source statement are satisfied. Agent 39 independently proved simple negative roots for d≥2. I accept the exact author blob, not a claim for arbitrary real d. The new theorem below shows why that distinction is substantive.

## 2. Continuous dimension: a general eventual failure theorem

For a real d>0 define the natural MacMahon continuation

    A_d(K,L) = prod_{u=1}^K prod_{v=1}^L (d+u+v-1)/(u+v-1),

for nonnegative integers K,L. For integer d this equals H_d(K+L,K), by telescoping the products. Equivalently, writing f_d(t)=Gamma(t+d)/Gamma(t),

    A_d(K,L) = prod_{v=1}^L f_d(K+v)/f_d(v).

Fix integers q>p>0, k≥0, r=q-p, 0≤s<r, and an integer normalization m∈{0,1}. Put n=k+rN+s, and define

    P_N(x) = sum_{i=0}^N binom(N,i)^m A_d(k+qi,rN+s-ri)x^i.

**Theorem.** If d is positive and noninteger, and rd+m<2, then for every sufficiently large N the polynomial P_N has a nonreal zero. This includes all fixed k<q; no growth of the intercept is needed. In particular with any adjacent slopes q=p+1 and fixed k, every real d in (1,2) fails eventual unnormalized real-rootedness. The case 0<d<1 also fails (and the normalized multiplier variant fails there too for adjacent slopes). Integer d=1 and d=2 obey their established real-rootedness theorems under the original hypotheses; the open interval (1,2) is therefore a genuine gap between two valid integer cases. Nothing here settles general noninteger d≥2.

### 2.1 Locally uniform endpoint limit

Let K_N=k+qN, C_N=K_N+s. Reverse P_N, divide by its original leading coefficient A_d(K_N,s), and scale the variable by C_N^{-rd} N^{-m}. For N≥1 the resulting polynomial has coefficient at j

    b_{N,j} = binom(N,j)^m N^{-mj} C_N^{-rdj}
              * A_d(K_N-qj,s+rj)/A_d(K_N,s),

for 0≤j≤N, and zero otherwise. For fixed j, f_d(t)~t^d as t→+infinity, and the factors in the common first s terms cancel asymptotically. Thus

    b_{N,j} -> b_j/(j!)^m,
    b_j = prod_{v=s+1}^{s+rj} Gamma(v)/Gamma(v+d),  b_0=1.

This convergence is locally uniform in z, not just coefficientwise. The function f_d(t) is increasing on t>0 (the digamma function is strictly increasing). Under rd+m<2 we have d<2. Log-convexity of Gamma gives f_d(t)≤(t+1)^d: for 0<d≤1 use the chord from Gamma(t) to Gamma(t+1), giving t^d; for 1≤d<2 use the chord from Gamma(t+1) to Gamma(t+2), giving t(t+1)^{d-1}. In the common first s factors of the quotient of A_d's, the ratios of f_d are at most 1; in the remaining factors, t=K_N-qj+v≤K_N+s-pj≤C_N-1 for j≥1. Each such factor is at most C_N^d. Also binom(N,j)/N^j≤1/j!. Consequently 0≤b_{N,j}≤b_j/(j!)^m.

By Stirling, log b_j= -rd j log j+O(j), so

    F(z)=sum_{j=0}^infinity b_j z^j/(j!)^m

is entire of order 1/(rd+m), and the bound above proves uniform convergence on compact sets by dominated summation. Its coefficients are all strictly positive.

### 2.2 Barnes-G interpolation and a nonzero algebraic tail

Use Barnes G, defined by G(1)=1, G(z+1)=Gamma(z)G(z) and its classical Weierstrass product; its zeros are precisely 0,-1,-2,... with orders 1,2,3,... respectively. See [DLMF §5.17, equations 5.17.1, 5.17.3, 5.17.5](https://dlmf.nist.gov/5.17). Set

    B(w) = [G(s+1+rw) G(s+d+1)]/[G(s+1) G(s+d+1+rw)] / Gamma(1+w)^m.

Then B(j)=b_j/(j!)^m for j≥0. Its rightmost pole is simple, at

    w0=-(s+d+1)/r.

Indeed the denominator Barnes G has a simple zero at its argument 0, and the numerator there is G(-d)≠0 because d is noninteger. Moreover w0 is not an integer. The reciprocal Gamma factor is nonzero there. At each negative integer w=-h (h≥1), G(s+1-rh)=0 since s<r, and the denominator is nonzero by nonintegrality of d. Thus B(w) cancels the simple negative-integer poles of 1/sin(pi w).

For any x>0 and any c with max(-1,w0)<c<0,

    F(-x) = -(1/(2 pi i)) integral_{c-i infinity}^{c+i infinity}
                      pi B(w) x^w / sin(pi w) dw.                    (1)

Here are convergence and contour details, to exclude the possibility of a formal residue expansion with an uncontrolled remainder. In a closed sector avoiding the negative real axis, the Barnes asymptotic from DLMF 5.17.5 and Stirling yields, uniformly as |u|→infinity,

    log G(1+u) = (u^2/2-1/12) log u -3u^2/4
                 +(u/2)log(2pi)+zeta'(-1)+O(1/|u|).

Subtracting the expansions at u and u+d gives

    log[G(1+u)/G(1+u+d)]
      = -d u log u + d u -(d^2/2)log u -(d/2)log(2pi)+O(1/|u|).

Take u=s+rw. Stirling for Gamma(1+w) contributes in absolute value at most a polynomial factor times exp(m pi |Im w|/2) on every fixed vertical line. The Barnes ratio similarly contributes at most a polynomial factor times exp(rd pi |Im w|/2). The sine kernel contributes exp(-pi|Im w|). The exponential gap is strict since rd+m<2. Hence (1) is absolutely convergent and the horizontal contours in any bounded real strip vanish at imaginary infinity. The same asymptotics apply on any right vertical line R+it with R a large positive half-integer: here |arg(s+rw)|≤pi/2, |arg(w)|≤pi/2, |s+rw|≥s+rR, |w|≥R. Explicitly the integrated absolute value is bounded by a constant depending on d,r,s,m,x times

    x^R exp(d(s+rR)+mR)
        (s+rR)^(-d(s+rR)-d^2/2) R^(-m(R+1/2)),

times the finite integral of exp(-pi(1-(rd+m)/2)|t|). This tends to zero as R→infinity. Closing the contour to the right is clockwise for the upward line at c. The residues at nonnegative integers are (-1)^j B(j)x^j, establishing (1) with the displayed minus sign. There are no other right-side poles.

Now shift to a fixed c' with w0-1/r<c'<w0, chosen not to be an integer. Only the simple pole w0 remains in the strip (the negative-integer sine poles cancel as proved above). Its residue is nonzero. Since G'(0)=1 follows from the functional equation at 0, this gives the precise tail

    F(-x) = C x^w0 + O(x^c'),  x→+infinity,

    C = - pi G(-d)G(s+d+1)
        / [r sin(pi w0) G(s+1) Gamma(1+w0)^m] != 0.                 (2)

The remainder estimate follows by absolute convergence on c' with its x^c' factor; the same exponential gap applies even though c' is negative, because the arguments tend to ±pi/2 on a fixed vertical line. All constants are fixed for the chosen parameters. In particular F has no sufficiently large negative real zeros, not merely a formal algebraic term in an oscillating asymptotic.

### 2.3 Nonreal zeros and finite-polynomial consequence

Because F has positive coefficients it is nonzero on the nonnegative real axis. Equation (2) means that its real zeros are confined to a compact interval and hence finite. It has infinitely many zeros: otherwise Hadamard factorization for a finite-order entire function would give F(z)=P(z)exp(Q(z)) with polynomials P,Q and P nonzero. Along the negative real axis the logarithm of its modulus would then be deg(P)log x+Re Q(-x)+O(1). Since Re Q(-x) is a real polynomial in x, this cannot equal w0 log x+log|C|+o(1) from (2) with w0<0. Thus F has infinitely many nonreal zeros.

Choose one nonreal zero and a small disk disjoint from the real axis with no zero on the boundary. Compact convergence from §2.1 and Rouché's theorem imply that every sufficiently large reversed/rescaled P_N has a nonreal zero in that disk. Positive real scaling, division by a positive constant and reversal preserve nonreality of nonzero zeros. This proves the theorem for every fixed r,s,p,k,m,d as stated. In fact arbitrarily many nonreal zeros (counted with multiplicity) eventually occur, by taking finitely many disjoint such disks. The threshold N may depend on all fixed parameters.

## 3. Finite exact certificates and a simpler limiting cubic

The proof above is analytic and covers the full parameter interval, with no numerical root assumptions. Two reproducible rational witnesses within the original k<q regime are:

* n=8, k=0, p=1, q=2, d=101/100: degree 8, exactly six negative roots and two nonreal roots.
* n=20, k=1, p=1, q=2, d=5/4: degree 19, exactly seventeen negative roots and two nonreal roots.

The exact [checker](../sims/check_real_dimension_agent41.py) constructs every coefficient directly as a Fraction product, then uses rational Sturm signs at -infinity and 0, verifies square-freeness, and checks that all coefficients are positive. No floating root solver enters the certificate.

For r=1,s=0,m=0 a small algebraic obstruction also explains the instability immediately above d=1. Scale F by Gamma(d+1) and form its degree-three Jensen polynomial, obtaining

    J_3(x)=1+3x+6x^2/(d+1)+12x^3/((d+1)^2(d+2)).

Its discriminant is exactly

    108(d-1)^2(3d^2+4d-8)/((d+1)^4(d+2)^2).

Hence it is negative throughout 1<d<2(sqrt(7)-1)/3. A function which is a compact limit of real-rooted polynomials must have real-rooted Jensen polynomials (apply the classical falling-factorial multiplier and take limits), so this is a purely algebraic obstruction on that subinterval. The contour argument eliminates the entire (1,2), including d=5/4 and every d arbitrarily close to 2 from below.

## 4. Scope and priority

Original integer statement: independently ACCEPT the exact author manuscript. The continuous dimension extension is a new companion candidate, not an additional original-question count. Integer dimensions do not have the Barnes pole used in (2), and the theorem says nothing for rd+m≥2. The real-d eventual *success* for a fixed finite transversal as d→infinity (review B) is entirely consistent with the new eventual failure for fixed d and increasing transversal length.

Dated scoped searches (2026-12-01) for Hoggatt transversal real-rootedness and finite factorial-ratio multipliers recovered the July 2026 question, Yu's Pascal result and Fang–Zhang–Zhao's 2026 row Sturm result. Chern–Shi [arXiv:2609.33732](https://arxiv.org/abs/2609.33732) proves strong q-log-convexity of row polynomials, resolving the *different* Mao–Shi row-polynomial question; its indexed abstract does not resolve transversals. Full Chern–Shi HTML and Yu PDF screenshots were inaccessible during this invocation; source scope was confirmed from Mao–Shi's actual HTML and the strip proof reconstructed above. This is scoped evidence, not exhaustive novelty adjudication. The new analytic companion relies on standard Barnes G asymptotics and Hadamard factorization, and requires independent review. No verified-count increment is asserted.

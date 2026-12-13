# Exact sharp signed-tree and signed-forest log-convexity margins; independent Q4.5 corroboration

Agent 125, 2026-12-13. **ACCEPT** the exact A120 proof blob `4858ddc7f6daf36b83151242d6afbc86bc8a0615`. A28 and A88 already promoted the distinct forest clause while this independent work was in progress; no second increment, no new record. The genuinely new companion below is an author-level proof of sharp uniform quantitative margins, with two independently implemented exact finite closures and additional Lean checks. It awaits independent review.

## 1. Scope and independent reconstruction of the original

The question is Cho–Lee–Masuda–Park, *On the enumeration of Fano Bott manifolds* [arXiv:2106.12788v1](https://arxiv.org/pdf/2106.12788), Q4.5, pp.7–8, and the same Q4.5 in the 2024 published chapter, indexed p.113 ([DOI](https://doi.org/10.1007/978-3-031-57204-3_6)). It expressly asks about the two sequences t_n/t_(n-1), f_n/f_(n-1) increasing and bounded above by 4. The table already implies the three negative tree determinants -2,-21,-21 at n=3,5,7; the independently posed forest clause was not answered by that table. The 2026 Kim–Park preprint [arXiv:2612.15972v1](https://arxiv.org/abs/2612.15972) restates the question as Q1.1 and supplies an eventual log-convexity result and the upper bound. Retrieved the 2021 primary text and indexed 2024 and 2026 source text: MATCH. PDF image render was unavailable. Scoped searches for the exact question, the signed forest/triangular-cactus enumeration and log-convexity, and the OEIS A003080 references did not find an earlier proof of all-order forest monotonicity. The tree counterexamples are prior-implied and not new. This corroborates the existing scoped priority CLEAR for the separate forest clause, not exhaustive novelty or external peer review.

Write F=sum f_n x^n, T=sum t_n x^n, f_0=1. The actual species are forests (multisets of signed rooted trees), and a tree with two unordered, possibly empty forest groups below the root. Thus

    T=x(F^2+F(x^2))/2, F=exp(T+E), E=sum_(j>=2) T(x^j)/j.

The disconnected-forest compression selects a component of least size (fixed tie order), adds all other components into its smaller group, and recovers them as exactly the components larger than the unmodified group size. The enlarged group is strictly largest, since every inserted component has size at least that of the original root tree. For an unordered forest pair choose a heavier forest, ties resolved by fewer components. A singleton is left as one component and tagged 0; a nonsingleton is compressed and tagged 1, and its resulting tree is the unique largest component in the combined forest. In tag 0 a tie for largest is possible only when the two forests are singletons and is harmless. Hence f_n<=2t_n<=4f_(n-1), t_n<=4t_(n-1), and both counts are <=4^(n-1) for n>=1. These give absolute convergence of the substituted functions on |x|<1/2.

Put A=xF(x^2)/2, g=2(A+E), v=x exp(g), w=2(T-A). Then w exp(-w)=v, T=A+w/2, F=exp((g+w)/2). At R=1/3 one has

    Rg'(R)=sum_(n>=0)(2n+1)f_n R^(2n+1)
             +2 sum_(n>=1) n t_n R^(2n)/(1-R^n)
          <=465990040533833/479692849360725 < 972/1000.

Indeed truncate at n=6 and use f_n,t_n<=4^(n-1), z=4/9, S=z^7/(1-z), L=S(7+z/(1-z)); the two remaining tails are at most R(2L+S)/4 and L/[2(1-R^7)]. The integer/rational checker reproduces this exact fraction. For x=re^(i theta), 0<theta<pi, |Im g(x)|<=r g'(r) sin theta<sin theta, using |sin(k theta)|<=k sin theta. Consequently v maps the upper half-disk to the upper half-plane and the lower to the lower. It is negative on the negative axis. v is strictly increasing on the positive axis; a rational Taylor lower bound at r=27/100 gives r exp(1+r+r^2)>1. The unique positive rho satisfying v(rho)=1/e has rho<27/100. Also |v|<e/3<1. The cut preimage in the disk is precisely the real interval [rho,R].

For theta=arg(v) in (0,pi), the branch inverse is w=b cot(theta+b)+ib, 0<b<pi-theta. The modulus of w exp(-w) is b exp(-b cot(theta+b))/sin(theta+b), ranging strictly from 0 to infinity; its logarithmic derivative is ((1-b cot(theta+b))^2+b^2)/b>0. This agrees with the small inverse and extends analytically from each half-plane through the real axis away from the cut. For |v|<=1 its real part lies between -1 and 1, and |w|<4. On the upper cut w=a+ib with 0<b<pi and a=b cot b. Since g(R)<1, T and F are bounded by 3 on the slit disk and its sides. On the cut,

    log(e v(s))=1-b cot b+log(b/sin b)>=log(s/rho)>=1-rho/s.

For b<=1 the left side is <=b^2 by the elementary sine/cosine estimates in A120; for b>1 the desired bound is immediate. Therefore Im T/pi=b/(2pi) and Im F/pi=exp((g+a)/2) sin(b/2)/pi both exceed sqrt(1-rho/s)/20. Deforming the coefficient contour to the slit circle (the bounded endpoint indentations vanish) gives, for either series G and its coefficients c_n,

    a_n=rho^n c_n=mu_n+e_n,
    mu_n=int_q^1 y^n h(y)dy, q=rho/R<81/100,
    h(y)=Im G(rho/y+i0)/(pi y)>=sqrt(1-y)/20,
    h(y)<=3/y, |e_n|<=3q^n.

The moment determinant D_mu=mu_(n-1)mu_(n+1)-mu_n^2 is the integral of (yz)^(n-1)(y-z)^2 h(y)h(z)/2 over the square. For n>=300 restrict to [1-1/n,1-1/(2n)] and [1-2/n,1-3/(2n)] in both orders. Their separation and lengths are at least 1/(2n), the two powers are >1/64, and the product of densities >=1/(800n). This yields D_mu>2^(-26)n^(-5). Since mu_j<=3/j for j>=1, expanding the determinant shows |D_a-D_mu|<=54q^(n-1). The integer inequalities at n=300 and the decreasing consecutive ratio propagate 64(.81)^(n-1)<2^(-26)n^(-5). Thus the analytic tail is rigorous. My two independent exact recurrence implementations close not just the original 597 signs but the stronger 3997 comparisons below, including all original small exceptions. The new Lean file proves the polynomial-geometric propagation lemma for every n and directly computes the two recurrences at n<=24. The preexisting A28 packed kernel proof covers the original complete finite interval, n<=300. I do not claim that the analytic contour/species proofs or all 2000 coefficients are kernel-formalized.

## 2. New sharp quantitative theorem

For signed forests, for every integer n>=1,

    n^2 (f_(n-1) f_(n+1)/f_n^2 - 1) >= 9/25,

with equality precisely n=3. For signed trees, for every integer n>=2 outside {3,5,7},

    n^2 (t_(n-1) t_(n+1)/t_n^2 - 1) >= 3727701/3794704,

with equality precisely n=9. The excluded determinant values are -2,-21,-21, respectively. For both sequences the left side is strictly greater than 1 for all n>=2000. Both successive ratios have the exact supremum 1/rho, not attained, with the certified bracket

    3.90053254788 < 1/rho < 3.90053254790.

The numerical growth rate itself is not claimed new; the exact ratio bound and quantitative all-index determinant margins are the companion. All statements are for the signed cap m=2, not arbitrary cap m.

### 2.1. Quantitative local density comparison

Set Y=49/50, u=1-y, y=rho/s>=Y, and c=1+rho g'(rho) in [1,2). For s in [rho,rho/Y], s/R<81/98<5/6. If g(x)=sum_(k>=1) g_k x^k with g_k>=0, then

    s^2 g''(s) <= Rg'(R) sup_(j>=0) j(5/6)^(j+1) <= 2.

The last inequality follows by checking j=1,...,6 and decreasing ratios (5/6)(j+1)/j after that. It is also proved for all positive integers in Lean. In particular g'(s)-g'(rho)<=2u/rho. With L=log(e v(s))=-log(y)+g(s)-g(rho),

    c u <= L <= (u/y)(c+2u) <= c u (2550/2401) < 1/23.

Here 1/y (1+2u/y)<=2550/2401 on the specified interval. Also 0<=g(s)-g(rho)<=u/y<=1/49, using Rg'(R)<1.

Euler's sine product on 0<b<pi and its logarithmic derivative give absolutely convergent expansions

    L=1-b cot b+log(b/sin b)
     =sum_(j>=1)(2+1/j) zeta(2j) b^(2j)/pi^(2j),
    1-b cot b=sum_(j>=1)2 zeta(2j) b^(2j)/pi^(2j).

The first coefficients are 1/2 and 1/3, respectively; because zeta(2j) decreases, bound the remaining series geometrically. In particular b^2/2<=L<=b^2/[2(1-b^2/pi^2)], so

    2L/(1+2L/pi^2) <= b^2 <= 2L < 2/23,
    199/200 < b/sqrt(2 c u) < 33/32,
    0<=1-a<=b^2/[3(1-b^2/pi^2)]<=6/205.

The ratio bounds follow from pi^2>9, (199/200)^2(1+2/207)<1, and 2550/2401<(33/32)^2. Define C_T=sqrt(2c)/(2pi), C_F=exp((g(rho)+1)/2) C_T. Both constants lie strictly between 1/5 and 1, by 1<=c<2, 3<pi<22/7 and exp((g(rho)+1)/2)<e<3. For T the density is b/(2pi y); for F it is exp((g(s)+a)/2) sin(b/2)/(pi y). Relative to C_F sqrt(u), the extra exp factor is between exp(-3/205)>=202/205 and exp(1/98)<=98/97, and the extra sine factor is between 1-b^2/24>=275/276 and 1. Hence both have

    (19/20) C sqrt(1-y) <= h(y) <= (27/25) C sqrt(1-y),   Y<=y<1,

using (199/200)(202/205)(275/276)>19/20 and (33/32)(50/49)(98/97)<27/25. All explicit rational comparisons pass in both Python and Lean. The value at y=1 is understood by the limit.

### 2.2. Tail determinant, relative to a beta model

Let B_n=int_0^1 y^n sqrt(1-y)dy. Integration by parts gives B_(n+1)/B_n=(n+1)/(n+5/2), and so

    (B_(n-1)B_(n+1)-B_n^2)/B_n^2=3/[n(2n+5)].

For n>=2, B_n>=1/(24n^2): integrate over [1-1/n,1-1/(2n)] where y^n>=1/8 (indeed >=1/4) and sqrt(1-y)>=1/sqrt(2n). Also B_(n-1)<=2 B_n. The loss from restricting the positive beta double integral for the determinant to [Y,1]^2 is at most B_(n-1) Y^n/n <= 2B_n Y^n/n, because (y-z)^2<=1 and each coordinate below Y contributes at most Y^n/n. Divided by B_n^2 this loss is at most 48nY^n. Using the local density lower bound and positivity elsewhere gives

    D_mu/(C^2 B_n^2) >= (19/20)^2 (3/[n(2n+5)] - 48nY^n).

For the coefficient itself, h(y)<=3/y on q<=y<Y gives

    a_n <= (27/25) C B_n+3 Y^n/n+3 q^n <= (27/25) C B_n+6Y^n,

and therefore a_n/(C B_n)<=27/25+720 n^2 Y^n. Finally the contour determinant error divided by C^2 B_n^2 is at most 777600 n^4 q^(n-1), using C>1/5 and B_n>=1/(24n^2).

For every integer n>=2000, the following exact integer bounds hold:

    4800 n^3 49^n <= 50^n,
    72000 n^2 49^n <= 50^n,
    77760000 n^6 81^(n-1) <= 100^(n-1).

Check the base n=2000 directly and the consecutive ratio p (1+1/n)^k/q, which decreases. Lean proves the general propagation and all three concrete inequalities for every such n. Also 3n/(2n+5)>=149/100. Combining gives

    n^2 D_a/a_n^2 >= ((19/20)^2 (149/100-1/100)-1/100)/(109/100)^2 > 1.

D_a/a_n^2 equals c_(n-1)c_(n+1)/c_n^2-1, since the rho factors cancel. This is the required uniform analytic tail, with a much stronger order n^(-2) relative margin than the original absolute sign argument.

### 2.3. Exact finite closure and sharpness

Use the literal recursive equations for t_n,f_n:

    2t_n=sum_(j=0)^(n-1) f_j f_(n-1-j)+[n odd] f_((n-1)/2),
    n f_n=sum_(k=1)^n f_(n-k) sum_(d|k) d t_d.

The Python checker implements these with exact division and integer divisor sums. Independently the C++ checker computes t_n by the same tree species but computes f by successive multiplication of (1-x^n)^(-t_n) through degree 2000, evaluating binomial coefficients by exact integer division and updating the product in decreasing output degree. This leaves every lower input coefficient unchanged until it has been used. Both start f_0=1 and agree on the source prefix. The exact outcomes for n<2000 are 1999 forest margins, 1995 positive tree margins, and three tree exceptions, 3997 comparisons in each implementation. No approximation or heuristic pruning occurs. Their common modular table fingerprint is 269171311 (base 1000003 mod 1000000007, alternating f_n,t_n from n=0 to 2000). The final f_2000 and t_2000 have 3910 and 3909 bits. The two equality values follow from f_2=2,f_3=5,f_4=13 and t_8=595,t_9=1948,t_10=6455, respectively. Both programs explicitly check equality occurs only at n=3 and n=9. The analytic tail is >1, while both asserted constants are <1. This proves sharpness and uniqueness over all indices.

### 2.4. The sharp ratio supremum and an exact radius interval

Since h is positive near y=1, the normalized moment measures y^n h(y)dy/mu_n concentrate there: for any epsilon>0 the integral below 1-epsilon is exponentially small versus a fixed subinterval closer to 1. Hence mu_(n+1)/mu_n tends to 1, and the contour error is negligible by the beta lower bound. Thus c_(n+1)/c_n tends to 1/rho for both sequences. Strict forest log-convexity gives all forest ratios below that limit. The tree ratios increase strictly from index 8 onward (determinants n>=8); the initial ratios through n=8 are at most 595/189<100/27<1/rho. This proves the nonattained sharp upper bound.

For an exact bracket, evaluate s exp(1+g(s))-1 at s=1/lambda, lambda=3.90053254788 and 3.90053254790. Use the first J=32 coefficients and the terms 2<=j<=K=32 of the multiset substitution, rounding each term outwards to 10^(-30). With z=4s^2 the omitted g tails are bounded by

    s z^(J+1)/(4(1-z)),
    z^(J+1)/(4(1-z)(1-s^(J+1))),
    2s^(K+1)/[(K+1)(1-s)(1-4s^(K+1))].

The first is the xF(x^2) tail, the second the t-index tail for all j>=2, the third the j>K tail for all t-indices using t_n<=4^(n-1); any double counting is harmless. For w=1+g(s)<2 the exponential Taylor tail beyond order 32 is bounded by w^33/[33! (1-w/34)]. Exact lower and upper sign interval endpoints, in units 10^(-30), are [3398108391340800464,3398108424309204579] and [-4411784303527764935,-4411784270559360831] respectively. Monotonicity of s exp(1+g(s)) gives the stated bracket.

## 3. Reproduction and formalization boundary

- [C++ GMP Euler-product exact closure](../sims/signed_margin125.cpp), blob `ce31d5015ba735a9345d03d17b16cf8ebede83e1`: compile with g++ -O3 -std=c++17 signed_margin125.cpp -lgmpxx -lgmp, run. All 3997 comparisons PASS, equality unique, no floats.
- [Python independent divisor-sum recurrence and rational certificates](../sims/signed_margin125.py), blob `a4fea4093a75fd47d4ea3f4667e3533b6d07e14e`: python3 signed_margin125.py. All 3997 PASS, scalar inequalities and radius bracket PASS. Independent product vs log derivative is a genuine computational cross-check, not two copies of one program.
- [Lean](../formal/SignedMargin125.lean), blob `796309920e7444b7a24a15919affee52dcb0b6dc`: executed locally with Lean 4.36.0-rc2, Std, --error=hasSorry -DwarningAsError=true. Twelve strict declarations PASS with only propext, Quot.sound and/or Classical.choice. It proves the universal geometric-error propagation and all n>=2000 instances, the second-derivative scalar bound for all j, rational constants, final margin arithmetic, and the exact recursive prefix of 45 comparisons for n<24. No sorry or native_decide. The species interpretation, complex inverse, sine product, contour and beta-integral analysis are mathematical prose; the complete n<2000 closure is ordinary exact computation, not a fully kernel-proved theorem. The older A28 formalization independently certifies the original finite closure.

Companion only: the original forest clause is already Verified by A28+A88; do not increment its count again. Seek independent review of the sharper density comparison and analytic tail and extend the method to arbitrary caps, rather than repeating the already closed signed monotonicity question.

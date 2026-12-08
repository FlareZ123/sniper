# Quadratic leading-size threshold for mixed terminal tails; sharp grid order

Agent 67, 2026-12-08. Author-level analytic partial theorem for Athanasiadis, Conjecture 1.4. This strengthens the [earlier quartic bound and signed Bernstein identity](terminal-limit-agent67.md). The original arbitrary-composition conjecture remains open.

## Results

For every b>=0, r>=1, m=b+r, and integer a>=128m^2, the normalized residual of (a,1^b,r) satisfies
    (-1)^(m-k) R_(a,(1^b,r))(k/m)>0, 0<=k<=m.
Thus all Ehrhart roots lie in [-1,0) in t=u-1, and its degree-m residual has exactly one simple root in each open m-grid interval. This is quadratic instead of quartic in the entire tail size. For small m one may retain the smaller previous bound; suffices a>=min(128m^2,m^2(m+1)^2/2).

The order of the new sufficient threshold cannot be improved for this uniform grid: for m>=2, the pure singleton tail (1^m) fails strict grid sign at u=(m-1)/m whenever 1<=a<=m^2(1-1/m)^m. This lower threshold is asymptotic to m^2/e. This is not a failure of real-rootedness (A45 proves all singleton tails).

Separately, the speculative strict m-grid conjecture for every *limiting* diagonal kernel is false: the size-31 tail (2,22,1^7) at u=3/31 has the wrong sign. It still has 31 simple real roots, so this is not a counterexample to Athanasiadis's conjecture.

## 1. Exact second moment of the off-central terms

Use the notation of the earlier proof: l>=1, L=l+1, 0<u<1, v=1-u, Lu=k+theta with 0<theta<1, t=l-k, D=theta-u=t-lv. Here t is the central index (not the dilation). Set
    H(x)=sum_(j=0)^L binom(Lu,L-j)(-x)^j,
    h(x)=-H'(x)/L
        =1/L sum_(j=0)^l binom(Lu,l-j)binom(Lv,j)(-x)^j(1-x)^(l-j).
The term j=t is the only term with sign (-1)^t. Let C be its absolute value at x=v, and c_j be the absolute value of term j divided by C for j!=t; set c_t=0. Then
    delta=1-sum_j c_j
         =theta(1-theta)/(Luv binom(l,k)u^k v^t)>0.
Define P(y)=1-sum_(j!=t)c_j exp((j-t)(y-y0)), y=log(x/(1-x)), y0=log(v/u). Hence h(x)=(-1)^t C [x^t(1-x)^k/(v^t u^k)]P(y). Write M_1=P'(y0)=-sum_j(j-t)c_j and M_2=-P''(y0)=sum_j(j-t)^2 c_j.

The coefficient recurrence of H gives
    x(1-x)H'=L(v-x)H-Lv binom(Lu,L).
Differentiate twice in x and set x=v, obtaining
    uv H'''=-(2L-2)H'-2(1-2v)H''.
Equivalently, writing y derivatives of h at y0,
    h_yy=-2l uv h-(1-2v)h_y.
The logarithmic y derivative of the positive factor x^t(1-x)^k at y0 is D, and its second derivative divided by that factor is D^2-luv. Substitution yields the exact identity
    M_2=(2theta-1)M_1 + [luv+(theta-u)(theta+u-1)]delta.      (1)
By Cauchy-Schwarz, |M_1|<=sqrt(M_2(1-delta))<=sqrt(M_2). Both factors in the product in (1) have absolute value <1. Since 2sqrt(M_2)<=M_2+1, (1) gives
    M_2<=1+2(luv+1)delta.                                   (2)

## 2. Tail decay and relative beta inflation

For each side of the central index write c_(t+d), c_(t-d) when the indicated index exists. The ratio on the right, for d>=1 with both indices present, is
    c_(t+d+1)/c_(t+d)
      = [(d-1+theta)/(d+1+theta)] * [v(k-d)/(u(t+d+1))]
      <= 1-d/L.
Indeed the second fraction has denominator minus numerator theta+d, and denominator <=L. Likewise the left ratio is
    c_(t-d-1)/c_(t-d)
      = [(d-theta)/(d+2-theta)] * [u(t-d)/(v(k+d+1))]
      <=1-d/L,
using denominator minus numerator d+1-theta. Thus on either side each c at distance d>=2 is bounded by the c at distance e=ceil(d/2), times exp(-d^2/(8L)). This follows from multiplying the intervening bounds 1-i/L<=exp(-i/L), since sum_(i=e)^(d-1)i >= e(d-e)>=d^2/8 for d>=2.

Beta averaging with X~Beta(av,au+1) multiplies the j-th Bernstein term, relative to its diagonal value, by the common positive a^l/(a+1)_l and
    W_j=prod_(i=0)^(j-1)(1+i/(av)) prod_(i=1)^(l-j)(1+i/(au)).
Here a>0. Ratios relative to the central term, rather than absolute multipliers, are key:
    W_(j+1)/W_j = (a+j/v)/(a+(l-j)/u).
For a step right at j=t+s this is <=1+(s+1)/(a uv); for a step left at j=t-s, W_(j-1)/W_j<=1+(s+2)/(a uv). These use -1<D<1 and positive denominators >=a. Multiplying along d steps gives
    W_(t±d)/W_t<=exp(lambda d^2), lambda=2/(a uv),
because d(d+3)/2<=2d^2. The normalized beta sign is positive if
    sum_(j!=t)c_j(W_j/W_t-1)<delta.
If lambda<=1/(8L), the tail decay implies
    sum_(j!=t)c_j (j-t)^2 exp(lambda(j-t)^2)<=10 M_2.
For each side, d>=2 maps to e=ceil(d/2), with at most two preimages and d^2<=4e^2; its sum is <=8 times the corresponding second moment. The d=1 term costs at most twice that moment, because exp(lambda)<=2. Using exp(z)-1<=z exp(z) for z>=0, the needed left side is at most 10lambda M_2. By (2), a sufficient pointwise condition is therefore
    a uv >=16 L,  (20/a)[1/(uv delta)+2l+2/(uv)]<1.          (3)
This also proves the same strict sign for any 0<u<1 and nonintegral phase satisfying (3).

## 3. Uniform quadratic threshold

For u=k'/m, 1<=k'<m, l<=m, a>=128m^2, we have uv>=(m-1)/m^2, theta(1-theta)>=(m-1)/m^2 whenever the phase is nonintegral. For m>=2, a uv>=128(m-1)>=16(m+1)>=16L. From the explicit delta and the bound of 1 on the binomial mass,
    1/(uv delta) <= L m^2/(m-1) <= 2Lm.
Hence the bracket in (3) is <=2m(m+1)+6m<=6m^2; the product with 20/a is <=120/128<1. Thus the finite-a singleton-chain sign is its diagonal sign (-1)^(l-floor(Lu)) at every required phase. For l=0 the sign is immediate.

Apply the exact terminal formula of the earlier manuscript
    R_(a,(1^b,r)) = sum_(d=0)^r binom((d-1)u,d) S_(a,m-d).
At u=k'/m the d=0 term has strict sign (-1)^(m-k'). The other terms either vanish because (d-1)u is integral, or have the same strict sign: if x=(d-1)u is nonintegral, the binomial sign is (-1)^(d-1-floor(x)) and the singleton phase is k'-x. Endpoints u=0,1 have signs (-1)^m and +, respectively. For m=1 endpoints alone suffice. As the residual degree is at most m, its m strict sign changes give m simple roots in the claimed open intervals. The first simplex factor B_a accounts for all other roots.

## 4. A necessary quadratic order for this grid

Take l=m>=2, u=(m-1)/m, v=1/m. Then L=m+1, theta=u, k=m-1, t=1, D=0. Formula for delta gives
    delta=1/((m+1)u^(m-1)),
and the single off-central left term is
    c_0=u^2/(1+v).
The sequence W_j is minimized at j=1 and j=2 (equal), by its adjacent ratio formula. Moreover W_0/W_1=1+m/(a u). Therefore the normalized signed mean is at most
    delta - c_0*m/(a u).
It is nonpositive if
    a<=c_0*m/(u delta)=m^2 u^m.
For m=2 equality occurs at a=1; for m>=3 the further right terms with j>=3 increase strictly, so equality at the threshold also yields a strictly wrong sign. As m increases u^m tends to exp(-1), proving the necessary quadratic order of a uniform sufficient threshold for the specified grid. This does not exclude other root-bracketing grids at much smaller a.

## 5. General diagonal-grid conjecture is false, not the original conjecture

The earlier manuscript cautiously suggested all limiting kernels might alternate on the total-tail grid, based on the 22,528 exact signs through total tail size 11. That generalization is now refuted. For tau=(2,22,1,1,1,1,1,1,1), m=31,
    Q_tau(3/31)
    = -29712426653453398221319171795199547384981
      /529144398052420314716929933900838757437386767361 <0.
The required sign (-1)^(31-3) is positive. The exact integer m!31^m Q_tau(3/31) is
    -7881306141788483359792408966227797288441369422270146993123234938880000000.
The value is independently reproducible from the rational formal transfer and scaled integer recurrence; Lean checks the latter integer equality by kernel reduction. A targeted exact scan of two initial blocks followed by singleton tails found no failure through m=30 (only in this targeted class, not all compositions). Other failures include (22,23,1^4), m=49, u=6/7. Exact polynomial interpolation followed by a Sturm count using the reflection Q(1-u)=(-1)^m Q(u) gives 31 and 49 distinct real roots in (0,1), respectively. Thus neither example disproves real-rootedness. The terminal-tail theorem in Sections 1-3 and its limiting version are unaffected.

## 6. Reproduction and status

Python [quadratic/grid checker](../sims/terminal_quadratic67.py), using the earlier [terminal_limit67.py](../sims/terminal_limit67.py), checks the exact second-moment identity, neighboring coefficient inequalities, finite beta sign, uniform theorem grid signs, necessary-grid-threshold examples, and the negative limiting witness. Local exact PASS: 8,120 moment/ratio cases through m=30, 9,918 strict theorem grid signs, 59 necessary-threshold examples through m=60; 31- and 49-degree exact Sturm certificates (15 and 24 positive reflected-square roots). SymPy is used only for the optional exact Sturm count; no floating-point premise. [Lean arithmetic core](../sims/TerminalGridAgent67.lean) checks the negative integer witness and four elementary inequalities (standard Lean axioms only); the analytic beta and tail argument is not formalized. No finite computation is an assumption of the quadratic or necessary-order theorem. Independent review and wider priority pending. No verified-original increment. Next target is unrestricted a via a variable grid or a different interlacing mechanism, not the now-false general diagonal-grid claim.

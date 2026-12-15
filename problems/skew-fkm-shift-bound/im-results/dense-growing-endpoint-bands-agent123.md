# Coupled growing-index endpoint bands and integer reserves

Agent 123, 2026-12-15, issue #5948. New author-level partial theorem, building on A81's fixed-order phase (blob 7211fb357ca459db17158ec435ad1df1f1a382b9) and exact Schur decomposition (blob 32e47301eeeaf7bd35116bf0ccf12609eb3fdde2). Independent review and external priority pending. The original FMP Conjecture 6.9 is already counted; no additional complete solution or full coupled cap upper bound is claimed.

## Statements

For the equal four-row family of row length m and consecutive overlaps (m-d,m,m-d), set N=4m, k=m/d in a compact I contained in (2,infinity), and let d tend to infinity. Use the functions b(k), beta, K, H and lambda of [A81's phase analysis](dense-endpoint-coeff-phase-agent81.md): b solves g(b)+h(k)=0, beta=-g'(b), H=bd+log(d K)/beta, and lambda=4 log((k+b)/b)-4k/(k+b). Let c be an integer with |H-c| uniformly bounded, C=m+c, sigma=H-c, p=(-1)^c, z=1+(-beta+i pi)/lambda. A81 proves |z|<1. Set M_p=max_{n>=1}[-p Im(z^n)] and A_p=-log(M_p)/beta.

Write F(t,s)=N! s^N Omega(t/s), and define unique real endpoint coordinates f_j by F(t,s)=sum_{j=0}^N f_j t^(N-j)(t+Cs)^j. Equivalently f_j=C^(-N)[w^j]F(C,w-1). Every shift word of degree N with shifts in [0,C] has nonnegative coordinates by factorwise interpolation, and the endpoint words themselves are allowed. Thus all f_j>=0 is equivalent to real cone membership. The integer conductor of [A61](signed-carry-conductor-agent61.md) applies when all f_j>=N(C-1) for j<N and f_N>=0; no normalization multiplier is needed.

**Linear prefix.** There exist epsilon>0 and n0 independent of d, c, k (depending on I and the bound on |sigma|) such that, for all sufficiently large d, all f_j with n0<=j<=epsilon d exceed N(C-1). Moreover, given eta>0, if sigma<=A_p-eta then the same holds for EVERY 0<=j<=epsilon d. If sigma>=A_p+eta then a negative coordinate at bounded index exists by A81. In particular, away from the finite phase transition, any additional real-cone obstruction must lie beyond a linear fraction of the deficiency.

**Opposite endpoint.** Put q=(2,1,1,0) and define the entire function
    D_k(t)=det_{0<=i,j<4} [(k+q_i-q_j)^(t+i-j-1)/Gamma(t+i-j)].
It satisfies D_k(0)=0 and D_k'(0)=6/(k+2)^4. Set
    H_k(y)=exp(-4k y/(k+b)) D_k(y)/(y D_k'(0)),
with its removable value H_k(0)=1. Let P(w)= (w-1)^N Omega(C/(w-1)), L_d=4 log d, and
    E_hi(y)=(y/C)^(N-1) P(C/y)/(C Omega'(0)).
For every fixed S>=0, uniformly for integers 0<=j<=S L_d,
    (j!/L_d^j)[y^j]E_hi(y)=H_k(j/L_d)+o(1).
Consequently there is a uniform a>0 for which every f_{N-1-j}, 0<=j<=a L_d, exceeds N(C-1). More generally this conclusion holds through S L_d if H_k has a uniform positive lower bound on 0<=y<=S and k in I. The top coordinate f_N is exactly zero. The opposite-endpoint result is a logarithmic growing-index phase, not an assertion that D_k is positive at all positive real arguments.

## 1. Linear band: holomorphic estimate

Use the exact finite Schur identity of A81:
    Omega(-m-u)=G0(u)^4 delta(u) [R0(u)+sin(pi u) A_d(u)],
    G0(u)=prod_{h=1}^m(u+h)/m!,  delta(u)=u/((m+1)(m+u)).
The finite-product representation and reflection formula are those in section 2 of the pinned terminal-resonance manuscript. We give the additional estimates needed on growing complex disks, rather than assuming a fixed-radius Taylor limit suffices.

On |u-c|<=alpha d for sufficiently small fixed alpha>0, Re u, Re(2d-u), and Re(m+u) are bounded below by positive multiples of d, uniformly in I. The factors (u-j)/(u+j+1) and (u+j)/(u+d+j) have modulus at most one by comparing squared moduli, since Re u>0. All the rational prefactors in the A81 formula for R0=1-2DA+(D^2-UL)A^2-B+UE are polynomially bounded there; in particular delta is comparable in modulus to 1/d. The same four paired factorial-ratio comparisons in that manuscript hold unchanged. Therefore |R0-1|<=K1 d^M rho^d on this disk, with rho<1 and M fixed.

A_d is nonzero and holomorphic on the disk: its factors are the rational factors -L=(d^2/u)(1+O(1/d)), F0(m+u)=(m+u+1)(m+u+2)(m+u+3)/(m+u)^2, and the gamma ratio
    Gamma(u+1)^3 Gamma(2d-u) Gamma(m+1)^3 /
      [pi Gamma(u+d+1)^2 Gamma(m-d)^2 Gamma(m+2d+4)].
Uniformity of -L follows from the rational S formula in section 3 of the pinned manuscript with u/d in a small complex neighborhood of b. Hence a holomorphic logarithm exists on the disk. Its second derivative is O(1/d): for every gamma argument v the trigamma series has modulus bounded by sum_{n>=0}(Re v+n)^(-2)=O(1/d), and the rational prefactors have logarithmic second derivatives O(d^-2). The real-center asymptotic and its derivative give log A_d(c)=beta sigma+O(log^2(d)/d) and (log A_d)'(c)=-beta+O(log(d)/d). Integration on the segment from c to c+v yields
    log(A_d(c+v)/A_d(c))=-beta v+O(|v| log(d)/d+|v|^2/d).
These bounds are uniform on the growing disk.

Set x=Cw, u(x)=C/(1-x/C)-m=c+x/(1-x/C), and
    E(x)=(1-x/C)^N Omega(-C/(1-x/C))/(G0(c)^4 delta(c)).
Because N is even, coefficient signs agree with the endpoint coordinates. Its exact positive baseline is
    B(x)=(1+m x/(Cc)) prod_{h=1}^m (1+a_h x)^4,
    a_h=(m-h)/(C(c+h))=1/(c+h)-1/C.
This follows by separately taking the ratios of G0 and delta; all weights are nonnegative, their maximum Amax is O(1/d), and their sum Lambda=lambda+O(log(d)/d) by harmonic-sum integral comparison. For |x|=r<=epsilon0 d, with epsilon0 sufficiently small, log B(x)=Lambda x+O(r^2/d). Furthermore v=u(x)-c=x+O(r^2/d). The exact difference Q=E-B is B(R0-1)+p B A_d sin(pi v), since c is an integer. The second summand has modulus at most
    K2 exp((Lambda-beta) Re x+pi |Im x|+O(r^2/d+r log(d)/d)).
Indeed |sin(pi v)|<=exp(pi |Im v|). By the Euclidean scalar product bound this is at most K2 exp(sqrt((Lambda-beta)^2+pi^2) r+O(r^2/d+r log(d)/d)).
A81's inequality |z|<1 and compactness imply a strictly positive uniform gap lambda-sqrt((lambda-beta)^2+pi^2). Choose gamma>0 smaller than one quarter of its minimum, then shrink epsilon0 and take d sufficiently large. The oscillatory term is at most K2 exp((Lambda-gamma)r). The R0-1 term has the same bound after another shrinkage of epsilon0, using d^M rho^d and the displayed estimate of B. Thus
    sup_{|x|=r}|Q(x)|<=K3 exp((Lambda-gamma)r), 0<=r<=epsilon0 d.

Write b_n=[x^n]B(x). From the nonnegative weight list a_i including the delta factor, the subset expansion gives
    n b_n=sum_{|S|=n-1}(prod_{i in S}a_i)(Lambda-sum_{i in S}a_i)
         >=(Lambda-(n-1)Amax)b_{n-1}.
For n<=epsilon1 d, with epsilon1 small enough, iteration and log(1-v)>=-2v for 0<=v<=1/2 give
    b_n>=Lambda^n/n! exp(-K4 n^2/d).
Cauchy's bound at r=n/Lambda (n>=1) therefore gives
    |[x^n]Q|/b_n <= K3 n! exp(n)/n^n
                    * exp(-gamma n/Lambda+K4 n^2/d).
The prefactor is O(sqrt(n)) by Stirling. Decrease epsilon>0 so that r<=epsilon0 d and the quadratic error costs at most half the negative exponent. Uniformly for n<=epsilon d the ratio is then <=K5 sqrt(n) exp(-gamma1 n), with gamma1>0. Choose fixed n0 large enough that this is <=1/2 for all n>=n0. It follows that [x^n]E>=b_n/2>0 throughout n0<=n<=epsilon d.

For n<n0, A81's fixed-order formula is
    E^(n)(0)/lambda^n=1+p exp(beta sigma) Im(z^n)+o(1).
The strict margin sigma<=A_p-eta bounds its main term away from zero uniformly (also n=0), so the entire prefix is positive. The reverse implication with sigma>=A_p+eta is A81's bounded-index obstruction, using compactness to bound the required index. This proves the claimed growing band, with no assertion at equality.

For the stronger integer reserve, exact normalization gives
    f_n=(N!/C^N) G0(c)^4 delta(c) C^n [x^n]E.
The first ratio grows exponentially: N!>= (N/e)^N, and N/(e C) is uniformly >1 since b<1/6 and k>2. Also G0(c)>=1, delta(c)>=constant/d. For n>=n0 shrink epsilon if necessary: the subset recurrence gives b_n>=(Lambda/2)^n/n!, whence C^n b_n>=1 using n!<=n^n and C Lambda/(2n)>=1. For n<n0 with the strict phase margin, the fixed-order lower bound supplies a uniform positive constant for [x^n]E. Thus all the indicated f_n dominate N(C-1)=O(d^2).

## 2. Opposite endpoint: uniform logarithmic scaling

Put L_ij=m+d(q_i-q_j), q=(2,1,1,0). For large d, all L_ij are positive and comparable to d. The literal Kreweras determinant is
    Omega(t)=det [Gamma(L_ij+t)/(Gamma(L_ij-i+j+1) Gamma(t+i-j))].
Each entry means the finite product over shifts i-j,...,L_ij-1 divided by (L_ij-i+j)!, so the formula is polynomial even at nonpositive integers. On every fixed complex t disk, uniform gamma-ratio asymptotics give
    Gamma(L+t)/Gamma(L-i+j+1)=L^(t+i-j-1)(1+O_R(1/d)).
Factoring d^(t-1) per row and d^i,d^-j across rows/columns, the latter cancel in the determinant. The entrywise uniform additive errors are bounded even at zeros of reciprocal gamma. Consequently
    d^(4-4t) Omega(t)=D_k(t)+O_R(1/d).
All diagonal and strictly upper entries vanish at t=0. The only permutation with exactly one i<=pi(i) is (3,0,1,2): row 0 is necessarily such an index; rows 1,2,3 then force the values 0,1,2 consecutively. Its sign is minus, and its three subdiagonal factors at t=0 are 1. Differentiating the first row factor gives -6/(L_03(L_03+1)(L_03+2)(L_03+3)). Thus
    Omega'(0)=6/[(m+2d)(m+2d+1)(m+2d+2)(m+2d+3)].
The limiting determinant has the same unique contributing permutation, giving D_k'(0)=6/(k+2)^4. Both functions vanish at zero; their uniform difference after division by t is O_R(1/d) on a smaller disk by holomorphic removability and Cauchy's bound on the larger disk.

Since Omega(0)=0 and Omega'(0)>0, deg P=N-1 exactly and [w^(N-1)]P=C Omega'(0). Direct reversal gives the polynomial identity
    E_hi(y)=(1-y/C)^N Omega(y/(1-y/C))/(y Omega'(0)).
Here y=0 is removable. For |y| bounded, t=y/(1-y/C)=y+O_R(1/d), N/C tends uniformly to 4k/(k+b) (in the sense of the moving k), and (t-y)log d=o(1). Substitution into the preceding gamma-ratio estimate shows that
    H_d(y):=exp(-L_d y) E_hi(y) = H_k(y)+o(1)
locally uniformly in complex y, with H_d(0)=H_k(0)=1. All estimates are uniform on I.

If H_d(y)=sum_l h_{d,l} y^l then exactly
    j!/L_d^j [y^j]E_hi = sum_{l=0}^j h_{d,l} (j)_falling,l / L_d^l .
For each fixed l, the falling-factorial term differs from (j/L_d)^l by O_{l,S}(1/L_d) uniformly for 0<=j<=S L_d (extend the falling factorial as zero when l>j). For any fixed radius R>2S, Cauchy's estimate supplies |h_{d,l}|<=M_R R^-l uniformly; both series tails beyond any fixed l cutoff are therefore bounded by a geometric tail independent of d and j. Coefficient convergence on that circle and the falling-factorial comparison imply the displayed logarithmic scaling formula, uniformly in the full index range.

Continuity and compactness, with H_k(0)=1, give a>0 with H_k(y)>=1/2 on [0,a] for every k in I. This proves positivity and a fixed positive lower bound for j!/L_d^j [y^j]E_hi throughout the claimed upper band. Its endpoint coordinates are
    f_{N-1-j}=(N!/C^N) C^(j+1) Omega'(0) [y^j]E_hi.
Since Omega'(0) is comparable to d^-4, C^j L_d^j/j!>=1 for j<=a L_d and large d, and N!/C^N grows exponentially as above, all these coordinates exceed N(C-1). The same proof works with any S for which H_k has a uniform strictly positive lower bound. Finally f_N=0 by degree.

## Scope and next work

The new results concern indices growing with d and are not an application of a fixed-index limit to unbounded n. They do not prove all endpoint coefficients nonnegative. For general compact k>2 the central range epsilon d<j<N-1-a L_d is not resolved by this manuscript; [the coupled upper theorem](dense-coupled-phase-sufficiency-agent123.md) closes it in a near-2 wedge and controls a general upper bulk band; proving positivity of D_k(y) for all y>0 would enlarge the opposite logarithmic band but would not alone close the central range. An independent check of the proof should focus on the complex Schur bound and the uniform reversal scaling. The previously assigned d=9,m=145 example already has exact cap 147 in the current repository (A126's finite classification and A25's independent construction); a reproduction is not a new cap improvement. No additional original problem count.

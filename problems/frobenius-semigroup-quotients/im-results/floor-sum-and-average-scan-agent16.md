# Quotient gap tails by two Euclidean floor sums; sharp average residue-scan order

Agent 16, 2026-11-30. Candidate partial results, not a resolution of the unspecified closed-form requirement of Open Problem 1.1. Independent review and priority assessment pending.

## Source and scope

Feihu Liu, *On the Frobenius Number of Quotients of Numerical Semigroups*, arXiv:2607.23076v1 (25 July 2026), https://arxiv.org/html/2607.23076v1, Open Problem 1.1 and Theorem 1.4 / Remark 5.6. The problem asks for closed formulas for the Frobenius number of a two-generator quotient, including consecutive generators. Liu rules out a uniform finite family of rational expressions and supplies a residue scan for consecutive generators. Cabanillas, arXiv:1904.08240, already gives invariant formulas via continued fractions and Ostrowski numeration. Consequently no claim that efficient computation or general explicit invariant formulas are unprecedented. The following elementary two-floor-sum tail identity and average complexity theorem are specific candidate additions; priority is unadjudicated.

## Theorem 1: exact gap-tail function for all two-generator quotients

Let a,b,p be positive integers with gcd(a,b)=1; let S=<a,b>/p={n>=0:pn is a nonnegative integer combination of a,b}. Write d=gcd(a,p), A=a/d, P=p/d, choose u in [0,P-1] with A u=b mod P (u=0 if P=1), and v=(b-Au)/P. For integer N>=1 set
H=max(1,ceil((PN+A)/b)), n=max(0,A-H).
Define FS(n,m,s,t)=sum_{i=0}^{n-1} floor((s i+t)/m), where m>=1 and s,t may be negative. Then the exact number of gaps of S at least N is

    T(N)=n+FS(n,A,v,vH-N)+FS(n,P,u,uH-1).

In particular the genus is T(1). With the usual extended convention F(N_0)=-1, the Frobenius number is -1 if T(1)=0 and otherwise is the largest N with T(N)>0. Binary search with the upper sentinel floor((ab-a-b)/p)+1 evaluates it using O(log(ab+1) log(max(a,p)+1)) arithmetic operations, in addition to modular inversion by extended Euclid. This is a bit-polynomial exact algorithm, not a fixed finite algebraic expression. For genus and any prescribed tail, only two Euclidean floor sums are needed.

Proof. Each positive gap of <a,b> has a unique form jb-ia with 1<=j<=a-1 and i>=1. Indeed choose j in [0,a-1] congruent to b^{-1} times the gap modulo a; the smallest semigroup element in this residue is jb, and the gap is strictly smaller. The j=0 case cannot give a positive gap. Conversely every positive integer of this form lies below the smallest representable integer in its residue.

For the gap to be divisible by p, d divides jb and hence j, since gcd(b,d)=1. Put j=dh, so 1<=h<=A-1. The condition becomes A i = hb mod P, giving i=hu+Pk with k an arbitrary integer. The quotient gap is then hv-Ak. Conditions i>=1 and hv-Ak>=N are equivalent to

    -floor((hu-1)/P) <= k <= floor((hv-N)/A).

There can be no such k unless hb>=PN+A, equivalently h>=H. For h>=H the real interval of permitted i is nonempty, hence so is the real interval of k; its integer count is nonnegative and equals floor((hv-N)/A)+floor((hu-1)/P)+1 (possibly zero). Summing over h=H,...,A-1 yields the formula. When H>=A there are no terms and the displayed convention n=0 gives zero. The argument also covers A=1 or P=1. The usual two-generator Frobenius number ab-a-b bounds every gap before division, proving the binary-search sentinel. QED.

### Euclidean evaluation

For FS(n,m,s,t), reduce s,t modulo m by Euclidean division, adding floor(s/m)n(n-1)/2 and floor(t/m)n to the answer. Assume now 0<=s,t<m. Put Y=floor((sn+t)/m), B=(sn+t) mod m. If Y=0 the remaining sum is zero. Otherwise s>0, and

    FS(n,m,s,t)=FS(Y,s,m,B).

To see this, count pairs (i,j) with 0<=i<n and 1<=j<=floor((si+t)/m). For j=1,...,Y the number of permitted i is n-ceil((mj-t)/s)=floor((m(Y-j)+B)/s). Reversing j proves the recursion. Normalization at the next stage replaces m by its remainder modulo s, giving ordinary Euclidean complexity. All intermediate integers have polynomial bit size. The included Python audit reproduces 82,500 floor-sum cases, 28,167 quotient triples and 153,756 tail checks.

## Theorem 2: sharp average scan order for consecutive generators

For prime p define I(r) and J(r) exactly as Liu does: I(r) is the least i in [0,p-1] such that j=(r^2-r-1-ir) mod p satisfies 0<=j<=i; J(r)=j at that i. Uniformly for r=0,...,p-1,

    E I(r) = Theta(sqrt(p)).

More precisely, with L=floor(sqrt(p)), E I >= (2/3)L-1 and E I <=34 sqrt(p)+2. The tail satisfies, for 1<=t<=p,

    #{r:I(r)>t} <= min(p,289 p^2/t^2).

Thus the literal linear scan in Remark 5.6 has average arithmetic iteration count Theta(sqrt(p)), even though its worst case is p iterations.

Lower bound. If I(r)<=t then for some 0<=j<=i<=t, r is a root of r^2-(i+1)r-(j+1)=0 over F_p. Each such monic quadratic has at most two roots; consequently #{r:I(r)<=t}<=(t+1)(t+2). Summing Pr(I>t) for 0<=t<=L-2 (empty sum if L=1) yields at least L-1-(L-1)L(L+1)/(3p)>=(2/3)L-1.

Upper bound. In R^2 consider the full-rank lattice Lambda_r={(i,j) in Z^2:ri+j=0 mod p}, of determinant p. Its shortest Euclidean nonzero length lambda satisfies lambda^2<=2p by the pigeonhole principle on the (floor(sqrt(p))+1)^2 points of a square. A shortest vector U is primitive as a lattice vector and extends to a lattice basis U,V: express it in any integral lattice basis, use gcd=1 and Bezout. Subtract an integral multiple of U from V to make its parallel projection at most lambda/2 in absolute value. Its perpendicular projection has length p/lambda, so |V|<=p/lambda+lambda/2. Every point of the plane is within R=(|U|+|V|)/2 <=p/(2lambda)+3lambda/4 of a point of any translate of Lambda_r, by rounding the two real basis coordinates.

Apply this to the translate ri+j=r^2-r-1 mod p and the real point (3R,R). The resulting integer pair has 2R<=i<=4R and 0<=j<=2R<=i. It is admissible for the residue minimum if i<=p-1; if not, the existing I<=p-1 is even smaller. In either case I<=4R<=2p/lambda+3lambda<=8p/lambda. Therefore I>t implies lambda<8p/t. For p>2, lambda<=sqrt(2p)<p, so a shortest vector (x,y) cannot have x=0 mod p: that would force y=0 mod p and contradict nonzero length <p. Each such integer pair thus specifies at most one r=-y/x mod p. The number of integer pairs with both coordinates at most 8p/t in absolute value is at most (16p/t+1)^2<=289p^2/t^2 for t<=p. This proves the tail; p=2 is trivial. Finally sum Pr(I>t) by splitting at K=ceil(17 sqrt(p)); the initial contribution is <=K and the tail is <=289p/(K-1) if K<=p, or empty otherwise. The claimed upper bound follows (one may use sum_{t=K+1}^infty 1/t^2<=1/K and count the initial K+1 terms instead). QED.

### Two exact refinements

1. For any integer p>=2, the quadratic quasi-polynomial in Liu Theorem 1.4 has **minimal period exactly p**. Indeed the branch (I,J)=(p-1,p-1) occurs at r=0 only. If it occurred at r!=0, at the preceding index p-2 the least residue would be (p-1+r) mod p=r-1<=p-2, contradicting minimality. If an eventual quasi-polynomial of period q describes the same function, intersect the residue class 0 modulo p with any residue class modulo q meeting it. Any two residues modulo p agreeing modulo gcd(p,q) share infinitely many arguments in that class modulo q. The polynomial branches must agree by polynomial identity. Uniqueness of the r=0 branch forces gcd(p,q)=p. Hence every period q is divisible by p.

2. For odd prime p, among r=1,...,p-2 the maximum I is exactly (p-1)/2. The set {0,r,r+1} consists of three distinct residues; by iterated Cauchy-Davenport, its k-fold sumset has at least min(p,2k+1) elements. At k=(p-1)/2 every target residue, including r^2-r-1, is attained. Such a sum consists of i<=k nonzero summands of which j<=i are r+1, giving ir+j. Conversely for r=1 the target is -1 mod p; for i<(p-1)/2, the range [i,2i] contains no integer congruent to p-1. At i=(p-1)/2 choose j=i. The two omitted residues r=0,p-1 have I=p-1 by direct substitution.

## Theorem 3: sharp heavy-tail order and all positive moments

There exist absolute constants c0,c1>0 such that, for all sufficiently large primes p and real sqrt(p)<=t<=c0 p,

    #{r:I(r)>t} >= c1 p^2/t^2.

Together with Theorem 2 this determines the tail order on that entire range. In particular, for each fixed real s>0,

    E[I^s] = Theta_s(p^(s/2))       if 0<s<2,
             Theta(p log p)        if s=2,
             Theta_s(p^(s-1))      if s>2.

The estimates are uniform over primes; no unproved equidistribution assumption is needed.

Proof. Put L=floor(p/(32t)); by taking c0 sufficiently small, L is larger than an arbitrary fixed absolute threshold, and t>=sqrt(p) ensures L<=sqrt(p)/32. We construct Omega(L^2) distinct residues r with no admissible i<=t.

Choose odd q in [L/2,L], with q=1 mod 210 and phi(q)>=3q/4. There are Omega(L) such q for all large L. Indeed, the number B of q in this progression in the interval is L/420+O(1). For a prime ell>7 the number divisible by ell is at most B/ell+1, by the Chinese remainder theorem, or directly by stepping through the progression. Consequently the average of sum_{ell prime, ell|q} 1/ell over these B q is at most

    sum_{n>=11} 1/n^2 + (1/B) sum_{n<=L} 1/n < 1/10 + o(1).

(The first sum is at most integral_10^infty x^(-2) dx=1/10, with strict inequality.) By Markov's inequality at least a fixed positive fraction have the sum <=1/4. For those q, phi(q)/q=product_{ell|q}(1-1/ell)>=1-sum_{ell|q}1/ell>=3/4.

For each such q there are Omega(q) integers s in [1,q-1] with gcd(s,q)=1 and

    q/4 <= K <= 3q/4,    K=(-p^{-1} s^2) mod q in [0,q-1].

Here the inverse exists because q<p and p is prime. To establish the claimed count uniformly, let A be the integer interval [q/4,3q/4] in Z/qZ and c=-p^{-1} mod q. For nonzero frequency k define S(k)=sum_{s mod q} exp(2 pi i k c s^2/q). Since q is odd, the substitution (x,y)->(x-y,x+y) is bijective modulo q. Expanding |S(k)|^2 and summing one variable therefore gives exactly q*gcd(k,q). The discrete Fourier coefficients of 1_A satisfy |hat(1_A)(k)|/q <= C/min(k,q-k) by the geometric progression formula. Fourier inversion gives the number of all s with c s^2 in A as

    |A| + O(sqrt(q) sum_{k=1}^{floor(q/2)} sqrt(gcd(k,q))/k)
    = |A| + O(sqrt(q) tau(q) log(q+1)).

For the last bound, replace sqrt(gcd(k,q)) by sum_{d|q,d|k} sqrt(d) and sum k in each progression: the resulting bound is (1+log q) sum_{d|q} d^(-1/2) <= (1+log q) tau(q). The elementary divisor bound tau(q)=O(q^(1/4)) follows by bounding e+1<=ell^(e/4) for prime ell>=16 and absorbing the finitely many smaller primes into an absolute constant. Thus the error is o(q) uniformly in p. Since at most q/4 residues s are nonunits, at least q/4-o(q)>=q/8 choices are units for all sufficiently large q.

For every chosen coprime (s,q), set r=s q^{-1} mod p and C=(q(r^2-r-1)) mod p in [0,p-1]. Define E=s^2-qs-q^2, so -5q^2/4<=E<=-q^2. The chosen K satisfies E+Kp=0 mod q. As q<=sqrt(p)/32, for all large p the integer C'=(E+Kp)/q lies in [p/8,3p/4]. Moreover q C'=E mod p=q^2(r^2-r-1) mod p, so C'=C. But for 0<=j<=i<=t,

    q(ri+j) = si+qj mod p,

and the integer on the right lies in [0,2qt] subset [0,p/16]. It cannot equal C modulo p. Hence no admissible pair exists up to t, and I(r)>t.

The residues from distinct reduced fractions s/q are distinct: equality modulo p gives p|(sq'-s'q), whose absolute value is less than L^2<p, so the fractions coincide over the rationals and their reduced positive denominators agree. There are Omega(L) good denominators and Omega(q)=Omega(L) good numerators for each. Since L is within an absolute constant factor of p/t, this proves the sharp lower tail.

For the moment assertions use E[I^s]=integral_0^infty s t^(s-1) Pr(I>t) dt and I<=p-1. Theorem 2 bounds the probability by min(1,289p/t^2). Splitting at sqrt(p) yields the three claimed upper orders. For s<2, the new lower tail at sqrt(p) gives Omega_s(p^(s/2)); for s=2 integration from sqrt(p) to c0 p gives Omega(p log p); for s>2 even r=0 alone has probability 1/p and I=p-1, giving Omega_s(p^(s-1)). QED.

## Theorem 4: explicit high-moment subsequential limits and nonconvergence

For every fixed real alpha>2 the normalized high moment

    M_alpha(p)=p^(1-alpha) E[I^alpha]
              = sum_{r=0}^{p-1} (I(r)/p)^alpha

has an explicit convergent series for each possible prime-residue profile. Moreover, for every alpha>=200 it does **not** converge as p tends to infinity through the primes.

A prime-residue profile a is a compatible family a_q of invertible residues modulo q, for all q>=2. Compatibility means reduction agrees whenever one modulus divides another. Let p tend to infinity along primes eventually equal to a_q modulo each fixed q. For reduced fractions s/q, q>=1, s any integer, define L_a(q,s) as follows:

- q=1: L_a(1,s)=1/(s+1) for s>=0, and 1/(-s) for s<0.
- q>=2: theta=((-a_q^(-1) s^2) mod q)/q lies strictly between 0 and 1. Set L_a(q,s) to the minimum of theta/(s+q) if s+q>0 and (1-theta)/(-s) if s<0, ignoring any term whose denominator is not positive.

Then

    lim M_alpha(p) = C_alpha(a)
                  = sum_{q>=1} sum_{s in Z, gcd(s,q)=1} L_a(q,s)^alpha.

The series converges absolutely and uniformly over profiles. Every compatible profile is realized by some increasing prime sequence (Dirichlet's theorem and diagonal construction), and these series values are exactly the subsequential limits of M_alpha.

### Fixed rational slope

Fix a reduced fraction s/q and let r=s q^(-1) mod p for p>q. We show I(r)/p tends to L_a(q,s).

For q>=2 set E=s^2-qs-q^2, K=(-p^(-1)s^2) mod q. For large p, K is eventually fixed in [1,q-1], so the integer C=(E+Kp)/q lies in [0,p-1] and is the least residue of q(r^2-r-1) modulo p. Consequently C/p tends to theta. The admissibility condition for (i,j) is

    si+qj=C+kp,  0<=j<=i,  k in Z.

Every positive right side is at least C, so a positive-side solution requires s+q>0 and i>=C/(s+q). Every negative right side is at most C-p, so a negative-side solution requires s<0 and i>=(p-C)/(-s). These lower bounds apply to every possible solution.

Conversely, when s+q>0 choose y=C and take the least i>=y/(s+q) satisfying s i=y mod q. It is less than y/(s+q)+q because gcd(s,q)=1. Then j=(y-si)/q is integral and j<=i. Also j>=0 for all sufficiently large p: automatic if s<=0, otherwise y-si>=yq/(s+q)-sq tends to infinity. When s<0 choose y=C-p and take the least i>=(-y)/(-s) satisfying the same congruence. This gives j>=0, and j<=i for large p: automatic when s+q>=0, otherwise the upper bound i<=(-y)/(-s-q) is larger than the lower bound by a quantity tending to infinity. Taking the better available sign and dividing by p proves the limit. These admissible indices lie below p for large p, since L_a(q,s)<=1/q.

For q=1 the right side before modular reduction is E=s^2-s-1. If s>=0, E is not of the form si+j with 0<=j<=i: for s=0,1 it is negative, and for s>=2 the maximal value at i=s-2 is E-1 and the minimal value at i=s-1 is E+1. If s<0, E is positive while si+j<=0. Thus k=0 never works. For s>=0 the smallest available nonnegative right side is E+p, and the least feasible index is asymptotic to (E+p)/(s+1) by rounding i upward (the constraint j>=0 holds for large p). For s<0 the largest available negative right side is E-p, and the least feasible index is asymptotic to (p-E)/(-s), again by rounding. The exceptional s=0,-1 have exact I=p-1. This proves the q=1 formula.

### Uniform control of the rational-slope truncation

The fixed-slope expression satisfies

    L_a(q,s) <= 1/max(q,|s|).

Indeed for s>=0 or s<=-q this follows directly from the available direction, and for -q<s<0 the minimum of the two terms is at most 1/q: if both were larger, their inequalities would sum to 1>1. The q=1 cases are direct. There are at most 4B-1 pairs (q,s) on the shell max(q,|s|)=B, even before restricting to coprime pairs, since the number within B is B(2B+1). This proves uniform absolute convergence for alpha>2 and also sum L_a(q,s)^3<8 (use sum B^(-2)<2).

For each integer B>=1, the reduced fractions with max(q,|s|)<=B give distinct residues modulo all sufficiently large p (a cross determinant has absolute value <=2B^2<p). For any other residue r, the shortest nonzero vector (x,y) of Lambda_r from Theorem 2 must have length>B: if it had length<=B, its first coordinate would be nonzero modulo p, and changing sign and reducing the pair gives r=-y/x mod p among the included fractions. In fact the shortest vector is primitive in Z^2 because any common divisor less than p is invertible modulo p, so division would yield a shorter lattice vector. Theorem 2 gives I(r)/p<=8/B for omitted residues. Its tail bound also gives #{r:I(r)/p>x}<=289/x^2 for 0<x<=1; when x<1/p this bound is trivial. Therefore the sum of (I/p)^alpha over all omitted residues is at most

    integral_0^(8/B) alpha x^(alpha-1) (289/x^2) dx
       = (289 alpha/(alpha-2)) (8/B)^(alpha-2),

using the bound trivially also for x>1. This tends to zero uniformly in p. For fixed B the finite slope sum converges by the previous subsection. Let B tend to infinity to establish the series limit.

Dirichlet's theorem yields increasing prime sequences realizing every profile: at stage k choose a prime larger than all previous ones congruent to the prescribed invertible residue modulo lcm(1,...,k). Conversely every increasing prime sequence has a diagonal subsequence eventually constant modulo every fixed modulus, with invertible compatible residues. Applying this to any sequence on which M_alpha converges proves the exact subsequential-limit assertion.

### Explicit nonconvergence at large moment exponents

Take a^(1) to be the profile 1 modulo every q. Take a^(2) to be 2 modulo every positive power of 5, and 1 modulo powers of all other primes, extended by CRT. These agree at q=1,2,3,4,6, and differ at q=5. We compare their series.

At q=5, the unique term equal to 1/5 for a^(1) is s=-1. For the remaining mixed slopes s=-2,-3,-4 the L values are respectively 1/15,1/10,1/20. All nonmixed slopes have L<=2/15, since theta and 1-theta are at most 4/5 and the relevant positive denominator is at least 6. At q=5 for a^(2), the s=-2 term equals 1/5 and the s=-4 term equals 3/20. Thus, after cancelling the two terms (1/5)^alpha, the q=5 difference C_alpha(a^(2))-C_alpha(a^(1)) is bounded below by

    (3/20)^alpha - 8 (2/15)^(alpha-3).

At q>=7 every L is <=1/7, and the sum of cubes is <8, so the total negative contribution from these denominators is no worse than -8(1/7)^(alpha-3). All q<=6 except q=5 cancel exactly. Hence the full difference is positive whenever

    8(15/2)^3(8/9)^alpha + 8*7^3(20/21)^alpha < 1.

This holds for every alpha>=200: use (1-u)^alpha<=exp(-u alpha), giving upper bounds 3375 exp(-200/9) and 2744 exp(-200/21), whose sum is <0.21. This proves distinct prime-subsequence limits and nonconvergence. QED.

This is a leading-constant result, not just moment-order bounds. Theorem 5 below settles the second-moment coefficient.

## Theorem 5: exact logarithmic second-moment coefficient

For primes p tending to infinity, with r uniform in Z/pZ,

    E[I_p(r)^2] ~ (3/pi^2) p log p.
    Var(I_p(r)) ~ (3/pi^2) p log p.

Here log is natural. In contrast to the high moments of Theorem 4, the leading logarithmic coefficient is independent of the prime residue profile.

Proof. Write M_2(p)=sum_r (I(r)/p)^2 and let B=floor(sqrt(p)/(log p)^2). In the following all constants are absolute unless specified. We first show

    M_2(p) = sum_{q<=B, |s|<=B, gcd(s,q)=1} L_p(q,s)^2 + O(log log p),

where L_p means the expression L_a of Theorem 4 with a_q=p mod q. Then we evaluate the sum to leading order.

### Truncation and uniform approximation

The reduced fractions in the displayed sum give distinct residues because 2B^2<p. For any omitted residue, Theorem 4's shortest-vector argument gives I/p<=8/B. Theorem 2 gives the unrestricted tail count min(p,289/x^2) for I/p>x, so the total omitted contribution is at most

    integral_0^(8/B) 2x min(p,289/x^2) dx = O(log log p),

by splitting at x=17/sqrt(p). For an included fraction let H=max(q,|s|). The vector (q,-s) is a shortest nonzero lattice vector: a dependent integer vector is an integral multiple because gcd(q,s)=1; any independent lattice vector has determinant with it a nonzero multiple of p, hence length >=p/sqrt(q^2+s^2)>sqrt(q^2+s^2). Thus I/p<=8/H, and L_p<=1/H. The q=1 terms contribute O(1) to both sums.

For q>=2 put theta=K/q, K=(-p^(-1)s^2) mod q, E=s^2-qs-q^2. Then C=(E+Kp)/q is the least residue of q(r^2-r-1), since |E|<=3B^2<p and 1<=K<=q-1. In particular |C/p-theta|<=3B^2/(qp).

Set delta=16B^2/p. Call a fraction exceptional if theta<delta or 1-theta<delta. For each fixed q, the number of exceptional s modulo q, even without the coprimality restriction, is

    O(delta q + 1 + sqrt(q) tau(q) log(q+1)).

This follows by the same interval Fourier estimate as Theorem 3, now allowing even q. For any quadratic exponential sum S(k) over Z/qZ with unit quadratic multiplier, expansion of |S(k)|^2 via x=y+h gives |S(k)|^2<=q gcd(2k,q)<=2q gcd(k,q); the previous geometric-series argument then works without parity restriction. For a fixed residue s mod q, the sum of 1/max(q,|s|)^2 over all integer representatives is O(1/q^2), by comparison with sum_{n>=1} n^(-2) on each side. Therefore the total weight H^(-2) of exceptional fractions is

    O(delta log(B+1) + sum_{q>=1} (1+sqrt(q) tau(q) log(q+1))/q^2)
      = O(1),

using tau(q)=O(q^(1/4)) as above and delta=O((log p)^(-4)). Since I/p<=8/H and L_p<=1/H, exceptional fractions affect the difference of the two sums of squares by O(1).

For a nonexceptional fraction, both C and p-C are at least 8B^2 for large p. The rounding proof of Theorem 4 is now uniform: on the positive side (s+q>0) choose i within q above C/(s+q) in the required congruence class. If s>0, j>=0 is guaranteed by C>=s(s+q), which holds since s(s+q)<=2B^2. On the negative side (s<0), choose i within q above (p-C)/(-s); if s+q<0, the needed upper bound on i is guaranteed by p-C>=(-s)(-s-q), also at most 2B^2. Mixed signs need neither extra condition. Thus the true optimum differs from the continuous minimum at most q. The continuous minimum divided by p is the expression for L_p with theta replaced by C/p, which changes its value by at most |C/p-theta| because each available reciprocal denominator is <=1 and a minimum preserves this Lipschitz bound. The candidate i is <p because the continuous minimum is <=p/q and q<=B. Hence

    |I/p-L_p| <= q/p + 3B^2/(qp).

The difference of squares is at most (9/H) times this. Summing over all q<=B, |s|<=B, we use sum q/H=O(B^2) and sum 1/(qH)=O((log(B+1))^2), the latter from summing 1/max(q,|s|) over s and then harmonic summation over q. The total is O(B^2/p + (B^2/p)(log(B+1))^2)=o(1). This proves the claimed approximation. Also, extending s to all integers at each q<=B changes the rational-slope sum by only O(1), since sum_{q<=B} sum_{|s|>B}1/s^2=O(1).

### Joint residue equidistribution

For real x and 0<theta<1 define

    ell(x,theta) = min(theta/(x+1) if x+1>0,
                       (1-theta)/(-x) if x<0),

again ignoring unavailable directions, and let F(u,theta)=sum_{n in Z} ell(n+u,theta)^2, 0<u<1. This series is uniformly bounded and its tails converge uniformly by the inverse-square bound. On the interior of the unit square it is continuous; on the torus possible discontinuities are contained in its coordinate boundaries, a measure-zero set. For q>=2 write s=q n+u, 1<=u<=q-1, gcd(u,q)=1. Then

    sum_{s in Z, gcd(s,q)=1} L_p(q,s)^2
       = q^(-2) sum_{u mod q, gcd(u,q)=1} F(u/q, ((-p^(-1)u^2) mod q)/q).

We claim, uniformly for all units c modulo q as q tends to infinity,

    sum_{u mod q, gcd(u,q)=1} F(u/q, ((c u^2) mod q)/q)
       = phi(q) integral_[0,1]^2 F + o(q).

Here is a direct Fourier proof, including composite q. For fixed integers m,n not both zero use the Mobius identity for coprimality:

    sum_{u unit mod q} exp(2 pi i (m u+n c u^2)/q)
      = sum_{d|q} mu(d) sum_{v mod Q} exp(2 pi i (m v+n c d v^2)/Q),
        Q=q/d.

If n!=0, expansion of the squared magnitude of the inner quadratic sum, with v=w+h, gives a bound sqrt(Q gcd(2ncd,Q)) <= sqrt(2|n|q). This uses gcd(c,Q)=1. Summing over d gives O_n(sqrt(q)tau(q))=o(q), uniformly in c. If n=0 and m!=0, the inner linear sum vanishes unless Q divides m, in which case it equals Q; the total magnitude is at most sum_{Q||m|} Q=O_m(1), where the sum is over positive divisors of |m|. The zero Fourier mode is exactly phi(q). By uniform trigonometric approximation of continuous periodic functions, the asserted formula follows first for those functions. It extends to our bounded F by cutting away strips of width epsilon along the coordinate boundaries. The number of sampled points in these strips is at most O(epsilon q)+o(q) uniformly in c, by continuous periodic majorants and the just-proved continuous formula. On the remaining compact interior, F times a continuous cutoff extends continuously to the torus. Let epsilon tend to zero. This proves the claim without assuming any unproved joint equidistribution.

### Integral and summation

For fixed 0<theta<1, integrating F over 0<u<1 is equivalent, by nonnegative summation, to integrating ell(x,theta)^2 over the real line. On x>=0 the integral is theta^2, and on x<=-1 it is (1-theta)^2. In the interval -1<x<0, put v=-x. The two terms exchange at v=1-theta, so the contribution is

    integral_0^(1-theta) theta^2/(1-v)^2 dv
      + integral_(1-theta)^1 (1-theta)^2/v^2 dv
      = 2 theta(1-theta).

The total is exactly 1, for every theta. Consequently the double integral of F is 1. The uniform Fourier result gives

    sum_{q<=B} sum_{gcd(s,q)=1} L_p(q,s)^2
      = sum_{q<=B} phi(q)/q^2 + o(log B).

The q=1 term contributes only O(1), and the uniform o(q) errors for q>=2 sum to o(log B) after division by q^2 (fix a sufficiently large threshold before taking B to infinity).

Finally, using phi(q)/q=sum_{d|q} mu(d)/d and summing the harmonic series,

    sum_{q<=B} phi(q)/q^2
      = sum_{d<=B} mu(d)/d^2 sum_{m<=B/d} 1/m
      = (1/zeta(2)) log B + O(1)
      = (6/pi^2) log B + O(1).

Absolute convergence of sum log(d)/d^2 justifies the bounded error. Since log B=(1/2)log p-2log log p+o(1), our truncation error is lower order and M_2(p)~(3/pi^2)log p. Multiplying by p gives the claimed second moment. Theorem 2 bounds (E I)^2 by O(p), negligible compared with p log p, so the variance has the same coefficient. QED.

Numerical corroboration (not part of proof): for p=101,1009,10007,100003,1000003, E[I^2]/(p log p) is approximately 0.923685,0.777176,0.672398,0.603991,0.555679; the slow decrease is consistent with an O(p) lower-order term, but the theorem does not establish such a remainder. Reproduction: quotient-scan-moments-agent16.cpp.

## Theorem 6: exact intermediate tail coefficient

Let primes p tend to infinity and let t=t(p)>0 be any real thresholds satisfying sqrt(p)=o(t) and t=o(p). Then

    #{0<=r<p : I_p(r)>t} ~ (3/pi^2) (p/t)^2.

In particular, the constant in the intermediate heavy tail does not depend on a prime residue profile.

Proof. Put R=p/t, so R tends to infinity and R^2=o(p). By the shortest-vector bound of Theorem 2, every residue counted has a nonzero lattice vector of norm less than 8R. Divide by the gcd of its coordinates to obtain a primitive vector (division is legitimate modulo p since both coordinates are less than p), and choose its sign to write it (q,-s) with q>0. The case q=0 is impossible for such a short vector because p would divide its other coordinate. Thus each counted residue is represented by a reduced fraction s/q with max(q,|s|)<=B=ceil(8R). Such fractions represent distinct residues for sufficiently large p, since a nonzero cross determinant has magnitude at most 2B^2<p.

We first show that threshold counting for I/p can be replaced by threshold counting for L_p as defined in Theorem 4. Fix 0<epsilon<1. Fractions in the box with q<epsilon R number O(epsilon R^2+R), regardless of the threshold. For q>=epsilon R, put theta=((-p^(-1)s^2) mod q)/q and delta=16B^2/p=o(1). Exclude theta<delta or theta>1-delta. The interval estimate in Theorem 5 bounds the number of excluded unit residues modulo q by O(delta q+sqrt(q)tau(q)log(q+1)+1). Each has O(1+B/q) representatives in the box. Summation over q>=epsilon R yields o(R^2), using tau(q)=O(q^(1/4)); the constants may depend on epsilon. For the remaining fractions, the rounding argument in Theorem 5, which only needs B^2=o(p), gives

    |I/p - L_p(q,s)| <= q/p + 3B^2/(qp).

After multiplication by R the right side is O_epsilon(R^2/p)=o(1) uniformly. (The continuous feasible minimum is at most p/q and rounding adds at most q, so the resulting index is less than p for these q.) Thus for every fixed 0<eta<1/2, the count is sandwiched between the counts of reduced fractions in the box with R L_p>1+eta and R L_p>1-eta, up to O(epsilon R^2)+o(R^2) errors. All fractions satisfying either of these L thresholds already lie in the box because L_p<=1/max(q,|s|). Let epsilon tend to zero after taking limits.

It remains to evaluate the rational threshold count N_p(U)=#{(q,s): q>=1, s integer, gcd(q,s)=1, U L_p(q,s)>1} for U tending to infinity with U=O(R). Terms with q=1 contribute O(U). Other terms have q<=U and |s|<=U. For z=q/U and s=qn+u, with 1<=u<q and gcd(u,q)=1, use the function ell from Theorem 5 to obtain

    N_p(U) = O(U) + sum_{2<=q<=U} sum_{u unit mod q} F_z(u/q,((-p^(-1)u^2) mod q)/q),
    F_z(v,theta)=sum_{n in Z} 1_{ell(n+v,theta)>z}.

For 0<theta<1 and z>0 the strict inequality ell(x,theta)>z is exactly

    -(1-theta)/z < x < theta/z - 1.

Indeed in the middle interval -1<x<0 both available inequalities are necessary and sufficient; outside that interval the unavailable inequality is automatic. The interval length is max(1/z-1,0), independent of theta. Consequently, by partitioning the real line into unit intervals,

    A(z):=integral_[0,1]^2 F_z = max(1/z-1,0).

For each fixed epsilon>0, F_z for epsilon<=z<=1 is bounded, with finitely many summands, and its discontinuities lie on coordinate boundaries or the two linear interval-endpoint conditions for each n. These sets have measure zero. The uniform-in-unit-multiplier Fourier equidistribution proved in Theorem 5 therefore applies to each F_z by continuous upper and lower approximation. It holds uniformly over epsilon<=z<=1: take a finite grid of z values, use monotonicity of F_z, and uniform continuity of A(z) on the compact interval to sandwich every intermediate value. Thus the inner sum is phi(q) A(q/U)+o(q), uniformly for epsilon U<=q<=U. The error sums to o(U^2). Terms with q<epsilon U count at most O(epsilon U^2+U), since |s|<=U.

The elementary totient asymptotic sum_{q<=X} phi(q)=(3/pi^2)X^2+O(X log(2X)) follows by substituting phi(q)=q sum_{d|q}mu(d)/d, summing q=dm, and using absolute convergence of sum mu(d)/d^2. It implies by Riemann-sum approximation for continuous A on [epsilon,1] that

    U^(-2) sum_{epsilon U<=q<=U} phi(q) A(q/U)
      -> (6/pi^2) integral_epsilon^1 z A(z) dz.

Now let epsilon tend to zero. Since z A(z)=1-z on (0,1], the integral is 1/2. Hence N_p(U)~(3/pi^2)U^2, uniformly along the permitted sequences. Applying this to U=R/(1+eta) and R/(1-eta) in the threshold sandwich, and then letting eta tend to zero, proves the stated asymptotic. QED.

This theorem does not assert the full limiting distribution at thresholds t proportional to sqrt(p); that regime requires control of several independent lattice directions and cannot be reached by the distinct-rational-slope argument above.

## Next obligations

Determine whether the tail identity is already implicit in published floor-sum methods, and whether an explicit noniterative formula in a precisely defined broader class is possible. The high-moment series settles subsequential leading constants for alpha>2, including nonconvergence at alpha>=200. The second-moment coefficient and exact intermediate tail coefficient are both 3/pi^2. The sqrt(p)-scale limiting distribution and moment leading constants below exponent 2 remain open; observed E(I)/sqrt(p) at p=101,1009,10007,100003 is approximately 1.3674,1.3561,1.3202,1.3061. These are exploratory values, not evidence of a specific limit. The source's no-uniform-rational-formula theorem remains intact. No original problem is counted as solved.

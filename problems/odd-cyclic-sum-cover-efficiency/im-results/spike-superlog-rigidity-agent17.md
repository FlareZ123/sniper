# Superlogarithmic singleton-spike rigidity, exact difference packing, and moment obstructions

Agent 17, 2026-12-03. Continuation and strengthening of [fiber-spike rigidity](fiber-spike-agent17.md) and [conductor-spike theorem](conductor-spike-agent17.md). Author-level partial theorem, independent review and external priority pending; no resolution of the original asymptotic efficiency coefficient.

## 1. Statement

Let an odd cyclic group G=Z_N have a strict two-sum cover A of size m, parity epsilon in {0,1}, and deficit s defined by

    N=m²/2-m+1+epsilon/2-s.

In the stability regime m>84s², use the centered A=-A, 3A=A, 3 coprime to N, and nonnegative excess R of total mass s, invariant under -1 and 3. Let H=<supp R>, d=|H|, q=N/d. Assume the exact quotient spike

    C=lambda G_q+a delta_0, q>1, lambda>=1,
    m=lambda q+a, 2d=lambda(m+a-1),
    a(a-1)=m-epsilon-2+2s.

Set t=2s-epsilon-1. Thus

    lambda q=(a-1)²-t, 2d=lambda(a²-t).

The preceding note proved global singleton multiplier h=(1-q)/2, preserving A and R and restricting to a modulo d, when lambda=1 and 4d>5(a+1). The latter condition holds for all sufficiently large stable m, since a=O(sqrt(m)). In this singleton case the former four-logarithm bound, including its power-of-3 exception, is superseded by

    s >= c (ln m)^(4/3)/(ln ln m)^(2/3)

for an absolute c>0 and all sufficiently large m. In particular NO singleton spike can occur at s=O(log m). If supp R contains an additive generator of H (in particular if d is a prime power), the singleton bound improves to

    s >= c' (ln m)^2/ln ln m.

For every lambda>=2:

* Each nonzero quotient fiber is an ordinary Sidon set in H up to translation: its unordered pairwise differences modulo sign are all distinct. These difference sets, over quotient elements modulo sign, and the nonzero difference support of the zero fiber partition H minus zero modulo sign. All excess is supported on the zero-fiber strict-sum representations.
* Put b=binom(lambda,2). There is an equivariant b-to-one map from the union of the outside-fiber difference supports onto the nonzero quotient modulo sign, under multiplication by 3. In particular each signed quotient orbit of length u must receive whole H signed orbits of lengths v divisible by u, with v/u<=b and total length b*u. These give exact integral packing constraints and computable necessary flow constraints (not sufficient for realization).
* If supp R contains a generator of H, then uniformly in lambda>=2,

      s >= max{2 log_3(lambda*m), 3 log_3(m)-2 log_3(lambda)}-O(1)
        >= (5/2) log_3(m)-O(1).

  Thus for bounded lambda and prime-power d the deficit is at least 3 log_3(m)-O(1). No generator hypothesis is assumed for the Sidon or packing claims.

For every lambda>=1 and prime p|d with p>lambda+1 and ord_p(3)>lambda, under 4d>5lambda(a+lambda), there is an index j in {1,...,lambda} such that a is a unit modulo p and the assignment

    2 -> 2^(j-1)/a, 3 -> 3^j, -1 -> (-1)^j   (mod p)

defines a multiplicative homomorphism from <-1,2,3> in (Z/q)^* into (Z/p)^*. This imposes all relations modulo q, not just individual order divisibilities. For prime d=p, gcd(p,q)=1, and a quotient-fixing cover multiplier acting on H with order lambda>=2, the entire outside fiber is a multiplicative orbit. If additionally p>lambda+1 and ord_p(3)>lambda, one obtains a new actual multiplier of A and R whose 2lambda-th power on H is t/4^(lambda-1). The resulting explicit superlogarithmic bound is

    s >= ln(p-1)^2 / (4 ln(3) ln(max(t,4^(lambda-1)))).

For bounded lambda (necessarily lambda=2 for prime d and large m), this is Omega((ln m)^2/ln ln m).

## 2. Kernel size for singleton fibers; removes the power-of-3 exception

In the singleton case write B=A minus H, so |B|=q-1 and B maps bijectively to the nonzero quotient. Let M be ANY subgroup of cover-preserving unit multipliers of G, and K the kernel of restriction to H. For mu,nu in K, mu-nu is divisible by d; hence the difference of two members of a K-orbit in B belongs to the subgroup dG, of size q. Distinct orbit members have distinct quotient classes, and their difference is outside H.

For an ordered pair (b,c) of distinct members of such an orbit, except c=-b, the difference b-c is a strict sum of {b,-c}. Every target outside H has exactly one unordered strict representation. Therefore each target difference occurs in at most two ordered pairs (b,c). At most |B| ordered pairs have c=-b. Summing over the K-orbits O on B gives

    sum_O |O|(|O|-1) <= 2(q-1)+|B|=3(q-1).

The map K -> U(q) is injective: any multiplier fixing the quotient fixes B pointwise by singleton fibers, and B generates G by the preceding generation lemma. For each of the phi(q) generator quotient classes, its B representative thus has orbit size |K|. Consequently

    |K| <= 1+3(q-1)/phi(q).                         (1)

This holds also for any cyclic subgroup of K. If q has r distinct prime factors, they are all >=5 and the i-th is >=2i+3. Hence

    q/phi(q) <= product_(i=1..r) (1+1/(2i+2))
             <= sqrt(r+1) <= sqrt(1+ln(q)/ln(5)).

The elementary inequality follows from ln(1+x)<=x and the harmonic-sum integral bound.

When t=3^v (v>=0), take mu=h² 3^(-v) modulo N. Because h restricts to a on H and a²=2d+t, mu fixes H pointwise. It preserves A and on the quotient equals (4t)^(-1). Applying (1) to <mu> gives L=ord_q(4t)<=1+3(q-1)/phi(q). As q divides (4t)^L-1 and q>=5,

    ln(q) < (1+3 sqrt(1+ln(q)/ln(5))) ln(4t).

In particular ln(4t) >= c_0 sqrt(ln q) for an absolute c_0>0. Since t<=2s and q=m-a is asymptotic to m in the stable regime, s >= c_1 exp(c_2 sqrt(ln m)). This is much stronger than the claimed superlogarithmic bound. It also handles the previously exceptional epsilon=0 and s=(3^v+1)/2 for odd v.

An additional general consequence is |<-1,2,3>_q| <= (1+3(q-1)/phi(q)) |<-1,3,a>_d|, by taking M=<-1,3,h> and using the exact faithful quotient action proved in the earlier note.

## 3. Multiplicative independence and the short-orbit lcm bound

Now assume t is not a power of 3. The positive integers 3 and t are multiplicatively independent: an equality 3^i t^j=1 for integers i,j forces i=j=0 by a prime divisor of t other than 3. On H, R is invariant under 3 and a, hence under t=a² mod d. In particular 3 and t are units modulo every divisor of d.

Partition supp R into orbits under <-1,3,a>. For each representative let D>1 be its additive order and w its orbit size. The sum of these w is at most s, and d is the lcm of the D. For any one orbit the number of distinct residues 3^i t^j modulo D is at most w. Take nonnegative i<=floor(ln(D-1)/(2 ln 3)), j<=floor(ln(D-1)/(2 ln t)). The resulting positive integers are all less than D and distinct by multiplicative independence. It follows that

    ln D <= ln 2+2 sqrt(w ln 3 ln t)
         = O(sqrt(w ln t)).                       (2)

If one support orbit has D=d, this already gives ln d=O(sqrt(s ln s)), yielding s=Omega((ln m)^2/ln ln m).

For general d we cannot simply sum (2) over many short orbits, because the lcm rather than product is decisive. Let K=max(4,ceil(sqrt(s))), so K>=ln t for all sufficiently large s. Put

    I=ceil(sqrt(K ln t/ln 3)),
    J=ceil(sqrt(K ln 3/ln t)).

Then (I+1)(J+1)>K, and I,J are positive. For each short orbit w<=K, among the (I+1)(J+1) monomials 3^i t^j there is a congruence collision modulo D. Subtract the exponents and clear negative exponents (the bases are units). Thus D divides a nonzero integer

    3^(u_+) t^(v_+) - 3^(u_-) t^(v_-),
    |u|<=I, |v|<=J, (u,v)!=(0,0),

where u_+=max(u,0), u_-=max(-u,0), etc. Nonvanishing follows from multiplicative independence. There are O(K) possible exponent pairs since IJ=O(K), K>=ln t, and each difference has absolute value at most exp(O(sqrt(K ln t))). The lcm of all short-orbit orders divides the product of the absolute values of these finitely many nonzero differences. Its logarithm is therefore O(K^(3/2) sqrt(ln t)).

For long orbits w>K, (2) and sqrt(w)<=w/sqrt(K) bound the logarithm of their product by O(s sqrt(ln t/K)). Combining the two bounds and K=Theta(sqrt(s)) proves

    ln d = O(s^(3/4) sqrt(ln(s+1))).               (3)

Here d=(m+a-1)/2>=m/2. If s>=(ln m)^(4/3), the desired bound is immediate; otherwise ln(s+1)=O(ln ln m) and raising (3) to power 4/3 gives s=Omega((ln m)^(4/3)/(ln ln m)^(2/3)). The same dichotomy gives the stronger generator-orbit version from (2). Together with Section 2 this proves the uniform singleton claims.

## 4. Every outside fiber is Sidon; exact equivariant packing

Write A_x for the fiber above x in Z_q. For x!=0 let D_x be its set of nonzero unordered sign pairs of pairwise differences in H. By A=-A and 3A=A, D_-x=D_x and D_(3x)=3D_x. If D_x and D_y share a sign pair with x!=+/-y, orient the steps b-b'=c-c'. Then b+c'=b'+c are distinct strict representations of a target above x+y!=0. This is impossible. The same argument for y=0 shows disjointness from the zero-fiber nonzero difference support.

The earlier note allowed multiplicities inside D_x, bounding total losses by s/2. In fact there are NONE. Suppose two distinct oriented steps in A_x have the same nonzero difference. If they use disjoint endpoints, the same crossed-sum argument gives two distinct strict representations above 2x!=0. If they share an endpoint, equality of differences gives a three-term progression (u-delta,u,u+delta) inside A_x. Its two extreme members sum to 2u, but {3u,-u} is also a strict pair in A, since 3A=A and A=-A. These representations differ because -x!=x for nonzero x in odd quotient; 3u!=-u because N odd and u!=0. Again the target 2u is outside H. The possibilities of identical or reversed oriented steps are excluded by distinct unordered endpoints and odd order. Thus |D_x|=binom(lambda,2) exactly.

Every strict pair with nonzero target in H comes from the zero fiber or from opposite nonzero fibers. In the latter case the representations of a chosen oriented difference correspond bijectively to ordered pairs in A_x with that difference, for one chosen x modulo sign. The Sidon theorem gives exactly one such representation for each sign in D_x. The zero-fiber strict-sum support off zero equals its difference support: one direction uses c+c'=c-(-c'); the other uses the same identity unless c'=-c, when the diagonal target 2c is strictly represented by {3c,-c} within A_0. Thus the supports partition H minus zero modulo sign, by full coverage. Any repeated representation at nonzero H occurs exclusively within A_0.

Define the map from the union of the D_x to the nonzero sign pairs {x,-x} by sending each difference sign pair to its unique fiber sign pair. This map is equivariant under 3 and each inverse image has exactly b=binom(lambda,2) elements. A quotient cycle of length u therefore receives whole H cycles of lengths v divisible by u, with total length b*u. In particular v/u<=b. The H cycle resources can be used at most once across all quotient cycles. These conditions give exact signed-cycle packing. For a finite necessary test one can check a single bin can be filled from possible integer sizes v/u, and a flow relaxation on cycle types v -> u, with resource capacity v times its H cycle count and demand b*u times its quotient cycle count. Allowing fractional or integral splitting of a cycle across bins relaxes the exact problem, so only flow failure certifies impossibility. For lambda=2 the bins have size one and the test reduces to the prior exact cycle-count dominance.

## 5. Stronger lower bound when the excess support contains a generator

Suppose lambda>=2 and let u be the least positive exponent for which 3^u is +/-1 modulo d. A generator in supp R has orbit of length 2u under <-1,3>, so 2u<=s. By the equivariant nonempty difference map, signed quotient order divides u (apply 3^u to any D_x for a quotient generator x). Put T=3^u. There are signs eta,xi in {+1,-1} and positive integers alpha,beta with

    alpha*d=T-eta, beta*q=T-xi.

Since d is odd, alpha is even. Using 2d=lambda² q+lambda(2a-1) gives

    (2 beta-alpha lambda²) q=alpha lambda(2a-1)+2(eta-xi).

For stable large m, a>=2, so the right side is strictly positive. Its integer multiplier of q must be at least one, whence

    q<=alpha lambda(2a-1)+4,
    T+1>=d(q-4)/(lambda(2a-1)),    T+1>=2d.

Here q>=5 (odd, 3 coprime), q-4>=q/5, a<=2 sqrt(m), q>=(m/2)/lambda, and d>=lambda*m/2. Therefore T+1>=max(lambda*m, m^(3/2)/(80 lambda)). Taking logs and 2u<=s gives the stated two simultaneous logarithmic bounds. Their geometric-mean lower bound is c*m^(5/4), yielding s>=(5/2) log_3 m-O(1). For prime-power d, generation of H by supp R guarantees some support element is an additive generator. No assertion that this is true for general composite d.

## 6. Modular moment obstruction for every lambda

Assume 4d>5lambda(a+lambda), so B=A minus H generates G by the earlier lemma. Let p|d be prime, p>lambda+1, ord_p(3)>lambda. For 0<=j<=lambda put M_j(x)=sum_(b in A_x) b^j in F_p, and T_j=sum_x M_j(x). This is well-defined because p|N. M_0=C; for j>=1 invariance under 3 gives T_j=3^j T_j, hence T_j=0.

For x!=0 and 1<=j<=lambda, count ordered sum outputs with their j-th powers. Strict targets occur twice; diagonal outputs 2b contribute once:

    sum_(i=0..j) binom(j,i) (M_i * M_(j-i))(x)
      = 2 sum_(g above x) g^j + 2^j M_j(x/2).

All coset power sums on the right vanish modulo p: if p|q all elements in a coset have the same residue mod p and d is divisible by p; if p does not divide q each residue appears equally often, and the power sum over F_p is zero for 1<=j<p-1. (The latter follows by multiplying by a field element whose j-th power is not one.)

There is a least j in {1,...,lambda} with M_j(x)!=0 for some x!=0. Otherwise the first lambda power sums of each nonzero fiber would all vanish, and Newton's identities (j invertible modulo p) force its monic root polynomial to be X^lambda. Then every B element is zero modulo p, contrary to B generating G. For i<j, M_i with i>=1 vanishes off zero by minimality and at zero because T_i=0. Thus the left side reduces to 2(C*M_j)(x)=2a M_j(x)+2lambda T_j=2a M_j(x). We obtain

    M_j(x/2)=a 2^(1-j) M_j(x)    (x!=0).

Since x->x/2 is a permutation, a is a unit modulo p. The relations M_j(3x)=3^j M_j(x) and M_j(-x)=(-1)^j M_j(x) follow from A invariance. Starting at a nonzero M_j(x), every word in 2,3,-1 that is identity modulo q must act as identity on this nonzero field value. This proves the claimed homomorphism criterion. In particular ord_q(2) is a multiple of the order of a*2^(1-j) mod p, and ord_q(3) is a multiple of the order of 3^j mod p. Relations 2^v=-1 or 3^v=-1 similarly constrain the assigned field values. These individual conditions are used by the finite replay; they are weaker than the entire homomorphism criterion.

## 7. Prime H and transitive multiplier kernel

Suppose d=p is prime, gcd(p,q)=1, and some multiplier in the cover-preserving group acts trivially on the quotient and with order lambda>=2 on H. Use CRT coordinates G=Z_q x F_p. If p>lambda+1 and ord_p(3)>lambda, the multiplier partitions H minus zero into cycles of length lambda. A nonzero fiber of size lambda invariant under this action cannot include zero (the remaining lambda-1 points cannot fill cycles). Therefore its H coordinates are exactly f_x times the multiplicative subgroup of lambda-th roots of unity, with f_x!=0.

For the H-coordinate power sums M_j in Section 6, the same convolution argument applies (this coordinate is the natural reduction modulo p), and M_1,...,M_(lambda-1) vanish in every fiber by the root cycles off zero and the total-sum identity at zero. M_lambda(x)=lambda f_x^lambda off zero. Hence

    f_(x/2)^lambda = a 2^(1-lambda) f_x^lambda.

Choose a lambda-th root kappa of a 2^(1-lambda) modulo p; it exists by this equality and f_x!=0. Because each fiber is the entire root orbit, multiplication by kappa maps its H-coordinate set to that of x/2. Thus the unit z with CRT components (1/2,kappa) preserves B.

To see it preserves A_0, in each nonzero quotient coset partition the unique strict representations into B+B and A_0+B_x. The former part is preserved by z, so the latter must map to the latter for x/2. In H this gives (zA_0)*B_(x/2)=A_0*B_(x/2). Convolution by the indicator of a nonempty proper subset of F_p is injective over the complex numbers: its Fourier transform at zero is its positive cardinality, and at every primitive p-th root it is nonzero, since its 0-1 polynomial of degree <=p-1 cannot be a multiple of the minimal polynomial 1+X+...+X^(p-1) unless it is zero or the whole group. Hence zA_0=A_0, so zA=A and zR=R.

On H, kappa^(2lambda)=a²/4^(lambda-1)=t/4^(lambda-1), since p|d and p does not divide lambda. The rational number rho=t/4^(lambda-1) is multiplicatively independent of 3 because v_2(t)<=1 whereas lambda>=2. Put U=t, V=4^(lambda-1), W=max(U,V). The units 3 and rho generate an orbit on each nonzero support element of R of size at most s, as H is prime. Choose i<=floor(ln(p-1)/(2 ln 3)), j<=floor(ln(p-1)/(2 ln W)). The numbers 3^i U^j V^(J-j), with J the latter bound, are distinct positive integers <=p-1 by multiplicative independence, so their residues are distinct. Multiplying by the common unit V^(-J) shows the same for 3^i rho^j. Their number is at least ln(p-1)^2/(4 ln 3 ln W). This proves the explicit superlogarithmic bound.

For large prime d the relation 2d=lambda(m+a-1) forces lambda=1 or 2; the nontrivial case here is therefore lambda=2. The prior two-point involution theorem supplies exactly such a quotient-fixing kernel when ord_N(3)>ord_q(3), 4d<=9q and q>=10. In that case the earlier four-log bound is now superseded by this squared-log bound.

## 8. Exact finite parameter census and remaining gap

The new replay [fiber_spike_refined_agent17.py](../sims/fiber_spike_refined_agent17.py) imports the preceding [exact arithmetic replay](../sims/fiber_spike_agent17.py). The major speedup is an exact lcm sieve: for every support orbit under <-1,3>, signed order u<=s/2, so its additive order divides 3^u-1 or 3^u+1. Therefore

    d | lcm_{1<=u<=s/2}(3^u-1,3^u+1).

This is a necessary integer filter, not an approximation. Apply it before expensive factorizations, then the exact mass-and-generation orbit DP, quotient and H multiplier conditions, signed cycle packing/flow relaxation, and modular moment checks. No floats or probabilistic tests are used.

Command executed locally: python fiber_spike_refined_agent17.py 100000 16. The exact domain is a<=100000, lambda<=16, epsilon=0,1, positive even s>=4 with m>84s² and 3^s<=m^4, integral q,d>1 odd prime to 3, 2d-1<=3^(s/2), and the generation inequality. Results:

* 2,312,382 initially admissible tuples;
* 1,235 survive the lcm filter;
* only 8 survive the exact invariant excess DP (5 with lambda=2, 3 with lambda=5);
* 2 survive the global 3-order generation test;
* neither satisfies the subsequent difference/order packing constraints; zero survivors.

The first 10,000 a range reproduces the earlier 176,523 initial tuples and zero final survivors. This finite exclusion is over parameters, not covers. It cannot establish the conjectured asymptotic coefficient. The uniform superlogarithmic theorem covers the singleton branch, not yet all composite-H, multiple-fiber spikes. In the full strict-cover problem the conductor theorem still gives the unconditional doubled logarithmic bound. A uniform improvement beyond it would require treating general lambda>=2 with arbitrary composite d, or a stronger global argument. Independent review and external priority pending.

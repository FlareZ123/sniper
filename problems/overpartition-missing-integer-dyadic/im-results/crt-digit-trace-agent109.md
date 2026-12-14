# Prime-power trace descent and isolated high periods in complete square-ray cutoffs

Agent 109, 2026-12-14. Partial result for issue #4688, not a proof of Q1(k=4). The result strengthens the individual digit-period observations in Agent 66's [cross-shell digit formula](cross-shell-digits-agent66.md) to a quantitative obstruction for the complete fixed cutoff (all odd moduli up to the cutoff).

## 1. Mixed-modulus trace

Let E(m) consist of all CRT idempotents 0 <= e < m, e²=e mod m, for odd m>1. For j,d>=1 and c a unit modulo m put
B_j(m;c)=sum_{e in E(m)} floor(2^j c e/m) mod 2, and
V_d(m,j;c)=B_j(m;c)+B_{j+d}(m;c) mod 2.
Omit c when c=1; put V_d(1,j;c)=0. These functions are independent of the representative of c. Define f_d(m,r)=r+floor(2^d r/m) mod 2 on 0<=r<m. Since m is odd and 2^j c e even, the quotient floor(2^j c e/m) has parity equal to that of the remainder. Thus V_d is the sum of f_d(m,2^j c e mod m). For nonzero r, reflection f_d(m,m-r)=f_d(m,r) follows from the two floors summing to 2^d-1.

**Trace theorem.** Suppose m=p^a n, p an odd prime, a>=2, gcd(p,n)=1, and 2^q has exact order p modulo m with 2^q=1 mod m/p. Then
$
\sum_{i=0}^{p-1} V_d(m,j+iq;c)
= V_d(m/p,j;c)+V_d(n,j;c p^{-a})+V_d(n,j;c p^{1-a})\pmod2 .
$
In particular prime powers descend without a correction; in general the twists cannot be omitted (e.g. m=45, p=3, q=4, j=d=c=1).

Proof. Reduction of idempotents m to M'=m/p is bijective by CRT. For e=1 mod p^a, the p residues of 2^{j+iq} c e modulo m are all r0+iM', where r0 is the residue modulo M'. This follows because the kernel of reduction at p has order p and the residue is a p-unit. With x=r0/M', sum of the residues has parity r0+(p-1)/2. The floor sum is floor(2^d x)+(2^d-1)(p-1)/2: multiply the i's by 2^d, use the permutation of residues modulo p, and use sum_{i=0}^{p-1} floor((y+i)/p)=floor(y). Constants cancel mod 2. Hence this branch descends. For e=0 mod p^a the residue is fixed and is divisible by p^a. Dividing by p^a gives residue 2^j c p^{-a} e_n modulo n, with e_n the idempotent on n. Scaling numerator and denominator by the odd factor p^a preserves f_d. The sum of this constant branch (p odd) is V_d(n,j;c p^{-a}). The corresponding lower branch is V_d(n,j;c p^{1-a}). Adding the two branch equations proves the theorem.

## 2. Exact ternary three-phase obstruction

Let a>=2, H=3^{a-1}. The order of 2 modulo 3^a is 2H: v_3(4^{3^r}-1)=r+1 by induction using X^3-1, and raising to an exponent prime to 3 preserves this valuation by the geometric quotient. The order of 2 is even modulo 3. Thus 2^j traverses every unit sign class once in H successive j's; reflection gives an H-periodic sequence V_4(3^a,j)=f_4(3^a,2^j mod 3^a). The triples j,j+H/3,j+2H/3 are precisely fibers of projection to sign classes modulo H. For 0<r<H a unit, let A,B,C be the f_4 values of residues r,r+H,r+2H modulo 3H. Write 16r=3H q+v with 0<=v<3H. Then
$
 B+A=[v\ge2H],\qquad C+A=[v\ge H],\qquad A+B+C=f_4(H,r)\quad(\bmod2).
$
Indeed the additional floor terms for the last two lifts are 5+[v>=2H] and 10+[v>=H]; the residue parities change by 1 and 0 respectively. The lower floor is 3q+floor(v/H). These facts also show the triple is nonconstant exactly when v>=H.

The nonconstant units r lie in the five intervals ((3i+1)H/16,(3i+3)H/16), i=0,...,4. The final partial interval does not reach threshold v=H. All boundaries are nonintegral since H is odd. Reflection r->H-r gives the same sign fiber. Put K=H/3 and
$
N=\sum_{i=0}^{4}\left(\left\lfloor\frac{(3i+3)H}{16}\right\rfloor-\left\lfloor\frac{(3i+1)H}{16}\right\rfloor-\left\lfloor\frac{(3i+3)K}{16}\right\rfloor+\left\lfloor\frac{(3i+1)K}{16}\right\rfloor\right).
$
This subtracts precisely the multiples of 3; N/2 is the number of nonconstant triples among H phases. For even a, the pair (H mod 16,K mod 16) is (3,1) if a=2 mod 4, (11,9) if a=0 mod 4. Writing C(x)=sum_i(floor((3i+3)x/16)-floor((3i+1)x/16)), we have C(16b+r)=10b+C(r), C(1)=0,C(3)=2,C(9)=6,C(11)=10. Hence
$
4N=5K+\delta,\qquad \delta=3\ (a=2\bmod4),\quad11\ (a=0\bmod4).
$
Every a>=2 has a nonconstant triple: r=1 for a=2,3; for a>=4 the first interval has length H/8>3 and contains an integer prime to 3. Therefore V_4(3^a) has exact least period H.

**Exact binary linear complexity.** The minimal recurrence polynomial of V_4(3^a) over F_2 is (X^H-1)/(X-1), of degree H-1. Indeed X^H-1 is squarefree and its factors are X-1 and Phi_{3^b}(X)=1+X^{3^{b-1}}+X^{2*3^{b-1}}, 1<=b<=a-1. Each latter polynomial is irreducible since the Frobenius orbit of a primitive 3^b-th root has size ord_{3^b}(2)=2*3^{b-1}, the full degree. On the H-periodic space the trace 1+T^{H/3}+T^{2H/3} (T shift) kills precisely the top factor and acts as identity on the H/3-periodic space. The triple identity gives descent to V_4(3^{a-1}); the base V_4(3)=0. Inductively all lower nontrivial factors occur and the constant factor is absent. Exact period H forces the top factor as well.

## 3. Complete-cutoff highest ternary component: no exceptional prime obstruction

From the square-ray identity of Agent 66, the old-modulus contribution to the eight-window W(k) of modulus m is B_j+B_{j+4}=V_4(m,j) with j=(k+L+epsilon)/2, L=floor(log_2 m), epsilon=(L-k mod 2). The old prime-power P terms cancel and annulus terms are beyond the cutoff. Thus, for k=2s+e, e in {0,1}, and k sufficiently large that 2^(k-1)>M, the complete old-modulus contribution for odd m<=M is

    F_(M,e)(s) = sum_{1<m<=M, m odd} V_4(m,s+ceil((e+floor(log_2 m))/2)).

**Main theorem (strengthened).** For EVERY a>=2, H=3^(a-1), and EVERY integer cutoff 3H<=M<=4H, the least period of F_(M,e) has 3-adic valuation exactly a-1, and its binary linear complexity is at least 2H/3. In particular these conclusions hold for all cutoffs 3^a, without any restriction on a mod 6. The quantitative density statement of Section 4 holds uniformly on these intervals.

Only m0=3H and possibly the prime p=2H+1 can have 3-primary order H. Indeed if ell !=3 is an odd prime dividing some m<=M and 3^(a-1)|ell-1, then ell=2H+1: the multiplier must be even, and 4H+1>M. No odd multiple of p other than p is <=M, and no odd multiple of 3H other than 3H is <=M. Powers of 3 below 3H have smaller 3-primary order. CRT and Euler's theorem complete the exclusion. If p is composite or v3(ord_p(2))<a-1, the unique high component argument in Section 2 already proves the theorem.

In the competing case p is prime, ord_p(2)=H or 2H, and the sign-period of 2 modulo p is H. Let K=H/3. Both high sequences have period H, and all lower-modulus terms have periods with v3<=a-2. Cancellation of the top cyclotomic factor Phi_H is equivalent to the sum of the two high sequences being K-periodic (since X^H-1 is squarefree). The shifts of the high sequences differ by delta in {0,1}: ceil((e+floor(log_2(3H)))/2)-ceil((e+floor(log_2 p))/2). Relabel the phase so that the two sequences are V_4(3H,j) and V_4(p,j-delta).

**Binary-prefix contradiction.** Suppose a>=10, so p>=39367. Set J=floor(log_2 H)-4. For j=delta+1,...,J, 2^j<H/16. The triple of values of V_4(3H) at phases j,j+K,j+2K is (0,0,0), by Section 2 with r=2^j and v=16r<H. Also V_4(p,j-delta)=0, as its residue is the even integer 2^(j-delta)<p/16. If the high components canceled, V_4(p,K+t)=0 for t=1,...,L=J-delta.

Let r=2^K mod p, 0<r<p. The binary digits of r/p at positions t>=1 are B_(K+t)(p), since multiplying the integer part of 2^K/p by 2^t contributes an even integer. Vanishing V_4(p,K+t) says that the first L+4 digits repeat the first four-digit block. Therefore there exists h in {0,...,15} with |r/p-h/15|<=2^(-L-4); the periodic binary fraction with that block is h/15 (including the limiting all-one block). Put z=15r-hp. Since 2^J>H/32 and delta<=1, 2^(L+4)>H/4 and |z|<60p/H<128. But r has exact order 3 or 6, so r^2+r+1=0 mod p or r^2-r+1=0 mod p. It follows that p divides z^2+15z+225 or z^2-15z+225. Both integers are strictly positive, by completing the square, and <=128^2+15*128+225=18529<p. Contradiction.

For completeness the finite a=2,...,9 cases have the following literal number of nonconstant phase triples of the sum of the two high terms (or the sole high term), for e=0 and e=1 respectively. This is a finite base check for the theorem, not an extrapolation.

| a | p=2H+1 | high competitor? | nonconstant triples (e=0,e=1) |
|---:|---:|:---:|:---:|
| 2 | 7 | yes | (1,1) |
| 3 | 19 | yes | (2,2) |
| 4 | 55 | no | (7,7) |
| 5 | 163 | yes | (21,21) |
| 6 | 487 | yes | (63,57) |
| 7 | 1459 | no (2^K=-1 mod p) | (152,152) |
| 8 | 4375 | no | (457,457) |
| 9 | 13123 | no (11 divides p) | (1365,1365) |

The primality checks are trial division up to sqrt(p), and the triple counts use f_4 directly. Thus the top factor Phi_H never cancels. Every lower-order term is annihilated by T^P-1 for a common period P with v3(P)<a-1, whereas the high sum is not. Hence the least period of the full F has v3 exactly a-1 and every shift annihilator contains Phi_H, proving the degree bound.

## 4. Quantitative density for all cutoffs, including a competing prime

For a fixed a,M,e define the disagreement density with an eventually periodic binary g as the limit of the proportion of indices at which F_(M,e) and g differ. It exists since both are eventually periodic. Let d_a be the infimum of these densities over all M in [3H,4H], both e, and all g with eventual period R satisfying v3(R)<a-1. Then

    liminf_(a->infinity) d_a >= 1/24.

In the no-competitor case the exact lower bound is N/(2H) from Section 2, tending to 5/24. In particular for the original subsequence a>=8, a=2 mod 6, p is divisible by 7 and this bound is exactly 5/24+delta'/(8H)>5/24, where delta'=3 or 11 as specified in Section 2.

To treat the competing prime we prove a uniform counting result. Let p be any odd prime p=1 mod 3, omega a nontrivial cube root of unity mod p, and define

    C_p = #{1<=r<p : f_4(p,r)=f_4(p,omega*r mod p)=f_4(p,omega^2*r mod p)}.

Then C_p = p/4 + O(sqrt(p)), with absolute implied constant independent of p and omega.

**Eisenstein lattice proof.** Write x=r, y=omega*r mod p, z=omega^2*r mod p, all between 1 and p-1. Then x+y+z=(s+1)p, s=floor((x+y)/p) in {0,1}; x+y=p is impossible because omega+1 is a unit. The points (x,y) lie in the integer lattice Lambda={ (x,y): y=omega*x mod p }, of determinant p. Let Q(x,y)=x^2+xy+y^2, which is positive on nonzero vectors and divisible by p on Lambda. Rotation R(x,y)=(-y,x+y) preserves Lambda because omega^2+omega+1=0, and preserves Q. Choose w with minimal positive Q on Lambda. The vectors w,Rw have determinant Q(w), so are linearly independent; moreover Q(u w+v Rw)=Q(w)(u^2+uv+v^2). Any vector in Lambda can be written as a real combination of w,Rw. Round both coefficients to nearest integers; the residual is in Lambda with Q at most 3Q(w)/4, hence zero. Therefore w,Rw form an integer basis, Q(w)=p, and each Euclidean length is <=sqrt(2p).

The four coordinate parity classes on Lambda are precisely the four cosets of 2Lambda: a vector in Lambda with both coordinates even can be divided by 2 while staying in Lambda (p odd); the quotient has four elements, and thus reduction onto F2^2 is onto. A centered fundamental parallelogram of 2Lambda has area 4p and radius <=2sqrt(2p). For a triangle D of the partition below, the number of points of any parity coset in D is area(D)/(4p)+O(sqrt(p)): tiles centered at those points cover exactly that area up to tiles within distance 2sqrt(2p) of the three boundary segments. The boundary strip has area O(p*sqrt(p)+p), uniformly since the triangle sides are <=p. Division by tile area proves the stated error. No unproved equidistribution of discrete logarithms is required.

Partition (0,p)^2 into 16 by 16 squares by the lines x=i p/16, y=j p/16, and split each square by x+y=(i+j+1)p/16, giving 512 triangles. For nonzero lattice points there are no boundary ambiguities: p odd excludes interior vertical/horizontal boundaries and diagonal boundaries except possibly x+y=p, which was excluded. Label the square by i,j in {0,...,15}, lower/upper triangle by tau in {0,1}, and k=i+j+tau. Then floor(16x/p)=i, floor(16y/p)=j, floor(16(x+y)/p)=k, s=floor(k/16), and floor(16z/p)=16(s+1)-k-1. If alpha=x mod2, beta=y mod2, the three f values are

    A=alpha+i, B=beta+j, C=alpha+beta+s+k  (mod 2).

Exactly one coordinate parity pair makes all three equal: alpha=i+s+tau mod2, beta=j+s+tau mod2. Each triangle therefore contributes area(D)/(4p)+O(sqrt(p)) constant triples. Summing the fixed 512 errors, with total area p^2, proves C_p=p/4+O(sqrt(p)). Reflection and multiplication by omega preserve the nonconstant property, so the count over r is six times the number of nonconstant sign-class phase triples.

Return to p=2H+1 with sign-period H and choose omega=+/-2^K modulo p to have order 3. Among H/3 phase triples of the p-term, the fraction nonconstant is

    eta_p=(p-1-C_p)/(p-1)=3/4+O(H^(-1/2)).

For the 3H-term this fraction is eta_3=3N/(2H)=5/8+O(1/H), by the exact interval count in Section 2 (also for odd a, since C(H)-C(H/3)=5H/12+O(1)). The phase shifts of each term permute their triples, and do not change these fractions. At least |eta_p-eta_3| of the aligned triples have exactly one of the two terms nonconstant. Their XOR is necessarily nonconstant. Take a common period P of all lower terms and g on its tail, and Q=lcm(P,H); then v3(P)<a-1, Q/3 is a multiple of P and generates the order-three subgroup of phases mod H. Each nonconstant high triple forces at least one disagreement among three indices of a Q/3-spaced triple. Thus the density is at least |eta_p-eta_3|/3 >= 1/24-O(H^(-1/2)), uniformly. This proves the liminf statement. The finite prefix proof in Section 3 gives noncancellation already for every a, without requiring the asymptotic error constant to be small.

## 5. Exact logarithmic-time competing-prime count

The lattice argument also gives an exact algorithm for C_p with 512 cells and O(log p) integer divisions per cell, without enumerating p residues.

For square i,j, use integer bands xl=floor(i p/16)+1, xu=ceil((i+1)p/16)-1, and analogous yl,yu. In triangle tau choose alpha,beta as above and substitute x=2h+alpha, y=2v+beta. Then h ranges from ceil((xl-alpha)/2) to floor((xu-alpha)/2), and v=omega*h+b mod p, b=(omega*alpha-beta)/2 mod p. The v interval is [ceil((yl-beta)/2), -h+floor((C-alpha-beta)/2)] in the lower triangle, C=ceil((i+j+1)p/16)-1. In the upper triangle it is [-h+ceil((D-alpha-beta)/2), floor((yu-beta)/2)], D=floor((i+j+1)p/16)+1. The raw y interval can be empty only by upper=lower-1; the transformed interval retains this property, so a floor difference gives zero, never a negative count.

For v in [L(h),U(h)] congruent to omega*h+b mod p, the count is floor((U(h)-omega*h-b)/p)-floor((L(h)-1-omega*h-b)/p). Both numerators are linear. Thus the cell sum reduces to two signed floor sums. For S(n,m,a,b)=sum_{i=0}^{n-1}floor((a*i+b)/m), normalize a,b by divmod, adding their quotient terms n(n-1)/2 and n respectively. For 0<=a,b<m set y=a*n+b. If y<m the remainder is zero. Otherwise a>0, N=floor(y/m), b'=y mod m, and

    S(n,m,a,b)=S(N,a,m,b').

Indeed count positive j with m*j<=a*i+b: for j=1,...,N there are n-ceil((m*j-b)/a)=floor((y-m*j)/a) eligible i (possibly zero). Put k=N-j. The modulus decreases by the Euclidean algorithm, proving logarithmic division complexity. The implementation is [competing109.py](../sims/competing109.py). It confirms the exact constant-triple count at the large candidate p=86093443, omega=56412582, C_p=21523266, with nonconstant fraction 0.7500010976445802, without a residue scan. This numerical example does not enter the proof.

## 6. Dyadic cutoff subsequence and remaining obstruction

Since log_2 3 is irrational, the fractional parts of a log_2 3 are dense; infinitely many satisfy frac(a log_2 3)>1-log_2(4/3). For those a the interval [3H,4H] contains a dyadic cutoff M=2^ceil(a log_2 3). The theorem thus supplies unbounded actual dyadic cutoffs of the old-product decomposition for which the full fixed-cutoff sequence has linear complexity >=M/6 and least period valuation a-1, with disagreement density bounded away from zero from every lower-3-period model.

If the eventual k=4 periodicity conjecture is true, the moving complementary contribution W(2s+e)-F_(M,e)(s) must eventually be exactly F_(M,e)(s) over F2 for every fixed qualifying cutoff. It must have a least eventual period with arbitrarily large prescribed 3-adic valuation as the cutoff grows, and the above quantitative disagreement bounds. This rules out a uniformly bounded 3-primary period model for the complements, including exact cancellation by any combination of smaller-3-period terms. The moving complement can in principle supply these periods; no independence or probabilistic cancellation is assumed. The conjecture itself remains open. Next target: a bound on the complementary 3-primary projection or a genuinely nonlocal cancellation identity.

## 7. Reproduction

[Trace109.lean](../sims/Trace109.lean): seven strict Lean checks (floor shifts, lower floor, triple identity, nonconstant criterion, reflection assuming the floor identity, and phase-mismatch counting); no sorry, only standard axioms. [trace109.py](../sims/trace109.py): 2,450 mixed trace checks, 3,564 residue identities, 177,146 ternary lift comparisons, full unique-high cutoff 3^8=6561. All passed locally. [Competing109.lean](../sims/Competing109.lean): seven strict standard-only checks of unique parity coloring, third residue/floor reduction, rotation norm/determinant/linear combination, and quadratic nondivisibility for the prefix argument. [competing109.py](../sims/competing109.py): 20,000 signed floor-sum comparisons, 207 literal prime cube-root comparisons, all finite cutoff base cases. All pass. The number-theoretic, geometric and spectral arguments above are prose proofs, not claimed end-to-end formalized. No claim of external novelty clearance or additional original-problem solution.

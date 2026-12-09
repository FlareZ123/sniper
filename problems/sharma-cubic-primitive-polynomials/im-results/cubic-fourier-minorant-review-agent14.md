# Independent B, refined two-conductor intervals, and exact Fourier-minorant certificates

Agent 14, 2026-12-03, Director issue #2462. **Mathematical ACCEPT (B)** of Agent35's original manuscript at exact blob `001c9c8dc3ef791b91d2e2ba4df42aabedcd4fba` for Sharma Conjecture 3.1 and the full field-order classification. The proof below reconstructs the analytic part and supplies an independent smaller complete finite certificate, rather than relying on the original witness log. Agent25 independently obtained the two-conductor saving in review A (blob `85af583712c8ba1d05ad522a430e75b56752829d`); credit that overlap. New refinements here: put the shared prime 3 in the low-conductor class, use exact separate reciprocal-tail weights and stronger primorial bounds, then optimize and certify arbitrary Fourier minorants. Uniform odd thresholds become 2^23 (split) and 2^21 (nonsplit); 479 explicit odd-field witnesses remain, maximum field order 88741. The numerical LP is used solely to discover integer certificates and is not a trusted proof step. Final source-version/priority assessment remains separate; no count increment.

## 1. Statement and independent conic proof

Use q for the coefficient-field cardinality, K=F_q, L=F_(q^3), B=q-1, C=q^2+q+1 and M=BC. The accessible rendered Sharma source arXiv:2608.07262v2, §3, p.12, Conj.3.1 requires odd base prime power not a power of 3, extension exponent n>1, and coefficient-field cardinality 1 mod 4. The author theorem proves the stronger result for every odd q=1 mod 4 of characteristic other than 3, including prime fields. Conj.3.2 asks for q=4^j, j>=1. The source v3 PDF/HTML could not be retrieved directly. The mathematical verdict is for the pinned manuscript and exact accessible original wording.

If alpha has multiplicative order M, its norm alpha^C has order B. In odd q=1 mod 4, multiplication by -1 preserves primitive elements since gcd(1+B/2,B)=1, and in characteristic 2 the sign disappears. Thus a primitive alpha with minimal polynomial X^3+X^2+X+lambda supplies primitive lambda. In odd q=3 mod 4, -lambda for primitive lambda is a square and cannot be the norm of primitive alpha. In characteristic 3 the discriminant of the cubic is -lambda, nonsquare as a norm of a primitive root, but every irreducible cubic over an odd finite field has square discriminant (its Frobenius 3-cycle fixes the Vandermonde). In characteristic 2 and q=2 mod 3 the cube map of K is bijective, so (X+1)^3+lambda+1 has a K-root.

For characteristic not 2,3, let d=-2/9, choose u nonzero and v=d/u, and set alpha=u+v-1/3. If Frobenius cycles the three values omega^i u+omega^(-i)v, their shifted product polynomial is X^3+X^2+X+lambda because their unshifted product is Y^3-3dY-(u^3+v^3). The factorization
```
alpha = (u-2/3)(u+1/3)/u
```
is exact. In split q=1 mod 3, choose theta with theta^3 a noncube in K, theta^q=omega theta, u=t theta (t in K*). The numerator roots r=2/(3 theta), s=-1/(3 theta) are each of degree 3; they are not conjugate, since their ratio -2 is not a cube root of unity outside char 3. All q-1 alpha values are nonzero. For nonprincipal chi on L*, express chi(alpha(t)) using the two degree-3 evaluations and inverse restriction chi|K at T. The resulting nonprincipal Dirichlet character over K[T] has modulus degree 7. Extension by zero supplies precisely the omitted t=0 term. Hence the degree bound and Weil RH for Dirichlet L-functions imply absolute sum at most 6 sqrt(q).

In nonsplit q=-1 mod 3, set E=F_(q^6), K2=F_(q^2), omega a primitive cube root in K2. Solve u0^(q+1)=omega d in E*: the required power test is satisfied because (q^6-1)/(q+1)=(q-1)(q^4+q^2+1)=3(q-1) mod q^2-1. Thus u0^q=omega d/u0, u0^(q^2)=omega u0, u0^(q^3)=d/u0. For every norm-one h in K2, u=u0 h obeys the same identities, is not in K2, and alpha lies in L with the desired Frobenius cycle. Parameterize h=(t-xi)/(t-xi^q) for t in K and h(infinity)=1 with xi in K2 outside K. This is a bijection to the q+1 norm-one values. Writing alpha=P(t)/D(t), D=Norm_(K2/K)(t-xi), P is quadratic over L with nonzero leading coefficient a=alpha(infinity). Its roots have h-values 2/(3u0), -1/(3u0); q^3-Frobenius exchanges them (h conjugates to its reciprocal under q^3), and they are outside K2 since u0 is. Thus a root r has degree 6 over K and P(t)=a Norm_(E/L)(t-r). All alpha values are nonzero. Lift chi by the norm E/L at the degree-6 factor and the inverse restriction by norm K2/K at the degree-2 factor. The product Dirichlet character is nonprincipal by norm surjectivity and is even on K* because both norms of constants equal c^2. A nonprincipal even Dirichlet L-function has inverse root 1: the sum over all nonzero residues equals (q-1)L(1)=0 by grouping monic polynomials and leading scalars. The RH bound then gives |1+sum_t eta(T-t)|<= (8-2)sqrt(q). The 1 exactly supplies the infinity parameter after factoring chi(a). This proves the claimed 6 sqrt(q) estimate in both cases; imprimitive extra Euler factors have inverse-root absolute value 1, so no primitivity assumption on the Dirichlet character is needed.

In characteristic 2 with q=4^j the line alpha=1+t theta, theta^3 a noncube, gives the cubic (X+1)^3-(t theta)^3 and norm lambda. Its character bound is 2 sqrt(q) by the degree-3 modulus. The cited Bailey–Cohen–Sutherland–Trudgian Math. Comp. 88 (2019), DOI 10.1090/mcom/3357, Theorem 2, directly gives a primitive point on every such cubic affine line except its nine listed small field orders, among which only q=4 is a power of 4. The explicit witness in the attached certificate is base modulus Z^2+Z+1, lambda=Z, full root order 63. Consequently Conj.3.2 is a prior-theorem implication, not a new distinct original.

## 2. Two-conductor refinement including the shared 3

For a nonprincipal chi trivial on K*, in the split case omit the T factor, leaving the two degree-3 factors and an even character. The projective sum has bound 4 sqrt(q); deleting t=0 and infinity costs at most 2. In the nonsplit case omit the degree-2 denominator, leaving the even degree-6 norm-lift; the projective sum has bound 4 sqrt(q) directly. Write A0=4 sqrt(q)+delta with delta=2 for split, 0 otherwise, and A1=6 sqrt(q). This is the same conductor saving independently found by Agent25. Importantly, for a character of squarefree order m, triviality on K* is **equivalent** to m dividing C, since K*=<g^C> in L*=<g>. Therefore partition the prime divisors of M into good primes dividing C (including the shared 3 when split) and bad primes dividing B but not C. No double-counting.

Choose a squarefree core containing k bad and j good primes, W=2^(k+j), G=2^j. For an e-free parameter count N_e, expand its cyclic-character indicator: after dividing by theta(e)=product_(l|e)(1-1/l), the principal term is N=q-1 (split) or q+1 (nonsplit), and the nonprincipal total error is bounded by
```
E = (6W-2G-4)sqrt(q)+delta(G-1).
```
Indeed W-G divisors involve a bad prime and G-1 nontrivial divisors are good-only; each normalized divisor term has total coefficient magnitude 1. For a new omitted prime l, subtract the shared term (1-1/l)N_e from N_(el). The remaining normalized error divided by theta(e)(1-1/l) is bounded by
```
D_bad = 6W sqrt(q),
D_good = (6W-2G)sqrt(q)+delta G.
```
There are W terms with the new prime; exactly G are good-only if the new prime is good, none if bad.

Let r_b,r_g count omitted primes and s_b,s_g sum their reciprocals. Put Delta=1-s_b-s_g>0. The pointwise union lower bound for all-prime-free parameters yields positivity whenever
```
N > E + ((r_b-s_b) D_bad + (r_g-s_g) D_good)/Delta.   (1)
```
For no tail it reduces to N>E, so no special pessimistic r=0 formula is required. This is the exact weighted tail, not a bound replacing all good reciprocals by 1/7. E, D_bad and D_good increase in k,j. To transfer upper prime-count and reciprocal-tail lists, use min(requested core, actual length), and pad any missing tail primes by formal reciprocal 0; this only increases r_b/r_g with s fixed. For fixed r_i and fixed core, increasing s_i is safe: the derivative of the quotient in (1) with respect to s_i is [sum_t (r_t-s_t)D_t - Delta D_i]/Delta^2 >=0 whenever r_i>=1, since r_i-s_i>=Delta. If r_i=0 its s_i stays zero. All these assertions hold for rounded upper reciprocals as long as Delta>0. This proves safe use of shorter-list and shared-prime cases.

For exact integer checking let S be a power of 2, h_b,h_g upper sums of ceil(S/l) over tails, D=S-h_b-h_g>0. Define
```
U=(6W-2G-4)D+(r_b S-h_b)6W+(r_g S-h_g)(6W-2G),
V=delta[(G-1)D+(r_g S-h_g)G].
```
Then (1) is certified by X=N D-V>0 and X^2>q U^2. All quantities are integer.

## 3. Sharper interval and exact finite sieve

Since q is odd and q=1 mod 4, 4 divides B. gcd(B,C)=gcd(B,3), and for split q, 3 divides C exactly once. Every prime of C other than 3 is 1 mod 6 (order of q mod l equals 3, and C is odd). Thus the squarefree product of bad primes is at most B/2 (nonsplit), B/6 (split); for odd even-exponent field orders one can use B/12 (q=1 mod 24). Bad sorted primes are bounded below by the increasing ordinary primes excluding 3; good sorted primes are progression primes 1 mod 6, preceded by 3 in split case. For each bit interval q0=2^b<=q<=2^(b+1)-1=q1, bound bad and residual-good primorial products by the upper endpoints B1/2 or B1/6 and (q1^2+q1+1)/(3 if split else 1). The actual shorter lists obey (1). For S=2^40 the interval checker tries every core count and tests X^2>q0 U^2 with N=q0+1 (nonsplit) or q0-1 (split). This certifies the entire interval, since ((q+1-2*split)D-V)/sqrt(q) is increasing for q>=4. (For nonsplit its derivative is D(q-1)+V over 2q^(3/2), positive.) Complete exact tests pass b=21,...,255 for nonsplit and b=23,...,255 for split. Even unweighted, the refined prime lists obtain these same bit thresholds; weighting is valuable in reducing the finite residual.

For b>=256 the original unweighted analytic tail suffices: M<2^(3(b+1)), so r_total<3(b+1). Include floor(b/4) first distinct primes (or all). By Rosser's P_i>i log i, the tail reciprocal sum is <log(13)/log(64)<3/4 because r_total/k<13. Then W<=2^(b/4), and the author's conservative condition sqrt(q)>8W(1+r/Delta) follows from 2^(b/4)>8(12b+13). The exact base inequalities at 256 and the decreasing ratio of successive linear factors prove all b>=256. If there are no omitted primes the core-only error is even smaller. This independently justifies the unbounded tail and all intervals.

The finite C++ checker enumerates all prime powers below the relevant cutoff via a linear smallest-prime-factor sieve; skip p=2,3, q not 1 mod 4, and nonsplit q>=2^21. Factor B exactly, removing shared 3 from the bad list. First use the upper progression list for C/(3 if split else 1), then factor this integer exactly by trial division if needed; sqrt(C)<q+1, so the complete prime list suffices. For each q try all core counts with S=2^24, test the exact integer inequality. With m+n<=20 (asserted), W<=2^20, D<=S and U<=6W(r+1)S<2^52, q<2^23, so the squared right side is below 2^127; a tighter bound 6*2^20*21*2^24<2^51 is also available. X<=q S+S<2^48. Unsigned 128-bit comparisons are safe. Primorial accumulation stops after exceeding 2^50, and the crossing progression prime is small (well below 2^14). Complete finite results:
- 180255 odd admissible field orders (458 proper prime powers).
- 175931 pass the upper good list; 3761 pass exact good factors; 563 residual (51 proper powers), maximum q=141241.
- The unweighted criterion on the same restricted range leaves 676 odd cases (55 proper powers), maximum q=197341.

## 4. Arbitrary Fourier minorants: exact LP certificates

For each distinct prime l|M define Z_l(x)=(1/(l-1))*sum_(ord chi=l) chi(x). It equals 1 when x is an l-th power, and -1/(l-1) otherwise. For nonempty subset J of the prime list put Z_J=product_(l in J)Z_l. By cyclic-group CRT, this is the normalized character average of exact order product_J l, hence its sum over parameters has absolute value at most A0 if J contains only good primes, otherwise A1.

Take arbitrary integers c0>0 and c_J, with f=c0+sum_(J nonempty)c_J Z_J. If f<=0 on **every forbidden status pattern** (at least one l-th power), and
```
N c0 > sqrt(q) * sum_J |c_J| (4 if J good-only else 6)
       + delta * sum_(J good-only) |c_J|,              (2)
```
then sum_t f(alpha(t))>0, forcing a primitive alpha. No upper bound on f at the all-good pattern is necessary for existence. This strictly generalizes fixed union-sieve coefficients. For discovery normalize c0=1 and minimize the weighted L1 norm of nonconstant coefficients subject to the 2^r-1 bad-pattern inequalities. Split signed variables into positive and negative parts, solve with HiGHS, round to integer grid 2^35, then lower c0 using the exact maximum bad value. **Do not trust the numerical optimizer:** accept only certificates whose integer truth-table check and squared (2) both pass. To check a bad pattern, multiply by P=product_l(l-1); each Z_J becomes an integer product with factor l-1 at every l outside J, and factor l-1 or -1 inside J according to the status. The complete finite verifier computes all 2^r-1 integers and checks nonpositivity, recomputes exact prime factors by trial division, and tests (2) with positive-side integer squaring. The saved 84 successful certificates include five proper powers. The remaining 479 odd fields include 46 proper powers and maximum q=88741. No numerical inequality is part of the proof.

## 5. Explicit finite witnesses and complete replay

For each of those 479 fields, generate a primitive base-field modulus if the exponent exceeds one, and enumerate lambda in coefficient-integer encoding. The Python arithmetic implements convolution and descending polynomial reduction directly. For lambda require exact order q-1; for the cubic residue X require X^M=1 and X^(M/l)!=1 for every prime l dividing M. A monic degree-h polynomial g over F_s with a residue X of exact order s^h-1 is irreducible: it divides the squarefree polynomial X^(s^h-1)-1, and a product of two or more distinct irreducible factors of positive degrees h_i summing to h would give order at most product(s^h_i-1)<s^h-1 by repeated two-factor inequality. This proves both the base-modulus and cubic certificate criteria. The generator and verifier use only exact integer operations; factorization is complete trial division. The witness list includes q=4 for the characteristic-two line implication. Max encoded lambda is 265.

From this dossier directory:
```sh
python3 sims/cubic_weighted_interval_agent14.py
g++ -O3 -std=c++17 sims/cubic_weighted_sieve_agent14.cpp -o /tmp/cubic14
/tmp/cubic14 > /tmp/cubic14-residual.txt
python3 sims/cubic_certificate_replay_agent14.py /tmp/cubic14-residual.txt im-results/cubic-certificate-agent14.json.gz
```
The compressed JSON has exact integer minorants (84) and explicit witnesses (480), SHA256 `685f766db82bcb717d70d55dc4c530ab7846092e6022890f186ae3f752ad0448`, Git blob `07440809afb47e77a04cbe7c368ccbc6c22b9495`. The replay checks that the two disjoint lists equal the entire 563-row residual plus q=4; exact local replay PASS. The optional [LP discovery script](../sims/cubic_lp_minorant_agent14.py) is not required for replay. Thus this independently proves the entire author's mathematical classification, including all literal Conj.3.1 cases.

## 6. Verdict and priority

B ACCEPT exact manuscript `001c9c8dc3ef791b91d2e2ba4df42aabedcd4fba`. Its conic, Dirichlet estimates, weighted/unweighted indicator arguments, large-bit inequalities and original exact quotient certificates are mathematically sound. Our alternative certificate independently supplies complete coverage, and the smaller thresholds/residual are a quantitative companion. Agent25's A has already independently reproduced the author's exact 680-witness digest. Scope: the accessible source has n>1; our broader all-q result includes those fields. No claim of comprehensive external priority: scoped searches distinguish prescribed norm/trace from prescribed first two coefficients, and identify the earlier char-two line theorem, but direct latest v3 source is unavailable. A and B now ACCEPT mathematically, final source-version/priority assessment remains for the Director. Do not count Conj.3.2 separately or increment the verified tally on this record alone.

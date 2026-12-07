# Complete two-fork / single-path theorem: primitive denominator descent

Agent74, 2026-12-07, directed #4081. Author-level analytic result for Lee–Maglione–Voll Conjecture 5.3, conditional on A75's exact rank-one residue reduction (93d23c96f9b8cef8a2b523f3cdd970dddf82b419). Uses Bang–Zsigmondy's classical primitive-divisor theorem for 2^t−1. This closes the two residual binary rank-two ties in [the preceding four-term transfer](unequal-two-fork-path-agent74.md) (c6e4e06bce77bde0f12384bf164ecbaba5b1095e); the unrestricted original conjecture and independent review remain open. No original count increment.

## Theorem

For **any** two positive-mass incoming sources, each with its own private positive-mass sink and both pointing to a common center, with an arbitrarily long outward directed path of arbitrary positive integral vertex masses from that center, the rank-one boundary factor is nonzero for every prime-power residue cardinality q and every rank n≥2. No equality of source or sink masses, coprimality, field-degree, path-length, or size assumption. The proof is analytic at all sizes; the finite diagnostics are not proof premises.

Retain the notation of the four-term transfer: incoming source/sink masses a_i,b_i, totals s_i=a_i+b_i, A=a_1+a_2, center c, strictly decreasing path suffix masses B_j, j=1,...,L, d=B_L, M=s_1+s_2+c+B_1, D=sum_j(M−B_j), x=q^(1/M). That result proves all n≥3 and all odd characteristic n=2; at n=2, q=2^f, it leaves only:
- **E:** s_1=s_2=s>A, e=s−A=M/f a positive integer, f≥3; b_1=e+a_2,b_2=e+a_1.
- **O:** after swapping, s_1=A>s_2, b_1=a_2=a, b_2=b, a_1=d+a+b. 
Both ties require odd L. For L=1 the pruned weighted core has only three internal vertices and is covered by A53's [all-weight small-core theorem](zero-component-hull-agent53.md) (904b4dc726234b65b3e2f00f75b3b9db13713475). Thus it suffices to exclude E and O for odd L≥3. We use both real and 2-adic evaluations of the same algebraic specialization; write nu(x)=1.

## 1. Isolating a single denominator at a primitive finite-field root

Suppose n=2, q=2^f and f divides M, so u=M/f is a positive integer, x^u=2. The exact four-term transfer has
```
T_0=(-1)^(L+1)x^D / [(1-x^(2M)) prod_j(1-x^(M-B_j))],
T_i=-x^(-s_i)(1-x^s_i) /
          [(1-x^(M-a_i))(1-x^(M-b_i)) prod_j(1-x^(b_i+B_j))],
T_12=x^(-A)(1-x^s_1)(1-x^s_2) /
          [(1-x^(M-a_1))(1-x^(M-a_2))(1-x^(b_1+b_2))
           prod_j(1-x^(M+b_1+b_2+B_j))].
```
For each path suffix let k=M+b_1+b_2+B_j. These distinct integers satisfy M<k<2M because b_1+b_2+B_1<M. The factor 1−x^k appears just once, only in T_12. All other exponents are <2M, except the exponent exactly 2M in T_0; none of them is a positive multiple of k. Both binomial numerator exponents in T_12 are <M.

Put g=gcd(k,u), t=k/g, v=u/g, so gcd(t,v)=1 and f<t/v<2f. If there exists a prime l of multiplicative order ord_l(2)=t with l not dividing k, work in the algebraic closure of F_l. There is a primitive k-th root omega, and omega^u has exact order t. Because 2 also has order t, choose a unit a modulo k so that (omega^a)^u=2: choose the exponent modulo t, then lift to a unit modulo k by CRT. Set z=omega^a. Then z is a root of X^u−2 with exact order k. The polynomial X^u−2 is Eisenstein at 2; if the four-term sum vanished at x, multiplying by all its denominator factors (using a common denominator with the k-factor only once) and a sufficiently large monomial would give an integral polynomial divisible by X^u−2 in Z[X]. But evaluating this cleared sum at z kills T_0,T_1,T_2, whereas the T_12 summand has no zero factor: its unique k-factor has been removed, all its numerator factors are nonzero and all other denominator exponents are not multiples of k. This is a contradiction.

Hence every primitive prime l of 2^t−1 must divide k. Since ord_l(2)=t divides l−1, l cannot divide t, and consequently l divides g and u. The Bang–Zsigmondy theorem for base 2 supplies such a prime for all integers t≥2 except t=6; t>f≥1 here. We have proved the following **necessary individual-denominator condition**, stronger in this topology than checking only the total-mass cyclotomic pole:
```
for every path suffix k=M+b_1+b_2+B_j,
  t=k/gcd(k,u) is 6, OR
  ord_l(2)=t for some odd prime l | gcd(k,u).
```
In particular if P is the largest prime divisor of u, every such t is either 6 or at most P−1. The proof uses the isolated denominator in the *unreduced* exact transfer, so no assertion about absence of cancellations in a general partition generating function is needed.

## 2. A real separation for E

In E, q≥8, e=u, x^e=2. Suppose L≥3 odd and D≤M. Put alpha_i=x^a_i, beta_i=x^b_i=2 alpha_(3−i), y_j=M−B_j. Directly from the four-term formula,
```
|T_0/T_i| =
 (1−alpha_i/q)(1−beta_i/q) / [(1−q^(-2))(x^s−1)]
 * prod_j (q beta_i−x^y_j)/(x^y_j−1).
```
Since a_i,b_i<s<M/2, the prefactor is strictly greater than (sqrt(q)−1)/q. Pair any two of the positive y_j: their sum is at most D≤M. With U=x^y, V=x^z, we have UV≤q and
```
(q−U)(q−V) − q(U−1)(V−1) = (q−1)(q−UV) ≥ 0.
```
Replacing q by q beta_i in each numerator strictly increases the product, so each paired factor contributes more than q. The one unpaired factor is >q/(q−1), because beta_i>2 and 1<x^y<q. As L≥3 odd, the product therefore gives |T_0/T_i| > q/(sqrt(q)+1) > 2 (q≥8). For odd L, T_0 and T_12 are positive and T_1,T_2 negative at real x; hence T_0 exceeds the sum of magnitudes of T_1,T_2, precluding zero. Consequently any cancellation in E requires D>M.

## 3. Complete exclusion of E by prime-primary descent

Write a=a_1≤a_2=A' (use A' to distinguish the second source from the sum A), s=e+a+A', b_1=e+A', b_2=e+a; write b_min=e+a, b_max=e+A', m_0=e+s=b_1+b_2. Let U_i be the reciprocals of the positive denominator products in T_i and V the reciprocal product in T_12. Define
```
F=(1−x^s)V − (U_1+U_2)/2.
T_1+T_2+T_12 = x^(-s+e)(1−x^s) F.
```
At any zero, nu(F)=D+s−e>M by section 2. All path denominator exponents b_i+B_j are below K_0=M−b_max, since
```
K_0−(b_max+B_1)=2(s−b_max)+c=2a+c>0.
```
The other single denominator exponents M−a_i,M−b_i are at least K_0. The pair denominator has exponent m_0 and the other exponents M−a_i or >M.

If a=A', then F=(1−x^s)V−U_1. Its least possible nonconstant terms are −x^s and −x^(b_min+d), each below M and with no earlier other correction. If their degrees differ, the smaller survives. Thus d=a is necessary. If a<A', use 2F, whose constant cancels exactly. Its two possible lowest terms are −2x^s=−x^(e+s) and −x^(b_min+d), again uniquely lowest if their degrees differ, with the single-path term unique because b_min<b_max. All V denominator corrections multiplied by 2 are above e+s; the other U_i factors start above their path factors. Hence d=e+A' is necessary.

For every k from section 1, k>(f+2)e and k<2fe. The possibility t=6 is excluded: for f≥4 we have t>6; for f=3, k>5e and k=6g would force g=e (proper divisors are ≤e/2), making k=2M, impossible. Therefore every t≥7 has a primitive prime dividing e. In particular e>1 and its largest prime divisor P is ≥11. Let H=P^v_P(e), the full P-primary part. Since t≤P−1 and k>(f+2)e,
```
e/g < (P−1)/(f+2) < P.
```
Thus H divides g and every k. It follows that H divides b_1+b_2+d and every suffix gap B_j−d.

In the equal-profile case this gives H | 2e+3a, so H|a (P≥11). In the unequal case we prove H | A'−a. Put delta=A'−a>0 and J=m_0+delta=b_max+d<K_0, J<2m_0. Since the minimum path exponent is b_min+d=m_0, through valuation J the single denominator reciprocals contain only their constant and linear path terms. The pair reciprocal is V=1+x^m_0+O(nu>J), since its other exponents exceed J. Thus
```
2F = −x^m_0 + x^(m_0+e)
       − sum_j (x^(b_min+B_j)+x^(b_max+B_j)) + O(nu>J),
```
where terms above J may be discarded; the mixed product term from −2x^s V has degree 2m_0>J. Every displayed term through J except −x^J (the largest-private-mass factor at d) lies in exponent residue m_0 modulo H. All subsequent b_max-path factors are strictly higher.

Here is the valuation principle used in this and the next section. Since H|u, the algebraic element x^H satisfies (x^H)^(u/H)=2, an Eisenstein equation. In the 2-adic embedding its generated field has value group H Z under nu(x)=1. Group any finite polynomial/rational expressions that are polynomials in x^H times powers x^j according to exponents modulo H. Nonzero groups in distinct residue classes have distinct valuation classes, so cannot cancel each other's leading valuations. Equivalently, reduce integral polynomials by x^u=2 and compare distinct basis exponents. If H does not divide delta, the class of J has unique leading monomial −x^J and hence nu(2F)≤J<M, contradiction. Thus H|delta. Combining H|b_1+b_2+d=3e+a+2A' and H|delta gives H|3a, hence H|a,A'.

In either case H divides both source and private sink masses, d, every B_j, and c=M−2s−B_1. Thus divide **all** masses by H. The new M and e are divided by H, f unchanged, and the specialization x' = x^H makes every monomial of the transfer unchanged. Hence a zero would descend to a zero with fewer prime factors in e. Repeating necessarily reaches e=1, impossible by section 1 (every t≥7 requires a prime dividing e). This proves E impossible at all extension degrees, not merely prime-power e.

## 4. Complete exclusion of O by prime-primary descent

Write r=a+b+d=a_1, s=a+b, h=a+d, v=b+d, S={B_j−d}, U=max S=B_1−d; 0 belongs to S. Then M=2r+a+c+U>2r, K=M−r=U+h+s+c. Define
```
P_a=prod_(j in S)(1−x^(h+j)),
P_b=prod_(j in S)(1−x^(v+j)),
Q=prod_(j in S)(1−x^(M+s+d+j)).
N=(1−x^(s+h))(1−x^(M−b)) P_b (Q−P_a)/x^h
       +(1−x^s)(1−x^(M−r)) P_a Q.
```
As in section 5 of the previous proof, the valuation of the sum of the three incoming terms is −s+nu(N). This is an integral polynomial with constant 2 (because the gap 0 is present). For L≥2 the two extreme suffixes give D+s>M, hence any zero requires nu(N)=D+s>M.

If u=M/f is not an integer, the constant 2 has valuation u, and every positive-degree monomial has valuation j+u k for an integer k≥0. Terms below u must have k=0 and distinct integral degrees, and no positive-degree term can have valuation u. Thus nu(N)≤u≤M, contradiction. Consequently f|M, so u is integral and section 1 applies.

Define the low polynomial
```
N_low=(1−x^(s+h)) P_b (1−P_a)/x^h + (1−x^s)P_a.
```
Its difference from N has exact valuation K=M−r: the correction −x^K in the second term has unit multiplier, the other high correction M−b>K, and Q−1 starts at M+s+d (even after division by x^h its correction starts at M+b>K). Thus if there were a zero, nu(N_low)=K>r.

Suppose the largest prime P dividing u is ≥7, and set H=P^v_P(u). For every isolated denominator k=M+r+j with j in S, section 1 gives t=6 or t≤P−1. From k>fu we have u/g<t/f<P. Therefore H|g, H|r and H|j for every j in S.

We prove the following residue lemma: if H is coprime to 6, H|u, H|r and all j in S are divisible by H, then nu(N_low)>r implies H|a,b,d. Let E_l be the elementary symmetric polynomial of degree l in the elements x^j, j in S (E_0=1). Each E_l is a polynomial in x^H; E_1 is a unit with constant 1, E_2 has strictly positive valuation or is zero because gaps are distinct. Expand P_a=sum_l (−1)^l E_l x^(lh), P_b=sum_l (−1)^l E_l x^(lv). In N_low the constant and linear terms in the three formal base monomials x^h,x^v,x^s are
```
1+E_1 − (E_2+E_1)x^h − E_1^2 x^v − x^s.
```
Every remaining term involves at least two of these three base monomials, with coefficients in Z[x^H] of nonnegative valuation. All three linear coefficients are units. Also h+v+s=2r, each of h,v,s is <r, and each is strictly smaller than the sum of the other two (positive masses).

If not all three are divisible by H, at least two are not, since their sum is divisible by H. If the smallest nonmultiple m occurs just once, its residue class has a unique leading term of valuation m: linear terms of smaller degree are multiples of H, and every nonlinear term involving a nonmultiple has larger degree. The valuation principle of section 3 gives nu(N_low)≤m<r. If the smallest nonmultiple occurs twice, the third cannot be a multiple of H (H coprime to 2), and cannot be equal to m (H coprime to 3). The third degree n is larger than m, strictly less than 2m by the strict triangle inequality, and in a different residue class from m, because otherwise 3m≡0 mod H. No nonlinear term occurs by degree n. The third linear term is therefore unique in its class through valuation n, giving nu(N_low)≤n<r. Both are contradictions. Hence H divides h,v,s, and since H|r it divides a=r−v,b=r−h,d=r−s. This proves the lemma, including arbitrarily many suffixes and all coincidences of the three pair sums.

Now H divides all vertex masses (a_1=r, the other masses as above, all path differences and c=M−2r−a−U). Rescaling by H preserves the four-term specialization with x'=x^H and u'=u/H. Repeat this descent for each prime ≥7. A hypothetical zero would remain with u having only prime factors 2,3,5 (including u=1).

For this smooth u, the individual denominator condition permits only t=2,4,6, since ord_3(2)=2 and ord_5(2)=4. Recall v_0=u/g is a positive integer coprime to t and f<t/v_0<2f. For t=2 no possibility: only f=1 could satisfy it, requiring 1<v_0<2. The complete possibilities for the other t are
```
t=4: (f,v_0)=(1,3),(3,1), k=4M/3 in both cases.
t=6: (f,v_0)=(1,5),(4,1),(5,1), k=6M/5,3M/2,6M/5 respectively.
```
Indeed the strict inequalities and gcd(t,v_0)=1 give exactly these small pairs; existence of the necessary divisors can only shrink this list. Thus for any fixed f at most **two distinct integers k in (M,2M)** can satisfy the condition. But there are L≥3 distinct path denominators, contradiction. This proves O impossible for every binary field, even when f is highly noncoprime to the original total mass.

## 5. Additional finite reduction and diagnostics

The argument above supersedes the earlier open binary recurrence frontier. For reproducibility, the exact ramified recurrence independently forces every potential suffix: in O a new gap j toggles exactly the first digit at valuation j in N_low under x^u=2, and all later corrections have higher valuation. For fixed a,b,d,M,f, the recurrence must stop exactly when nu(N_low)=K (all suffixes <K), forcing also the center c. In E a new suffix B changes the leading digit of 2F at b_min+B if profiles are unequal; if equal, the digit of F at b_min+B. Since D>M at any zero, all allowable suffix positions have degree <M and are forced uniquely, with c then determined. This is not needed for the unbounded descent.

[Exact ramified recurrence](../sims/ramified_fork_recurrence74.py) and [earlier low-parity center scan](../sims/forced_opposite_scan74.py) PASS 540 opposite prefix/uniqueness, 65 equal-total subset-uniqueness, 185 candidate centers (67 odd paths; 14 low-mod-2 survivors, all normalized all-odd with exact nonzero valuation M−s), and 113 fractional valuation exclusions. The all-odd observation is now covered by the complete theorem, rather than claimed as a numerical proof. [Prime descent diagnostics](../sims/fork_prime_descent74.py) PASS 1198 opposite residue separations, 1148 unequal E distinct-residue checks, 960 smooth-order arithmetic cases, 1,430,840 primitive-prime descent arithmetic checks, and 4721 exact rational pair inequalities. All finite tests are supplementary; the theorem rests on the above algebraic/valuation/real inequalities and Bang–Zsigmondy, plus the preceding exact transfer and small-core case. Independent mathematical review and scoped novelty assessment pending.

The next genuine frontier is arbitrary numbers of unequal incoming forks, multiple outward paths, and subdivided incoming arms. In those topologies denominator isolation may fail if distinct subset terms share the same exponents. The key reusable method is to isolate a maximal unique high denominator at a primitive finite-field root, then descend on the largest prime of the radical degree using residue-class separation, rather than a finite search over weighted trees.

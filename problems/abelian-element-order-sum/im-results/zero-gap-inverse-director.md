# Zero-gap inverse-prime theorem and all-exponent mark automaton

Director, 2026-12-01. **Candidate theorem.** A primitive two-prime equal-order abelian element-order-sum collision supported on p<q, with equal largest partition parts on the p side, requires smaller Sylow exponent e>=11. This excludes the entire zero-maximum-gap branch at e=8,9,10, independently of the size and Sylow exponent at q. The general positive-gap frontier is separate: Agent29 has excluded all gaps for e<=7. This is a new structural companion, not a second original solution. Independent review and scoped priority pending.

## 1. Local input

For a partition lambda of e, set S_j=sum_i min(j,lambda_i), L=max(lambda), and
```
P_lambda(p)=p^(2e)-(p-1) sum_(j=0)^(e-1) p^(S_j+j).
```
Unique marked digits give local injectivity. See [Agent22's inverse theorem](inverse-prime-structure-agent22.md) and [Agent29's truncation theorem](exponent-six-seven-exclusion-agent29.md). For an unequal reduced positive local ratio a/b>1, let D=a-b. Its valuation at the local prime is exactly j+min(S_j,T_j), where j is the first distinct cumulative index. Indeed the smallest uncancelled digit of the polynomial difference occurs at this exponent, and the factor p-1 and the local gcd are prime-to-p. Also (p-1)^2 divides D, since each P is congruent to 1+e(p-1) modulo (p-1)^2; each P is a unit modulo p(p-1).

The normalized factor for z=1/p is
```
A_lambda(z)=P_lambda(p)/p^(e+L)=1-(1-z) M_lambda(z),
M_lambda(z)=sum_(t=1)^L z^(e-S_(L-t)+t-1).
```
All mark positions are positive, with consecutive gaps >=2. The geometric bound p/(p+1)<A_lambda<1 gives the local ratio interval p^d p/(p+1)<R<p^d(p+1)/p for largest-part gap d. Thus at two different primes a zero gap cannot match a positive gap (the zero-gap ratio is <1+1/p, the positive-gap ratio >q^2/(q+1), and similarly with the primes interchanged). A primitive two-prime collision has equal positive local ratios after choosing opposite orientations. In the equal-gap case both distinct q-partitions are noncyclic, so v_q(D)>=3 and q^3(q-1)^2 divides D. In particular q^3 divides the unreduced p-side difference.

## 2. Reciprocal gap, uniform residue and inverse-root bounds

For equal largest parts, write A and B for the normalized numerator and denominator, and R=A/B>1. The first nonzero coefficient of M_B-M_A is +1, since its coefficients are in {-1,0,1} and the tail cannot dominate its leading term at 0<z<=1/2. Write M_B-M_A=z^h E(z) with h>=1, E(0)=1 and other coefficients in {-1,0,1}. Then
```
U=1/(R-1)=q^h H(z),  H(z)=[1/(1-z)-M_B(z)]/E(z).
```
The numerator of H has every coefficient 0 or 1 and constant 1. Formal division gives integer coefficients H_j with H_0=1 and |H_j|<=2^j: the induction is |H_j|<=1+sum_(i=0)^(j-1)2^i. For q>2 the series converges absolutely and equals H. For q>2^(h+1)+2 the tail starting at term h, after multiplication by q^h, has absolute value <2^h+1. All earlier terms are integer multiples of q. Consequently floor(U) mod q belongs to the residues represented by
```
-2^h-1, ..., 2^h.
```
No q-exponent or partition-rank assumption is used.

Since 1<=1/(1-z)-M_B<=q/(q-1) and (q-2)/(q-1)<=E(z)<=q/(q-1), we also have
```
q^h (q-1)/q <= U <= q^h q/(q-2).
```
Let h_p be the reciprocal gap at p, equal to deg(P_mu)-deg(P_lambda-P_mu) for the oriented equal-largest-part pair. For q>p>=7 the same U cannot have h_q>h_p, by the above lower bound at q and upper bound at p. Put h=h_p and k=h_q<=h. For p,q>=7 the same inequalities imply (p-1)^h<=U<=(p+3)^h and (q-1)^k<=U<=(q+3)^k. Taking h-th roots, and using that t^(k/h) is 1-Lipschitz on t>=1, yields
```
q^(k/h)-4 <= p <= q^(k/h)+4.
```
Thus for each candidate q and k the integer interval floor(q^(k/h)) +/- 6 is a conservative complete inverse search. Integer root calculation needs no floating point. This provides a direct alternative to finite-field root factorization even for very large resultant primes.

## 3. Complete finite reduction at a fixed smaller exponent

Enumerate all partitions at the chosen exponent, retaining pairs of equal largest part and orienting by the leading sign of the polynomial difference. The certificate checks positivity for all real p>=2 by expansion in p-2. Divide that difference exactly by (p-1)^2. For p=2 factor the resulting integer and check all q>2. For odd p remove polynomial factors p,p-1,p+1 (none can contain a prime q>p). Call the remaining monic polynomial F. Then q^3 divides F(p).

If 0<F(p)<(p+1)^3 for p>=2, the odd-prime case is impossible. Another exclusion is U<p+2 for p>=3, since R<1+1/q implies U>q>=p+2. Verify each strict inequality by shifted nonnegative coefficients and positive constant. For all remaining pairs let C=max(7,2^(h+1)+3). For 3<=p<C factor F(p) exactly, keeping all prime factors q>p, and apply q^3(q-1)^2 divisibility, unit and ratio bounds. These are finite enumerations without an assumed bound on q.

For p>=C, obtain the integer polynomial T with floor(U)=T(p) by monic long division of the denominator local polynomial by the positive difference; if the remainder has negative leading sign subtract 1 from the quotient. Verify the two strict floor inequalities by expansion in p-C, with nonnegative coefficients and positive constant. Factor F into distinct primitive irreducibles F_i of multiplicity m_i. If q divides two factor values, it divides their nonzero pairwise resultant. Otherwise q^ceil(3/m_i) divides one F_i(p). Ignore such a factor if 0<F_i(p)<(p+2)^ceil(3/m_i) for all p>=C. For remaining factors and k=1,...,h, compute Res(F_i,T-c) for each residue c from Section 2. Any q in this case divides the appropriate resultant. A zero resultant is reported as an unresolved obligation, never silently dropped. All pairs at e=8,9,10 have no remaining zero resultant. The finite nonzero resultants are factored, each prime factor q>C is tested using the inverse-root interval of Section 2, and all candidates are subjected to the exact necessary conditions. This procedure is unbounded in p and q, and in the larger Sylow exponent.

## 4. All-exponent inverse mark automaton

The sole residual is e=10, p=2, q=3, partitions (5,5) and (5,3,2), reduced ratio a/b=28087/22255. The following independent method excludes it without bounding either q-partition's size.

For any proposed normalized ratio a/b (positive coprime integers), equality A/B=a/b requires
```
a M_B(1/q)-b M_A(1/q)=(a-b)q/(q-1)=C0.
```
If C0 is not an integer, equality is impossible: the left has denominator a power of q, whereas the right has denominator dividing q-1. Otherwise process marks from the highest normalized power, reading binary digits A_t,B_t at positions t=1,2,... . Start r_0=C0, and update
```
r_t=q r_(t-1)-a B_t+b A_t.
```
The unprocessed tail bounds every possible state by -b/(q-1)<=r_t<=a/(q-1). The state additionally stores the preceding digit of each word; neither word can have adjacent ones. A finite equality requires eventually reaching residual zero. Breadth-first reachability in this finite graph is an exponent-independent necessary test. It relaxes the nondecreasing gaps, number of marks and final mark constraints; rejection is rigorous, acceptance does not assert a partition solution. For positive local gap k the same relaxation applies to the normalized ratio a/(b q^k) after reduction. It is complementary to Agent22's low-digit inverse, which requires an exponent.

For the residual a=28087,b=22255,q=3, start r=8748. The complete reachable graph within bounds [-11127,14043] is the single path below, with preceding digits in parentheses:
```
(8748,0,0) -> (-1843,0,1) -> (-5529,0,0)
 -> (5668,1,0) -> (-11083,0,1) -> (-10994,1,0) -> dead.
```
No state has residual zero. All successor choices are the four binary pairs minus adjacent marks, filtered by the exact interval. The ratio is impossible for every pair of q-Sylow exponents, indeed for every pair of finite separated mark words.

## 5. Executed certificate and scope

[Python 3 + SymPy certificate](../sims/psi-zero-gap-director.py), run with arguments 8 9 10. Exact arithmetic; all factor products checked, SymPy deterministic primality regime enforced by the <2^64 assertion. Root bounds computed by binary integer search. Output summary (small candidates include p=2 for every pair; degree/ratio counts apply only to odd p):

| e | equal-largest-part pairs | degree exclusions | ratio exclusions | small prime candidates | large p-q-k checks | remaining zero resultants | final survivors |
|---|---:|---:|---:|---:|---:|---:|---:|
|8|30|23|5|25|9|0|0|
|9|56|36|9|120|402|0|0|
|10|109|59|21|464|2742|0|0|

Only the exponent-ten residual reaches the automaton; it rejects in six states. The three cases exhaust all equal-maximum-part pairs at e=8,9,10. Together with Agent29's lower exponents, a primitive two-prime collision with equal maximum parts must have e>=11. The positive-gap case e>=8 remains governed by separate results. There is no new original-problem count or external-priority assertion; no Lean check. Suggested next work: apply the inverse mark automaton to positive-gap residuals, and extend the reciprocal-resultant reduction to e>=11 or prove an all-exponent zero-gap obstruction.

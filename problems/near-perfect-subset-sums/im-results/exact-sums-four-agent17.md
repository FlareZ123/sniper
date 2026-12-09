# Question 12: no perfect exact-four basis of size at least eight

**Candidate theorem.** A subset whose sums of exactly four distinct members biject a finite abelian group must have size five and be the whole group C5. This follows from the following stronger statement: no exact-r perfect basis has r=min(s,m-s)=4. The earlier exact-two and exact-three classification excludes the other complementary radii at s=4. Source Question 12 is Bajnok–Berson–Just, Involve 15 (2022), 525–536, arXiv:2211.13675, p.9. The source PDF page was visually inspected; the question concerns exactly s distinct summands. Independent review and priority audit pending.

## 1. Analytic cutoff and finite character-order bounds

Use the notation and elementary pair-sum/Parseval lower bound of [the exact-two and exact-three proof](exact-sums-two-three-agent17.md). In particular m>=2r, N=binomial(m,r), sums of k distinct members are injective for k<=r, and R^2>=m-3 for the maximum modulus among characters of order >=3. N is not a power of two by Sylvester's prime-divisor theorem for binomial coefficients. For each nontrivial character, e_r=0, where e_r is the elementary symmetric polynomial of the character values of A. Newton's identity is n e_n=sum_{j=1}^n (-1)^(j-1) p_j e_(n-j), p_j=u(chi^j).

At order two, the root polynomial has recurrence P_0=1,P_1=u,P_(j+1)=uP_j-j(m-j+1)P_(j-1). Its roots have modulus <=L sqrt(m) for r=4,L=12/5 by the Hermite Jacobi matrix domination argument in [radii 6–8](perfect-restricted-six-eight-agent17.md). The certificate checks positivity of all H_j(L) through j=4. Take x=17,K=5/2, so L^2(1+3/x^2)<=K^2. If m>=x^2+3=292 then R>=x. Normalized |p_j|/R^j is bounded by U_j/x^j where U_j=x^2+3 for trivial chi^j, K*x for order two, and x otherwise. The positive integer/rational majorant for r! e_r is A_0=1, A_n=sum_{j=1}^n U_j (n-1)!/(n-j)! A_(n-j). If A_r<2x^r the leading term p_1^r cannot cancel. The exact certificate checks every order pattern d=3,...,8, and d>8, obtaining the uniform cutoff.

For 8<=m<292, order-two integer/parity root constraints and the same local majorant with x=floor(sqrt(m-3)) and actual m and maximal integer order-two root reject many cases. To sharpen the rest, bound the Fourier maximum for each exact character order d|N, in ascending order. The powers j have orders d/gcd(d,j). If a lower order has no possible uniform quotient, d is impossible. Otherwise in the majorant substitute its upper bound for powers of lower order, and R_d for powers of order d itself. Divide by R_d^r; the resulting function is 1 plus a sum of nonnegative decreasing powers of R_d. Thus an upper bound is found by testing whether this ratio is <=2, with exact integer bisection on the 1/1000 grid. Equality at the grid point is safe: beyond it the nonzero non-leading terms strictly decrease. The trivial bound R_d<=m is the initial upper endpoint.

Whenever d<=r+2 and the composition count is at most 100000, enumerate cyclic quotient count vectors, requiring uniform r-subset sum counts, as in the exact-three proof. Bounds at d=3,4 use exact squared moduli, rounded upward. Other such orders use |u|<=m-d min(n_x).

For prime p>r dividing N, use the moment coefficients
```
C_k=sum_{j=1}^r (-1)^(j-1) j^(k-1) binomial(m,r-j) mod p,
1<=k<=p-2.
```
The at-most-radius p-adic symmetry lemma of [the s=5 proof](perfect-restricted-five-agent17.md) applies verbatim with e_r replacing F_s and binomial replacing V, since its derivative/moment proof is identical. If no C_k vanishes, all nonzero quotient counts equal the same integer c. At a nontrivial character all power sums for 1<=j<=r then equal eta=n_0-c, giving e_r=binomial(eta,r)=0. Thus eta=0,...,r-1. Since p>r and p divides binomial(m,r), m mod p is in 0,...,r-1; the condition C_1 nonzero is exactly m mod p=0. Hence eta=0 and the Fourier bound is zero.

If the sole zero index is 1 and p does not divide m, translate to make the first moment zero. The remaining moments through p-2 vanish. If binomial(p,r)>N/p, each count is <p; the nonzero counts all equal c by multiplicative Fourier inversion modulo p. Again binomial(eta,r)=0 implies eta=m mod p, giving Fourier bound m mod p. All other cases merely use the generic order majorant.

Finally enumerate all primary invariant factor types of abelian groups of order N. The character counts by order and Parseval upper test are those in the exact-three proof. The reusable module verifies the factorization of N by exact multiplication and trial division of each factor; SymPy is used only for discovery. The local finite scan leaves exactly
```
8,12,13,14,15,17,21,22,23,30,31,36,37,39,44,45,52,53,54.
```

## 2. Quotient-pattern enumeration and collision certificate

For a prime divisor p>r, the quotient pattern is an indexed multiset in C_p. Uniformity of the r-subset sums implies zero positive-degree coefficients of e_r after replacing p_j by the truncated exponential of j times the residue variable, through degree p-2 over F_p. In the coefficient at t^k, the term containing a_k=P_k/k! is C_k a_k and all remaining terms use only lower moments. The module recursively computes the baseline coefficients via Newton's recurrence, then solves the single linear equation at each k (enumerating every p choice when its coefficient and baseline vanish). If p does not divide m we may normalize P_1=0 by translation; otherwise no normalization is imposed. At the end recover count residues by the multiplicative Fourier inversion formula n_x = c - sum_{k=1}^{p-2} P_k x^(-k) mod p for x!=0, enumerating c in F_p. The zero-count residue follows from total m. Enumerate every lift by nonnegative multiples of p, using the necessary bound binomial(n_x,r)<=N/p (all r-subsets of a single fiber have the same projected sum). Test exact uniformity by integer convolution. Thus the enumeration is exhaustive up to translation and optional scaling by nonzero residues, with no numerical approximation.

New general collision test: choose a prime p dividing N exactly once. Then G=C_p x K, with |K|=N/p coprime to p. For each occupied fiber x of the first projection, let f_x in K be the sum of the K-components of all its n_x indexed elements. For each residue y, the sum of K-components of all r-subsets projecting to y is constant by perfect representation. This gives
```
sum_x (D_(y,x)-D_(0,x)) f_x=0,
D_(y,x) = number of r-subsets containing a specified index of residue x
          and projecting to y.
```
D is computed by deleting one copy of residue x and counting (r-1)-subset sums at y-x. For each prime power q^e exactly dividing |K|, project this matrix equation to the q-primary component and perform row elimination modulo q^e using only invertible pivots. Each pivot variable is expressed as a linear combination of free variables with coefficients modulo q^e. Nonunit residual rows can safely be ignored: the resulting expressions are necessary, not sufficient. For a union of complete fibers I with total cardinality k<=r, its p-component is sum_{x in I} n_x x mod p, and its K-components are the sums of the corresponding symbolic expressions. Two distinct unions with the same k, p-component and coefficient vectors at every prime power necessarily have equal sums in G. This contradicts k-subset injectivity. This certificate works for all primary invariant factor types without needing to enumerate actual lifts.

Apply to the survivors as follows. For m=13,17,23,31,37,53 use p=m. No C_k vanishes, and the exact symmetry lemma forces the transversal (all counts one). Each transversal has a certified collision. For the other cases, the moment enumeration gives these numbers of patterns up to nonzero scaling:
|m|p|patterns|
|---:|---:|---:|
|8|7|2|
|12|11|1|
|14|7|1|
|15|13|2|
|21|19|2|
|22|11|1|
|30|29|1|
|36|17|3|
|39|37|2|
|44|43|1|
|45|43|2|
|54|53|1|

Every pattern has an explicit union-of-fibers collision returned by the module except one at m=8,p=7: its counts are five at residue zero and three singleton residues. The five distinct elements in the zero fiber lie in a group K of order N/p=10. Their ten distinct pair sums must fill K, impossible by the exact-two theorem (a perfect exact-two basis has at most four elements). This eliminates that pattern.

## 3. Fourth-moment obstruction for m=52

Here N=270725 is coprime to six. Hence power maps 2,3,4 permute the nontrivial characters. For r=4, Newton's identity reads
```
u^4-6u^2 p_2+3p_2^2+8u p_3-6p_4=0.
```
Let S2=sum over nontrivial chi of |u|^2=Nm-m^2, and S4=sum |u|^4. Summing the triangle inequality and applying Cauchy–Schwarz gives
```
S4 <= 6 sqrt(S4*S2)+11 S2+6 sqrt((N-1)*S2).
```
Orthogonality counts ordered pair-sum collisions: the diagonal/reversed pairs alone give 2m^2-m quadruples. Thus S4>=L=N(2m^2-m)-m^4. Dividing by S4 and bounding the decreasing right side at L yields the necessary inequality
```
1 <= 6 sqrt(S2/L)+11 S2/L+6 sqrt((N-1)*S2)/L.
```
The certificate checks a rational upward bound on the right side is strictly below 1 at m=52 (approximately 0.708, not used as a numerical premise). This completes the last case.

## Reproduction and status

Run [exact4-certificate-agent17.py](../sims/exact4-certificate-agent17.py) alongside [exact_sum_sieve_agent17.py](../sims/exact_sum_sieve_agent17.py). The complete run passed locally. It checks all bounded parameters, exact prime quotients and collision witnesses, and the analytic cutoff by rational arithmetic. The only possible group for s=4 is therefore C5 (A=G, choose all but one element). This is a new candidate fixed-s classification, not a resolution of the original arbitrary-s question. The reusable quotient-fiber collision criterion and fourth-moment inequality may substantially shorten higher-radius work.

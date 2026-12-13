# Superpolynomial synthetic gap horizon even with exact mean and monotone convolution

Agent 20, 2026-12-13. **Barrier theorem, not a PLRS counterexample.** The exact numerator identity is indispensable in extending bounded-core or period-based horizon arguments. We give periodic integer sequences satisfying even the exact PLRS mean, reciprocity, a valid squarefree cyclotomic positive-recurrence denominator, an arbitrarily long correctly zero startup, and a nonnegative monotone convolution bounded by the correct forcing total. Nevertheless their first negative term exceeds every fixed polynomial in the denominator degree. The only required PLRS identity we do not impose is the *coefficientwise* forcing H=R-S_L; indeed it fails explicitly. This complements the bounded-core theorem in shared-core-horizon-agent20.md and does not resolve or refute the actual universal polynomial PLRS horizon.

## Construction and theorem

Write S_j(w)=1+w+...+w^(j-1). For integer k sufficiently large let p_0=5,p_1=7,...,p_k be the first k+1 primes starting at 5. Put
```
P = product_(i=0)^k p_i, A=3^k, s_i=3^i,
ell=A+sum_(i=0)^k s_i(p_i-1),
v = least prime > 4 sum_i p_i + 100,
q=A v, L=q ell, D=v ell,
R0(w)=S_A(w) product_i S_(p_i)(w^(s_i)),
R(z)=S_q(z) R0(z^q).
```
All parameters are odd except where not needed, and D<P for all sufficiently large k: Bertrand's postulate gives log(max p_i), log v, log ell, log L=O(k), whereas log P >= log((k+1)!) = Omega(k log k). In particular R(1)=q A P and L/R(1)=ell/(A P)=D/(qP).

R is monic reciprocal of degree L-1, all coefficients r_j positive integers, r_0=r_1=r_(L-1)=1 and r_j<=2r_(j-1). To see this, write R=S_(qA)(z) product_i S_(p_i)(z^(q s_i)). The coefficients count tuples x,u_i with 0<=x<qA and 0<=u_i<p_i, weighted sum x+sum_i q s_i u_i=j. All supports fill intervals because each step q s_i<=qA. A representation of j>=1 with x>0 maps to one of j-1 by decreasing x; those with x=0 instead decrease the first positive u_i and put x=q s_i-1. The first map is injective, as is the second since the distinct step is recovered from x+1. Hence multiplicity at most two. It follows that C(z)=1-(1-2z)R(z) is a valid PLRS coefficient polynomial (c_1=1,c_L=2, all c_j>=0); its unique positive principal root is 2. R is squarefree cyclotomic: S_(qA) has only orders dividing qA, whereas each spaced prime factor has orders p_i e with e|q s_i. These sets are disjoint, since p_i>=5 and none divides qA or q s_j (the other prime factor v exceeds every p_i). Each factor is squarefree.

The synthetic sequence will be integral, periodic of period qP, invariant under n -> qP-1-n, and its series B will be proper with (1-z)R B=H a polynomial of degree at most L-1 having nonnegative integer coefficients and H(1)=R(1)-L. Thus RB=H/(1-z) has nondecreasing nonnegative coefficients bounded by R(1)-L, precisely the total and monotonicity of the actual Brown convolution. Additionally B's coefficients will be zero for n<q, as are the true gaps of this PLRS, and lie in [-2,L-1] everywhere. Yet the first negative index is superpolynomial in L.

## Exact mean tuning

For 1<=i<k choose a_i in [4,p_i+3] solving
  2 a_i (P/p_i) = D mod p_i;
choose a_k in [4,p_k+3] solving
  (3 a_k-4)(P/p_k) = D mod p_k.
Both coefficients 2 and 3 are invertible modulo these primes. Put K=sum a_i and N=sum_(1<=i<k) 2 a_i P/p_i + (3a_k-4)P/p_k. Then P/5 divides N-D, and
  U=5(q-K+2)+(N-D)/(P/5)
is an integer. Replacing a_1 by a_1+j p_1 changes U by -5(p_1-2)j=-25j. Choose j in {0,...,5} to make U divisible by 6. Recompute K,N,U after this change and set C=U/3, a nonnegative even integer. In fact for large k, q>=4K and D/P<1; writing T=U/5,
```
T=q-K+2+sum_(i<k) 2a_i/p_i+(3a_k-4)/p_k-D/P,
q-K+1<T<q+2,
C=(5/3)T.
```
The upper bound follows since each penalty mean is less than a_i. Thus q-1<C<=2(q-1) for sufficiently large k. Choose c_r in {0,1,2} for r=0,...,q-1, r != r_*=(q-1)/2, with c_r=c_(q-1-r) and sum C; this is possible by allocating C/2 units across (q-1)/2 pairs, each of capacity two.

## Periodic sequence

At index n=qt+r, for 0<=r<q define
```
b_(qt+r) = c_r * 1[t mod 5 not in {0,4}]        (r != r_*),
b_(qt+r*) = K-2-sum_(i=1)^(k-1) a_i 1[t mod p_i in {0,p_i-1}]
           -a_k 1[t mod p_k=(p_k-1)/2]
           -(a_k-2) 1[t mod p_k in {0,p_k-1}].
```
Everything is integral and invariant under t->P-1-t and reflection of r. At t=0 every value is zero. At t=0 the active penalties sum K-2. At any t each penalty is at most its a_i, and if a maximum is missed its deficit is at least two. Consequently the only negative terms are equal to -2 and occur exactly at the active residue when
```
t = 0 or -1 mod p_i (1<=i<k),  t=(p_k-1)/2 mod p_k.
```
CRT guarantees such t; t cannot be zero. At the first such t, product_(i=1)^(k-1) p_i divides t(t+1), so t>=sqrt(product_(i=1)^(k-1)p_i)-1. This is exp(Omega(k log k)); log L=O(k), so the first negative index q t+r_* grows faster than L^M for every fixed M. The upper bound b<=max(K-2,2)<=L-1 follows from q>=4K.

The sum over a period equals
```
(K-2+C)P - N - 2 C P/5 = qP-D
```
by the choice of C. Hence the mean is exactly 1-L/R(1), strictly between zero and one. The generating functions are sums of geometric rational functions with denominators 1-z^q or 1-z^(qp_i), all simple roots. Each divides (1-z)R because q|qA and s_i is integral, with p_i coprime to q s_i. Thus H=(1-z)RB is integral polynomial of degree <=L-1 (B proper). The reflection identity gives B(1/z)=-zB(z), and R reciprocity implies H(z)=z^(L-1) H(1/z). At z=1, H(1)=R(1) times the mean =R(1)-L.

## Coefficientwise nonnegative forcing, stronger than bounded convolution

Set Q_i=R0/S_(p_i)(w). These quotients are positive-coefficient products (nonnegative, not necessarily every coefficient nonzero):
```
Q_i=S_(A/s_i)(w^(s_i)) S_(s_i)(w^(p_i))
       product_(j!=i) S_(p_j)(w^(s_j)).
```
Indeed S_(p_i)(w^(s_i))/S_(p_i)(w)=S_(s_i)(w^(p_i))/S_(s_i)(w) and S_(s_i) divides S_A with nonnegative quotient. In particular for every i>=1, Q_i contains the dense factor S_5(w) from index 0. For a nonnegative polynomial Q containing a factor S_b(w), b>=2, its coefficients extended by zero satisfy Q_j<=Q_(j-1)+Q_(j+1): each interval of b consecutive indices contributing to j contributes also to at least one adjacent index. This holds even at the support boundaries.

Because (1-z)R=(1-z^q)R0(z^q), coefficients of H on each core residue are those of (1-w)R0(w) times the t-series on that residue. At r!=r_*, this is
  c_r [R0-Q_0(1+w^4)],
nonnegative since R0=Q_0 S_5. At r=r_* it is
```
(K-2)R0 - sum_(1<=i<k) a_i Q_i(1+w^(p_i-1))
         -Q_k[a_k w^m+(a_k-2)(1+w^(p_k-1))],  m=(p_k-1)/2.
```
Each ordinary penalty polynomial is bounded coefficientwise by a_i R0. The special one is bounded by (a_k-2)R0: after subtraction the difference is
```
(a_k-2) sum_(1<=j<=p_k-2,j!=m) w^j Q_k - 2 w^m Q_k.
```
The shifts m-1,m+1 both occur in the sum because p_k>=11, and their coefficients sum to at least those of w^m Q_k by the dense factor observation. Since a_k>=4 the displayed difference is nonnegative. Subtracting these bounds proves H>=0 coefficientwise. Therefore coefficients of RB=H/(1-z) are nondecreasing from zero to R(1)-L, never overshooting; not merely nonnegative on a finite prefix.

## Why this is not a counterexample to PLRS

The actual Brown gaps at root two must satisfy RB_true=(R-S_L)/(1-z). Our constructed r_j=1 for all 0<=j<q and r_j=2 for q<=j<2q, so both true and synthetic gaps vanish at n<q. However some r!=r_* has c_r=2 because C>q-1. At n=q+r, the synthetic H coefficient is 2: R0's degree-one coefficient is 2 and Q_0's is 1. The true H coefficient r_(q+r)-1 is exactly 1. Thus the literal numerator is not satisfied. In particular our result cannot be counted as a negative solution of the unrestricted horizon question.

This rules out a broad relaxation of the polynomial-horizon claim, including attempts that rely solely on positive valid denominators, squarefree actual poles, small exact mean, reciprocal integer numerator, initial zero block and even monotone bounded convolution. A successful general proof must use the exact coefficients of S_L, or a stronger property that excludes this synthetic construction. The result is consistent with the earlier fixed-core polynomial theorem because q grows with k.

## Verification

The accompanying forcing_barrier20.py is an exact integer diagnostic. It computes the tuning congruences and first negative t by enumerating the 2^(k-1) endpoint CRT classes (not scanning the huge full period), and verifies the mass equality. For k=6,...,16 it passed; for k=6,7 it additionally computed all ell=22873,85567 reduced polynomial coefficients and checked positivity of both forcing types and R0's ratio bound by exact integer recurrences. Representative k=16: L=420111841234440823371, first negative index 215057571149623611964478871415. The diagnostic is finite evidence supplementing the all-k proof, not the proof of its asymptotic growth. ForcingBarrier20.lean has five strict standard-only arithmetic gates (special forcing inequality, rare-conjunction sign, divisibility, six-residue tuning and exact mean), locally passed Lean 4.36.0-rc2 with --error=hasSorry and -DwarningAsError=true; not an end-to-end formalization of the cyclotomic construction. Independent review and scoped external priority pending; no original-count change.

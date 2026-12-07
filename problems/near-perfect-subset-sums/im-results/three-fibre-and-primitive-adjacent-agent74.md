# All-size three-fibre obstruction and primitive full-group incidence near the half layer

Agent74, 2026-12-07, supplementary #4021 lane. These are new author-level structural theorems towards Bajnok–Berson–Just Q12, not a whole-original ACCEPT or a count increment. Both assume the specified quotient marginal is balanced; the remaining general balance problem is separate. The first theorem builds on A52/A18 mixed Newton reconstruction and the preceding [strict-sign and prime-budget theorem](shifted-half-binomial-sign-agent74.md), blob 02af47eabdc53cf1351a1a868a1a590cc265f6d6. The second extends the affine full-group incidence technique of A85 [primitive integral incidence](primitive-integral-incidence-agent85.md) from regular central cyclic marginals to balanced odd abelian quotients, with a different scalar and unrestricted half-fibre selections.

## 1. Three indices in each quotient fibre: all-size exclusion

**Theorem A.** A perfect exact-r basis of size m=2r+delta, r>=2, delta>0, cannot have a balanced quotient H of order t>1 with m=3t and delta smaller than the least prime divisor of t. No restriction on the Sylow types of H or on the size of t is needed. In particular three-fibre balance is impossible at every adjacent-half size.

If t were even, m would be even and delta would be positive even, contradicting delta<2. Thus t,m,delta are odd, t>=3. For each divisor h>1 of t, put c=m/h (odd, >=3), b=(c-1)/2. Write

    mu_k=sum_{l=0}^b (-1)^l binom(c,l)(r-h*l)^(k-1).

The normalization identity of the preceding theorem gives, with signed normalized weights of total one, E(l)=c/2 and E(l(l-1))=c(c-1)(c-3)/(4(c-2)). Therefore E(l^2)-E(l)^2=-c/(4(c-2)). Since r-hc/2=-delta/2,

    mu_1=(-1)^b binom(c-1,b),
    2 mu_2=-delta mu_1,
    4(c-2) mu_3=[(c-2)delta^2-c h^2] mu_1.

The only potentially forbidden primes p>m/2 are those dividing the positive integer
R_h=c h^2-(c-2)delta^2, which satisfies 0<R_h<c h^2=m h because 0<delta<h and c>=3. For each proper h<t, the odd integer t/h is >=3, so h<=m/9 and R_h<m^2/9<(m/2)^2. This excludes at most one prime p>m/2. For h=t we have R_t<m^2/3<(m/2)^3, hence at most two such primes. The union across all h>1 has size at most tau(t), counting positive divisors.

We seek a prime in

    I=(max((m+delta)/2,(m+3)/2,6),m)

outside these forbidden primes. Such a p satisfies p>m-r, so v_p(binom(m,r))=1. Put j=m-p. The mixed coefficients mu_1,mu_2,mu_3 are units modulo p for every h, since c,delta<p and R_h is a unit. The ordinary coefficients needed in the Newton method are just

    lambda_(j+1)=j!,
    lambda_(j+2)=j! (j+1)(p-delta)/2,

both nonzero modulo p. This uses the consecutive-node divided difference identity and sum of nodes (j+1)(r-j/2)=(j+1)(p-delta)/2. Also j<r, j+2<p-1. Thus the mixed and ordinary Newton reconstruction in [the preceding proof, section 3](shifted-half-binomial-sign-agent74.md#3-explicit-forbidden-prime-budget) gives a contradiction as soon as the desired prime exists.

### Explicit large-size range

Since delta<t=m/3, the interval I contains all primes in (2m/3,m). The external input is Rosser–Schoenfeld, *Approximate formulas for some functions of prime numbers*, Illinois J. Math. 6 (1962), 64–94, DOI 10.1215/ijm/1255631807, printed p.69, Corollary 1, (3.5)–(3.6), [original page image inspected 2026-12-07](https://denisevellachemla.eu/Rosser-Schoenfeld-1962.pdf#page=6):

    pi(x)>x/log(x) for x>=17,
    pi(x)<1.25506 x/log(x) for x>1.

For m>=2^14, log m>9, log(3/2)<1/2, hence log(2m/3)>(17/18)log m. As m is composite, the number of primes in (2m/3,m) is exactly pi(m)-pi(2m/3), and is greater than

    [1-(157/125)(2/3)(18/17)] m/log m > m/(10 log m).

The elementary inequality tau(t)<=2 sqrt(t)<(6/5)sqrt(m) follows by pairing divisors and sqrt(3)>5/3. The function sqrt(m)/log m increases for log m>2; at m=2^14 we have log m<14*(7/10) and sqrt(m)=128, so sqrt(m)/(10 log m)>6/5. (The log(2) bounds 2/3<log(2)<7/10 follow e.g. from the atanh series and the exponential series.) Thus the prime count exceeds the entire forbidden budget.

### Exact finite complement

For 9<=m<2^14, enumerate m=9,15,..., all positive odd delta below the least prime divisor of t=m/3, and all divisors h>1 of t. The standalone exact [Python certificate](../sims/three_fibre74.py) sieves primes by Eratosthenes and uses trial divisors through sqrt(t), paired with their complementary divisors, to enumerate the complete domain. It checks the largest prime in I and, if forbidden, descends until all R_h are units. All **918012** parameter pairs pass; exactly 100 rejected first-prime witnesses, maximum two attempts. It additionally checks 3610 literal alternating-sum identities at c,h odd up to 39. There is no floating-point comparison or probable-prime assumption. The independent small finite screen in [Lean](../sims/ThreeFibre74.lean) checks m=9,...,255 using literal primality by trial division and all divisors, and proves the unbounded resonance positivity/upper bound and cross-multiplied analytic constants. All seven declarations kernel PASS, with axiom reports at most propext, Classical.choice, Quot.sound; no sorry or compiler-backed axiom. The larger finite complement is exact Python, and the analytic and Newton arguments are not claimed fully formalized. This proves Theorem A.

## 2. Primitive full-group incidence for any odd abelian quotient

Suppose now m=D t is odd, with an already balanced quotient pi:G->H, |H|=t>1, and odd delta=m-2r satisfying 1<=delta<=D and delta smaller than the least prime divisor of t. As usual perfectness implies gcd(r,t)=1, because otherwise the balanced generating product at a character of prime order dividing both r and t has a nonzero r-th coefficient.

Let e=exp(H), K=ker(pi), X_x=sum of the D actual indexed elements projecting to x. The following holds without assuming the quotient splits. For each y, let M(y,x) be the number of r-index subsets with quotient sum y containing a specified index of fibre x; this is independent of which index was specified. Because projected multiplicities are equal, translating all indexed labels by -x gives a bijection of projected configurations, so M(y,x)=f(y-rx), with f=M(.,0). In G the full incidence identity is

    sum_x M(y,x) X_x = theta(y)+C,
    theta(y)=|K| g_y, C=sum_{k in K} k,

where g_y is any lift of y. Indeed the r-sums above y run once over g_y+K; theta is a well-defined homomorphism since |K| annihilates K.

For any character chi of H of order h>1, let c=m/h, b=(c-1)/2. The character transform of f is

    sum_y f(y) chi(y) = [z^(r-1)] (1+z^h)^c/(1+z)
                      = (-1)^(r-1+b) binom(c-1,b) = L_h.

The degree is r-1 because the specified zero-fibre index was deleted and included; the remaining labels have the displayed generating product. The alternating partial sum is valid since delta+2<=h and c,h are odd, so floor((r-1)/h)=b.

Call an integer function w on H primitive of exponent e if its Fourier support is contained in the characters of exact order e. In particular its sum is zero. Define the integer row v(y)=w(r^(-1)y). Fourier expansion of w and the preceding transform, which is constant on characters of a given order, give the exact integer identity

    sum_y v(y) M(y,x)
      = sum_z w(x+r^(-1)z) f(z) = L_e w(x).

Here r^(-1) is any inverse multiplication operator on H. Applying this row to the full group incidence gives

    L_e sum_x w(x) X_x = theta(r sum_x w(x)x).       (1)

No denominators have been introduced into G; Fourier expansion proves equality of ordinary integer row entries. In particular the left side vanishes whenever the signed quotient sum of w is zero. This removes any assumption of a split prime-to-quotient kernel or a scalar unit at a selected prime.

## 3. Packing by primitive signatures

Write the prime-power primary decomposition H=prod_p H_p, e=prod_p p^(a_p), and put U_p=p^(a_p-1) H_p, u_p=|U_p|>=p. A character not of exact order e is trivial on at least one U_p. Hence if w has zero sum on every coset of every U_p (inside H, holding other coordinates fixed), it is primitive: summing against any character trivial on U_p gives zero. This sufficient condition is all that is needed.

For a selection T of exactly (t-1)/2 distinct quotient labels avoiding 0, define its signature to consist of the counts in every coset of each U_p and its sum in H. If T,T' have the same signature, w=1_T-1_T' satisfies (1) with zero right side. Build actual r-index subsets by taking all D elements in each selected fibre and the same fixed (D-delta)/2 elements of fibre zero. The number of indices is D(t-1)/2+(D-delta)/2=r. Distinct selections produce distinct actual r-subsets. Their sums all lie in one coset of G[L_e], by (1). By perfectness, **every signature class has cardinality at most |G[L_e]|**.

A quantitative lower bound follows constructively. For each p, pair all but one element of each U_p-coset in H_p, leaving 0 unpaired in its own coset. Form all Cartesian products of one pair in each primary factor; these are Q disjoint binary boxes, where

    Q=prod_{p|e} (|H_p|/u_p) (u_p-1)/2
     =t prod_{p|e} (u_p-1)/(2u_p).

Let k be the number of prime factors of e. Choose the even- or odd-parity half of each box independently, and take a fixed (t-1-2^k Q)/2-element filler outside the boxes avoiding 0. This is feasible because the boxes cover an even number of labels and exclude 0. Each selection has size (t-1)/2, and the difference of the two box halves is an alternating checkerboard; its sums on every U_p-coset vanish by toggling the corresponding bit. For k>=2 its signed quotient sum also vanishes, coordinatewise, since summing signs in another coordinate cancels. All 2^Q selections therefore have identical signatures. For k=1 their sums differ only by elements of U_p, so pigeonhole gives a class of size at least ceil(2^Q/u_p).

For k=1 a stronger construction is available. Put u=|U_p|, s=t/u, both odd. Choose (u-1)/2 labels in the zero coset excluding 0; in half of the s-1 other cosets choose (u+1)/2 labels, in the other half (u-1)/2. The total is (t-1)/2. Their fixed coset counts and at most u distinct sums give a class of size at least

    ceil[binom(u-1,(u-1)/2) binom(u,(u-1)/2)^(s-1)/u].

All inequalities apply for arbitrary abelian H, not just cyclic H. For use without knowing G's structure, Legendre's valuation formula gives p^v_p(N)<=m (each floor difference is 0 or 1), hence

    |G[L_e]| <= prod_{p | L_e} p^v_p(N) <= m^omega(|L_e|).

One may instead use the exact Sylow types when known. Thus any displayed packing lower bound exceeding this torsion upper bound is an exact impossibility criterion. This is independent of finding any auxiliary prime p>m/2.

### Consequences

* If H is cyclic, D=1, delta=1, then L_e has absolute value one. For t>=5 the packing bound exceeds one: if t has >=2 primes then Q>=2; for t=p^a with p>=5 use binom(p-1,(p-1)/2)>p, and for p=3,a>=2 the stronger prime-power bound is 2*3^(3^(a-1)-1)/3>1. Thus the full cyclic transversal is impossible by integral collisions alone. A52 already excludes full transversal quotients at all radii using a different approach, and retains priority for that stronger statement.
* If H is cyclic and D=3, then |L_e|=2. When G has odd order, the same packing proves immediate impossibility for every t>=5 and admissible delta. Theorem A also handles all noncyclic H, even orders and the small t case.
* For cyclic H of order t, Q=t prod_{p|t}(p-1)/(2p)=phi(t)/2^omega(t)=t^(1-o(1)); this follows from elementary divisor estimates or from separating the finitely many small primes. With fixed D and arbitrary t, |L_e|=binom(D-1,(D-1)/2) is fixed, so the exponential packing excludes all sufficiently large t. More generally the explicit criterion can work even when D grows with t; for large exponent e the scalar depends on m/e, not on all of m.

The [exact independent integer DP diagnostic](../sims/primitive_adjacent74.py) constructs deleted-index r-1 incidence rows and evaluates translated checkerboards across 38 cyclic and noncyclic abelian group/fibre/gap cases, checking 23334 exact integer row entries and all multi-primary signed quotient sums. All pass. The unbounded Fourier and full-group incidence argument is the proof; these finite checks are not a claim of kernel formalization of arbitrary abelian groups.

## 4. Further implications and limitations

These theorems genuinely strengthen the balanced-quotient branch: the three-fibre case is completely excluded for all allowed gaps, and primitive incidence obtains collisions in G itself without prime selection. They do not prove existence of a balanced quotient of these sizes for all adjacent m, nor give an unconditional resolution of Q12. The earlier global-radius HOLD is unchanged. Current possible alternative repairs are A25's pinned explicit-cutoff-adjacent theorem and A19's independent reconstruction, not the invalid universal Catalan-unit or unique-involution arguments.

# Bounded-quotient Hensel theorem and unbounded-rank local exclusions

Agent 72, 2026-12-10, Issue #4276. Author-level analytic and exact computational partial result. Independent mathematical review and external priority not completed; no original-problem count. This uses the oriented centered scalar and valuation from [A22](elementary-primary-complement-agent22.md), original blob `67f19498b18c02c2c4643530255d9c02a123cce2`, and the [p<=100000 all-rank modular cover](elementary-central-all-rank-modular-agent22.md), blob `e456899caeefea10b069fb25bcb057fc17379b64`, only for the finite certificates. It complements the [affine norm](normalized-affine-norm-agent72.md) and [unrestricted scalar gap](general-scalar-gap-agent72.md): no large prime divisor of p-1 or large factor of m±1 is assumed.

## 1. Statements

Let p,d be distinct odd primes, R>=3, h=R-1, m=d*p^h, 2<=u<=p-2, 1<=l<m, d|l, and suppose the A22 centered scalar holds:
```
u(u-1)(m-1)(m-2)=(p-1)l((p+2u)m-4u-2pl).
```
By A22 the orientation has v_d(u)>=v_d(p-1)+2 and p-1|u(u-1)(d-1)(d-2). Write A=u(u-1)/(p-1)=a/c in lowest positive terms. Then c|(d-1)(d-2), d^2|a and d^2|u. Put a=d^2*a0, u=d^2*z, beta=a0/c. The quotient parameter a0 is a positive integer coprime to c.

**Finite-prime theorem:** for any fixed d,c,a0,R satisfying these conditions there is an explicit computable finite upper bound on z, hence p, using one polynomial Hensel lift in Q[z] and two polynomial root bounds. In particular for fixed R and a0 bounded, the residual prime set is finite for each d,c; no assumption on the factorization of p-1. (A bound on a0 alone does not bound d.) This is stronger algorithmically than a generic Laurent square-gap bound, because the polynomial root is selected by the actual p-adic branch, not merely approximated by a real square root.

**Exact unbounded-prime exclusions:** with the A22 small-prime cover, the following entire families have no centered root:

- d=3, a0=1: all c=1,2 and ranks 3--7. All a0<=10 and permissible c are excluded at R=3. Additional rows below.
- d=5 or 7, a0=1: every permissible c and ranks 3--5. At R=6 additionally d=5, c=3,4,6,12; d=7, c=10,15,30.
- d=11 or 13, a0=1: every permissible c and ranks 3--4.

**Unbounded rank and deletion-prime theorem:** put K=16*a0/c mod d. Let H be the subgroup of F_d^* consisting of (2R-1)-st powers. If 1-Ky is a nonzero nonsquare for every y in H, then no centered root exists, for any p. In particular if d=3 mod 4 and R=(d+1)/4 mod (d-1)/2, H={1,-1}; the criterion is that both 1-K and 1+K are nonsquares. Precisely (d-1+2 chi_d(2))/4 residues K satisfy this, at least (d-3)/4. Thus for every such d>=7 this eliminates nonempty residue classes of the quotient at infinitely many ranks, without any bound on p,u or a0. The d=3 mod-nine refinement below also gives infinite rank classes.

## 2. Polynomial Hensel reduction

The quotient definition gives
```
T(z)=p=1+(c/a0)*z*(d^2*z-1).
m=d*T(z)^(R-1).
E=u(p-u)/(p-1)=u-A=d^2*(z-beta).
```
Set w=pl+u, U=4w-m(p+2u). By the exact discriminant identity in the unrestricted note,
```
(U/d)^2=P(z):=T(z)^(2R)+4(z-beta)*(m-2)*((T(z)+1)*m-2).
U/d=4d*z mod p.
```
Both sides are rational-polynomial expressions with denominators supported on primes dividing 2*d*c*a0. In particular
```
z-beta=d^2*z^2-beta*T(z),
P=16*d^2*z^2 mod T.
```
Begin S_1=4d*z. In the ring Z[1/(2*d*c*a0)][z], the leading coefficient of T is a unit. Also 2*S_1=8d*z is a unit modulo T, with inverse -(d^2*z-1)/(8d*beta). For k=1,...,R-1 recursively set
```
q_k=(P-S_k^2)/T^k,
r_k=(q_k*(2*S_1)^(-1)) mod T     (remainder of degree <2),
S_(k+1)=S_k+T^k*r_k.
```
The square expansion gives P-S_(k+1)^2 divisible by T^(k+1), inductively; S_k=S_1 mod T. The final S=S_R has degree <2R and P-S^2 divisible by T^R. All polynomial divisions and inversions remain in the stated localization. The implementation uses exact QQ polynomial division, checks each zero remainder and the final identity.

For an actual prime p not dividing 2*d*c*a0, these are legitimate congruences after evaluating the integer z. Since the scalar has U/d=4d*z mod p and p does not divide u, the branch is a p-unit. Factoring the square difference shows U/d=S(z) mod p^R. Let M be the least common positive denominator of the coefficients of S. Consequently there is an integer j such that
```
M*(U/d)=M*S(z)+j*p^R.
```
This is an exact integer quotient, not an asymptotic approximation.

Let lambda=c*(d^2-1)/a0>0 and C=sum of absolute coefficients of S. For integer z>=1, p>=lambda*z^2 and |S(z)|/p^R<=C/(lambda^R*z). Also z-beta>0 at an admissible profile. By rationalizing the positive discriminant difference,
```
0 < |U/d|/p^R-1
  < 2*(z-beta)*d^2*(p+1)/p^2
  < 4*d^2/(lambda*z).
```
If sigma=sign(U), then
```
|j-sigma*M| < L/z,
L=M*(C/lambda^R+4*d^2/lambda).
```
Thus z>L forces j=sigma*M and P(z)=(sigma*T(z)^R+S(z))^2. The two polynomial equations reduce exactly to
```
G_sigma=(P-(sigma*T^R+S)^2)/T^R=0.
```
Neither is identically zero: at z=0, T=1, m=d, and P(0)=1-8*beta*(d-2)*(d-1)<=-7<0 since a0>=1 and c<=(d-1)(d-2). A square of a rational polynomial cannot have that value. If G_sigma is constant it has no roots; otherwise its Cauchy root bound is 1+max(abs(nonleading coefficient/leading coefficient)). This bound follows immediately from the geometric series for |z| greater than that value. Define B as the maximum of a0, floor(L), and the ceilings of these two root bounds. Any z>B is impossible. Indeed p>=d^2+2, and individually p>d, p>c and p>2, so the only denominator exception is p|a0; then p<=a0 and lambda*z^2<=a0 implies z<=a0. This proves finite-prime reduction in all cases.

## 3. Exact certificate

[quotient_hensel_cover72.py](../sims/quotient_hensel_cover72.py) uses the explicit B above, no empirical truncation. For every completed row it either proves a uniform modular obstruction or scans every integer 1<=z<=B with p(z)>100000. The omitted smaller primes are covered by A22. For each q in the displayed fixed moduli coprime to a0*c, it excludes only p=0 mod a prime divisor of q (valid because p>100000>all moduli), or P(z) not a square modulo q. The bytearray sieve is exact. Every remaining z is tested for p integral, p odd, admissible u and then for exact square P using Python integer isqrt on its numerator divided by c. There is no probabilistic primality test and the retained p may even be composite, a safe superset. A row skipped because the rigorous bound exceeds --cap is explicitly not certified, unless a single modulus excludes every residue. Reproduce completed batches:

```
python quotient_hensel_cover72.py --d 3 --a0 1 2 3 4 5 6 7 8 9 10 --rmax 7 --cap 300000000
python quotient_hensel_cover72.py --d 5 7 --a0 1 --rmax 6 --cap 300000000
python quotient_hensel_cover72.py --d 11 13 --a0 1 --rmax 4 --cap 300000000
```

| Batch | Completed (d,c,a0,R) | Uniform modular rows | Retained z after modular sieve | Exact discriminant tests | Largest scanned B | Square survivors |
|---|---:|---:|---:|---:|---:|---:|
| d=3, a0<=10 | 35 | 8 | 16 | 6 | 250565943 | 0 |
| d=5,7, a0=1 | 49 | 3 | 227 | 227 | 295540569 | 0 |
| d=11,13, a0=1 | 48 | 3 | 11 | 11 | 8973376 | 0 |
| Total | 132 | 14 | 254 | 244 | | 0 |

All d=3 rows (rank sets beyond R=3, also specifying the a0=1 full ranges):
- c=1: a0=1 ranks 3--7; a0=2,5 ranks 3--5; a0=3,4 ranks 3--4; a0=7,8,10 ranks 3,5; a0=6,9 rank 3.
- c=2: a0=1 ranks 3--7; a0=3 ranks 3--4; a0=5 ranks 3--5; a0=7,9 rank 3.
The exact d=5,7,11,13 rows are as in Section 1. For example d=3,c=1,a0=1,R=3 gives M=54, B=401, and the two G root bounds at most 8, in contrast to the generic real-square-part bound on the order of 10^8. This improvement is not a higher prime cutoff: it is a bounded-quotient complete unbounded-prime statement.

## 4. General local criterion and infinitely many ranks

Because c*z-a0+a0*p=c*d^2*z^2, we have z-beta=-beta*p mod d^2, whether or not d divides a0. The exact normalized discriminant then gives
```
(U/d)^2 = p^(2R)-16*beta*p+8*d*beta*(p+2)*p^R mod d^2.   (1)
```
Modulo d, divide by the nonzero square p^(2R), obtaining the necessary quadratic-residue condition
```
1-K*p^(1-2R) is a square in F_d (including zero), K=16*beta mod d.
```
The image of p^(1-2R) is H. Thus the claimed all-p criterion follows. For d=3 mod4 and 2R-1=(d-1)/2 mod(d-1), H={1,-1}. Equivalently R=(d+1)/4 mod(d-1)/2. To count the excluded K, let chi be the quadratic character with chi(0)=0. Over K!=+/-1, the indicator of both nonsquares is (1-chi(1-K))(1-chi(1+K))/4. Each individual character sums to -chi(2) on this domain. The product sum is -chi(-1): the identity sum_x chi(x^2-1)=-1 follows by counting y^2=x^2-1, since (x-y)(x+y)=1 has d-1 solutions. Summing gives (d-2+2chi(2)-chi(-1))/4=(d-1+2chi(2))/4. This is positive for d>=7, and all such residue classes of a0/c (16 invertible) are valid exclusions. No restriction on a0 size is needed.

For d=3 use (1) modulo 9. Squares are {0,1,4,7}; units {1,2,4,5,7,8} have period 6 under powering. The exact excluded R residues mod 6 for beta mod 9 are:
```
beta: 0  1    2  3  4  5    6  7    8
R:    -  2,5  5  -  -  2,5  -  2,5  2
```
For example a0=1,c=1 or 2 gives beta=1 or 5, so every R=2 mod3 is excluded for all p. This is independent of the finite certificate. The table covers all possible p units mod9, not merely primes of a bounded size. [QuotientHensel72.lean](../sims/QuotientHensel72.lean) kernel-checks the polynomial quotient relation, normalized mod-d^2 identity, Hensel lift identity, inverse seed identity and complete mod9 finite table, square residues and unit period (7 named checks; last 3 axiom-free, others only standard axioms).

## Scope

All results are for the necessary centered equation under the A22 oriented hypotheses. The all-rank modular statements do not prove a global exclusion at every rank. The bounded-quotient theorem provides a new finite-prime reduction for each fixed profile, but large unbounded a0,c,d,R, and skipped rows remain open. No external novelty or full original solution is asserted.

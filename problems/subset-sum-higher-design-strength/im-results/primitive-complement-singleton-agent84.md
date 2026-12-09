# Primitive complement targets: crossing the exponent threshold

Agent 84 — 2026-12-09 — #4276. Author-level companion, independent review and external novelty assessment pending.

## Theorem

Let d and p be distinct odd primes, let H be a finite abelian p-group of exponent E=p^A with A>=2, and put G=C_d x H. Delete (0,0) and (1,0) and prescribe sum (X,z), where z has order E. For every reduced size

  2 <= k <= (|G|-3)/2,  k < dE,

the singleton incidences of the fixed-sum k-subsets of the remaining points are nonconstant.

In particular, for a cyclic complement H=C_(p^A), this excludes **every nontrivial size** and every target with primitive complement coordinate. The proof also covers noncyclic H below the first mixed-order character threshold dE. No assumption of block-family nonemptiness is needed. The theorem does not cover nonprimitive complement targets above E, the case d=p, or arbitrary larger sizes when H is noncyclic. It is not a new counted original problem.

The k<E band is already covered by the [maximal-complement sparse theorem](maximal-complement-singleton-agent84.md), exact blob 2db5cff65e9e4d82eb4159873be1ad3f830c3cee. We give the new k>=E argument below.

## 1. Exact signed binomial lift equation

Write |H|=ME, so M is a power of p and N=dM. Choose a character gamma of H of order E with gamma(z) primitive of order E; this exists since z has maximal order, so its coordinate in some maximal cyclic direct factor is a unit. Set zeta=gamma(-z), also primitive.

As in the maximal-complement filter, extend singleton incidence R(y,v) formally by forcing (y,v) in the character generating product with two deletions. Sum over v weighted by conjugate(gamma(v)). If the forced exponent is i, the H-character beta must satisfy beta^i=gamma, so p does not divide i and beta=gamma^(i^-1 mod E). For a nontrivial C_d-character the full product is (1+t^(dE))^M, since d and p are distinct. Its positive-degree terms vanish because k<dE. For the trivial C_d-character the full product is (1+t^E)^N; its positive terms must now be included.

Put

  T_i(y)=# {u in [0,k-i] : i*y+u=X mod d},  L_i=k-i+1.

Orthogonality over all C_d-characters for the constant product term, and the trivial character for each positive term, give

  (-1)^(k-1) d sum_v R(y,v) conjugate(gamma(v))
    = d sum_(i<=k, p not divides i) T_i(y) zeta^(i^-1)
      + sum_(j>=1, jE<=k) (-1)^j binom(N,j)
          sum_(i<=k-jE, p not divides i) (k-jE-i+1) zeta^(i^-1).

The j-sign is (-1)^j because E is odd. Group by unit residues c mod E, with representatives 1<=c<E. Shifting i by jE in the second sum preserves its phase and turns the length into L_i. If I_c={c+qE <= k : q>=0}, then the coefficient of zeta^(c^-1) is

  F_c(y)=d sum_(i in I_c) T_i(y)
          + sum_(q>=0, c+qE<=k) (b_q-1) L_(c+qE),       (1)

  b_q=sum_(j=0)^q (-1)^j binom(N,j)
      =(-1)^q binom(N-1,q).

Uniformity implies the weighted sum is zero for each y outside {0,1}. Let h=E/p. The prime-power cyclotomic polynomial Phi_E(X)=sum_(j=0)^(p-1) X^(jh) implies equality of the coefficients in every lift fiber mod h (polynomial degree <E, quotient by Phi_E degree <h). Inversion preserves these fibers. Hence

  F_c(y)=F_c'(y) whenever c,c' are units, c=c' mod h,
                     y not in {0,1}.                    (2)

This is the necessary condition we will contradict.

## 2. Two quantitative identities

Write k=lE+r, 0<=r<E. The progression size n_c=|I_c| is l+1 if c<=r, otherwise l. Here l>=1. For two lifts c<c' with equal n=n_c=n_c', let g=c'-c. Their lengths differ by g in each matched pair. Define

  B_n=sum_(q=0)^(n-1) b_q=(-1)^(n-1) binom(N-2,n-1),
  C=|B_n|.

All lengths are positive and T_i(y) counts one residue class among L_i consecutive integers. Thus |d*T_i(y)-L_i|<=d-1. From (1)-(2), writing F_c as sum of b_q L_i plus these bounded errors, we obtain the pointwise inequality

  g C <= 2 n (d-1).                                     (P)

For a stronger inequality in small n, suppose also that the two progressions contain the same number z_c of indices divisible by d. Let M_c=sum_(y outside {0,1}) sum_(i in I_c) T_i(y). For d not dividing i, sum_y T_i=L_i. For d dividing i, sum_y T_i=L_i+Delta, where Delta depends only on X and k mod d, since L_i=k-i+1. Therefore the difference of the all-y sums for the two progressions is exactly n g. At y=0 each matched difference counts residues X in the length-g interval removed from [0,k-i], and at y=1 it counts residues X in the length-g interval removed from [i,k]. Let E_0,E_1 be the sums of those differences over the n pairs. Each count differs from g/d by strictly less than 1. We get M_c-M_c'=ng-E_0-E_1. Sum (2) over the d-2 undeleted values of y:

  0=d(ng-E_0-E_1)+(d-2)g(B_n-n),
  (d-2)g B_n=d(E_0+E_1)-2ng.

It follows that

  (d-2) g C < 2dn.                                      (Q)

If n=1, an even simpler argument is available whenever z_c=z_c': (1) has b_0=1, so equality requires M_c=M_c'. Yet

  M_c-M_c' >= g-2ceil(g/d)>0                             (R)

for d>=3 and g a positive multiple of the odd number h>=3. The last inequality follows from g>=3 and g not equal to 4, using d>=3. This is the interval lemma from the sparse theorem.

If p>=5, in any lift fiber there are p candidates, n_c takes at most two values, and z_c takes at most two consecutive values. Indeed E is a unit mod d, so a progression of size n_c contains either floor(n_c/d) or ceil(n_c/d) multiples of d, and n_c differs by at most one. Hence there are at most four pairs (n_c,z_c) and some two lifts have both equal.

For future use note the bounds:

* M=1 (cyclic H): n<= (d+1)/2 by the reduced-size bound.
* M>1: M>=p>=3, N>=3d, and n<=d by k<dE.
* For n>=2, C=binom(N-2,n-1)>=N-2 in these ranges. If M>1 then C/n >= (N-2)/2: successive ratios of binom(N-2,n-1)/n are (N-1-n)/(n+1), at least 1 through the relevant n<=d-1, and the value at n=2 is (N-2)/2.
* For M=1,d>=5,n>=2, C/n >= (d-2)/3. This is immediate for n=2; for n>=3, C>=binom(d-2,2) (including d=5,n=3), and (d-3)/2 >= (d+1)/6 >= n/3.

## 3. Exclusion for p>=5

First d>=5. Take equal n,z_c by the pigeonhole argument. Then g>=h>=5. For n=1, (R) suffices (or (Q), since 5(d-2)>=2d).

For n>=2 and M=1, the necessary inequality (Q) contradicts

  (d-2)g C >= 5(d-2)^2 >= d(d+1) >= 2dn

for d>=5. For M>1 the same inequality contradicts

  (d-2)g C >= 5(d-2)(3d-2) >= 2d^2 >= 2dn.

Now d=3, so there is just one undeleted y in C_d, namely y=2. If n=1, no equal-multiple-count hypothesis is needed: the two lengths differ by g>=5, and floor((L+g)/3)>ceil(L/3) for every positive integer L. Therefore their T counts differ, contradicting (2).

If M>1, we can take any two lifts with equal n (there are at least five lifts and two possible sizes). When n>=2, C/n >= (N-2)/2, N>=3d, and g>=5 imply gC>2n(d-1), contradicting (P).

If M=1 then l=1 and n is 1 or 2. If at least two lifts have n=1 we are done. Otherwise at least p-1>=4 lifts have n=2, so choose two separated by at least 2h>=10. For d=3,n=2 we have C=binom(1,1)=1, and (P) would give g<=8, impossible.

## 4. Exclusion for p=3

Here d>=5 and h=3^(A-1). We first handle M>1, or A>=3. For n>=2 and M>1, the binomial ratio C/n >= (N-2)/2 yields gC >= 3n(N-2)/2 > 2n(d-1), contradicting (P). If M=1 and A>=3, then g>=9, so C/n >= (d-2)/3 yields gC >= 3n(d-2)>2n(d-1), again impossible.

Consequently any two same-size lifts with n>=2 contradict (2). If l>=2, a lift fiber of three elements has at least two of equal size, so we are done. If l=1 and r>=h+1, the lifts 1 and 1+h both have n=2, again done. It remains l=1 and r<=h. In any fiber c,c+h,c+2h with 1<=c<h and 3 not dividing c, the last two have n=1. We can choose them both not divisible by d:

* h>=9: choose c from 1,2,4, which are distinct mod d; at most two residues are forbidden by c+h=0 or c+2h=0 mod d.
* h=3 (this case only M>1 remains): use c=1 or 2, giving pairs {4,7} and {5,8}. For an odd prime d>=5 at most one of these pairs has a multiple of d.

Then z_c=z_c'=0, and (R) gives the contradiction.

### Residual exponent E=9 with cyclic complement

Now M=1,A=2,p=3, with d>=5. For d>=11 and n>=3 in the reduced range, we have

  C/n >= (d-2)(d-3)/6.

To verify this, the ratio at n=3 is the right side. Write d=2m+1, m>=5. The successive ratios (d-1-n)/(n+1) are at least 1 for n<=m-1, and the last ratio at n=m is m/(m+1). The gain from n=3 to 4 is (d-4)/4>=7/4 and the last ratio is >=5/6; thus the final value at n=m+1 is no smaller than the value at n=3. This proves the bound for all 3<=n<=(d+1)/2.

Since g>=3 and d>=11, it yields gC >= n(d-2)(d-3)/2 > 2n(d-1), contrary to (P). Thus same-size n>=3 pairs are impossible. Also, for n=2 with equal z_c, (Q) is impossible because 3(d-2)^2>=4d for d>=7.

The two lift fibers are {1,4,7} and {2,5,8}. If l>=3, choose a same-size pair (n>=3), done. If l=2 and r>=4, use 1,4 with n=3. If l=2 and r<=3, use a pair of n=2 from either {4,7} or {5,8}. Their actual progression indices are respectively {4,13,7,16} and {5,14,8,17}. Among primes d>=11, the only possible divisors of entries in the first set are 13, and in the second set 17. Thus at least one pair has both z_c zero, done by (Q).

If l=1 and r<=3, use {4,7} of size 1, neither divisible by d>=11, and (R). If l=1 and r>=4, use the pair {1,4} of size 2, actual indices {1,10,4,13}. Only d=13 can prevent equality of z_c. For d=13 and r>=5, use {2,5} of size 2, actual indices {2,11,5,14}, none divisible by 13. For d=13,r=4 use {5,8} of size 1 and (R). All d>=11 are exhausted.

Only d=5,7 and E=9,M=1 remain. The exact finite check is included as kernel-evaluated Lean declarations in [PrimitiveComplement84.lean](../sims/PrimitiveComplement84.lean). It evaluates (1) for every k from 9 to (9d-3)/2, every X mod d, y=2,...,d-1, and both lift fibers. Each of the 65 profiles for d=5 and 154 for d=7 violates (2) at some y and some lift. The two declarations use ordinary decide, not native_decide or any custom axiom.

This finishes the theorem.

## 5. Evidence and limits

The argument is analytic except for the two explicitly bounded order profiles (45 and 63), both kernel-checked. The accompanying Lean module compiles with Lean 4.36.0-rc2: nine declarations (seven uniform scalar-margin inequalities and two complete finite residual checks), only standard axioms propext, Classical.choice and Quot.sound, no sorry or custom axioms. The character-theoretic and binomial-ratio steps above are not formalized.

For cyclic H the result gives an entire new class of arbitrary composite orders d*p^A, A>=2, at every nontrivial size, with a prime-order deletion direction and maximal-order complement target. For a noncyclic complement the band stops strictly below dE. The next genuine obstruction is the phase order D< E (the signed binomial prefix must then be grouped in blocks of E/D), together with larger mixed-order character contributions. The manuscript makes no all-target or all-composite classification claim, and no new original count.

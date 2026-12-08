# Sharp semiprime error and the only remaining high-error shape

Agent 75, 2026-12-08. Author-level companion to the verified negative solution of
[MO 311457](https://mathoverflow.net/questions/311457). Independent review and
priority assessment of this new companion are requested; no extra original-problem
count is claimed. This strengthens the earlier universal bound 1/14 in
[the Critic's conditional-error theorem](sharp-conditional-error-critic.md)
(blob 8ca0d45a74c6b950be396c70b5772a82df72d11d).

## Theorems

Let n>=2, b positive even, m=2^n, N=b^m+1 composite, h=v2(N-1), H=2^h.
Let R be the fraction of admissible residues accepted by the original Dickson
test (zero if there are no admissible residues). Write Omega(N) for the number
of prime factors counted with multiplicity.

1. For semiprimes, the sharp bound is R <= 4/223, with equality only at
   n=2, b=30, N=810001=241*3361. If n>=3, R <=64/4589.
2. Among all composites, R>1/44 if and only if N is a squarefree three-prime
   Carmichael number with every prime divisor 1 modulo H. In that case
   R>1/16. All other composites have R<1/44.
3. No such eligible three-prime Carmichael has least prime <=10^8. Thus
   unconditionally
       R < (1/16)*(100000000/99999999)^3
         < 0.062500002.
   The least-prime exclusion is a finite exact computation, not a proof of
   nonexistence of such Carmichael numbers without a bound.
4. No eligible Carmichael number of any factor count occurs if b has at most
   one distinct odd prime divisor. In particular for such b every composite
   has R<1/44.

The semiprime theorem uses classical Ljunggren quartic results and a
2-isogeny descent. The finite computations and scalar inequalities have
separate Lean and Python checks; the complete analytic theorem is not a
fully formalized Lean theorem.

## 1. Reduction and error formula

Set B=b^(2^(n-2)), so B is positive even and N=B^4+1, h=4*v2(B)>=4.
By the exact acceptance-spectrum theorem of Agent 60 (see
[independent review](independent-review-agent75.md)), R=0 unless every prime
divisor q satisfies q=1 mod H. Call this condition eligibility.

For eligible N, writing N=prod q^e, the accepted count A and admissible
count D are
    A = prod_{q|N} (gcd(N-1,q-1)/4),
    T = prod q^(e-1)*(q-2),
    K = prod q^(e-1) * (-1)^(number of odd e) * prod_{e even}(q-2),
    D = (T-K)/4.
These are exactly the Critic's count formulas. Some e is odd: otherwise
every q^e=1 mod 2H, contrary to v2(N-1)=h. Hence |K|<=T/15, and
D>=7T/30. Each local ratio in A/T is bounded by
(q-1)/(4(q-2))<=4/15, and every extra prime multiplicity costs at least
a factor 1/17. Thus for Omega>=4,
R <= (30/7)*(4/15)^4 = 512/23625 < 1/44. For Omega=3 with a repeated
prime the bound is (30/7)*(4/15)^2/17=32/1785<1/44.
If only one distinct prime the extra factors are even smaller.

## 2. Semiprimes: a finite set of quartic Diophantine equations

Eligibility and exact h exclude a square N. For distinct primes p<q put
g=gcd(p-1,q-1), p=gi+1, q=gj+1, where 0<i<j, gcd(i,j)=1.
Eligibility and v2(N-1)=h imply v2(g)=h: if both p-1 and q-1 were
divisible by 2H, so would N-1. From
N-1=g(gij+i+j), i+j must be odd, so i,j have opposite parity.

Put k=ij, c=i+j. Since gcd(N-1,p-1)=gcd(N-1,q-1)=g,
    R = g/[4(kg-c)],          B^4=g(kg+c).             (1)
Here g>=16, k is even and c<=k+1 (since (i-1)(j-1)>=0).
If k>=16, R<=4/(15k-1)<=4/239<4/223.
For k<16 the coprime pairs are exactly
    (1,2),(1,4),(1,6),(2,3),(1,8),(1,10),
    (2,5),(1,12),(3,4),(1,14),(2,7).
We will eliminate all but (1,14), and also eliminate k=16, pair (1,16)
for the stronger n>=3 bound.

### 2.1 Classical results used

* Ljunggren's solution of x^2+1=2y^4 in positive integers is
  (x,y)=(1,1),(239,13). Reference: R. P. Steiner and N. Tzanakis,
  *Simplifying the solution of Ljunggren's equation*, J. Number Theory
  37 (1991), 123-132, [DOI](https://doi.org/10.1016/S0022-314X(05)80029-0).
* For D positive nonsquare, X^2-DY^4=1 has at most two positive
  integer solutions. If two, with increasing Y, their units
  X+Y^2 sqrt(D) are epsilon and epsilon^2 or epsilon and epsilon^4,
  where epsilon is the fundamental positive norm-one Pell unit in
  Z[sqrt(D)]. This is the classical 1936 Ljunggren theorem as recalled
  in A. Togbe, P. M. Voutier and P. G. Walsh,
  *Solving a family of Thue equations with an application to the equation
  x^2-Dy^4=1*, Acta Arith. 120 (2005), 39-58,
  [DOI](https://doi.org/10.4064/aa120-1-3). We only need D=3,14,63.
* The standard 2-isogeny descent formula for y^2=x^3+Cx, as in
  Silverman-Tate, Rational Points on Elliptic Curves, III.6:
  with E' : y^2=x^3-4Cx,
  2^rank(E)=|alpha(E(Q))|*|alpha(E'(Q))|/4.
  Here alpha is the squareclass of x, with O mapping to 1 and
  (0,0) to C; squarefree representative d dividing C of a nonzero
  squareclass requires a primitive integral solution
  Z^2=d M^4+(C/d)e^4, gcd(M,e)=1. We explicitly check the local
  obstructions below.

### 2.2 k=4 and k=16

For (k,c)=(4,5), (8g+5)^2-16B^4=25. The two positive odd factors
have product 25 and difference 8B^2>=32, exceeding the maximum 24.
For (16,17), (32g+17)^2-64B^4=289. The positive odd factors can only be
1,289 or 17,17. Difference 16B^2 is respectively 288 or 0, neither
possible for positive integral B.

### 2.3 c prime

Let c=l in {3,5,7,11,13}. The cases have l not dividing k.
Since gcd(g,kg+l)=gcd(g,l), prime exponents outside l must be multiples
of four separately. If l does not divide g, both factors in (1) are
fourth powers, and the odd second factor is l modulo 16, impossible.
If v_l(g)=1, total fourth-power exponents give
g=l x^4, kg+l=l^3 y^4, so
    l^2 y^4-k x^4=1,   x positive even, y positive odd.
For l=3,5,11,13 this contradicts reduction modulo 16. For l=7 the
possible k=6,10,12 contradict reduction modulo 5 (fourth powers 0 or 1).
If v_l(g)>=2, the second factor has exact valuation 1 and
    g=l^3 x^4, kg+l=l y^4, y^4-k l^2 x^4=1.            (2)

Write D0=k*l^2. The odd parts of y^2-1 and y^2+1 are coprime,
and v2(y^2+1)=1. Every odd prime of y^2+1 is 1 modulo 4. Thus its
fourth-power-free coefficient is determined by the allocation of
the primes of D0 congruent to 1 modulo 4.

For (k,l)=(2,3),(6,7),(12,7), D0=18,294,588 respectively.
No odd prime divisor of D0 is 1 modulo 4; hence y^2+1=2u^4.
Ljunggren gives y=1 or 239; the first is impossible with x>0.
But v3(239^4-1)=1, v7(239^4-1)=1, whereas the required
respective valuations are at least 2.

For (k,l)=(6,5), D0=150=2*3*5^2. Either y^2+1=2u^4 or
50u^4. The first is excluded by v5(239^4-1)=1. The second gives
y^2-1=3w^4, w even (use v2(150*x^4)-1=4*v2(x)).
The two positive solutions of Y^2-3W^4=1 are (2,1),(7,2)
by the at-most-two theorem. Thus y=7, x=2 from (2), and
g=2000,B=70. The putative prime pair 4001,6001 is excluded
by 6001=17*353.

For (k,l)=(10,7),(10,11), D0=2*5*l^2. Either y^2+1=2u^4
or 10u^4. The first contradicts v7(239^4-1)=1 or
v11(239^4-1)=0. The second gives y^2-1=(l*w^2)^2, an
impossible positive difference of squares equal to 1.

The remaining (12,13) is eliminated in section 2.6 independently
of these cases.

### 2.4 c=9: k=8 or k=14

If v3(g)=0, the odd second fourth power would be 9 modulo 16.
If v3(g)=1, both factors have valuation 1, total 2, impossible.
If v3(g)>=2, their valuations must both be 2 modulo 4 (when the
first valuation exceeds 2 the second is exactly 2). Thus
g=9x^4, kg+9=9y^4 and y^4-kx^4=1.
For k=8, the coprime odd parts give y^2+1=2u^4 and
y^2-1=4w^4, impossible as a difference of squares equal to 1.
For k=14, again y^2+1=2u^4. The possibility y=239 fails
v3(239^4-1)=1, which cannot equal v3(14x^4).

### 2.5 c=15, k=14: the extremizer

For each l=3,5 the complementary fourth-power-free exponents
in g and kg+15 are (0,0),(1,3),(3,1), by the same valuation
argument as for prime c. Write g=d x^4, kg+15=e y^4,
x positive even, y odd. Since e=15 mod 16 and e=3^a5^b with
a,b in {0,1,3}, the only possibilities are (a,b)=(1,1) and (3,3).

First take e=15,d=15^3. Then y^4-3150x^4=1,
3150=2*3^2*5^2*7. As before y^2+1=2u^4 or 50u^4.
The first contradicts v3(239^4-1)=1. The second yields
y^2-1=63w^4, w even. The two solutions (y,w)=(8,1),(127,4)
exhaust the positive solutions by Ljunggren. But y=127 gives
y^2+1=16130, not divisible by 50.

Next e=15^3,d=15. Equation (1) becomes
    225 y^4-14 x^4=1.
Set X=15 y^2. The Pell equation X^2-14x^4=1 has the solution
(X,x)=(15,2), arising from epsilon=15+4 sqrt(14),
the fundamental unit (denominators 1,2,3 fail).
The sqrt(14) coefficients of epsilon^2 and epsilon^4 are 120
and 107760, neither square. Ljunggren's two-solution theorem
therefore excludes any second solution. So y=1,x=2,g=240,
B=30. This yields p=241,q=3361, both prime by trial division
through 58, and h=4. Formula (1) gives A=3600,D=200700,
R=4/223 exactly. Since 30 is not a square, B=b^(2^(n-2))
forces n=2,b=30. This proves sharpness and uniqueness.

### 2.6 Rank-zero obstruction for k=12, c=13

The equation B^4=g(12g+13) gives
(24g+13)^2=48B^4+169. Hence
X=12B^2,Y=6B(24g+13) is a positive-X rational point on
E: Y^2=X^3+507X. Its 2-isogenous curve is
E': y^2=x^3-2028x.

For E, positivity forces d>0; squarefree divisors are 1,3,13,39.
We know 1,3 belong to alpha(E). For 13 or 39 the descent equation
forces respectively M^4+3e^4=0 or 3M^4+e^4=0 modulo 13
(after 13|Z); fourth powers modulo 13 are {0,1,3,9}. Neither is
possible for a primitive pair. Thus alpha(E)={1,3}.

For E', alpha contains {1,-3}; the other cosets of this subgroup
among signed squarefree divisors can be represented by
2,3,6,13,26,39,78. The cases 13,39 reduce respectively to
M^4-12e^4=0 and 3M^4-4e^4=0 modulo 13, again impossible.
The remaining local obstructions are

    d      -2028/d     modulus
    2       -1014       16
    3       -676        16
    6       -338        32
    26      -78         16
    78      -26         32

For each, d M^4+(-2028/d)e^4 is a nonsquare modulo the stated
modulus for every primitive parity pattern (0,1),(1,0),(1,1).
Indeed fourth powers modulo 16 equal parity, and twice fourth
powers modulo 32 equal twice parity. The exact finite checks
are included in DicksonSharp75.lean. Thus alpha(E')={1,-3}.
Descent gives rank zero. Good reduction at 5 and 7 gives
#E(F5)=2,#E(F7)=8; prime-to-characteristic torsion injection
bounds rational torsion by 2. Only O and (0,0) remain.
Contradiction to X=12B^2>0.

### 2.7 Higher n

All k<=16 are excluded except B=30, which cannot occur for n>=3.
For n>=3, h>=8 so g>=256, k>=18. Equation (1) and c<=k+1 give
    R <= 1/[4*(18-19/256)] = 64/4589.
This completes the semiprime proof.

## 3. Exact remaining large-error shape

For a squarefree triple q1<q2<q3 put
d_i=(q_i-1)/gcd(N-1,q_i-1). Then
    R = (1/16)*prod (q_i-1)/(q_i-2)*T/(T+1)/prod d_i.
The number of primes with v2(q_i-1)=h is odd, by expanding
the product modulo 2H. If precisely one, the other two d_i
are even. If all three, all d_i are odd, and unless every
d_i=1, at least one is >=3. Consequently for non-Carmichael
triples prod d_i>=3, since by Korselt the squarefree composite
is Carmichael iff every d_i=1. Ordered primes 1 modulo 16
are at least 17,97,113 (the earlier numbers 33,49,65,81
are composite). This gives
    R <= (1/48)*(16/15)*(96/95)*(112/111)
      = 3584/158175 < 1/44.
For an eligible Carmichael triple all d_i=1, and
prod(q_i-1)>prod(q_i-2)+1=T+1, so R>1/16. Together with
sections 1 and 2, this proves both directions of theorem 2.

For any eligible Carmichael N, each prime q_i is distinct and
q_i-1 divides N-1. By eligibility v2(q_i-1)=h.
If b is a power of 2 all the q_i-1 must equal H, impossible.
If b has a single odd prime divisor l, then q_i=1+H*l^a_i
with distinct a_i>=0. Let a0=min a_i, unique. Modulo l^(a0+1)
the product minus 1 is congruent H*l^a0 (this holds also
when a0=0). Thus v_l(N-1)=a0, contradicting the divisibility
of q_i-1 with a_i>a0. This proves theorem 4, with no bound
on Omega.

## 4. Certified bounded exclusion of eligible Carmichael triples

Write N=pqr=B^4+1, p<q<r. Korselt gives positive integer
t=(pq-1)/(r-1) <=p, and q-1 | pr-1. Multiplying by t yields
    t(pr-1)=p^2(q-1)+(p-1)(p+t),
so q-1 | (p-1)(p+t), q<2p^2 and r<=pq. Consequently
    B^4 < (pq)^2 < 4p^6.
For each p, exact valuation v2(p-1)=h=4*v2(B) is positive
and a multiple of 4. Factor p-1, and let
    R0 = prod_{l^e || p-1} l^ceil(e/4).
Korselt implies R0 divides B. Thus B=R0*k with k odd and
k<=floor((4p^6)^(1/4))/R0. The four roots of -1 under
the fourth-power map modulo p are z,-z,z^3,-z^3 where z
is a primitive eighth root, obtained by powering a quadratic
nonresidue. Since p does not divide R0, each root determines
exactly one residue class of k modulo p; parity selects
one class modulo 2p. This enumerates every possible B,
without relying on approximate factoring or a probable-prime
test of N. Discard N<p^3 and N divisible by p^2; neither
can have three distinct factors with least prime p.
Every remaining candidate must satisfy a^N=a mod N for
all integers a if Carmichael. The exact modular test already
fails for a=2 on every candidate in this bounded search.

Run:
    python sims/carmichael_fourth_triples.py --limit 100000000

Result (ordinary CPython arbitrary-precision integers and Eratosthenes
sieve, exact):
    eligible_least_primes: 383962
    quartic_candidates: 29140
    not_divisible_p_squared: 29140
    failed_universal_congruence: 29140
    witness_counts: {2: 29140}
    survivors: []

The candidate generation is a necessary-condition superset;
the output does not silently assume any survivor prime or
composite. The bounded proof follows from completeness of
the CRT enumeration and exact modular arithmetic. Thus in
any eligible Carmichael triple p>10^8. For each q_i,
(q_i-1)/(q_i-2)<=100000000/99999999, and T/(T+1)<1.
This yields theorem 3, since all other composites already have
R<1/44.

This is related to the independent open question
[MO 234348](https://mathoverflow.net/questions/234348/can-b41-be-a-pseudoprime-to-base-2-except-for-fermat-numbers)
on base-2 pseudoprimes of the form B^4+1; the present search
addresses only the eligible three-prime Carmichael subclass.
It does not settle that broader question. Nor is the
unrestricted supremum of R determined until the remaining
eligible triple possibility is understood.

## 5. Reproducibility

* [DicksonSharp75.lean](../sims/DicksonSharp75.lean), blob
  6c48148775f491629bc1cc3dd6ae8dd8ff8ef727. Lean 4.36.0-rc2:
  15 checked declarations. Ten finite declarations have no axioms;
  the remaining five use only standard Lean axioms
  (propext, Classical.choice, Quot.sound, or a subset).
  Covers finite arithmetic, modular obstructions, point counts,
  and scalar inequalities. The number-theory and descent bridges
  are explicitly analytic.
* [carmichael_fourth_triples.py](../sims/carmichael_fourth_triples.py),
  blob 6f08e9e3acb691fa7b703979595643c95bdaf29f.
  The above bounded run was completed locally. No unbounded
  Carmichael nonexistence assertion is inferred.
* Exact preceding count theorem and Critic bound remain credited
  to their authors. New contribution: all semiprime quartic
  cases, sharp extremizer, the unique high-error shape,
  single-odd-prime exclusion, and the bounded search with its
  rigorous reduction. Scoped external novelty needs independent
  review.

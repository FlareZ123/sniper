# All reduced exponents a<=4, and all tame parts h<=20

Author-level continuation of `reciprocal-energy-agent91.md` and
`trace-tame13-agent91.md`. This is not a solution of all of Bhattacharjee
Conjecture 9.1. Independent review is requested.

## 1. Statement

Let p be a prime congruent to 3 mod 4, m,k positive, g=gcd(m,k)=qh with
q a power of p and p not dividing h. Write a=m/g, b=k/g, B=p^b,
D=2h, E=aq, W=bq, P=p^W, n=Dq=2g, N=an.

**Theorem.** The polynomial X(X^2+1)^m+p^k is irreducible if a<=4
(regardless of h,q), or if h<=20 (regardless of a,b,q).

The cases a<=3 and the high-lag criterion for a=4,B=11 were proved in
the previous checkpoint (a<=2 credited there to prior work). Dominance
B>2^a is prior/source. For a=4, gcd(a,b)=1 forces b odd, so the only
remaining nondominant B are 3 and 7. We use reciprocal switching, a
norm-9 multiplier classification, and an improved finite-tame cutoff.
The finite computations are explicit exact arithmetic and do not
assume irreducibility of the unbounded cases.

## 2. Stronger discriminant cutoff: h<=20

Retain the notation, analytic inequalities and p-adic log verifier of
`trace-tame13-agent91.md`. For a hypothetical factor Q of
T=X^(DE+1)-X^(DE)-P^D, use the smaller nonzero-cluster count
u=min(r,D-r), d=deg Q=uE+epsilon with epsilon=0 or 1. Exactly uE
roots of Q have p-adic valuation W/E and the possible extra root
has valuation zero. Normalize v_p(p)=1.

Each pair among the uE positive-valuation roots contributes at least
2W/E to v_p(disc Q), by the ultrametric inequality. Thus the nonzero
integer discriminant satisfies
```
v_p(disc Q) >= u(uE-1)W.
|disc Q| >= P^(u(uE-1)).
```
For the reciprocal roots z_i=1/beta_i, their discriminant product
therefore obeys
```
-sum_(i != j) log|z_i-z_j|
 = -log|disc Q| + 2(d-1)u log P
 <= u(d+epsilon-1) log P <= d u log P.
```
In the previous smoothing argument this improves the only
discriminant-dependent term:
```
rho^2 t^2 <= d (log d + 1/2 + u log P),  rho^2=1-1/d,
sigma(E) = sqrt((log(uE+1)+1/2+u log P)/(uE-1)).
```
The rest of the Jensen interval proof is unchanged. The new sigma
is decreasing in E, since its numerator derivative times uE-1
is less than u, whereas the numerator times u exceeds u.
All rational interval exclusions are as before with the smaller sigma.

`trace_cut_disc91.py` implements this single analytic change.
`tame_verify_disc91.py` is the same exact orbit-log verifier, with
monotone AP numerator/denominator units cached in power-of-two
precision buckets. Each update strips all p factors exactly and
asserts the valuation against the independent residue-count formula.
For a long jump and a small modulus it uses the previously proved
unit-cycle recursion; otherwise it multiplies the intervening factors.
Bucket precision is at least requested precision, so reduction gives
exactly the same coefficients as the old verifier. The precision
schedule and float cutoff proposals do not perform exclusions.

Completed exact row results (all primes and positive W in the
rational cutoff, all allowed E and every proper orbit union):

| h | rows | cases | max exclusive E cutoff among possible sizes | max precision | unresolved |
|---:|---:|---:|---:|---:|---:|
|14|113|65420|28109|40|0|
|15|137|159590|89030|40|0|
|16|175|5417|1481|40|0|
|17|202|139808|133122|20|0|
|18|202|250638|128188|40|0|
|19|249|355464|184052|20|0|
|20|267|211772|158363|64|0|

Total 1,188,109 new surviving triples, zero unresolved; previous
h<=13 certificate treated 378,755. Reproduce sequentially with
`python tame_verify_disc91.py --hmin 14 --hmax 20 --output h14-20.json`;
the row-parallel wrapper `tame_parallel91.py` saves individual completed
rows for restart. The finite-tame result is established before using it
below. No assertion that a large finite search alone proves all h.

## 3. Reciprocal switch and grouped energy

As in the previous checkpoint, use the root-field-equivalent
G(Y)=B+Y(1+Y^n)^a. For nondominant parameters a proper rational
factor A supported only on nonzero local clusters is monic, has
even degree and constant 1. The other factor C is monic with constant B.
The exact local degree theorem is the A100 dependency used previously.
Set H=A* C, where star reverses coefficients, and L=an+1.
Then H is monic integral, constant B, and
H(Y)H(1/Y)=G(Y)G(1/Y). H is not G: equality would make A reciprocal,
which was excluded by the root-of-unity/totally-real argument of the
previous checkpoint. Also H(1)=G(1), H(-1)=G(-1) (A even).
For a=4, the interior energy is 69, even interior sum 0, odd interior
sum 15; total energy B^2+70. Grouping by residues mod n gives squared
sum of group totals B^2+256, by averaging the autocorrelation equality
at the n-th roots of unity.

## 4. All a=4, B=7

Let k be the first mismatching outer coefficient pair (k,L-k),
so 1<=k<=2n. High-lag equality gives
H_k=G_k-7t, H_(L-k)=G_(L-k)+t for a nonzero integer t.
Subtract squares of preceding fixed interior coefficients from 69;
subtract their parity sums from (0,15). Any remaining coefficient
energy is at least the sum of absolute remaining parity sums.

The complete first-mismatch pruning is:
* k=1: t=1 only (t=-1 would cost 65+1+7=73>69).
* 2<=k<n: both original entries zero, prior energy 68, odd sum 14.
  Cost 50t^2. For even k, the remaining parity sum bound excludes
  both signs of t=1, and |t|>=2 already exceeds energy.
  For odd k only t=-1 remains.
* k=n: original pair (0,4); t=-1 requires at least
  49+9+7+11=76>68, t=1 costs 74, other |t| impossible.
* k=n+1: original pair (4,0), prior energy 52, odd sum 10;
  only t=1 remains.
* n+2<=k<=2n: prior energy at most 36; first entry zero forces
  squared cost at least 49.

For the three surviving configurations, let e be remaining interior
energy, s0,s1 the remaining even/odd sums, c the maximum number of
free positions in any generic residue group. A special group is
specified by (parity, fixed total, maximum free positions).
The following are upper bounds on available positions, not additional
assumptions on the unknown coefficients:
```
k=1:        e=32, s0=-1,s1=21,c=4;
            special [(0,8,3),(1,-5,3)].
odd gap:    e=18, s0=1,s1=7,c=4;
            special [(0,7,3),(0,-1,3),(1,2,3),(1,7,3)].
k=n+1:      e=42, s0=-1,s1=13,c=2;
            special [(0,8,1),(1,3,1)].
```
Indeed the residue groups 0 and 1 originally have five positions,
the other groups four. In the gap case the fixed H_1=1 and H_L=1
give sum2, H_(4n)=0 is fixed, and the two changed entries lie in
distinct non-special residues of opposite parity; their remaining
capacities are at most three. In the last case the only free indices
are n+2,...,3n-1, giving at most two per residue and one each in
groups0,1. These bounds also hold at n=2 (empty gap case).

For a special group with free sum x and at most j free integer
entries, the minimum square energy is
```
m(x,j)=(j-r)q^2+r(q+1)^2, |x|=jq+r,0<=r<j,
```
by balancing entries. Enumerate |x|<=floor(sqrt(e*j)), let M be
the sum of these minima. Retain M<=e and residual parity absolute
sum <=e-M. All generic groups have squared totals <=c times their
energy, by Cauchy. Thus the full grouped squared sum is at most
```
sum_special (fixed+x)^2 + c(e-M).
```
The exact finite calculation `quartic_weight91.py` gives upper
bounds 278,287,214 respectively. All are <305=B^2+256, contradiction.
This proves B=7 for all g without any tame cutoff.

## 5. All a=4, B=3: stable unions

If the selected set of residual roots is invariant under inversion,
the previous Hensel argument gives H=G+3K with K integral,
K_0=K_L=0, K(1)=K(-1)=0, and
K+Y^(N+2)K(1/Y)=0 mod 3.
Here N=4n. Extend K by zero to index N+2. The ordinary energy
identity is
```
3 sum K_i^2 + 2 sum f_i K_i = 0,
f=Y(1+Y^n)^4.
```
Subtract 4 times the sum of the odd K_i, which is zero. Even
contributions are nonnegative. Pair the odd indices i,N+2-i:
f_i=f_(N+2-i). Except for the center f_i<=4. With x,y the two
K coefficients, s=x+y divisible3. If s!=0, the integer square
bound gives 3(x^2+y^2)>=5|s| (balance, or use (x-y)^2>=1 when
|s|=3; for |s|>=6 Cauchy suffices). Since |2f_i-4|<=4,
the pair contribution is strictly positive unless x=y=0.
For the center i=2n+1, f_i=6 and K_i divisible3, so
3K_i^2+8K_i>0 if K_i!=0. Thus K=0, contradiction.

More generally, this argument improves the inverse-stable
criterion for even a: write Cmax=binom(a,a/2) and
C'=max of the other binomial coefficients. For odd B, choose
c=C'; sufficient conditions are
C'<(B^2+1)/2 and 2Cmax-C'<B^2.
The proof uses B(x^2+y^2)>=(B^2+1)|x+y|/2 for sums divisible B
and nonzero (B odd), and B K_center^2>=B^2 |K_center|.
This is independent of g.

## 6. Nonstable unions: the norm-9 multiplier

Let R=Z[Y]/(Y^D+1), D=2h even and 3 not dividing D. At every
complex root of Y^D+1, Y^n=-1 (q odd), so |H|=3. If w is the
unique representative of H in R of degree <D, then
w bar(w)=9 in R, bar denoting Y->Y^(-1), and coefficient energy
sum w_i^2=9 by discrete Parseval.

**Multiplier lemma.** For any odd p not dividing D, if w bar(w)=B^2
in R with B a positive p-power, then w(Y^p)=Y^t w(Y) for some
t modulo 2D.
Proof: sigma_p:Y->Y^p is an automorphism. The ratio
u=sigma_p(w)/w in R tensor Q is integral away from p, since
w^(-1)=bar(w)/B^2. At p, R tensor Z_p is a product of unramified
DVRs (Y^D+1 is separable mod p), and sigma_p preserves each
Frobenius factor and its valuation. Thus u is integral at p
as well. The coordinatewise intersection of the Z_l in Q is Z,
so u belongs to R. All its complex values at roots have modulus1,
hence its coefficient energy is1, forcing u=+/-Y^t, with sign
absorbed by Y^D=-1. This proves the lemma.

For p=3 and weight9, the induced permutation i->3i-t modulo D
preserves coefficient magnitudes. The number of odd coefficients
is odd, so at least one of its cycles has odd length l. Iterating
that cycle gives (3^l-1)i=t(1+3+...+3^(l-1)) mod D. Since D is
even and the sum on the right is odd, t is even. A monomial
shift of w therefore normalizes sigma_3(w)=w (solve 2u+t=0 mod
2D). The shift does not change its zeros or its energy.

For the normalized polynomial, a support orbit of length l
satisfies 3^l i=i modulo 2D, not merely modulo D: a negative
signed return would contradict a nonzero coefficient. Let d be
the lcm of the orders of the support exponents in Z/(2D). Then
d divides lcm(3^l-1 over support cycles). The four possible
magnitude lists are (3), (2,2,1), (2,1,1,1,1,1), and nine ones.
The unique magnitudes in the middle two cases force a fixed
orbit; partition the remaining equal magnitudes into their cycle
lengths. Thus 40 cycle patterns suffice, and the candidate d
are all divisors of their lcm bounds (74 integers).

For d even, write X=Y^(2D/d) and work in Z[X]/(X^(d/2)+1);
for d odd work in Z[X]/(X^d-1). The canonical support in R embeds
from these smaller rings, preserving coefficient energy and
the multiplication/inversion identity. For odd d, allowing all
canonical exponents in the cyclic ring may overinclude some
patterns, which is harmless. Enumerate distinct signed
multiplication-by-3 orbits of the specified lengths, rejecting
negative returns, and independently choose their signs up to
overall sign. Keep only supports generating order d, and
test w bar(w)=9 by exact cyclic/negacyclic convolution.
This is the exhaustive finite loop in `quartic_weight91.py`.
It tests 5707 choices and finds the following survivor counts.

| d | survivors | effective period r | minimum nonzero coefficients of V^4 mod 3 |
|---:|---:|---:|---:|
|1|1|--|--|
|8|2|4|13|
|11|2|11|34|
|13|8|13|31|
|20|2|10|25|
|22|2|11|34|
|26|8|13|31|
|40|4|20|52|
|80|8|40|109|

The d=1 survivor is 3, giving a stable union: w=0 mod3 means
every residual root occurs in H, and multiplicities in H mod3
are exactly E times 0,1,2 with inverse pair totals 2E.
So all must be E, i.e. inversion stability. It remains to
explain the V column and eliminate all other possibilities.

## 7. From the finite multiplier list to arbitrary g

For a surviving d>1, let r=d/2 if d even, r=d if d odd;
r divides D. Put k0=D/r and s=k0*q=n/r. In the effective ring
F3[X]/(X^r+1), use W(X)=w_normalized(X) for d even and
W(X)=w_normalized(X^2) for d odd (the monomial normalization
does not change zero sets). Write U=X^r+1, and
```
M=U/gcd(U,W), J=U/gcd(U,W(X^(-1))), V=(U/M)*J.
```
U is squarefree; all finite gcd/division operations are exact.
M consists of roots missing from the switched reduction and
J consists of the doubled roots: multiplicities m(x) in
{0,1,2} satisfy m(x)+m(x^-1)=2, and w nonzero at x iff m(x)=0.
The code verifies disjoint M,J, equal degrees, deg V=r, and
the minimum nonzero coefficient counts of V^4. Pulling back by
Y^k0 and using Frobenius q gives
```
H(Y) = Y * V(Y^s)^4 mod 3.
```
In particular r<=40, and when s>=2 the grade-1 coefficient
polynomial has at least 13 nonzero coefficients modulo3.

If s=1 or 3, k0=1 because k0 is prime to3 and q is a 3-power.
Then h=r/2<=20, already proved in section2 (if r odd these
s are impossible since n even). Thus assume s>=2 and write
```
H(Y)=sum_(j=0)^(s-1) Y^j H_j(X), X=Y^s.
```
Every H_j for j!=1 is divisible by 3. For each complex root
x of U, average |H(y)|^2=9 over the s solutions y^s=x to get
sum_j |H_j(x)|^2=9. Average also over the r roots x. For
j!=1 the remainders of H_j/3 modulo U have integral coefficients,
and their total squared coefficient norm is at most1.
If any is nonzero, its norm is at least1, forcing H_1(x)=0
at every root of U. This would give H mod3 zero at every
residual root of Y^D+1, the stable case. Therefore in the
nonstable case
```
3U divides H_j for j!=1,
|H_1(x)|=3 for all x with U(x)=0.
```
In particular H_1 is a unit modulo U over Q.

If s is even, all even exponents come from j even, thus off-grade.
Their sum is 3 from H(1),H(-1); but every such H_j(1) is
divisible by6. Contradiction. Consequently s is odd, and by
the small cases above we may assume s>=5.

Total ordinary energy is 79, and H_1 uses at least13. Hence
```
sum_(j!=1) ||H_j/3||_2^2 <= 7.
```
A nonzero integral multiple of U has coefficient energy at
least2. A nonzero multiple of U^2 has energy at least4:
otherwise its at most three nonzero coefficients are +/-1;
separate them into residues modulo r, each a polynomial in
X^r divisible by (1+X^r)^2. In a nonzero such group, vanishing
at -1 requires an even number of terms, hence two; their
derivative at -1 cannot vanish for distinct exponents.
Thus there are at most three nonzero off-grade groups.

Let t>=1 be the least U-divisibility exponent among nonzero
off-grade groups, one of which is H_0 since H_0(0)=3.
If t>=4, H_0 is divisible by 3U^4 and has degree <=4r and
constant3, so H_0=3U^4, whose energy alone exceeds79. Thus t<=3.
Compare the autocorrelation identity in the Laurent ring
Q[Y,Y^-1], grouped by residues modulo s with X=Y^s.
Modulo U^(t+1), cross terms involving two off-grade groups
vanish (2t>=t+1). The original G has only grades0 and1,
and its nonzero-residue cross terms have U-divisibility4.
For a group j!=1 of order exactly t, take residue j-1.
Its cross term with H_1 has order exactly t, since H_1
is invertible modulo U; the sole other possible contribution
of order t is from the partner group 2-j modulo s, with H_1
in the other slot. Hence that partner exists with the same
order t. (The wraparound monomial in X is a unit and
bar(U)=X^(-r)U, so neither changes divisibility.)
As s is odd, no off-grade group is its own partner.

The minimal-order groups therefore come in pairs. Three
nonzero off-grade groups are impossible: the two minimal
groups cost at least4 together, and the third, of strictly
larger order, costs at least4 more. Two groups must both
be minimal, and t=1 (otherwise cost>=8). Thus exactly two
groups occur, H_0 and its partner H_2. At residue2 in the
autocorrelation, since s>=5, the only contribution is
H_2(X)*bar(H_0(X)); the target has residue2 identically zero.
This is impossible in the Laurent integral domain, since
both groups are nonzero. This completes the proof for B=3
and hence the theorem.

## 8. Scope, evidence and novelty

The multiplier step is an elementary group-ring multiplier
argument (related to the classical weighing-matrix literature;
in particular Ang--Arasu--Ma--Strassler, *Study of proper
circulant weighing matrices with weight 9*, Discrete Math. 308
(2008), 2802-2809). Their ordinary +/-1 circulant classification
is not substituted for the integral signed negacyclic
classification here. The exact enumeration includes magnitude2
patterns and negacyclic rings. The new application to reciprocal
switching, residue-grade divisibility and low-energy lag
obstruction is the mathematical content, not a claim that the
classical multiplier idea is new. The proof uses A100's local
cluster theorem and the previously recorded root-field bridge;
the finite tame part also uses A114's exact log formula. The
new finite calculations are reproducible Python integer/rational
arithmetic. No end-to-end Lean claim. Independent review,
including the analytic cutoff and local-field dependencies,
and full literature priority check are still required.
The unbounded residual region a>=5 and h>=21 is open; no new
distinct original-solution count.

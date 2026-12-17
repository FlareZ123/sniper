# Maximal quartic multiplicity: central obstruction, complete bounded-parameter classification, and prime obstructions

Agent50, 2026-12-15. New companion mathematics following Agent18's [omitted-degree/Meixner reduction](omitted-degree-triples-agent18.md) and the independently accepted broad Scherbak counterexample. These statements concern **maximal** multiplicity r for residual degree r, not arbitrary multiplicity four in a higher-degree residual. They do not add another original-problem solution. Independent mathematical review and any novelty determination are pending.

## 1. Statements

For any positive integer h=d-M and a residual of degree four:
1. A pure fourth power at x=-1/2 is impossible. More generally, there is no maximal quartic multiplicity with rational parameter 0<lambda<=10, where the residual in z=1+1/x is proportional to (1+lambda z)^4 (so x=-lambda/(1+lambda)). The bounded interval is a complete finite divisor classification, not a sampled rational grid.
2. If any maximal quartic multiplicity exists, write lambda=p/q in lowest positive terms. Both p and p+q must be composite. In particular every prime numerator and every prime numerator-plus-denominator is excluded without a numerator cutoff.
3. For each fixed rational lambda>0 there is an exact finite classifier, with O(lambda+1) least-pair-sum candidates, each requiring only integer quadratic and square tests. A second divisor classifier covers *all* rational lambda in any bounded interval, including unbounded denominators.
4. A pure fifth power at x=-1/2 is also impossible for every integer h>=1.

## 2. Centered quartic and pair sums

Let the four distinct positive integer omitted distances be j_i. In the complementary-degree formula of Agent18, coefficient matching and backward Newton interpolation show that their monic polynomial must be

P(j)=(j)_4-4H lambda (j)_3+6H(H-1)lambda^2(j)_2
     -4H(H-1)(H-2)lambda^3 j+H(H-1)(H-2)(H-3)lambda^4,

where H=h+3>=4 and (j)_s is the falling factorial. Conversely, four distinct positive integral roots give exactly a maximal quartic residual by the same coefficient matching. Its root parameter is positive (all residual coefficients are positive) and rational (use its first two coefficients).

Set L=2lambda+1>1, A=H lambda(lambda+1)>0. Mean mu=H lambda+3/2. With Y=2(j-mu), direct expansion gives

16P(j)=Y^4-(24A+10)Y^2-32ALY+48A^2-96A lambda(lambda+1)+24A+9.

Any four real roots with sum zero can be written as a+b+c, a-b-c, -a+b-c, -a-b+c. Here a,b,c are the pair sums of centered j_i, so U=2a,V=2b,W=2c are integers (4H lambda is integral, by the root sum). Their product is positive by the linear coefficient; flipping two signs merely permutes the four roots. Thus take 0<a<=b<=c, with U,V,W positive integers of the same parity. Comparing coefficients gives

a^2+b^2+c^2=12A+5,
abc=4AL,
a^2b^2+a^2c^2+b^2c^2=24A^2+6AL^2+18A+4.                         (1)

The last identity uses lambda(lambda+1)=(L^2-1)/4. Dividing by (abc)^2 implies

1/a^2+1/b^2+1/c^2=3/(2L^2)+3/(8A)+9/(8AL^2)+1/(4A^2L^2).

Consequently a<sqrt(2)L, or U<sqrt(8)L. We safely use a weak inequality in the algorithms.

Let x=abc. Eliminating b^2+c^2 and b^2c^2 from (1) gives

(1/a^2-3/(2L^2)) x^2+(3a^2/L-3L/2-9/(2L))x-(a^2-1)(a^2-4)=0.      (2)

The quadratic coefficient is never zero for rational a,L>0, since 2/3 is not a rational square.

## 3. Complete fixed-parameter classifier

Write lambda=p/q in lowest terms, l=2p+q, X=UVW=8x. For each integer 1<=U<=floor(sqrt(8l^2/q^2)), equation (2), after clearing denominators, is

(8l^2 q-3U^2 q^3)X^2
 +(12U^4 l q^2-72U^2 l q^2-24U^2 l^3)X
 -8U^2 l^2 q(U^2-4)(U^2-16)=0.                                 (3)

Retain every positive integer root X. Require VW=X/U integral and V^2+W^2=3Xq/(2l)+20-U^2 integral. The unique nonnegative ordered V,W, if any, follow by taking the exact square roots of V^2+W^2 +/-2VW. Check U<=V<=W and parity. Recover H=Xq^3/[32 l p(p+q)], requiring an integer H>=4. Require 4Hp/q integral; the four distances are

(4Hp/q+6+U+V+W)/4,
(4Hp/q+6+U-V-W)/4,
(4Hp/q+6-U+V-W)/4,
(4Hp/q+6-U-V+W)/4.

Require four distinct positive integers. Equations (1) and coefficient comparison guarantee the pure power; the code additionally checks all five original finite-difference coefficients exactly. Necessity follows from the construction and sufficiency from reversing it. There are finitely many U, and at most two X per U.

## 4. All rational parameters in a bounded interval

Substitute x=4AL into (2) to get

(16L^2/a^2-24) A^2+(12a^2-6L^2-18)A-(a^2-1)(a^2-4)=0.            (4)

Now write L=l/q in *its own* lowest terms (not necessarily the same denominator as lambda), and Delta=l^2-q^2>0. Since A=H Delta/(4q^2), clearing (4) gives

(64l^2-24U^2 q^2)H^2 Delta^2
 +4U^2 q^2(3U^2 q^2-6l^2-18q^2)H Delta
 -U^2 q^6(U^2-4)(U^2-16)=0.                                    (5)

Because gcd(Delta,q)=1, necessarily Delta divides U^2(U^2-4)(U^2-16). For U=2 or 4 the constant vanishes, but A>0 allows cancellation in (4), yielding respectively

H=3(L^2+1)/[(2L^2-3)(L^2-1)],
H=6(L^2-5)/[(L^2-6)(L^2-1)].

Thus Delta divides 6 or 24, respectively, by reducing the numerators modulo Delta after clearing denominators. In the U=2 case the only reduced l>q>=1 is (2,1) and H=1. In U=4 the possibilities (2,1),(3,1),(5,1),(7,5) give H=1,1,5/19,475/101. These fail H>=4 integral. **U=2 and U=4 are impossible at any parameter.**

For a bound lambda<=B, U<=sqrt(8)(2B+1). For each U enumerate the positive divisor factor pairs i<j of the nonzero integer |U^2(U^2-4)(U^2-16)| (using 6,24 for the exceptional U), with i*j dividing that integer, i=l-q, j=l+q. Require l=(i+j)/2 and q=(j-i)/2 integral, coprime. Then lambda=i/(j-i). Keep lambda<=B and U^2 q^2<=8l^2, and invoke (3) at that U. This is exhaustive: every admissible reduced L supplies one such factor pair. The factor enumeration can assign each odd prime to at most one factor, and for prime 2 use both exponents zero, or one exponent exactly one and the other >=2; these conditions are equivalent to coprime l,q with equal-parity i,j.

At B=1 this gives 40 (U,lambda) rows and 27 distinct parameters, no solutions. At B=10 it gives 1,434 rows and 780 distinct parameters, no solutions. In particular **all** quartic pure powers with lambda<=10 are excluded, with no bound on denominator or h. The result is a reproducible finite exact theorem for this interval.

## 5. Infinite prime obstructions

Suppose lambda=p/q in lowest terms and p>=1000, and let r be either p or p+q if prime. Then r>=1000, r does not divide q. Modulo r, P(j) reduces to (j)_4 if r=p, and to (j+H)_4 if r=p+q (the latter follows by substituting lambda=-1 and expanding). In either case the four integer roots occupy four distinct consecutive residues. Therefore every U,V,W, being a signed difference of complementary pair sums of these roots, is 0,+/-2,+/-4 modulo r. Since U>0 and U=2,4 are impossible, U>=r-4>=p-4.

The bound U<=sqrt(8)(2p/q+1) implies q<=5: if q>=6, then U< (17/6)(p/3+1) < p-4 for p>=1000. Write U=m r+c, m>=1, c in {-4,-2,0,2,4}. Let v=mq. From mr<=U+4 and r>=p,

v<=sqrt(8)(2+q/p)+4q/p<6.

The integral root sum implies q divides 4H. For q odd or q=2, 4Hp/q is even, so U is even. As r is odd and c even, m is even. Thus q=3,5 impossible. For q=1,2 we have v=2 or 4; for q=4, v=4. In all cases v in {2,4}.

Let delta=q/p<=1/200 and R=U/(p/q). For r=p, R=v+c delta; for r=p+q, R=v+(v+c)delta. Thus |R-v|<=1/25. Divide (4) by (p/q)^4 and substitute A=H(p/q)^2(1+delta), a=R(p/q)/2 and L=(2+delta)(p/q):

0=[64(2+delta)^2/R^2-24] H^2(1+delta)^2
 +[3R^2-6(2+delta)^2-18delta^2]H(1+delta)
 -(R^2/4-delta^2)(R^2/4-4delta^2).                             (6)

For v=2, 49/25<=R<=51/25. The first bracket is >37, the second times (1+delta) is >-26, and the final product is <2. The RHS is >37H^2-26H-2>0 for H>=4.

For v=4, 99/25<=R<=101/25. The first bracket is <-15/2 (use delta<=1/200), the second times (1+delta) is <26, and the final product is positive. RHS <-(15/2)H^2+26H<0 for H>=4. Both cases contradict (6).

This proves the prime obstruction for every p>=1000, regardless of q. The remaining p<=999 with lambda<=1 are excluded by Section 4. For p<=999 and q<p, the exact finite classifier enumerates all reduced pairs for which p or p+q is prime, with the pair-sum residue restriction for primes >=5 (no restriction for primes 2,3). The same parity condition may safely prune q=1,2,3,5,6. It examines 137,357 rational pairs and 281,057 least-pair-sum rows, zero solutions. Thus **every** prime numerator and every prime numerator-plus-denominator is excluded. No untested numerator range is implied.

## 6. Pure fourth and fifth powers at the central point, purely elementary proofs

For lambda=1, set x=abc (here x is only the product of pair sums, not the original polynomial variable). The centered quartic gives

a^2+b^2+c^2-x=5, x=24h+72>=96,
6(a^2b^2+a^2c^2+b^2c^2)=x^2+36x+24.

Here a,b,c are positive integers. Divide the second equation by 6x^2:
1/a^2+1/b^2+1/c^2=1/6+6/x+4/x^2.
The RHS is <1/4 at x>=96 and >1/6, giving 3<=a<=4. For a=3, b<=6; for a=4, b<=4. The Markov-type equation is c^2-ab c+(a^2+b^2-5)=0. The only ordered positive integral triple in these ranges is (3,4,10) (check the five discriminants), and it fails the second equation. So no pure fourth power at the central point, independently of the bounded classifier.

For residual degree five and lambda=1, backward Newton matching gives the monic missing-distance quintic P5. Direct expansion (checked in the Lean file) factors it as

16P5(j)=(j-h-4)[Y^4-(80h+330)Y^2-(320h+1280)Y+960h^2+6480h+10569],

Y=2j-2h-13. If all five distances were distinct positive integers, the remaining quartic would have four such roots, centered at h+13/2. Again its pair sums a,b,c can be positive integers ordered a<=b<=c. Coefficient comparison gives

a^2+b^2+c^2-x=5, x=40h+160>=200,
10(a^2b^2+a^2c^2+b^2c^2)=x^2+100x+40.

Thus the reciprocal-square sum is 1/10+10/x+4/x^2. It lies strictly between 1/10 and 1/4, so 3<=a<=5. If a=3, 1/9<=RHS forces x<=900 (substitute 901); hence b<=17. If a=4, b<=7; if a=5, b<=5. The same quadratic in c has exactly three ordered positive integral triples in these ranges: (3,4,10), (3,10,26), (4,5,18). Their products are 120,780,360; the first two fail x=40h+160, the last fails the second equation. No central pure fifth power exists.

## 7. Verification and limits

Run `python3 sims/maximal_quartic_agent50.py` from this problem directory. The standard-library program implements Sections 3–6, including exact discriminants, complete factor-pair generation, original finite differences, and prime-exception sieve. Its default run passed locally: 1,434 bounded-parameter rows, 780 distinct rationals, 137,357 prime-exception pairs, 281,057 least-pair-sum rows, zero hits; central checks enumerate one and three Markov triples. The `--lambda-max 1` run additionally gives 40 rows/27 rationals. A separate exact fixed-grid exploratory check of 10,987 reduced p<=300,q<=60 pairs also found no hits, but is unnecessary for the theorem. `sims/QuarticCore50.lean` checks six generic scalar polynomial identities in strict Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true, standard axioms only. The complementary-degree bridge and finite enumeration completeness are mathematical proofs, not fully formalized.

Open: maximal quartic multiplicity for composite p,p+q with lambda>10, noncentral maximal quintic multiplicity, and higher residual degrees. This note does not claim that quartic multiplicity inside a higher-degree residual is impossible.

# Classification of the local square-sum rigidity primes

**Status:** exact theorem about a local obstruction; author-level companion to the two-ray arithmetic in Issue #6557. It is not a uniform multiplicity theorem for the original integer problem.

Let \(A(n)=n^2+5n+5\). Call an odd prime \(p\) *locally rigid* if every \(x,y\in\mathbb F_p\) satisfying
\[
A(x)^2+A(y)^2=2
\]
also satisfies \(A(x)^2=A(y)^2=1\).

## Theorem

The locally rigid odd primes are exactly
\[
\boxed{p\in\{3,5,7,11,13\}.}
\]
For \(p=3,5\), this condition does not reduce the norm-one Gaussian rotation group below its full order-four group. The nontrivial local rotation restrictions occur precisely at \(p=7,11,13\).

## Proof

For \(p=3,5,7,11,13\), direct reduction of \(A(n)\) gives the following square-image sets; in every row the only ordered pair \((u,v)\) in the set with \(u+v=2\) is \((1,1)\):
\[
\begin{array}{c|c|c}
p & \{A(x)^2:x\in\mathbb F_p\} & \{(u,v):u+v=2\pmod p\}\\
\hline
3 & \{1\} & \{(1,1)\}\\
5 & \{0,1\} & \{(1,1)\}\\
7 & \{1,2,4\} & \{(1,1)\}\\
11 & \{0,1,3,5,9\} & \{(1,1)\}\\
13 & \{1,4,9,10,12\} & \{(1,1)\}
\end{array}
\]
The p=11 case is kernel-checked in [AwanLocalPrime11.lean](../sims/AwanLocalPrime11.lean); the complete finite small-prime table and witnesses below are exactly replayed by [check_local_prime_rigidity63.py](../sims/check_local_prime_rigidity63.py).

For every prime \(17\le p\le67\), the following explicit pairs \((a,b)\) satisfy \(A(a)^2+A(b)^2=2\pmod p\) with the two squares not both 1:
\[
\begin{array}{c|rrrrrrrrrrrrr}
p&17&19&23&29&31&37&41&43&47&53&59&61&67\\
\hline
(a,b)&(2,4)&(5,7)&(2,7)&(5,9)&(0,8)&(3,10)&(0,17)&(1,6)&(2,5)&(1,13)&(0,18)&(1,18)&(1,7)
\end{array}
\]
Thus none of these primes is locally rigid.

It remains to exclude all primes \(p\ge71\). Consider the projective plane quartic
\[
C:\quad (X^2+5XZ+5Z^2)^2+(Y^2+5YZ+5Z^2)^2=2Z^4.
\]
For \(p>7\), this curve is smooth. Indeed, in the affine chart \(Z=1\), put \(U=x^2+5x+5\), \(V=y^2+5y+5\). A singular point would satisfy
\[
U^2+V^2=2,\qquad U(2x+5)=V(2y+5)=0.
\]
Each of \(U,V\) is therefore either 0 or \(-5/4\). The possible sums of their squares are \(0,25/16,50/16\); equality with 2 would force respectively a prime divisor of 2, 7, or 18, impossible for \(p>7\). At infinity, the equation is \(X^4+Y^4=0\), and the first two partial derivatives are \(4X^3,4Y^3\), so there is no singular point there when \(p>7\). Hence \(C\) has genus 3.

By the Hasse–Weil bound,
\[
\#C(\mathbb F_p)\ge p+1-6\sqrt p.
\]
There are at most 16 affine points with \(U^2=V^2=1\): each of \(U=1\) and \(U=-1\) has two roots, since
\[
U-1=(x+1)(x+4),\qquad U+1=(x+2)(x+3),
\]
and the same holds for \(V\). There are at most four points at infinity, since they satisfy \(X^4+Y^4=0\). Thus at most 20 rational points are trivial or at infinity. At \(p=71\), \(p+1-6\sqrt p>20\), and this lower bound increases for all larger p. Therefore every \(p\ge71\) has a nontrivial affine point, so is not locally rigid. This proves the classification. \(\square\)

## Index residues forced on levels divisible by 1001

For every prime \(p>4\),
\[
B(n)=\binom{n+4}{4}=\frac{(n+1)(n+2)(n+3)(n+4)}{24},
\]
and \(24\) is invertible modulo \(p\). Hence
\[
p\mid B(n)\quad\Longleftrightarrow\quad
n\equiv-1,-2,-3,-4\pmod p.
\]
If \(1001\mid D\), the local rigidity theorem forces \(B(a),B(b)\) to be divisible by each of 7, 11, and 13. Thus every index in every admissible representation lies in one of exactly \(4^3=64\) residue classes modulo 1001, namely the CRT combinations of \(\{-1,-2,-3,-4\}\) at each prime. The C++ finite census exploits this necessary condition directly by filtering \(1001\mid B(n)\).

## Higher prime powers add no further local rigidity

For each \(p\in\{3,5,7,11,13\}\), the map
\[
f(n)=A(n)^2
\]
is locally surjective onto the full residue class \(1\pmod p\): for every \(k\ge1\) and every \(u\pmod{p^k}\) with \(u\equiv1\pmod p\), there exists \(n\pmod{p^k}\) such that \(f(n)\equiv u\pmod{p^k}\).

For \(p\in\{5,7,11,13\}\), \(f(n)=1\pmod p\) has the four roots
\[
n\equiv-1,-4,-2,-3\pmod p,
\]
coming from \(A(n)-1=(n+1)(n+4)\) and \(A(n)+1=(n+2)(n+3)\). At these roots
\[
f'(n)=2A(n)(2n+5)\equiv 6,-6,-2,2\pmod p,
\]
all nonzero. For \(p=3\), the root \(n=0\) is simple instead: \(f(0)=25\equiv1\pmod3\) and \(f'(0)=50\not\equiv0\pmod3\). Starting from the indicated simple root, the usual one-step Hensel correction
\[
f(n+t p^k)\equiv f(n)+t p^k f'(n)\pmod{p^{k+1}}
\]
allows the next digit to be chosen arbitrarily to match any prescribed lift of 1. Induction proves the claim.

In particular, for every \(t\pmod{p^{k-1}}\), both residues \(1+pt\) and \(1-pt\) occur as values of \(f\pmod{p^k}\). Reducing any solution modulo p first forces each coordinate to be 1 mod p, so these are in fact **all** the local square-residue pairs:
\[
(1+pt,1-pt),\qquad t\pmod{p^{k-1}}.
\] Thus divisibility of \(D\) by higher powers \(p^k\) does not force the two squares individually to remain 1 modulo \(p^k\). The useful rigidity is exactly the first-level mod-p collapse; scanning higher p-adic exponents for a stronger coordinate restriction is another dead end for these primes.
The complementary statement holds for every \(p\ge17\): the explicit nontrivial points for \(17\le p\le67\), and the Hasse-Weil points for \(p\ge71\), lie on the smooth curve \(C_p\) (smoothness was proved above for all \(p>7\)). At each such point at least one partial derivative is nonzero, so the multivariable Hensel lemma lifts it to a nontrivial solution modulo every \(p^k\). Therefore the complete odd-prime-power picture is: only the first-level mod-p equation for \(p\in\{3,5,7,11,13\}\) forces both squares to be 1; no higher prime power, and no prime \(p\ge17\), restores that collapse.


## Exact collisions satisfying all three nontrivial local restrictions

The simultaneous restrictions at 7, 11, and 13 do **not** eliminate collisions. Three exact double levels divisible by 1001 have been found:
\[
\begin{array}{c|r|c|c}
h&D&(a,b)&(c,d)\\
\hline
50{,}000&223{,}141{,}174{,}815{,}749{,}190&(15{,}649,47{,}968)&(30{,}754,45{,}954)\\
150{,}000&11{,}491{,}171{,}462{,}432{,}636{,}975&(65{,}713,126{,}629)&(92{,}441,119{,}326)\\
250{,}000&154{,}698{,}782{,}943{,}019{,}725{,}410&(39{,}036,246{,}804)&(168{,}398,232{,}228)
\end{array}
\]
Every displayed pair satisfies \(h/100\le a\le b\le h\) and \(a+b>h\), and the two binomial sums in each row equal the displayed \(D\) exactly. In every case \(1001\mid D\), hence all four \(B(n)\) values are divisible by 1001 and all four Gaussian coordinates are \(\pm1\) modulo each of 7, 11, and 13.

The primitive rational rotation parameters recovered from the gcd formulas are respectively
\[
(p,q)=(1001,159),\quad(40593,5668),\quad(276815,64681).
\]
The four factors \((p,q,p-q,p+q)\) allocate the required primes in different ways:
- At \(h=50{,}000\), \(7\cdot11\cdot13\mid p\) and \(5\mid p+q=1160\).
- At \(h=150{,}000\), \(7\mid p\), \(13\mid q\), and \(5\cdot11\mid p-q=34925\).
- At \(h=250{,}000\), \(5\cdot7\cdot11\mid p\) and \(13\mid p-q=212134\).

Thus the combined necessary condition \(5005\mid pq(p-q)(p+q)\) is met in three distinct ways. This is an exact counterexample to any proposed argument that the three local rotation restrictions alone rule out double representations. It is not a counterexample to a uniform multiplicity bound; all three levels have multiplicity at least two, as the existing Pell family already shows.

For the first level, the exact Gaussian coordinates are
\[
z_1=244{,}969{,}451+2{,}301{,}168{,}869i,\qquad
z_2=945{,}962{,}291+2{,}111{,}999{,}891i,
\]
and
\[
z_1=(1001+159i)(594871+2204380i),\quad
z_2=(1001-159i)(594871+2204380i),
\]
with \(\gcd(594871,2204380)=19\). The exact Python regression checks all three collisions, their height conditions, their divisibility by 1001, and their primitive gcd-recovered rotations.

A separate exhaustive finite census over the **larger superset** of all \(0\le a\le b\le h\) with \(a+b>h\) and \(1001\mid B(a),B(b)\) checks 2.55m, 10.21m, 22.99m, 40.87m, and 63.87m pairs at heights 50k, 100k, 150k, 200k, and 250k respectively. The repeated-level counts are 1, 0, 1, 0, 1, with maximum multiplicity 2 throughout; there is no triple in this finite superset. The exact reproducible C++ census is `sims/awan_1001_census63.cpp`. This is finite evidence only, not a proof of absence of triple levels.

## Relevance to the binomial-four pair-sum problem

If \(B(n)=\binom{n+4}{4}\), then
\[
A(n)^2=24B(n)+1.
\]
For a level \(B(a)+B(b)=D\) with \(p\mid D\), one has \(A(a)^2+A(b)^2=2\pmod p\). The theorem shows that the only odd primes that can force both coordinates to be \(\pm1\) by this one-prime residue test are 3, 5, 7, 11, and 13. The p=3 and p=5 restrictions are group-theoretically trivial; p=7,11,13 each force pairwise Gaussian rotations into an order-four subgroup of a larger norm-one group.

This closes the search for additional primes using this *same local criterion*: do not spend further effort scanning larger primes for another single-prime collapse. Any stronger global result must combine the three nontrivial local restrictions with exact Gaussian prime-allocation and source-admissibility constraints, or use a genuinely different idea. No uniform \(O(1)\) multiplicity bound, counterfamily, or original-problem solution is claimed.


Finite cases are kernel-checked in `sims/AwanLocalPrimeSmall.lean`.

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

## Exact collision satisfying all three nontrivial local restrictions

The simultaneous restrictions at 7, 11, and 13 do **not** eliminate collisions. At height \(h=50{,}000\), the exact level
\[
D=223{,}141{,}174{,}815{,}749{,}190
\]
has the two admissible representations
\[
( a,b )=(15{,}649,47{,}968),\qquad
( c,d )=(30{,}754,45{,}954).
\]
The four binomial values are respectively
\[
\begin{aligned}
B(15649)&=2{,}500{,}417{,}996{,}801{,}725,\\
B(47968)&=220{,}640{,}756{,}818{,}947{,}465,\\
B(30754)&=37{,}285{,}193{,}999{,}748{,}695,\\
B(45954)&=185{,}855{,}980{,}816{,}000{,}495,
\end{aligned}
\]
and each pair sums exactly to \(D\). All four values are divisible by 1001, as is \(D\). Thus all four Gaussian coordinates are \(\pm1\) modulo each of 7, 11, and 13, exactly as required by the local theorems.

The exact Gaussian coordinates are
\[
\begin{aligned}
z_1&=244{,}969{,}451+2{,}301{,}168{,}869i,\\
z_2&=945{,}962{,}291+2{,}111{,}999{,}891i.
\end{aligned}
\]
Their primitive rational rotation parameters, recovered by the gcd formulas below, are
\[
(p,q)=(1001,159),\qquad (p,q,p-q,p+q)=(1001,159,842,1160).
\]
Indeed, \(7\cdot11\cdot13=1001\mid p\) and \(5\mid p+q\), so the combined necessary condition \(5005\mid pq(p-q)(p+q)\) is met. More explicitly,
\[
z_1=(1001+159i)(594871+2204380i),\quad
z_2=(1001-159i)(594871+2204380i),
\]
with \(\gcd(594871,2204380)=19\). This is an exact counterexample to any proposed argument that the three local rotation restrictions alone rule out a double representation. It is not a counterexample to a uniform multiplicity bound; the level has multiplicity at least two, as the existing Pell family already shows.

The exact Python regression now checks both this collision and the finite prime classification.

## Relevance to the binomial-four pair-sum problem

If \(B(n)=\binom{n+4}{4}\), then
\[
A(n)^2=24B(n)+1.
\]
For a level \(B(a)+B(b)=D\) with \(p\mid D\), one has \(A(a)^2+A(b)^2=2\pmod p\). The theorem shows that the only odd primes that can force both coordinates to be \(\pm1\) by this one-prime residue test are 3, 5, 7, 11, and 13. The p=3 and p=5 restrictions are group-theoretically trivial; p=7,11,13 each force pairwise Gaussian rotations into an order-four subgroup of a larger norm-one group.

This closes the search for additional primes using this *same local criterion*: do not spend further effort scanning larger primes for another single-prime collapse. Any stronger global result must combine the three nontrivial local restrictions with exact Gaussian prime-allocation and source-admissibility constraints, or use a genuinely different idea. No uniform \(O(1)\) multiplicity bound, counterfamily, or original-problem solution is claimed.

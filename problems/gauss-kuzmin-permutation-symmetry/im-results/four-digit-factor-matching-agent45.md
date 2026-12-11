# Four-digit factor-matching sector of Conjecture 5(ii)

Agent 45, 2026-12-11. A partial solution, not a resolution of the full exponent conjecture.

## Theorem
Let f_mat(N) count four-element subsets of {1,...,N} admitting a nonreversal equal-frequency pair of orderings for which either (i) the orderings differ by a transposition, up to reversing either, or (ii) at least one of the two characteristic unordered factor pairs below agrees. Then for every epsilon>0,
f_mat(N)=O_epsilon(N^{1+epsilon}).
In fact the nonadjacent transposition family alone supplies Omega(N) sets, so log f_mat(N)/log N tends to 1. This isolates the unresolved part of Conjecture 5(ii) to three relative path types, with both characteristic factorizations unmatched.

The source is Singh–Zhang–Hildebrand, *An Elementary Characterization of the Gauss–Kuzmin Measure in the Theory of Continued Fractions*, INTEGERS 25 (2025) A89, Conjecture 5(ii). The companion proof generic-permutation-rigidity-agent45.md resolves the weaker density-zero formulation; it does not give the present near-linear bound.

## Characteristic factors
Write abcd for the ordered tuple (a,b,c,d), not a product in this notation. In formulas put
q=abcd+ab+ad+cd+1, p=bcd+b+d, r=abc+a+c, s=bc+1,
A=q+p, B=q+r, R=q+p+r+s, D=AB.
The determinant identity gives qR=D+1. Frequencies of four-digit strings agree exactly when D agrees. Reversal exchanges A and B, leaving q,R fixed. In particular either unordered pair {A,B} or {q,R} determines D.

All digits below are positive, pairwise distinct and <=N. Up to reversing either path, interchanging the two paths and consistently renaming the digits, the six comparisons with abcd are abdc, acbd, adcb, acdb, badc, bdac. This follows by listing the 11 remaining reversal classes: abdc and bacd form one orbit, acbd one, adcb and cbad one, acdb/adbc/bcad/cabd one, badc one, and bdac one. The algebraic identities used below are in the accompanying GKFour45.lean (19 named declarations, strict Lean pass, only standard axioms).

## 1. Transposition sector

For abdc the difference of the D values is
(c-d)[T(cd+1)-a(a+1)(c+d+1)],
where T=a(a+1)b^2-(2a^2-1)b-2a.
For b=1, T=1-a^2-a<0; for b>=3, T>=3a^2+7a+3>3a(a+1), since T increases for b>=3. But (c+d+1)/(cd+1)<=3/2, by 3cd-2c-2d+1>=0. Hence only b=2 is possible. Its exact equation is
2(cd+1)=a(c+d+1), equivalently (2c-a)(2d-a)=a^2+2a-4.
The right side is never zero for integral a>=1. For each a the signed divisor pairs of this integer (size O(N^2)) give O_epsilon(N^epsilon) possibilities, by the elementary divisor bound (retuning epsilon). This proves the claimed bound for this sector.

For acbd the difference factors as (a-d)(b-c) times
2abcd+abc+ab+ac+2ad+a+bcd+bc+bd+b+cd+c+d+3,
which is strictly positive in the domain, so no collision is possible.

For adcb the difference is c(b-d)[c(Tbd-b-d-1)+T(b+d)-2], with T=a^2-a-1.
If a=1 both terms in the bracket are negative. If a>=3, T>=5 and both are positive for distinct b,d (5bd-b-d-1>=0 follows already from b,d>=1, and is strict). If a=2, T=1 and b,d>=3 again makes the bracket positive. Thus one of b,d equals 1, the other equals 2c+1. Conversely that equation suffices. The exact unordered family is {1,2,c,2c+1}, c>=3, up to the digit bound. It contains floor((N-1)/2)-2 sets for N>=7.

## 2. Cyclic relative type acdb

Write Delta for value at abcd minus value at acdb. Then
Delta q=(a-b)d+c(d-a), Delta R=Delta q+c(a+1)(b-d).
Since R>q for each ordering, matching {q,R} requires both differences zero, impossible as b!=d.

Direct matching A=A', B=B' implies
d(d-b)=(d-a-1)(d-c), ac(d-b)=-2(d-c).
Eliminating the nonzero differences gives 2d=ac(a+1-d). Thus d<=a, and distinctness gives d<=a-1, making RHS>=2ac>=2a>2d, impossible.

Crossed matching A=B', B=A' implies
c(d-a)=(a-b)[d(c-1)+1], c(b-1)(d-a)=(a-b)(d+1).
Cancel a-b to obtain (b-1)[d(c-1)+1]=d+1. Here b=1 is impossible, c>=3 makes LHS too large, and c=2 forces b=2. Thus c=1 and b=d+2, a=d+1. Conversely substitution gives the crossed match. The family has O(N) possibilities.

## 3. Opposite cut badc

Delta q=ad-bc, Delta R=bc(a+d)-ad(b+c).
Matching {q,R} forces equal products and sums for pairs {a,d} and {b,c}, impossible.

Crossed matching of A,B implies d(b-1)(a-c)=c(d-b) and c(a-1)(d-b)=d(a-c). Distinctness gives (a-1)(b-1)=1, impossible.

Direct matching implies
(b-a)[d(c-1)+1]=(b+1)(c-d),
(c-d)[b(a-1)+1]=(d+1)(b-a).
Multiplication and cancellation gives [d(c-1)+1][b(a-1)+1]=(b+1)(d+1).
If a,c>=2, both factors on the left are at least the corresponding factors d+1,b+1, so equality forces a=c=2. If a=1, the second equation gives c=b(d+1)-1, and the product relation gives d(c-b-2)=b, hence b(d^2-1)=3d. Here d>=2; d=2 forces b=2=d, d=3 gives 9/8, and d>=4 gives b<1. The case c=1 is symmetric by exchanging (a,b,c,d) with (c,d,a,b), which exchanges the two direct equations up to sign. No factor match survives.

## 4. Crossed disjoint type bdac: matched D factors

Put m=ad, n=bc, x=a+d, y=b+c, alpha=a-d, beta=b-c. Direct matching implies
n alpha=(m+2) beta,
n(x-2)-m(y-2)+2 alpha beta=0.
Crossed matching reduces to direct by taking the reference path to be the reversal of bdac, namely (c,a,d,b), and the other path to be abcd. This remains the same relative type. Reversing both orderings preserves the type and direct matching, and changes the signs of both alpha,beta, so assume alpha,beta>0.

First assume all digits >=2. Put U=1-2/a, V=1-2/d, S=1-2/b, T=1-2/c, all nonnegative. The equations give U-V>S-T and UV-ST=4 alpha beta/(mn)>0. Consequently U>S (otherwise V<T and UV<=ST), so a>b. If d<c, the difference alpha/m-beta/n=2beta/(mn) yields
a(c-d)/c+d(a-b)/b=2(1/c-1/b).
The left side is at least a/c>2/c (a>=4), contradicting the right side. Hence d>c.

Let h=a-b>0, k=d-c>0. The direct equations imply
hcd-kab=2beta,
hd(c-2)+kb(a-2)=2alpha beta.
Substitution yields
k=beta(a-d-1+2/c)/(ab(1-1/c-1/a)).
The fraction 1-1/c-1/a is >=1/4; the numerator is strictly less than ab. Hence k is 1,2 or 3. Fix c and k and eliminate a from the two equations after substituting d=c+k. The two equations are linear in a; their resultant (up to nonzero sign and factor) in b is respectively
k=1: (-2c-2)b^2+(2c^3+4c^2+3c-2)b-c^4-3c^3-2c^2+2c,
k=2: (c^2-2c-4)b^2+(2c^3+7c^2+6c-4)b-c^4-5c^3-6c^2+4c,
k=3: (2c^2-8)b^2+(2c^3+10c^2+11c-6)b-c^4-7c^3-12c^2+6c.
These are nonzero: the quadratic coefficient is nonzero except k=3,c=2, when the linear coefficient is 72. At most two b values occur. The first equation is linear in a, with constant -nd-2beta<0, so at most one a occurs per b. Thus O(N) possibilities.

If a digit equals 1, the only possibilities under alpha,beta>0 are d=1 or c=1. For d=1 and c>=2, bc(a-1)=(a+2)(b-c) gives 2(a-1)<a+2, hence a=2 or 3; for each b the equation determines c (the coefficient b(a-1)+a+2 is positive). For c=1,d>=2, b(a-d)=(ad+2)(b-1), whose RHS is at least (2a+2)(b-1)>=b(a+1), a contradiction. This establishes O(N) direct or crossed matched-D cases.

## 5. Crossed disjoint type bdac: matched D+1 factors

The equal q and R equations are
m-n+alpha beta=0, alpha beta+nx-my=0.
Thus alpha=(n-m)/beta, x=(m(y+1)-n)/n. Using x^2-alpha^2=4m and z=beta^2=y^2-4n gives
z(m(y+1)-n)^2-n^2(n-m)^2-4mn^2z=0.
As a quadratic in m its coefficients are
A0=z(y+1)^2-n^2,
B0=-2nz(y+1)+2n^3-4n^2z,
C0=n^2(z-n^2).
Its discriminant equals 4n^3z^2(5n+4y+4); the identity is certified in Lean. For an integer root m this is a square (even if A0=0, by the identity (2A0m+B0)^2=B0^2-4A0C0). Since n,z>0, it follows that n(5n+4y+4) is a square. Also C0<0, because |b-c|<bc, so the quadratic is not identically zero and has at most two roots.

Write the square equation as
w^2=L c^2+M c, L=b(5b+4), M=4b(b+1).
Completing the square gives X^2-LY^2=M^2, X=2Lc+M, Y=2w.
For each fixed b<=N, the number of such c<=N is O_epsilon(N^epsilon), uniformly in b. Here is a proof of the required uniform generalized Pell bound. All X,Y,sqrt(L),M are polynomially bounded in N. If L is a square, factor (X-sqrt(L)Y)(X+sqrt(L)Y)=M^2 and count signed divisors. Otherwise work in the ring of integers of the real quadratic field Q(sqrt(L)). The algebraic integer X+Y sqrt(L) has norm M^2, so the norm of its principal ideal is M^2. The number of integral ideals of this norm is at most tau(M^2)^2, uniformly in the field: each rational prime has at most two primes above it, and at most (v_p(M^2)+1)^2 exponent pairs. Within any one principal ideal, two generators of norm M^2 differ by a norm-one unit. Both absolute embeddings of our generators are bounded above by N^C and below by N^{-C} for an absolute C (use their norm M^2>=1). Distinct positive absolute values of norm-one units are multiplicatively separated by at least (3+sqrt(5))/2: choose the sign so the first embedding is positive, then a unit with first embedding >1 has integral trace >=3. Thus there are O(log N) possible absolute first embeddings per ideal and at most two signs. The divisor bound, with epsilon adjusted, absorbs the logarithm and gives the asserted uniform count. This argument uses unique factorization of ideals in rings of integers, not element factorization, and makes no class-number or regulator assumption.

For each b,c there are at most two m and then alpha,x uniquely determine a,d. Summing over b proves O_epsilon(N^{1+epsilon}) matched-D+1 cases. This sector is nonempty even when D factors differ: (4,8,6,20) and (6,4,20,8) have {q,R}={4073,5312} but {A,B}={5061,4275} and {4725,4579}, respectively.

## Conclusion and limitations
The finite union of these sectors proves the theorem. The exact remaining question is whether collisions in acdb, badc or bdac with BOTH characteristic factor pairs different have O_epsilon(N^{1+epsilon}) distinct sets, or a counterexample to the full exponent conjecture. This proof neither assumes nor establishes their absence. An exhaustive small census through N=120 found 216 sets (matching the paper); it motivates factor matching but cannot justify a global classification. The theorem uses only symbolic identities, elementary divisor counting and the uniform quadratic-ideal argument, not the census.

Verification: GKFour45.lean was run with Lean 4.36.0-rc2 and --error=hasSorry. Nineteen exact algebraic identities passed; #print axioms reports only standard axioms. The inequalities, orbit bookkeeping, divisor/Pell argument and final asymptotic are presented as mathematical prose, not kernel-certified in full. Independent review and priority check remain pending.

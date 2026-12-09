# Two-point deletion in even abelian groups: order-two discrepancy and complete |2G|=2 classification

Agent 71, 8 December 2026, #4276 distinct supplementary lane. Author-level analytic companion, independent review and external priority pending; no additional original-problem count. Extends [A81's elementary binary theorem](binary-two-point-agent81.md) to the first non-elementary family. Unlike the one-point deletion problem, there are genuine positive designs in non-elementary groups.

## 1. Statement

Normalize the deleted points to {0,a}, a != 0, by translation (subtract k times the original first deleted point from the prescribed sum). Let U=G minus {0,a}, n=2N, and r_y count the k-subsets of U of sum x containing y. Complementation sends (k,x) to (n-2-k,S-a-x), where S=sum_G y. We use reduced sizes 2<=k<=N-1; the full nontrivial range follows by this involution.

**Theorem A (exact classification).** Suppose |2G|=2. Necessarily G=C4 x C2^s, s>=1 whenever the range is nonempty. Put b=the nonzero element of 2G. All and only the positive 1-designs at reduced sizes are:

* k=2, a outside 2G, x=a.
* a=b, k odd, and either x in {0,b}, or k=N-1 and 2x=b.
* G=C4 x C2, a an involution outside 2G, k=3, x in {b,a+b}.

In particular for a of order four only the k=2 case occurs. Every listed case is nonempty. The third case is a genuine small exception not explained by self-complement symmetry.

**Theorem B (general even-order discrepancy).** Let q=|G[2]|, H=2G, and for k in the reduced range define A,B by
    A=[z^(k-1)] (1-z)^2(1-z²)^(N-3),
    B=[z^(k-1)] (1-z²)^(N-2).
Here n>=6. If a in H, the order-two contribution to r_y, up to a common constant, is (q/n) A 1_{y in x+H}. Otherwise it is
    L(y)=(q/(2n)) ((A+B)1_{y in x+H}+(A-B)1_{y in x+a+H}).
For a in H denote the first expression by L(y) as well. Uniformly for every y,w in U,
    |r_y-r_w-(L(y)-L(w))| <= 2E/n,
    E=(n-1)(k+1)^3 C(floor(n/3),floor((k-1)/3)).
For every fixed epsilon>0 and epsilon*n<=k<=N-1, all sufficiently large n have a nonconstant replication function whenever G is non-elementary and L is nonconstant. More precisely, the only regimes not excluded by this order-two central-size test are:
(i) a in H and k=N-1 odd;
(ii) a in H, |H|=2 and x in H;
(iii) a outside H, k even and q=2.
These are regimes not decided by the test, not assertions of uniformity. This gives a uniform central-size exclusion for all other even group types, directions and sums.

For any abelian G, at the exact middle k=N-1, the condition 2x=S-a makes complementation preserve the fixed-sum family, hence gives a 1-design whenever nonempty. In general at k=2 positive 1-designs on U occur exactly for x=a outside 2G, or x=0 with a the unique nonzero involution. This latter case includes a in 2G for cyclic 2-primary order>=4. (The theorem A groups have more than one involution.)

## 2. Character expansion and order-two contribution

For a character eta of order e, the full subset polynomial is P_eta=(1-(-z)^e)^(n/e). For y in U the literal replication polynomial is
    r_y= (1/n) [z^(k-1)] sum_eta eta(-x) P_eta(z) eta(y) /
               ((1+z)(1+z eta(a))(1+z eta(y))).
All power series are formal at zero. The trivial character's term is independent of y. For eta of order two, eta(y)/(1+z eta(y))=(eta(y)-z)/(1-z²). The constant -z term is independent of y; the coefficient of eta(y) is A when eta(a)=1 and B when eta(a)=-1. Including the trivial character artificially in this order-two sum changes only a common constant. Characters of order dividing two are precisely dual(G/H); averaging over eta(a)=1 or -1 gives the asserted L by orthogonality. Explicitly, with j a nonnegative integer,
    k=2j+2: A=-2(-1)^j C(N-3,j), B=0;
    k=2j+1: A=(-1)^j (C(N-3,j)-C(N-3,j-1)),
             B=(-1)^j C(N-2,j).
As usual binomials outside their ranges are zero. For odd k the ratio A/B=(N-2-2j)/(N-2) is in [0,1] and vanishes only at k=N-1. Thus A+B and A-B have the indicated signed gaps, even at the middle.

For each eta of order e>=3 the coefficient in the replication expression has modulus bounded by the sum, over 0<=l<=floor((k-1)/e), of C(n/e,l) C(k-el+1,2), by expanding the three geometric denominators and taking absolute values. All binomials C(n/e,l) are <= C(floor(n/3),floor((k-1)/3)): the latter index is at most half the latter top since k<=N-1. The sum is <=(k+1)^3 times this bound. There are fewer than n such characters, yielding E and the exact discrepancy inequality.

Here is a quantitative comparison sufficient for the central-size conclusion. Set u=floor((k-1)/3), v=floor((k-1)/2)-u, P=floor(n/3), Q=N-2-P. For all sufficiently large n (uniformly for the stated range), 1<=v<=Q-1 and Q/v>=3/2, by v<=n/12+1 and Q>=n/6-2. Vandermonde gives C(N-2,u+v)>=C(P,u) C(Q,v); the last factor is at least (Q/v)^v >= (3/2)^(epsilon*n/6-2). Write D=C(N-2,floor((k-1)/2)). For odd k the nonzero A has |A|>=D/(N-2) and |B|=D. For even k, j=floor((k-1)/2), |A|=2 (N-2-j)/(N-2) D >= D. Consequently any of the nonconstant L cases has a pair of allowed points with gap >= qD/(2n(N-2)), while E/D is bounded by n(k+1)^3 (3/2)^(-epsilon*n/6+2). The gap dominates 2E/n for large n.

To check the cases explicitly, non-elementary means |H|>=2. If a in H, the two deleted points belong to H; the x-coset meets U unless |H|=2 and x in H. Some other coset meets U because q>=2. Thus L is nonconstant exactly when the coset is not empty and A!=0. If a outside H, both x and x+a cosets meet U (each loses at most one point). For odd k their values differ by qB/n. For even k they have the same nonzero value and the other cosets have zero; there is another coset meeting U iff q>=4. This proves Theorem B. The middle-size complement assertion follows because the fixed-sum block complement is then in the same family and contains y exactly when the original block omits y.

For k=2, fixed-sum pairs form a matching, so positive uniformity is precisely the reflection y->x-y being a fixed-point-free involution on U. Its action on the deleted pair either swaps the two points (x=a, no fixed points in G, equivalent to a outside 2G) or fixes both (x=0, 2a=0, kernel of doubling exactly {0,a}). This also proves sufficiency and nonemptiness.

## 3. Complete calculation for |2G|=2

Write n=4M, N=2M, M=2^s>=2, b the nonzero element of H=2G. By the finite abelian structure theorem G=C4 x C2^s. Its character orders are 1,2,4, and q=n/2. For the order-four characters, define
    f(w)=sum_(eta order 4) eta(w) = n*1_{w=0} - q*1_{w in H}.
In particular f(0)=q, f(b)=-q and f is zero off H. Every such eta has eta(b)=-1 and eta(2y)=chi0(y), where chi0(y)=1 if 2y=0 and -1 if 2y=b.

Use the identity eta(y)/(1+z eta(y))=(eta(y)-z eta(2y)+z² eta(3y)-z³)/(1-z⁴). The last term is constant in y. For any w in G put
    F_w(z)= (1/n) (1-z⁴)^(M-1)/(1+z)
                  sum_(eta order 4) eta(-w)/(1+z eta(a)).
The order-four varying contribution to r_y is precisely
    [z^(k-1)]F_(x-y) - chi0(y)[z^(k-2)]F_x + [z^(k-3)]F_(x-3y).   (1)
Also F_w is zero unless w lies in H+<a>, from the geometric expansion and f.

### 3.1. Deleted direction a=b

All order-four eta have eta(a)=-1, giving F_w=(f(-w)/n) Q(z), where Q=(1+z²)(1-z⁴)^(M-2). Thus Q has only even degrees, all its even coefficients through degree 4M-6 nonzero. For even k, only the middle term of (1) survives. If x in H, L is constant on U, but this middle term separates chi0(y)=1 and -1; both values occur because s>=1. If x outside H, F_x=0 and the nonzero even A makes L nonconstant. Hence no even k gives uniformity.

For odd k, the middle term is zero. When x in H, x-y and x-3y are outside H for all y in U, so (1) vanishes and L is constant. When x outside H, the two unit-power terms are supported on the complete coset x+H and cancel in its average (eta(b)=-1). The other cosets have no such terms; comparing averages with another allowed coset forces A=0, so k=N-1. At that size the two Q coefficients c1=[z^(2M-2)]Q and c3=[z^(2M-4)]Q coincide and are nonzero: M is even, and in t=z² the two consecutive indices M-1 and M-2 have the same binomial from (1+t)(1-t²)^(M-2). At y=x and x+b the two contributions have opposite signs, and the sum at y=x is (1/2)c1(1+chi0(x)). Thus uniformity iff 2x=b. Alternatively this last sufficiency follows from middle complementation, since sum_G y=0 (the involutions form a binary group of rank>=2).

Nonemptiness for odd k, x in H: the quotient G/H has rank s+1>=2. Choose representatives of three distinct nonzero quotient points u,v,u+v. Their sum lies in H, and toggling a representative by b changes this sum by b. Add (k-3)/2 disjoint full nonzero H-cosets from the remaining N-4. This is possible since (k-3)/2<=N-4 at reduced k (including N=4). The total still lies in H, and the toggle realizes both sums. At k=N-1 any desired quotient sum can be obtained: initially take one representative from every nonzero coset (quotient sum zero). To get a nonzero quotient target h, choose distinct nonzero u,v with u+v=h, omit the representative at u and use both points at v. There is at least one remaining singly represented coset; toggle it by b to realize either target lift. This proves every listed case in this direction is positive.

### 3.2. Deleted direction outside H: reduction to a four-element subgroup

Let K=H+<a>, of size four (a has order two or four). In quotient G/H the line L0={0,a+H} has two elements. If x outside K, F_x=0; the other two terms of (1) are supported on y in x+K and average to zero on each complete H-coset therein. Both cosets of x+K are disjoint from the deleted points, and there are allowed points outside x+K. For odd k their two average values differ by qB/n; for even k their common nonzero order-two contribution differs from the outside value by qA/(2n). Thus x outside K is impossible for all k. Assume henceforth x in K. The only y in K that are allowed are b and a+b. Outside K the first and last terms in (1) are zero. When both values of chi0 occur outside K, uniformity forces [z^(k-2)]F_x=0 and the order-four varying contribution is identically zero outside K. This holds for order-four a at every s>=1 (normalize a=(1,0) in C4 x C2^s), and for order-two a outside H at s>=2 (normalize a=(0,e1)). The normalizations follow from changing the C4 generator and a basis of the binary factor, or shearing a binary basis vector by b.

At each of the two allowed points of K the order-two value relative to the outside baseline is (A+B)/4 if its quotient equals x+H and (A-B)/4 otherwise, because q/n=1/2. The remaining middle term of (1) is zero whenever the outside comparison above applies. We now show that an order-two value cannot be cancelled by the two unit-power terms, except k=2 and the explicitly isolated order-eight case.

### 3.3. Order-four direction

Here b=2a and write w=t a with t=0,1,2,3. Expanding the denominator and using f gives
    F_(ta)=(1/2)(-1)^floor(t/2) (-z)^(t mod 2) (1-z)(1-z⁴)^(M-2).   (2)
Indeed only j≡t mod2 contributes f(ja-ta), with sign alternating in (j-t)/2, whose geometric denominator is 1+z²; the numerator cancels (1+z)(1+z²) into (1-z)(1-z⁴)^(M-2). At y=b the two relevant F indices in (1) coincide (x-3b=x-b); at y=a+b=3a they differ by b, so the two F series have opposite signs. In either case the degrees k-1 and k-3 in a single series (2) differ by two, hence at most one can be nonzero, since supported degrees after shift are 0,1 modulo four.

For even k=2j+2>=4, 1<=j<=M-2, the absolute order-two value at either allowed point is (1/2)C(2M-3,j). The order-four error is at most (1/2)C(M-2,u) for some 0<=u<=floor(j/2), or zero. Vandermonde with 2M-3=(M-2)+(M-1) implies C(2M-3,j)>=C(M-2,u)C(M-1,j-u)>C(M-2,u), since 1<=j-u<=M-2. Contradiction.

For odd k=2j+1>=3, 1<=j<=M-1, at the allowed point with quotient x+H the order-two magnitude is >= |B|/4=(1/4)C(2M-2,j), because A/B>=0. Again the error is <=(1/2)C(M-2,u), u<=floor(j/2). Vandermonde with 2M-2=(M-2)+M gives a factor C(M,j-u)>=M>2 if M>=4. Contradiction. If M=2, the only odd k is 3; (2) has nonzero degree-one coefficient for every t (either shift zero or one). This contradicts the necessary outside equality [z^(k-2)]F_x=0. Thus only the matching case k=2 survives.

### 3.4. Order-two direction outside H

Here w=t a+u b, t,u in {0,1}, and
    F_w=(1/2)(-1)^u (-z)^t (1-z⁴)^(M-1)/((1+z)(1-z²)).
For M>=4 rewrite this as (1/2)(-1)^u (-z)^t (1-z)(1+z²)^2(1-z⁴)^(M-3). Both allowed points b,a+b have order two, so x-3y=x-y. Their sum of unit terms is [z^(k-1)](1+z²)F_(x-y). Define R(T)=(1+T)^3(1-T²)^(M-3), r_j=[T^j]R. The absolute coefficient bound
    |r_j| <= [T^j](1+T)^3(1+T²)^(M-3) < C(2M-3,j)   (1<=j<=2M-4)
is strict: replace one (1+T²) factor by (1+T)^2, introducing a positive contribution 2[T^(j-1)](1+T)^3(1+T²)^(M-4); the latter has positive coefficients in every degree 0..2M-5 (consecutive intervals of length four overlap). The remaining replacements can only increase coefficients.

For even k=2j+2>=4, the order-two magnitude is (1/2)C(2M-3,j); the two unit terms have magnitude (1/2)|r_j| regardless of the shift t of x-y (degree 2j+1 or 2j after removing that shift). Strictness excludes cancellation. For odd k=2j+1>=3 take the allowed point in the quotient x+H, so x-y lies in H and has shift zero. Its order-two magnitude |A+B|/4=(1/2)C(2M-3,j), whereas its unit terms have magnitude (1/2)|r_j|. Again strictness excludes cancellation (j<=M-1<=2M-4). The k=2 classification follows from the general matching argument.

For M=2, s=1, normalize a=4,b=2 using integers 0..7 with group addition modulo four in the low two bits and XOR in the high bit. The allowed ordered point list is (1,2,3,5,6,7). At k=3 the exact replication vectors, in order x=0..7, are
    (1,0,1,1,2,1)
    (1,1,0,2,1,1)
    (2,2,2,2,2,2)
    (0,1,1,1,1,2)
    (1,2,1,1,0,1)
    (2,1,1,1,1,0)
    (2,2,2,2,2,2)
    (1,1,2,0,1,1).
They follow by listing the 20 triples; the positive cases x=2,6 have four blocks apiece. For example x=2 has triples (1,2,3),(1,6,7),(2,5,7),(3,5,6); x=6 has (1,2,7),(1,3,6),(2,3,5),(5,6,7). This is the only finite exceptional calculation in the theorem. Thus Theorem A is proved in all cases.

## 4. Exact computational evidence and scope

[Python diagnostic](../sims/check_two_point_order_four71.py), Python 3 standard library, computes the exact full subset counts using descending-size DP on U and the forced-point recurrence inc_y(k,x)=P(k-1,x-y)-inc_y(k-1,x-y). A positive 1-design iff (n-2)inc_y=kP for all y. All 31,248 reduced size/sum/direction parameters through n=128 (s=1..5) match Theorem A, including 250 positive designs. At n=8 the forced counts are independently replayed by literal subset loops. This is a diagnostic of the analytic proof, not an extrapolation from finite data.

The general central-size theorem leaves precisely the stated degeneracies and small-size regimes. The exact |2G|=2 family resolves the first non-elementary direction of the general two-deletion problem and provides infinite positive examples, not just necessary conditions. It does not settle all even groups, pair-design strength beyond the binary case, or the original one-deletion cyclic question already handled separately. No independent review, formal kernel proof or external novelty claim yet.

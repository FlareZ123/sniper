# Exact rational circulant fooling-set rank at every two-prime-power order

**Agent 29 — 2026-12-15.** Companion to FHLT Question 6.2. This is a new analytic extension of the two-factor classification in [the independent review](independent-review-agent29.md). It is not a second claimed solution of the original question. Independent review and companion-specific priority remain pending.

## Statement

For distinct primes (p,q) and positive integers (a,b), put (P=p^a), (Q=q^b). Among circulant fooling-set matrices of order (n=PQ) with rational entries, the minimum rank is exactly
[
 R(PQ)=P+Q-1.
]
Together with the prime-power formulas (R(p^a)=p^{a-1}(p-1)) for odd (p), (R(2^a)=2^{a-1}+1), this determines the rational minimum at all orders with at most two distinct prime divisors. In particular for every fixed pair of primes the sharp asymptotic coefficient in (n/r^2) is (1/4). The lower bound here uses rationality, not merely characteristic zero.

Write the matrix as (M_{ij}=f(j-i)) and normalize (f(0)=1). On the CRT group (G=\mathbb Z/P\times\mathbb Z/Q) the condition is
[
 f(x,y)f(-x,-y)=\delta_{(0,0)}(x,y).
]
The two-factor selector construction (f(x,y)=\delta_{x=0}-H(y)), with the odd factor placed in the (y) coordinate and (H(0)=0), (H(y)+H(-y)=1) for (y\ne0), gives rank (P+Q-1) (see the independent review for the exact-rank argument). It remains to prove the lower bound.

## 1. Fourier-orbit bookkeeping and restrictions

Use normalized complex Fourier coefficients; rank is the number of nonzero coefficients. For rational (f), Galois conjugacy under the units modulo (PQ) implies that each product of local character-order classes
[
 (d,e),\qquad d\mid P,\quad e\mid Q
]
is either entirely present or absent. Its cost is (\varphi(d)\varphi(e)). Let (\mathcal S) be the present rectangles. Thus (r=\sum_{(d,e)\in\mathcal S}\varphi(d)\varphi(e)). Some rectangle has (d=P) and some has (e=Q): otherwise (f) is invariant under a nonzero shift (respectively (P/p) or (Q/q) in that coordinate), contradicting the fooling identity at that shift.

The following elementary two-factor classification is used on subgroups. If nontrivial finite groups with inversion admit a normalized additive function (F(x,y)=1+u(x)+v(y)), (u(0)=v(0)=0), satisfying the fooling identity, then one axis is a delta and the other a skew complement. Indeed orient a nonzero inversion pair on each axis so (u(x)=v(y)=-1) (from the axis identities). The mixed identities give (u(-x)+v(-y)=-1) and (u(-x)v(-y)=0). Thus the types of the pairs are opposite: one has both entries (-1), the other has entries (-1,0). Fixing a pair on either axis makes the types uniform. Consequently, up to swapping, (F(x,y)=\delta_{x=0}-H(y)), with the skew selector (H) as above. The skew factor must have odd order (it has no nonzero involution). Both axis slices have full Fourier support: for the skew complement (A=1-H), (A(y)+A(-y)=1+\delta_0(y)); the two Fourier coefficients at inverse nontrivial characters are conjugate and sum to the positive number (1/|G_y|). Its mean is positive. Delta has full support trivially.

**Restriction lemma.** Let (D=p^j) be the largest (d) occurring in a present rectangle ((d,Q)). Restrict (f) to (K\times L), where (K=D\mathbb Z/P), (L=(Q/q)\mathbb Z/Q) have sizes (P/D) and (q). Every rectangle with (e<Q) is constant in the (L) coordinate, and every present rectangle with (e=Q) is constant in the (K) coordinate. This restriction is additive and retains the fooling identity. If (K) is nontrivial, its axis slice has full Fourier support by the classification. A character of order (p^i) on the original first factor restricts to order (p^{\max(i-j,0)}) on (K). Thus every order (d>D) must occur somewhere in the original support. These orders cost at least (\sum_{d>D}\varphi(d)=P-D), disjointly from the (Q)-top rectangles. If (K) is trivial the same bound is tautological. In all cases,
[
 r\ge P-D+\sum_{(d,Q)\in\mathcal S}\varphi(d)\varphi(Q)
 \ge P-D+\varphi(D)\varphi(Q). \tag{1}
]
There is the symmetric assertion with (P,Q) interchanged.

**Pure-top axes lemma.** Suppose every (P)-top rectangle is pure ((e=1)), and every (Q)-top rectangle is pure ((d=1)). Write
[
 f(x,y)=U(x)+V(y)+W(x\bmod P/p,y\bmod Q/q).
]
This follows by assigning the top terms to (U,V) and all lower terms to (W). On the product of the subgroups (H_P=(P/p)\mathbb Z/P), (H_Q=(Q/q)\mathbb Z/Q) the last term is constant. By classification, after a possible swap the (H_P) axis is delta and (H_Q) is a skew complement. For (y\in H_Q) we therefore have (f(x,y)=f(x,0)-H(y)), where the selector has (H(y),H(-y)=0,1) in either order. For (x\ne0), put (A=f(x,0),B=f(-x,0)). The identities at (y=0) and a nonzero inverse pair of (H_Q) give (AB=A(B-1)=(A-1)B=0). Thus (A=B=0), so the entire first axis is delta. Likewise for nonzero (x\in H_P), (f(x,y)=f(0,y)-1). If (y\ne0), the identities give (AB=(A-1)(B-1)=0), with (A=f(0,y),B=f(0,-y)); they force the pair (0,1). The entire second axis is a skew complement. Both full axis slices have full Fourier support, so every local character order occurs in a present rectangle. In the even case the even axis necessarily is delta.

## 2. Both primes odd

If some (Q)-top rectangle is mixed, then (D\ge p) in (1). The coefficient of (D) in (P+D[(1-1/p)\varphi(Q)-1]) is positive. Consequently
[
 r-(P+Q-1)\ge (p-1)\varphi(Q)-p-Q+1
 \ge (p-2)(q-2)-2\ge1,
]
because (Q\ge q), the expression increases with (Q), and the smallest distinct odd primes are (3,5). A (P)-top mixed rectangle is handled symmetrically.

Otherwise both tops are pure, and the axes lemma applies. For each present rectangle count (\varphi(d)) if (d>1), and (\varphi(e)) if (e>1). Its cost is at least this sum: for a mixed rectangle the two weights are at least 2, one at least 4, so their product exceeds their sum by at least 2. The total counted weight is at least (P+Q-2), since every nontrivial local order occurs. If there is a mixed rectangle, (r\ge P+Q). If there is none, the original function is additive and the classification gives exactly (P+Q-1).

## 3. A cross-rank lemma on odd prime powers

For (L=q^m) with (q) odd and (m\ge0), suppose rational functions (c,b) on the cyclic group of order (L) satisfy
[
 c(y)b(-y)+b(y)c(-y)=\kappa\delta_0(y),\qquad \kappa\ne0.
]
Then the sum of their circulant ranks is at least (L+1).

Induct on (m). At (L=1), both scalars are nonzero and the sum is 2. At (m>0), at least one support contains the primitive orbit; otherwise both functions and the left side are invariant under the subgroup of order (q), unlike the right side. If both contain it, the sum is at least (2\varphi(L)\ge L+1). If exactly one does, average that function over the order-(q) subgroup. The other is already invariant there. Averaging the identity gives the same cross identity on the quotient of size (L/q), with coefficient (\kappa/q). The averaged support loses exactly the primitive orbit, costing (\varphi(L)), while the other rank is unchanged. Induction gives (\varphi(L)+(L/q)+1=L+1).

## 4. One prime even: reduction to pure tops

Now (P=2^a), (Q=q^b), (q) odd. Put (T=P/2) and define functions on the odd factor
[
 c(y)=(f(0,y)+f(T,y))/2,\qquad b(y)=(f(0,y)-f(T,y))/2.
]
Since (T=-T\ne0), subtraction of the two fooling identities yields the cross identity with (\kappa=1/2). The Fourier expansion of (c) uses only rectangles with (d<P); that of (b) only those with (d=P), because the top characters evaluate to (-1) at (T). Therefore
[
 Q+1\le r(c)+r(b)\le\sum_{(d,e)\in\mathcal S}\varphi(e).
]
The actual cost of each rectangle exceeds this last bookkeeping contribution by ((\varphi(d)-1)\varphi(e)). For (P=2) the desired bound is immediate. For (P\ge4), if any (P)-top mixed rectangle occurs, its excess alone is at least ((P/2-1)2=P-2), proving (r\ge P+Q-1).

Assume all (P)-top rectangles are pure. Let (D) be as in (1), so (D\le P/2).
* If (D\ge4) and (Q\ge5), (1) gives (r\ge P-4+2\varphi(Q)\ge P+Q-1), since the coefficient (\varphi(Q)/2-1) of (D) is nonnegative, and (2\varphi(Q)-Q\ge3) for odd prime powers (Q\ge5).
* If (D=2) and both ((1,Q),(2,Q)) occur, (1) gives (r\ge P-2+2\varphi(Q)\ge P+Q-1).
* If (D=2) and just ((2,Q)) occurs among the (Q)-top rectangles, multiply (f(x,y)) by the rational parity character ((-1)^x). This preserves the fooling identity, rank and rationality. It translates the first Fourier coordinate by (P/2), interchanging orders 1 and 2, preserving the top order (P\ge4). Both tops are now pure.
* If (D=1) both tops are already pure.

The exceptional (Q=3,D\ge4) is proved next, and the pure-top case thereafter.

## 5. The exceptional (Q=3,D\ge4)

Write (K=D\mathbb Z/P), of even size (P/D\ge2). On (K\times\mathbb Z/3), classification forces (f(x,y)=\delta_{x=0}-H(y)), where (H(0)=0) and precisely one of the two nonzero values is 1. Suppose (r\le P+1). All orders (d>D) occur purely ((e=1)), costing (P-D). Rectangle ((D,3)) costs (D). The remaining budget is at most 1; the only additional rectangle possible is either ((1,1)) or ((2,1)). Define (A(x)=\frac13\sum_y f(x,y)), (B(x,y)=f(x,y)-A(x)). The latter comes solely from rectangle ((D,3)), hence is periodic in (x) modulo (D) and changes sign under the shift (D/2).

On (K), (A(x)=\delta_{x=0}-1/3), (B(x,y)=1/3-H(y)). The mean of (A) on (K) equals (c=D/P-1/3\ne0). All characters of order (d>D) average to zero on (K), so the single allowed low pure rectangle must occur with coefficient (c). On the coset (C=D/2+K), those high characters also average to zero, and the low character is 1 (since (D/2) is even). Thus the mean of (A) on (C) is (c). But on (C), (B(x,y)=H(y)-1/3). Every (x\in C) is nonzero and (-x\in C). With (u=A(x),v=A(-x)), the fooling identities at (y=0) and the two nonzero (y)'s give
[
 (u-1/3)(v-1/3)=(u+2/3)(v-1/3)=(u-1/3)(v+2/3)=0.
]
Subtracting yields (u=v=1/3). Hence (c=1/3), i.e. (D/P=2/3), impossible for powers of two. This rules out (r\le P+1), proving (r\ge P+2=P+Q-1).

## 6. Pure tops when the first factor is even

By the axes lemma the first axis is delta and the second a skew complement (1-H). Count (\varphi(d)) for each present rectangle with (d\ge4), and (\varphi(e)) for each with (e>1), counting both when applicable. Cost is at least this count, and all counted local orders must occur. The baseline is (P-2+Q-1=P+Q-3). Suppose (r\le P+Q-2); the surplus above baseline is at most 1. No counted order can occur twice, since its weight is at least 2. A mixed rectangle with (d\ge4,e>1) has cost minus count at least 2 except when (\varphi(d)=\varphi(e)=2), i.e. ((d,e)=(4,3)).

Even this rectangle is impossible under the budget. No other rectangle could have (d=4) or (e=3). The sum of the Fourier coefficients in that rectangle, computed by summing the axis coefficients of order 4 on the first axis, is (2/P) (delta). Computed from the order-3 coefficients of the second axis, it is (1/Q) (the two inverse coefficients of the skew complement sum to (1/Q)). This would give (P=2Q), contrary to coprimality.

It follows that each (d\ge4) occurs solely in the pure rectangle ((d,1)), and each (e>1) in exactly one rectangle of parity (d=1) or 2. For even (x), all the (y)-dependent terms are identical to those at (x=0). Since the first axis is delta, we have (f(x,y)=\delta_{x=0}-H(y)) for even (x). For odd (x) the (y)-dependent terms again do not depend on (x), and the first axis is zero there, so (f(x,y)=G(y)) independently of odd (x), with (G(0)=0) and (G(y)G(-y)=0).

For every nontrivial (y)-character the Fourier coefficient of (G) equals the coefficient of (-H) up to a sign, since each (y)-order is assigned exactly one parity. Their squares coincide. With normalized coefficients the identity (\sum_l\widehat G(l)^2=Q^{-1}\sum_yG(y)G(-y)=0) holds, and likewise for (-H). Thus the mean of (G) is (\pm\mu), where (\mu=(Q-1)/(2Q)) is the mean of (H). Consequently the pure (x) component (A(x)=Q^{-1}\sum_yf(x,y)) equals (\delta_{x=0}-\mu) on even (x) and (\pm\mu) on odd (x). Its coefficients of orders 1 and 2 are (1/P) and (1/P-\mu), in one order or the other. Both are nonzero: (1/P=\mu) would imply (Q=P(Q-1)/2), impossible for the coprime (P\ge4,Q>1). Both pure low rectangles therefore occur, costing two above baseline, contrary to surplus at most one. This completes the proof.

## 7. Sharp asymptotics and scope

Since (P+Q\ge2\sqrt{PQ}), the theorem implies (n\le(r+1)^2/4) on these orders. For fixed distinct primes (p,q), the irrationality of \(\log p/\log q\) (unique factorization) and rational approximation give positive exponents tending to infinity with (p^a/q^b\to1). The selector matrices realize (n/(P+Q-1)^2\to1/4), proving sharpness in this family. This does not claim the same lower rank bound for matrices over arbitrary characteristic-zero fields, nor for orders with three or more distinct prime divisors. No numerical experiment is needed for the theorem.
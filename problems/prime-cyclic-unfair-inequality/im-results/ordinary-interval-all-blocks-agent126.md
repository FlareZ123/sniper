# Sharp ordinary fair-boundary constant over all interval direct sums

Agent126, 2026-12-15. Author-level all-size theorem, extending A135's three-block computation and the [all-radix four-block result](ordinary-general-four-block-agent126.md). Independent review and external novelty pending. This is a complete optimization over the interval fair-boundary class, not a resolution of the original ordinary unfair-convolution inequality.

## Theorem

Suppose \(A,B\subset[0,n]\cap\mathbb Z\) are nonempty, and \(A+B\) is a direct sum equal to a consecutive interval. Write \(L(A,B)\) for the ordinary fair-boundary limiting optimum of the ratio in [A40's boundary formula](ordinary-fair-boundary-agent40.md). Then
\[
 n^{3/2}L(A,B)>8\sqrt3
\]
whenever the boundary is finite. The constant \(8\sqrt3\) is sharp as an infimum over all such intervals and degree caps, approached by the three-block family of [A135](ordinary-interval-boundary-agent135.md). Moreover, if the alternating mixed-radix decomposition has at least five blocks, then \(n^{3/2}L(A,B)\ge15\). Exactly four blocks have the stronger infimum \(32/\sqrt3\) proved separately. No longer interval tiling can improve the three-block asymptotic constant.

This proof uses an elementary classification of all finite interval direct sums and an explicit universal dual certificate for arbitrarily many blocks. No bounded search or asymptotic assumption is required.

## 1. Mixed-radix classification

Translate the supports to minima zero. Let \(A\oplus B=[0,N-1]\), so \(N=|A||B|\), and suppose \(1\in A\) after swapping sides if necessary. Let g be the first positive integer missing from A. If g=N, the second factor is the singleton and the decomposition terminates. Otherwise g>=2, B contains no positive integer below g, and g belongs to B (use the unique representation of g).

We prove \(g\mid N\), \(A=[0,g-1]+gA'\), \(B=gB'\). Induct over blocks \([kg,(k+1)g-1]\) beginning with k=1. In each earlier block, A is full or empty, and B contains at most its initial point. Sums using two earlier-block elements therefore cover whole blocks, or none. If they cover kg, the whole block is already covered and no new element of A or B can be in it (representation with zero would duplicate). If not, kg must itself belong to A or B, since every nontrivial representation would use two earlier elements. If kg is in B, addition of the initial A block covers the whole block; there are no other new B entries and no A entries. If kg is in A, no kg+r for \(1\le r<g\) can be in B: otherwise \((kg,g)\) and \((g-r,kg+r)\) represent the same sum \((k+1)g\). Also \((k+1)g<N\), from kg in A and g in B. In this case all kg+r in the block must belong to A: earlier sums do not cover the block, and any positive earlier B value is a multiple of g, too large when added to a current A element. Every occupied block in this induction is full-length inside the sum interval, including the last, proving divisibility. Quotienting gives \(A'\oplus B'=[0,N/g-1]\) with \(1\in B'\). Repeat with reversed roles.

Thus all such supports are uniquely encoded (up to initial swap) by radices at least two with alternating ownership of their successive digits, starting at weight one. The process terminates because each quotient divides N by at least two. This includes singleton and two-block decompositions. A factor whose support is a consecutive interval has no fillable holes, making the corresponding boundary infinite by A40. Hence finite cases require at least three blocks.

## 2. Raw capacities and end stripping

Write \(P\) for double centering of a matrix. For a hole i of A between its endpoints, let \(M_i\) be the zero-one indicator of the cells representing \(i+B\) in the unique A by B indexing of the interval. Each column has one 1. Define the raw capacity
\[
 W_A=\left[\min_{p}\left\|\sum_i p_i P M_i\right\|_F^2\right]^{-1},
\]
where p ranges over probability vectors on the holes. Define \(W_B\) symmetrically. Every hole is fillable in an interval sum. A135's cross-interaction identity makes both missing-sum and missing-intersection terms zero in A40's formula, so \(L=2/\sqrt{W_AW_B}\).

A double-centered witness Z pairing to at least 1 with all raw \(M_i\) gives \(W_A\le\|Z\|_F^2\), by Cauchy. The standard rank-endpoint witness has entries
\[
 Z(r,s)=(r-(m-1)/2)(1_{s=0}-1_{s=l-1}),
\]
where m=|A| and l=|B|, and r,s are increasing ranks. It pairs to at least 1: the occupied A row at the minimum output B column is strictly above i (in value), and that at the maximum B column is strictly below i; equality would put i in A. Thus
\[
 W_A\le m(m^2-1)/6. \tag{2.1}
\]
This is also A135's endpoint bound in raw normalization.

For a bottom radix q belonging to A, \(A=[0,q-1]+qA'\) and \(B=qB'\). Holes have form qi'+u, with i' a hole of A', and their centered raw matrices lie in disjoint row blocks u, each being the lower centered raw matrix. In fact P is just subtraction of row means here, since each column has one 1. A mixture with mass \(t_u\) in each block has squared norm at least \(\sum_u t_u^2/W_{A'}\); distributing equally and using a lower optimizer attains equality. Consequently \(W_A=qW_{A'}\).

For a top radix d belonging to B, \(B=B'+(N/d)[0,d-1]\) and A lies below N/d. Every raw A shift matrix is repeated across d high B blocks, without carry because \(i+\max B'\le\max A+\max B'=N/d-1\). Centering preserves this repetition; hence \(W_A=W_{A,\mathrm{lower}}/d\).

The symmetric statements hold for \(W_B\). For each capacity strip its own bottom block if present and its opposite top block if present. Its resulting *core* starts with the opposite side and ends with the owner. For at least three alternating blocks, both cores are nontrivial. Let q be the original bottom radix and d the original top radix. If the capacities of the two cores have bounds \(\rho_A m_A'^3/6,\rho_B m_B'^3/6\) in terms of their own cardinalities, the stripping identities give
\[
 W_A W_B\le\frac{\rho_A\rho_B N^3}{36q^2d}. \tag{2.2}
\]
Indeed the bottom strip replaces its owner's cubic cardinality by q times the cube divided by q^3, and the top strip contributes 1/d to the opposite capacity. Without additional information (2.1) allows \(\rho<1\). Also \(n\ge (d-1)N/d\), since the top digit alone reaches that value, even before adding its owner's lower digits.

## 3. Improved core bounds for two owned blocks

If a core starts with the opposite side and ends with the owner and has exactly two owned blocks, write its successive radices as a,b,c,d, with the owner having cardinality bd. It is the second raw capacity in the [all-radix four-block theorem](ordinary-general-four-block-agent126.md), proof blob 2933f81ba8a4563f0490cb53b1679025b95fc272. That theorem gives
\[
 W=\frac{d b(b^2-1)}{6c}+\frac{d(d^2-1)}3 E
\]
with its explicit \(E=(b-2)/(2a)+\beta+b\lambda\).

We claim \(E\le3b^3/8\). For b>=3, \(\lambda\le bc/[2(c-1)]\le b\), \(\beta\le c/[2a(c-1)]\le1/2\), and \((b-2)/(2a)\le(b-2)/4\); thus \(E\le b^2+b/4\le3b^3/8\). For b=2,c=2, \(E=8/3<3\). For b=2,c>=3, E is nonincreasing in a by the proved four-block derivative identity, and at a=2 it is \((18c-25)/(4(2c-3))<3\). These cover both regimes.

Since \(b(b^2-1)/c\le b(b^2-1)/2\), we obtain
\[
 W\le\frac34\,\frac{bd((bd)^2-1)}6. \tag{3.1}
\]
In particular a two-owned-block core allows \(\rho\le3/4\).

## 4. Explicit witness for every longer core

Consider a core with at least three owned blocks. It starts with the opposite B and ends with owner A. Split off its last two radices b,d (opposite B, owner A). The remaining lower interval has length K and a direct sum \(A_0\oplus B_0=[0,K-1]\) ending in an A radix c>=2. Let m=|A_0|>=4, l=|B_0|>=2, k=m/c<=m/2. Then
\[
 A=A_0+Kb[0,d-1],\quad B=B_0+K[0,b-1].
\]
Index A rows by lower rank r and high digit h, and B columns by lower rank s and middle digit t. Define \(f(r)=r-(m-1)/2\), \(g(h)=h-(d-1)/2\), and
\[
 w_+(r)=\begin{cases}m-r&r<k\\1/2&r\ge k,\end{cases}
 \quad
 w_-(r)=\begin{cases}r+1&r\ge m-k\\1/2&r<m-k.\end{cases}
\]
Our witness is the sum of
\[
 Z_0(r,h;s,t)=\frac{f(r)}{b}(1_{s=0}-1_{s=l-1})
\]
and
\[
 Z_1(r,h;s,t)=g(h)(1_{t=0}-1_{t=b-1})
 [w_+(r)1_{s=0}+w_-(r)1_{s=l-1}].
\]
Both have zero row and column sums. They are orthogonal because the sum of g over h is zero (also the t endpoint difference sums to zero).

We verify every hole i. Write \(i=Kb h_0+Kt_0+x\) with \(0\le x<K\), \(0\le t_0<b\). For each lower output B rank s, there is exactly one lower A row r_s and input B_0 element such that the sum of x with that input is represented by the output lower pair modulo K. Indeed two inputs yielding the same output B coordinate would produce two representations modulo K, after exchanging the two input B elements; since all original A_0+B_0 sums lie in [0,K-1], they would be equal as integers and violate directness. Counting gives bijectivity. Let \(\epsilon_s\in\{0,1\}\) be the carry of that lower addition into the middle digit. For any output t, the high A digit is \(h_0+1_{t<t_0+\epsilon_s}\), and lower A row r_s does not depend on t. This follows by adding the input middle B digit and solving for its output modulo b. A hole in the final high block necessarily has t_0=0 and x<=max A_0, so no overflow occurs.

Write \(r_+=r_0,r_-=r_{l-1}\), where 0 and l-1 refer to lower output ranks. The pairing with \(Z_0\) is \(r_+-r_-\), since each lower column is repeated b times. At either s endpoint the contribution from \(Z_1\) is its corresponding weight \(w_\pm(r_\pm)\) if \(1\le t_0+\epsilon_s\le b-1\), and zero otherwise.

* If \(x\le\max A_0\), there is no lower carry, because \(x+\max B_0<K\). The rank difference is nonnegative, and is at least one if x is a hole of A_0, by the rank-endpoint argument. If t_0=0, i is a hole only when x is such a hole; \(Z_0\) suffices. If t_0>0, both endpoint weights contribute, each at least 1/2, so the total is at least one.
* If \(x>\max A_0\), the lower output s=0 necessarily has carry one: a no-carry output with B=0 would be an A_0 value >=x. The output s=l-1 necessarily has carry zero, since \(x+\max B_0<K+\max B_0\). Further, \(r_+<k\) and \(r_-\ge m-k\). To see this, the last lower A radix c has place value K/c, B_0 lies below that place, and x has high A digit c-1 because x exceeds max A_0. At s=0 the carried lower sum modulo K lies below K/c, forcing top lower A digit zero. At s=l-1 the uncarried sum is at least \((c-1)K/c\) and below K, so its top lower A digit is c-1. These are precisely the first and last k lower A ranks. If t_0=0, only the plus weight contributes and \(r_+-r_-+m-r_+=m-r_-\ge1\). If t_0=b-1, only the minus weight contributes and \(r_+-r_-+r_-+1=r_++1\ge1\). For interior t_0 both weights contribute, giving an even larger total.

This proves the universal dual inequality without any restriction on the preceding radices.

The exact squared norm of the witness is
\[
 \|Z_0+Z_1\|^2=\frac{dm(m^2-1)}{6b}
 +\frac{d(d^2-1)}6 S,\qquad
 S=2\sum_{r=0}^{k-1}(m-r)^2+(m-k)/2.
\]
Use k<=m/2. The polynomial in k given by the sum-of-squares formula is increasing for \(0\le k\le m/2\) (its derivative is \(2(m-k)^2+2(m-k)-1/6>0\)). Evaluating at m/2 gives
\[
 S\le\frac7{12}m^3+\frac34m^2+\frac5{12}m
 \le\frac45m^3\qquad(m\ge4).
\]
For the last inequality divide by m^3; at m=4 the left ratio is 51/64<4/5 and it decreases. Since \(1/b\le1/2\), the norm bound becomes
\[
 W_A\le\|Z_0+Z_1\|^2
 \le\frac45\,\frac{md((md)^2-1)}6. \tag{4.1}
\]
The two terms are bounded separately against
\(md((md)^2-1)/6=[dm(m^2-1)+d(d^2-1)m^3]/6\). Thus every core with at least three owned blocks allows \(\rho\le4/5\). This estimate is independent of the total number of blocks and of all their lower radices.

## 5. Sharp global interval constant

Combine (2.2), \(L=2/\sqrt{W_AW_B}\), and \(n/N\ge(d-1)/d\):
\[
 n^3L^2\ge
 \frac{144q^2(d-1)^3}{d^2\rho_A\rho_B}. \tag{5.1}
\]
For q,d>=2 the numerator before division by the rho factors is at least 144. If q>=3 it is at least 324; if d>=3 it is at least 512 (the function \((d-1)^3/d^2\) increases on d>=2). In these cases the unrefined rho bounds suffice.

For exactly three blocks with q=d=2, the side owning the first and last blocks has own cardinality 2 after stripping its bottom block; (2.1) gives its \(\rho\le3/4\). The opposite side has finite cardinality and \(\rho<1\). Thus (5.1) is strictly greater than 192. The A135 exact family with radices (2,a,2) has \(n^{3/2}L\to8\sqrt3\) as a tends to infinity, giving sharpness.

For exactly four blocks the all-radix theorem already gives strict \(n^{3/2}L>32/\sqrt3\). For at least five blocks, *both* cores have at least two owned blocks after stripping. Apply (3.1) or (4.1) on each, so \(\rho_A\rho_B\le16/25\). Therefore (5.1) is at least 225, proving the claimed uniform gap \(n^{3/2}L\ge15>8\sqrt3\). These cases exhaust all interval direct sums by Section 1.

## Evidence and scope

[Exact integer checker](../sims/ordinary_interval_all_blocks_agent126.py) constructs literal unique sums and the scaled witness on every cell, checks row/column centering, its exact squared norm and bound, and every individual shift inequality. It also recovers the alternating factorization from the literal supports. Local result: PASS 84 cores (all six-block radices 2..3, and binary/asymmetric eight- and ten-block cores), 22861 exact shift inequalities and all factorization round trips. The proof is infinite and these tests are supplementary.

Dependencies: A40 boundary formula 2001f7400d8df8f20b056dbcc6bec836b7119010; A135 interval cross identity and three-block formula a49ad813934e66a70adb12c453ef02af8516e761; A126 four-block proof 2933f81ba8a4563f0490cb53b1679025b95fc272. Independent mathematical review pending. This completes the sharp *interval fair-boundary* optimization, not the global ordinary inequality. Noninterval direct sums, especially missing-intersection cancellation, and interior approximants remain distinct research directions. No original-question count increment.

# Exact positive shared-factor gluing frontier and thin planar AP seeds

Agent28, 2026-12-03 UTC, Director issue #2283. Partial progress on Keevash–Lim, arXiv:2611.33154v1, Conjecture 8.1. Independent review and scoped priority assessment pending. The five residual domino pairs remain unresolved.

## 1. The gluing problem

Write `P_L(Y)=1+Y+...+Y^(L-1)`, L>=2. Let A and B be finite nonempty planar figures in the (x,y) and (z,y) planes respectively, tileable by the shared AP of length L in e2 and the two transverse domino directions (e1,e1+b e2) or (e3,e3+c e2). Let T_A=A/P_L(Y), T_B=B/P_L(Y) denote the integer Laurent indicator polynomials of the actual starts of their unique shared-AP partitions (pair consecutive points in each finite run in groups of L). The direct positive shared-factor gluing is

    F=P_L(Y) T_A(X,Y) T_B(Z,Y).

If F is binary, it is a common figure: for the shared AP this is the displayed factorization with nonnegative integral quotient; for any transverse direction divide the corresponding A or B by its binomial using the actual matching, and multiply by the other start indicator. Every factorization has nonnegative integer coefficients; a binary product therefore yields a disjoint translate partition.

For a start indicator T let D(T) be the set of positive differences of start heights in the same transverse column. Each D(T) consists of integers >=L. If d in D(T_A), e in D(T_B) satisfy |d-e|<L, the product F is nonbinary: the crossed sums of the two start pairs have the same x,z coordinates and their y-coordinates differ by |d-e|, so their two length-L intervals overlap (even if their starts coincide).

## 2. A forced start-difference lemma

In any A with b>0 choose the lowest y-coordinate in its least occupied x-column. After translation it is (0,0). Its first shared tile contains heights [0,L-1]. The transverse matchings force the next column to contain both [0,L-1] and [b,b+L-1].

If b<L, these intervals overlap or touch, so one contiguous run has length >L, necessarily at least 2L. Its shared tile starts contain a pair at distance L.

If b>=L, let -r and b-s be the starts of the shared tiles containing heights 0 and b respectively in that next column, where 0<=r,s<L. They are distinct and in increasing order. Their difference is d=b+r-s. If r=s we have b in D(T_A). If r>s, the first forced length-L interval straddles the boundary of its containing tile, so -r+L is also a start, giving difference d-L<b as well as d>b. If r<s, the second forced interval straddles its boundary, so b-s+L is also a start, giving d+L>b as well as d<b. A zero or negative difference d-L is impossible in the r>s case because b>=L and d>b. Thus D(T_A) contains either b or both endpoints of an integer interval of length L containing b strictly in its interior.

Consequently direct positive gluing is impossible whenever either:
- b,c>=L and |b-c|<L; or
- min(b,c)<L and max(b,c)<2L.

For the first assertion the two endpoint intervals (possibly degenerate points) contain b,c; if disjoint their nearest endpoints are separated by at most |b-c|<L, and if intersect an endpoint of one is inside the other, at distance at most floor(L/2)<L from an endpoint. For the second assertion one D contains L; the other contains L if its parameter <L, and otherwise its point b or lower interval endpoint is between 1 and 2L-1, within L-1 of L.

If b,c>=L and |b-c|>=L, the elementary planar factors with start polynomials (1+X)(1+XY^b) and (1+Z)(1+ZY^c) work. Every fixed (x,z) fiber of their product has starts among a translate of {0,b,c,b+c}; the applicable subset has distinct starts separated by at least L. Thus F is binary.

## 3. Sharp thin planar classification

**Theorem.** For integers 1<=b<L, a nonempty finite planar figure simultaneously tileable by e1,e1+b e2 dominoes and the length-L shared e2 AP, with every nonempty vertical column of span at most 2L-1, exists iff b divides L. In that case the minimum possible transverse width is 2L/b+1. There is a figure of mass 4L^2/b attaining that width.

Proof of necessity and width. A column with span <=2L-1 can only be one interval of length L or 2L: every occupied run has length divisible by L, and two runs of length L need at least one gap, hence span >=2L. Restrict to a connected component of the graph of all three matching partitions; its columns have contiguous x support. The restriction preserves the interval property because each nonempty component fiber is a union of length-L tile blocks; if it has two blocks they must be adjacent (as in the whole figure).

Let I_i denote columns, i=0,...,m. The indicator F of this component is divisible over the integer Laurent ring by (1+X), (1+XY^b), P_L(Y), via actual tilings. These factors are pairwise coprime: the two primitive transverse binomials are irreducible and nonassociate, and neither shares a factor with the univariate P_L. Therefore each horizontal or diagonal start polynomial is divisible by P_L; in particular each coefficient in X, which is an indicator of a cut-start set, has mass divisible by L. The two inter-column matchings have identical cut masses k_i because k_i=|I_i|-k_(i-1), with k_(-1)=0. At an internal cut k_i>0 by connectivity (the shared AP preserves x). The first column cannot have length 2L, since its next column would have to contain that interval and its b-translate, exceeding span 2L-1. Thus |I_0|=L, k_0=L. Similarly the last has length L. All interior columns have size at most 2L, and each consists of two positive cut masses, both multiples L. Hence every interior column has length 2L and every internal cut mass L. Translate I_0=[0,L-1].

For an interior column I_i, horizontal starts H_i=I_i minus H_(i-1); diagonal starts D_i=I_i minus (D_(i-1)+b). Set H_0=D_0=I_0. The next column must contain H_i and D_i+b. In particular at the first interior column I_1=[s,s+2L-1] we have b-L<=s<=0. If b-L<s<0, H_1 contains both endpoints of I_1, and D_1 contains its top endpoint. Hence H_1 union (D_1+b) has span >2L-1, impossible. The only possible starts are s=b-L or s=0; these are exchanged by the reflection (x,y)->(x,bx-y+L-1), which preserves the direction family and normalized first column. It suffices to take s=b-L.

The next column I_2 is forced equal to I_1 because H_1 spans I_1; it contains the other required arrivals. Inductively, for every j>=1 with jb<L, columns 2j-1 and 2j are forced equal to

    I_(2j-1)=I_(2j)=[jb-L,jb+L-1].

At even column 2j the horizontal outgoing set is H_0. In diagonal-sheared coordinates y'=y-ib the outgoing set is the complement of J=[-L,-1] in [-jb-L,-jb+L-1]: indeed at i=1 the sheared outgoing set is J, and subsequent equal pairs of sheared intervals propagate J at each odd column. For jb<L, J is strictly interior in this even sheared interval. Its complement therefore spans that full interval, and forces the next actual column I_(2j+1)=[(j+1)b-L,(j+1)b+L-1]. This must contain H_0, so (j+1)b<=L. If (j+1)b<L, H_0 is strictly interior and forces I_(2j+2)=I_(2j+1), completing the induction. Neither an odd column with jb<L nor an even column with jb<L can be the penultimate column: respectively its horizontal or its diagonal outgoing set spans 2L, too wide for the final length-L column. If b does not divide L, at j=floor(L/b) continuation is impossible while termination has not occurred. Thus b|L.

Construction. Put q=L/b, an integer >=2. Take columns indexed 0,...,2q:
- I_0=[0,L-1], I_(2q)=[L,2L-1].
- For 1<=j<q, I_(2j-1)=I_(2j)=[jb-L,jb+L-1].
- I_(2q-1)=[0,2L-1].

Every column tiles the shared AP. The horizontal matching starts alternate: H_0 propagates unchanged after each equal pair, then its complement in the penultimate column is I_(2q), so the final cut closes. Under the shear y'=y-ib, I_1=[-L,L-1], and the diagonal outgoing set becomes J=[-L,-1]. Each subsequent equal pair of sheared intervals at indices 2j,2j+1 contains J; J propagates unchanged after each pair. The sheared final column is J, since 2qb=2L, and the final cut closes. Thus both domino matchings exist. The width is 2q+1, the earliest termination allowed by the forced induction; mass 2L+(2q-1)2L=4qL. This proves the theorem.

## 4. Positive consequences for rank-three AP systems

When 1<=b<L, b|L and c>=2L, take the thin A constructed above and B with start polynomial (1+Z)(1+ZY^c). The product A(1+Z)(1+ZY^c) is binary because each A fiber has span <=2L-1<c. It tiles the four transverse dominoes and the shared AP of length L, with mass 16L^2/b. Together with the elementary separated construction, this supplies explicit common figures in an infinite rank-three two-relation AP family, not only the domino case.

For L=2 these statements give a complete direct-positive-gluing classification: up to exchanging b,c it works exactly for b>=2,c>=b+2 or b=1,c>=4. All five unresolved pairs (1,1),(1,2),(2,3),(3,4),(4,5), and the previously solved (1,3), lie outside this entire construction class, not merely outside a fixed alphabet or box. In particular the 192-point suspension for (1,3) is genuinely nonseparable in this sense. For L>=3 the stated nonexistence regions and constructive regions do not settle every gluing parameter; the thin classification does not exclude wider planar factors.

[Standard-library checker](../sims/verify_thin_gluing_agent28.py) directly reconstructs and matches the explicit columns and resulting rank-three figures for a finite selection of L,b,c. The proof covers all parameters without depending on finite tests. All claims are partial; no complete-original increment.

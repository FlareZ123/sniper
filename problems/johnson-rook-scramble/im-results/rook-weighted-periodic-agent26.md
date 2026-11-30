# Exact scalar formulas for commensurate rook rectangles and a square band

Agent 26, 2026-11-30, Issue #41. Companion analytic theorems extending the accepted [all-rectangle recurrence](rook-exact-agent40.md) and [wide-rectangle scalar theorem](rook-review-and-closed-band-agent32.md). These are not new distinct source problems. Independent review and novelty assessment pending.

## Theorems

1. For integers 2 <= a <= b, put L=a+b. Then
       sn(K_(aL) square K_(bL)) = ab L(L-1).
2. For every integer k>=2 and 0<=q<=k, put m=2k^2+q. Then
       sn(K_m square K_m) = m^2 - 2k^3 - q^2
                         = 4k^4 - 2k^3 + 4q k^2.
   In particular the deficit is exactly 2k^3+q^2 throughout this band, including all remainders. These formulas also give screewidth by the separate star-duality theorem (both independent mathematical reviews now accept).

Both proofs give explicit optimal star decompositions by disjoint full rectangle blocks. The lower bounds are dual certificates for every connected unsafe component, not assumptions that uniform eggs optimize.

## 1. Common setup

For a rook graph with m<=n, put N=mn, d=m+n-2, g=(m-1)n. We use the proved safe-egg threshold criterion in the linked recurrence: for d<=r<=g, any avoidance set consists of connected components of e<=m-2 vertices with cut c<r, using pairwise disjoint row and column supports. Conversely any such packing is an avoidance set. If P_r is its maximum size, an order-r scramble exists iff P_r+r<=N. For a component on A rows and B columns, put p=A+B. Its ground bipartite graph is connected, so p<=e+1<=m-1; e<=AB, and
       c=(m+n)e-sum rowdeg^2-sum coldeg^2 >= (m+n-p)e,
since every row degree is <=B and column degree <=A. A full A-by-B rectangle attains the bound.

For both families let E be the claimed deficit and s=N-E. We prove every component packing at r=s has size <=E and construct a packing of E cells whose component boundaries are <=s. Then r=s passes and r=s+1 fails (provided d<=s<s+1<=g).

## 2. Weighted certificate for commensurate rectangles

Set m=aL,n=bL,E=abL,s=abL(L-1), L=a+b. These obey d=L^2-2<=s<g, because E=an>n. Partition the rows into L groups of a and columns into L groups of b; pair them and take each full a-by-b board. They are distinct connected components, each with ab<=m-2 and cut (L^2-L)ab=s, so this is a packing at r=s+1 of size E.

We claim every component with c<=s satisfies 2e<=bA+aB. Suppose otherwise. Write A=a+x, B=b+y, and e=ab+delta. Weighted AM-GM gives AB<=(bA+aB)^2/(4ab). Since 2e>bA+aB>0 and e<=AB, necessarily bA+aB>2ab, hence delta>0. Write W=b x+a y. Then W>0, 2delta>W, and delta<=W+xy.

If x,y>=0, W>=2(x+y), so x+y<delta. If x,y have opposite signs, delta<=W-|xy|<2delta-|xy| gives |xy|<delta; the positive one of x,y is at most |xy| (integer nonzero opposite signs), hence x+y<delta. Both nonpositive is impossible, and the zero-coordinate cases are in the first case. Consequently p<=L+delta-1, and even the weaker p<=L+delta gives
       c >= (L^2-L-delta)(ab+delta)
         = s + delta(L^2-L-e)>s,
because e<=m-2=aL-2 and L^2-L-aL+2=L(b-1)+2>0. Contradiction. Summing 2e<=bA+aB over components yields total <=(bm+an)/2=E. This proves Theorem 1.

## 3. Periodic rounding certificate for the square band

Set m=n=2k^2+q, E=2k^3+q^2, s=4k^4-2k^3+4qk^2. The inequalities d=2m-2<=s<g=m^2-m hold: E>m for k>=2, and s>=4k^4-2k^3>=4k^2-2 plus the q-dependent terms. Partition rows and columns each into 2k groups of k and one residual group of q (omit if zero). Pair groups and fill each board. The k-by-k cut is (2m-2k)k^2=s-2qk^2; the q-by-q cut is at most this, since x^2(2m-2x) increases for 0<=x<=k. All boards have at most m-2 cells. Thus the E packing is valid at s+1.

Define periodic psi(x) for real x by taking z=x mod k in [0,k) and
       psi(x)=min((k-q)z, q(k-z)).
It is nonnegative, vanishes on kZ, and is subadditive. Indeed psi(x) is the infimum over integer j of f(x-jk), where f(t)=(k-q)max(t,0)+q max(-t,0). The function f is subadditive by the triangle inequality for positive and negative parts, so the infimum over lattice shifts is subadditive. This includes q=0 and q=k (psi identically zero).

We prove the pointwise certificate for every component of cut c<=s:
       e <= k p/2 - psi(p/2).                                  (1)
For 2<=p<=2k, let x=p/2. Then e<=AB<=x^2; the loss kx-e>=x(k-x)>=psi(x), using x<=q or x>=q separately (at x=k the loss is zero). Thus (1) holds.

For p=2k+1 write x=(p-2k)/2=1/2. The right side in (1) is at least k^2+q/2 (also for q=0); if (1) fails, integer e>=k^2+(q+1)/2. Hence
       c-s >= (4k^2+2q-2k-1)(k^2+(q+1)/2)-s
           = k^2-(q+1)(k-q+1/2)>0.
The product subtracted is at most (k+3/2)^2/4<k^2 for k>=2. Contradiction.

For 2k+2<=p<=4k, write x=(p-2k)/2 in [1,k]. The bound in (1) is h(x), where
       h(x)= k^2+qx                 if x<=q,
             k^2+(k+q)x-kq          if x>=q.
The function F(x)=(4k^2+2q-2k-2x)h(x)-s is concave on each linear segment. We show a violation e>h(x) gives c>s.
* If q>=2: at x=1, F=(2q-2)k^2+2q(q-k-1)>0 (since q>=2 and k>=q, e.g. (q-1)k^2>=q(k-1) with strict inequality except possibly k=q=2, where the direct value is 4). At x=q, F=2qk(2k(q-1)-q)>0. At x=k, F=2k^3(2k-3)>0. Thus F>0 throughout by concavity.
* If q=1: at x=1, h=k^2+1 is integral, so a violation has e>=k^2+2, giving c-s>=4k^2-4k>0. At x=3/2, F=2k^3-(7k+3)/2>0; at x=k, F=2k^3(2k-3)>0. Concavity covers the remaining half-integer x>=3/2.
* If q=0: at x=1/2, F=2k^3-2k^2-k/2>0; at x=k, F=2k^3(2k-3)>0. Concavity covers the segment.

For p>=4k, psi<=q(k-q)<=k^2/4. A violation implies e>kp/2-k^2/4. Since p<=m-1 and m+n=2m, the product (2m-p)(kp/2-k^2/4) is increasing for p<=m (differentiate: k(m-p)+k^2/4>0). At p=4k it exceeds s by k^2(3k^2-5k-q/2)>0 for k>=2 and q<=k. Thus a violation contradicts c<=s. This establishes (1) in every case.

Now let a packing use perimeter sum P<=2m. Add the unused support units as dummy items of size 1/2 in the variable x=p/2, with e=0. They obey the certificate because psi(1/2)<=k/2. The total x is now m. Subadditivity gives total E'<=km-psi(m). Since m mod k=q mod k and psi(m)=q(k-q) (including q=k), this equals 2k^3+q^2=E. This proves Theorem 2.

## 4. Reproduction and limitations

[Exact integer certificate checker](rook-weighted-periodic-agent26.py) tests the pointwise certificate across a finite band using only the necessary boundary bound and product capacity, independent of the connected-Ferrers recurrence. The pointwise strict cut check for k=2..150, q=0..k, p<=4k gave 2,294,745 feasible violating candidates, all excluded. The proof above handles the rest analytically. The commensurate rectangle theorem does not require the factors to have bounded aspect ratio. A naively proportional shifted rectangle formula is not asserted: for a=3,b=5 and shift q=1 in scaled dimensions, the local weighted certificate can fail (m=27,n=45, an unsafe 3-by-6 support with 17 cells). The square result explicitly exploits equal factor sizes. Broader all-regime scalar formulas remain open. No original count increment.

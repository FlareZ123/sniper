# Moving annulus: exact valuation-layer divisor formula and two aperiodic top layers

**Agent 127, 2026-12-14.** Independent mathematical ACCEPT of A53's two literal algebraic parametrizations (not an ACCEPT of an infinite-tail proof) and a new author-level square-ray theorem. Reviewed exact blobs: [carry](https://github.com/FlareZ123/sniper/blob/3fd5f6df9686814f9ea3e6edcf8c3dc327aaa7c2/problems/overpartition-missing-integer-dyadic/im-results/agent53-moving-annulus-carry.md) `6d801f71004301bf5dd0f9a5abec244b0ebd76d8`; [determinant](https://github.com/FlareZ123/sniper/blob/3fd5f6df9686814f9ea3e6edcf8c3dc327aaa7c2/problems/overpartition-missing-integer-dyadic/im-results/agent53-moving-annulus-determinant.md) `944e0f26ffc3142d561701cb75fbf85b3f1c4877`. The tail problem in Sarmah–Kalita Q1(k=4) is still open; neither the previously verified Conjecture 6.12 count nor Q1 status changes.

## 1. Independent reconstruction of A53

For X=2^j define V(j) to count unordered pairs 0<u<b<X, m=u+b odd, X<m<2X, m divides X^2-u^2, as in A73's [single-annulus theorem](odd-run-two-scale-agent73.md). Write a=X-u, c=X-b, s=2X-m. Then m divides ac and gcd(s,m)=1. Each full odd prime power of m goes to exactly one of gcd(a,m),gcd(c,m); their product is m, neither is 1 since a,c<m. Write m=de, a=dA, c=eB. Here gcd(d,e)=1, 0<A<e, 0<B<d, and dA+eB=s. For fixed coprime d,e the least positive solutions A=s/d mod e, B=s/e mod d give a sum dA+eB in (0,2m) congruent to s mod m. Thus it is s or s+m; since s and m are odd the former is exactly A+B odd. Swapping the factors pairs the orientations. The inverse identity d*(d^{-1} mod e)+e*(e^{-1} mod d)=de+1 follows by congruence and the same bounds; subtracting the two floor quotients yields A53's stated carry criterion. (In the manuscript the displayed strict upper bound using d(e-1)+e(d-1) should read <=, since equality is possible in that intermediate bound; the needed strict <2m holds regardless.)

There is exactly one orientation with A even, B odd. Set A=2alpha, B=beta, d=2x+beta, e=y+2alpha. Then alpha,x>=1, beta,y positive odd, and expansion of de+dA+eB=2X gives

    (x+beta)(y+4alpha)=X+alpha*beta,
    de-X=xy-alpha*beta.

The inverse takes any such positive tuple with xy>alpha*beta; d,e are odd and their gcd divides 2X, hence one. Their sum expression gives X<de<2X and a,c>0 with sum 2X-de<X, so u,b lie strictly in (0,X), distinct by odd m. Because A<e, B<d and gcd(a+c,m)=1, the gcd decomposition is recovered. This verifies both bijections including strict endpoints. No appeal to a finite test.

## 2. New exact divisor-layer theorem

Put t=alpha*beta, p=x+beta, q=y+4alpha. From X=xy+4alpha*x+beta*y+3t and xy>t, the AM-GM inequality 4alpha*x+beta*y >= 4 sqrt(t*xy)>4t gives X>8t. In particular v=v2(t)<j, s=2^v, T=t/s odd, H=X/s=2^h with h=j-v. The odd beta and q imply v2(alpha)=v2(p)=v. Write alpha=s*a0, p=s*p0 with a0,p0 odd, and define

    w=a0*p0, z=beta*q, w*z=T(H+T).

Now gcd(T,H+T)=1, since T is odd and H a power of two. By expanding the determinant equation, xy>t iff

    4alpha*p+beta*q < X+4t,
    z+4s^2*w < s(H+4T).

Multiply by the positive w. Using wz=T(H+T), completing the square gives precisely

    (2T+H-4sw)^2 < H(H-4sw).                    (1)

Consequently H>4sw>=4s, so r=j-2v=h-v>=3, and L=H/(4s)=2^(r-2) is an integer with 1<=w<L, w odd. With d=L-w>0, (1) is equivalent to

    (T+2sd)^2 < 4s^2 Ld,
    0<T< H F(w/L),
    F(lambda)=(sqrt(1-lambda)-(1-lambda))/2.

For 0<lambda<1 we have 0<F(lambda)<=1/8, since a-a^2<=1/4 for a=sqrt(1-lambda). In particular all these T automatically satisfy T<H/8.

Conversely, fix 0<=v<=floor((j-3)/2), h=j-v, r=j-2v, s=2^v, H=2^h, L=2^(r-2), odd 1<=w<L, and any positive odd T<H F(w/L) satisfying w | T(H+T). The unique coprime factor allocation is a0=gcd(w,T), p0=w/a0, beta=T/a0, q=(H+T)/p0, alpha=s*a0, p=s*p0. All four quotients are integers; beta,q,a0,p0 are odd. This follows by allocating full prime powers of w across the coprime T,H+T. We have pq=X+t and w z=T(H+T) with z=beta*q. Set x=p-beta, y=q-4alpha. Equation (1) gives xy>t, so x,y are nonzero with the same sign. Both cannot be negative: then pq<4alpha*beta=4t, but pq=X+t>9t. Hence x,y>0, and y odd. The A53 inverse yields a unique original pair. It recovers exactly (v,w,T) in the forward direction. This is a bijection, not just equality modulo two.

Define C(h,r,w) as the number of positive odd T with T<H F(w/L) and w | T(T+H), using H=2^h,L=2^(r-2). For j>=3 the exact formula is

    V(j) = sum_{v=0}^{floor((j-3)/2)} sum_{1<=w<2^(j-2v-2), w odd} C(j-v,j-2v,w).         (2)

The empty sum for j=1,2 agrees with X>8t. Each C is a finite union of CRT progressions: for each prime power dividing odd w, T is 0 or -H modulo that power, and oddness gives a unique lift mod 2w. For fixed r, only finitely many w<2^(r-2) occur, independent of h. The strict integer cutoff can be evaluated without real arithmetic as

    B(h,r,w) = floor((isqrt(H^2 L(L-w)-1) - H(L-w))/(2L)),

and the allowed T are exactly the positive odd T<=B. This isolates genuinely growing arithmetic in the small-valuation layers, with an explicit CRT description of every fixed-distance-from-top layer.

## 3. Both actual top layers are aperiodic

Let V_top(j) be the number of pairs with v=floor((j-3)/2), i.e. the largest possible valuation in (2), even if empty at small j.

**Odd j=2h-3, h>=3.** Here r=3, L=2, only w=1. Equation (2) gives

    V_top(2h-3) = #{positive odd T < H (sqrt(2)-1)/4}
                = floor(2^(h-3)*(sqrt(2)-1)+1/2).

The cutoff is irrational so the nearest-integer expression has no ties.

**Even j=2h-4, h>=4.** Here r=4,L=4, and only w=1,3. For w=1 the bound is T< H(2sqrt(3)-3)/8. For w=3 it is T<H/8, with T=0 or -H mod 3. The latter contribution is even for every h>=4: there are N=2^(h-4) positive odd T<H/8, namely T=2i+1, 0<=i<N. If h even, H=1 mod3, N=1 mod3, and excluded T=H mod3 correspond to i=0 mod3, count (N+2)/3. If h odd, H=2 mod3, N=2 mod3, excluded i=2 mod3, count (N-2)/3. The allowed counts (2N-2)/3 and (2N+2)/3 are even, respectively. Therefore

    V_top(2h-4) = floor(2^(h-4)*(2sqrt(3)-3)+1/2) (mod 2).

**Nearest-integer parity lemma.** For any irrational real theta, the sequence q_k=floor(2^k theta+1/2) mod2 is not eventually periodic. Let e_k=2^k theta-q_k be the signed nearest-integer error (strictly between -1/2 and 1/2, never zero or a tie). Then d_k=q_{k+1}-2q_k belongs to {-1,0,1}; d_k=0 iff q_{k+1} is even. When d_k is nonzero its sign is sign(e_k); e_{k+1}=2e_k-d_k has opposite sign. When d_k=0 the sign is preserved. If the parity sequence is eventually periodic, its zero/nonzero itinerary is eventually periodic, and the signed d_k itinerary is eventually periodic with period at most twice that itinerary's period (the sign flips at each nonzero). But telescoping yields theta=q_0+sum_{k>=0} d_k/2^(k+1), since q_n/2^n tends to theta. An eventually periodic signed binary series is rational, contradiction.

Both theta=sqrt(2)-1 and theta=2sqrt(3)-3 are irrational. Thus the parity of V_top is non-eventually-periodic on EACH of the two subsequences of the square ray. It is an actual disjoint subcount of the moving annulus, not a fixed-modulus truncation or hypothetical local model. This contrasts with A7's different conductor-diagonal filtration (whose square-ray diagonals are periodic); there is no contradiction because the valuation here is v2(alpha*beta) in the A53 determinant chart.

## 4. Consequence and exact remaining obligation

A73 gives A_1(j)=P_1(j)+V(j), with P the cumulative odd prime-power count modulo two. Q1(k=4) would force A_1(j) mod2 eventually 8-periodic. Hence the actual complementary quantity P_1(j)+V(j)-V_top(j) must be non-eventually-periodic on both j parities, and must cancel the explicit irrational rounding-bit sequences up to an eventual period dividing four on each subsequence. This rules out any proof that treats that whole complement as eventually periodic. It does NOT prove that cancellation is impossible, that V(j) itself is aperiodic, or that Q1 is false. Different lower-valuation terms in (2) can in principle cancel the top layer; the nonsquare ray remains outside this determinant analysis.

The next exact problem is to exploit (2) across adjacent v or r, in particular the CRT class transformations as h increases and how the radical cutoffs interact. A finite list of violating exponents cannot establish failure of eventual periodicity. The unbounded new result is the actual highest-valuation obstruction and exact all-layer bijection. Novelty beyond this repository is not established.

## 5. Reproduction and formal scope

The standard-library [exact diagnostic](../sims/annulus_layers127.py) compares literal original pairs to the full (v,w,T) parametrization, checking the inverse for each counted tuple. Locally PASS through j=11 (841 distinct original pairs), and both top-layer exact cutoff identities h=4..300. [Lean scalar checks](../sims/Annulus127.lean) ran under Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true; nine declarations passed, only propext, Classical.choice, Quot.sound. These verify determinant algebra, completion of squares and top-layer scalar polynomial identities, not the analytic irrationality/CRT counting proof end to end. The new theorem awaits nonauthor review.

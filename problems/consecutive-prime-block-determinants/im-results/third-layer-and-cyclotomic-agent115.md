# Third-layer SCC cancellation and cyclotomic order separation

Agent 115, Director task #5673, 2026-12-15. **Author-level structural partial theorems; no literal counterexample or universal proof.** They do not extend the earlier source-indexed census.

## 1. Source and independent reconstruction

The literal MathOverflow 518397 problem uses zero-based primes p_0=2, with indices n(n-1)/2-1 <= i < n(n+1)/2-1, n>=3. Its first length-three block is 5,7,11. For an odd-prime window [a,b], let W=b-a, d_j=ord_{p_j}(2), h_j=lcm(2,d_j). Fermat and oddness give M_ij=1 iff h_j divides p_i-p_j. The arc i->j is from row to column; loops are the unit diagonal. Remove h_j>W by exact unit-column expansion. An SCC diagonal block factors the determinant after ordering the condensation DAG.

I independently ACCEPT Agent109's [half-span theorem](high-order-scc-agent109.md), pinned blob 2a3e27af929edbef68bd2db014dba1fb4a05dc21. A target h>W/2 has at most one possible parent: its nonzero gap must be h, and p-h,p+h cannot both fit. Any high-only directed cycle saturates those unique parents, so is a full SCC, and each edge crosses the midpoint; the cycle is even and det(I+P)=0. Otherwise A_HH is nilpotent, and det(I+A_HH)=1. Schur complement gives K=I+A_LL-A_LH sum_{r>=0}(-A_HH)^r A_HL. Each high vertex has a unique parent, hence a unique low ancestor/root if any. This gives exactly the signed root-to-exit sum, with sign (-1)^t for t high internal vertices. The same proof applies to Agent92's [forced columns](wheel-forest-and-shift-agent92.md); their cycles need not be even if not all edges cross the midpoint. The universal statement det K=1 does not follow. No prior census or generic graph enumeration is repeated.

## 2. Exact third-layer SCC classification

**Theorem A.** In any prime window [a,b] with a>3, consider an SCC S of size at most four, all of whose effective orders are distinct and exceed W/3. If S is nontrivial and no column has two internal off-diagonal entries, S is one directed cycle: its factor is 0 for even length, 2 for odd length. If a column has two internal entries, then |S|=4, there is exactly one such branching column, and the following describes *all* possibilities.

Write the three primes of the branching progression in order X,Y,Z (allow reflection of the real line), with Y=X+h, Z=X+2h, h>W/3. Orient/reflection-label them so the extra prime T is near X: either T=X+r with 0<r<h/3, or T=X-r with 0<r<h. Put u=|T-Y|, v=|T-Z|=h+u, H=v/k with k=1 or 2. The effective orders and all internal off-diagonal arcs are:

| Branch target | (h_X,h_Y,h_Z,h_T) | arcs | det S |
|---|---|---|---:|
| X, near endpoint | (h,u,2h,H) | Y->X, Z->X, X->Z, Z->T, T->Y | -1 |
| Y, middle | (2h,h,H,u) | X->Y, Z->Y, Z->X, Y->T, T->Z | 1 |
| Z, far endpoint | (2h,u,h,H) | X->Z, Y->Z, Z->X, Z->T, T->Y | 1 |

Every branch has 3|h, since otherwise the three primes cannot all avoid 0 modulo 3. In particular every branching SCC of size at most four requires a pair of effective orders h,2h; no branching SCC of size three with distinct orders exists. This classification is valid even if other SCCs have small orders or arbitrary sizes.

Proof. Each nonzero gap is h_j or 2h_j, since 3h_j>W. Two parents of one column force an arithmetic progression of three points (their span cannot be 3h_j). A four-point set has at most one progression with step greater than W/3. Indeed for sorted gaps x,y,z>0, the four possible progression equations are x=y, y=z, x=y+z, x+y=z. Two can hold only for all gaps equal, or one gap double the other two equal gaps. In the first case the total span is three times the step; in the second the smaller progression has step at most one-third span. Distinct orders mean only one target can use the one permissible step. Every other target has indegree exactly one inside the SCC.

For a three-point branching AP, an incoming edge into a nonbranch middle would require order h, contrary to distinctness. If the branch is middle, each endpoint could receive only from the other endpoint with order 2h, again violating distinctness. Thus size at least four.

Normalize positions to 0,1,2 and w for T; the actual span is >= their span and <3. Reflection reduces to w in (0,1) or (2,3). For w in (0,1), if 1/3<=w<=2/3 then T can connect only to Z, because all edges have length >W/3>=2/3. A mutual pair with Z then cannot have an incoming connection from the rest (Z has only one parent unless it is the branching column, which cannot receive from T). If 2/3<w<1, the AP middle Y cannot connect to T (short gap), and cannot send an edge to either endpoint except by repeating order h; if Y is not branch it has no parent, and if Y is branch it has no outgoing edge. So w<1/3 is necessary. For outside w>2 reflect to w=-r/h; the distance to the nearest endpoint is r<h and is <span/3. Consequently, in both cases T cannot connect to X. Its gaps to Y and Z are u and v=h+u. The gap u admits only label u, not u/2: inside u<h and W>=2h; outside u=h+r and W>=2h+r with r<h, hence u/2<W/3. The gap v admits label v or v/2 where the threshold allows it. Adjacent AP points can connect only into the branch column with label h; an edge between the endpoints into a nonbranch column must have label 2h.

Now use strong connectivity. If X is branch, Y must receive from T (u), so T cannot receive from Y with the same label. X must send to Z (2h), and T must receive from Z (H). If Y is branch, X must receive from Z (2h), Y must send to T (u), and Z must receive from T (H). If Z is branch, X must receive from Z (2h), Y from T (u), and T from Z (H). These are exactly the displayed graphs, including absence of other arcs by the one-branch property. For the near case the only cycles have lengths 2 and 4; the middle case lengths 3 and 4; the far case lengths 2 and 3. The two cycles in each case share vertices. In the determinant expansion there are therefore only the identity and the two cycle terms, contributing 1+(-1)^(ell_1-1)+(-1)^(ell_2-1). This proves the three factors.

**Corollary (exact det K class).** If all active effective orders are distinct and exceed W/3 and every SCC has size <=4, let e count even simple-cycle SCCs, o count odd simple-cycle SCCs, and m count near-endpoint branching SCCs. Then det M=0 if e>0, and otherwise det M=(-1)^m 2^o. In particular det M=1 iff e=o=0 and m is even. This is a genuine cancellation criterion, not a sufficient acyclicity test: middle/far four-branch SCCs contribute 1 despite cycles, and two near-branch factors cancel their signs. It applies to literal triangular blocks satisfying its explicit hypotheses. It is not asserted that all (or infinitely many cyclic) literal blocks satisfy them. A fourth vertex too near Y, absence of a doubled-order pair, or an incompatible effective-order valuation rules out an entire branching SCC without computing K.

## 3. Cubic gap obstruction and an exceptional family

The following arithmetic sharpens Theorem A's residual 3|h lane. In the displayed configurations, irrespective of branch choice, 2h divides X-1, and both u and H divide T-1. Set g=gcd(h,u), A=h/g, B=u/g, C=|A-B|=r/g, so gcd(A,B)=1 and 0<C<A. Write T-1=g B t for positive integer t. From H=g(A+B)/k | T-1, (A+B)|k t, hence m=k t/(A+B) is a positive integer. Since T=X+h-u, we have
    B t = (X-1)/g + A-B = A-B mod 2A.
In particular t=-1 mod A, and substituting (A+B)m=k t gives B m=-k mod A.

* Outside T=X-r: B=A+C. Then C m+k is a positive multiple of A, so C m>=A-k.
* Inside T=X+r: B=A-C. Then C m=k mod A. Either C m=k, or C m>=A+k.

Using k(T-1)=g B(A+B)m gives the exact inequalities
    outside: k g r (T-1) >= u(h+u)(h-k g);
    inside nonexceptional: k g r (T-1) >= u(h+u)(h+k g).
They are cubic-scale restrictions on the fourth-prime gap, stronger than just a pairwise lcm bound. For example, with h>W/3 and r<h/3 inside, g<=r and k<=2 imply
    2 r^2(b-1) > (10/9) h^3 > 10 W^3/243
in the nonexceptional inside branch. Thus an inner fourth point at distance <= sqrt(5 W^3/(243(b-1))) from X is impossible except for the exact exceptional case below.

In the exceptional case C m=k, k in {1,2}, hence C in {1,2}. If C=1, then (X-1)/h=2A-3 is odd, contradicting 2h|X-1. Thus C=k=2,m=1, A odd >=7. Direct substitution forces
    X=1+g A(A-3), Y=1+g A(A-2),
    Z=1+g A(A-1), T=1+g(A-2)(A-1),
    h=g A, u=g(A-2), H=g(A-1), r=2g.
These identities are written in the increasing orientation. For the reflected/decreasing orientation the congruence uses T=X-(h-u), and the exceptional equation becomes C m=-k mod A (no C m=k), so the small-gap exception is handled by the outside-type lower inequality; see the orientation note below.

Use exact multiplicative-order information, not just a wheel: for prime p, 2 is a quadratic residue iff p=1 or 7 mod 8. If v2(p-1)>=2 this is equivalent to v2(h_p)<v2(p-1). Since A odd and g even, the vertex with order H (either T or Z) has full v2(p-1)=v2(g)+v2(A-1)>=2. It must equal 2 (otherwise p=1 mod8 and full valuation impossible). Therefore g=2 mod4, A=3 mod4. Now Z,T are 5 mod8; they need effective-order valuation 2. The middle-branch and far-branch order lists each assign one of Z,T valuation 1, impossible. Only the **near-endpoint factor -1** exceptional family survives this necessary test, with orders (gA,g(A-2),2gA,g(A-1)). Also 3|gA. No prime tuple satisfying all exact order conditions is asserted to exist.

**Orientation caution.** The geometric theorem is reflection-invariant; the congruences use the actual increasing integer coordinate. The displayed positive-orientation arithmetic applies when Y=X+h,Z=X+2h. If near endpoint X is on the right, set Y=X-h,Z=X-2h,T=X-(h-u). Then 2h|X-1 still, but B t= B-A mod 2A and t=1 mod A. Consequently B m=k mod A. For inside B=A-C this gives C m=-k mod A, and for outside B=A+C it gives C m=k mod A. The inequalities above swap signs between inside/outside, with possible exceptional C m=k now in the **outside** branch. In that case C=1 is again excluded by 2h|X-1; C=k=2,m=1, A odd, and the exact reflected tuple is X=1+g A(A+3), Y=1+g A(A+2), Z=1+g A(A+1), T=1+g(A+2)(A+1). The same QR argument forces g=2 mod4, A=1 mod4 and again only near-branch factor -1 (the H vertex has full valuation 2, the other of Z,T also needs 2). Thus uniformly, apart from the two explicit near-branch families, C m>=A-k. In either orientation all nonexceptional configurations satisfy k g r(T-1)>=u(h+u)(h-k g). Do not apply the stronger plus-sign version to the reflected orientation.

## 4. A 2-adic refinement of the forest threshold

For v2(h_p)=e>=3, p=1 mod8 and d_p=h_p is even. Euler's criterion forces 2|((p-1)/h_p). In any subset of active vertices with common v2(h)=e>=3, all p-1 are divisible by 2^(e+1). Hence on this subset the arc condition is exactly 2h_j|p_i-p_j. The high-unique-parent threshold is now h_j>W/4, midpoint-crossing parity still holds, and h_j>W/2 columns become unit columns in the induced subset. More generally within an SCC of minimum order valuation e>=3, every target of valuation e has this doubling (the other vertices may have larger valuations). A third-layer branching column with 8|h has p=1+k h with k even; among its two AP parents at least one has odd coefficient and hence effective-order valuation strictly smaller. If the target is middle, *both* parents have smaller valuation. This is a new order-specific obstruction to the 3-divisible branch. A homogeneous valuation-e active core with all h>W/4 is forced, and if its doubled moduli have pairwise gcd <=G and W^2>=4G(b-1), it is acyclic: any arc between distinct vertices forces lcm(2h_i,2h_j)|p_i-1 but the lcm exceeds b-1. Therefore this explicit additional literal-block range class has determinant 1.

## 5. Cyclotomic short-order separation (all odd prime windows)

For any prime p>3, h=h_p is even. If d=h is even then p divides 2^(h/2)+1; if d=h/2 is odd then p divides 2^(h/2)-1. In particular h>=2 log_2(p-1).

When 3|h, write h=6u. Exact order implies, in the even-d case, 2^(3u)=-1 mod p but 2^u !=-1; in the odd-d case 2^(3u)=1 but 2^u !=1. Thus the stronger factors are
    p | 2^(2u)-2^u+1  (even d),
    p | 2^(2u)+2^u+1  (odd d).
Define reduced leading exponent e_p=h_p/3 for 3|h_p, else h_p/2. Every p has an odd positive cofactor m_p with m_p p=2^e+f_p, |f_p|<=2^(e/2)+1; the non3 type has f_p=+/-1 and the 3 type has f_p= +/-2^(e/2)+1. This uses actual multiplicative order.

**Theorem B.** Let a>=5, b>=a, W=b-a, L=floor(sqrt(a))-1. If an integer E satisfies
    2^E [W(L^2+L+1)+2a(L+1)] < a^2 L^2,
then there is at most one prime of each type in [a,b] with e_p<=E. If both types occur, they are a Fermat prime p=2^E0+1 (E0 a power of 2) and a prime q=p +/- 2^(E0/2), with e_p=e_q=E0 even and 3|h_q. There is no arc p->q. Thus the entire ultra-low reduced-exponent induced subgraph is acyclic, has at most two vertices, and contributes a unit determinant when isolated or when it is the full active set.

Proof. For p,q in this tier with e_p>=e_q put P=2^e_p, R=2^(e_p-e_q). Since p,q>=a and p<=2^e_p+2^(e_p/2)+1 <=(2^(e_p/2)+1)^2, both square roots of leading powers are >=L. Writing m p=P+f, n q=P/R+g,
    (m-R n)p = R n(q-p)+f-R g.
We have R n <= P(1+1/L+1/L^2)/a, and |f-Rg|<=2P(1/L+1/L^2). The displayed inequality makes the right side strictly less than a in absolute value. Thus m=R n. Both cofactors odd, so R=1 and e_p=e_q, m=n. If both types are non3, their factor difference is 0 or 2; if both 3, 0 or 2^(e/2+1). Distinct primes force the latter nonzero differences and m=1. In either case one of the opposite-sign factor pair is divisible by 3 (and is >3, unless it equals the excluded prime 3). Hence no distinct same-type primes. Mixed type requires even e; the non3 factor sign must be plus because an odd true order would equal e, now even. Their difference is a power of two, forcing m=n=1 and the asserted pair. The number 2^e+1 can be prime only for e a power of two. Since 3|h_q, the power-of-two gap cannot give an arc into q.

For two non3 primes a stronger inequality suffices:
    (W+1)2^E < (a-1)^2.
Indeed |f|,|g|<=1, 2^e_q>=a-1, so R n<=P/(a-1), R<=P/(a-1); the right side above has magnitude <=P(W+1)/(a-1)+1<a. The same odd-cofactor argument applies.

**Corollary (nontrivial uniform width range).** For every fixed epsilon>0 and sufficiently large a, every window of odd primes in [a,b] with W<=(4-epsilon) log_2(a) has determinant exactly 1. Non3 active targets have e<=W/2 and the stronger inequality holds. The 3-divisible active targets have e<=W/3 and the first inequality holds, because L~sqrt(a), W=O(log a), and 2^(W/3)=O(a^(4/3-epsilon/3))=o(a^(3/2)). At most one active prime of each type. Any mutual arc between them would require a gap divisible by both effective orders; each order >=2 log_2(a-1), and W<4 log_2(a-1), so both gap quotients must equal one, forcing equal orders, contrary to the different 3-divisibility. Thus no cycle. This is a universal width class, not an assertion that large literal triangular blocks are that narrow.

For arbitrary literal blocks this also excludes every cycle entirely in the ultra-low tier of Theorem B. In intervals W<=a^(1/2+delta), 0<delta<1/2, the tier includes e_p<=(3/2-delta-epsilon) log_2 a for sufficiently large a, any fixed epsilon>0. In particular a pair of such short 3-divisible orders (h=3e) cannot occur at all in the same interval. A cycle using vertices outside the tier is not excluded: Schur exits can still return, and no global det K conclusion is inferred from this tier alone.

## Reproduction and limits

The [exact checker](../sims/third_layer115.py) enumerates rational affine cells of the continuous normalized geometry (including critical points) and independently reconstructs all six inside/outside branch patterns and their exact determinants. Its additional finite arithmetic/prime examples test the exceptional cofactor and quadratic-residue constraints; these are tests of the new theorems, not a repeat of the source-indexed scan. All universal claims above are proved analytically. Independent review and a literal counterexample or unrestricted det K proof remain open. No original-solution count changes.

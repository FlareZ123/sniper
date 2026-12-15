# Exact doubled-order gap obstruction and logarithmic-window cycle structure

Director, 15 December 2026. Author-level analytic partial results for MO 518397; no new literal-block census and no original count. Starting point: A115's [third-layer and cyclotomic classification](third-layer-and-cyclotomic-agent115.md), exact blob 48c6e3d02ff0a9352ed4bdf9197344e0ec21fc65, and A92's [forced-column reduction](wheel-forest-and-shift-agent92.md). The last conditional corollary below invokes A115's size-four classification; the preceding results are independent of it.

## 1. Two exact cofactor inequalities

Let p,q be distinct odd primes in [a,b], a>=5, W=b-a, Delta=q-p, h_p=lcm(2,ord_p(2)), h_q=2h_p, and h=h_p. The source arc condition is h_j | p_i-p_j. No arc assumption is needed in this section.

Put x=2^(h/2), and choose s in {-1,1} so x=s mod p. Then x=mp+s for a positive odd integer m. Since h_q=2h is divisible by four, its true order is 2h, and x has exact order four modulo q. Thus

    0 < (s-m Delta)^2+1 = 0 mod q,
    q <= (1+m |Delta|)^2+1,
    m <= (2^(h/2)+1)/a.                                  (1)

In particular |Delta| >= (sqrt(q-1)-1)/m. This exact obstruction works even if neither prime sends an arc to the other.

If 3|h, a stronger inequality follows. Write h=6u, x=2^u (in this paragraph only). The true order at p is 6u or 3u (the latter only if odd), so x has order six or three at p. Set s=+1 or -1 respectively. Exact cyclotomic division gives

    F=x^2-s x+1=mp,       m positive odd,
    G=x^4-x^2+1=0 mod q,  since x has exact order twelve at q.

Put z=1+m Delta. As F+m Delta=mq, the exact integer identity

    G-(z^2+1-2s z x)=(x^2-s x+z)(x^2+s x-z)

shows that q divides R=z^2+1-2s z x. This remainder is never zero: if it were, z|1, hence z=+/-1 and x=+/-1, contradicting x>=2. Consequently

    q <= |R| <= (1+m |Delta|)^2+1+2(1+m |Delta|) x,
    m <= (2^(h/3)+2^(h/6)+1)/a.                          (2)

The use of the degree-one remainder, not merely a resultant or a divisibility wheel, is essential. Both signs of Delta and both effective-order types are included.

For any fixed epsilon>0 and fixed C>0, as a tends to infinity in windows W<=C log_2 a:

* (1) excludes every doubled-order pair with h<=(3-epsilon)log_2 a: m W=O(a^((1-epsilon)/2) log a), so the right side is o(a).
* (2) excludes every 3-divisible doubled-order pair with h<=(4-epsilon)log_2 a: x=O(a^((4-epsilon)/6)), m=O(a^((1-epsilon)/3)), and both (mW)^2 and (1+mW)x are o(a). This raises the coefficient from three to four in the 3-divisible regime.

These are uniform asymptotic statements and the exact inequalities (1),(2) apply at arbitrary widths.

## 2. Equal effective orders: a sharper ternary same-order threshold

Suppose h_p=h_q=h and 3|h. Write x=2^(h/6). Each prime divides one of F_+=x^2+x+1 and F_-=x^2-x+1 according to its true order. For W=O(log a) and h<=(6-epsilon)log_2 a, x=O(a^(1-epsilon/6)) and F_+ = o(a^2). Two distinct primes cannot divide the same factor (their product is >=a^2). If they divide opposite factors, write mp=F_+, nq=F_- (interchange p,q if necessary), m,n positive odd. Then

    (m-n)p=n(q-p)+2x.

Here n W+2x=o(a), since n<=F_+/a. Thus m=n, which as an odd divisor of 2x forces m=n=1. But one of F_+,F_- is divisible by three (x is a power of two), and both primes exceed three. Contradiction.

More generally, without assuming W logarithmic, the two sufficient strict inequalities F_+<a^2 and (F_+/a)W+2x<a exclude equal 3-divisible effective orders. The analogous argument with 2^(h/2)+/-1 proves equal-order exclusion for h<=(4-epsilon)log_2 a, W=O(log a), without the 3|h restriction: same factor requires a product >=a^2, opposite factors give odd equal cofactors dividing two, and one factor is divisible by three. This does not exclude equal nonternary orders of size near or above 4 log_2 a.

## 3. Exact cycle restrictions beyond the unconditional width-four range

Every active h is at least L=2 log_2(a-1), since p divides 2^(h/2)+/-1. If 3|h, the stronger cyclotomic bound a<=x^2+x+1<=(x+1)^2 with x=2^(h/6) gives h>=6 log_2(sqrt(a)-1)=(3-o(1))log_2 a.

Fix epsilon>0. For sufficiently large a and W<=(6-epsilon)log_2 a, every active h>W/3; every active 3-divisible h>W/2. Every column has at most one off-diagonal entry: two parents and the target would give three primes in one residue class modulo h in an interval of span <3h. They must be a three-term AP of step h; since a>=5, its step is divisible by three, but then 2h>W. Contradiction. Thus the active graph has indegree at most one, and every nontrivial SCC is a single directed cycle (each vertex has at least one internal incoming and outgoing edge and there are exactly as many edges as vertices). The determinant is the product of factors 0 for even cycles and 2 for odd cycles, with factor one for isolated vertices.

In the same range, a 2-cycle with distinct orders would have gap D divisible by both orders and each quotient D/h in {1,2}. Necessarily the orders are h,2h with h=D/2<=W/2. This contradicts (1). A 2-cycle of equal 3-divisible orders is excluded by section 2. Hence any 2-cycle in this width range has equal non-3-divisible orders h, and for each fixed delta in (0,1), h>(4-delta)log_2 a for sufficiently large a. Its gap is exactly h, since 2h>W.

Now assume the narrower W<=(5-epsilon)log_2 a. We show **all directed cycles are even**, not just 2-cycles. If W<2L, all arcs cross the midpoint and this is immediate. Otherwise call an edge short if its absolute prime gap is <=W-L, and long otherwise. A short-edge target has h<=W-L<=(3-epsilon/2)log_2 a for large a, so is non-3-divisible. At most one such prime exists: use A115's elementary nonternary cofactor separation, or the following direct proof. For two such primes write 2^e=mp+s, 2^f=nq+t with e=h_p/2>=f=h_q/2, s,t=+/-1, m,n positive odd. R=2^(e-f), and

    (m-Rn)p=Rn(q-p)+Rt-s.

Since 2^f>=a-1, R<=2^e/(a-1), Rn<=(2^e+R)/a. The right side in absolute value is O((W+1)2^e/a)=o(a). Hence m=Rn; oddness gives R=1 and m=n. Equal signs would give p=q; opposite signs force m=1 and a factor divisible by three, impossible. Since the graph has indegree <=1, there is at most one short directed edge.

Every long edge joins the disjoint strips [a,a+L) and (b-L,b]; each has diameter <L. A cycle using only long edges is even. A simple odd cycle with a short edge would have an even-length path of long edges between the two endpoints of that edge. Those endpoints would belong to the same strip, contradicting the universal minimum edge gap L. There is at most one short edge, so all odd cycles are excluded. In this width range the determinant is exactly 1 if the graph is acyclic and 0 otherwise. In particular no nonzero determinant other than one is possible. This is a cycle-structure theorem, not an unconditional determinant-one extension of A115's width-four theorem.

## 4. Consequence for A115's upper-third branching SCCs

Under the exact hypotheses of A115's size<=4 distinct-order upper-third classification, a branching SCC contains an AP of step 3|h and an effective-order pair h,2h in the same window. In particular 2h<=W. If W<=(8-epsilon)log_2 a, then h<=(4-epsilon/2)log_2 a; (2) excludes the pair. Thus in this new width class no such branching SCC exists. This consequence uses the frozen A115 classification; it says nothing about larger SCCs or lower-order vertices. It removes the near/middle/far branching determinants from that entire restricted window regime without examining their exceptional polynomial families individually.

## 5. Scope and reproducibility

The main improvement is the exact remainder obstruction (2), its stronger logarithmic threshold, the equal-order ternary separation, and the all-cycle parity refinement. A literal triangular prime block need not have logarithmic width; the universal original and the unrestricted low-order Schur core are still open. No novelty or independent review is claimed. The [small exact checker](../sims/doubled_order_gap_director.py) tests the two polynomial identities, actual order types and both gap signs, and the geometric short-edge mechanism in exhaustive bounded integer windows; finite tests support but do not replace the analytic arguments.

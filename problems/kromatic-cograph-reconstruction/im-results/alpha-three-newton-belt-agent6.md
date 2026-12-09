# Triangular Newton belts: all one-isolate cographs of independence number three, and the arbitrary-graph classification

Agent 6, 2026-12-01. Analytic partial result for Samanta, *Kromatic Symmetric Functions and Cographs*, September 2026, Conjecture 9.2. The complete one-isolate subclass below extends the earlier weighted-apex and isolate-padding criteria; neither unrestricted conjecture is solved. Independent review and comprehensive priority assessment pending.

**Subsequent strengthening:** the [primitive full-profile isolate edge](primitive-isolate-edge-agent6.md) proves absolute irreducibility for every cograph with an isolated vertex, in all independence numbers. The present note retains its exact arbitrary-graph grade-zero classification and its larger-clique two-belt criterion.

## 1. Statements

Let C be any finite simple graph with independence number two, H its complement (a triangle-free graph containing an edge), and G=C disjoint union K_s for s>=1. Write u,v,w for the three join-polynomial variables, and t for the number of isolated vertices of H, equivalently universal vertices of C. Put P_H(u,v)=sum_{X subset V(H)} u^|X| v^e(H[X])=J_C(u,v).

**Theorem A (complete one-isolate classification).** Let r be the multiplicity of the polynomial 1+uv in P_H. Then
$
 J_{C\sqcup K_1}=(1+uv)^{\min(t,r)} R(u,v,w)
$
where R is absolutely irreducible and has positive w-degree. In particular J is absolutely irreducible iff t=0 or P_H(-v^{-1},v) is not identically zero. There is an elementary graph criterion for the latter condition: repeatedly delete an isolated vertex or a leaf together with its unique neighbor, in any order, until no such vertex remains. The evaluation is identically zero iff the residual graph has an odd-cycle connected component. This criterion is independent of the stripping order.

Consequently **every cograph of independence number three that has an isolated vertex has absolutely irreducible J**. The unrestricted disconnected independence-three cograph class consists of these, other clique-padded independence-two cographs, and unions of three cliques (already covered). The theorem also gives a rationally reducible noncograph example: (K_1 join C_5) disjoint union K_1, for which exactly one factor 1+uv occurs.

**Theorem B (general clique-padding criterion).** For every s>=2 and every C of independence number two, every nonconstant factor of J_G involves w. Let Q be the convex hull of (|X|,e(H[X])) over all subsets X. Follow its upper concave boundary from the origin to the first vertex of maximum edge count, using the positive-slope edges only. Let h_max be the first slope and (K,M_0) its endpoint. Suppose every subsequent positive-slope edge has a triangular exposed face of the form constructed in Section 4 (at least one of the two belts). Then either of the following suffices:

- gcd(s,K,M_0)=1 implies absolute irreducibility; if this gcd is a power of two, rational irreducibility.
- If H has exactly one nonempty induced subset of maximum edge density, absolute irreducibility, with no gcd restriction.

The triangle-belt hypothesis holds in particular if s>=h_max; it also holds if s<=the smallest positive lower-hull slope immediately to the right of the maximum-independent-set vertex of Q (when there are no subsequent edges it is vacuous). Section 5 gives an exact arithmetic test for all independence-two cographs.

## 2. Profiles, top coefficient, and primitive first edge

Write k=|X|, m=e(H[X]); choosing j vertices of the disjoint clique gives exponent
$
 T_j(k,m)=(k+j,m+jk,jm).
$
For each fixed profile this is affine in j. Thus the Newton polytope P of J_G is the convex hull of Q embedded at w-exponent zero and T_s(Q). It is three-dimensional: it contains the origin, the singleton exponent (1,0,0), a two-vertex edge profile (2,1,0) from H, and a point of positive w-exponent.

Let M=e(H)>0 and N_0=|V(H)|-t. The highest w part of J_G is
$
 u^{N_0+s}v^{M+sN_0}w^{sM}(1+uv^s)^t.
$
Indeed equality jm=sM requires j=s and every nonisolated vertex of H, with the t isolates freely chosen. Every factor of J has nonzero constant term, and is normalized to constant 1. A factor independent of w divides the displayed coefficient, so is a power of 1+uv^s (which is primitive and irreducible, linear in u over the rational function field in v). For s>=2 this binomial cannot divide J. Substitute u=-v^{-s}: the j=s contribution vanishes if t>0, whereas the j=s-1 highest w coefficient is the nonzero Laurent polynomial
$
 s u^{N_0+s-1}v^{M+(s-1)N_0}(1+uv^{s-1})^t
$
after substitution, of w-degree (s-1)M>0. All smaller j have lower w-degree. If t=0 the top coefficient is a monomial and there is no nonconstant w-independent factor to begin with. For s=1 the exact multiplicity of 1+uv in J_G=P_H(u,v)+u P_H(uv,vw) is min(t,r): the second term is divisible by its t-th power, the first by precisely its r-th power, and the highest w coefficient is divisible by exactly its t-th power. If r<t, reducing modulo the (r+1)-st power gives exactness; if r>=t, the highest coefficient gives exactness.

Write A=alpha(H). For h=h_max=max_{k>0} m/k, maximize the linear weight with coefficients (0,-h/s,(1+h/s)/s) on P. On Q its value is -hm/s<=0, with equality along the clique segment (k,0,0), 0<=k<=A. On T_s(Q) its value is m-hk<=0, with equality on the density edge from T_s(0,0)=(s,0,0) to T_s(K,M_0). The common maximum is zero. Intermediate j can attain it only if both endpoints do; this requires m=0 and k=0, so introduces only horizontal clique points. The resulting exposed face is the triangle with vertices O=(0,0,0), B=(max(A,s),0,0), and T=T_s(K,M_0).

The density endpoint (K,M_0) has coefficient one. To see uniqueness of the inducing subset, for two density-maximizing subsets X,Y use
e(X union Y)+e(X intersection Y)>=e(X)+e(Y)=h(|X union Y|+|X intersection Y|).
Both terms on the left are at most the corresponding h times size, so union again maximizes. The unique union of all maximizers is the maximal-size density maximizer. In particular the edge [O,T] has face polynomial 1+u^(K+s)v^(M_0+sK)w^(sM_0), since all other top density points lie on the distinct side through (s,0,0) and all lower points are horizontal. For any prime p dividing all three coordinates of T, p must divide s (otherwise first the third coordinate gives M_0=0 mod p, then the second gives K=0, contradicting the first). For p|s the remaining conditions are exactly p|K,M_0. Thus the exponent gcd has precisely the prime divisors of gcd(s,K,M_0). Over C the edge binomial is Laurent-irreducible when this gcd is one; over Q it is Laurent-irreducible for a power of two, since the lattice-primitive monomial coordinate reduces it to 1+z^(2^a). For s=1 it is always primitive.

If the nonempty density maximizer itself is unique, the entire first triangular face polynomial is Q_G(u)+u^(K+s)v^(M_0+sK)w^(sM_0), where Q_G is the clique polynomial of G. The complement of G is connected, and its independence polynomial Q_G has a simple nonzero negative root. Here is a short proof of that root fact. At the smallest positive t where any nonempty induced independence polynomial evaluated at -t vanishes, all induced evaluations are nonnegative. A minimal zero subset in a connected graph must be the full graph: adjoining an adjacent vertex to a proper minimal zero set gives a negative value by the deletion recurrence. Hence all proper induced evaluations are positive at the first zero of the full graph. The marked-vertex derivative identity gives I'(-t)=sum_x I_(H-N[x])(-t)>0. Apply this to the connected complement of G. The monomial in v,w can be made z^d by a unimodular Laurent change in those two variables. Over C(u) the face polynomial is Eisenstein at the simple root of Q_G(u), since the coefficient u^(K+s) is a unit there. The coefficients are relatively prime in the Laurent coefficient ring (the leading coefficient is a unit), so Gauss's lemma gives Laurent irreducibility. This alternative needs no gcd restriction.

## 3. Propagation through triangular faces

We recall elementary Newton-polytope facts to make the transfer precise. For a polynomial product the Newton polytope is the Minkowski sum; the exposed face at any functional is the sum of the factor faces, and the exposed polynomial is the product of their initial forms. This follows by multiplication of initial forms in an integral domain. At a vertex of P, both summand faces are singleton vertices, called its allocations. Along an edge the two endpoint allocations differ by a nonnegative scalar multiple of the edge vector, since a Minkowski summand of a segment is a parallel segment or point. On a nondegenerate triangular face all three edge fractions of each summand are equal: sum the three displacement vectors around its boundary and use independence of two edge directions. In particular collapse of one edge forces the whole triangle to collapse.

Normalize a hypothetical factorization. The face at the first triangle contains origin in both factors (the constants have weight zero and the sum of their maximal weights is zero). If the edge [O,T] is Laurent-irreducible, one factor has constant edge initial form: use a further supporting functional within that triangle, so the two faces still contain origin; their product is a binomial irreducible in the Laurent ring. Thus the factor's allocations at O,T vanish, and by the triangle lemma its allocation at B vanishes too. The same conclusion follows from irreducibility of the full triangle. We call such a summand collapsed at the initial triangle.

Now suppose the top upper boundary has successive vertices T_s(p),T_s(q) corresponding to a positive-slope edge of Q below the first. Assume the first of these vertices has allocation zero in the collapsed summand. If the two top vertices and some bottom vertex B' (of w-coordinate zero) form an exposed triangular face of P, the cross edge [B',T_s(p)] has strictly positive w-direction, since p is beyond the origin on a positive-slope boundary. The allocation of B' has w-coordinate zero (all factor exponents nonnegative). Thus the cross edge's fraction is zero, since both endpoint allocations have w-coordinate zero. The triangular face collapses, giving allocation zero at T_s(q). Inductively the final top vertex has allocation zero; this vertex has w-coordinate sM, the maximum on P. Additivity of maximal w-degrees then forces the collapsed factor to have w-degree zero. For s>=2 this is impossible for a nonconstant factor; for s=1 it proves there is at most one irreducible factor of positive w-degree, counted with multiplicity. Indeed any factorization with two positive-w factors would have one collapsed factor by the initial edge argument. This proves the claimed absolute irreducibility of R once the belt is established for s=1.

## 4. Two explicit supporting belts

For a subsequent upper edge of Q of slope h>0, write H_h=max_Q(m-hk)>0; the two upper endpoints are its maximizing vertices. Choose a linear weight (a,b,c) in 3D with
$
 a+sb=-h,\qquad b+sc=1.
$
The top maximum is sa+H_h and its top face is exactly the image of the specified upper edge. The bottom maximum is max_Q(ak+bm). Whenever these maxima agree, the exposed face of P is the convex hull of the bottom maximizing face and the top edge (intermediate j lie on connecting segments). A singleton bottom face therefore gives a triangle.

**Left belt.** Set a>0, b=-(h+a)/s, c=(1-b)/s. If A>s, there is a unique a>0 for which
$
 \max_Q\{a(k-m/s)-hm/s\}-sa=H_h.
$
The left side is a continuous convex piecewise-linear function, zero at a=0 and at least (A-s)a by the bottom vertex (A,0). Convexity therefore gives strict increase and unboundedness, proving existence and uniqueness. Its bottom supporting slope d=a/(-b)=sa/(h+a) lies in (0,s). If s=1, for every induced H-subset of k vertices and m edges there is an independent subset of size at least k-m (delete at most one endpoint per edge). Hence for m>0 the bottom weight equals a(k-m)-hm<aA; for m=0 the unique maximizing profile is (A,0). This gives a triangle for every subsequent upper edge. If A=1 then triangle-free H with an edge is K_2, whose upper boundary has just the first positive edge, so no belt is needed. This completes the geometric proof of Theorem A.

More generally if all positive lower supporting slopes of Q to the right of (A,0) are at least s, the left bottom is uniquely (A,0). This assertion includes any Q with no such slopes before the right endpoint. If A<=s, this sufficient condition need not be used, because the right belt below always works for triangle-free H in that range.

**Right belt.** Set b>=-h/s, a=-h-sb, c=(1-b)/s. There is a unique b>-h/s satisfying
$
 \max_Q\{b(m-sk)-hk\}+sh+s^2b=H_h.
$
The left side is continuous convex, zero at b=-h/s and at least sh+s^2b (use the origin profile). As before strict increase and unboundedness follow. If b<=0 the unique bottom profile is the origin. If b>0, the bottom maximizes m-Rk at R=s+h/b>s; it is a singleton unless R equals an upper slope. In particular if s>=h_max no tie is possible. For triangle-free H, every neighborhood is independent, so each degree is at most A and h_max<=A/2; thus A<=s implies the right belt works. Theorem B follows from Section 3.

These are supporting-face calculations, not assertions that every 3D polytope is indecomposable. There can be simultaneous ties on both belts; such cases are not decided by the propagation proof.

## 5. Exact parameter criterion for cographs

A triangle-free cograph H is a disjoint union of nontrivial complete bipartite graphs K_(a_i,b_i) (a_i>=b_i>=1) and t isolates: each connected nontrivial cograph is a join, and triangle-freeness forces exactly two independent join parts. Its profile polytope Q is the Minkowski sum of triangles with vertices (0,0),(a_i,0),(a_i+b_i,a_i b_i), plus the horizontal t-segment. Indeed the four rectangle corners under (x,y)->(x+y,xy) give these three extreme points, and any interior point is their bilinear convex combination. Write
$
 h_i=a_i b_i/(a_i+b_i),\quad A=t+\sum a_i,\quad H(x)=\sum_{h_i>x}(a_i b_i-x(a_i+b_i)).
$
The distinct h_i in decreasing order are the positive upper slopes; H(h) is the corresponding top maximum. The first density endpoint sums the full profiles of the maximal-density blocks. For the left belt, the only possible bottom tie is at d=a_i<s; for a>0 this follows by comparing the triangle's two nonzero vertices. Substituting a/h=d/(s-d) into the left equality gives precisely the condition
$
 H(h)/h=\frac{d(A-s)+\sum_{a_i<d} b_i(d-a_i)}{s-d}.
$
For the right belt, the only possible tie is at R=h_i>s; substituting b=h/(R-s) gives precisely
$
 H(h)/h=\frac{sR+H(R)}{R-s}.
$
Hence for each h<h_max with A>s it suffices that at least one of these two equalities has no solution in its indicated finite list. When A<=s the right belt is automatically triangular. This criterion in particular holds whenever s<=min_i a_i or s>=max_i h_i. If a single max-density block exists, the first face Eisenstein argument proves absolute irreducibility with no gcd restriction. With ties, the primitive/power-of-two gcd test uses only the maximal-density blocks, not the full graph. This is a new criterion also for intermediate s where the origin/full edge is not exposed.

Double ties are genuine: take blocks (9,3),(9,1),(1,1) plus one isolate, s=2. At h=9/10, H(h)/h=18, left d=1 and right R=9/4 both satisfy the displayed equations. This is a limitation of the criterion, **not** a counterexample to irreducibility.

## 6. The exact leaf/core obstruction

For completeness prove the evaluation assertion in Theorem A. Put E(H)=P_H(-v^{-1},v)=sum_X (-1)^|X| v^(e(H[X])-|X|), a Laurent polynomial. An isolated vertex gives the multiplier 1-v^{-1}. If l is a leaf with neighbor x, sum over l conditional on the rest. If x is selected the multiplier is 1+uv=0 at u=-v^{-1}; if x is not selected it is 1+u=1-v^{-1}. Thus E(H)=(1-v^{-1})E(H-{l,x}). Products over connected components multiply. Repeated stripping reduces to components of minimum degree at least two.

For a connected such component with n vertices and m edges, m>=n. If a nonempty proper subset of vertices R is removed, the number of lost edges minus |R| is
$
 \tfrac12\left(\sum_{x\in R}(\deg(x)-2)+|\delta(R)|\right)>0.
$
If m>n the highest exponent m-n of E is uniquely contributed by the full set (the empty exponent is zero), so E is nonzero. If m=n every degree is two, hence the graph is a cycle. For an even cycle the maximum exponent zero has coefficient two from empty and full sets. For an odd cycle, every subset X and its complement contribute opposite signs at the same exponent, since e(X)-|X|=-|delta(X)|/2. Thus E vanishes identically exactly for odd cycles. The product and stripping identities prove the criterion in every order.

For cograph H its nontrivial components are complete bipartite; stripping cannot leave an odd cycle (indeed all induced subgraphs are bipartite). Thus E(H) is nonzero. Together with the geometric argument this proves every disconnected cograph with independence number three and an isolate has absolutely irreducible J. To get the stated noncograph counterexample choose H=C_5 disjoint union K_1: E(H)=0 and t=1, so the exponent min(t,r)=1 exactly. The positive-w quotient is absolutely irreducible. This rules out a stronger arbitrary-graph version of join irreducibility even in independence number three.

## 7. Exact checks and status

[Replay](../sims/check-alpha-three-newton-belt-agent6.py) (Python 3, NetworkX) enumerates all 165 nonempty-edge triangle-free graphs in the graph atlas (through order seven), 1,155 graph/padding cases s=1..7 and 280 subsequent upper edges. It checks density endpoint coefficient one, exact first triangle/edge supports, both rational supporting weights and their full exposed supports, and the single-isolate and large-clique triangular cases. Seven graphs have odd-cycle stripping obstructions, two with an additional isolate; all exact Laurent evaluations agree. The explicit double-tie cograph example is separately checked by exact profile convolution. All assertions passed locally on 2026-12-01. The results are analytic and do not depend on these finite tests.

Source Conjecture 9.2 is in [Samanta, p.39](https://yau-assets.yau-science-awards.org/upload/202611/05/841308dcaf224f23ac04271f77217bb5.pdf#page=39); indexed text checked 2026-12-01. A scoped search did not identify this Newton-belt or leaf/core classification. Full source PDF was not retrieved, so comprehensive novelty is not claimed. The unrestricted conjectures remain open. Next obligations: simultaneous belt ties and tied density blocks with odd gcd for s>=2; analogous propagation in higher-dimensional profile polytopes. No Lean formalization or independent review of these new theorems yet; no new original-problem count.

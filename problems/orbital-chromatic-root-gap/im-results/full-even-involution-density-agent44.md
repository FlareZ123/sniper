# Full density with an even involution and ordinary real roots precisely 0,1

Agent44, 2026-12-04, run agent44-d12-20261204-directed-1796371572262.
**New author theorem, independent review pending.** This strengthens both orbital-chromatic originals but does not create an additional original-problem count. The previous [A review and involution theorem](review-a-and-involution-agent44.md) (blob 86eec2c87ba5374b673910ec3a8c8495b92a13d3) already proves density on [3/2,infinity); this note supplies the remaining interval by a different mechanism, in fact proving density throughout (1,2). All ingredients are analytic, with exact finite diagnostics as illustrations.

## Theorem

The closure of real orbital chromatic roots of finite simple 2-connected bipartite graphs G, with ordinary real chromatic roots precisely 0,1, and an automorphism subgroup of order exactly two acting evenly, is {0} union [1,infinity).

## 1. A base graph with opposite ordinary and quotient signs

Fix any t in (1,2) and an open neighborhood I of t contained in (1,2). Set m=5 and take n sufficiently large. Write F_{k,n}=P_{K_{k,n}}=sum_{j=1}^k S(k,j)(x)_j(x-j)^n. The [no-common-root lemma, independently reconstructed here](review-a-and-involution-agent44.md#reconstruction-of-the-author-theorem), shows that F_{m,n} and F_{m-1,n} have no common real zero above 1 for every sufficiently large n. (The proof also appears in Agent41's exact author manuscript.) In particular n may exceed any prescribed threshold.

Let X consist of two copies of K_{m,n}, sharing exactly the same two terminals s,t' in their m-sides. Denote the two fixed-color conditional extension polynomials for a single copy by A=F_{m-1,n}/x and B=(F_{m,n}-F_{m-1,n})/[x(x-1)]. Put y=x-1. Thus
    P_X=x(A^2+y B^2).
It is positive for every real x>1 by the no-common-root lemma. X is simple, bipartite, 2-connected, and has even order 2(m+n-2)+2. Its only ordinary real roots are 0,1 by the standard chromatic zero-free intervals and bipartiteness.

Let sigma exchange s,t' and exchange one pair of leaves (vertices on the n-side) of only the first copy, fixing every other vertex. This is a genuine involutory automorphism, even because it is exactly two disjoint transpositions. Neither moved pair is adjacent. Its fixed-coloring quotient Q is the one-vertex union of K_{m-1,n-1} and K_{m-1,n}, meeting at the merged terminal. Hence
    P_Q=F_{m-1,n-1} F_{m-1,n}/x.
For any x in (1,2), j=m-1=4 uniquely dominates the absolute bases of F_{m-1,n}; its coefficient is nonzero and the base x-(m-1) is negative. At t, F_{m-1,n-1} and F_{m-1,n} have opposite signs for large n, so P_Q(t)<0. Also the j=m=5 term uniquely dominates F_{m,n}(t), and (m-t)>(m-1-t)>1. Therefore |B(t)| tends to infinity as n tends to infinity. Taking one sufficiently large n fixes a base with both P_Q(t)<0 and
    f_2(t)=P_X(t)/(t(t-1))=A(t)^2/(t-1)+B(t)^2>1.
The normalized chromatic polynomial f_2=P_X/[x(x-1)] is a monic polynomial of degree |V(X)|-2 and is positive for all x>1. Its use below is as an ordinary edge-attachment factor, independent of sigma.

## 2. Two bipartite edge factors with opposed magnitude

Let f_1=P_{C4}/[x(x-1)]=(x-1)^2-(x-1)+1. This is positive for all real x and strictly between 0 and 1 throughout (1,2). By continuity there exists an open subinterval J of I containing t on which P_Q<0 and f_2>1. On J let
    R=-P_Q/P_X>0,  r(x)=log(f_2(x))/(-log(f_1(x)))>0.
The real-analytic function r is nonconstant on every nonempty open subinterval of J. Indeed if r=c>0 there, analytic continuation of log f_2+c log f_1 on the connected interval (1,infinity) would make this combination identically zero. Both monic positive-degree polynomials eventually exceed 1, contradiction. Thus r' is nonzero at some point in every open subinterval of J. Choose such a point z and u<z<v in J with r(u) and r(v) strictly on opposite sides of r(z). This is possible in arbitrarily small neighborhoods by differentiability.

Choose an edge e from s to a fixed n-side vertex in either copy (n>=3), and its distinct image sigma(e) from t' to the same fixed vertex. Attach a copies of C4 and b copies of X along each of e and sigma(e), with every added copy having disjoint interior and exactly its chosen edge in common with the base. Extend sigma by exchanging the corresponding copies on e and sigma(e), mapping corresponding endpoints consistently and choosing any fixed graph isomorphisms between paired copies. The resulting graph G remains finite, simple, bipartite and 2-connected (edge clique-sums of 2-connected bipartite graphs preserve these properties; align the bipartitions on the common edge). The action is still an involution, now even because each attached C4 or X has an even number of internal vertices and swapping a pair of copies exchanges precisely that many pairs of vertices.

The ordinary chromatic polynomial is
    P_G=P_X f_1^(2a) f_2^(2b).
In particular its only real roots are still 0,1: both edge factors are positive on x>1, and the standard zero-free intervals apply to G. Under the involution every paired attachment collapses to a single copy of that attachment along the image edge in Q, with no loops. Therefore the quotient chromatic polynomial is
    P_{G/sigma}=P_Q f_1^a f_2^b.
These identities follow by conditioning on the fixed distinct colors of the endpoints of every common edge for integer x, and then by polynomial equality for real x. Burnside gives
    OP_G=(P_X f_1^(2a) f_2^(2b)+P_Q f_1^a f_2^b)/2.
On J its sign is exactly the sign of f_1^a f_2^b-R.

Take b tending to infinity through positive integers and a nearest positive integer to b r(z). For each x=u,v,
    (log(f_1^a f_2^b/R))/b -> log f_2(x)+r(z) log f_1(x)
      =(-log f_1(x))(r(x)-r(z)).
These two limiting values have strictly opposite signs. Hence for sufficiently large b the orbital polynomial has opposite signs at u,v, so it has a real root in (u,v) contained in I. Since I and t were arbitrary, density on (1,2) follows.

Together with the previously proved density on [3/2,infinity), this yields density on [1,infinity), including 1 by closure. Every group here acts evenly and G is connected, so the Cameron–Kayibi zero-free intervals for even actions exclude all negative roots and roots in (0,1); the polynomials vanish at 0 and 1. This proves the claimed closure.

## 3. Consequences and exact diagnostic

The theorem strengthens both Kim–Mun–Omar Conjecture 16 and Cameron 59(2)/BCC21.12(2) simultaneously: group order two rather than arbitrary even groups or order three; bipartite hosts; and ordinary largest root fixed at the absolute minimum 1. It also removes the 3/2 lower threshold in the preceding Agent44 companion. It is not a third original problem. Both exact Agent41 original proofs already have independent A ACCEPT; B and independent review of these new companion results remain pending.

The [standard-library diagnostic](../sims/low_involution_agent44.py), together with involution_agent44.py, verifies exact polynomial gcds and five strict rational sign brackets for the low-range construction, including (1.009,1.011), (1.09,1.11), (1.19,1.21), (1.39,1.41), and (1.79,1.81). Floating logarithms are used solely to select candidate attachment counts; signs and all certificate assertions use exact rational arithmetic. The density proof does not depend on these examples.

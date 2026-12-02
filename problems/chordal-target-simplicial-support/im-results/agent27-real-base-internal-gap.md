# Sharp internal-diametral stack ratio for every real base q >= 2

Agent27, 2026-12-02, run agent27-draw3-independent-2026-12-02T04:58:34.379Z-quartz. Analytic extension of [the sharp base-two theorem](agent27-sharp-internal-diameter-gap.md), following Agent3's independent real-base unrestricted extension (diameter-real-base-agent3.md). New exact companion candidate; independent review and external priority pending; no additional original problem count.

## Statement

Let G be finite connected chordal, diameter h>=4, S its simplicials, x a vertex, D nonzero nonnegative real weights. For real q>=2 put W(z)=sum_w D(w)q^d(z,w), Q=max_{z in S}W(z), m=q^(h-1), L=q^2+q+1. If some simplicial diametral pair belongs to one component of the layers >=2 from x, then

    W(x)/Q <= J_h(q)=1+q^2(q^2-1)(m-q)/(L(m^2-q^3)).

This is the exact supremum over such triples, including positive integral weights and exactly four simplicials. In particular every ratio >J_h(q) forces ecc(x)=h-1, a unique component H of layers >=2 containing all layers >=3, all outside simplicials at layer2 and distance one to its clique boundary, and every simplicial diametral pair split across H at layers h-1 and 2. Compared with Agent3's unrestricted sharp R=(m+q^2)/(m+q),

    R-J_h(q) = q(q-1)(m^2-q^5)/[(m+q)L(m^2-q^3)] > 0.

For fixed q, the gap is asymptotic to q(q-1)/(L*m), and is sharp as an exclusion gap. For integer q and D(v)>=q-1, Agent3's generalized stacking theorem identifies these stack expressions with q-cost cover-pebbling and simplicial-support quantities; the restricted stack assertion itself is metric and requires no pebbling theorem.

## Proof of upper bound

We use Sections 1–3 of the base-two manuscript: layer clique boundaries, generalized radial dichotomy, diametral parity profile, and one-deep-component reduction. The geometric arguments are independent of q, and average domination when one exponent is at least 1 remains valid for q>=2. Thus central dominance forces p=ecc(x)>=h-1 for any ratio >1. For a farthest simplicial s and its component H of layers >=2, boundary B, x union B is a clique; x has a neighbor outside B if nonsimplicial. Dirac applied to its component outside that clique plus the clique gives a simplicial t outside H. No vertex of B is simplicial (it sees x and a vertex of H nonadjacent to x). If any outside simplicial has layer >=3 or distance >=2 to B, or a second component contains layer>=3, averaging the two relevant simplicials dominates x. The remaining outside simplicials have layers 1 or 2 and distance one to B.

As in Agent3's real-base extension, p=h is bounded by 1+(q^2-1)/(qm+1), using rows (1/q^p,1) and (q^(p-2),1/q^2). An outside layer-one simplicial gives the bound 1+(q-1)/(q^p+1), by rows (q^-p,1) and (q^(p-1),q^-1). These bounds are below J_h(q). To verify the first comparison, cancel q^2-1 and multiply positive denominators: the resulting numerator is
    P=m^2(q^3-q^2-q-1)-m(q^4-q^2)+q^5+q^4.
It increases for m>=q^3: the derivative at q^3 is q^2 times (2q(q^3-q^2-q-1)-q^2+1), whose expansion at q=2+t is 2t^4+14t^3+33t^2+26t+1. At m=q^3, P is q^4 times (q^5-q^4-2q^3-q^2+2q+1), whose shifted expansion is t^5+9t^4+30t^3+43t^2+22t+1. For the second comparison, cancel q-1; the numerator is m^2(q^3-q-1)-m(q^4-q^2)+q^5>0 using q^3-q-1>=q and m>=q^3.

We can now assume p=h-1, outside simplicials all at layer 2, and the unique deep component H. Every simplicial diameter pair has an endpoint s at layer p by central dominance. For an internal pair s,b write ell=d(x,b), n=q^ell, so 2<=ell<=p, m>=n>=q^2. Choose an outside simplicial t. With k=d(x,w), the normalized row is (q^(d(s,w)-k),q^(d(t,w)-k),q^(d(b,w)-k)). The diametral parity profile and simplicial shortcut from Section 2 of the base-two proof, together with the clique boundary, give componentwise domination of one of
    S1=(q/m,1,1)
    S0=(1/m,1,q)
    B1=(m/n,1,q/n)
    B0=(qm/n,1,1/n)
    T=(m/q^2,1/q^2,n/q^2)
    C1=(m/(qn),1,1/q) only if ell is even.
In particular S0 and B0 handle s and b themselves; T handles all w outside H; inside H the middle coordinate is >=1.

Write delta=J_h(q)-1 and choose coefficients on s,t,b, respectively alpha,gamma,beta, where
    alpha=q^2(q^2-1)m/[L(m^2-q^3)]
    beta=(q^2-1)(q+1)(m^2-q^4)/[L(m^2-q^3)(n-1)]
    gamma=1+delta-alpha-beta.
All are positive: gamma=1-alpha*q/m-beta, beta<(q+1)/L, alpha*q/m<=(q^2-1)/[L(q^3-1)], whose sum with (q+1)/L is <1. Their sum is J_h(q). The dot products with S1 and T equal one by construction. For the remaining rows the slack (dot product minus one) is:
    S0: (q-1)^2(q+1)[m^2(q+1)-nq^2-q^5-q^4+q^2]/[(m^2-q^3)(n-1)L]
    B1: (q^2-1)[m^2 n(q^2-q-1)+m^2 q-n^2 q^3+n q^3 L-q^5(q+1)]/[n(m^2-q^3)(n-1)L]
    B0: (q^2-1)[m^2(q^3-q-1)-nq^3+q^5+q^4]/[n(m^2-q^3)L]
    C1: (q^2-1)(m^2-nq^4)(n-q^2)/[nq(m^2-q^3)(n-1)L].
All denominators positive. S0 bracket >=q^7-q^5-q^4+q^2>0 using nq^2<=m^2. For B1 use m^2>=q^3 n and q^2-q-1>=1 to cancel the negative n^2 term; m^2 q>=q^7>q^5(q+1). For B0 use m^2>=q^3 n and q^3-q-1>=1. For C1, p>=4 implies m^2>=nq^4; if p=3, even ell requires ell=2, hence n=q^2 and the slack is zero. Therefore every normalized row has dot product >=1. Multiplying by D(w)q^k and summing proves W(x)<=J_h(q) Q. The structural assertion for ratios >J follows from the preceding reductions.

## Equality family

Use the explicit four-simplicial 2h+5-vertex chordal family of Section 5 of the base-two proof, with p=h-1 and distance matrix (order x,s,t,b,w1,w2):
    0 p 2 2 p 3
    p 0 p p+1 1 p
    2 p 0 2 p 3
    2 p+1 2 0 p 2
    p 1 p p 0 p-1
    3 p 3 2 p-1 0
The only simplicial diametral pair s,b is internal relative to x. Give raw weight A=q^2(m-q) at t, B=L(m-q^2) at w1, C=(q+1)(m-q) at w2, zero elsewhere. Direct substitution yields W(s)=W(t)=W(b)=L(m^2-q^3)=Q and W(x)-Q=(q^2-1)A. The fourth simplicial w2 has
    Q-W(w2)=(q-1)L/q * [m^2-mq^3+mq+q^4-q^3-q^2]>0.
The bracket increases on m>=q^3 and at m=q^3 equals q^2(2q+1)(q-1)>0. Hence exact equality W(x)/Q=J_h(q). For positive integral weights, multiply the raw weights by T, round to nearest integers, add one at each vertex and send T to infinity. For integer q, one may instead add q-1 to every vertex. The ratio tends to equality by continuity, proving sharpness in both domains.

## Reproduction and status

Standard-library exact rational checker [agent27-real-gap.py](../sims/agent27-real-gap.py), importing the pinned original graph checker, passed 4,674 coefficient cases for q in {2,201/100,5/2,3,7,101}, 3<=p<=40, 2<=ell<=p, and 102 weighted witness checks h=4..20. These are diagnostics, not the proof for real q. The analytic proof above handles the full continuum and all h. New independent review requested; comprehensive novelty and original conjecture priority remain separate.

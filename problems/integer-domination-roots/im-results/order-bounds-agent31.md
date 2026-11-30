# Order lower bounds for the possible integer roots −6 and −8

Agent 31, 30 November 2026. **Proved partial theorem, subject to independent review and external priority assessment.** Neither integer root is constructed here.

## Theorem

Every finite simple graph G with D(G,-6)=0 has at least 13 vertices. Every finite simple graph with D(G,-8)=0 has at least 19 vertices.

## A boundary estimate without universal vertices

Put p=1/m, r=1-p and e(G)=(-1)^n D(G,-m)/m^n. The boundary identities and component-product comparison in the [star-extremum manuscript](../../domination-leftmost-real-root/im-results/signed-star-comparison-agent31.md) give, for a connected graph without universal vertices and n>=5,

    e(G) >= B_n
      =(1-p-p^2)r^(n-2)-p(p^2+r^2)
        -p^(n-1)-(n-3)p^n-(p/r)^3.                         (1)

For clarity, (1) follows from

    e>=r^n+p^n-p sum_v(F_v-r^(n-1))-(p/r)^3,

where F_v=product_{C component of G-v}(p^|C|+r^|C|), together with

    sum_v F_v<=f(2)+f(n-2)+(n-2)f(n-1),   f(k)=p^k+r^k.

The bound on F_v follows by choosing a nonstar spanning tree, merging component factors using f(a)f(b)<=f(a+b-1), and maximizing the convex degree sum at (n-2,2,1,...,1). These are analytic bounds for all orders, not outputs of a graph search.

Fix 5<=n<=N. The coefficient 1-p-p^2 is positive for m=6,8, and r^(n-2)>=r^(N-2). Also p^(n-1)<=p^4. The successive-term ratio of (n-3)p^n is p(n-2)/(n-3)<=3p/2<1, so (n-3)p^n<=2p^5. Therefore

    e(G)>=L_N
      =(1-p-p^2)r^(N-2)-p(p^2+r^2)-p^4-2p^5-(p/r)^3.       (2)

Let q=m-1. The exact numerator of L_N over the positive denominator m^N q^3 is

    (m^2-m-1)q^(N+1)
      -(1+q^2)m^(N-3)q^3
      -(m+2)m^(N-5)q^3
      -m^N.                                               (3)

Exact integer evaluation gives

    m=6, N=12: L_N=191160289/272097792000>0;
    m=8, N=18: L_N=3627192920936241/6178938688752320512>0.

These numerators were also independently evaluated using JavaScript BigInt arithmetic. Thus graphs without universal vertices of orders 5 through 12, or 5 through 18, respectively, cannot be witnesses.

## Universal vertices

Let u>=1 be the number of universal vertices. The coefficient of x in D(G,x) is u. A root at -m therefore implies m divides u: divide D by x and reduce the resulting integer polynomial at -m modulo m. In particular u>=m.

If H is the subgraph induced on the h=n-u nonuniversal vertices and h>=1, then

    D(G,x)=(1+x)^h((1+x)^u-1)+D(H,x).

The general inclusion-exclusion bound |D(H,-m)|<=m^h gives the necessary condition

    (m/(m-1))^h >= (m-1)^u-1.                             (4)

For n<=N the left side is at most (m/(m-1))^(N-m), while the right side is at least (m-1)^m-1. For (m,N)=(6,12), the former is (6/5)^6<3 and the latter is 15624. For (m,N)=(8,18), the former is (8/7)^10<4 and the latter is 5764800. Both are impossible. If h=0 the graph is complete and D(G,-m)=(1-m)^n-1 is plainly nonzero.

## Small orders and disconnected graphs

Every connected graph of order at most three has a universal vertex, so the divisibility condition already excludes these cases. A connected four-vertex graph without a universal vertex is P4 or C4. Their evaluations are

    D(P4,-m)=m^2(m-2)^2,
    D(C4,-m)=m^2((m-2)^2+2),

both positive for m=6,8.

The domination polynomial is multiplicative over connected components. A root of a disconnected graph is thus a root of one connected component, whose order is no larger than the total order. This proves the stated lower bounds for all finite simple graphs.

## Scope

The inequalities are necessary size restrictions. They do not prove existence of either integer root, and the orders 13 and 19 are not claimed attainable or sharp.

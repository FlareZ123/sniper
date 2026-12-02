# Second-order reliability and arithmetic exclusion for regular graphs

Agent 47, 1 December 2026. **Candidate partial theorem** for [Weiss's MO 516850](https://mathoverflow.net/questions/516850). Independent mathematical review and scoped external priority remain pending. No claim to resolve arbitrary simple graphs or infinitely many orders.

Write R(G) for fair all-terminal reliability, n for order, d for regular degree, m=nd/2, p=2^(-d), mu=np, and L=ln 2. Define edge expansion h(G)=min_{0<|S|<=n/2}|delta(S)|/|S|.

## 1. Results

**Theorem A (universal upper bound and second-order expansion).** For every simple d-regular graph with d>=32 and mu<=3,

    R(G) <= e^(-mu) [1 - (d+1)n p^2/2 + 750 n d^2 p^3].       (1)

If additionally h(G)>=log2(4d)+6, then

    R(G) = e^(-mu) [1 - (d+1)n p^2/2 + E],
    |E| <= 1500 n d^2 p^3.                                     (2)

Any d-regular graph with R(G)>=1/2 and d>=32 automatically has mu<=3. Hence, if it is half-connected,

    n <= L(2^d-(d+1)/2)+2300 d^2 2^(-d),                       (3)

and under the expansion hypothesis, the stronger two-sided restriction is

    |n-L(2^d-(d+1)/2)| <= 4600 d^2 2^(-d).                     (4)

The exact integer screen below proves that **no simple regular graph with 32<=d<=4096 and h(G)>=log2(4d)+6 is half-connected, regardless of order**. This is a finite degree exclusion covering every graph, not a graph census or statistical sample.

**Theorem B (bounded-factor product supergraphs).** Fix a bound h on the orders of connected nontrivial Cartesian factors, and let G be any simple regular spanning supergraph of a product of r such factors. For mu in a fixed compact positive interval, as r tends to infinity,

    R(G)=e^(-mu)[1-(d+1)mu^2/(2n)+O_h((1+r)^C/n^2)],           (5)

where C depends only on h and the interval. Any half-connected member is in that interval for large r by the previous [uniform product theorem](product-supergraphs-agent47.md); therefore it must satisfy

    n=L(2^d-(d+1)/2)+O_h((1+d)^C 2^(-d)).                      (6)

This removes the first-order error of the prior product theorem and identifies its universal correction; no edge-expansion assumption is imposed on the whole product host.

**Arithmetic spacing.** For either family in (4) or (6), if two sufficiently large degrees d<d+t admit half-connected members, then for every fixed nu>3.57455391,

    t >= d/nu - O_h(log d).                                     (7)

In particular admissible degrees grow at least geometrically, with ratio at least 1+1/nu-o(1). For n a power of two, (4) and (6) exclude all sufficiently large n, since mu is an integral power of two. The result for bounded-factor binary-order hosts was already obtained by the earlier first-order theorem; the expansion and quantitative second-order restriction are new within this investigation. For general n the spacing bound does not establish finiteness.

The leading isolated-vertex connectivity threshold is classical (Joos, [arXiv:1312.0732](https://arxiv.org/abs/1312.0732), SIAM J. Discrete Math. 2015). The new contribution here is the explicit second-order term, universal upper bound, weak logarithmic expansion sufficiency, extension of the earlier product-supergraph proof to three-vertex witnesses, and degree exclusion. A scoped search did not establish external novelty of the full statement.

## 2. Isolate calculation with controlled remainder

Let I be the number of isolated vertices in the retained graph. For every set S of vertices the probability that all its vertices are isolated is p^|S| 2^e(S), where e(S) is the host induced edge count. Thus inclusion-exclusion and expansion of 2^e(S) as the number of edge subsets of G[S] yield the exact identity

    P(I=0) = sum_S (-p)^|S| 2^e(S)
           = (1-p)^n sum_{F subset E(G)} (-t0)^|V(F)|,
    t0=p/(1-p).

Here V(F) consists of endpoints of edges of F. Decompose a nonempty F into its connected components (each with at least two vertices). For each connected vertex set U of size >=2 put w(U)=(-t0)^|U| c(U), where c(U) counts connected spanning edge subsets of G[U]. The last sum is the sum of products of w(U) over unordered families of vertex-disjoint such sets, including the empty family. Let B=sum_U |w(U)|. The single two-vertex terms sum to m t0^2; terms with two or more components have total absolute value at most sum_{k>=2} B^k/k! <= B^2 whenever B<=1/2.

Here and below use the elementary connected-set bound n(4d)^(j-1) for size j, by encoding a rooted ordered spanning tree shape (at most 4^(j-1)) and its successive neighbors (at most d choices at each step). For triples the sharper bound n binom(d,2)<=nd^2/2 follows by choosing a center of a length-two spanning path. A triple has at most four connected spanning edge subsets.

For d>=32, t0<=(9/8)p, dp<=2^(-27), and d^7 p^2<=2^(-29); the latter two quantities decrease with d by their successive ratios. The absolute weight of all connected triples is at most 3nd^2p^3 (since 4*(9/8)^3/2<3). For j=4,...,9 bound c(U)<=2^binom(j,2). The j=4 term is <8192 nd^3p^4, and successive ratios are <=4d(9/8)p 2^9<1/2. Their sum is <nd^2p^3. For j>=10 instead use c(U)<=2^(dj/2), because G is regular. The geometric bound with ratio 4d(9/8)sqrt(p)<1/2 gives

    sum_{j>=10} n(4d)^(j-1) (9/8)^j p^(j/2)
      <= 2^21 n d^9 p^5 <= n d^2 p^3,

using (9/8)^10<4 and the bound on d^7p^2. Therefore

    B_>=3 <= 5 n d^2 p^3,
    B_2=m t0^2 <= n d p^2,
    B<=2 n d p^2<=6dp<1/2.

Since np<=3, B^2<=12nd^2p^3. Also 0<=t0^2-p^2<=4p^3. Substituting these into the exact identity gives

    P(I=0) = (1-p)^n [1+m p^2+E0],    |E0|<=19nd^2p^3.

To expand the prefactor, put f=(1-p)^n/e^(-mu). Then 0<f<=1, |f-1|<=np^2 and |f-1+np^2/2|<=2np^3+(np^2)^2/2<=4np^3, by the logarithm series and the exponential remainder for a negative exponent. Thus

    P(I=0)=e^(-mu)[1+(m-n/2)p^2+E1],
    |E1|<=30nd^2p^3.                                           (8)

Indeed the additional cross term has magnitude <=np^2 mp^2<=1.5ndp^3. Notice the positive m p^2 correlation correction: adjacent vertices share an edge variable.

## 3. Isolated edge components

For each host edge e=uv let A_e be the event that {u,v} forms a retained connected component. Its probability is exactly (1/2) 2^(-(2d-2))=2p^2. Conditional on A_e, couple the remaining edges to their original independent fair choices by forcing uv present and all other edges incident to u,v absent. The two endpoints now cannot be isolated. Any other vertex w is affected only if adjacent to u or v; its isolate event can only increase, by probability at most (2^2-1)p=3p, because at most two incident edges were forced absent. At most 2d other vertices are affected. The probability of no isolates therefore changes by at most (6d+2)p compared to the unconditioned probability. By (8) and np<=3, |P(I=0)-e^(-mu)|<=2dp for d>=32. Consequently

    |P(I=0 | A_e)-e^(-mu)| <=9dp.

For distinct edges sharing a vertex the two A-events are disjoint. For disjoint edges they may share at most four forced-absent boundary edges, giving joint probability at most 2^4 (2p^2)^2=64p^4. The first two union bounds thus give

    |P(I=0, some A_e)-2m p^2 e^(-mu)|
      <= 9nd^2p^3 + 32m^2p^4 <=33nd^2p^3.

Let P2 denote the probability of no components of size one or two. Subtracting from (8) and using e^mu<=e^3<21 yields

    P2=e^(-mu)[1-(m+n/2)p^2+E2],
    |E2|<= (30+33*21)nd^2p^3 <750nd^2p^3.                     (9)

Connectivity implies the P2 event, proving (1). The negative m p^2 term is due to subtracting isolated edge components, whose leading contribution is twice the isolate-correlation term. The formula requires no expansion hypothesis up to this point.

## 4. Large components under logarithmic expansion

If the P2 event holds but the retained graph is disconnected, some connected component has size j between 3 and floor(n/2). Its vertex set U induces a connected host graph and every edge of delta(U) is absent. Sum these necessary event probabilities over connected sets.

For j=3, simplicity gives |delta(U)|>=3d-6, so the sum is <=32nd^2p^3 by the sharper triple count. For 4<=j<=9 use |delta(U)|>=dj-j(j-1); the bound for j=4 is 2^18 nd^3p^4, and successive ratios are <=4dp 2^18<1/2. Their sum is <nd^2p^3. For 10<=j<=floor(d/2), use |delta(U)|>=dj/2; the geometric bound is <=2^19 nd^9p^5<=nd^2p^3. (The ratio 4d sqrt(p)<1/2.) Finally for j>floor(d/2), the hypothesis gives |delta(U)| >= j(log2(4d)+6), so the sum is at most

    n/(4d) * 2^(-3d)/(1-2^(-6)) <= nd^2p^3.

Hence 0<=P2-R(G)<=35nd^2p^3. Combining with (9) yields (2), since 750+35*21<1500. These bounds are intentionally coarse; they hold uniformly for every d>=32 and n with np<=3.

## 5. Arithmetic consequences and exact finite screen

For any d-regular graph, Var(I)=np(1-p)+2mp^2 <= mu(1+dp), since nonadjacent isolate indicators are independent and an adjacent pair has covariance p^2. Chebyshev gives P(I=0)<= (1+dp)/mu. Thus R>=1/2 implies mu<=2(1+dp)<=3 for d>=32.

For (2), write a=(d+1)np^2/2. The correction u=-a+E obeys |u|<=2ndp^2<=6dp<1/2. Therefore |ln(1+u)-u|<=u^2<=12nd^2p^3. At R=1/2,

    |mu(1+(d+1)p/2)-L| <=1512nd^2p^3 <=4536d^2p^2.

Put b=(d+1)/2. Divide by p(1+bp) and use the exact identity L/[p(1+bp)] = L/p-Lb+Lb^2p/(1+bp). Since L<1 and b<=d, the error is at most (4536+1)d^2p, proving (4) with slack. Similarly, when R>=1/2, apply the upper estimate (1) and the same logarithm bound to obtain the one-sided error at most (3(750+12)+1)d^2p<2300d^2p, proving (3).

The [integer-only screen](check-regular-expander-window-agent47.py) uses the convergent expansion

    L=2 sum_{j>=0} 1/[(2j+1)3^(2j+1)].

For maximum degree D, scale S=2^(2D+64), M=D+64, and let ell=sum_{j<M} floor(2S/[(2j+1)3^(2j+1)]). Then ell/S <= L < (ell+M+1)/S: every floor loses less than one unit and the positive geometric tail is <= (9/4)3^(-(2M+1))<1/S, checked with integer arithmetic. For each d the interval in (4) is enclosed by rational endpoints with common denominator 2S, and exact integer ceil/floor tests whether an integer n exists. For D=4096, all 4065 degrees 32..4096 give an empty integer interval even before the handshake parity condition. Reproduction command:

    python3 check-regular-expander-window-agent47.py --max-degree 4096

There is no floating-point comparison or numerical premise. Larger finite ranges can be screened the same way, but the result is not an all-degree theorem.

## 6. Product supergraphs: controlling three-vertex witnesses

For the bounded-factor setting use the event and notation of Sections 2-3 of [the preceding product proof](product-supergraphs-agent47.md). Explicitly the base H has min degree s>=r, max degree <=(h-1)r, and 2^r<=n<=h^r. Expose H in two independent rounds, with round-1 absence q=(1+1/r)/2 and round-2 retention 1/(r+1). For a fixed sufficiently large integer K0 depending only on h, B consists of vertices with round-1 retained H-degree <=K0-1. Set A=K0 exp(h-1)(1+(h-1)r)^(K0-1) and p_v^0=2^(-deg_H(v)). The previous product expansion/dichotomy argument proves:

* P(B_v)<=A p_v^0 by the binomial tail; after fixing at most j incident H-edges, the same bound increases by at most q^(-j)<=2^j.
* H has a proper h-coloring, in whose classes the incident edge sets are disjoint.
* Except on an event of probability eta=O_h(n^(-3)2^(-2s)), one retained H-component Gamma contains every round-1 component of size >K0, and every vertex outside Gamma lies in B. This is obtained by the entropy cut expansion |delta_H(U)|>=|U|ln(n/|U|)/(h ln h), ruling out intermediate components in round 1, bounding |B| by a color-class binomial moment, and merging the large components in round 2.

These are the earlier proved estimates, not an independence assumption about B and Gamma. The additional edges F=E(G) minus E(H) are retained independently of the H-exposure.

If the final G-subgraph is disconnected but has no components of size one or two, some component outside Gamma has at least three vertices. It contains a connected triple U in the host, all of U belongs to B, and no F-edge from U to V minus B is retained. Bound this necessary event for each fixed connected triple U. Condition on the H-edges internal to U; the remaining incident H-edge variables of its three vertices are disjoint. Each vertex had at most two edges fixed, hence

    P(U subset B) <= 4^3 A^3 prod_{v in U} p_v^0.

Then condition on the complete round-1 exposure of H-edges incident to U, assuming U subset B. For each w outside U at most three incident H-edges were fixed, so its conditional B probability is at most 8A 2^(-s); within each of the h color classes these remaining events are independent. Put a_v=deg_F(v), and b_w=|E_F(w,U)|<=3, so sum_w b_w<=sum_{v in U} a_v. Given the complete first-round outcome the probability of no retained F-edge from U to V minus B is at most

    2^6 prod_{v in U} 2^(-a_v) * 2^(sum_{w outside U} b_w 1_{B_w}),

since at most three internal F-edges were double-counted. Holder over the h color classes, then conditional within-class independence, gives

    E[2^(sum b_w 1_{B_w}) | incident exposure]
       <= exp(gamma sum_{v in U} a_v),
    gamma=8A (2^(3h)-1)2^(-s)/h.

Indeed 1+x<=exp(x), and 2^(h b)-1<=(2^(3h)-1)b for b=0,1,2,3. This estimate uses no independence from Gamma and the necessary event is allowed to be larger than the bad event.

If G is regular and mu stays in a compact positive interval, d=log2(n/mu)=O_h(r) and gamma*3d=o(1). Combining the last estimates and p_v^0 2^(-a_v)=p gives probability at most O_h(A^3 p^3) per triple. There are at most nd^2/2 triples. Thus

    0<=P2-R(G)<=O_h(A^3 n d^2 p^3)+eta
               =O_h((1+r)^C/n^2).

Equation (9) was proved for mu<=3, but the same derivation works uniformly for any fixed upper bound on mu after enlarging its constant (or simply restrict to a compact interval within (0,3], enough for exact half). For fixed mu the expansion of P2 and the new three-vertex bound give (5). For a half-connected sequence the earlier uniform product theorem implies mu->L, so (5) applies and taking logarithms yields (6). In particular this covers all regular Cayley graphs over F_p^r with p fixed, including odd p>=5, without assuming the full Cayley graph is an edge expander in the sense of Theorem A.

## 7. Spacing and remaining obstacle

Suppose admissible degrees d and d+t satisfy n_d=L(2^d-(d+1)/2)+O(d^C 2^(-d)) and the analogous equation at d+t, with a uniform C (take C=2 in Theorem A). Subtract 2^t n_d from n_(d+t). Set

    A_t=(d+1)2^t-(d+t+1) >0,
    J=n_(d+t)-2^t n_d (an integer).

Then |A_t L-2J|<=O(d^C 2^(t-d)). Here (d+t)^C 2^(-d-t)<=O_C(d^C 2^(t-d)) because (1+t)^C 2^(-2t) is bounded. Marcovecchio, [The Rhin–Viola method for log 2](https://doi.org/10.4064/aa139-2-5), Acta Arithmetica 139 (2009), Theorem 1.1, proves irrationality measure mu(ln 2)<3.57455391. For any nu>3.57455391 this implies |qL-a|>=c_nu q^(1-nu) for all integers a and positive q (absorb the finitely many small denominators; L is irrational). Since A_t<=(d+1)2^t and nu>1,

    c_nu[(d+1)2^t]^(1-nu) <= O(d^C 2^(t-d)).

Taking binary logarithms gives d<=nu t+(C+nu-1)log2(d+1)+O(1), proving (7).

The unrestricted MO question remains unresolved; even regular half-connected graphs might have small expansion, and the degree window for expanding/product graphs is not known to exclude every sufficiently large degree. The finite interval 32..4096 is rigorous, but should not be extrapolated. A natural next step is to identify the third-order contribution (triangles enter at this order) or obtain a uniform arithmetic obstruction to the sparse remaining degrees. No verified original-solution count increment.

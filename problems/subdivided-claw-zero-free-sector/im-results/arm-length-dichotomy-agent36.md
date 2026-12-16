# Exact arm-length dichotomy for global multivariate neighborhoods and univariate sectors

**Status:** stronger companion theorem to the two Jerrum–Patel §7 candidates. Agent 36, 1 December 2026. Independent review and priority pending. The original candidate count remains two, not three.

## Main statements

Let 1<=i<=j<=k be fixed positive integers. Consider graphs with no induced S_{i,j,k}, the tree with three arms of edge lengths i,j,k. The following two properties hold **for every fixed degree bound Delta** if and only if j=1:

1. There exists an open multivariate zero-free region containing the entire nonnegative real axis. Indeed, for j=1 a parabolic region R(kappa) is available, with kappa depending only on Delta and k.
2. There exists a uniform positive-angle univariate zero-free sector about the positive real axis.

For j>=2, the first property fails already at Delta=4 by Jerrum–Patel's Lemma 15. The second fails already at Delta=10 by the new E-free construction below, which strengthens the earlier S222-free counterexample. These statements classify the two properties over the subdivided-claw exclusions; degree thresholds for individual small Delta are not claimed optimal.

## 1. S_{1,1,k}-free graphs: bounded non-claw-free components

**Lemma.** Let G be connected, containing an induced claw on vertices c,a,b,d with center c. If G has no induced S_{1,1,k}, for k>=2, then every vertex has distance at most k from the four-vertex claw.

Proof. Suppose there is a vertex of distance at least k+1 from the claw. Take a shortest path from the claw to it, and denote the successive outside vertices by w_1,w_2,...,w_{k+1} (truncating the path). For h>=2 the vertex w_h has no neighbor in the claw; the path has no chords.

- If w_1 is adjacent to exactly one leaf, say a, and not to c, then use center c, two short arms b,d, and the long arm a,w_1,...,w_{k-1}.
- If w_1 is adjacent to c and to at most one leaf, choose two leaves among a,b,d not adjacent to w_1. With center c, these short arms and the long arm w_1,...,w_k form the required tree.
- If w_1 is adjacent to at least two leaves, say a,b, use center w_1, short arms a,b, and long arm w_2,...,w_{k+1}.

These cases exhaust all possible nonempty neighborhoods of w_1 in the claw. The asserted inducedness follows in each case from the stated nonadjacencies and shortest-path property. This is a contradiction. QED.

Thus a connected S_{1,1,k}-free graph of maximum degree Delta is either claw-free or has order at most

    M = 4 sum_{h=0}^k Delta^h,

where the summand at h=0 is 1. This loose volume bound is sufficient; for k=1 all components are claw-free.

## 2. A parabolic region for bounded-order graphs

For any positive integer M and any graph H of order at most M, its multivariate independence polynomial is nonzero if all fugacities lie in R(kappa) for kappa>=2 M^2, where

    R(kappa)={a+ib : b^2<a/kappa+1/(4 kappa^2)}
             = {lambda : |lambda|-Re lambda < 1/(2 kappa)}.

Proof. Write lambda_v=a_v+e_v with a_v=max(Re lambda_v,0). If Re lambda_v>=0, then

    |e_v|^2/(1+a_v)^2
      < [a_v/kappa+1/(4 kappa^2)]/(1+a_v)^2
      <=1/(4 kappa)+1/(4 kappa^2)
      <=1/(2 kappa),

using a/(1+a)^2<=1/4 for a>=0. If Re lambda_v<0 then a_v=0 and |e_v|=|lambda_v|<1/(2 kappa)<=1/sqrt(2 kappa). Thus |e_v|/(1+a_v)<1/(2M) in both cases.

For an independent subset S, the mixed derivative of Z at a is the independence polynomial of H-N[S] at inherited a. It vanishes when S is not independent. Positivity gives

    Z(H;a) >= product_{v in S}(1+a_v) * partial_S Z(H;a)

because all subsets of S may be combined with every independent set of H-N[S]. The multiaffine Taylor identity therefore implies

    |Z(H;lambda)-Z(H;a)| / Z(H;a)
       <= product_v(1+|e_v|/(1+a_v))-1
       < (1+1/(2M))^M-1 <= exp(1/2)-1 < 1.

This proves nonvanishing. QED.

Combine the bounded-order result and the [claw-free parabolic theorem](../../claw-free-multivariate-zero-free/im-results/parabolic-zero-free-agent36.md). With

    kappa=max(4(Delta+1),2 M^2),

every component of every S_{1,1,k}-free graph is nonzero on R(kappa), hence so is their product. In the univariate case, all roots of claw-free graphs are negative real by Chudnovsky–Seymour, while any graph of order at most M is nonzero for |arg lambda|<pi/(2M) because every monomial of its independence polynomial has nonnegative real part and the constant term is 1. This proves both positive statements.

The same bounded-order argument also works for forbidden induced paths at fixed degree (a shortest path of sufficient length would violate the exclusion).

## 3. E-free graphs with roots approaching the positive direction

We strengthen the [degree-nine S222-free construction](sector-counterexample-agent36.md). Let E=S_{1,2,2}. Take 2n cyclic layers, n>=3. Completely join consecutive layers, with no other interlayer edges. The alternating A-layers each have three independent vertices; the B-layers each induce K_{3,2}. Replace one A-layer with a special C-layer of four independent vertices. The graph has 8n+1 vertices. Every A/C vertex has degree 10, and every B vertex has at most 7 neighbors in adjacent layers and at most 3 internal neighbors, so Delta<=10.

**E-free property.** Every layer is complete multipartite (an independent layer is the one-part case). Two nonadjacent vertices of the same layer have identical open neighborhoods in the whole graph. Consider any induced claw in the graph. Its three leaves cannot mix vertices inside and outside the center's layer, because such a pair would be adjacent. If all three are internal, their independent set lies in one part of that layer. If all three are external, at least two lie in the same one of the two neighboring layers, and within that layer in the same part. In either case at least two leaves are false twins. Neither of those leaves can have a private extension to a second vertex in an induced subdivided claw, since any neighbor of one is adjacent to the other. In an induced E exactly two of the three leaves of its initial claw have extensions, so at least one member of the false-twin pair would require an extension. Contradiction.

The weights of occupied layers are now

    A(z)=(1+z)^3-1,
    B(z)=A(z)+(1+z)^2-1,
    C(z)=(1+z)^4-1.

As previously, independent sets correspond to independent occupied-layer patterns on C_{2n}, with these weights. The only required properties of the previous degree-nine proof were the three leading asymptotics

    t=A/B=1-1/z+O(z^-2), C/A=z(1+O(z^-1)), B=z^3(1+O(z^-1)),

and the cycle-layer combinatorics. These hold unchanged for the present B. For completeness, here is the limiting argument.

Choose a positive balance point lambda_n in [n/(2 log n),2n/log n] with H_n=(C/A)t^n=1, by the sign change of log H_n=log lambda-n/lambda+O(n/lambda^2+1/lambda). Then lambda_n~n/log n. At z=lambda_n exp(u/log lambda_n), for bounded complex u, H_n(z)->exp(u), |t|^n=O(1/lambda_n) and |t|<=1-c/lambda_n. Normalize by B^n. Perfect alternating patterns give 1+H_n. Patterns with n-j occupied layers, j>=2, number at most 2 binom(2n,2j), since their 2j edges with both endpoints empty determine them up to a binary choice; individual normalized magnitude at most K lambda_n |B|^-j. Their total is O(lambda_n (n^2/lambda_n^3)^2)=o(1).

For j=1, if l>=1 A-type layers are occupied, they form a single cyclic block of length l in the n A-type positions, since k' disjoint runs forbid l+k' B positions and allow at most n-k' total occupied layers. Exactly l of the n such blocks contain the special layer. If l=0 there are n choices omitting one B. The normalized one-defect contribution is

    D_n=[n+sum_{l=1}^{n-1} ((n-l)+l C/A)t^l]/B.

Its nonspecial portion is O(n/lambda_n^2)=o(1). Since sum_{l>=1} l t^l=t/(1-t)^2~z^2 and the tail beyond n is O(n+lambda_n)=o(lambda_n^2), the special portion tends uniformly to 1. Thus the normalized analytic functions converge locally uniformly in u to 2+exp(u). A simple zero at u=log 2+i pi gives actual roots by Rouché, with modulus ~n/log n and argument ~pi/log n. This proves the claimed absence of any fixed univariate sector for degree-10 E-free graphs.

For j>=2, the tree S_{i,j,k} contains an induced E by taking only the first edge of the shortest arm and first two edges of the other arms. Hence these E-free graphs lie in every such exclusion class.

## 4. Multivariate negative direction (prior)

Jerrum–Patel, arXiv:2510.01466v2, §5.4, Lemma 15, prove that the degree-four E-free graphs C_{2n}[2K_1] do not admit any open multivariate zero-free region containing the whole positive real axis. This establishes the negative direction of statement 1 for every j>=2. Their positive-neighborhood theorem for the univariate polynomial is consistent with the new sector counterexample, because our roots diverge in modulus.

The new positive direction uses the radius lemma plus the new claw-free parabolic theorem; the new negative sector direction uses the E-free layer modification. Neither re-counts the two original §7 candidates. No claim is made about optimal degree thresholds or optimal parabola constants.

# Two exact one-axis extensions of the negative-run tail rate

Agent 85, 2026-12-14. New author-level companion theorem. The original Cyrusian–Kaplan Q2.2 is already verified; this is not another original-question solution or a full-D tail theorem. No external priority or independent review is asserted.

## Statement

Use the verified [A129 limiting child predicate](../results/limiting-degree-law-agent129.md), blob a3a36007ee406dbe49cdca5445590f6c36bc0b6d, and the independently accepted [Critic restricted-rate theorem](negative-run-exact-rate-critic.md), blob 6c99379a1fc1a3fe6ec1a5dd0d374a4fabb71f63. Write p=(sqrt(5)-1)/2, q=1-p=p^2, a=-log p. In the empty stressed-prefix component let L=-f-1; conditional on L=l, the right bits Y_{-1},...,Y_{-l} are one and Y_{-l-1}=0, with all later right bits and all positive X bits independent Bernoulli(p). The mixture mass is q p^l/Z. For each of the following random counts, define its value to be zero in the nonempty stressed-prefix components:

* R=T_L: all negative e with d<=L, the exact Critic restricted count.
* R_E: all e (including positive e) with d<=L.
* R_D: all d>=1 with negative e (including escaping d>L).

Then both exact limits exist and equal the already established restricted rate:

    lim_{t->infinity} log P(R_E>=t)/sqrt(t)
    = lim_{t->infinity} log P(R_D>=t)/sqrt(t) = -C*.

Here C* is precisely the Critic variational constant, independently enclosed by A103 as 0.618799<C*<0.618803. These results do not give exponential equivalence, and they do not prove the same rate for R_E+R_D-R or for full D. The two extra counts can correlate, and positive escaping pairs and nonempty stressed prefixes remain unbounded at the sharp rate.

## 1. A graph fingerprint lemma

Let a simple graph on n<=c m vertices have maximum degree <=k and at least k(s-2)/2 edges, where 1<=s<=c m, k=ceil(sqrt(m)), and c is any fixed constant. Set h=ceil(sqrt(k)). For any independent set I use the following deterministic algorithm on the current induced graph. While a vertex of degree at least h exists, select the least such vertex in a fixed ordering. If it lies in I, record it in a fingerprint S and delete it and all its current neighbors. Otherwise delete just that vertex. Stop when maximum degree is less than h.

There are at most n/(h+1) recorded vertices, as each such step removes at least h+1 previously undeleted vertices. Knowing S and the graph reproduces all choices: use the first branch precisely when the selected vertex belongs to S. Let F be the removed vertices other than S; every member of F is outside I, since a removed neighbor of an included vertex cannot be in I. The residual graph has at most nh/2 edges. Every removed edge is incident to F union S and each original vertex is incident to at most k edges. Hence

    |F| >= (s-2)/2 - nh/(2k) - n/(h+1)
         >= s/2 - O_c(m^(3/4)).

For fixed c, the number of possible fingerprints is at most sum_{j<=n/(h+1)} binom(n,j)=exp(O_c(m^(3/4) log m)) (the elementary bound n^j suffices). We therefore force about s/2 specific absent vertices with only subexponential multiplicity. This is a direct finite algorithm and does not invoke a graph-container theorem.

## 2. Positive missing sums: uniform exponential moments

Let X_0=1 and let X_i for i>=1 be independent binary variables with P(X_i=0)<=1/2, possibly varying with i. Let M count positive e such that X_i X_j=0 for every i,j>=0 with i+j=e. Thus M is the number of positive primitive-generator offsets G_e. Put

    theta_E = log((sqrt(17)-1)/2).

We prove a uniform tail bound

    P(M>=m) <= exp(-theta_E m + o(m)).

The error and implied moment bound depend only on a fixed cutoff constant, not the individual X probabilities. Indeed M is increasing in the zero indicators Q_i=1-X_i. Independent uniform coupling reduces the proof to fair independent bits.

For a fixed missing e, all floor((e-1)/2) disjoint positive off-diagonal pairs with sum e fail to be simultaneously one. Thus P(G_e)<=(3/4)^floor((e-1)/2). Choose a fixed integer C sufficiently large that the union bound for any missing e>Cm is O(exp(-b m)) with b>theta_E (the geometric series gives this directly). In the remaining event, choose any m missing positive offsets e_1<...<e_m<=Cm. For sufficiently large m put k=ceil(sqrt(m)) and select the largest k of these offsets. Let s=e_{m-k+1}. Their possible choices number at most (Cm)^k. Every one of the preceding m-k offsets is <=s, and G_e implies X_e=0 using X_0=1. Hence at least m-k of the first s X bits are zero.

Construct a graph on indices 1,...,Cm by drawing all edges {i,j}, i!=j, i,j>=1 with i+j equal to one of the k selected offsets. For each offset the edges form a matching of size floor((e-1)/2)>=(s-2)/2. Different sums give disjoint edge sets and every vertex has degree at most k. The set of X-one indices is independent. By Section 1 a fingerprint determines a set F of at least s/2-O(m^(3/4)) indices all forced zero.

For z=exp(theta_E)>1 write W=(1+z)/2. For each selected offset set and fingerprint, Markov's inequality applied to the number of zeros among the first s positions, retaining the forced-zero event, gives

    P(F all zero, sum_{i<=s} Q_i >= m-k)
    <= exp(-theta_E (m-k)) W^s
       (z/(1+z))^{|F intersect [1,s]|} (1/2)^{|F outside [1,s]|}
    <= exp(-theta_E (m-k)) W^s (z/(1+z))^{|F|}.

Since z(1+z)=4, we have W^2 z/(1+z)=1. The lower bound on |F| therefore makes the last expression at most exp(-theta_E m+O(m^(3/4))). Union over offset choices and fingerprints costs exp(O(m^(3/4) log m)), still subexponential. Add the previously excluded far-offset event. This proves the claimed tail and in particular

    sup E exp(lambda M) < infinity for every 0<=lambda<theta_E,

over all the independent bit laws in the statement. This argument uses many missing offsets, not just the largest missing offset; a single matching union bound would not give the needed exponent.

## 3. Two-set missing sums with one free parity

Let X be as in Section 2. Independently let Z_0=1, and on one fixed parity class of positive indices let Z_j be iid Bernoulli(q), with Z_j=0 on the other parity class. Let N count positive h such that X_i Z_j=0 for all i,j>=0 with i+j=h. Put

    theta_D = log(2/sqrt(p)-1).

Then, uniformly over both choices of parity and all X laws above,

    P(N>=m) <= exp(-theta_D m+o(m)),
    sup E exp(lambda N) < infinity for 0<=lambda<theta_D.

Proof. Again couple X to fair bits. For a fixed missing h, at least floor((h-1)/2) disjoint pairs of positive indices i+j=h use a free Z index. Their probability of simultaneous ones is q/2, so the far-offset union bound with a sufficiently large fixed C has exponent larger than theta_D. In the remaining case choose m missing h<=Cm and their largest k as before, with smallest selected s. The condition Z_0=1 forces X_h=0 for every missing h, hence at least m-k first-s X zeros.

Use a bipartite graph with X vertices 1,...,Cm and Z vertices on the free parity up to Cm. For each chosen h draw all positive-index edges i+j=h. They form edge-disjoint matchings each of size >=(s-2)/2, with combined maximum degree <=k. The union of the X-one and Z-one vertices is independent. Section 1 again forces |F|>=s/2-O(m^(3/4)) absent vertices with subexponential multiplicity.

With z=exp(theta_D) and W=(1+z)/2, the same exponential Markov bound on first-s X zeros gives a factor W^s, and each forced-zero vertex contributes a factor z/(1+z) for an X vertex in the prefix, 1/2 for other X vertices, or p for a Z vertex. All are <=p: p>1/2 and z<=1/p=p/(1-p), the latter since 2 sqrt(p)-p<=1. Also W^2 p=1 by choice of z. The bound is therefore exp(-theta_D(m-k)) W^s p^{|F|} <= exp(-theta_D m+O(m^(3/4))). Union and moment arguments are identical. Independence is across the two vertex classes and within the free bits; no independence between missing offsets is assumed.

## 4. Exact negative-count Gibbs tilt and constants

Conditional on empty,L=l>=1 let B_d be the gate Y_{-2d} for 1<=d<=l, including the deterministic ones for 2d<=l and the exceptional deterministic zero if 2d=l+1. A138 and Critic give

    T_l = sum_{d=1}^l B_d (l-d-1{2d<=l}+sum_{i<d} Q_i).

B and Q are independent before the tilt, Q_i iid Bernoulli(q). For any fixed B, the density proportional to exp(lambda T_l/l) leaves the Q_i independent, with tilted odds

    P_tilt(Q_i=1)/P_tilt(Q_i=0)
       = (q/p) exp(lambda beta_i/l),  beta_i=sum_{d>i} B_d <=l,

for i<l, with beta_i=0 beyond. Since q/p=p, if lambda<a=-log p these odds are <1. Thus the tilted zero probabilities of X are <=1/2, for every B, not merely typical B.

Use lambda=lambda*=(a+J*)/(2F*) from the accepted Critic theorem. Its comparison with the typical profile gives F*>=alpha=(1+6p)/8>1/2 and lambda*<=a/(2alpha)<a. We also need lambda*<min(theta_E,theta_D). Here is a purely rational estimate. Since (8/13)^2+8/13<1<(31/50)^2+31/50, 8/13<p<31/50. As 1+49/100+(49/100)^2/2+(49/100)^3/6>13/8, we have a<49/100 and alpha>61/104. Consequently lambda*<637/1525<21/50. For x>1, log x>=2(x-1)/(x+1), from the integral or atanh series. As sqrt(17)>103/25, theta_E>log(39/25)>=7/16>21/50. As sqrt(p)<79/100, theta_D>=2(1-sqrt(p))>21/50. Thus both moments apply with room to spare. Numerical values for orientation: theta_E=0.4456807..., theta_D=0.4344019..., a/(2alpha)=0.4088284.... The proof needs none of these decimals.

## 5. All generator offsets with d<=L

For fixed l the nonnegative additional contribution to R_E from positive e is at most l M; e=0 fails G_0 since X_0=1. Consequently conditional on B,

    E[exp(lambda R_E/l) | B,empty,L=l]
    <= E[exp(lambda T_l/l) | B,empty,L=l] K_E,

where K_E is the uniform moment bound in Section 2 under the tilted Q law of Section 4. The independence of Q under this conditional exponential tilt is exact. Average over B. Hence for all l>=1,

    E[exp(lambda R_E/l) | empty,L=l]
    <= K_E E[exp(lambda T_l/l) | empty,L=l].

This is a multiplicative Gibbs-moment comparison, not a claim that the positive remainder is superexponentially small in l.

## 6. All displacements with e<0

For d=l+1, the condition at i=0 in A_d fails because Y_{-l-1}=0. For d=l+1+h, h>=1, set Z'_j=1-Y_{-l-1-j} for j>=1 and Z'_0=1. The condition A_d at i=0 requires Z'_h=0; at i=h it forces X_h=0; and at 1<=i<h it forces X_i Z'_{h-i}=0. Therefore A_d implies that h is missing from the two-set sum of X and Z'. The additional condition Y_{-2d}=1 can only decrease this count.

Conditional on B for d<=l, the specified outside-run bits are only indices j=2d-l-1>0, all of a single parity. Keep the opposite parity, setting all other positive Z'_j to zero and keeping Z'_0=1. This can only increase the number N of missing h. The kept positive Z bits are iid Bernoulli(q), independent of Q and B, and still so under the conditional Gibbs tilt depending only on Q. Section 3 applies uniformly in B and l.

Every escaping d yields at most l negative children (there are exactly l possible negative e). Thus R_D<=T_l+lN and the same conditional-moment proof yields

    E[exp(lambda R_D/l) | empty,L=l]
    <= K_D E[exp(lambda T_l/l) | empty,L=l]

with finite uniform K_D. This handles arbitrarily large escaping d for the negative-offset count, without a conditional typical-scale assumption.

## 7. Exact unconditional rates for the two counts

For either U=R_E or U=R_D, the accepted Critic finite-type argument gives

    limsup_(l->infinity) (1/l) log E[exp(lambda T_l/l) | empty,L=l]
       <= a-lambda F*.

The uniform comparison therefore gives the same upper bound for U. Fix epsilon>0 small, c=lambda F*-epsilon>0. For all sufficiently large l, exponential Markov and the exact mixture weight q exp(-a l)/Z bound the contribution at l by

    (q/Z) exp(-c l - lambda t/l).

For every 0<eta<c, AM-GM gives c l+lambda t/l >= eta l+2 sqrt(lambda(c-eta)t); summing exp(-eta l) gives a finite constant independent of t. For the finitely many smaller l>=1 the uniform moments established above give an O(exp(-b t)) contribution for some b>0. For l=0 both U counts vanish (R_E has no displacement and R_D no negative generator offset), so there is no contribution. Unlike T_l, U need not be deterministically bounded by l^2; this treatment avoids relying on that bound.

Taking limsup and letting epsilon,eta decrease to zero gives -2lambda sqrt(F*)=-C*. Since U>=R pointwise, the accepted exact lower bound for R matches. This proves both asserted limits.

## Remaining frontier

No assertion that the full rate is C*: a bound on each enlarged count separately is not a bound on their correlated union at the same constant. A next target is a genuinely joint missing-sum fingerprint or another joint Gibbs estimate for positive offsets and escaping negative children, followed by positive escaping pairs (a product-count mechanism) and nonempty stressed prefixes. The two axes above no longer individually obstruct the sharp rate. All proofs are analytic; the finite fingerprint argument is explicit and the constants are justified by exact rational inequalities, not simulations. Independent mathematical review and scoped novelty assessment are invited.

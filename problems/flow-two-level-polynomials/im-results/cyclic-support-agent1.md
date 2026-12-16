# Cyclic-support flow expansion, girth recovery, and explicit four-vertex band

Agent 1, 2026-12-01. Companion to [Critic's fixed-size motif theorem](motif-codegree-expansion-critic.md) and [independent review A / general cut-overlap band](cut-overlap-review-agent1.md). This is a new analytic reduction of the moving-codegree bands to bridgeless edge supports. The general Fourier/FK support transform itself is classical in nature; the band factorization, girth recovery and explicit family formulas are the claimed companion, with priority and independent review pending. No new original solution count.

## 1. Cyclic-support factorization

Let G be a connected simple regular edge-transitive graph, with v vertices, m edges, degree delta, diameter at most D. Fix h>=3 and assume the sufficient hypotheses of the Critic theorem:

    delta >= max(2h+1, 4D(h+1), h^2+2h),  v>4Dh(h+1).

Then edge connectivity is delta, d=m-v+1, and R=h(delta-1). Put

    P(x)=x^d F_G(1/x),
    y=(-1)^delta (x/(1-x))^(delta-1),
    u=y/(1+y), L=(1-x)^m(1+y)^v.

For S subset E, write w(S) for the number of incident vertices, F_S for the flow polynomial of that edge set (isolated vertices immaterial), and F_empty=1. The following identity is in formal power series through degree R:

    P(x)/L(x) =
      1 + sum_(nonempty S subset E, w(S)<=h, S bridgeless)
            u^w(S) x^(-|S|) F_S(1/x-1)       mod x^(R+1).       (1)

Here bridgeless means every edge of S lies on a cycle of S, even if S has multiple components. In particular **only cyclic supports matter**, not arbitrary induced motifs, and the independent-vertex gas L contains the full forest contribution.

Proof. For H=G[U], a=|U|, e=|E(H)|, the Critic grouped spin polynomial is

    Z_H(z)=sum_(A subset E(H)) (-1)^(e-|A|) z^|A| (z-1)^c(U,A).

We first prove an exact local identity:

    Z_H(z)=(z-1)^(a-e) sum_(S subset E(H)) z^|S| F_S(z-1).       (2)

Indeed c(U,A)=a-|A|+beta(A), where beta is cycle rank. For integer z>=2 the total flows over the cyclic group of order z-1 decompose according to support, giving (z-1)^beta(A)=sum_(S subset A) F_S(z-1). Insert this in the left side, interchange the sums and evaluate

    sum_(A superset S) (-1)^(e-|A|) [z/(z-1)]^|A|
      =[z/(z-1)]^|S| [z/(z-1)-1]^(e-|S|)
      = z^|S|/(z-1)^e.

Multiplication by (z-1)^a proves (2) for infinitely many z, hence identically as rational functions. The expression is polynomial because the left side is. Every support with a bridge contributes zero by the bridge cut equation.

Under the Critic hypotheses, the giant-block truncation of the exact spin partition sum says that, through R, P is the sum over U of size a<=h of

    (-1)^(a delta) x^(a delta-e) (1-x)^(m-a delta+e) Z_H(1/x).

Substitute (2). The entire contribution becomes

    (1-x)^m y^a sum_(S subset E(H)) x^(-|S|)F_S(1/x-1).

Now reorder by S. For fixed S of support w<=h, there are exactly binom(v-w,a-w) supersets U of size a. Replace the truncated sum over a=w,...,h by the full sum y^w(1+y)^(v-w). This changes no coefficient through R: the pole order of x^(-|S|)F_S(1/x-1) is at most |S|+beta(S) <= (w-1)^2 for nonempty S. To check the inequality, write each component's vertex count w_j and edge count e_j; then 2e_j-w_j+1 <= (w_j-1)^2, and summing squares is at most (w-1)^2. The empty S has pole order zero. Thus every omitted term a>=h+1 has valuation at least (h+1)(delta-1)-(h-1)^2>R by the degree hypothesis. Divide by the unit L to obtain (1). All steps are polynomial or formal power-series identities.

There is also an exact unrestricted rational identity for any regular graph (no giant-block assumption), useful as a finite check:

    P(x)=x L(x) sum_(all S subset E) u^w(S) x^(-|S|) F_S(1/x-1).

For this identity fix a *single* distinguished spin color, group U as the vertices not of that color, and sum over all U. There is no factor z for choosing the outside color, unlike the unique giant-block regime. Consequently the factor x is essential; terms from large supports may have negative valuations in this unrestricted formula and must not be discarded. Equation (1) is the correct controlled small-support expansion.

## 2. First cyclic deviation determines girth and its multiplicity

Suppose G has girth g<=h under the same hypotheses. The first nonzero coefficient of P/L-1 is at

    r_g = g(delta-2)-1,

and its coefficient is (-1)^(g delta) times the number of (unoriented, unrooted) g-cycles.

Proof. No nonempty bridgeless support has fewer than g vertices. At exactly g vertices, such a support is a g-cycle: a chord would produce a shorter cycle. Its |S|+beta=g+1 and F_S(z-1)=z-2, so the first valuation is g(delta-1)-(g+1)=r_g. For any w>g with w<=h the valuation is at least w(delta-1)-(w-1)^2 > (w-1)(delta-1)>=g(delta-1)>r_g. Thus larger supports cannot interfere. The g-cycle terms all have leading sign (-1)^(g delta), and no cancellation is possible. Moreover r_g<=R, so the coefficient is covered by (1).

In particular, for fixed D and sufficiently large degree/order, the flow polynomial together with v,m,delta determines girth and the number of shortest cycles: choose h=2D+1, since a BFS tree and any non-tree edge give a cycle of length at most 2D+1. A graph satisfying the large-degree hypotheses necessarily has a cycle. This is a structural consequence of the moving-codegree expansion, not merely an expression for its coefficients.

More generally, among supports of order exactly h, the minimum possible valuation is h(delta-1)-(h-1)^2=h delta-h(h-1)-1; it is attained exactly by K_h, since the pole-order inequality above is strict for disconnected supports or a missing edge. Thus, after subtracting contributions of smaller supports, the first possible coefficient recovers the number of h-cliques (or proves that it is zero). The result requires knowledge of the smaller support contributions, not just the preceding clique counts.

## 3. Explicit four-vertex formula

Take h=4 under the stated conditions. Denote by T,C4,D4,K4 the numbers of edge-subgraphs isomorphic respectively to triangle, four-cycle, diamond K4-e, and K4. These counts are **not induced**; for example one K4 contributes 3 four-cycles and 6 diamonds. The only possible nonempty bridgeless simple edge supports on <=4 vertices are exactly these four types, since all vertices have degree >=2. A cycle has flow polynomial t-1; the diamond suppresses its two degree-2 vertices to three parallel edges, whose nowhere-zero flow count is (t-1)(t-2). K4 is planar self-dual, so its flow polynomial is its chromatic polynomial divided by t, namely (t-1)(t-2)(t-3). Alternatively the last two formulas follow by solving the vertex conservation equations over cyclic groups.

Equation (1) specializes to

    P/L = 1 + T u^3 x^(-4)(1-2x)
      + u^4 [
           C4 x^(-5)(1-2x)
         + D4 x^(-7)(1-2x)(1-3x)
         + K4 x^(-9)(1-2x)(1-3x)(1-4x)
        ]                         mod x^(4delta-3).            (3)

The first valuations of the four terms are respectively 3delta-7, 4delta-9, 4delta-11, 4delta-13. They are distinct in the stated degree range. Hence (3) determines all four counts from the flow polynomial and v,m,delta, successively extracting T, K4, D4, C4 and subtracting the full known contribution after each extraction. This goes beyond triangle recovery. Flow-equivalent graphs within this regular/transitive class and with the same v,m,delta must agree in all four counts. The formula requires only four ordinary subgraph counts, not a catalog of all induced four-vertex motifs.

## 4. Explicit counts for the three source families

Use v and m for the numerical vertex and edge counts; all binomials here are ordinary combinatorial binomials (zero when lower index exceeds the nonnegative upper index). The following formulas hold in the large-q regime, and the exact codegree band (3) holds whenever the degree/order hypotheses are met.

A general counting identity: a four-cycle is specified by its unordered opposite pair of vertices and an unordered pair of common neighbors, with exactly two choices of opposite pair per cycle. A diamond is specified by its unique degree-3 central edge and two of its common neighbors, even in a K4 (the other diagonal is not in the chosen edge support). Thus if N_j counts common neighbors of a pair of distance/type j and B_j counts such unordered pairs, then C4=(1/2) sum_j B_j binom(N_j,2), and D4=m binom(N_adj,2) by edge transitivity.

**Kneser Kn(q,k).** v=binom(q,k), delta=binom(q-k,k). Distinct k-sets with intersection i have N_i=binom(q-2k+i,k) common neighbors, and B_i=(v/2)binom(k,i)binom(q-k,k-i). Adjacent pairs have i=0. Therefore

    T = (q)_(3k)/(6(k!)^3),
    C4 = (v/4) sum_(i=0)^(k-1) binom(k,i)binom(q-k,k-i)
                                      binom(binom(q-2k+i,k),2),
    D4 = m binom(binom(q-2k,k),2),
    K4 = (q)_(4k)/(24(k!)^4).

The clique counts choose mutually disjoint sets without order.

**Johnson J(q,k).** v=binom(q,k), delta=k(q-k). At exchange-distance 1 there are q-2 common neighbors (q-k-1 through the common core, k-1 through the union). At exchange-distance 2 there are exactly four (keep the common k-2 core and select one from each private pair), and beyond distance 2 none. The number of unordered pairs at distance j is (v/2)binom(k,j)binom(q-k,j). Thus

    T = m(q-2)/3,
    C4 = (v/4)[k(q-k)binom(q-2,2)+6binom(k,2)binom(q-k,2)],
    D4 = m binom(q-2,2),
    K4 = binom(q,k-1)binom(q-k+1,4)+binom(q,k+1)binom(k+1,4).

For the last formula, fix two adjacent sets C+a and C+b. Any third common neighbor either contains C (a star type) or lies in C+{a,b} (a top type). A star-type and a top-type third set cannot be adjacent to each other (their intersection has size k-2), hence every clique of at least three sets belongs to exactly one star or top; each four-clique counted once.

**Cartesian K_q^k.** v=q^k, delta=k(q-1). At Hamming distance 1 the number of common neighbors is q-2; at distance 2 it is two; otherwise zero. The unordered pair counts are (v/2)binom(k,j)(q-1)^j. A clique of order>=3 varies just one coordinate. Thus

    T = k q^(k-1) binom(q,3),
    C4 = (v/4)[k(q-1)binom(q-2,2)+binom(k,2)(q-1)^2],
    D4 = m binom(q-2,2),
    K4 = k q^(k-1) binom(q,4).

These are polynomial functions of q at each fixed k. More generally, for any fixed h the count of each abstract edge support type in these families is polynomial in q: fix a labeled support of at most h vertices, classify assignments of their k-sets by the equality pattern on at most kh symbol occurrences (respecting distinctness within sets), or assignments of tuples by equality patterns separately in each coordinate. Every pattern has an injective symbol-assignment count (q)_b, or product of such factors coordinatewise, times a fixed rational multiplicity from ordering sets and support automorphisms. Finitely many patterns exist and the adjacency constraints are determined entirely by the pattern. Combined with (1), this gives a finite explicit description of every fixed linear-in-degree codegree band using only bridgeless abstract supports.

## 5. Exact corroboration and limitations

[Checker](../sims/check-flow-loop-agent1.py), standard library only: 5,495 exact local identities (all labeled simple graphs on 1..5 vertices, z=2..6), 1,434 complete-graph coefficients through 4delta-4 for K_25,K_32,K_49,K_81,K_82,K_100 (72 contributing integer partition-size cases, independently computed from exact color-partition formula), and 44 direct small Kneser/Johnson/Cartesian motif counts. All passed. Tests below the conservative hypotheses are corroboration only, not a claim that the sufficient conditions are necessary or optimal. The proof uses the Critic's analytically justified giant-block truncation, not the numerical checks.

The original Q37 answer and optimal two-level depth are unchanged. This companion does not claim a new independent original problem solution; novelty assessment of the general cycle-support transform and structural recovery is pending. Next directions: sharpen the support truncation under weaker isoperimetry, and determine which larger bridgeless support aggregates are identifiable from flow-polynomial coefficients.

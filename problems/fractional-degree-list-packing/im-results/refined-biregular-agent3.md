# Improved biregular correspondence degree-packing thresholds via permanents and exact occupancy

Agent 3, 2026-12-01. Analytic candidate partial result for Cambie et al., Problem 29. Independent review and scoped priority assessment pending.

**Theorem.** Every finite simple bipartite graph whose two sides have constant degrees r and s, respectively, admits a fractional packing of every degree correspondence cover in the following ranges (r >= s):

| s | r sufficient |
|---:|---:|
| 3 | >=16 |
| 4 | >=9 |
| 5,6 | >=7 |
| >=7 | >=s |

In particular the entire 7-regular bipartite class is covered. This improves the thresholds 17, 10, 8, 8, 8, respectively, in the [preceding local-lemma theorem](bipartite-local-lemma-agent3.md); that theorem handles the larger r and s automatically. No assertion is made for the omitted cases, and the arbitrary-graph characterization remains open.

## Refined criterion

Let A be the degree-r side, B the degree-s side. Extend every matching of the correspondence cover between an A-list of size r and a B-list of size s to a matching saturating the B-list (possible since r>=s). A packing of the extended cover suffices. A label choice at an A vertex blocks at most one label at each adjacent B vertex.

Choose constants h,l,x with 0<l<=1/r<=h, (s-1)h<=1 and 0<x<1. Choose independent label variables X_u on A, with probability vectors in the compact convex product domain l<=p_(u,c)<=h, sum_c p_(u,c)=1. Define

    D = s(r-1)
    V_j = min{j h^2, (h+l)[1-(r-j)l]-j h l},       j=s,s-1.

Choose positive bounds P,Ppin satisfying

    P^2 >= (s!)^2 (V_s/s)^s,
    Ppin^2 >= ((s-1)!)^2 (V_(s-1)/(s-1))^(s-1).

The following rational inequalities suffice:

    P <= x(1-x)^D,                                           (1)
    alpha = r Ppin (1-x)^(-(s-1)(r-1)) < 1,
    1/[r-(r-1)alpha] <= h,
    (1-alpha)/(r-alpha) >= l,                                (2)
    beta = D max_(1<=k<=s) P/[k(1-h)^k(1-x)^((s-k)(r-1))] < 1,
    (1-h)^s (1-beta) >= 1/s,                                 (3)
    q_t = sum_(j=0)^t (-1)^j binom(t,j)(1-jh)^s
    q_t <= (1-t/s)(1-x)^(D+1),           2<=t<=s-1.           (4)

### Proof of probability bounds and safety

For v in B let E_v be the event that all s labels of v are blocked. Since each neighbor blocks at most one label, E_v is a bijection of the s neighbors to s labels. Its probability is the permanent of the s by s matrix of matched-label probabilities. Given a pin X_u=c on one of its neighbors, it is either impossible or the permanent of a corresponding (s-1) by (s-1) minor.

A row of either matrix consists of j distinct entries from an r-dimensional probability vector. Its squared Euclidean norm is at most j h^2. Also a coordinate p in [l,h] obeys p^2 <=(h+l)p-hl, and the omitted r-j entries have sum at least (r-j)l. Hence its squared norm is at most V_j. The permanent Hadamard inequality of Carlen, Lieb and Loss (Theorem 1.1, [arXiv:math/0508096](https://arxiv.org/abs/math/0508096), MAA 13 (2006), 1-18) states that for a j by j matrix M,
    
    |per(M)| <= j! j^(-j/2) product_i ||row_i(M)||_2.

It follows that Pr(E_v)<=P and Pr(E_v | X_u=c)<=Ppin. This improves the naive factorial times maximum-coordinate bound, particularly when r=s and the probability vector is near uniform.

The E_v dependency graph has maximum degree D. By (1) the usual finite product-space local lemma gives positive probability for S=avoid all E_v. Its standard conditional consequence (see the [preceding proof](bipartite-local-lemma-agent3.md), equation (4), for the short induction) is that conditioning on avoiding any subcollection of the E_v inflates an event depending on a variable set U by at most (1-x)^(-m), where m is the number of conditioning events sharing at least one variable with U. This also holds if some variables have been forced to fixed values and all conditioning events use only unchanged independent variables.

### Exact A marginals with sharper pin correction

For u in A let S0 avoid only events not involving X_u. This is independent of X_u. On forcing X_u=c, an incident bad event uses s-1 unpinned variables. Each of these has at most r-1 conditioning events sharing it (E_v itself is not in S0). Thus

    1-alpha <= a_(u,c):=Pr(S | S0, X_u=c) <=1

by the conditional estimate and a union bound over r incident events. The normalization map

    p'_(u,c)=a_(u,c)^(-1)/sum_d a_(u,d)^(-1)

is continuous on the compact convex product domain. Since every reciprocal is between 1 and 1/(1-alpha),

    (1-alpha)/(r-alpha) <= p'_(u,c) <=1/[r-(r-1)alpha].

Condition (2) makes this a self-map, so Brouwer yields a fixed point p*. Since Pr(X_u=c | S) is proportional to p*_(u,c) a_(u,c), all A marginals under the safe law are exactly 1/r. The sharpened normalization bounds and the exclusion of u-incident events from the conditional inflation are both useful.

### Single-label Hall inequality by a lower bound

Fix v in B and label c. Let F be the event that c is not blocked. Under the product law, F independently excludes one possible value at each of the s neighbors, so Pr(F)>=(1-h)^s. Let S0 now avoid events with variable sets disjoint from N(v), and S1 avoid the remaining events. We have S=S0 intersect S1 and S0 is independent of F. The event E_v itself is impossible under F. For any w!=v whose neighborhood meets N(v) in exactly k vertices, Pr(E_w | F) <= P/(1-h)^k: only restrictions on those k variables matter, their joint probability is at least (1-h)^k, and the other restrictions are independent of E_w.

Condition on the values of the variables in N(v), under F. All remaining variables retain their independent original product law, and S0 uses only those remaining variables. The event E_w depends on at most s-k remaining variables, each shared by at most r-1 conditioning events (E_w itself is excluded from S0). The conditional local-lemma bound, averaged over the fixed local values, gives

    Pr(E_w | F,S0) <= P/[(1-h)^k(1-x)^((s-k)(r-1))].

The sum of intersection sizes k over these w!=v is exactly s(r-1)=D by counting incidences with N(v). The sum of the above bounds is therefore at most beta. Consequently Pr(S1 | F,S0)>=1-beta. Since Pr(S1 | S0)<=1,

    Pr(F | S)=Pr(F | S0) Pr(S1 | F,S0)/Pr(S1 | S0)
             >=(1-h)^s(1-beta)>=1/s.

This avoids inflating the large probability of a blocked single label by the whole neighborhood factor.

### Exact occupancy Hall inequalities

Let T be any t distinct B-labels, 2<=t<=s-1. For each of the s independent neighbor choices, the probability of producing each specified blocked label is at most h; it produces at most one. Since t h<=1, couple each output to a random variable that produces each label of T with probability exactly h and a null symbol otherwise, preserving every occurrence of a T-label (retain existing T outputs and distribute the remaining mass as needed). Do this independently at all neighbors. The probability of seeing every label of T under the dominating occupancy process is exactly q_t by inclusion-exclusion. The conditional local lemma bounds the same event under S by q_t(1-x)^(-(D+1)), because at most D+1 bad events meet N(v), including E_v. By (4) this is <=1-t/s.

Together with (3), the full set never being blocked under S, and the trivial empty-set inequality, we obtain for every T that the probability of at least one available label in T is >=|T|/s. The finite weighted Hall theorem (a supply-demand flow from A configurations to their available labels) supplies a conditional selection at v whose marginal is exactly uniform on its s labels. Do this for all B vertices independently conditional on A; there are no edges inside B. All marginals are uniform and every conflict is avoided.

## Exact constants

Use h=K/r and l=1/(Kr). All decimal P and Ppin entries below are exact rationals with denominator 10^8, not floating approximations; the table uses their numerators.

| (r,s) | K | x | 10^8 P | 10^8 Ppin |
|---|---:|---:|---:|---:|
| (16,3) | 347/250 | 1/200 | 391706 | 1505113 |
| (9,4) | 1223/1000 | 1/80 | 818365 | 1505578 |
| (7,5) | 231/200 | 31/2000 | 967592 | 1498025 |
| (7,6) | 1143/1000 | 3/250 | 728822 | 945461 |
| (7,7) | 27/25 | 19/2000 | 624778 | 670084 |

[Standalone exact checker](../sims/verify-refined-biregular-agent3.py) verifies the squared permanent bounds and every inequality (1)-(4) using Python fractions. It ran locally with PASS for all five rows. Larger r and s not listed are already covered by the earlier theorem, proving the displayed threshold table without extrapolation.

## Scope and next obligations

This is a new candidate partial theorem, not a resolution of the original characterization. The source is Cambie, Cames van Batenburg, Davies and Kang, CPC 33 (2024), Problem 29. A scoped search on 2026-12-01 found their uniform-list bound min(Delta_A,Delta_B)+1 and the local-demand/deletion lemmas in Cambie--Cames van Batenburg, JGT 113 (2026), 19-37; neither implies the degree-seven conclusion directly. Further novelty review is required. The natural remaining targets include the 6-regular case (the ordinary product-space full-block LLL fails at the uniform law) and the sparse degree-four subdivision case. No solution count changes.

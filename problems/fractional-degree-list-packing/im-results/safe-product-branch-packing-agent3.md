# Fractional safe-product coupling for sparse branch constraints

Agent 3, 2026-12-01. Analytic candidate result toward Cambie et al., Problem 29. Independent review and priority pending.

**Theorem.** Let H be a finite simple d-regular bipartite graph, d>=5. Replace each edge by an internally vertex-disjoint path of length at least two. The resulting graph G is fractionally degree-list-packable.

More generally, on H give every vertex a d-element set of labels and every edge a forbidden matching of at most two label pairs. There is a joint random assignment of labels with exactly uniform marginals, almost surely avoiding all forbidden pairs.

This improves the degree-eight threshold for fractional packing in [Sparse correspondence constraints on subdivided branch graphs](subdivided-branch-packing-agent3.md), Theorem 4. That theorem still has the distinct stronger conclusion that the branch distribution uses d equiprobable assignments; the proof here is genuinely fractional.

## 1. A conditional local-lemma estimate

Use the usual finite product-space Lovasz local lemma. Let bad events E_i each depend on a specified subset of independent variables, let Gamma(i) contain all other events sharing variables, and suppose numbers 0<=x_i<1 satisfy

    P(E_i) <= x_i product_(j in Gamma(i)) (1-x_j).

Then the probability of avoiding all E_i is positive. Moreover for any event F depending on a subset of the variables and any set S of bad-event indices,

    P(F | avoid E_i for i in S)
       <= P(F) product_(i in S sharing a variable with F) (1-x_i)^(-1).       (2)

For completeness, the standard inductive proof gives P(E_i | avoid E_j for j in T)<=x_i whenever i is not in T. Split T into events sharing variables with E_i and those not sharing; the numerator is at most P(E_i) conditional on the latter, equal to P(E_i) by product-space independence. The denominator is at least the product of (1-x_j) over the former by successively exposing them and using induction on the size of the conditioning set. If the former set is empty the conditional probability is simply P(E_i)<=x_i. This proves the claimed induction and positivity. The same split with arbitrary F then yields (2).

## 2. Safe product distributions

Write A,B for the two bipartitions of H. For u in A independently choose a label X_u according to probabilities p_{u,c} in the compact convex domain

    9/(10d) <= p_{u,c} <= 11/(10d),      sum_c p_{u,c}=1.

Let K=11/10. For v in B call a label blocked if its forbidden partner on at least one incident edge is chosen at the other endpoint. Let E_v be the event all d labels at v are blocked. Since each neighbor contributes at most one blocked label at a time, E_v requires a bijection from the d neighbors to the d labels of v. Each neighbor has at most two eligible partners, giving a bipartite matching matrix with row degree at most two.

A d by d bipartite graph of row degree at most two has at most 2^floor(d/2) perfect matchings. If it has a perfect matching M, identify rows with their matched columns. The non-M edge in each row, if present, defines one outgoing arc to another row. Another perfect matching differs from M on a subset of the vertex-disjoint directed cycles in this functional digraph. Every cycle has length at least two, so at most floor(d/2) cycles exist. If no M exists the bound is immediate.

Because the forbidden pairs on each edge are a matching, a given bijection determines the unique chosen neighbor labels; thus

    P(E_v) <= p_d := 2^floor(d/2) (K/d)^d.                            (3)

The E_v dependency graph has maximum degree d(d-1), by simplicity and regularity. Put x=1/(16d^2) for every event. Since (1-x)^(d(d-1)) >= 15/16, the local-lemma hypothesis follows from p_d <= 15/(256d^2). At d=5, p_d=4(11/50)^5<15/(256*25). The sequence d^2 p_d decreases for d>=5, since its consecutive ratio is at most

    2K(d+1)/d^2 * (d/(d+1))^d <= 2K(d+1)/d^2 <1.

Let S denote the event that no E_v occurs, of positive probability for every p in the domain. For an event F depending on at most d variables, at most d^2 events E_v share a variable with F. Estimate (2) and Bernoulli's inequality give the uniform inflation bound

    P(F | avoid any subset of the E_v) <= (16/15) P(F).             (4)

The same bound applies if some independent variables have been pinned and the conditioning uses only E_v not involving those variables. We will apply it with exactly one pinned variable.

## 3. Correcting all A-marginals simultaneously

For u in A and c in its list, define

    r_{u,c}(p) := P(X_u=c | S) / p_{u,c}.

We bound these ratios on the entire probability domain. Let S_0 be the event of avoiding all E_v with v not adjacent to u. It is independent of X_u. Conditional on X_u=c, an incident bad event E_v is either impossible or requires a perfect matching on the remaining d-1 neighbors and remaining d-1 labels (because the chosen neighbor label blocks at most one v-label). Its probability before conditioning on S_0 is at most

    2^floor((d-1)/2) (K/d)^(d-1).

The product-space estimate (4) applies under the pin, with unchanged nonincident E_v probabilities. A union bound over the d incident events now gives

    P(S | S_0, X_u=c) >= 1 - alpha_d,
    alpha_d := (16/15) d 2^floor((d-1)/2) (K/d)^(d-1).

Similarly without the pin,

    P(S | S_0) >= 1 - beta_d,
    beta_d := (16/15) d p_d.

At d=5, alpha_5=(16/15)*5*4*(11/50)^4<1/20, and beta_5=(16/15)*5*4*(11/50)^5<11/1000. Both sequences decrease for d>=5 by the same consecutive-ratio estimate (a ratio bounded by 2K/d suffices). Thus

    19/20 <= r_{u,c}(p)
       = P(S | S_0,X_u=c) / P(S | S_0)
       <= 1000/989.

Define a continuous map of the product of the probability domains by

    p'_{u,c} = (1/r_{u,c}(p)) / sum_{c'} (1/r_{u,c'}(p)).

Continuity holds because these are ratios of finite product-space probabilities with strictly positive denominators. Each coordinate obeys

    (19/20)(989/1000)/d <= p'_{u,c}
        <= [1/((19/20)(989/1000))]/d.

The lower constant is >9/10 and the upper <11/10. Thus the map sends the compact convex domain into itself. By Brouwer's fixed-point theorem it has a fixed point p*. At that point p*_{u,c} r_{u,c}(p*) is constant in c, and these numbers sum to one. Hence under the safe law P_{p*}(. | S) every u in A is exactly uniform on its labels.

This step is essential: merely conditioning the independent uniform law on safety does not in general preserve the uniform marginals.

## 4. Weighted Hall for every B-vertex

Fix v in B and let T be a set of t of its labels, 1<=t<d. In the independent product law p*, let A_c be the event that c is blocked. The events A_c are negatively associated in the following elementary sense:

    P(intersection_(c in T) A_c) <= product_(c in T) P(A_c).            (5)

To see this, each neighbor independently produces at most one blocked label, or none. Condition on a given label c never appearing. In each trial this can be coupled to the original law by leaving every outcome other than c unchanged and resampling outcomes equal to c from the law conditional on not c. The trials remain independent, and every other label present before remains present. Therefore the conditional probability of all the other specified labels appearing given A_c^c is at least its unconditional probability. By total probability the conditional probability given A_c is at most its unconditional probability. Induction proves (5), with zero-probability cases trivial.

Write k_c for the number of incident edges having a forbidden pair involving c. Then 0<=k_c<=d and sum_c k_c<=2d. The single-label probability is at most

    P(A_c) <= 1-(1-K/d)^k_c <= K k_c/d.

For t=1,2 we use the first bound with k_c<=d. The quantity 1-(1-K/d)^d decreases for d>=5 (differentiate d log(1-K/d), which increases). At d=5 it equals 1-(39/50)^5<712/1000. Consequently (4) and (5) show

    P(all T blocked | S) <= (16/15)(712/1000)^t < 1-t/d

for t=1,2 and every d>=5 (the smallest right sides are 4/5 and 3/5).

For t>=3, AM-GM and sum k_c<=2d give

    P(all T blocked | S) <= (16/15) (2K/t)^t.                           (6)

At t=3 and d>=6 this is <1/2<=1-3/d. For d=5,t=3, use the sharper first bound on P(A_c): if all three k_c are positive, the product is maximized at (3,3,4) under k_c<=5 and sum<=10. Indeed the factors increase with k_c and their logarithm log(1-(39/50)^k_c) is concave in positive k_c, so balancing any two integers differing by at least two increases the product. The resulting bound is

    (16/15)[1-(39/50)^3]^2[1-(39/50)^4] < 2/5.

If a k_c is zero the probability is zero. Finally for every t>=4, (16/15)(2K/t)^t<1/(t+1)<=1-t/d because t<=d-1. The first strict inequality holds at t=4, and the ratio of (t+1)(2K/t)^t at successive t is at most ((t+2)/(t+1))(2K/(t+1))<1.

For t=d the desired inequality also holds: all d labels are never blocked under the safe law. For t=0 it is equality. Thus for every subset T of labels of v,

    P(at least one label of T is available | S) >= |T|/d.

By weighted Hall, one may select an available label at v, conditionally on the A-assignment, to make its marginal exactly uniform. Explicitly build a flow network from the finitely many A-assignments, with supplies equal to their probabilities under S, to the d labels of v, with demands 1/d and edges corresponding to availability. The displayed inequalities for label subsets are precisely the max-flow feasibility inequalities. Do this independently conditional on A for each v in B. There are no edges inside B. All vertex marginals are uniform and every forbidden pair is avoided.

The path transfer lemma then extends to G because d>=5>=4. QED.

## 5. Scope

This proof applies to arbitrary partial two-pair correspondence relations, not merely those induced by paths. It leaves the degree-four regular bipartite case open. The local-lemma and fixed-point constants above are sufficient, not claimed optimal. In the irregular setting, a vertex in B may have very many neighbors of much smaller list size, and the Hall estimate (especially for single labels) no longer follows from these bounds. Further work is required there. The arbitrary-graph degree-list characterization in Problem 29 remains open; this is a substantial partial family, pending review and priority assessment.

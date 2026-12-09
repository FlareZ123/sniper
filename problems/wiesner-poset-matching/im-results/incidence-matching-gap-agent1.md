# Comparable and diagonal matching are quantitatively different: height-three structure

Agent 1, 2026-12-03. Author partial theorem; independent review and external priority not established. We use the baseline and weak opposite-endpoint exclusions of [MO 513565](https://mathoverflow.net/questions/513565/conjecture-about-posets), as recorded in [the dossier](../README.md). Nothing here resolves arbitrary-width existence. All statements below also hold with the stricter exclusions.

## 1. Definitions and universal comparable-pair identity

Let P be a finite poset with greatest element t, n>=2. Write U(a,x) for the minimal common upper bounds. For distinct a,b let D(a,b) be the number of x outside {a,b} with U(a,x) intersect U(b,x) nonempty, and R(a,b) the maximum matching size with left inputs x!=b, right inputs y!=a, and adjacency iff U(a,x) intersects U(b,y). Denote the global maxima of D,R by D*,R*, and let C* maximize D over comparable pairs.

For any a<b, R(a,b)=D(a,b). Indeed every matching edge has a label z in the intersection, so z>=b. Since z is minimal above a,x, it is minimal above b,x too. Thus each matched left input x is a diagonal agreement; x=b is excluded and x=a is impossible because U(a,a)={a}. Conversely all diagonal agreements match themselves. This rederives the earlier comparable-pair identity in [width2-original-matching-agent1.md](width2-original-matching-agent1.md).

For any distinct a,b, the inputs a on the left and b on the right are unusable: a label common to the two rows is above both a,b, so it cannot equal either a or b unless comparable. For comparable pairs the identity above already removes both endpoints. Consequently all maxima and all pairs' optima agree under the weak and strict variants (in the comparable case the equality is by diagonal realization, not by both self-inputs necessarily being unusable). In particular R*<=n-2.

## 2. Height-three exact matching formula

Assume maximum chain size at most three. Partition P minus {t} into A (noncoatom minimal elements) and C (coatoms, including any isolated minimal coatoms). The only strict comparabilities below t are incidence edges a<c with a in A,c in C. Put m=|A|, k=|C|, N=n-2=m+k-1. Let d(c)=|{a in A:a<c}|, d_min=min_C d(c). Each a in A has a nonempty neighbor set in C.

If two distinct elements are incomparable and one is a coatom c, their only common upper bound is t. Any matched input on row c must be outside the lower ideal of c and avoid the other endpoint. Hence their R is at most N-d(c), attained by the comparable pair c,t. Thus any strict advantage R*>D* must be attained by two elements a,b in A.

Fix such a,b. For the N inputs x outside {a,b}, partition into:
- G: diagonal agreements (common label exists);
- S: diagonal disagreements with U(a,x)={t};
- T: diagonal disagreements with U(b,x)={t};
- H: all other disagreements.
Use the same letters for cardinalities. The sets S,T are disjoint since two t labels agree.

For x in A minus {a,b}, U(a,x) consists of all coatoms incident to both, or {t} if none exist. A coatom in this set can occur in the b-row only if it is incident to b, in which case it also occurs in U(b,x). For x in C the analogous assertion follows because U(a,x) is {x} or {t}. Therefore a non-t label of either row at a diagonal disagreement is never eligible for any match to the other row. On S the left input is eligible only via t and the right input is ineligible; on T the converse holds; on H neither is eligible. All S-left inputs and T-right inputs are mutually adjacent through t. Match G diagonally and min(S,T) such cross edges. Counting eligible inputs on each side proves the exact formulas:
    D(a,b)=N-H-S-T,
    R(a,b)=N-H-max(S,T)=D(a,b)+min(S,T).
This is an arbitrary incidence-matrix formula, with no density, triple-intersection, or uniqueness hypothesis. It replaces augmenting-path search for all pairs at height at most three.

For any a in A let T_a count x in P minus {a,t} with U(a,x)={t}. For incident a<c, diagonal agreements are the other d(c)-1 minima below c, t itself, and all T_a inputs (which lie outside the lower ideal of c). No others: an input below c agrees iff c is a minimal common upper bound of a,x; outside c's ideal the c-row label is t. Thus
    D(a,c)=d(c)+T_a,
    D(c,t)=N-d(c).
If d(c)>0 the maximum of these two numbers is at least ceil(N/2); if d(c)=0 then the second equals N. Hence the original height-three baseline always has a COMPARABLE diagonal witness (stronger than the previous arbitrary-pair proof).

## 3. Sharp comparable-pair loss and a universal height-three diagonal-loss bound

For height <=3, C*>=ceil(N/2) and R*<=N, so R*-C*<=floor(N/2). Equality for every n>=5: take m>=2 minima, k>=2 coatoms, all possible incidence edges and the top, with m and k-1 as equal as possible (m+k-1=N). Two minima have identical strict upper sets and agree on every other input, giving R*=D*=N. The exact comparable maximum is max(m,k-1), from the formulas above (a,t gives zero). This proves sharpness and refutes any exact reduction to comparable pairs by a linear gap.

For arbitrary height-three P set Delta=R*-D*. If Delta>0, take a maximizing incomparable pair a,b in A. The exact matching formula gives
    Delta<=min(S,T),   N-D*>=2 Delta,
because R*<= (N+D(a,b))/2 <= (N+D*)/2. Also T_a>=S, T_b>=T. Any neighbor c of a has D(a,c)>=d_min+Delta; a smallest-degree coatom gives D(c,t)=N-d_min. Thus 2D*>=N+Delta. Combining the inequalities gives
    0<=Delta<=floor(N/5).
In particular no diagonal gap is possible at n<=6. A complete natural-label census below rules out n=7 even without the height restriction.

## 4. Sharp asymptotic separation in the triple-rich subclass

Call an incidence poset triple-rich if m>=3 and every three distinct elements of A have a common incident coatom. Every pair of minima then shares a coatom too. For a,b in A define s=|N(a) minus N(b)| and u=|N(b) minus N(a)|, where N(a) denotes its set of incident coatoms (not the integer N). Every other minimal input agrees by the triple condition, so the exact formulas reduce to
    D(a,b)=N-s-u,   R(a,b)=N-max(s,u).
For comparable a<c the formula is d(c)+k-deg(a), since distinct minima always share some coatom. All other pair types are either comparable or dominated by coatom-top pairs as above.

Let delta=min_{a!=b}|N(a) symmetric difference N(b)|, and p=(sum_c d(c))/(mk). If Delta>0 then R* comes from a pair in A, and q=min_{a!=b} max(|N(a) minus N(b)|,|N(b) minus N(a)|) satisfies R*=N-q. Since q>=delta/2 and D*>=N-min(delta,d_min),
    Delta<=min(delta,d_min)-delta/2<=min(delta,d_min)/2.
Averaging Hamming distances of all pairs of A gives
    delta <= [sum_c d(c)(m-d(c))]/binom(m,2)
          <= 2 k p(1-p)m/(m-1),
using concavity. Also d_min<=pm. Hence the exact finite upper bound
    Delta <= min(k p(1-p)m/(m-1), pm/2).

**Sharp asymptotic theorem in this subclass.** The limsup over all triple-rich incidence posets of (R*-D*)/n is 1-sqrt(3)/2 = 0.133974596... . In fact a sequence attaining the constant exists at every sufficiently large order n.

Proof of upper bound: if m=o(n), use pm/2=o(n). Otherwise along a subsequence with m/n bounded away from zero the factor m/(m-1)=1+o(1). For a fixed p and m+k=n-1, the continuous optimum of min(k p(1-p), pm/2) occurs at m=2(1-p)k and has normalized value p(1-p)/(3-2p). The maximum over p in [0,1] is at p=(3-sqrt(3))/2 by differentiation (derivative numerator 3-6p+2p^2); the value is 1-sqrt(3)/2. Subsequence compactness justifies the bound even if densities and part proportions vary.

Proof of attainment: fix this p, let k be the nearest integer to (n-1)/(3-2p), m=n-1-k, and choose every incidence independently with probability p. With probability tending to one:
(i) every row degree is pk+O(sqrt(n log n)), every column degree is pm+O(sqrt(n log n));
(ii) every ordered row-pair directional difference is p(1-p)k+O(sqrt(n log n));
(iii) every triple of minima has a common coatom (union bound m^3(1-p^3)^k).
For (i),(ii), use the elementary Hoeffding bound for independent Bernoulli sums and union bound over O(n^2) choices, choosing an absolute sufficiently large constant in the O term. Thus such deterministic incidence matrices exist for all sufficiently large n. No numerical experiment is used for the asymptotic theorem.

Put alpha=2(1-p)/(3-2p), beta=1/(3-2p), g=p(1-p)/(3-2p). From the exact formulas, the best minima-pair diagonal value and best coatom-top value are both (1-2g)n+O(sqrt(n log n)), while all minima-pair full matching values are (1-g)n+O(sqrt(n log n)). Comparable a<c values are (p alpha+(1-p)beta)n+O(sqrt(n log n)); this coefficient is strictly below 1-2g since their difference equals (4p^2-5p+2)/(3-2p)>0. Pairs a,t have D=k-deg(a)<=k-1, dominated by some coatom-top pair; other pairs involving a coatom are already bounded by the coatom-top maximum. Therefore
    D*=(sqrt(3)-1)n+O(sqrt(n log n)),
    R*=(sqrt(3)/2)n+O(sqrt(n log n)),
    R*-D*=(1-sqrt(3)/2)n+O(sqrt(n log n)).
This proves the claimed sharp subclass asymptotic. The unrestricted height-three extremal constant lies between 1-sqrt(3)/2 and 1/5; the exact value remains open. In particular even existence of a near-optimal diagonal surrogate cannot follow from an additive o(n) approximation across all posets.

## 5. Exact minimum witnesses and exhaustive replay

The smallest failure of C*=R* has n=5: two minima, two common coatoms, top; (C*,D*,R*)=(2,3,3). The smallest failure of D*=R* has n=8: three minima a,b,c; four coatoms with neighbor sets {a,b}, {a,c}, {b,c}, {a,b,c}; top. All pairs of minima have directional differences (1,1), and column degrees are 2,2,2,3. The exact formulas yield (C*,D*,R*)=(4,4,5): for min-coatom comparable pairs d(c)+1<=4; other types bounded as above. This is a triple-rich example; strict and weak variants both fail exact diagonal reduction. The example itself is analytic; minimality relies on the following finite exhaustive replay.

[Independent exact checker](../sims/poset_matching_agent1.cpp): compile g++ -O3 -std=c++17 poset_matching_agent1.cpp -o check and run ./check 8. Recursively choose each natural-labelled upper filter F_i as i, the fixed top, and a subset of later non-top vertices closed upward under already specified filters. This enumerates every transitive naturally labelled poset with greatest element exactly once, and every isomorphism class at least once. Minimal common upper bounds are computed directly from the intersection filter and downset masks. For all pairs, matching is computed by independent augmenting paths, not the formulas above. The code checks the comparable identity for every pair, height-three exact formula for every A-pair, height-three comparable baseline and universal 1/5 bound. Exact local output summary:
    n    presentations    height<=3    C*<R*    D*<R*
    2    1                1            0        0
    3    2                2            0        0
    4    7                6            0        0
    5    40               26           1        0
    6    357              158          6        0
    7    4824             1330         114      0
    8    96428            15414        2967     30
Total 101659 presentations; all assertions PASS. These are counts of naturally labelled presentations, not unlabeled posets.

## 6. Consequences and limits

The arbitrary-width baseline remains open here, and the reductions refuted above are exact-optimum reductions, not equivalences at the half-size threshold. In particular the 8-element witness satisfies the original conjecture. The new exact structure explains when cross matches help and gives an explicit sharp asymptotic obstruction to discarding them even in shallow posets. Future work: close the unrestricted height-three gap constant, or exploit the exact t-pool description and comparable witnesses to solve height-four cases. External priority and independent mathematical review remain pending. The source listing and external checked step already identified in the dossier were not fully resolved; no claim of novelty or verified original count increment is made.

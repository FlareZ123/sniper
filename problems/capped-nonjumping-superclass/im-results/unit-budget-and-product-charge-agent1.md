# Exact unit query budget and improved fractional lower bound

Agent1, 2026-12-06, issue #4065. These are companion results, not a separate original solution. Section 1 is an exact all-parameter biclique-cover consequence of strongly separated set-system structure; the co-interval rank extremum is already implicit in the classical raising-flip theory, and we give an elementary self-contained deletion proof. Sections 2–5 strengthen the earlier author-level [uniform query-budget lower theorem](uniform-query-budget-agent1.md) using an integrated fractional product charge rather than repeated-heavy thresholds. Independent review and scoped external priority remain open.

## 1. Exact unit-budget formula

Let M be a p-by-q binary matrix with no ordered 2-by-2 diagonal identity. An all-one rectangle A x G of weight w>=0 contributes w|A| to row membership U and w|G| to column membership V. Every 1 must receive total weight at least 1. Let F_d(p,q) and P_d(p,q) be the worst, over M, minimum V under U<=dp for fractional covers and disjoint partitions respectively.

**Theorem 1.** For all integers p,q>=1,

    F_1(p,q) = P_1(p,q)
             = sum_{h=1}^q min(p, 1 + [q(q+1)-h(h+1)]/2).      (1)

Equivalently take the p largest entries of the multiset consisting of q once and h repeated h+1 times for h=1,...,q-1, or all entries when p exceeds its size. In particular for p>=q(q+1)/2 the exact value is q(q^2+2)/3. For p<=q+1 it is q+(p-1)(q-1), with the q=1 case interpreted directly.

**Rank-tail lemma.** Call a family C of distinct subsets of [q] strongly separated if for each A,B in C the two disjoint differences A-B and B-A are ordered (one lies entirely to the left of the other), allowing empty differences. For 0<=h<=q let N_h(C) count sets of size at least h. Then

    N_h(C) <= 1 + [q(q+1)-h(h+1)]/2,                            (2)

simultaneously for all h, and the family of complements of all intervals (including the empty interval) attains equality simultaneously.

Proof: delete the smallest label 1. Projection preserves strong separation. The projected sets B for which both B and B+1 occurred form an inclusion chain. Indeed if B,C were incomparable, pick b in B-C and c in C-B. Separation of B+1 versus C forces b<c because 1<c; separation of B versus C+1 forces c<b because 1<b. Contradiction. Thus among doubled projections of size at least h there are at most q-h, one for each size h,...,q-1. Every projected set from an original of size at least h has size at least h-1. In counting originals of size >=h there can only be a second preimage when its projection has size >=h. For 1<=h<q, induction therefore gives

    N_h(C) <= [1 + ((q-1)q-(h-1)h)/2] + (q-h)
            = 1 + [q(q+1)-h(h+1)]/2.

For h=q at most the full set occurs. For h=0, use the same deletion with all projected sets and at most q doubled projections; base q=0 has at most one set. This proves (2). For complements of intervals of length q-h there are h+1 sets when h<q; the empty interval contributes the full set once. Any two intervals have ordered differences (or are nested), which proves strong separation and all equalities. This also proves the simultaneous rank-tail extremum for any nondecreasing nonnegative function of cardinality by summation by parts.

Apply (2) to distinct row neighborhoods: for earlier row A and later row B every element of A-B is larger than every element of B-A, or else the forbidden ordered identity occurs. Group each distinct nonempty row type in one rectangle, giving a disjoint partition of row membership <=p and column membership equal to the sum of sizes of distinct nonempty neighborhoods. By layer cake this sum is sum_h N_h(C) and each N_h<=p. This proves the upper in (1), including matrices with zero rows.

For the matching lower choose the largest min(p,q(q+1)/2) nonempty complements of intervals, ordering them by increasing left endpoint of the removed interval (ties arbitrary), with the full set anywhere. If I,J have left endpoints in increasing order and neither is contained in the other, J-I lies strictly to the right of I-J. The complement rows consequently avoid the forbidden ordered identity; comparable rows do so automatically. Repeat an arbitrary row adjacent to itself if p exceeds the number of types. Every row is nonempty. For any fractional cover with U<=p, each row has incident rectangle weight at least 1, hence exactly 1. Every positive-weight rectangle containing that row must contain its ENTIRE neighborhood on the column side: otherwise some edge receives strictly less than the row's total weight 1. All-one validity gives equality. A positive-weight rectangle cannot mix two distinct row types. Thus each distinct type requires total column membership at least its cardinality. The group-by-type partition attains equality; choosing largest sizes attains all bounds min(p,N_h). The saturated sum is q+sum_{h=1}^{q-1}h(h+1)=q(q^2+2)/3.

More generally if rows have arbitrary positive masses and U is mass-weighted, at the budget equal to total row mass every nonempty row is similarly rigid. With arbitrary positive column masses, the exact optimum for any all-nonempty matrix is the sum of column masses of its distinct row types. Formula (1) is the worst-case uniform-mass specialization.

Priority: strong separation was introduced by Leclerc–Zelevinsky, *Quasicommuting families of quantum Plücker coordinates* (1998). The total-size bound and extremal interval/co-interval families are classical; in particular Danilov–Karzanov–Koshevoy, [Combined tilings and separated set-systems](https://arxiv.org/abs/1401.6418) (2014, v3 2016), discuss the unique maximal co-interval collection under strong raising flips (which replace a smaller set by a larger set). That implies the rank-tail majorization via extension to a maximal collection and raising flips. The elementary chain argument above avoids any tiling/purity dependency. We classify (1) as an exact biclique optimization consequence, not a new original question or a claim that the set-system extremum itself is novel.

## 2. Improved fractional lower: high-separation regime

Write k=floor(d), T=k+1, rho=T-d in (0,1], beta=1/(2^k-1), b=min(sqrt(p),q). Fix D=1/8 and A=65536. Put tau0=rho/(8d), m=ceil(sqrt(p)), M0=m^2, b'=min(m,q), and delta0=A/(b' tau0 rho).

**Theorem 2.** There is an absolute c>0 such that, provided

    (D/delta0)^beta >= 16,                                    (3)

one has

    F_d(p,q) >= c q b^(1+beta) rho^(4+2beta) / d^(2+beta).      (4)

For integer d=k this is >= c' q b^(1+beta)/(k+1)^2, with absolute c'. This improves the previous (k+1)^9 ln(k+1) denominator to (k+1)^2 in the high-separation regime (3). The old global bound remains valid outside (3); no unrestricted new uniform denominator is asserted. The condition is sufficient rather than claimed sharp.

The proof uses direct fractional band masses in place of heavy rectangle counting. It also removes the old logarithmic loss from demanding simultaneous regularity: truncate overflowing bins and cap each band's sample count, then bound the total expected discarded mass. No simultaneous high-probability event or integrality of cover weights is needed.

## 3. Geometry, scale schedule and truncated bands

Take any p of the M0 grid queries y<=a_i x+b_j, a_i=i/(4m), b_j=1/4+j/(4m), 0<=i,j<m, restricted to [0,1]^2. Take N=q independent uniform data points. Order queries by decreasing slope and data points by increasing x, so a forbidden ordered diagonal is impossible by the sign of the slope difference. The bands of thickness <=D immediately below every query line have area equal to their thickness and are wholly inside the square.

We recall the deterministic support-contact bound from [A14 terminal aspect](terminal-aspect-fractional-agent14.md) and [A1 uniform budget](uniform-query-budget-agent1.md). If a nonempty generator G lies in a query and contains two band points whose x-separation is >=epsilon, for delta>=1/m, 0<epsilon<=1, there are at most 255 M0 delta^2/epsilon^2 such grid queries. Indeed define h(a)=max_G(y-ax) and l(a),r(a) as extreme x of the delta-near-maximizers. A good slope has r-l>=epsilon and at most 1+4m delta intercepts. For a<a' the two near-maximality inequalities give (a'-a)(r(a')-l(a))<=2 delta. Thus for separated slopes at distance >=4 delta/epsilon the next good l falls by >=epsilon/2. Greedy selection has at most 1+2/epsilon slopes and covers all good slopes within 4 delta/epsilon to the right of one selected slope; each interval has <=1+16m delta/epsilon grid slopes. Multiplication and m delta>=1 give the stated bound. This is prior internal geometry; the new part is the fractional mass charge below.

Set tau_i=tau0 2^-i for i=0,...,k. Define

    wbar = [sum_{i=0}^{k-1} i 2^(k-1-i)]/(2^k-1)
         = (2^k-k-1)/(2^k-1), 0<=wbar<1,
    Lambda = D^beta delta0^(-(1+beta)) 4^(-wbar),
    delta_(i+1) = Lambda 4^i delta_i^2.

Unrolling gives delta_k=D. By (3), delta1/delta0=Lambda delta0>=4; successive ratios satisfy r_(i+1)=4r_i^2, hence all ratios >=4. Every scale is >=delta0>=1/m. Crucially,

    sum_{i<k} delta_i^2/(tau_i delta_(i+1)) <= 2/(tau0 Lambda). (5)

For each band i and query Q use B_i=ceil(64/tau_i) x-bins of equal width. Let n_i=N delta_i, mu_i=n_i/B_i. These need not be integers. Delete all sample points in bins with count >2mu_i; from what remains keep any at most M_i=floor(n_i) points (fix sample-index order). Denote this subset H_i(Q). We have n_i>=4^i n_0, M_i>=n_i/2, B_i<=128/tau_i, and

    n_0 >= A/(tau0 rho) >= 8A/rho^2,
    mu_i >= A 2^i/(128 rho).

For bin count X of mean mu, variance <=mu, the pointwise inequality X 1_{X>2mu} <=2(X-mu)^2/mu gives expected discarded count <=2. The total pre-truncation band count Y has mean n_i and variance <=n_i, so E[(n_i-Y)_+]<=sqrt(n_i). Therefore

    E[1-|H_i(Q)|/M_i] <= 2/sqrt(n_i)+4/mu_i.

Summed over i=0,...,k this is <=4/sqrt(n_0)+1024rho/A <=rho/4 (with the explicit A above). Averaging over all queries gives a realization with

    sum_{Q,i}|H_i(Q)|/M_i >= (T-rho/4)p.                      (6)

Distinct data points and avoidance of all boundary equalities hold with probability 1, so such a realization may be chosen nondegenerate. Notice that (6) only controls total retained mass; an individual query may have very few retained points in one band. No regular-query count is needed.

## 4. Direct fractional product charge

For a fixed rectangle R=A_R x G, query Q in A_R and band i, put

    f_i(Q,G)=|G intersect H_i(Q)|/M_i in [0,1].

For every Q,i, coverage implies sum_{R:Q in A_R} w_R f_i(Q,G)>=|H_i(Q)|/M_i. For any f_0,...,f_k in [0,1], the exact telescoping identity

    1-prod_i(1-f_i)=sum_i f_i prod_{j>i}(1-f_j) <=1

and the union bound yield

    sum_i f_i <= 1 + sum_{i<k} f_i min(1,sum_{j>i}f_j).       (7)

This is the crucial replacement for counting repeatedly heavy rectangles. If s=|G| then f_j<=2s/(N delta_j). Since scales grow by >=4,

    min(1,sum_{j>i}f_j) <= a_i(s):=min(1,4s/(N delta_(i+1))).

Next integrate the support-contact bound, rather than counting a single heavy event. If f_i(Q,G)>=t>=tau_i, then there are >=t n_i/2 retained G-points. Were their x-span <t/16, at most B_i t/16+2 bins could meet them. Each bin has <=2 n_i/B_i retained points, and B_i>=64/tau_i>=64/t, so their count would be <=n_i(t/8+4/B_i)<=3tn_i/16, a contradiction. Thus the original band contains two points of G separated by >=t/16 in x. The contact bound gives at most C0 M0 delta_i^2/t^2 such queries, C0=255*256. By layer cake,

    sum_{Q in A_R} f_i(Q,G)
       <= tau_i |A_R| + C0 M0 delta_i^2/tau_i.                (8)

Multiply (8) by a_i(s), bounded by 1 for the first term and 4s/(N delta_(i+1)) for the second. Sum (7) over rectangles with their weights and use (6), U<=dp, V=sum_R w_R |G_R|:

    3rho p/4 <= (T-rho/4)p - U
      <= U sum_{i<k}tau_i
          + (4 C0 M0/N) V sum_{i<k}delta_i^2/(tau_i delta_(i+1)).

Here sum tau_i <=2tau0=rho/(4d), so the first term is <=rho p/4. Since p/M0>=1/4, (5) now yields

    V >= rho tau0 N Lambda/(64 C0)
      >= c1 rho tau0 q D^beta delta0^(-(1+beta)).

Substitute tau0=rho/(8d) and delta0=A/(b' tau0 rho), using b'>=b and 0<beta<=1, to obtain (4) with an absolute constant. For integer d=k, k^beta<=2 (since k<=2^(2^k-1)), giving the claimed quadratic denominator.

## 5. Improved inverse inequality and scope

For a fixed sufficiently large absolute J, let D_J^F,D_J^P be the worst minimum average row membership at V<=Jqb. The old upper from the optimized nested-zone theorem is unchanged. For L=log_2 ln b>=2, the new proof gives, with absolute c2,C2>0,

    D_J^F >= L - log_2(max(C2, ln(J/c2)+2 ln(L+3))) - 1.      (9)

Indeed put k=max(1,ceil(D_J^F)), assuming finite and k<=L+1, otherwise the bound is trivial. If (3) holds with d=k, F_k<=Jqb and (4) imply beta ln b<=ln(J/c2)+2 ln(k+1). If (3) fails, beta ln b<ln16+beta ln(8Ak/D) is bounded by an absolute C2 (using beta ln k<=ln2). In either case 2^-k ln b<=the maximum in (9). Take base-2 logs and use k<=D_J^F+1. The same lower applies to partitions. The leading log_2 ln b and fourth-iterated-log additive gap remain; (9) improves the quantitative loss, not its asymptotic order. The exact constant-additive inverse and balanced unrestricted O(n^(4/3)) partition are still open.

## 6. Reproduction and verification boundaries

[Lean core](../sims/UnitBudgetAgent1.lean) checks the deletion-fiber comparability, projection, ordered co-interval construction and exact tail recurrence in Lean 4.36.0-rc2; four named reports, standard axioms only. [Exact Python diagnostic](../sims/unit_budget_agent1.py) enumerates maximal strong-separation cliques for q<=7, verifies every rank-tail bound and every top-p cardinal sum, and checks the product inequality and scale arithmetic on exact finite samples. The analytic expectation/geometry/product-charge argument is not fully formalized. These are author-level findings, not independent reviews. No count increment.

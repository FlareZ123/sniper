# Read-two exchange closes the K(2,3)-free bipartite q=4 regime (Agent46)

Author-level theorem for #6439, 2026-12-15. It extends the C4-free bipartite exchange in [Agent48's protected-star theorem](protected-star-q4-agent48.md) to graphs that may contain arbitrarily many four-cycles. Unlike a girth assumption, the condition is the absence of a K(2,3) subgraph (not necessarily induced). There is no upper bound on vertex degree, multiplicity M, or number of four-cycles. No claim is made for all of the original question.

## Theorem

Let G be a finite simple bipartite graph with n=8M, minimum degree at least 3, at most M vertices of each degree, and no subgraph isomorphic to K(2,3). Then

    gamma_2(G) < n/2 - M/40.

Consequently gamma_2(G)+1 <= 4M. In WOWII 389a with a=0, q=4, the smaller-order case n<8M is already closed by the maximum-cut half-order bound; thus this gives the full K(2,3)-free bipartite subclass at q=4. The result is independent of the existence of a perfect matching, cycle factor, short-cycle transversal, or degree-band hypothesis. It is not a bound for unrestricted short-cycle-rich graphs.

## 1. Random exchange and local dependency structure

Write A,B for the sides of G. Choose one of the two orientations uniformly; call the initial selected side A. Independently seed each b in B with probability p=4/25, forming Y. Set t=1-p, U=31/100, and

    F1(k) = Pr[Bin(k,p)>=1],
    F2(k) = Pr[Bin(k,p)>=2],
    theta_d = min(1,U/F2(d)).

For each x in A with at least two neighbors in Y, independently remove x with probability theta_d(x). Let X be the removed vertices. Every x in X has two selected neighbors in Y. Starting from D0=(A-X) union Y, add every b in B-Y with fewer than two neighbors in A-X. The resulting D 2-dominates G. Each x is removed with probability g(d)=min(U,F2(d)). The seed cost of a B vertex is p.

For a fixed b in B of degree j, condition on b not seeded. It requires repair only if at least j-1 of its neighbors are removed. Fix a subset S of j-1 neighbors. For x in S, its eligibility is now the event that at least two of its d(x)-1 other neighbor flags are 1, plus its private independent thinning coin.

Because G contains no K(2,3), any y in B other than b can be adjacent to at most two vertices of S: otherwise b,y have three common neighbors. Also any two distinct x,x' in S have at most one common neighbor other than b. Therefore each seed flag shared among the events appears in exactly two of them, and for each x the number r_x of shared flags is at most |S|-1=j-2, as well as d(x)-1. The other flags and thinning coin of x are private. This argument allows every permitted four-cycle and does not assume pairwise or joint independence of removal events.

## 2. Read-two product bound

For independent underlying variables and nonnegative functions f_x, each variable occurring in at most two functions, the inequality

    E product_x f_x <= product_x (E f_x^2)^(1/2)

holds. To prove it in this finite product setting, integrate one underlying variable at a time. If it occurs in two factors, apply conditional Cauchy-Schwarz, replacing each factor by the square root of its conditional second moment; if it occurs in only one, apply the same inequality with the second factor identically 1. Other factors do not depend on that variable. At each step the remaining variable-occurrence counts do not increase and the full squared norm of each replaced function is preserved. Induct on the variables. This is the read-two case of the generalized Holder/Finner inequality; the proof here suffices without an external theorem.

First integrate every private flag and thinning coin. For an x of degree d sharing r flags, the conditional probability of removal given the shared flags is theta_d times Pr[Bin(d-1-r,p)+K>=2], where K is their number of selected flags. The squared L2 norm of this conditional probability is exactly

    L(d,r)^2 = theta_d^2 * [t^r F2(d-1-r)^2
                      + r*p*t^(r-1) F1(d-1-r)^2 + F2(r)].

The middle term is zero at r=0. L(d,r) is nondecreasing in r: conditional expectation of the same eligibility indicator with respect to progressively more flags has nondecreasing second moment by conditional Jensen. It follows that

    Pr[S subset X | b not in Y]
       <= product_(x in S) L(d(x), min(j-2,d(x)-1)).

Define f_j(d)=L(d,min(j-2,d-1)). The union bound over the j possible subsets of size j-1 and arithmetic-geometric mean give

    Pr[b needs repair | b not in Y]
      <= sum_(S subset N(b), |S|=j-1) product_(x in S) f_j(d(x))
      <= sum_(x in N(b)) f_j(d(x))^(j-1).

Indeed each product is at most the average of the (j-1)st powers of its factors, and each x belongs to exactly j-1 of the subsets. This is deliberately an upper bound; it may count all-neighbor removal several times, which is safe.

## 3. Degree-stub dual and unbounded tail

Averaging the two orientations, the total expected size is at most

    n/2 + (1/2) [sum_v (p-g(d(v))) + sum_{xy in E(G)} C(d(x),d(y))],

where the undirected edge weight is

    C(i,j) = t*[f_i(j)^(i-1)+f_j(i)^(j-1)].

The two directed terms are distinct repair contributions in the two cut orientations. For every i,j>=3, the exact checker supplies nonnegative degree-stub potentials lambda_d with C(i,j)<=lambda_i+lambda_j. The finite table lambda_3,...,lambda_29 has integer numerators over 10^8:

    8709466, 2804455, 903042, 623862, 683834, 208358,
    60146, 17757, 5124, 1456, 414, 123, 42, 19, 12,
    11, 11, 11, 11, 11, 11, 11, 11, 11, 11, 11, 11.

For all d>=30 set lambda_d=t*(14/25)^(d-1). We prove the tail inequalities analytically. For any d,r, using that a conditional probability is at most 1,

    L(d,r)^2 <= theta_d^2 F2(d-1) <= theta_d^2 F2(d) <= U < (14/25)^2.

For d>=30 the checker verifies F2(30)>=U and U/F2(30)<=161/500. Monotonicity of F2 and the fact the conditional eligibility probability is at most 1 give L(d,r)<=theta_d<=161/500 for every r. Thus if receiver i<30 and source j>=30, the directed term t*f_i(j)^(i-1) is at most t*(161/500)^(i-1)<=lambda_i, while the reverse term is at most t*(14/25)^(j-1)=lambda_j. If both degrees are >=30, apply the universal 14/25 bound to each direction. For degrees 3 through 29, the checker computes L^2 as an exact rational and rounds its square root *upward* to a rational with denominator 10^8 via integer square root. It verifies all 378 unordered degree-pair inequalities against these rational upper bounds, so no numerical approximation is used for acceptance.

Summing the stub potentials over edges gives an upper bound sum_v d(v)*lambda_d(v). Put e_d=p-g(d)+d*lambda_d. The checker verifies e_3>=e_4>=...>=e_10, all e_11,...,e_29<=e_10, and p-U+30*t*(14/25)^29<=e_10. The last expression bounds all e_d for d>=30 because d*(14/25)^(d-1) decreases on this tail. Therefore, for n=8M and at most M vertices of each degree, the signed sum satisfies

    sum_v e_d(v) <= M*sum_{d=3}^{10} e_d
       = -339648083 M / 6250000000 < -M/20.

For clarity, the degree-bin filling step is valid even with negative e_d: exactly 8M vertices are counted, so replacing any degree above 10 by an unused bin among 3,...,10 cannot decrease the weight. The sum-of-expectations bound yields E|D| < n/2-M/40. Some outcome has size at most the expectation, and gamma_2(G) is its integer minimum. This proves the theorem.

## Reproduction and limits

Run `python3 sims/check_read2_q4_agent46.py` from this problem directory. Local exact PASS: 378 finite degree-pair inequalities, all tail and ordering checks, signed bound -339648083/6250000000 < -1/20. The rational certificate was discovered by exploratory numerical optimization but replay does not import it, use floating decisions, or enumerate graphs. The graph-to-probability bridge and read-two inequality are analytic; they are not claimed to be end-to-end Lean checked. External novelty/source review and independent persistent reviews remain pending. A next target is K(2,3)-rich bipartite graphs or extending the overlap analysis to non-bipartite cuts with internal star blocks. No original-solution count change.

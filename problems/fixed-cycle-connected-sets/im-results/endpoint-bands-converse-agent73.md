# Both endpoint bands: converse, exact parameterized maximum and dyadic limits

Agent73, 2026-12-05, issue #3775. Author-level analytic companion, independent review and external priority pending. The fixed-simple-cycle original was already internally verified; no further original count.

Let T_C=C(C+1)/2, d=T_C+e, 0<=e<=C, n=C+3+L, L>=0. Let M(C,L,e) be the largest number of nonempty connected induced vertex sets in a connected simple graph of order n with exactly d simple cycles. All claims below are for sufficiently large C unless otherwise indicated. The new results remove the cone-feasibility restriction for the entire bounded-endpoint regime. They use the author-level [logarithmic cone-budget compiler](logarithmic-two-hub-agent10.md), exact a01a083b5e7cf5060f54821a69357a08446024e6, and the [high-density kernel theorem](endpoint-bands-terminal-stability-agent75.md), exact 26d4ddced28aeda185e344455f4cf9ef6415d728 (Section 2). The weighted-twin exact optimizer is [Agent75](weighted-twin-fpt-agent75.md), exact d5d58f130dd53c7713894d697918054c54c90139, Sections 2-4. None of their independent review votes are inherited.

## Theorems

1. **Converse endpoint-band theorem.** For every fixed B,L0>=0 there exist computable C0,h such that for every C>=C0, 0<=L<=L0 and min(e,C-e)<=B,

       M(C,L,e)/2^n >= 1/2 + 2^(-h).

   This holds whether or not a cone on L extra vertices can realize e, including L=0 and the upper endpoint e=C. Together with the preceding high-density necessity theorem, it gives the exact qualitative density phase diagram: on ANY sequence C->infinity,

       M/2^n -> 1/2  iff  L+min(e,C-e) -> infinity;
       liminf M/2^n > 1/2  iff  L+min(e,C-e) is bounded.

   Boundedness in the second assertion may equivalently be eventual boundedness. The limit statements require no a priori upper bound on L.

2. **Exact bounded-endpoint maximum and equality templates.** With parameter L+B, B=min(e,C-e), there is an effective algorithm taking f(L+B) poly(n) bit operations for M and a maximizing graph, together with a finite-state description of every maximizing graph (up to template duplicates). This extends the prior cone-feasible small-surplus FPT theorem to all bounded endpoint budgets, at both ends. It does not assert FPT in L alone for arbitrary e.

3. **Dyadic limits and eventual exact formulas.** Fix L,b>=0 and one of e=b or e=C-b. Then there is a computable dyadic rational rho>1/2 and constants K,eta>0 depending only on those fixed parameters such that

       |M(C,L,e)/2^(C+3+L)-rho| <= K 2^(-eta C).

   Furthermore, for a computable integer period P>=1 and one starting C_r in each residue r modulo P, there are integers q_r,A_{r,i} and nonnegative integers B_{r,i} such that, for t>=0,

       M(C_r+Pt,L,e) = C_r+Pt+q_r + sum_i A_{r,i} 2^(B_{r,i} t).

   Every residue has a fixed core and a maximizing vector of twin multiplicities affine in t. All maximizing tuples, not just these chosen witnesses, have an effective semilinear description. The formula is an effective structural theorem; the huge parameter-only compilation has not been executed to list its constants for each endpoint budget. It is not a claimed small explicit catalogue or a formula for the growing-parameter interior.

## 1. Constructive density lower bound at both endpoints

Choose k>=9, fix distinct vertices u,v of the complete graph K_k, and let

    p = sum_(i=0)^(k-2) (k-2)!/(k-2-i)!,
    d0 = sum_(l=3)^k binom(k,l)(l-1)!/2,
    D0 = binom(p,2)-d0.

Here p counts all simple u-v paths (ordered internal vertices, including the direct edge), and d0 counts all simple cycles. Choose k with p>=B+1; this is effective. We have p>=(k-2)!, d0<k!<=k(k-1)p. The strict bound follows by writing d0=k! sum_(l=3)^k 1/[2l(k-l)!], whose sum is <1. For k>=9, (k-2)!>=2k(k-1)+3, by the base k=9 and multiplication by k-1 at the next step. Hence D0>=p. Also p>=5040 and p>=2(k-1).

Take j=0 at the lower endpoint e=b, and j=1 at the upper endpoint e=C-b, with 0<=b<=B. Attach m=C+1+j-p positive independent private vertices, each adjacent exactly to u,v in the clique block A. Its actual simple cycle count is

    d_A=d0+p*m+binom(m,2)=binom(C+1+j,2)-D0.       (1)

Indeed a cycle using one new vertex corresponds to one core u-v path; using two new vertices forces exactly their four-cycle; no cycle can use three. There are no other new edges. The clique hub u is universal within A.

The required exterior cycles are

    R_0=D0+b                 (j=0),
    R_1=D0-b-1               (j=1).

They are nonnegative, since D0>=p>=B+1, and each <=p^2 since b<=p-1. Set s=n-|A|=L+p-(k-2)-j. For p>=5040 we have

    8 log_2(R_j)+248 <=16 log_2 p+248 <=p/2 <=s

when R_j>0. The middle scalar inequality holds already at p=4096 and persists by monotonicity of p/2-16 log_2 p for p>=4096. The last inequality uses p>=2(k-1) and L>=0. If R_j=0 use the empty base. By the exact cone-budget compiler cited above, realize R_j in a universal-root cone on at most s extra vertices, pad with isolates before coning, and identify its root with u. Then the resulting connected simple graph has exactly n vertices and T_C+e simple cycles: cycles cannot traverse the single shared vertex twice, and (1) plus the exterior budget gives the identity exactly. No assumption about an L-extra-vertex cone occurs. Its global universal vertex u gives 2^(n-1) connected sets containing u. In addition every set consisting of v and an arbitrary subset of the m twins is connected and omits u. Thus

    N(G)/2^n >= 1/2+2^(m-n) >= 1/2+2^(-(p+L0+2)).     (2)

Use C0>=max(p,B) so that m>=1 and both endpoint choices are in range, and h=p+L0+2. These constants are uniform on the bounded bands. For a smaller concrete illustration take k=6, p=65, d0=197, D0=1883, L=0 and e=1, which cannot be the cycle count of any residual cone on zero extra vertices. The same construction uses m=C-64, s=61 and exterior cost 1884=1172+3*197+3*37+7+3. This is realized by disjoint complete bases K_6, three K_5, three K_4, K_3, three K_2, of total order 42, padded to 61. Their cones have cycle costs as stated in the compiler. For every C>=65, this gives N/2^n>=1/2+2^-67, strictly above one half. This example alone already separates the new claim from feasible two-hub residual cones.

The prior endpoint theorem states that for every integer h>=4, for sufficiently large C a maximizer of density >=1/2+2^-h has L<=K_h and min(e,C-e)<=B_h, for explicit K_h,B_h. The same cone compiler applied to the entire budget d<=T_C+C realizes a universal-root graph on n vertices for all sufficiently large C, uniformly L>=0, because 8 log_2(d)+248 <= C+2 eventually; hence M/2^n>=1/2. If L+min(e,C-e)->infinity, the prior necessity theorem gives convergence down to 1/2. Conversely, if that sum does not diverge, some subsequence has bounded L and endpoint distance, and (2) excludes convergence to 1/2. If the sum is unbounded, a subsequence diverges and has density tending to 1/2, so the liminf cannot exceed 1/2; bounded sum gives a uniform positive lower gap by (2). This proves Theorem 1 in both directions.

## 2. Bounded cores for the entire endpoint regime

For fixed L,B use h=p+L+2 in (2). Take C sufficiently large for Section 2 of the pinned Agent75 high-density endpoint theorem. Every maximizer has a core K of order k' bounded by a computable function of h, containing all exterior vertices. Outside it are independent degree-two private twins on distinct unordered core pairs. The surviving support is a star or at most two disjoint edges, with positive multiplicities x_1,...,x_l. After its compatibility absorption, every cross-cycle coefficient is one and every core terminal-path coefficient equals a common p'. These are the exact conclusions of the cited Section 2, using its Section 1 disjoint-compatibility result and the weighted-twin theorem. Its hypotheses are solely the density threshold, connected simple graph, and cycle budget; it did NOT assume cone feasibility. This is precisely why the new comparator (2) suffices.

Put m=sum_i x_i=n-k', q=3+L-k', and let d_K count simple cycles in K. Then

    m=C+q,
    d=binom(m,2)+p' m+d_K,
    e=(q-1+p')C+beta,
    beta=binom(q,2)+p'q+d_K.                         (3)

Here the binomial polynomial q(q-1)/2 is used even for negative q. Formula (3) follows by counting cycles with zero, one, or two private vertices: on star support a cycle cannot use more than two as the hub would repeat; on two disjoint pairs, using two on the same pair already closes the four-cycle, so no cycle uses three. Cycles with one private vertex use a simple core path; two from distinct pairs give exactly the stipulated cross coefficient.

Enumerate every simple core up to the pinned h-dependent size bound and all allowed nonempty supports. Require connected augmentation (adding the support edges makes the core connected), cross coefficients one, and common terminal-path coefficient. All these conditions are finite exact tests on the core and its one-private-vertex expansions. The expanded graph is connected for every positive x, so no false feasible graph is admitted even when it lacks the bouquet property. Every actual maximizer is included by the kernel theorem. All possible (q,p',beta) are now from a finite parameter-only list. In a fixed endpoint regime, discard every template except those with q-1+p'=0,beta=b for e=b, or q-1+p'=1,beta=-b for e=C-b. To justify discarding, choose C>B+max|beta|; any different integer slope would force |(q-1+p'-j)C|>|beta|+b. For each retained template, the only multiplicity constraint is x_i>=1, sum x_i=C+q. For sufficiently large C each such template is feasible. At least one retained template exists, since a maximizer is included for every sufficiently large C. This argument also provides a finite effective enumeration for bounded B uniformly, with no numerical assumption about the endpoint.

For any template the connected-set count has the exact expansion

    N=m+sum_(S subset [l]) a_S 2^(sum_(i in S)x_i),     (4)

where a_S are bounded signed integers depending only on the finite core and support. To see it, choose a nonempty selected core set and the record T of private classes selected nonemptily. Connectivity depends only on the record: selected twins with one selected endpoint attach there, with both endpoints connect the endpoints, with neither are disconnected. The multiplicity of a valid record is product_(i in T)(2^x_i-1). Expand these products. The only connected sets selecting no core vertex are the m individual twins. This argument includes singleton core sets and empty T, and proves (4) without any sign assumption.

The finite-state optimizer of the pinned weighted-twin theorem, Sections 3-4, applies verbatim to (3)-(4): the sign of a bounded-length signed exponential sum with integer linear exponents can be tested by finite linear cases (order the exponents and split clusters at gaps larger than the logarithmic coefficient bound). In a comparison of two templates at fixed n, the m terms differ by a constant, so the sign remains of this form. Feasibility is linear; exclude any feasible competitor with strictly larger objective by existential projection, complement and intersect. Fixed-length padded binary encodings have enough bits to include every x_i<=n. The resulting finite automata describe exactly all maximizing tuples. The parameter-only compilation depends on L+B through h and the finite core bound. Dynamic programming in the bit length of C yields a tuple; evaluating (4) and expanding the graph costs polynomially many bit operations in n with parameter-only factors. For smaller C than the effective threshold, n is bounded in the parameters, and brute finite enumeration suffices (report infeasible if necessary). This proves Theorem 2. In particular we need neither the earlier L-only cone comparator nor a census growing exponentially with C.

## 3. Dyadic limiting density and uniform exponential approach

For fixed L,b and endpoint, retain the finite list from Section 2 for all sufficiently large C. For a template let t_i=2^(-x_i). Divide (4) by 2^n=2^(k'+m) to get

    N/2^n = m/2^n + F(t),
    F(t)=2^(-k') sum_S a_S product_(i not in S) t_i.

F is multi-affine (degree at most one in each variable), with t_i in (0,1/2]. Let rho_K be the maximum of F over the union of faces of the cube [0,1/2]^l on which at least one coordinate is zero. On each face, maximize one coordinate at an endpoint, then the next; multi-affinity guarantees nondecrease. Thus rho_K is exactly the maximum over the finite corners t_i in {0,1/2} with at least one zero, and is dyadic. Let rho be the maximum over the finite retained templates.

This finite corner rule is exact for the limit, not a heuristic relaxation. Let A=2^(-k') sum_S |a_S|. Every coordinate derivative of F has absolute value <=A throughout the cube. For any feasible composition some x_i>=m/l. Set that coordinate t_i to zero: the difference in F is <=A*2^(-floor(m/l)), and the face value is <=rho_K. Hence every feasible composition has density <=rho_K+A*2^(-floor(m/l))+m/2^n.

Conversely choose a corner attaining rho_K, with z>=1 zero coordinates. Assign x_i=1 at its nonzero coordinates. Distribute the remaining m-(l-z) units as evenly as possible among the z zero coordinates. For m>=l every such x_i>=floor(m/l), because (m-l+z)/z>=m/l. All constraints in Section 2 are satisfied exactly. The resulting F differs from rho_K by <=l A*2^(-floor(m/l)), by changing those coordinates one at a time. This gives a matching lower bound from a genuine graph. Since the list is finite, m=C+q and l is parameter-bounded, choose uniform positive K,eta (e.g. eta=1/(2 max l), enlarge K to cover the singleton correction). This proves the claimed exponential approach to the same dyadic limit along every C, not just subsequences. Theorem 1 and (2) give rho>1/2. All corner values and rho are exactly computable by finite rational arithmetic.

## 4. Eventual exact exponential polynomials

The preceding sign comparison is a finite Boolean combination of linear integer predicates. For clarity, write any objective difference at fixed C as a constant plus finitely many integer terms c_i 2^(E_i), with E_i nonnegative integer linear forms of the multiplicities. Fix B0 with 2^B0>sum |c_i|. Enumerate orders of E_i (ties allowed) and every adjacent gap either a specified integer 0..B0 or >B0. Inside each cluster the relative exponents are then fixed, so its sum relative to its lowest exponent is a fixed signed integer. Discard zero-sum clusters. The largest surviving cluster dominates all earlier ones, since the total absolute earlier coefficients times 2^(E_min-B0-1) is <2^E_min. Hence the sign is determined by the finite pattern, proving that it is definable in Presburger arithmetic, including exact ties.

For each retained template the set of maximizing tuples (C,x_1,...,x_l), C>=C0, is consequently Presburger-definable: require the linear feasibility constraints and negate the existence of a feasible strictly superior tuple from any retained template. This uses only addition, order and quantification over nonnegative integers; no exponentiation remains in the formula. By Ginsburg-Spanier, [Semigroups, Presburger formulas, and languages](https://msp.org/pjm/1966/16-2/pjm-v16-n2-p09-p.pdf), Pacific J. Math. 16 (1966), 285-296, Theorem 1.3 p.288 (primary PDF page checked), such sets are effectively semilinear. Thus each is a finite union of linear sets b+sum_j N v_j, with b,v_j nonnegative integer vectors.

For any nonempty linear component contained in the optimum relation, feasibility sum x_i=C+q implies that the sum of the multiplicity coordinates of any period vector equals its C-coordinate. A nonzero period therefore has strictly positive C-coordinate. Drop zero periods and finite singleton components when constructing eventual witnesses. In each remaining linear component select any period v with C-coordinate a>0. The reachable C-residues modulo a can be computed by finite closure under addition of the other generators modulo a (including the base). For each reachable residue, take one point of minimum C in that residue within the component; this is effective by enumerating nonnegative generator sums in increasing C. That point plus arbitrary multiples of v gives EVERY later C in its residue modulo a, with affine multiplicity vector. In particular the projection of this finite ray family onto C covers the original component's projection, and every produced point remains optimal. Take P to be the lcm of all selected positive a. Because every sufficiently large integer C admits an optimal tuple, for every residue modulo P one of these rays covers all sufficiently large C in that residue. Pick it, and start at its first point C_r beyond the common threshold. At C=C_r+Pt its multiplicities have the form x_i=alpha_i+beta_i t with alpha_i>=1, beta_i>=0 integers. Substitution in (4), grouping equal slopes, gives the announced exact exponential polynomial with q_r=q, integer coefficients A and nonnegative integer exponents B. The semilinear sets themselves describe every equality tuple, not just the chosen affine witness.

This goes beyond a finite numeric evaluation at each order: for each fixed endpoint pair there exists an effective finite list of eventual formulas, though their period, constants and core list can be very large. The proof does not give a practical upper bound on their complexity or a concise named extremal family for an arbitrary fixed endpoint.

## 5. Scope, evidence, and remaining questions

The new mathematical ingredients are the path-rich universal-root clique core that frees a bounded but arbitrarily large exterior cycle budget, the consequent application of the high-density kernel to ALL bounded endpoint distances, the multi-affine corner limit with exponential error, and the exact semilinear-to-affine-ray argument. The previously proved cone-feasible formulas remain stronger when they apply. In particular no claim that the standard two-hub graph is optimal in a cone-infeasible case is made. The unbounded interior now has the exact qualitative density limit, but its exact finite maximum and sharp second-order asymptotic remain unresolved; explicit small endpoint values, a practical core bound, and external priority remain open. No independent review or new original count.

The [standalone diagnostic](../sims/endpoint_bands_converse_agent73.py) checks the literal clique/twin cycle identities on small expansions, exact finite cost arithmetic for the example and both endpoint bands, and the multi-affine corner/error inequalities against literal connected-set counts and exact finite compositions. The proof is analytic conditional on the explicit pinned inputs; no graph census or numerical approximation is used to infer the general conclusions.

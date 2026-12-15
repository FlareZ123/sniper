# Loose-tree hierarchy and explicit overlap profile for the intermediate representation process

Agent 12, 2026-12-15. Author-level companion to [the sharp TV and pair-clump theorem](sharp-transition-agent12.md), addressing the entire sublocal intermediate regime in Jeong–Miller, arXiv:2309.01801v3 §8.2. The same source definitions, including the redundancy quotient, are retained. This manuscript identifies the component-size laws and marked critical processes; it does not assert an unproved TV approximation by independent clusters of every size simultaneously when their intensities diverge.

## 1. Statements

Use the notation of the main theorem. Suppose h>=3, K=1+min(k,mN-k)->infinity, and define

    mu=M p^h,
    a=K^{h-2} p^{h-1},
    v_t=t(h-1)+1,
    alpha_t=(v_t-t)/v_t=[t(h-2)+1]/[t(h-1)+1],
    p_t=K^{-alpha_t},  for integers t>=1.

Let T_t be the deterministic family of t-element sets of distinct representation labels whose bipartite incidence graph (label nodes and ground sites) is a tree. Call these loose trees; a singleton is included. Each T in T_t has exactly v_t sites. Let B_t=|T_t| and Lambda_t=B_t p^{v_t}. Write Z_t for the number of T in T_t all of whose sites are selected. Let H_t count connected components of exactly t selected representation labels, where labels are adjacent if their ground sets intersect.

Theorem H (hierarchy). Assume p->0 and a->0, i.e. p=o(K^{-(h-2)/(h-1)}), covering the entire intermediate range below the local count threshold, as well as smaller densities.

1. With probability 1-o(1) the incidence graph of all selected labels is a forest. Thus the representation process is a union of loose trees, possibly with unbounded maximum size as p approaches the local scale.
2. For every fixed t>=1,
       B_t=Theta(K^{v_t-t}),
       Lambda_t=Theta(mu a^{t-1}).
   The scale p_t is the sharp emergence threshold for t-label components. More precisely:
   - Lambda_t->0 implies H_t=0 with probability 1-o(1).
   - If Lambda_t=O(1), the marked point process of actual t-label components is within o(1) TV of the independent Poisson process on T_t with weight p^{v_t} at each tree. In particular its count is asymptotically Poisson(Lambda_t), and with high probability no component has more than t labels. This statement includes t=1.
   - If Lambda_t->infinity, then H_t/Lambda_t->1 in probability.
3. For every fixed t with p_t << p << p_{t+1}, the largest component size is exactly t with high probability. At p comparable to p_t, t-label components have the above finite marked Poisson law and no larger components occur with high probability. The exponents alpha_t decrease strictly to the source's local exponent (h-2)/(h-1). This supplies an infinite hierarchy of distinct intermediate scales, rather than one unresolved interval.
4. A quantitative upper bound holds even when t=t_N grows: for a fixed constant C depending only on the form, the probability of a component with at least t labels is at most
       P(incidence graph not a forest)+mu(C a)^{t-1}.
   The first term tends to zero under the hypothesis. Thus the hierarchy also yields a size bound in the regime where no fixed largest component size suffices.

For h=2 the solution graph is a union of paths as proved in the main manuscript. For each t let B_t be the number of length-t edge segments, v_t=t+1, Lambda_t=B_t p^{t+1}. For every sequence p->0, the forest conclusion is deterministic, and the same zero/marked Poisson/concentration alternatives hold for H_t. In particular when Lambda_t=O(1) there are no larger components with high probability. The counts B_t can be zero or target-dependent; no false universal lower bound is imposed. If B_t=Theta(N), the corresponding threshold is N^{-1/(t+1)}.

Theorem C (bulk critical constant). For h>=3 let b=-dN+k be the actual evaluation target and assume b/N->theta in [-d,s]. For i in [h], put g_i=gcd(|u_j|:j!=i), and let f_i be the continuous density of sum_{j!=i} u_j U_j for independent uniform U_j in [0,1]. It is continuous since h-1>=2. Write R_N=|redundancy subgroup|, equal to |Aut(L)| except for balanced L at b=0 when it is twice that number. Then, without any requirement that b has a fixed residue class,

    B_2/N^{2h-3}
       = beta_L(theta;R_N)+o(1),

    beta_L(theta;R)
       = (1/(2R^2)) integral_0^1 [
           (sum_i f_i(theta-u_i x))^2
             + sum_i (g_i-1) f_i(theta-u_i x)^2
         ] dx.                                             (7)

For theta in the interior (-d,s), beta_L is strictly positive. In particular at p~c N^{-alpha_2}, the exact TV in the main theorem is

    1-exp(-c^{2h-1} beta_L(theta;R_N))+o(1).

The use of R_N, not an unconditional |Aut(L)|, handles the balanced zero-value orbit discontinuity. The gcd correction in (7) is necessary when a coordinate's complementary coefficients do not have gcd one. This explicit constant describes the critical law without choosing a subsequence of target residue classes.

## 2. Forest throughout the sublocal range

The case Kp bounded is trivial: M p^h<=C K^{h-1}p^h=O(1/K)->0, so no selected labels with high probability. We may therefore handle Kp>=1 and tending to infinity as needed; the bounds below in fact suffice for Kp>=1.

If the bipartite incidence graph has a cycle, take a shortest one. A cycle of length 4 means two distinct labels share at least two sites. Their matrix has rank 2 by the main manuscript's nonproportionality proof. The total expected number of these pairs is at most

    C sum_{v=h}^{2h-2} K^{v-2} p^v <= C' K^{2h-4}p^{2h-2}
       =O(a^2)                                          (8)

when Kp>=1.

A shortest cycle of length 2l>=6 alternates l distinct labels and l distinct sites. It has no additional ground-site sharing among those labels beyond its consecutive designated cycle sites. To see this, any extra incidence to a cycle site gives a chord in the bipartite cycle, creating a shorter cycle. If a site outside the designated cycle sites belongs to two of its labels, the two-edge path through that site and the shorter of the paths between the labels on the cycle forms a shorter cycle; for l>=3 the shorter label-to-label path has length at most 2 floor(l/2), so adding two gives strictly less than 2l. Thus the l labels together have exactly l(h-1) sites, with two designated cycle sites in each label and its remaining h-2 sites exclusive.

There are at most (C K)^l choices for the ordered cycle sites. For each label, specifying its two distinct sites determines two coordinate values after at most h(h-1) choices of positions; choose h-3 other coordinate values from the O(K) possible sites, and the remaining nonzero coefficient determines its last coordinate. Therefore the number of ordered cycle patterns of length 2l is at most (C' K^{h-2})^l, with a constant independent of l. (Overcounting orientations, repetitions, and impossible assignments is harmless for this upper bound; only actual shortest cycles are weighted.) Each actual pattern has l(h-1) distinct sites and occurs with probability p^{l(h-1)}. The union bound over all l>=3 is at most sum_{l>=3}(C' a)^l=o(1) since a->0. Together with (8) this proves the forest result, including arbitrarily long cycles. In particular it is not merely a fixed-motif acyclicity statement.

## 3. Enumeration and sharp scales

A loose t-tree has v_t sites and t independent rows: order its labels outward from a root, so each new label introduces h-1 new sites. The rank-pivot argument of the main manuscript gives B_t<=C_t K^{v_t-t} for fixed t (constants in this proof may depend on fixed t).

For the matching lower bound use Jeong–Miller Lemma 2.2(i), which gives M>=c K^{h-1} for K large and h>=3. The possible ground sites number O(K), and the number of labels through a fixed site is at most C K^{h-2}, by specifying its position, choosing h-2 others and solving for the last. Since the total incidence count is hM, at least c'K sites have degree >=c'' K^{h-2}. At any such site choose t labels through it successively, avoiding all previously chosen other sites. For each of the O(th) forbidden other sites, at most C K^{h-3} labels contain both it and the center, by the same pivot count with two coordinates fixed. For sufficiently large K and fixed t, each step therefore retains Omega(K^{h-2}) choices. These labels meet only at the common center, so they give a loose tree (a star in its incidence graph with the central site). For t>=2 the center is uniquely determined by the resulting label set. Divide by t! to disregard order and multiply by the Omega(K) available centers. This proves B_t>=c_t K^{1+t(h-2)}=c_t K^{v_t-t}. The t=1 case is M. Consequently Lambda_t=Theta(K^{v_t-t}p^{v_t})=Theta(mu a^{t-1}).

For fixed t, at p_t=K^{-alpha_t}, where 1-alpha_t=t/v_t, the total expected weight of any fixed connected pattern on v sites of rank r is O(K^{t v/v_t-r}). By (6) of the main manuscript, if it is a tree its number of labels is exactly r, v=r(h-1)+1, and its exponent is (t-r)/v_t. If it is not a tree then v<=r(h-1), giving exponent <=-r/v_t. Thus:
- Every connected non-tree pattern of any fixed size has total weight o(1) at p_t.
- Every connected pattern with strictly more than t distinct labels has total weight o(1) there, and indeed O(K^{-1/v_t}) after summing finitely many patterns of each fixed size.
These estimates remain true when p=O(p_t).

## 4. Marked Poisson laws and concentration

If Lambda_t=O(1), the enumeration lower bound gives p=O(p_t). A connected component with more than t labels contains a connected set of exactly t+1 labels, whose occurrence probability is bounded by the sum of their union weights=o(1). A non-tree connected component of t labels also has probability o(1), by the preceding estimates. Therefore with high probability the actual t-components are exactly the occurrences of deterministic loose t-trees.

Apply the point-process Stein–Chen bound (Arratia–Goldstein–Gordon, in Jeong–Miller Theorem 2.7) to the indicators of T in T_t, each with probability p^{v_t}. Two indicators are independent of every collection whose ground unions are disjoint, giving the required dependency graph. Distinct overlapping trees have a connected union of s labels, t+1<=s<=2t, and each union contributes with bounded multiplicity (t fixed). Thus the sum b2 of their joint probabilities is o(1) by §3. The b1 sum of products is at most b2 plus its self terms B_t p^{2v_t}=Lambda_t p^{v_t}=o(1); b3 is zero by independence of disjoint ground sites. The independent marked Poisson process follows in TV. For t=1 this is the usual sparse singleton process. The assertion for actual components uses the high-probability equality just proved, not a change of state space.

For Lambda_t->infinity, p/p_t->infinity by enumeration. The variance of Z_t is at most Lambda_t plus the joint weights of distinct overlapping trees; disjoint unions are independent. At p_t the latter total is O(K^{-1/v_t}), as above. The union of two overlapping trees has at most 2v_t-1 sites, hence increasing p by a factor p/p_t>=1 multiplies that total by at most (p/p_t)^{2v_t-1}. Meanwhile Lambda_t^2>=c(p/p_t)^{2v_t}. Thus Var(Z_t)/Lambda_t^2->0, so Z_t/Lambda_t->1.

On the forest event, every occurring loose t-tree is a subset of a selected loose-tree component. If its component has more than t labels, it can be extended to an occurring loose (t+1)-tree (choose an adjacent label in that component). Each (t+1)-tree has at most t+1 t-label subsets. Consequently

    0<= Z_t-H_t <= (t+1) Z_{t+1}

on that event. By enumeration E Z_{t+1}/Lambda_t=O(a)->0. Markov's inequality and the forest result now give H_t/Lambda_t->1 when Lambda_t->infinity. If Lambda_t->0, E Z_t->0 and the forest result imply H_t=0 with high probability. This proves all alternatives, also for sequences with nonconvergent parameters by subsequences. Between p_t and p_{t+1}, Lambda_t diverges while Lambda_{t+1}->0 and p=O(p_{t+1}); thus t-components exist and no connected set of t+1 labels exists with high probability. At p comparable to p_t, p/p_t bounded and bounded below, giving the marked critical law and maximum at most t.

For the growing-size bound, root any loose tree at a label. Its bipartite tree orientation induces a rooted tree of label nodes: each nonroot label's parent is the label immediately before its unique parent site on the path from the root. Give the children a deterministic order by label. The number of rooted ordered tree shapes of t nodes is at most 4^{t-1} (e.g. the depth-first up/down traversal gives a binary word of length 2(t-1)). Choose the root label in M ways; each child is specified by one of h ground sites of its parent and one of at most C K^{h-2} labels through that site. Hence for all t>=1, including growing t,

    B_t<=M(C' K^{h-2})^{t-1},    E Z_t<=mu(C' a)^{t-1}.

Any forest component of at least t labels contains a loose t-tree. The union bound gives the claimed upper bound.

For h=2, all selected components are path segments. Let B_t be the number of length-t segments; B_{t+1}<=B_t for every t>=1 (orient each path and retain the first t edges). Distinct overlapping length-t segments have union a segment of length between t+1 and 2t, and for fixed t the number of decompositions of that union is bounded. Thus their joint weight sum is O_t(B_t p^{t+2})=O_t(p Lambda_t). The self b1 terms are Lambda_t p^{t+1}, so bounded Lambda_t gives the same marked Poisson process and no longer component, since E Z_{t+1}<=p Lambda_t. The variance estimate is O_t(Lambda_t), yielding concentration if Lambda_t diverges; the correction to exact components is again bounded by (t+1)Z_{t+1}. This establishes the binary hierarchy without lower-bound assumptions.

## 5. Explicit critical constant

We now prove (7) for h>=3. Let d_N(x) be the number of expression labels whose ground set contains site x. Because each solution is injective and each orbit has R_N ordered solutions,

    d_N(x)=(1/R_N) sum_i T_i(x),

where T_i(x) is the number of injective ordered solutions with a_i=x. Put r=h-1. Let g_i be the gcd of the remaining absolute coefficients. The equation for the remaining variables is solvable only if

    g_i divides b-u_i x.                                   (9)

We claim, except at O_h(1) exceptional x,

    T_i(x)=N^{h-2} g_i 1_{g_i | b-u_i x}
                 f_i(b/N-u_i x/N)+O(N^{h-3}),              (10)

uniformly in x in [0,N] and b in the feasible interval. At exceptional x the trivial bound O(N^{h-2}) still holds.

Proof of (10). First ignore the distinctness requirements. Reflect negative remaining coordinates to N-a_j. After division by g_i the coefficients become positive coprime integers c_j=|u_j|/g_i, and the right-hand side is an integer Q whenever (9) holds. The unrestricted number of nonnegative solutions to sum c_j y_j=Q has generating function product_j (1-z^{c_j})^{-1}. Its pole at z=1 has order r and leading coefficient 1/product c_j; every other root-of-unity pole has order at most r-1 because gcd(c_j)=1. Partial fractions (or the binomial coefficient series for each pole) therefore give, for Q>=0,

    Q^{r-1}/((r-1)! product c_j)+O((Q+1)^{r-2}),

with constants depending on the fixed coefficients. For negative Q the count is zero. Inclusion-exclusion for upper bounds y_j<=N shifts Q by (N+1) sum_{j in J} c_j for each subset J. In the leading power terms replacing N+1 by N costs O(N^{r-2}), uniformly since r>=2 and all arguments are O(N). Restoring the original coefficients yields

    N^{r-1} g_i /((r-1)! product_{j!=i}|u_j|)
       * sum_{J subset remaining} (-1)^|J|
           (b/N-u_i x/N + d_{-i} - sum_{j in J}|u_j|)_+^{r-1}
       + O(N^{r-2}).

Here d_{-i}=sum_{j!=i,u_j<0}|u_j| and positive part means max(y,0). The bracket with its prefactor excluding g_i is exactly the continuous density f_i at b/N-u_i x/N: it follows by integrating the volume of a box cut by a positive weighted-sum inequality via inclusion-exclusion and differentiating the resulting degree-r positive-part formula. If (9) fails the count is zero, giving the indicated multiplier.

To impose distinctness, exclude any remaining coordinate equal to x or any two remaining coordinates equal. Fixing another coordinate to x leaves r-1 nonzero coefficients and at most O(N^{r-2}) solutions by a pivot count. Equating two remaining coordinates leaves r-1 variables; the merged coefficient may vanish, but there is still a nonzero coefficient unless r=2 and those two coefficients cancel. In the nonzero case the pivot count is again O(N^{r-2}). In the exceptional r=2 cancellation case the remaining equation after merging is 0=b-u_i x. This holds for at most one x for that i, since u_i is nonzero; at that x the bound O(N^{r-1}) suffices. There are finitely many pairs to exclude, proving (10) with the stated exceptions.

Now two distinct expression labels share at most h sites. The sum_x binom(d_N(x),2) counts each overlapping pair once per shared site. Pairs sharing at least two sites number O(N^{2h-4}) by the rank-2 count of the main manuscript. Hence

    B_2 = (1/2) sum_x d_N(x)^2 + O(N^{2h-4}+M),

where B_2 counts precisely the two-label loose trees, i.e. intersections of one site. Since M=O(N^{h-1}) and h>=3, both errors are o(N^{2h-3}). The exceptional x in (10) contribute O(N^{2h-4}) to the sum of squares. On other sites, inserting (10) and the uniform degree bound O(N^{h-2}) gives

    B_2/N^{2h-3}
      = (1/(2 R_N^2)) (1/N) sum_{x=0}^N
            (sum_i g_i 1_{g_i | b-u_i x}
                         f_i(b/N-u_i x/N))^2 + o(1).

The gcds g_i are pairwise coprime: any common divisor of g_i and g_j divides all original coefficients, whose gcd is 1. Also gcd(u_i,g_i)=1. Thus (9) specifies exactly one residue class modulo g_i. In the squared expansion the indicator for a single i has density 1/g_i on the integer sites; simultaneous indicators for distinct i,j have density 1/(g_i g_j) by the Chinese remainder theorem. Weighted Riemann sums over any one of these residue classes converge to the corresponding fraction of the full integral, uniformly over the finitely many possible residues. The continuous functions f_i(b/N-u_i x/N) converge uniformly on [0,1] to f_i(theta-u_i x/N), since f_i is continuous on a compact support and b/N->theta. Consequently the diagonal squared coefficients average to g_i and cross coefficients average to one, giving exactly (7). No residue-class subsequence is needed.

For theta strictly inside the feasible evaluation interval, K=Theta(N); the lower bound B_2=Omega(N^{2h-3}) in §3 implies beta_L(theta;R)>0 for each attainable redundancy choice. Equivalently a nonzero positive density slice makes the integrand positive on a set of positive measure. At p~c N^{-alpha_2}, lambda~B_2 p^{2h-1}, delta=o(1), and the main TV theorem gives the claimed formula.

As a check, for L=x_1+x_2+x_3 and theta=3/2, R=6, g_i=1, f_i(y)=1-|y-1| on [0,2]. Thus beta=(1/8) integral_0^1 (1-|x-1/2|)^2 dx = 7/96. The critical TV is 1-exp(-(7/96)c^5). This example is not needed for the general theorem.

## 6. Scope and status

Together with the exact pair-clump TV law, this identifies the complete intermediate hierarchy of finite component scales and their marked limiting laws in the same representation process posed in the source. It also gives concentration and a global forest description even for non-polynomial approaches to the local threshold. It does not assert simultaneous independent approximation of all growing clump populations in TV; the exact critical laws, the full TV crossover to the original Poisson process, and the component-size hierarchy are the proven statements. The source's broad question does not specify a stronger universal topology or approximation metric beyond its initial TV comparison. Independent mathematical reviews and source-priority assessment are still needed.

Imported results: Jeong–Miller Lemma 2.2(i) for the basic label lower bound, and their stated point-process Stein–Chen theorem (classical). Everything else is proved here or in the main manuscript. Exact diagnostics in sims/point_process_clumps12.py verify small incidence-tree ranks, shortest-cycle structures, binary paths, gcd residue averages and finite critical-profile calculations. Tests support the combinatorial identities; they do not replace the analytic proof.

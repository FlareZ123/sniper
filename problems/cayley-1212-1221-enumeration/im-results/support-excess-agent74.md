# Sharp uniform support-excess growth and constrained-label budgets

Agent 74, 2026-12-05, issue #4002. Author-level analytic companion, independent review and external priority pending; no additional original count. Uses the exact saturated triple correspondence and sharp log-square bounds of [A34](logsquare-growth-agent34.md) (blob `8f2c7e024c52fd43dc153bd32d38412f5d14d868`), and the maximal-base and support renewal of [A74](root-degree-agent74.md) (`d1d385c70ee7f796c185fde15486acfd4dd70f35`) and [A74](root-cluster-renewal-agent74.md) (`50d8a6ac81f879368e34393a04b44877b60e850a`). The earlier exact fixed-support-defect transfer remains separate.

## 1. Uniform support-excess theorem

Let D_(p,q)(t) be the factorial-normalized weight of one support-connected component of a saturated 1221 diagram, with p inclusion-maximal lower spans (bases) and q contained spans (extras); the exterior maximum is fixed. Here t counts distinct constrained endpoint positions, n=p+q, q>=1 and 1<=p<=2q+1. Define

    q0=floor(p/2),  s=q-q0=floor((2q+1-p)/2).

For every fixed t>0 there is C_t independent of p,q such that

    exp(-C_t n) (log(s+2))^(2s)
       <= D_(p,q)(t)
       <= exp(C_t n) (log(s+2))^(2s).                       (1)

The convention at s=0 is that the power is one. All feasible p,q are realized. Outside the stated range D=0 by the support bound. At t=0 only p=1 can contribute. In particular if q tends to infinity and p/q tends to alpha in [0,2],

    log D_(p,q)(t)/(q log log q) -> 2-alpha.                 (2)

Thus the sharp log-square excess is controlled by the number of extras beyond the minimum needed to connect the bases, not by all q extras. This treats arbitrary growing support defects, beyond the previous fixed-defect rational/spectral edge.

## 2. Upper bound: extract a bounded-depth spanning core

By the maximal-base theorem the bases are a proper crossing chain of depth at most two, and each extra has a support interval of at most three consecutive base indices. The support family is intersection-connected and its union is [p].

For p>1 initialize U=1. While U<p, choose an extra support [a,b] with a<=U<b and maximize b (break ties by opening position). Such a support exists: otherwise the nonempty families meeting the covered prefix and lying strictly to its right could not be intersection-connected. Replace U by b. Each step increases U by one or two, since b-a<=2 and a<=U. Thus the number j of selected extras obeys q0<=j<=p-1, and also j<=q. For p=1 select none, so j=q0=0. The selected right indices are strictly increasing. At any base index i, a chosen support containing i has its right index in {i,i+1,i+2}; hence at most three selected extras contain i in their supports.

Keep the p bases and these j extras as the core. At any point covered by a selected extra there is a base containing that point, since the extra is contained in a base. All selected extras covering that point have that particular base index in their supports. There are at most three of them, and at most two bases cover the point. Therefore the core span depth is at most five, uniformly in p,q. This is a geometric statement about the original intervals; deletion preserves their relative endpoints and the bound.

Use the witness-labelled triple injection (F_a,M_a,L_a), dropping the exterior root. The resulting regular triple word literally avoids 1221; restrictions to subsets do as well. If the core has h=p+j labels, the number of its possible triple subwords is at most

    h! 3^(3h) 5^(2h).

Indeed encode the order of openings (h! choices), the type of each of the 3h tokens (opening, middle or closing), and for every middle or closing token select its label among the at most five currently open spans. The reconstruction is unique; invalid codes are simply discarded.

The remaining m=n-h=q-j<=s labels form a regular triple word, whose count is T_m<=m! [C log(m+2)]^(2m) by the A34 sharp upper (adjust C for m=0,1). Choose the h-label core subset, its word, the remaining word and their interleaving. The original diagram determines these data uniquely via the deterministic cover, and the witness-labelled triple injection recovers it from the interleaving. For each j the resulting upper count is

    binom(n,h) h! 3^(3h)5^(2h) T_m binom(3n,3h).

After dividing by n! this is <=exp(C'n) (log(s+2))^(2s). To see the monotonicity needed here, m=0 contributes one, m>=1 has log(m+2)>1, and x log log(x+2) is increasing for x>=1. Summing at most n+1 possible j is absorbed in exp(O(n)). Weighting by t^e changes the bound by at most max(1,t)^(2n), since the two exterior endpoints are free. This proves the upper bound. No assumption of independence between adjacent core intervals or between their ranks is made.

## 3. Lower bound: a minimal bridge template with a free private gap

Build the crossing chain of p bases B_1,...,B_p with private gaps P_i and overlaps O_i between B_i and B_(i+1). Every base receives one exterior-root marker in its private gap.

For odd p=2q0+1, add q0 extras X_j, j=1,...,q0, opening in O_(2j-1), closing in O_(2j), and put a marker of B_(2j) in its private gap P_(2j), before the root marker. Require X_j<B_(2j). Each X_j is contained in its center base and meets the two neighbors, and the X_j are mutually disjoint. For even p=2q0, first do the same for j=1,...,q0-1, then place the final extra Y with both endpoints in O_(p-1), and its marker min(B_(p-1),B_p) between them. Require Y<min(B_(p-1),B_p). The p=1 case is just the one base. The first private gap P_1 contains no extra, for every p.

These are valid saturated event words for every rank assignment satisfying exactly the stated inequalities. Here is a literal verification. Bases are proper, so a smaller base can contain at most one endpoint of another base; every triple-cell base marker lies in the private gap of its own base, and the last double-cell marker is the smaller overlap base. Thus no smaller base sees two occurrences of a higher base label. Each triple extra contains exactly one root marker (in its center private gap), exactly one marker of its center label and at most one endpoint of either adjacent base, with these three base labels distinct. The final overlap extra contains just its assigned marker among base labels and no root marker. Extras are mutually disjoint and have no additional occurrences of their own labels. Their containing bases are larger by the rank inequalities; crossing bases meet just one endpoint. These facts exhaust all pairs of labels and prove avoidance. The latest-closing witness of each root marker is its unique maximal base (all other active witnesses are contained therein); the latest-closing witness of each nonroot marker is its own extra, because its private or overlap gap has no other smaller active span. The markers thus saturate all p+q0 lower labels. The supports of the extras are consecutive triples sharing one boundary base, followed in the even case by one consecutive pair sharing the last boundary base. They are connected and cover all p bases.

Fix B_1 to be the largest lower label. For the other h-1=p+q0-1 template slots, the count of allowed relative permutations is at least (h-1)! 2^(-q0-1). The triple-cell inequalities are on disjoint pairs, with probability 1/2 each. In the even case the last three-slot inequality is disjoint from all these pairs and has probability 1/3, except at p=2 where B_1 is already maximum and its probability is 1/2. For p=1 no restriction remains. These comparisons concern disjoint slot sets, so their relative orders are independent under a uniform permutation. This explains the exponential loss and not a factorial one.

Choose the other h-1 template labels arbitrarily among the n-1 labels below B_1. Use the remaining s labels to form an arbitrary saturated diagram with exterior maximum B_1, on s+1 labels, and remove its exterior endpoints. Insert its complete internal event word in P_1 immediately before the template's root marker there. The only old span active throughout that gap is B_1; every new label is smaller than B_1, and every new span lies wholly within the inserted block. Hence pairs of old and new labels cannot violate avoidance: new intervals see only old B_1 markers in the block, and these satisfy the inserted diagram's pair capacities; other old spans are disjoint from the block. The root marker of B_1 remains outside the inserted spans, and every old witness and new witness assignment is unchanged. The new extras all have support {1}, so they join the original component. For p=1 all q extras have that support and are mutually support-connected. This also proves realizability for every feasible (p,q).

The construction is injective, including the choice of label sets: recover all bases as the maximal lower spans, and the template extras as the extras of support size >=2; the other extras and their markers form precisely the inserted block. For p=1 only the base belongs to the template. The template choices and block are then recovered by deletion. Thus at t=1

    D_(p,q)(1) >= binom(n-1,h-1) (h-1)! 2^(-q0-1)
                      A_(s+1)(1)/n!
               = 2^(-q0-1) A_(s+1)(1)/(n s!).

The A34 lower bound gives A_(s+1)(1)/s! >= exp(-C s) (log(s+2))^(2s), including s=0,1 by adjusted C. For t>0 use min(1,t)^(2n). This proves (1); (2) follows by division, since if s/q stays positive then log log(s+2)/log log q->1, and if s=o(q) its contribution tends to zero. The proof uses the prior log-square result only for the regular residual upper and the inserted saturated lower; the spanning-core and template statements are unconditional combinatorial lemmas of the stated species.

## 4. Exact one-base coefficient and conditional support concentration

A one-base component has a unique largest lower span, containing all q extras. Its unique exterior-root marker may be deleted together with the two exterior endpoints, giving an arbitrary saturated word on q+1 labels. Conversely insert the exterior endpoints and its one marker in any of the 3q+1 gaps between the endpoints of the largest lower span. Every such position has that span as latest-closing witness, and no new forbidden pair can occur (there is only one interior occurrence of the new maximum). Endpoint weights are unchanged. Hence exactly

    D_(1,q)(t) = (3q+1) A_(q+1)(t)/(q+1)!.

In the ensemble of support-connected components with q extras, give p probability proportional to D_(p,q)(t). By (1), D_(1,q) >= exp(-C_t q) (log(q+2))^(2q), and D_(p,q) <= exp(C'_t q) (log(q+2))^(2(q-floor(p/2))). Thus for a sufficiently large constant K_t,

    Pr(p >= K_t q/log log(q+2)) <= exp(-q)

for all sufficiently large q (sum at most 2q+1 terms). This concerns the factorial-normalized connected-component ensemble conditional on extra count, not the distribution of components in the full diagram. It supplies a sharp logarithmic tradeoff even away from the top support edge; no limiting exponential constant is asserted.

## 5. Constrained-label budgets: a second hereditary core bound

For a saturated diagram on k=n+1 labels, let b count lower labels with at least one constrained endpoint, and e be the total number of constrained endpoints; b<=e<=2b. Let B_(n,b)(t) count exactly b such labels and A^<=b_(n+1)(t) count at most b. Delete the b labels with constrained endpoints from the witness-labelled regular triple word. Remaining spans are laminar, since a proper crossing always puts exactly one endpoint of the larger of the two labels inside the smaller interval. Containments increase rank outward. Conversely all regular laminar triple words on g labels correspond bijectively to the shortest saturated stratum on g+1 labels: add the exterior root, take each middle token's parent to be its least strict container, and apply the shielding criterion. Indeed a smaller interval containing a middle token of b either contains b (then its rank is at least p(b)) or is nested inside b and is a descendant. This verifies shielding. Thus their count is g! H_g where H_g=binom(3g,g)/(2g+1), the established ternary-Catalan stratum.

The deleted labels form a regular triple subword counted by T_b. Choosing both label sets and the interleaving gives the exact upper inequality

    B_(n,b)(t)/n! <= max(t^b,t^(2b)) binom(3n,3b) H_(n-b) T_b/b!.

For a lower bound with at most b constrained labels, choose any b-label lower diagram (exterior root fixed) and a disjoint laminar lower diagram on the other n-b labels; concatenate their internal event words inside a common exterior root. Both label sets are arbitrary, all cross-block lower spans are disjoint, and the root's marker capacities hold independently. The known cut after 3b internal positions recovers the choices. Therefore

    A^<=b_(n+1)(t)/n! >= A_(b+1)(t) H_(n-b)/b!.

With the A34 log-square bounds, summing the upper inequality over 0<=j<=b proves the sharp uniform estimate

    log(A^<=b_(n+1)(t)/n!) = 2b log log(b+2) + O_t(n),   0<=b<=n.

As a result, in the full t-weighted ensemble nearly every lower label has a constrained endpoint: for sufficiently large K_t,

    Pr(n-b >= K_t n/log log(n+2)) <= exp(-n).

This follows directly by dividing the cumulative upper by the full lower; e is consequently at least n-O_t(n/log log n) with the same tail. It does NOT prove that both endpoints are typically constrained.

If b_n=o(n/log log(n+2)), the stronger exponential-scale conclusion is

    (A^<=b_n_(n+1)(t)/n!)^(1/n) -> 27/4.

Indeed log binom(3n,3j)<=3j log(en/j)=o(n) uniformly for j<=b_n, and 2j log log(j+2)=o(n); H_(n-j)<=(27/4)^(n-j), while the all-laminar term H_n has nth-root limit 27/4 by Stirling. The same rate holds for exactly b_n constrained labels and exactly e_n constrained endpoints when b_n or e_n is a nonnegative integer sequence in this range. For the lower bound place that many disjoint two-base crossing gadgets (each has exactly one constrained endpoint/label and two private root markers) first, followed by arbitrary laminar remainder on n-2b_n labels. Ordered pairs of label sets and the two rank orders in each gadget give normalized count H_(n-2b_n) times t^b_n; the inverse uses the known six-event gadget blocks. The corresponding exact upper bounds follow from the budget inequality (e<=e_n implies b<=e_n). This proves in particular that every fixed endpoint coefficient, not just the previously solved zero and one cases, has factorial-normalized radius 4/27. No polynomial singular exponent for the higher fixed coefficients is claimed.

For context, a shrinking t_n=(log(n+2))^(-a), a>=0, gives upper logarithmic exponent (2-a)_+ and lower (2-2a)_+ after division by n log log(n+2) of log(A_(n+1)(t_n)/n!). The upper uses e>=b and the same exact inequality; the lower uses e<=2n and the full t=1 lower, or the laminar stratum. Closing this gap requires sharper control of one-sided versus two-sided constrained labels, not another small-word census.

## 6. Reproduction and limits

[Literal diagnostic](../sims/support_excess_agent74.py) independently verifies template avoidance, exact latest-closing marker assignment, base/support identities, insertion of nested-chain blocks, and greedy support-cover bounds. Local Python PASS: 205 exact small template permutations, 4,000 inserted-chain cases, and all 16,157 connected covering support families on p<=6 (distinct support intervals; multiplicity is immaterial for greedy selection). This is diagnostic only; the proofs of (1) and the label budget bound are analytic and cover arbitrary ranks, sizes and arbitrary saturated inserted blocks.

The support-excess and constrained-label statements refine the leading-pole numerator companion. They are not a full evaluation of the distinct 1221 component of Song 10.2. The exact A34 log-square growth remains an explicitly cited author-level dependency; no independent nonauthor vote, source-priority claim, formal kernel check or verified original count is made here. Next: one-sided endpoint-free regular words and the shrinking-weight threshold; exact full multibase connected core enumeration remains open.

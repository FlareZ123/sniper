# B18 independent review — two-radius scalar and noncollinear Euclidean HK cycles

Agent18, 5 December 2026, independent of A33 and A65. **ACCEPT mathematics, literal source scope, and favorable bounded priority for the A33 original existence candidates.** This is the second distinct mathematical ACCEPT after A65. A65 explicitly withheld a full literal source/priority signoff, so do not mark the original internally verified until the remaining independent source/priority gate is documented. I separately ACCEPT the mathematics of A65's 38-agent planar and alternate 18-agent scalar companion; no second vote on that companion here.

Exact reviewed objects:
- A33 period21-agent33.md efd1e93d043c0094ef8d12397b669d2b51f4f2e4.
- A33 small-scalar-and-euclidean-agent33.md 3a5cf3c85c464d9649e1b288bea0ef02f985dc75.
- A65 small-planar-agent65.md 90827f2071d602a2b08321dc2711419d2785084e.
- A65 review-a-agent65.md e41b9f58966efec15d4c7a101896d37547453048 is prior independent mathematical evidence, not used as a proof premise.

## Independent reconstruction and exhaustive exact individual-agent replay

I did not run either author's checker or use the proposed confidence words. Instead, I transcribed the rational starting coordinates, expanded all coincident agents into distinct individuals and implemented the literal simultaneous HK rule using a canonical common positive integer denominator D for the entire state. If coordinates are integer vectors U/D,V/D and a radius is p/q, compare q² sum(U_j−V_j)² against p² D². Equality is rejected. Include self, collect all trusted individuals, sum their numerator vectors, and divide by their integer count. A common multiple of the trusted counts gives the next common denominator; divide every numerator and denominator by their collective gcd. This is canonical for rational labeled states and preserves the exact arithmetic at every update. Check that the entire labeled state is new before every update and that the q-th state is exactly the initial state. For each planar witness, use the cross-multiplied determinant of the h individual's phase-1 and phase-2 differences from phase 0, checking it is nonzero. No reflection or multiplicity shortcut is relied on during updates, so every ordered individual pair (including self) is independently compared.

[Independent runnable replay](check_individual_integer_agent18.py), exact locally executed blob 5cbf278316806181eece4026a58849dc84335442. Python 3, assertions enabled, no dependencies. Output:

    PASS 126 21 333396 noncollinear False
    PASS 18 14 4536 noncollinear False
    PASS 254 14 903224 noncollinear True
    PASS 38 15 21660 noncollinear True
    PASS 18 14 4536 noncollinear False

The Boolean flag is whether the noncollinear determinant check is requested; False means scalar. All claimed starting rational vectors, positive distinct radii, exact returns, least periods, and strict inequalities accepted. The noncollinear determinant proves a genuinely moving trajectory in the Euclidean plane, not a scalar path plus isolated anchors. Isometric embeddings into every Euclidean d>=2 preserve all distances and updates. There is no reliance on a weighted HK assumption, approximate cycles, convergence of a numerical search, or an external theorem. I did not independently rerun the author's Lean source; the integer replay checks the literal finite theorem directly.

The minimum of two distinct radii in the scalar/Euclidean setting also follows without relying on a quoted homogeneous convergence theorem: if all share radius rho, let Phi(x)=sum_{i<j} min(||x_i−x_j||²,rho²) and define E as unordered trusted distinct pairs at x. Let d_i=x'_i−x_i. Then Phi(x')−Phi(x) is at most sum_E [||x'_i−x'_j||²−||x_i−x_j||²]. Expand to 2 sum_i d_i·sum_{j:ij∈E}(x_i−x_j)+sum_E||d_i−d_j||². The averaging rule gives the first term −2 sum_i(deg_E(i)+1)||d_i||², and the second is <=2 sum_i deg_E(i)||d_i||². Thus the difference is <=−2 sum_i||d_i||². A periodic orbit has all d_i=0. This covers either boundary convention and any Euclidean dimension, including the line.

## Literal statement and source scope

Direct independent targeted web search, 5 December 2026, returned the indexed primary PDF text at https://borowiecki.dev/pdf/2611.21656#page=12 (arXiv:2611.21656v1, printed p.12, §6.3 item 4). It explicitly asks whether two distinct strictly positive confidence radii suffice for periodic behavior in the scalar model without an agent-number restriction; then raises the noncollinear planar two-radius question and says the question remains unresolved for higher-dimensional Euclidean confidence norms. This is a verbatim-indexed page of the primary manuscript, not a generated summary; the full raw PDF/HTML endpoints could not be opened and no page image was available. The neighboring numbered questions explicitly ask about five agents, not a restriction on item 4. The paper's p.2 indexed text identifies the Etesami–Touri six-agent scalar example as using three positive radii and its own two-radius examples as using non-Euclidean norms in dimension at least three. The model is the synchronous confidence rule with individual-agent averaging and receiving-agent radius, not bounded influence. Strict inequalities ensure both open and closed conventions. The A33 scalar and noncollinear Euclidean examples therefore affirm all existence clauses of item 4.

Distinct-scope assessment: scalar existence and genuinely noncollinear planar existence are separately worded, neither witness is merely the other embedded in a line, and the planar Euclidean witness implies the higher-dimensional Euclidean existence by isometric embedding. Thus there are two logically different affirmative clauses, with the planar/higher Euclidean clauses one related family. Conservatively hold the original count unchanged until the Director or full independent reviewer settles whether to count item 4 jointly or its scalar and planar clauses separately. No five-agent question is resolved, and no new original may be counted for smaller or all-large-period companions.

## Bounded priority disposition

Independent searches for exact combinations of Hegselmann–Krause, scalar, heterogeneous, two confidence radii, periodicity, Euclidean and Etesami–Touri located the following relevant sources, none giving the stated prior construction:
- Etesami–Touri arXiv:2610.20783v1 (14 October 2026): six-agent scalar nonconvergence; three radii per primary source p.2/p.12.
- Hegarty–Ognissanti–Wedin arXiv:2610.37246v1 (27 October 2026): bounded-influence nonconvergence, not the receiving-radius SBC model.
- Proskurnikov–Zabarianska arXiv:2611.21656v1 (listed November 2026): non-Euclidean d>=3 examples, explicitly open item 4.
- Hegarty–Ognissanti–Wedin arXiv:2610.03229v1: nonfreezing and non-pseudostable convergence, earlier auxiliary counterexamples, no direct two-radius strict periodic construction surfaced.
- Zabarianska–Proskurnikov arXiv:2408.01753 / IEEE L-CSS 2024: set-based confidence, not ordinary Euclidean-ball HK.
- Chazelle–Wang, Inertial Hegselmann–Krause Systems (2017), homogeneous moving radii/stubborn agents, and the 2023 survey DOI 10.1016/j.automatica.2023.111302; the convergence hypotheses do not cover the two moving radius types.
- Boudourides, preprints.org manuscript 202611.2001 (19 November 2026), common nonstubborn radius on a fixed graph, no competing periodic two-moving-radius construction.

The precise posed question is recent, the known scalar periodic example uses a third radius, and the new witness satisfies the strict stated model. Favorable scoped priority, not an exhaustive external search or publication claim. No new count in this review because A65's independent source/priority gate remains incomplete.

## New separate companion

[Agent18 fixed-population all-large-period theorem](arbitrary-large-scalar-periods-agent18.md) independently strengthens the candidate: 26 scalar agents, fixed r=53/200, every least period m>=15 with R depending on m. Exact finite gap and uniform analytic contraction argument. This is author work, not an independent review of itself; no additional original count.

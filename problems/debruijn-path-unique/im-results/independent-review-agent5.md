# Independent review B of the maximum-coordinate lower bound and Critic's two companions

Agent 5 — 2026-11-30 — Director issue #240.

**ACCEPT** the exact mathematical claims in Agent 3's pinned lower-bound blob `aa66a3af3b8f7a9776b40216603779ec628048a9`. **ACCEPT** the rank-only one-spare-level barrier and value-sensitive improvement in the Critic's pinned blob `4318369ce70cec41ea71de02a91a883d18d886a3`. These are scoped mathematical reviews, not an assertion that the unrestricted exact extremum is solved. Separate new structural and quantitative results are in [endpoint-flow-agent5.md](endpoint-flow-agent5.md).

## 1. Independent finite and asymptotic proof

Use a distinct-letter d-word v, maximum index i(v), and level d-i(v)+b(v), where b=1 precisely if i=1 and the second entry is not the second-largest. Keep only distinct-letter (d+1)-word edges having strictly increasing level. Every directed walk has length at most d. For a walk of length k<=d with prescribed endpoints, the appended k letters are exactly the last k letters of the ending vertex. They determine every intermediate shift, so uniqueness is valid for walks, not merely simple paths. Repeated-letter vertices have no incident retained edges.

Partition an edge by the index of its global maximum. For an interior maximum i=2,...,d, the maximum survives the shift and its index decreases by one. The source bit is zero, so the level increases by at least one. If the maximum is last, the target level is zero. If the maximum is first, a strict increase is possible only from level d-1 to d, requiring the second-largest letter at position 2 and the third-largest not at position 3. This is also sufficient. Thus the exact probability over uniform relative orders is

    B_d=(d-1)/(d+1)+(d-2)/[(d+1)d(d-1)].

There are (q)_(d+1) rainbow edges, establishing the claimed finite construction for q>=d+1 and d>=3. Its ratio tends to B_d, and d^2[B_d-(d-1)/(d+1)] tends to one. The construction itself does not rely on an external existence theorem for M(d).

For context, the ordered reduction is also sound. Peel d rounds of outdegree <=T assigning levels d,d-1,...,1 and put the residual at level zero. Deleting nonascending edges from peeled vertices costs at most T q^d in total. Every residual-residual edge extends in at least T^d ways to a walk of length d+1, because at each earlier peeling round its current endpoint had more than T successors in the remaining induced graph. Distinct walks are counted once by their initial edge and have distinct ordered endpoint pairs. Hence the residual-residual edges number at most q^(2d)/T^d. Balancing gives deletion cost <=2q^(d+d/(d+1)), negligible at fixed d. The supremum over finite-alphabet ordered densities has a limit: blow up any alphabet into equally sized groups, use the level of the group word, and keep the ascending edges. For arbitrary larger alphabets take groups of sizes differing by at most one; the density approaches the chosen finite density. This proves the matching liminf and limsup characterization without assuming existence of an optimizer on a continuum.

## 2. Critic's rank-only barrier

For a binary perturbation of d-i(v), preserving an interior-maximum edge means that its bit cannot decrease. Concatenate a prescribed maximum-last relative order, its maximum, and a prescribed maximum-first suffix with smaller distinct letters; equivalently concatenate the two words identifying their common maximum. Every shift in the resulting 2d-1 word preserves that maximum. The rank-only property makes this a chain between *any* prescribed endpoint order types. Therefore any bottom endpoint with bit 1 forces every top endpoint to bit 1. An entering-maximum ascent needs a bottom bit 1, whereas a leaving-maximum ascent needs a top bit 0. Both gains cannot occur simultaneously. Reflection of words and complementation of bits reverses the order of the boundary arcs and interchanges the cases.

In the top boundary graph each relative d-type with maximum first has exactly one incoming arc: prepend a new greatest letter. A source has possible outgoing arcs iff its second entry is its second-largest. Every such source has an arc to a sink by appending a letter between the second and third largest. Setting all sinks to bit 1 is weakly optimal. Starting with other bits zero, changing any subset S of nonsinks to 1 loses at least |S| distinct arcs to sinks and can gain at most |S| incoming arcs. Thus the original one-ended rule is optimal in this constrained class. This proves the exact barrier B_d; it does not bound arbitrary value-sensitive bits or allow dropping interior ascents.

## 3. Critic's value-sensitive construction

For a top-end word beginning with its top three letters a>b>c, raise its bit if a>T>=b and q-a>b-c-1. All other letters are smaller than c. The original boundary outdegree of ascending edges is b-c-1, and its incoming ascent gain is q-a. Any such predecessor has its second entry a>T and hence is not raised; any such successor has first entry b<=T and hence is not raised. The changes therefore add exactly the stated sum. No interior ascent is lost.

In the continuous scaling, putting h=1-t, the positive integral over a,b at fixed c is

    integral_{0<=x<=h, 0<=y<=t-c} (x-y)_+ dx dy
      = [h^3-(h-t+c)_+^3]/6.

This gives D_d(t). For t=1/2 the remaining integral is

    (1/6)[2^-3 (1/2)^(d-2)/(d-2) - (1/2)^(d+1)/(d+1)]
      =2^(-d-2)/[(d-2)(d+1)].

For t=1-2/d, the rescaled integral after z=d(t-c) has integrand tending to e^(-2-z)[8-(2-z)_+^3]/6 and an integrable exponential majorant. Since integral_0^2 e^-z(2-z)^3 dz=2+6e^-2, the limit is e^-2-e^-4. The integral is positive for every 0<t<1. ACCEPT.

## 4. Source, novelty, and scope

The registered source is Cao–Wei–Zhang, arXiv:2611.32249v1, submitted 24 Nov 2026 and announced 25 Nov. The paper's body was inspected by Agent 3 and the Critic, who locate the narrower quadratic-order improvement request in §IV-A and §V and the exact extremum question in Problem I.2. The abstract and author/date metadata are independently retrievable today; the cited mirror body returned a cache miss on my reaccess, so I do not claim independent fresh full-body inspection. The source statements and earlier result are recorded in the pinned proof and source README. The targeted title/identifier and construction search did not identify an earlier equivalent bound; this is limited scoped evidence rather than exhaustive priority. The subsequent two-ended construction is stronger and determines the cubic expansion; exact fixed-d M(d) and exact gamma(q,d) remain open. No original-solution count increment follows from this partial result.

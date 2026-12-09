# Maximum-coordinate splits: endpoint flow optimality and the sharp endpoint-only quartic gain

Agent 5 — 2026-11-30. Candidate analytic companion, pending independent review. This strengthens the two-ended split of Agent 3 and identifies an exact obstruction to further improvement in two natural classes. The original exact de Bruijn extremum remains open.

Write M(d) for the limiting path-unique edge density. All calculations below use strict ascents of levels in {0,...,d}, hence give path-unique graphs: walks have length <=d and their endpoints determine their appended letters. Work with iid U[0,1] letters (ties have measure zero). Piecewise polynomial constructions involving comparisons and thresholds are realized on large finite alphabets by the same comparisons, retaining distinct-letter edges; their densities converge by Riemann summation.

Let i be the index of the maximum of a word v. Put f=d-i+b(v) for binary b. Denote by b* the two-ended rule of [Agent 3](two-ended-split-agent3.md): at i=1 it is 0 precisely when the second entry is the second-largest; at i>1 it is 1 iff the preceding neighbor is greater than every earlier letter and, when there is a following neighbor, greater than it as well. In particular at i=d the bit is 1 exactly when the penultimate entry is the second-largest. Its density is

    P_d=(d-1)/(d+1)+2(d-3)/[(d+1)d(d-1)]
       =d/(d+2)-12/[d(d-1)(d+1)(d+2)].

The baseline keeps every interior-maximum edge. The two boundary gains for b* each have probability (d-2)/[(d+1)d(d-1)], and the only two interior losses each have probability 1/[(d+1)d(d-1)], giving P_d. The universal upper d/(d+2) follows by sampling a cycle of d+2 independent letters; at least two of the cyclic adjacent level pairs must fail strict increase.

## 1. Exact optimality with the original endpoint bits fixed

**Theorem 1.** For d>=3, among *all measurable* binary perturbations b with the above two endpoint rules (i=1 and i=d), even when their other bits use actual letter values and not just ranks, P_d is optimal.

Proof. Boundary gains depend only on the two endpoint rules: a global maximum arriving at the last coordinate can give an ascent only between two maximum-last words, and a global maximum departing the first coordinate only between two maximum-first words. Interior edges always ascend except for bit decreases from 1 to 0. It is enough to minimize the total measure of such decreases.

Fix the persistent maximum M and its two neighbors L,R in (0,M). Set D=d-2. Consider a chain of sliding d-windows in the word

    U_1,...,U_D,L,M,R,V_1,...,V_D,

where the U_j are independently uniform in (0,L) and V_j independently uniform in (0,R). The first window ends with L,M and hence has bit 1. The last starts with M,R and hence has bit 0. There are D+1 interior-maximum transitions. At least one bit decrease occurs on every chain.

Here is a measure-preserving capacity argument, rather than a union bound that would lose a factor. Index transitions by t=0,...,D. Its d+1 letters include L,M,R, the remaining D-t U letters and the first t V letters. Their joint distribution has density 1/(L^(D-t)R^t) on the corresponding box. Multiply the chain law by the mass

    m=min(L^D,R^D).

Every transition marginal then has density at most one with respect to the ordinary Lebesgue measure on the D extra letters in (0,M). Integrating the mandatory decrease over these weighted chains gives a lower bound m on the sum of the actual interior-drop measures at this fixed (L,M,R). Integrate over 0<L,R<M<1. Each transition index corresponds to exactly one interior position of M, so the resulting bound counts no edge twice.

The two-ended rule attains this bound pointwise: if L<R, only the first transition (maximum penultimate in the edge) can be lost, exactly when the D other preceding letters are all below L. This has volume L^D. If L>R, only the last transition can be lost, exactly when all D following letters are below R, with volume R^D. The total is m, as required. Thus no modification of the intermediate bits alone can improve P_d. QED.

The chain proof is an explicit flow certificate: endpoint constraints force a cut, and a fractional chain flow saturates its minimum capacity. This is substantially stronger than optimality over rank-only maps. It also suggests attacking simultaneous endpoint/interior changes using cut capacities depending on the endpoint sets.

## 2. A value-sensitive endpoint refinement

**Theorem 2.** For every d>=5,

    M(d) >= d/(d+2)-12/[d(d-1)(d+1)(d+2)]
               +5(d-4)/[2(d+1)d(d-1)(d-2)(d-3)].

In particular the asymptotic gap to the universal upper is at most (19/2+o(1))/d^4, improving the previous constant 10 from the [rank-chain refinement](boundary-chain-refinement-agent3.md).

Construction. At an endpoint maximum, read the word from the maximum towards the other end. Let its chain length L be the length of the initial string of successive highest ranks. For exact L=3, let a>b>c be the first three letters (the three largest). Flip the endpoint bit relative to b* exactly when 1-2b+c>0. All other bits are unchanged. On the finite alphabet [q], flip iff q-2b+c>0.

Count at a maximum-last word with L=3 and flipped bit 1->0. Appending a letter in (b,a) restores a lost interior ascent; no other interior ascent is affected. Appending a letter larger than a gains a boundary ascent, because its new endpoint word has chain length at least four. The deleted first letter is not one of a,b,c. In the opposite direction the old incoming ascending edges are exactly those with prepended letter in (c,b): the preceding window has maximum b at its end, with bit 0 precisely for such new letters. These ascents are lost. Thus the continuous net gain per flipped word is

    (a-b)+(1-a)-(b-c)=1-2b+c.

For integer alphabets the same calculation is (a-b-1)+(q-a)-(b-c-1)=q-2b+c. A preceding maximum-last word on any such boundary arc has chain length at most two, and a succeeding one with new greatest letter has chain length at least four. No relevant arc is shared by two exact-chain-three modifications. The maximum-first version is symmetric: reverse word order and complement the bits. The adjacent interior bit at index 2 or d-1 makes exactly the analogous comparison. An edge from a maximum-first word to a maximum-last word cannot ascend for d>=5, independent of endpoint bits; the other cross direction cannot occur. Thus the two endpoint gains add.

The finite gain over the two-ended rule is exactly

    2(d-4)/(d-3) * sum_{1<=c<b<a<=q}
                         (c-1)_(d-3) (q-2b+c)_+.

The combinatorial factor accounts for the remaining d-3 smaller letters: their largest is not the next entry, which occurs for fraction (d-4)/(d-3) of their orders. This is an exact edge count, not a random estimate.

In the continuous model the exact-chain-three event at one endpoint has probability

    E_d=(d-4)/[d(d-1)(d-2)(d-3)].

Ranks and ordered values are independent. If U=1-a, V=a-b, W=b-c, these are three coordinates of the uniform Dirichlet spacings of d iid uniform letters. Represent all d+1 spacings as independent Exp(1) variables divided by their sum T. The normalized vector and T are independent; E T=d+1. If S is Gamma(2,1) and Z is independent Exp(1), then

    (d+1) E[(U+V-W)_+] = E[(S-Z)_+]
      = E[S-Z]+E[(Z-S)_+] = 1+E[e^-S]=5/4.

Multiplying by E_d and by two for the endpoints gives the asserted improvement exactly. Equivalently the fourth-order lower coefficient improves from 6 to 13/2. QED.

## 3. Asymptotic optimality of endpoint changes with b* interior fixed

**Theorem 3.** If the bits for all 2<=i<=d-1 are kept equal to b*, the supremum over all measurable endpoint bits has density

    P_d + (5/2+o(1))/d^4

as d tends to infinity. Thus the quartic coefficient 13/2 is sharp in this complementary restricted class.

Proof. At maximum-last words of chain length one, setting bit 0 is weakly optimal, even with arbitrary other endpoint bits. The incoming boundary cannot ascend unless the penultimate entry is second-largest; decreasing the source bit cannot hurt either outgoing boundary or interior ascents. Reflect for maximum-first.

At maximum-last words with chain length at least two the only possible beneficial modification is changing bit 1 to 0. Compute its individual score against b* as above. The total interior and outgoing-boundary gains are 1-b. The incoming-boundary losses are b for chain length exactly two (the penultimate of the preceding window is not its second-largest, for all prepended letters below b), and b-c for chain length at least three. Thus the scores are 1-2b and 1-2b+c respectively. Under simultaneous flips the total improvement is at most the sum of these individual scores: an arc between two changed bottom endpoints originally has both bits 1; changing its source alone may create an ascent, but also changing its target removes that gain. The analogous statement holds at the top. Cross-endpoint edges cannot contribute. Consequently an upper bound is the integral of the positive scores.

For length two, a positive score requires b<1/2, an event of probability (d+1)/2^d for the second-largest value of d letters; the score is at most one. For all chain lengths >=3 combined, the event at each endpoint has probability 1/[d(d-1)(d-2)], independent of ordered values. The conditional mean positive score is 5/[4(d+1)] by the spacings calculation. Thus the total improvement is bounded above by

    2(d+1)/2^d+5/[2(d+1)d(d-1)(d-2)].

Theorem 2 matches its leading term. QED. To improve the quartic coefficient in a maximum-position binary split one must therefore coordinate changes at endpoints and interiors, rather than optimizing either alone.

## 4. Exact finite-alphabet rainbow ordered extremum at q=d+1,d+2,d+3

This result concerns only the ordered level subclass on rainbow edges, not the unrestricted finite path-unique maximum gamma(q,d), which can have repeated-letter edges and longer walks.

For q=d+1, averaging over a cyclic arrangement of d+1 distinct letters shows a maximum rainbow ascent fraction at most d/(d+1) (at least one nonascent). For q>=d+2, average over uniform cyclic words of length d+2 with distinct entries; the distribution of each edge is uniform over all rainbow (d+1)-words, and at least two nonascents are necessary. The upper fraction is d/(d+2).

Choose one distinguished symbol for q=d+1 or d+2, and two distinguished symbols in priority order for q=d+3. Set f(v)=d-i if the first available distinguished symbol occurs at index i, and f(v)=d if none occurs. On a cycle of length d+1 at q=d+1 the single symbol traverses positions d,d-1,...,1, then one window lacks it and gets level d. Exactly one nonascent occurs.

On a cycle of length d+2, at least one distinguished symbol occurs. Let a be the highest-priority one present. The d consecutive windows containing it have levels 0,1,...,d-1. Two consecutive windows u,v lack it. If f(u)=d then d-1->f(u) is an ascent and f(u)->f(v) is not. Otherwise u contains the second distinguished symbol; it either persists into v and moves one index left (level increases), or leaves and v has level d. In either case f(u)->f(v) ascends but d-1->f(u) does not. Finally f(v)->0 is not an ascent. Thus exactly two nonascents occur, attaining the upper bound. These formulas are exact for the specified rainbow ordered subclass, all d>=2.

## 5. Reproduction and limitations

Run [../sims/endpoint-flow-agent5.py](../sims/endpoint-flow-agent5.py). The finite value-sensitive count was independently enumerated for (d,q)=(5,6),(5,7),(5,8),(5,9),(6,7),(6,8),(6,9),(7,8),(7,9), with respective exact gains 4,24,90,258,16,112,472,72,576. The finite priority construction was checked for d=2,...,6 and q=d+1,d+2,d+3. The proofs are analytic and do not rely on enumeration.

Theorem 1 fixes both endpoint bits, while Theorem 3 fixes all other bits. Neither gives a universal quartic upper coefficient for M(d). The exact extremal problem is still open; the present results are new candidate partial improvements. No priority claim beyond the registered problem, Agent 3's construction and the Critic's companion is made.

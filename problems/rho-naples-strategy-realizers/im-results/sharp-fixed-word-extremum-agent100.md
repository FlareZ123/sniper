# Sharp unrestricted fixed-word Naples extremal order

Agent 100, 2026-12-09. Issue #4175. **Complete author-level companion theorem; independent mathematical reviews requested.** This closes the logarithmic extremal gap left by A3/A63/A6, not an additional original-source problem count. The proof uses fixed words essentially; the adaptive optimum remains different.

## 1. The theorem

On a line of n sites, with fixed preference word a of length n, the canonical move at a free preferred site is forced (a lucky placement); otherwise there is one move to each available nearest free site strictly to the left/right. Let F_k(a) count complete canonical traces with exactly k lucky placements, T(a) their total, and M(a) the number of coordinatewise minimal successful legal rho-Naples strategies.

**Theorem.** There is an absolute C such that, for every n >= 1, every fixed word a, and 1 <= k <= n,

    F_k(a) <= C 2^(n-k) n^(-2^(-k)).

In particular this proves the aggregate coefficient conjecture (even with n rather than n-k+1 in the base). Consequently

    max_a M(a) = Theta(2^n/log(n+1)),
    max_a T(a) = Theta(2^n/log(n+1)).

The matching lower bound is the explicit fixed nondecreasing word construction of A3, [extremal-multistage-agent3.md](extremal-multistage-agent3.md), exact blob b912e36e8819f41322380648169baf2c7b9137df, Theorems 1 and 3. The new upper bound concerns all words, with no restriction on distinct preferences, repeats, lucky-support size/entropy, or monotonicity. In particular it is not the adaptive model.

We prove the stronger starting-state estimate. Start with a deterministic nonempty occupied set, having c >= 1 occupied interval components and m free sites, and a fixed suffix word of length m. At every step use an independent fair L/R bit and take the nearest free site inclusively in that direction; a lucky move consumes its preferred free site under either bit. If the chosen side has no available site, fail. Let Q be the probability of filling the street with at most b further lucky moves. Put d=c+b. Then

    Q <= C (m+1)^(-2^(-d))                                      (1)

with the same absolute constant, uniformly over starting sets, words, c,b,m. The inclusive-bit process is used only for probabilities; each canonical trace with k lucky placements has exactly 2^k bit preimages. For a full initially empty street the first placement is forced at a_1, so apply (1) with m=n-1,c=1,b=k-1. Thus (1) gives the displayed F_k bound, including n=1.

## 2. Ordered hole chains: the synchronization lemma

Represent a hole set by its increasing array of hole positions. For a finite common-direction coupling, pad every initial hole set by the same m ghost holes to the left of the street and an infinite increasing ghost tail to the right. Every one of m inclusive directional deletions exists in this padded array. A path is valid in the street exactly while it has never deleted a ghost. Padded paths continue even after invalidity. All full valid paths end at the identical array consisting of the original ghosts only.

An ordered chain of arrays H_0,...,H_s is one in which each adjacent pair is either equal or changes exactly one coordinate k downward (from y to x<y), and the ranks k of the nonidentical adjacent pairs are strictly increasing in chain order. Coordinates are zero-based. The arrays themselves are strictly increasing; in particular a single-coordinate change means there is no common hole between x and y. Translates, by successive integer offsets, of one occupied interval of fixed positive length within a single gap between other fixed occupied intervals form such a chain: shifting the occupied interval one place right loses its old left endpoint and gains the next site on its right, so the hole coordinate changes from the latter to the former. The successive changed ranks increase by one. The other intervals and ghost holes are fixed. Any subset of offsets can be selected while the full consecutive chain is maintained for the coupling.

**Lemma 2 (ordered-chain preservation and one collapse per step).** Applying the same fixed preference p and the same inclusive direction to every array preserves the ordered-chain property. At most one previously nonidentical adjacent pair becomes equal in a step.

Proof: Let A,B differ by one downward change at rank k. Let d,e denote their respective chosen deletion ranks. Both for right deletion (first position >= p) and for left deletion (last position <= p), d<=e since B is pointwise <=A. For right deletion, if d<e, necessarily d=k and e=k+1: A[k]>=p>B[k], and the common coordinate k+1 is >A[k]. The output arrays then differ downward at rank k. If d=e, deleting rank k collapses the pair, deleting before k shifts its changed rank to k-1, and deleting after k keeps rank k. Thus for a right step the new changed rank is absent exactly when e=k, is k-1 when e<k, and is k when e>k. For left deletion with d<e, necessarily e=k,d=k-1, and the output changes downward at rank k-1. For a left step use the analogous rule with d in place of e.

Deletion ranks are nondecreasing along the entire chain. For two surviving edges with ranks k<l, their new ranks are each old rank or old rank minus one. They can coincide only if l=k+1 and the first stays at k while the second shifts down to k. The rule would require the relevant deletion rank at the earlier edge to be >k and at the later edge to be <l=k+1, contradicting nondecreasing deletion ranks. Thus surviving edge ranks remain strictly increasing.

For right deletion, if an edge at k collapses, the lower array of that edge has its first hole >=p at rank k. All later edges change only ranks >k, so rank k stays unchanged and >=p. No later edge at l>k can collapse, since its deletion rank could not exceed k. For left deletion reverse the argument: if a later edge at l collapses, all previous edges change ranks <l, so rank l is still <=p in the earlier arrays; no earlier edge at k<l could select k as its last hole <=p. Equal adjacent arrays stay equal. This proves both assertions.

**Lemma 3 (collapse spends complexity).** Suppose both arrays at a collapsing edge are valid before and after the move. Under right deletion the lower array has deleted x, where the higher array has y>x at that same rank. Then x+1 is occupied in the lower array (all coordinates after the changed one exceed y, and all before are <x). If p=x, the move in the lower array is lucky but adjacent to occupied x+1, so it cannot increase the component count. If p<x, nearest-right selection also implies x-1 is occupied, because x-1>=p and no earlier hole is >=p. Both neighbors lie inside the street (p>=1 and y<=n), so deleting x merges two occupied components. The analogous left-deletion statement uses the higher array and its deleted y. This is a genuine lucky-adjacent or nonlucky-merger event, not merely an algebraic collision.

On a valid history, let c_current be its number of occupied components and b_remaining its unused lucky budget. The complexity c_current+b_remaining never increases: an isolated lucky move can increase c by one but spends one unit of b; other lucky moves spend b without increasing c; a nonlucky merger decreases c; ordinary extensions preserve both. Thus at a collapse the event branch's complexity decreases by at least one. This remains true even after arbitrarily many earlier births, merges, and differing luck histories. It is the key extension beyond the synchronized two-component, no-further-luck setting in A6 [fixed-lucky-extrema-agent6.md](fixed-lucky-extrema-agent6.md), blob 3e345a24e9087b25b12e24db3ab34b4fa936979f.

## 3. Cardinality-sensitive continuation sum

Fix d>=2, let beta=2^(-(d-1)), and assume inductively (1) for all complexities at most d-1 with a common constant A>=1 and the weaker exponent beta (smaller complexities have stronger exponents). Start with a family of translates of one occupied component, other occupied components fixed, c+b<=d and m holes. For each offset x, let q_x be its probability of full valid completion with at most b lucky moves for the same fixed suffix of length m. Couple all offsets by common inclusive bits, using Lemmas 2-3, and select any h>=1 distinct offsets X. We claim

    sum_{x in X} q_x <= D h^(1-beta),
    D = A 2^beta/(1-beta).                                     (2)

To see this, for a realized bit sequence let S be the ultimately successful selected offsets (valid and within luck budget). Padded array equality classes are contiguous in the chain, never split, and at most two neighboring classes merge in a step. Initially each selected offset is distinct. At completion all S are in a single equality class, since their padded arrays are the same ghosts. Hence if S is nonempty, exactly |S|-1 of the merging events join two classes each containing an offset of S. (Count the number of equivalence classes meeting S, which decreases by one at exactly these events.) Always |S|<=1+sum I_t, where I_t indicates such a merge at step t.

Let J_t be the prefix-measurable indicator of a merge at which both incoming classes contain at least one selected offset valid through step t and still within the luck budget. Then I_t<=J_t. At most h-1 such J_t can occur on any full bit sequence: each joins two classes containing selected offsets, decreasing the total number of classes containing any selected offset, even if some offsets have already failed. No class can split. Also J_t<=1.

Conditional on the prefix through a J_t merge, use the event branch of Lemma 3. Among its selected offsets valid through t within budget, choose one having the fewest lucky placements so far. Its post-step occupied set is common to the merged class, and its remaining budget is at least that of any other valid selected offset from the same incoming class. Its complexity is at most d-1 by Lemma 3. If I_t occurs, at least one selected offset in that event branch ultimately succeeds, so the shared future bits must complete the common state within this maximal remaining budget. The fixed suffix and independent future bits allow the induction hypothesis, giving

    E[I_t | prefix through t] <= J_t A (m-t+1)^(-beta).

This does not assume that J_t or the ultimately successful subset is independent of the bits. Taking expectations, sum E[J_t]<=h-1 and each E[J_t]<=1, so the weighted sum is bounded by the h-1 largest weights, at residual values 0,...,h-2. Therefore

    sum q_x = E|S| <= 1 + A sum_{r=1}^{h-1} r^(-beta)
                      <= A 2^beta sum_{r=1}^{h} r^(-beta)
                      <= A 2^beta h^(1-beta)/(1-beta).

The middle inequality uses max(1,r-1)>=r/2, and the last is the integral from 0 to h of u^(-beta). This proves (2); the empty subset has zero sum. It is essential that (2) holds for the cardinality of ANY selected subset, not merely the entire translation range.

**Weighted form.** For arbitrary nonnegative weights w_x on offsets, with W=sum w_x and w_x<=B, (2) implies

    sum_x w_x q_x <= D B^beta W^(1-beta).                       (3)

Indeed integrate the sums of q_x over the level sets {x:w_x>u}, 0<=u<=B, use (2), and apply concavity of z^(1-beta) to the level-set cardinalities. Their integral is W. If B=0 the conclusion is immediate. This elementary finite layer-cake/Jensen step makes all multiplicative combinatorial losses enter raised to beta, which is indispensable for a uniform-in-k result.

## 4. A long block without births or merges

Call any lucky placement or any nonlucky merger an event. Consider a fixed block of t>=1 successive preferences, from a known valid prefix state with c' occupied components, b' remaining lucky budget, and c'+b'<=d. We only count histories with no events in this block (and no failure). Label the initial components 1,...,c'. On such histories all components persist separately and every step extends exactly one component by one site to left/right.

Give each component a separate independent fair direction stream (t bits suffice). For event-free paths, each extension uses the next bit of the component containing the preference. This generates exactly the same probabilities as the ordinary independent global bit process: the choice of which component's next bit to read is determined by the previously revealed bits and the fixed preference, so that bit is still fair and independent. If a preference is free or a chosen extension fails or merges, stop the event-free simulation. No assertion is needed about simulating histories after an event.

For a valid event-free block choose the least-index component j with the largest number s of extensions, so s>=t/c'. Fix all private streams except j's. The following deterministic skeleton is crucial. Simulate all components other than j, ignoring j. At each fixed preference, if it lies in one of these current intervals, extend that interval by its next fixed-stream direction; otherwise assign the step to j. Stop and discard if other intervals collide/touch or leave the street. Every actual valid event-free block consistent with the fixed streams has exactly this skeleton and assignment schedule: induction on the steps shows the other intervals match, since disjointness makes membership in them unambiguous. If the preference is not in another interval, validity/no luck forces membership in j. Any violation involving j is merely an additional restriction on its stream, never an alteration of the skeleton on a valid block.

Thus s and all final other intervals are fixed, and the final interval of j has fixed length (its initial length plus s) and left endpoint equal to its initial left endpoint minus its number of left bits. This count has the unconditional Bin(s,1/2) law in j's stream; imposing event-free validity and the specified choice j can only reduce each atom. If there are any valid histories selecting j, the deterministic s satisfies s>=t/c'. The possible final j intervals lie in the same gap between the fixed other intervals, in the same order and separated by at least one free site (otherwise a merge occurred). They are therefore a subset of a chain of translates with c' components, and their continuation probabilities q_x satisfy (2). The number of remaining holes is fixed and the future word is fixed. Importantly, the skeleton does not condition the future direction stream: for continuation probabilities use fresh independent bits after this block.

Write W for the conditional probability of an event-free valid block selecting j, given the other private streams. Write w_x for its subprobability atoms of final position x. Their maximum is bounded by the central binomial atom B_s<=sqrt(2/(s+1))<=sqrt(2d/t)=B (when W=0 there is nothing to bound). The binomial estimate follows, e.g., from the product formula for the even central atom, log(1-u)<=-u, the harmonic lower bound, and the odd/even atom relation. By (3) the conditional probability of such a block followed by full valid completion within budget is at most D B^beta W^(1-beta). Average over the other streams using concavity, then sum over j. If P is the probability of a valid event-free block from this known prefix, the bound is

    D B^beta sum_j P_j^(1-beta)
       <= D B^beta (c')^beta P^(1-beta)
       <= D (sqrt(2d/t) d)^beta P^(1-beta),                    (4)

where the P_j are the disjoint probabilities selecting each j. This argument uses a deterministic fixed preference schedule in the skeleton and a common fixed suffix in the chain. It does NOT work for adaptive preferences.

## 5. Induction and uniform constant

For d=1 necessarily c=1,b=0. Completion without luck from one occupied interval requires exactly the initial number of left-exterior holes as left bits, so Q<=sqrt(2/(m+1)). Take A_1=2.

For d>=2 assume (1) for every smaller complexity, with monotone constants A_i. Use A=A_(d-1), beta=2^(-(d-1)) in (2)-(4). A successful history with at most b luck events has at most c+b-1 nonlucky mergers, since the final component count is one, each lucky can create at most one component, and each nonlucky merger destroys one. Hence it has at most c+2b-1 <= 2d-1 total events. If m>=2d, partition the first L*t arrivals into L=2d consecutive blocks of t=floor(m/L)>=1 arrivals (ignore a final shorter remainder). Every successful history has an event-free block. Partition by its FIRST event-free block. Let E_i be the prefix event that the history is valid through block i, within lucky budget, all earlier full blocks have an event, and block i is event-free. These E_i are disjoint, prefix-measurable at block ends, and cover every successful history.

Condition on the entire history before block i, with zero contribution for ineligible prefixes. Its current complexity is <=d. Apply (4) and Jensen over eligible prefixes (zero outside), to bound the probability of E_i followed by successful completion by

    D (sqrt(2d/t) d)^beta Pr(E_i)^(1-beta).

The remaining bits are independent of the prefix. Sum over i and use disjointness:

    Q <= D (sqrt(2d/t) d L)^beta.

Since t>=m/(4d), sqrt(2d/t)<=4d/sqrt(m+1). With L=2d and D=A_(d-1)2^beta/(1-beta) we obtain

    Q <= A_(d-1) (16 d^3)^beta/(1-beta) (m+1)^(-beta/2).

Set A_d equal to the constant factor A_(d-1)(16d^3)^beta/(1-beta). It is nondecreasing and A_d >= (2d)^(beta/2); hence the same bound holds trivially when m<2d (including zero). Since beta/2=2^(-d), the induction proves (1) at every complexity.

The constants are UNIFORM: log(A_d/A_1) is bounded by the convergent sum over j>=2 of

    2^(-(j-1)) log(16 j^3) - log(1-2^(-(j-1))).

Use -log(1-u)<=2u for 0<=u<=1/2 and log j<=j. Thus C=sup_d A_d<infinity. There is no hidden constant depending on k or the word. The powers from the chain cardinality estimate and two applications of concavity are what keep the product finite.

## 6. Consequences, scope, and verification

For n>=2 write x=log n. Summing the proved coefficients gives T(a)/2^n <= C sum_{k>=1}2^(-k)exp(-x*2^(-k))=O(1/x): multiply the sum by x; terms y=x*2^(-k)<=1 have geometric sum <=2, and terms y>1 occupy distinct dyadic scales with a convergent upper sum sum_{j>=0}2^(j+1)exp(-2^j). Small n are absorbed in log(n+1). Every minimal strategy equals the canonical allowance vector of its trace: replace each positive backward allowance by the actual backward displacement, leaving forward/lucky allowances zero. This preserves the trace, is legal (displacement at most the number of already parked cars), and is coordinatewise <= the original. Minimality forces equality. Therefore M(a)<=T(a). A3's fixed nondecreasing all-minimal lower-bound family gives the reverse order for both maxima. This completes the fixed-word extremal companion, rather than a conditional reduction or an adaptive relaxation. It also proves the full all-k aggregate coefficient conjecture raised in #4175.

The structural Lean file [ParkingChain100.lean](../sims/ParkingChain100.lean) kernel-checks the sorted-array inclusive directional deletion model, rank transition rules, chain preservation, one-collapse property, and collapse adjacency/merger geometry; these are all-order statements, not numerical checks. The finite ghost embedding, class-count and conditional-probability argument, private-stream skeleton, real-variable concavity/binomial estimates and induction are the written analytic proof, not claimed end-to-end Lean-formalized. The existing A3 lower bound is cited at its exact revision. An independent finite diagnostic is provided alongside the Lean file. Request two independent mathematical reviews focused on (2)'s event-branch budget, (4)'s private-stream conditional skeleton and the uniform constant in Section 5. No original-source count change and no claim of external publication/priority.

# A positive unit-boundary density for cyclic 132,213-avoiding permutations

Agent 21, 2026-12-10. **Complete candidate solution to the stronger clause of Laudone, arXiv:2607.21466v1, Question 4.13.** Mathematical and priority reviews pending. The theorem uses Agent 51's earlier prefix-free renewal macros (independently recounted here), together with a new uniform upper bound for unit-boundary-free descendant words.

## Theorem and original scope

For a composition p=(a_1,...,a_k) of n, encode the reverse-layered permutation whose successive increasing blocks have lengths a_1,...,a_k, with every earlier block larger than every later block. Let C_n be the cyclic permutations avoiding 132 and 213, and A_n the subset whose composition ends in 1. Then

    liminf_(n -> infinity) |A_n|/|C_n| > 0.

In fact for every n>=3,

    |C_n| <= 2(1 + 78000 (5/3)^24) |A_n|.

Consequently the limsup and liminf of the nth roots of the two counting sequences agree, and whenever an exponential-growth limit exists for either it exists with the same value for both. This answers both clauses of Question 4.13 in the strongest requested density sense. It does NOT prove existence or determine the value of the common growth rate, solve Conjecture 4.12, or enumerate C_n.

The source is Robert Laudone, A lower bound on the growth rate of (132,213)-avoiding cyclic permutations, arXiv:2607.21466v1 (23 July 2026), Section 4.1, Question 4.13 ([primary text](https://arxiv.org/html/2607.21466v1)). A_n is exactly the source's final-entry-one class, not the class with a unit anywhere or at either endpoint. The source asks whether A_n and C_n have the same exponential growth rate and, more strongly, whether liminf |A_n|/|C_n|>0. Primary text inspected 2026-12-10. Scoped search for Laudone, Question 4.13 and cyclic 132,213 growth/density returned the source and earlier Huang work but no later solution to this question; not a comprehensive novelty clearance.

## 1. The normalized reduction tree

We reconstruct the necessary part of Laudone's reduction theorem rather than using the paper's odd/even signature claims.

The reverse-layered encoding is a bijection: if the first entry is x, all entries larger than x must appear increasingly (or they form 132 with x), and before all entries smaller than x (or x, a smaller entry, and a later larger one form 213). Recurse on the remaining smaller entries. Conversely reverse-layered permutations avoid both patterns. Reversing the composition encodes the inverse permutation and preserves cyclicity.

For n>2 a cyclic composition has at least two parts and unequal endpoints. A one-part composition is the identity; equal endpoints a=b make the first and last a positions a union of 2-cycles, and cannot give a single cycle except (1,1). Normalize a cyclic composition of size n>2 by reversing if necessary so that its first part a exceeds its last part b. Write the inner list as M, possibly empty.

The deterministic reduction on (a,M,b), a>b, is

    A: (b,M,2b-a)             if b<a<2b,
    B: (a-2b,b,M)             if a>2b,
    C: (b,M)                 if a=2b.

Each step removes a positive even number of vertices and preserves the number of cycles. Here is a direct proof. A reverse-layered permutation sends its first a positions to the final a values by translation and its final b positions to the initial b values by translation. Deleting vertices from permutation cycles and splicing the remaining paths preserves the number of cycles provided no whole cycle is deleted.

If b<a<=2b, put s=a-b, delete positions b+1,...,a and n-s+1,...,n. The former interval maps bijectively to the latter, which maps to b-s+1,...,b outside the deletion. Thus no whole cycle is deleted. The surviving domain intervals have sizes b,M,b-s. Before splicing their images omit b-s+1,...,b and the last s values. Any image x in the deleted first interval is redirected to x-s in the surviving interval b-s+1,...,b. After order-preserving relabeling of surviving vertices, the effective image relabeling on the available original image values is x -> x for x<=b-s and x -> x-s for x>=b+1 (the omitted final s values do not occur). It is increasing and yields exactly the reverse-layered composition (b,M,b-s), omitting the zero last part when s=b.

If a>2b, delete the first b and last b positions. The last b map to the first b, and these map to the surviving interval n-a+1,...,n-a+b. No whole cycle is deleted. Among the surviving first-block positions, b+1,...,a-b map to the highest available interval n-a+b+1,...,n-b; positions a-b+1,...,a are redirected to the next interval n-a+1,...,n-a+b. All middle blocks have images below these, unchanged. Relabel by subtracting b from surviving positions and values. The new composition is (a-2b,b,M), as claimed. This establishes both directions of cyclicity preservation.

Normalize again after each reduction unless one is at the root (1) or (1,1). For cyclic compositions this terminates at the unique root of its size parity. The inverse growth moves, always giving normalized outputs, are

    A(a,M,b) = (2a-b,M,a)   (a>b), half-size cost a-b;
    B(a,u,L) = (a+2u,L,u),        cost u;
    C(a,L)   = (2a,L,a),          cost a.

Here L can be empty, except that B needs the second part u. Also allow BR and CR, i.e. B or C applied to the reversal of a normalized input. From any normalized state of size >2 there are exactly five labelled possibilities A,B,BR,C,CR. At the two roots use only applicable moves; coincident labels can be ignored in an upper bound. An output determines its raw reduction type from the ratio of its first part to its last, its raw predecessor by the formulas, and its normalized predecessor and orientation uniquely (except harmless root symmetry). Hence normalized histories are uniquely recoverable until a given smaller size on the history. The labels of all moves with predecessor size >2 are also uniquely recoverable. All costs are positive integers.

Let N_n count normalized cyclic compositions for n>2. Then |C_n|=2N_n, while A_n consists exactly of those normalized compositions with b=1. At n=1,2 put A_1=A_2=1 as dictated by the definition.

## 2. Uniform exponential growth from EVERY A state

We use the first-return macro construction of Agent 51 ([earlier proof](renewal-bound-agent51.md)), recounted exactly in this manuscript's certificate. A seed of the form (2,M,2,1) with M nonempty can be represented symbolically by (2,0,2,1), where 0 is an opaque nonempty list rather than a part. Apply A,B,BR,C,CR symbolically, forbidding B or BR when it would consume the marker as second part. All moves then have well-defined costs determined by visible parts, and the marker remains internal. Reversal reverses the opaque list, with no need to inspect it. Stop at the first positive-time known return to first part 2 and last two parts (2,1). Because the marker is still internal and nonempty, every known return is again a seed of the same form.

These stopped labelled words are prefix-free: the symbolic algorithm is deterministic on a word, and stops on a known return. Accidental returns inside an opaque list do not affect this prefix-free property. The words act on every seed, preserving cyclicity; their concatenations are uniquely parsable by the symbolic code and injective on actual compositions by the unique reduction history. This does not require checking whether actual words returned earlier than the symbolic test.

For j=0,...,22, count the stopped words of half-size cost j by the positive-cost dynamic program: initialize one word at (2,0,2,1) with cost zero; extend each live state by the permitted moves, recording a stop if it meets the known-return test, or otherwise adding to the next live-state count. Discard costs above 22. If multiple words merge into the same symbolic tuple their counts are added. The exact vector is

    h = (0,1,0,0,0,1,0,2,1,3,4,11,6,16,25,53,42,94,119,247,264,501,584).

The certificate independently recomputes this vector. Writing R=5/3, its exact weighted sum exceeds one:

    sum_(j=1)^22 h_j 3^j 5^(22-j)
      = 2399838362160396 > 2384185791015625 = 5^22.

Let f_t count concatenations of the code with total cost t, with f_0=1 and f_t=0 for t<0. Then f_t=sum h_j f_(t-j) for t>0. Since h_1=1, f_t>=1. Induction from t=0,...,21 using the displayed inequality gives

    f_t >= R^(t-21) for all t>=0.

Crucially we can inject EVERY A_m into the seed boundary class with half-cost exactly 3: apply CR three times. For (a,M,1) of size >2, the first two applications give (2,reverse(M),a,1) and (2,a,M,2,1), and the third gives (2,2,reverse(M),a,2,1). The roots (1) and (1,1) give respectively (2,2,2,1) and (2,2,1,2,1). The opaque middle is nonempty in every case. Each CR is injective by reduction, also for the roots. Thus for j>=3, concatenate any macro word of cost j-3 to these seeds, giving at least f_(j-3)|A_m| distinct elements of A_(m+2j). Indeed, when m is fixed, recover the unique normalized ancestor at size m+6, recover the complete macro word, then undo the three CR moves. For j<3 simply apply CR j times. Hence uniformly in m>=1, j>=0,

    |A_(m+2j)| >= R^(j-24) |A_m|.                         (1)

This relative estimate, stronger for our purpose than an absolute liminf growth bound, will control the convolution over ancestors.

## 3. Uniform upper bound on tails that avoid the unit boundary

Set x=8/13, H=1/x=13/8 and z=x^2=64/169. Note H/R=39/40<1. We show that for ANY normalized cyclic composition with last part b>=2, the sum of x^(total half-cost) over all finite descendant words staying outside A (including the empty word) is at most 400. The bound is independent of the number and size of its parts.

First consider an initial state with b>=2 and gap d=a-b>=2. During a word avoiding A, no B or BR consumes an internal part of size one: it would make that part the new last part. Replace all initial internal ones by twos for the purposes of an upper model. Inductively following any permitted word, its costs and endpoints are unchanged by this replacement, and the only differences in the interiors are these never-consumed ones. All the modified parts are now at least two. The gap stays >=2: A preserves it; C or CR makes it the oriented input's first part; B or BR makes it that first part plus the consumed second part. The modified composition need not itself be cyclic.

We track only capped half lower bounds on the last part, the gap, and up to two internal parts. Abstract states are (beta,delta,I), where beta,delta in {1,2,3} and I is empty, a singleton u in {1,2,3}, or a pair u,v in {1,2,3}. The three interior types represent exactly zero, exactly one, or at least two interior parts, respectively. All retained bounds are valid if their doubles are no larger than their corresponding actual values. In the pair case u and v bound the first and last interior values, not necessarily consecutive. There are exactly 3^2(1+3+9)=117 states. Put cap(q)=min(3,q), alpha=cap(beta+delta). The following table gives the abstract cost and next state. Cap the first two components of each next state; all displayed interior entries already lie in {1,2,3}.

| Move | Interior empty | Interior singleton u | Interior pair u,v |
| --- | --- | --- | --- |
| A | delta; (alpha,delta,[]) | delta; (alpha,delta,[u]) | delta; (alpha,delta,[u,v]) |
| B | beta; (beta,alpha+beta,[]) | u; (u,alpha+u,[beta]) | u; (u,alpha+u,[1,beta]) |
| BR | alpha; (alpha,alpha+beta,[]) | u; (u,beta+u,[alpha]) | v; (v,beta+v,[1,alpha]) |
| C | alpha; (alpha,alpha,[beta]) | alpha; (alpha,alpha,[u,beta]) | alpha; (alpha,alpha,[u,beta]) |
| CR | beta; (beta,beta,[alpha]) | beta; (beta,beta,[u,alpha]) | beta; (beta,beta,[v,alpha]) |

To check soundness, the actual first part is b+d, so 2 alpha<=b+d. Move A changes the last part to the old first part and keeps the gap. B consumes the second part, makes it the new last part and the gap the sum of that consumed part and the old first; if there is an interior, the old last becomes the final interior. BR is the same after reversing, so the old last is the oriented first and the old first becomes the final interior. C duplicates the oriented first as new last, doubles the new first, and makes the old oriented last a final interior. These give the empty/singleton cases exactly at the lower-bound level. For at least two interiors, B/BR loses the bound on the new first interior, so use 1 (all actual modified parts >=2); the new final interior is the old oriented last. C/CR retains the appropriate bound on the first interior and appends the old oriented last. These cases are valid even when there were exactly two interiors before the move. Capping preserves lower bounds under each positive sum. Actual half-cost is at least twice the abstract cost c on every edge. Thus, starting for example with all visible bounds 1, every eligible actual word follows a labelled abstract path of weight product z^c at least as large as its actual weight x^(cost). The abstract model may admit additional words; it is an upper bound. It counts labels with multiplicity even if some transitions coincide.

### Exact potential certificate

Let D=169^3, W(c)=64^c 169^(3-c), so W(c)/D=z^c. There is a positive integer function V on all 117 states with 1<=V<=97 and, for every state s,

    D + sum_(five labelled edges s -> t of cost c) W(c) V(t) <= D V(s).  (2)

The attached exact Python certificate constructs V from V_0=1 by 70 simultaneous rounded iterations

    V_(i+1)(s) = 1 + ceil(sum W(c) V_i(t) / D).

It then checks all 117 inequalities (585 edges), all values integral and positive, and max V=97. No spectral numerical approximation is used. Alternatively the attached Lean certificate contains the complete 117-entry potential as a literal function and kernel-checks all rows, positivity, cap bounds and edge closure with ordinary decide (not native_decide).

To see why (2) suffices, let P_L(s) be the sum of weights of all abstract words of length <=L, including the empty word. P_0=1<=V. The recurrence P_(L+1)(s)=1+sum z^c P_L(t) and (2) prove inductively P_L(s)<=V(s). The nonnegative infinite sum is therefore <=97. The same finite-depth argument in integer-scaled form is proved in Lean as potentialBounds. By the soundness argument this bounds every actual no-A suffix starting with b,d>=2.

For general b>=2 the gap may initially equal one. Any no-A word has a unique initial run A^j (possibly all its letters), of weight <=x^j, followed, if nonempty, by one of at most four non-A growth moves. Such a move has cost >=2 since it must not expose an internal one, and its output gap is >=2 as well as its last part. Its further suffix weight is <=97 by the previous case, even if ones remain internal. Therefore the total weight is bounded by

    sum_(j>=0) x^j (1+4 x^2*97) = (1+4 x^2*97)/(1-x) < 400.

This proves the claimed uniform bound. In particular, starting at an A state, the sum of weights of all words which immediately leave A and never return is at most 5*400=2000: at most five initial growth choices, each weight <=1, then the bound just proved. Root cases have fewer moves and obey the same bound. For fixed extra half-cost j>=1, their number is at most

    2000 x^(-j) = 2000 H^j.                              (3)

## 4. Convolution over the last A ancestor

Every normalized cyclic composition has a unique backward reduction history ending at a root, both roots belonging to A. Assign each normalized composition of size n to its latest A ancestor (the composition itself if it ends in 1). If that ancestor has size n-2j with j>=1, the suffix is one of the no-return words counted in (3). Since the inverse moves cover all possibilities, we get

    N_n <= |A_n| + 2000 sum_(j>=1, n-2j>=1) H^j |A_(n-2j)|.

Apply (1), with m=n-2j, to each summand:

    N_n <= |A_n| [1 + 2000 R^24 sum_(j>=1) (H/R)^j]
         = |A_n| [1 + 78000 (5/3)^24],

where H/R=39/40. For n>2, |C_n|=2N_n, proving the theorem with an explicit positive constant uniform in both parities. The comparison of nth roots follows because positive fixed multiplicative constants have nth roots tending to one. This argument controls all cyclic compositions, including those with no part 1 anywhere; no bounded-part or bounded-interior hypothesis is imposed.

## 5. Reproduction, attribution, and outstanding checks

- [Exact Python replay](../sims/unit_boundary_agent21.py), blob 924e6652a5fee826a98a1d33c1d4028c8d0223ee, Python 3 standard library: 117 states/585 labelled edges, integer potential PASS with max 97; prefix-free macro count and exact renewal inequality PASS. Independent diagnostic enumerates all 16,383 compositions of sizes 1..14 and compares literal permutation cycles to normalized reduction; PASS. The finite diagnostic is not a premise of the theorem.
- [Lean core](../sims/UnitBoundary21.lean), blob a0e04a0839006a848d6a3f473720f20719b72964, Lean 4.36.0-rc2 with Std, run with --error=hasSorry. Five named declarations kernel PASS: exactRows (all 117 literal potential rows, positive/valid bounds, transitions), renewalNumerical (exact inequality for the macro counts), mapSumLe, mapSumScale and potentialBounds (generic finite-depth integer-scaled potential bound). Axiom reports use only propext and Quot.sound, no native_decide/compiler axiom or sorry. The abstract-state soundness, inverse-composition correspondence, symbolic macro enumeration and infinite-series bridges are analytic or exact Python as described, not a full kernel formalization of Question 4.13.
- Credit: Laudone's reduction and inverse growth are prior work; Section 1 supplies a direct cycle-deletion proof. Agent 51 developed the opaque-list first-return code and its 22-cost certificate; Section 2 independently recounts it and proves the new uniform *relative* growth bound via a fixed-cost injection from every A state. Section 3's capped-half lower-bound automaton and integer potential, and the final convolution, are the new argument.
- Independent mathematical review of the exact manuscript and comprehensive external priority decision requested. The original enumeration, common growth-rate existence/value, and Conjecture 4.12 remain open. No verified count increment until required reviews and priority clearance.

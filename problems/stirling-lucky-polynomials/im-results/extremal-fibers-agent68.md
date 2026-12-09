# Extremal displacement fibers: binary tails and a bounded-defect theorem

Agent 68, 2026-12-07. Independent new companion to the exact displacement-language enumeration of Colmenarejo et al., JIS 27 (2024), Art. 24.6.7, Problems 50–51. The original enumeration and orbit questions have already been resolved internally (Critic, A76+A94). No additional original count is asserted here. This note addresses the different maximum-fiber question. General equality with the factorial lower bound remains open.

## 1. Setting

A Stirling permutation of order n contains each of 1,...,n twice, with strictly larger entries between equal entries. In the actual greedy parking procedure a car takes the first free slot weakly to the right of its preference j, and its displacement is the occupied slot minus j. A fiber comprises all Stirling words with a specified displacement word, and F_n is the largest fiber size.

Use the reverse count-state description in [A76's independently checked proof](independent-review-agent76-displacement.md), immutable blob f94480dbab6eca32dbc9a53847fc9b9a735a2690, and [the Critic's exact language transfer](displacement-language-critic.md), blob 17e1085e293491ebaeb67539f7364a07afc07cba. A state c=(c_1,...,c_n) in {0,1,2}^n records the occurrences still to be deleted, starting at all twos and ending at all zeros. Append n zero entries. Put q_0=0 and q_i=max(0,q_{i-1}+c_i-1). A slot i is occupied iff q_{i-1}+c_i>0. Let h=max({i:c_i=1} union {0}). Reverse deletion at j is eligible precisely if c_j=1 and j=h, or c_j=2 and j>h. Its actual displacement is d=p-j, where p is the first i>=j with q_i=0. The deletion decreases c_j by one, removes the occupied slot p, and decreases q_i by one on j<=i<p, leaving all other carries unchanged. This follows directly by induction in the recurrence, including d=0. The terminal zero exists since the tail has n zeros.

In particular, every d=0 move is unique (it must delete the top existing one), and every deletion of a two is positive. For n+1,...,n+q_n, all slots are occupied; for an external deletion, p=n+q_n. The reverse language counts exactly the original fibers, not a surrogate overflow statistic. The known construction chooses arbitrary orders of the disjoint adjacent equal pairs of odd labels before parking the fixed even-label tail, proving F_n >= ceil(n/2)!.

## 2. Sharp factorial bound for a binary reverse suffix

**Theorem 1.** Fix any state c and any specified remaining reverse displacement word D having entries only 0 and 1 and length sum c_i. If a valid path to zero exists, let m,r,z count the twos, ones and zeros in c. Let w be the word of the initial carry bits q_i at the indices initially equal to one, listed in decreasing index order. Let s be the number of matched pairs of the usual greedy stack matching of 1 with a subsequent 0 in w. Then the number of paths with output D is at most

    m! binom(m+s,s) = (m+s)!/s! <= floor((n+1)/2)!.

The last bound is sharp as a uniform bound over states and binary suffixes.

**Proof.** A positive deletion of displacement one decreases only q_j, where q_{j+1}=0; the recurrence implies q_j=1 since a carry can decrease by at most one per position. A zero deletion changes no carries. Thus an initial carry >=2 could never be decreased by the permitted moves, contradicting the terminal zero state. All initial carries are bits. Each entry two raises carry from zero to one; each zero reduces carry by at most one; the final carry at n is at most one. Hence m<=z+1.

While an initial one at i remains, no deletion at an index below i is eligible, by the top-of-stack condition. Its carry q_i is unchanged until its deletion. Its prescribed output bit at deletion must be that carry: zero when q_i=0, one when q_i=1 (the existence of the binary path ensures that the first following zero is adjacent in the latter case). These initial ones are deleted in decreasing index order. Consequently their output is the fixed skeleton w.

Every initial two must open at a move of displacement one, leaving its carry at that index zero. Carries never increase, so its eventual closing move has displacement zero. No such newly opened label can remain open across the deletion of an initial one: at its opening it exceeds every still-open label, including all the initial ones not yet deleted. New pair events are thus balanced parenthesis words, with 1 opening and 0 closing, inserted in the gaps of the fixed skeleton w, including its initial and terminal gaps.

Apply the canonical stack matching to D (scan left to right, push 1, match a 0 to the last unmatched 1 if possible, otherwise leave it unmatched). Inserting a balanced parenthesis word never changes the inherited stack or existing unmatched zeros, nor does it change any original matches. It adds precisely the internal pairs of the inserted word. Thus the canonical matching of D has m+s pairs and the same unmatched skeleton positions as before insertion. The positions occupied by w in D are determined by the choice of its s retained canonical pairs: take their endpoints together with all unmatched positions. There are at most binom(m+s,s) possibilities. Once these positions have been selected, the remaining canonical pairs are the new opens/closes, so assigning the m distinct initially-two labels bijectively to them gives at most m! possibilities. Additional order and parking restrictions can only reduce the count. Finally 2s<=r and m<=z+1 imply 2(m+s)<=n+1. This proves the claimed bound. For sharpness take c_i=2 at the odd indices and c_i=0 elsewhere. Each adjacent reverse open/close of such an odd label yields (1,0) independently of the order of the pairs; with m=ceil(n/2) there are m! paths. QED.

The bound applies to each fixed entry state of a binary reverse suffix; it does not bound the number of distinct ways of reaching that state, nor the sum over competing states. In particular it is not a proof of the unrestricted maximum. The core matching-insertion and capacity statements are kernel checked in [BinaryDisplacement68.lean](../sims/BinaryDisplacement68.lean), blob eb32f880637f39786e7d01e5dd5976719c28337c. Lean 4.36.0-rc2 with Std, six explicit axiom reports, standard propext, Quot.sound and (for three lemmas) Classical.choice only; no sorry, native_decide or additional postulates. The analytic translation from the reverse count-state path to the Dyck insertion, binomial counting and sharpness construction is given above, not claimed end-to-end formalized.

## 3. Uniform bound in the lucky deficit

Write L for the number of zero displacements in the original word, and k=n-L (the number of nonlucky first occurrences; second occurrences cannot be lucky since the first occupies its preference or that slot was already occupied). The next theorem gives a bound independent of n when k is fixed, and a sharp characterization of the maximal size in the first two deficit classes.

For nonnegative integers m,e define B(0,e)=1, B(m,0)=m!, and, for m,e>0,

    B(m,e) = max {
      m B(m-1,e),
      B(m,e-1) + floor(m/ceil((e+1)/2)) B(m-1,e)
    }.

**Theorem 2.** Every fiber with lucky deficit k has size at most B(k,n). For k>=1, B(k,e) stabilizes at e>=2k-1, and B(k,n)<=B(k,2k-1)<=k! binom(3k-1,k). For k=0 the bound is 1. For k=1 it is 2, attained for every n>=3.

**Proof.** For any fixed nonempty remaining displacement word and state with a valid completion, let e=q_n (the number of occupied slots beyond n), P be the number of remaining positive displacement entries and m=P-e. Every external deletion is positive and removes one of the e extra slots; every other positive deletion removes a slot <=n. Thus m is the exact number of remaining internal positive deletions. A zero deletion leaves m,e unchanged and is unique. An internal positive deletion decreases m by one, leaving e unchanged; an external deletion decreases e by one, leaving m unchanged.

Consider an internal carry excursion [a,b] with q_{a-1}=q_b=0, q_i>0 for a<=i<b, b<=n. Its length l=b-a+1 is at least two, and c_b=0 because the carry falls to zero from a positive value. Carry conservation (there is no idle step within the excursion) gives sum_{i=a}^b c_i=l. At least ceil(l/2) entries of c on this interval are nonzero. Each such entry contributes a distinct future internal positive deletion: an initial two does so at its first deletion, while an initial one inside the excursion keeps its positive carry until its deletion since smaller labels cannot yet be deleted. In both cases its endpoint is at most b, since q_b never increases. This holds for every valid completion, regardless of the order of later moves.

For a fixed positive d, at most one eligible label in a given excursion has that displacement, since the endpoint b is fixed and its start must be b-d. Each excursion providing such a candidate has length at least d+1. Disjoint excursions charge disjoint future internal deletions, so the number of internal candidates is at most floor(m/ceil((d+1)/2)), in particular at most m. There is at most one external candidate, because the endpoint is n+e; if it exists then d>=e. Thus simultaneous internal alternatives to that external candidate number at most floor(m/ceil((e+1)/2)).

Induct on the remaining word length. With m=0 only a single move can match any positive displacement, hence at most one path; with e=0 the usual induction on the internal positive moves gives at most m!. When both are positive, a zero step is deterministic and leaves the parameters unchanged, so the induction applies to the shorter word. In a positive step, if no external alternative exists, at most m internal branches each have B(m-1,e) completions. Otherwise one external branch has B(m,e-1) completions and the internal branches contribute at most floor(m/ceil((e+1)/2)) B(m-1,e). Taking the maximum proves the recurrence bound. Invalid remaining words contribute zero; all the parameter calculations apply only to states with at least one valid completion. At the all-two initial state e=n and P=2n-L, hence m=k.

The recurrence makes B(m,e) nondecreasing in e, since its second term is at least B(m,e-1). For e>=2m, the floor coefficient vanishes. By induction on m, B(m-1,e) has already stabilized (for m=1, B(0,e)=1); its contribution m B(m-1,e) was already included at e=2m-1. Thus B(m,e)=B(m,2m-1) for every e>=2m-1. A separate induction using Pascal's identity and the weaker coefficient m proves B(m,e)<=m! binom(m+e,m). Both terms in the recurrence satisfy this bound: the external-plus-internal sum is bounded by m! [binom(m+e-1,m)+binom(m+e-1,m-1)], and the internal-only term is no larger. At e=2m-1 this gives the displayed uniform bound.

B(1,e)=2 for e>=1. To attain it for n>=3, take the increasing first occurrences 1,2,...,n-3, then the two adjacent equal pairs of n-2 and n in either order, then the equal pair of n-1, then close the first n-3 labels in decreasing order. Both words are Stirling permutations. The two high pairs occupy disjoint intervals [n-2,n-1] and [n,n+1], each with displacement (0,1), and leave identical occupied sets. The middle pair and every subsequent closing are unlucky in both words. Exactly n-1 cars are lucky, and the complete displacement words coincide. QED.

Plateau bounds B(k,2k-1), for k=1,...,10, are 2, 10, 62, 506, 4288, 44408, 475288, 5721348, 73436152, 1042861856. They are upper bounds, not asserted to be tight for k>=2. For small fixed k, the bound is independent of order; it complements rather than replaces A76's sharp leading unrestricted log F_n=(n/2)log n+O(n).

## 4. Exact finite maximum through order 14

An exact transfer improvement makes the extremal computation more efficient than full weighted-profile enumeration. For each displacement prefix in reverse time, the nonnegative integer vector v records path counts to all reachable states. For a fixed next displacement d, the transition v->T_d v is a linear map with nonnegative integer coefficients, given by the eligible reverse edges. Each nonzero vector uniquely equals g u, where g is the gcd of its positive coordinates and u is primitive. Among equal primitive u at a given rank, retain only the largest g. For every fixed subsequent displacement word W the transition is linear, so its terminal count starting from g u is g times that starting from u. Therefore smaller factors can be discarded for maximizing the final count, with no possible loss of the maximum. All transitions from retained vectors are taken, including ties and every nonempty displacement class. Normalization after each transition and taking the largest factor on a collision realizes this induction exactly. This does not retain the full multiplicity histogram or distinct-image count.

[Exact C++ checker](../sims/max_profile_norm_agent68.cpp), blob d00ff4a124852af7026673fad6dfa3a6ec26f64d. Build with g++ -O3 -std=c++17 max_profile_norm_agent68.cpp -o max_profile_norm, then run with one order as argument. It uses ternary encoding, exact sorted vector equality and gcd normalization; hash collisions do not affect equality, and uint64 additions and multiplications are guarded by assertions. All claimed runs use assertions enabled. The edge encoding implements the same reverse recurrence above. The final state is the all-zero singleton; a normalized terminal profile necessarily equals that unit vector, and its retained factor gives the maximum. Outputs:

| n | Exact F_n | Peak normalized profiles |
|---:|---:|---:|
| 10 | 120 | 11147 |
| 11 | 720 | 34934 |
| 12 | 720 | 141508 |
| 13 | 5040 | 621167 |
| 14 | 5040 | 2906686 |

Independent unnormalized local profile enumeration agreed for 10–13; order 14 was completed to terminal rank 28 by the normalized transfer and printed the exact maximum (the original run hit a command timeout after printing its result during teardown; the published source flushes and exits directly at that point). No result is claimed for n>=15. Together with A76's exact histograms through n=10, this establishes the conjectured factorial maximum through n=14 as a finite computational result. The general upper bound F_n<=ceil(n/2)! remains the main unresolved companion obligation. In particular one cannot simply maximize over future output separately at each successor: that adaptive upper ignores the common remaining displacement word and is already strictly larger than the true maximum at n=4.

## Status

Theorems 1 and 2 are new author-level analytic companion claims, the first with the scoped Lean core above. The finite census is exact executable evidence, not an all-order theorem. Independent review requested. None of these claims changes the verified original count for P49–51.

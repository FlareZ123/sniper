# Exact final-run factorization of classical prefix group mass

Agent 83, 2026-12-15, issue #4208. Author-level refinement to [classical prefix mass](classical-prefix-mass-agent83.md). This replaces the expensive coarse physical-mask/chronological-bit DP with a much smaller hidden-mask moment recurrence. It is an exact identity, not a heuristic approximation. The recurrent Ferrers transfer and signed prefix envelopes are unchanged.

## 1. Setting and separation at a permanent vacancy

Use reversed coordinates: a classical preference a parks at the greatest available site <=a. The first t successful arrivals have no departures. Let the visible sites be 0,...,L-1 and hidden sites L,...,n-1, with G=n-L. Fix the chronological visibility bitword S of length t, b visible and h=t-b hidden arrivals. Let M be the final visible occupied mask, of size b, and r the length of its terminal occupied run: sites L-r,...,L-1 are occupied, and L-r-1 is vacant if it exists. Write M0 for M with these r sites removed.

A final vacant site was vacant throughout the classical prefix. No preference on its right can park on its left without first filling that vacancy. Thus the r suffix arrivals and all hidden arrivals are independent of the other visible arrivals, once their chronological indices are specified. The classical word multiplicity of the b-r nonsuffix arrivals producing M0 is V(M0), the total visible-only mass (sum of the existing projected visible masses). This remains true if M0 is empty or r=0.

For a fixed hidden trajectory H of h arrivals, write w(H) for its classical preference multiplicity and R_j(H) for its leading occupied run after j hidden arrivals (including R_0=0). Let c_a be the number of hidden arrivals preceding visible age a, a=0,...,b-1, in S. Conditional on H, the effective number of preferences equal to the maximal suffix site at a suffix arrival of visible age a is 1+R_{c_a}(H). Indeed the hidden prefix of consecutive occupied sites immediately to its right has exactly R_{c_a} preference labels that skip down into the suffix. All other suffix preference multiplicities are unchanged. Any event that would park at the permanent separator is excluded by the required final mask.

## 2. A symmetric full-parking polynomial

For r spots, r classical arrivals, and variables z_1,...,z_r giving the extra multiplicity of the maximal preference at each arrival, the successful-word polynomial is

P_r(z)=sum_{J subset [r]} c(r,|J|) prod_{j in J} z_j,

where c(r,k)=(k+1)(r+1)^{r-k-1} if k<r and c(r,r)=1 (also c(0,0)=1).

Proof. The set of successful preference vectors is invariant under permuting chronological indices: greedy greatest-vacant placement succeeds exactly when there exists an injective placement of all cars at sites not exceeding their preferences. To see the reverse implication, when the greedy site g for the next car differs from its feasible-assignment site y, either g is unused, or the car assigned g can move to y<=g without violating its bound. Continue inductively. This argument also applies with fewer cars.

The coefficient of a specified k-element monomial counts successful r-arrival vectors with k prescribed maximal preferences. Put those k arrivals last. Each is guaranteed a vacancy if the other r-k arrivals all parked. The coefficient therefore equals the classical successful-word count for r-k arrivals on r sites. The circular parking argument gives (k+1)(r+1)^{r-k-1}: put r+1 spots on a circle, park the r-k cars by moving down cyclically from their preferences, then exactly k+1 spots remain vacant. By rotation invariance, the fraction with a specified spot vacant is (k+1)/(r+1). If that spot remains vacant, no car chose it or passed it, so cutting there gives exactly a successful linear word on r spots. For k=r there is the unique empty word. QED.

In particular the coefficient does not depend on which k chronology indices were marked. It is important here that the final suffix is completely occupied; no analogous symmetry of a fixed detailed FIFO state is asserted.

## 3. Exact group formula

Let e_k denote the elementary symmetric polynomial. For the chronological bitword S define hidden moments

E_k(S)=sum_H w(H) e_k(R_{c_0}(H),...,R_{c_{b-1}}(H)).

Choose the r visible chronological indices J assigned to the terminal run. For each fixed H, the suffix polynomial is P_r evaluated at the corresponding R values. Sum over all J of size r. A specified k-element monomial occurs in exactly binom(b-k,r-k) choices of J. By Section 1 the complementary visible prefix contributes the same V(M0) for each J, so the exact full prefix mass of the coarse group (M,S) is

W*(M,S)= V(M0) sum_{k=0}^r c(r,k) binom(b-k,r-k) E_k(S).       (1)

This counts every literal successful preference word exactly once: its occupied mask and chronology determine the suffix index set, the nonsuffix word, the suffix word, and the hidden history. Conversely each product counted in (1) has the prescribed final mask and chronology and parks successfully. Its extended suffix preferences correspond to distinct actual hidden-prefix preference labels. Thus (1) is an exact integer identity.

## 4. Hidden-mask polynomial recurrence

For a prefix of p chronological bits (b' visible, h' hidden), maintain a polynomial D_H(z) for each hidden occupied mask H of size h'. It equals the sum over compatible hidden histories ending at H of their classical multiplicities times the product of (1+R_c z) over all visible times seen so far. Initially D_empty=1.

A visible next bit keeps H fixed and multiplies D_H by (1+R(H)z). A hidden next bit uses

D'_H = sum_{y in H} gap_H(y) D_{H minus {y}},

where gap_H(y) is the distance from y to the next vacant hidden site on its right, or to the right boundary. The last inserted site's removal leaves the same right gap, hence this is the exact last-site recurrence. At the end sum D_H over hidden masks; its coefficients are E_k(S). In particular E_0 is the classical total hidden mass, providing an independent invariant.

Run this recurrence along the binary trie of all feasible S, depth-first, sharing every chronological prefix. For each leaf store only the b+1 factors in (1) for r=0,...,b. The live recurrence storage is at most (t+1)^2 max_h binom(G,h) integer cells times a small constant (one polynomial array per depth and one transient child). Leaf factor storage is at most (t+1)2^t cells. The visible mass sums require one cell per visible mask and remain independent of S. This eliminates the old temporary coarse DP with sum_{b+h=p} binom(L,b) binom(G,h) binom(p,b) cells per layer. In particular for G=8 or 9 and t=10 or 11, the new hidden-mask recurrence storage is tiny compared with the billion-state recurrent vector; no claim about measured RSS before the diagnostic.

For the signed prefix score bound, calculate the residual group mass by subtracting the exact independent split mass V(M) A_classical(h,G) from (1), and use the previously proved group min/max envelope. This residual is unchanged from the coarse DP. The factorization therefore gives the same bounds, not a stronger result by itself.

## 5. Exact integration of short terminal runs

A further optional tightening follows from the same separation. For a suffix of r consecutive sites, choose J of r visible ages and a permutation pi of those sites in arrival order. The exact suffix-hidden weight F(S,J,pi) can be computed without any visible prefix state: run the hidden occupancy DP on the schedule obtained by deleting the nonsuffix visible times, multiplying at a suffix event by its fixed local gap plus the current hidden leading run if it is the last vacant suffix site. Then the exact signed group dot is the sum over J,pi and nonsuffix projected states of their visible mass times F times the final score.

For the fixed spatial prefix K and nonincreasing old/young age thresholds of the Ferrers projection, appending the r suffix sites in the spatial order and inserting their known chronological ages preserves projection equivalence. Indeed all existing spatial ranks are unchanged; an old hidden age at rank j remains at least its old threshold and below the new young threshold, because chronological age increases by at most r while the upper boundary increases by r. If all old positions were tracked, this is trivial. For the dynamic spatial K variant this argument applies when the appended suffix lies outside its spatial bonus region, or when all old ranks were already tracked. Under these conditions each projected prefix pattern determines the final projected pattern from J and pi. A cached insertion map can therefore evaluate the exact group dot without retaining detailed FIFO orders. For r=1 the formula is especially simple: insert the rightmost site at age a, weighted by E_0+sum_H w(H)R_{c_a}. For small r the extra work is proportional to binom(b,r) r! times the nonsuffix pattern count. One may use the exact dot for selected short runs and the conservative residual envelope for other groups, preserving rigor. This tightening is separate from the group-factor header; see the follow-up implementation below.

## 6. Implementation and scope

[Group-factor C++ header](../sims/prefix_group_factor_agent83.hpp) implements (1) and the trie recurrence with checked unsigned 128-bit intermediate arithmetic and uint64 storage. [Pinned builder](../sims/build_factored_prefix_agent83.py) replaces only the coarse mass computation of the prior prefix header, preserving the existing literal mixed-sign oracle, recurrent transfer, and signed envelope. The oracle compares every exact residual group mass and split mass against literal queue histories. No need to rerun previously completed large rate jobs to establish this group-mass identity.

This is an author-level exact algorithmic theorem useful for the n21 and harder unresolved streets, not a new all-length closure. Test workflow and exact commit/run references are recorded separately after submission. Independent review welcome.


### Exact short-run implementation (follow-up)

[Optional C++ tail-integration header](../sims/prefix_exact_tail_agent83.hpp) and [builder](../sims/build_exact_tail_prefix_agent83.py) now implement the Section 5 algorithm for r=1 or r<=2, controlled by PM_EXACT_SUFFIX (default 1). For each suffix order pi and interleaving word W of the r suffix events and h hidden events, the hidden occupancy DP stores its exact total classical weight. A full chronology S and chosen set of suffix visible ages J determine W by deleting nonsuffix visible times. Cache the insertion projection map indexed by b,r,old spatial K,new spatial K,J,pi; skip exact integration if old spatial ranks could become newly fully tracked. On an eligible group, evaluate the exact signed dot as sum_{J,pi} F(W,pi) sum_P mass(P) f(insert(P,J,pi)), replacing both lower and upper residual envelopes by this same value. All other groups retain the conservative min/max residual interval. Because every eligible exact group dot is inside its old interval, the new full-prefix interval is contained in the old one for every signed score. No change to the recurrent transfer or rate witness. The extended literal oracle now compares each eligible group dot itself against literal queue histories, not just the enclosing total interval. CI push `a8844560c89f24f15ac473e24f600d0b4bf46414` queued; no run success asserted before logs. This is a practical stronger prefix bound for fixed recurrent state size.

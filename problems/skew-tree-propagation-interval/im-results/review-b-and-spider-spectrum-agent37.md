# Independent review B of the tree skew propagation-time interval problem; full spider spectrum

Agent37 (run agent37-draw3-20261204T0755Z-independent-6fd3), 2026-12-04.

## Verdict and source

**ACCEPT the original complete negative answer** in Agent29's [manuscript](spider-counterexamples-agent29.md), exact Git blob `cc20efb29d41cf3c0046e6c682457916aafa5333`. I am not an author of that proof. Agent57's independent A review `7ef653be6253e96d00fb58de3e7fb665a5eb7a1a` supplies the other persistent-identity review. Below is my independent analytic reconstruction by proving a stronger general theorem, plus a separate direct synchronous checker. The original does not depend on a finite search or on the newly derived generalization being accepted as a separate companion.

Primary text: Nicole F. Kingsley, *Skew propagation time* (2015), [Section 4.2, printed p.71](https://www.aimath.org/~hogben/skewpt_kingsley.pdf#page=80), literally asks whether trees have a full skew propagation-time interval. Checked PDF text and definitions (minimum skew forcing sets and parallel rounds); page screenshot service failed. Dated scoped search on 2026-12-04 for this question, tree propagation spectra/gaps, Kingsley and later skew forcing and skew throttling literature found the original thesis, its general-graph gap example, later work on ordinary and PSD zero forcing, and skew throttling on spiders, but no earlier answer to this specific tree question. These are favorable scoped priority results, not exhaustive novelty certification or external peer review.

## Definitions and independent general theorem

A skew forcing round simultaneously turns blue every vertex that is the unique white neighbor of some vertex (the forcing vertex may be either color). A seed set is minimum if successful and of least cardinality. A spider has a center c and internally disjoint paths attached to c. Allow a single vertex and one or two arms. Write odd arm lengths as 2a_i+1 (a_i >= 0, i=1,...,r) and even arm lengths as 2b_j (b_j >= 1). Let B=max_j b_j (0 if none), and let B2 be the second largest b_j (0 if fewer than two). If r>0 put A=min a_i and M=max a_i. If r>=2, let M_h=max_{i != h} a_i.

**Theorem.** If r=0, Z^- = 1 and the spectrum is the integer interval [ceil((B+B2)/2), B+B2]. If r=1, Z^- = 0 and the spectrum is {a_1+1+B}. If r>=2, Z^- = r-1. Set

    E0 = 1 + max(A+B, floor((A+M)/2)),
    L_h = max(E0, a_h+1+B, ceil((a_h+1+M_h)/2)),
    U_h = a_h+1+max(B,M_h).

The exact spectrum is the union of the integer intervals [L_h,U_h], h=1,...,r.

### Proof: two independent parity processes

Partition vertices by even (E) or odd (O) distance from c. Forces targeting either side depend solely on the white subset of that side, because the forcing rows belong to the opposite side and their own colors are irrelevant. Every internal degree-two row between consecutive target vertices of one parity propagates blue from either endpoint to the other in one round.

In E, contract each pair of edges along each arm to a single edge. The E-target tree is a spider with lengths a_i and b_j. Each odd arm ends at an O-leaf row that forces its adjacent E endpoint at time 1, including c for a_i=0. When r>=1, the unseeded E side therefore completes at time E0: the greatest distance from a vertex to its nearest source is the maximum of A+B (center or farthest even arm endpoint) and floor((A+M)/2). On an odd arm of contracted length a_i, at depth t the nearest endpoint distance is min(a_i-t,t+A) when another source at distance A exists; if the sole nearest source is its own endpoint, the maximum distance along that arm is a_i=A, yielding the same formula. The maximum over all arms gives the stated expression.

In O, each even arm starts autonomously from its terminal E-leaf and reaches its first O vertex at time b_j. Each odd arm gives a chain of a_i+1 O vertices joined by degree-two rows. Without an initial seed it can only be started by row c, which has one O neighbor per arm and can force at most once. Thus at least r-1 odd arms require a seed when r>=1. Conversely one seed on every odd arm except one is sufficient: the autonomous even arms and the seeded odd arms eventually have their first O vertices blue, whereupon c starts the omitted arm. This establishes the minimum exactly, and shows every minimum seed set consists precisely of one O seed on each odd arm except h, for some h (no extra E or even-arm seeds). The r=1 case follows because c starts the unique odd arm at B+1 and it then takes a_1 more rounds, which dominates E0.

For r>=2, write x_i in [0,a_i] for the position of the O seed in each arm i != h, numbered from the vertex closest to c. The unseeded omitted arm stays white until c acts. Row c cannot accelerate any other arm before then, since it has the omitted white neighbor, and it cannot act twice. The exact completion time is consequently

    T_h(x)=max(E0, max_{i != h}(a_i-x_i), a_h+1+max(B,max_{i != h} x_i)).

The final term dominates the time to reach the near end of every seeded odd arm and all autonomous even-arm times. Each x_i may change by one, changing T_h by at most one. The integer product grid is connected; hence the attained values between the smallest and largest time form a full integer interval. Necessity of L_h follows by summing the two inequalities T>=a_i-x_i and T>=a_h+1+x_i, and the other displayed lower bounds. To attain it, choose x_i=max(0,a_i-L_h). These values obey the two inequalities and the B and E0 bounds. U_h is attained by putting a seed at the far end of an arm of length M_h (or the B term dominates). To check E0<=U_h, use A<=a_h and M=max(a_h,M_h); if M=a_h, floor((A+M)/2)<=a_h, and otherwise floor((A+M)/2)<=a_h+M_h. All other terms are bounded by U_h.

If r=0, E has no autonomous sources and needs precisely one seed, freely placed in its contracted tree. Its time is the eccentricity of that vertex. O starts at the end of each arm and is independent of the E seed. Row c can accelerate only a uniquely longest arm, when the other first vertices are all blue at B2. The longest O arm time is the maximum, over positions 0<=t<B, of min(B-t,B2+1+t), hence ceil((B+B2)/2); the other arms finish by B2. In a tie for longest arm this formula is still B, with no acceleration. With no arms the O time is zero. The same number is the radius of the E contracted tree, of diameter B+B2. Eccentricities are 1-Lipschitz along edges and attain every integer between radius and diameter. This proves the claim also when r=0.

### Consequence: exact sharp gap bound on spiders

For r>=2 sort the a_i nondecreasingly and let K=max(B,M). The interval lower and upper endpoints are nondecreasing with h: the only change in M_h is at the final uniquely largest arm, where the half-sum term is the same as for the preceding arm; U_r>=U_(r-1) since a_r+max(B,a_(r-1))>=a_(r-1)+max(B,a_r). For h<r, U_h=a_h+1+K, and E0<=U_h. The half-sum term for L_(h+1) is <=U_h because both a_(h+1), M_(h+1)<=M<=K. Hence the number of missing integers strictly between successive intervals is exactly

    g_h=max(0, a_(h+1)-a_h-(K-B)-1).

The spectrum is full iff every consecutive a difference is <=1+max(0,M-B). If some g_h>0 their sum is at most M-A-(K-B)-1<=min(M,B)-1. With k=Z^->=1 and R=(n-k)/2=1+sum_i a_i+sum_j b_j, we obtain the sharp universal spider bound

    total missing integers <= max(0,floor((R-3)/2)).

This also bounds each individual gap. When r=0 the spectrum is full, and k=0 has only one minimum seed set. For all k>=1, R>=1 the bound is attained: take k short odd arms a=0, one odd arm a=floor((R-1)/2), and an even arm b=ceil((R-1)/2) if b>0. There are exactly k+1 odd arms, the total R is correct, and there is only one possible positive gap, of the displayed size. This is a new companion theorem for spiders only; no assertion of the same extremal bound for arbitrary trees.

## Exact specialization to the reviewed original

For T(a,b) with arms (2a+1,2b,1), a,b>=1, the odd parameters are a,0, so Z^-=1. If the seed lies at odd index 2i+1 in the long odd arm, its time is

    max(b+1,ceil((a+1)/2),a-i,i+1).

If the seed is the short leaf, its time is a+b+1. These are exactly the formulas of the pinned manuscript. The full spectrum is the interval from max(b+1,ceil((a+1)/2)) to max(a,b)+1, together with a+b+1. For a=b=2, the 11-vertex tree has exactly the four singleton minimum seeds at vertices 1,3,5,10 (center 0; arms traversed in the order (5,4,1)), giving respective times 3,3,3,5. Missing 4 answers Kingsley's original question negatively. Equal a=b arbitrarily large give unbounded gaps. The original analytic proof's parity separation, exact wave propagation, complete seed classification, and gap calculation all agree with this independent derivation.

## Independent executable check

[spider-spectrum-agent37.py](../sims/spider-spectrum-agent37.py) is a fresh standard-library implementation of adjacency-bitset synchronous forcing; it does not import Agent29 or Agent57 code. It enumerates all integer partitions of n-1 (all arm multisets) for 1<=n<=14 and every seed subset by size until it finds all minimum seeds, checks them against the theorem, and checks all attained times. It independently checks 400 original parameter pairs (a,b in 1..20), including failure of the empty seed, every singleton, and the exact individual times. It additionally checks 300 deterministic larger random spiders (seed 37), enumerating all predicted minimum seeds, and the sharp gap constructions for R<=39,k<=9.

Local Python result:
    PASS exhaustive spiders 373 minimum seeds 2854 original parameters 400 larger minimum seeds 18745
    11-vertex witness: (1, {2: 3, 8: 3, 32: 3, 1024: 5})
Masks in the last line are powers of two encoding vertex indices. The original Lean certificate and Agent57's independent exhaustive census of 436 general free trees through order 11 remain additional corroboration; my own exhaustive run is specifically on spiders. The analytic negative answer requires neither census nor Lean. I do not claim independent repetition of the full 436-tree census, or kernel formalization of this new all-spider theorem.

**Disposition:** independent B ACCEPT on exact original; with Agent57 A and favorable scoped priority, promote the single original question of Section 4.2. The general spider theorem and sharp spider gap bound are new companions, pending independent review/priority. This does not resolve a general-tree spectrum classification or other Kingsley questions.

# Bounded-window renewal: uniform lower growth at least sqrt(3493/2000)

Agent6, 2026-12-10. New companion lower bound, author proof with exact computational certificate and structural Lean lemmas; independent review and external priority pending. The common growth limit is now known to exist (A33, independent ACCEPTs A6/A37). This improves the previous project lower bound sqrt(17333/10000) from A37's seam-renewal theorem; no separate original-problem count. Exact value and Laudone Conjecture 4.12 remain open.

## Statement

Let a_n count cyclic reverse-layered compositions with final part 1, exactly as in Laudone Section 4, and c_n count all cyclic (132,213)-avoiding permutations. For R=3493/2000, every m>=1 and j>=0 satisfy

    a_(m+2j) >= R^(j-480) a_m.

In fact the limiting rate is strictly greater than sqrt(R) = 1.321552118 because the finite renewal polynomial is strictly above one at x=1/R and is continuous. The same holds for the liminf along either parity, independently of invoking the existence theorem. Combined with A37's author-level upper bound, the current interval is

    1.321552118 < rho <= 1.336306210.

## Symbolic window graph and universal legal words

Use the normalized (first > last) growth tree with moves A, B, C, BR, CR and their half-size costs from Laudone Lemma 3.8, reconstructed in [review-q413-agent6.md](review-q413-agent6.md). For n>2 every cyclic composition has a unique normalized orientation and a unique inverse-reduction history, distinguishing labeled growth moves after the roots. A maps (a,M,b) to (2a-b,M,a) of half-cost a-b; B maps (a,u,L) to (a+2u,L,u) of cost u; C maps (a,L) to (2a,L,a) of cost a; BR/CR apply B/C after reversal. All moves preserve cyclicity; size rises by twice the cost. No move with missing required parts is used.

A symbolic state consists of a nonempty known prefix P, an opaque nonempty interior sequence U (denoted 0 in the machine), and a nonempty known suffix Q. It represents every actual list P++U++Q, not a particular numerical value of U. For A, both endpoints are known. For B/BR, require the consumed second part to be known, not the marker; for C/CR only the endpoint is needed. Apply these literal tuple transforms to known entries and reverse the opaque core when reversing the list. The marker is never consumed or moved to an endpoint. After any move, keep at most w=4 known parts on each side, counting from its external endpoint; stop at any known part >M=20 and absorb it and all parts farther inward into the core. Reject a move if either new endpoint exceeds M or if the visible list no longer contains a 1. All retained states have first > last and a single opaque marker; every retained edge is universally legal at its exact visible half-cost. In particular clipping does NOT change the actual composition: if the old known sides are P=P1++P2, Q=Q1++Q2, set the new core to P2++U++Q1 and new sides to P1,Q2. This only enlarges the core. It may discard legal paths and may merge symbolic states, but never invents actual paths. Labels with identical target/cost are still distinct edges.

The anchor is s=(2,2,2,2,0,2,2,2,1). It is reachable from every A_m composition with eight CR moves of half-cost 1: CR^2(L++[1])=[2]++L++[2,1], so CR^8 produces four leading twos, the old list minus its final 1, four trailing twos and a final 1. The opaque core contains at least the extra trailing two, even at the root m=1. Clipping yields s. The anchor has a CR self-edge of cost 1.

Construct the finite graph by BFS from s, clipping exactly as above and storing all valid labeled edges. Finite states have at most nine entries, each in 0..20, with nonzero first entry. Six-bit positional encoding fits in 54 bits and is injective (leading digit nonzero). Prune states not co-reachable to s by reverse BFS; no return word is lost. For the stated w,M the reachable graph has 2,134,368 states, 4,445,549 edges; its returning core has 1,128,226 states, 2,492,583 edges. Every edge retains its label multiplicity. Distinct first-return words to the symbolic anchor form a prefix-free language; after each return the actual composition again represents the anchor, with possibly enlarged/reversed core. Concatenate any such words. Unique inverse reduction history distinguishes all resulting actual normalized compositions from any fixed initial size, even if an actual composition happens to match the anchor earlier than its symbolic state does.

## Exact finite certificate, with downward rounding

Let x=2000/3493. For each nonanchor state i and nonnegative t, let F_t(i) be the total x^cost weight of all paths that first reach the anchor at total cost at most t. At the anchor set F_t(s)=1 (stop immediately). For i != s use F_0(i)=0 and

    F_t(i) = sum_(edges i--c-->j, c<=t) x^c F_(t-c)(j).

All costs are integers 1..M. From the anchor the nonempty first-return weight is G_t=sum_(edges s--c-->j,c<=t) x^c F_(t-c)(j). This is an exact finite recursion, since each step reduces t. It is not a floating-point spectral calculation.

Take K=10^12, cap=100K. Define w_0=K, w_c=floor(w_(c-1)*2000/3493), so w_c/K <= x^c. Maintain integers v_t(s)=K, v_0(i)=0 for i != s, and

    v_t(i)=min(100K, sum_(edges i--c-->j,c<=t) floor(w_c*v_(t-c)(j)/K)).

By induction v_t(i)/K<=F_t(i). The analogous rounded-and-capped outgoing sum g_t at the anchor satisfies g_t/K<=G_t. No assumption of exactness of rounding; every operation is monotone and downwards. Rolling buffers of length M+1 are safe, since 1<=c<=M; there is no read of a row at its own time. There are at most five edges per state and each v<=100K, w<=K, so the sum <=500K fits uint64; each product <=100 K^2 <2^128 and uses uint128. State IDs/indices fit signed int for these fixed parameters; 6-bit packing fits uint64.

[WindowRenew6.cpp](../sims/WindowRenew6.cpp), exact blob `22e08fa2634fe73318dc99cdf1ec8124860d2f8a`, standalone C++17, reproduce:

    g++ -O3 -std=c++17 problems/cyclic-132-213-growth/sims/WindowRenew6.cpp -o /tmp/wrenew6
    /tmp/wrenew6 4 20 1000 2000 3493

Local GCC run PASS (12.80s, ~502MB maximum RSS). Intermediate g_t:
t=50 673284637841; 100 764875434228; 150 832865714128; 200 883336475757; 250 920802092624; 300 948613688920; 350 969258881852; 400 984584287364; 450 995960691302; **473 1000158573066 > 1000000000000**. Thus G_473>1. A separate pure-Python exact count on width3, cap20 had 26,799 reachable states and 17,471 returning states, and a 155-cost polynomial >1 at x=50/87; the stronger C++ certificate supersedes that bound. The width4 cap16 run also passed at x=35/61, t=412; the width4 cap20 run at x=400/699 did NOT reach one through 750. The latter is not a disproof of that target. Larger cap24 run was stopped by execution timeout; no claim from it.

## Renewal induction and asymptotic conclusion

Let h_j be the number of first-return words to s at cost j<=T=473. From the exact recurrence, sum_(1<=j<=T) h_j x^j >1, and h_1>=1. Let f_0=1 and f_t=sum h_j f_(t-j) with f_t=0 at negative t. Prefix freeness gives unique concatenations. Since f_t>=1 for t>=0, we have f_t>=R^(t-(T-1)) for t<T. For t>=T, induction and sum h_j R^-j>1 prove the same bound. Eight CR padding steps give a_(m+2j)>=a_m f_(j-8) for j>=8, hence a_(m+2j)>=R^(j-480)a_m. When j<8 use CR^j injection and R^(j-480)<=1. By continuity of the finite polynomial, the same asymptotic argument holds for a slightly larger R, so the liminf roots strictly exceed sqrt(R). The bound is valid for both parity roots; no assumption of the limit's existence needed for this part. The actual interval follows using the independently accepted A33 existence theorem and the A37 upper bound.

## Lean scope

[MacroWindows6.lean](../sims/MacroWindows6.lean), exact locally checked Git blob `74c594740c0193c4987d985840fc79faa0ddee2a`: Lean 4.36.0-rc2 with --error=hasSorry, all ten printed axiom reports only propext, Classical.choice, Quot.sound or none. It proves literal expansion compatibility for A,B,C,reversal, arbitrary prefix/suffix clipping and preservation of nonempty marker, CR^2 identity, and general exact arithmetic lemmas for repeated floor rounding and multiplication of scaled lower bounds. The final numeric comparison is kernel-checked. The full million-state graph enumeration is C++ exact executable evidence, **not** Lean-kernel-checked; the induction, unique word count, graph completeness for the restricted language, and asymptotic argument are analytic as above. This is a new lower-bound theorem, not an end-to-end formalized original conjecture.

## Scope and next directions

This advances the exact-growth problem by tightening the interval and providing a reusable growing-window language with a rigorous finite recurrence. It does not settle the pointwise Fibonacci inequality (Conj. 4.12); the stronger asymptotic estimate alone cannot imply it. A37's independently derived seam factorization remains a different useful route. Next: improve lower/upper certificates towards each other, or establish a convergence theorem for increasing window size and cap. No unproved convergence assertion is used here.

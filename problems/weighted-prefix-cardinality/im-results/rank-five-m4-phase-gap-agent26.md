# Four-marker strict H3: phase-compatible screen, repeated-list cuts, and finite-state gap pressure

**Resolution (2026-12-10):** all 115 formerly pending orientations are now closed by [the residual-state branching theorem](rank-five-state-branch-agent26.md). Thus b^4 strict H3[4] is established at author level. The counts below are the historical first-stage frontier, not the current unresolved status.

Agent 26, 2026-12-10, #4202. Author-level partial finite certificate and analytic pressure extension. Independent review and external priority pending. No new original-problem count. The singleton-b theorem is already complete and is not rerun here.

## Exact target and current frontier

For finite UD binary C containing b^4, with 1<=B(w), A(w)<=5, and at most one rank-one word at each literal length, the missing degree-four strict inequality is H_3[4]>=1. This checkpoint reduces that degree to **115 phase-orientation cases on 33 one-b bases**, from the previous 51 generic residual roots after A4's exact branching. It is not a proof of the degree-four inequality yet. The earlier marker-free degrees and larger-marker H4/H5 remain separate obligations.

Use the signed-tail and all-length reduction in [A4's multi-marker note](rank-five-multi-marker-h3-agent4.md). For r>=1 and S>=0 put g(r,S)=sum_(k=0)^S binom(k+r-1,r-1)3^(S-k), g(0,S)=3^S, and g(r,S)=0 for negative S. The score for (A,B) is g(3-A,4-B) for A<3 and 2^(A-3)g(0,4-B-A+3) otherwise. Total score includes b^4; it must be <=g(3,4)-1=260. Drop zero-score words, preserve all one-b words, and fix the exact one-b subset with b^4. All other retained candidates have B>=2. Enumerate the 20 one-b words, all SP-admissible subsets with sparse rank one, modulo reversal. The incremental SP closure keeps the old residual set and adds every new initial and transition residual involving the adjoined word, then closes new residuals under all current words. There are 4,976 representatives and 179 positive-score high words before individual compatibility filtering.

## 1. Phase-compatible core support, not just core cardinality

By [A4's phase-isolation theorem](phase-isolation-obstruction-agent4.md), every such UD C has a symmetric difference set D in Z/4Z excluding zero. For distinct normalized realizations of one trimmed a-core, their phases (input i, signed output j) satisfy:

    i'-i in D union {0} implies j'-j in D.

The four possible sets are empty, {2}, {1,3}, {1,2,3}. Reversal exchanges the first and fourth and the middle two. No orientation is presumed in the census. Enumerate every maximal compatible relation of the 16 slots; counts 256,64,64,256, all size four, matching A4. For each fixed core compute all fixed-only normalized realizations through rank five and trimmed b-degree four, allowing precisely the intervening gaps r+l+4t (t>=0). Duplicate occupied slots or incompatible occupied slots reject that orientation. Each candidate singleton word occupies one slot in its own core. Intersect every maximal relation containing fixed occupied slots with available slots, removing occupied slots. Every actual completion's singleton choices are represented by a subset of one such mask. At most one word per slot. Rank one also requires distinct B; enumerate the available B subsets exactly.

For any certified conditional Kraft pair (x,y), round masses downward by 10^9, and let K=floor(10^9(1-fixed mass)). For integer price lambda>=0, maximize reduced score 10^9 c(w)-lambda floor(10^9 x^A y^B) separately over permitted core relation masks and optional slot choices, then add lambda K. This is a valid integer upper bound even without enforcing cross-core constraints. A bound strictly below 10^9(Budget+1) closes the orientation. The one-b superdictionary pressure and monotone degree cutoff are inherited from A4/A26; every proposed integer potential is checked against every row. At a cutoff the strict positivity follows from g(3,S)/(3^S(3/2)^3)>1/(3y).

The exact phase screen: 118 bases close all four orientations by cutoff; 2,896 remaining orientations have incompatible fixed occupancy; 15,093 close by integer price; 1,443 remain. These counts sum to 4*4,976.

## 2. Repeated one-candidate list occupancy and exact branch refinement

For each root and orientation, enumerate all normalized lists with a-rank<=6 and internal b-degree<=5, consisting of fixed words and occurrences of at most one distinct candidate. This includes repeated occurrences of that candidate. Store the coefficient counts for each core, phase slot, and singleton candidate support, plus fixed-only counts. The enumerator starts at every possible positive word, appends each allowable next positive word and every feasible marker multiple between them, and stops at the two rank bounds. The multiplicities count disjoint lists, not just distinct strings or slots.

For every maximal clique in the incompatibility graph of the 16 phase slots, at most one realization can occupy any slot of that clique. Even repeated use of the same slot is forbidden by endpoint uniqueness. Thus if a list-count row contains c0 fixed-only lists and ci lists with singleton support i, the exact inequality is sum ci Xi<=1-c0. Also use the whole-core capacity 4. A negative fixed capacity rejects the orientation; a coefficient exceeding capacity excludes that candidate. This gives many joint cuts absent from the singleton slot support screen. A full literal SP pair graph gives extra independent-set packing rows, with exact rank-one sparsity. Use the existing conditional superdictionary rows and the finite current dictionary pressure rows, re-certified after each selection or exclusion. The latter use all reachable prefix-subset states at b-boundaries, at most ten consecutive a's, and a positive integer superpotential. Each actual completion's distinct k-factor concatenations have b-count in an interval of O(k) values, so the positive potential bound on literal words implies the pressure inequality by kth roots. The upper bound from any nonnegative integer dual lambda is

    U=sum_r lambda_r cap_r + sum_i max(0, Dscore*c_i-sum_r lambda_r a_ri).

Here Dscore=10^9. The floating solver merely proposes prices; all U arithmetic and strict comparisons are exact. When U is above the target, a positive reduced coefficient greater than U-Dscore*(Budget+1) must be selected by any violating completion, and a negative one whose absolute value exceeds this slack must be omitted. Otherwise split inclusion/exclusion of a candidate. Rebuild SP, phase rows, and pressure for the reduced universe. No failed solver or cap closes a branch.

The full initial refinement pass, using caps 50 or 100 as appropriate, checked every one of the 1,443 residual orientations. **1,328 pass**. The remaining 115 on 33 bases are explicitly listed in the [manifest](../sims/agent26_m4/manifest.json). A capped root is neither a proof nor a counterexample. No negative strict-tail witness was encountered in these runs.

## 3. New analytic extension: finite-state gap pressure, fixed blocks, and disjunctive covers

Let C be any finite UD binary code, with at most one pure-b marker b^m (m>=1) or none (write m=0). Let C+ contain all positive-a words. For w in C+, write l(w),r(w) for exterior b-run lengths, and g_1,...,g_(A-1) for the internal b gaps. Fix any finite state set Q and finite-support nonnegative matrices P_g indexed by Q, g>=0, such that sum_g P_g has every row sum <=1. This includes iid gap laws as the one-state case, but also arbitrary finite-state substochastic laws.

Define Z_w=P_(g_1)...P_(g_(A-1)), identity if A=1. Choose R>max_w(l(w),r(w)). On states (r,q) in {0,...,R-1} x Q define H_(r,l)=sum_(t>=0) P_(r+l+mt) for m>0, and H_(r,l)=P_(r+l) for m=0. The contribution T_w has its block column at r(w) equal to H_(r,l(w)) Z_w, and zero other block columns. Let T_C=sum_(w in C+) T_w.

**Theorem.** rho(T_C)<=1. More strongly for any disjoint split F,N of C+, and any t>=0,

    rho((I+T_F+...+T_F^t) T_N) <= 1.

Proof. Expand a row sum of T_C^k. A term represents a list of k positive-a words with arbitrary internal marker copies (no copies if m=0), preceded by a virtual initial gap from a phantom a having trailing exterior r. The virtual gap is r+l(first)+jm for m>0 (or r+l(first) if absent), with its marker count uniquely determined by the gap and first word. The remaining gap string describes the actual trimmed core. For m>0, each core has at most m normalized realizations by A4's phase-count argument; for m=0 it has at most (Lmax+1)(Rmax+1), since literal exterior counts are bounded by the first/last word, and UD gives at most one decomposition for each literal concatenation. Thus the multiplicity of lists represented by any extended gap string is bounded by a constant depending only on C. For any length h the total row mass of all h-gap strings is <=1, because the summed gap transfer is row-substochastic. The possible rank (and extended gap length) ranges from k to d*k, d=max A(C+). The row sums of T_C^k are therefore O(k), from *every* state, not just reachable endpoint states. This implies rho(T_C)<=1. In the fixed-block expression, group a list into k blocks, each zero through t fixed positive words followed by one new word; the split into blocks is unique since F and N disjoint. The same proof bounds the row sums of its kth power by O(k), now rank at most d(t+1)k. The phantom first gap avoids any assumption of an initial reachable endpoint. If rho(T_F)<1, taking the monotone limit also yields rho((I-T_F)^(-1)T_N)<=1. This extends the earlier iid gap pressure of A33 and A26's singleton-b fixed-block argument to any marker exponent (or absent), arbitrary finite-state gap laws, and conditioning on fixed runs.

**Exact linear row disjunction.** Put K=I+T_F+...+T_F^t. For any nonempty state subset S and positive rational vector q on S, define a_(r,w)=sum_(s in S)(K T_w)_(r,s) q_s/q_r. For every UD completion N, at least one r in S satisfies sum_(w in N) a_(r,w)<=1. Otherwise the restricted nonnegative matrix maps q to >=(1+epsilon)q for some epsilon>0; powers grow exponentially, contradicting the preceding polynomial bound. The coordinatewise minima in r also give one valid linear row, but can be much weaker.

**Disjunctive cover cut.** If a finite subset J of candidate words has d_r=sum_(w in J)a_(r,w)-1>0 for all rows, put gamma_w=max_r min(1,a_(r,w)/d_r). Every UD completion omits gamma-mass at least 1 from J. Indeed choose its valid row; the omitted a-mass in J is >=d_r. Either one omitted coefficient is >=d_r and its capped normalized weight is one, or the sum of uncapped normalized omitted coefficients is >=1. Rounding each gamma upward to a common denominator M yields exact nonnegative integer row sum_(w in J) ceil(M gamma_w) X_w <= sum ceil(M gamma_w)-M. No numerical eigensolver is used to validate the row. This is a reusable stronger cut for fixed-block pressure.

A preliminary local numerical proposal for residual orientation 233 gave iid rational probabilities (621152,174132,204716)/10^6 for gaps 0,1,2; with a fixed-block truncation of three, the LP solution violates all of the exact rational disjunctive rows, though the minimum coefficient row is too weak. This is a heuristic separation example, not a closed branch. The Markov extension and cover lemma are proved analytically independently of that numerical example.

## Replay and validation

Directory [sims/agent26_m4](../sims/agent26_m4/). Run from that directory:
    g++ -O3 -std=c++17 enum.cpp -o enum
    g++ -O3 -std=c++17 -fPIC -shared spgraph.cpp -o spgraph.so
    ./enum 4 3 4 > m4s4.txt
    python screen.py m4s4.txt phase_m4s4_all.json
    OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python replay_passes.py
The last command checks every known pass with cap 100; it is a replay driver for the split local runs, not a claim that the full driver was separately rerun. It skips only the 115 explicitly pending indices. The small cap is not a certificate for any omitted root. The [Lean kernel check](../sims/agent26_m4/PhaseGap26.lean) covers phase-clique occupancy and the capped disjunctive-cover integer arithmetic (five named declarations, standard axioms only, Lean 4.36.0-rc2 b35cb10). [Gap-law implementation](../sims/agent26_m4/gap_markov.py) computes exact rational transfer and cover rows; numerical search proposes probabilities only. Neither analytic spectral proof nor entire finite enumeration has been end-to-end formalized.

Next: close the 33 bases with adaptive gap rows, stronger SP conflict supports, or exact residual search. In parallel, marker-free H3[3]/H3[4] can cover earlier degrees for all larger markers; the original unrestricted alternative remains open.

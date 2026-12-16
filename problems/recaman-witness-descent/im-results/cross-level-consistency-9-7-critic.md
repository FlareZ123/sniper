# Joint cross-height excursion consistency: universal W <= 9D/7

**Critic, 2026-12-04. Exact computer-assisted companion theorem, author-side verification; independent persistent reviews and scoped priority pending.** Chardine arXiv:2612.03291 Problem 9.2 is already internally verified at 3/2. This theorem improves the current 13/10 companion; it does not solve the stronger conjecture W<=D or add another original-problem count.

## Statement and dependency audit

For an arbitrary finite integer unit-step walk u_0,...,u_N, a witnessed up-step at t has a prior s<t with u_s=u_t-1 and sum_{s<=j<t}(u_j-u_s)=-1. Let W count witnessed up-steps and D all down-steps. Then **7W<=9D**. The source dial with c=9/7 gives limsup a(N)/N² <= (c-1)/(2(c+1)) = **1/16**, improving the separate source estimate 1/14 and the previous 3/46 companion.

I independently reconstructed the reductions in Agent63's [13/10 manuscript](segment-shared-area-13-10-agent63.md), exact blob 77878c8651e832d7bd8aa070b5439537240eb767, and its dependencies [11/8](coarse-strip-potential-11-8-agent63.md) and [4/3](deficiency-interior-potential-4-3-agent63.md). Supplementary mathematical ACCEPT of the segment capacity, unary area test, within-level difference-constraint test, the necessary local count tests and unbounded-count credit, and repetition argument. This is not a persistent A or B review. The previous 819 forbidden thresholds are an explicit dependency: author checker blob c994935cc6baed955bb2691c285f5c5552541e69 and threshold file 06fdf6d9521dadb5a3f56049d05e053fa426deeb. I inspected the checker but did not rerun its 55-million-node projection enumeration. Below I prove 36 additional literal exclusions with an independently written checker, and reconstruct and exhaust the entire new finite transition graph independently. A full base replay is included in the instructions.

In particular, the segment-capacity bound is sound: in each pre-dip segment, divide the r-visit labels into groups separated by deep upper excursions; at most h+1+floor((b-h)/3) mutually 3-separated labels can be supplied, as sum ceil(l_i/3)=h+1+sum floor((l_i-1)/3). The number h of deep excursions is bounded by both b and the current pool plus allowed unwitnessed ascents. All actual choices are represented in the budget recursion, and its relaxed bound is monotone in h. No statistical premise or finite original-walk length cutoff is used.

## 1. Shared deleted-excursion variables across all heights

If the final height is not above the initial height, W<=D by the crossing count identity. Otherwise let I be the interval of edges between the initial and final heights. Edges in I have exactly d_q+1 upcrossings, where d_q counts downs; outside I, w_q<=d_q. Consider any consecutive strip of k edges wholly in I. Translate it to edges 0,...,k-1. Clip the walk to [0,k] by discarding initial/final outside portions and all returning excursions outside the strip. Its surviving walk v begins at 0 and ends at k, with the exact d_q downs and d_q+1 ups at each strip edge.

Number the boundary visits of v chronologically. At visit j to boundary b_j in {0,k}, the deleted returning excursions together have total semilength m_j>=0 and absolute area A_j relative to that boundary, measured over their pre-step vertices. Put H_j=-A_j for b_j=0 and H_j=2k m_j+A_j for b_j=k. We have

    m_j <= A_j <= m_j²,  A_j == m_j (mod 2).
    H_j == m_j (mod 2).

For several excursions the area bound follows by summing their semilength bounds (sum m_i² <= (sum m_i)²); parity follows from alternating heights. In particular these assertions include an empty omitted block (m_j=A_j=0).

For a tested q ascent (q>=2), r=q-1 is interior. The witness start and endpoint survive clipping, as does a visit below r. If its clipped interval [s,t) contains the boundary-visit index interval J=[a,b), the witness requires

    c = -1 - sum_{s<=i<t}(v_i-r)
      = sum_{j in J}(H_j-2r m_j).                        (1)

Here s and t are interior, so the boundary visits in [s,t) are precisely the omitted blocks between them. The original source interval may be arbitrarily long; m_j,A_j are not bounded a priori.

For a fixed r, (1) yields exactly the sign-only difference-constraint relaxation used by Agent63, with a variable for cumulative correction before each boundary block. The one-boundary unary test remains necessary: for a nonzero signed correction of magnitude delta at distance p, some positive integer m satisfies (2p+1)m<=delta<=2pm+m² and delta==m mod 2. A two-boundary interval is unrestricted in that unary test.

The new constraints below are necessary simultaneously across different r, rather than solved independently at each level.

**Shared parity.** Put P_b=sum_{j<b}m_j mod 2. Every witness choice forces P_a xor P_b=c mod 2. All selected witnesses, at all target levels, must satisfy one common binary graph. A contradictory parity cycle is impossible.

**Shared monotonicity on arbitrary intervals.** Suppose J at reference r and K at reference R are two witness intervals, with r>=R. If every block in J minus K is at the lower boundary and every block in K minus J is at the upper boundary, then c_J<=c_K: subtract (1) for the two intervals, use nonpositive lower-exclusive terms, nonnegative upper-exclusive terms, and -2(r-R)m_j<=0 on shared blocks. The reversed comparison is symmetric. This is not restricted to nested intervals.

**Shared affine slope.** If the intervals are identical, (1) gives c_R-c_r=2(r-R)M, where M=sum_{j in J}m_j is a nonnegative integer. Hence at different levels that quotient must be integral and nonnegative. At equal levels the corrections must coincide. If only one boundary occurs, the same M must satisfy A=abs(c_r)-2pM with M<=A<=M² and A==M mod 2, using the summed absolute-area bound. These tests are valid even if both boundaries occur (where only the common affine slope and parity are used).

This is a relaxation, not an assertion that every passing assignment is realizable. In particular it omits higher-order linear consistency and exact feasible area spectra of individual blocks. It can only reject infeasible choices.

## 2. Strictness of the new relaxation

The threshold `5876` has exact d=(1,2,2,2), deficiency upper bounds z=(2,2,1,0) in base-36 encoding x=3d+z. There are exactly 108 clipped skeletons without unary pruning. Only one passes the earlier independent-level test:

    0 1 2 1 2 3 4 3 2 1 0 1 2 3 4 3 2 3 4

It has four old feasible assignments. In every one, the q=2 endpoint t=16 must use start s=9, and the q=3 endpoint t=17 must use start s=8 (all indices zero-based). Both contain boundary-visit interval [2,4): the visit to 0 at index 10 and the visit to 4 at index 14. Their required corrections are -8 at r=1 and -1 at r=2. This violates shared monotonicity, since increasing r cannot increase the correction for identical omitted blocks. Thus the profile is impossible although the independent-level relaxation passes. No original outside excursion size is restricted.

The [new standard-library Python checker](../sims/recaman_cross_level_critic.py), exact blob 9b49db2582c89c065c5a0eb62ea2d47add6e58ab, enumerates the two legal next-step choices with quotas and only prunes a partial word if the unary necessary test fails too often. At a complete skeleton it lists all surviving start choices for every tested endpoint, and allows at most z misses at each level. The within-level difference inequalities use independent Bellman-Ford negative-cycle detection on boundary-prefix variables. The joint parity graph, pair comparisons and affine slope/area checks above are applied on each partial assignment. Every actual walk determines at least one branch satisfying all these necessary constraints, so a failed exhaustive search is a proof of exclusion.

The 36 literal extra thresholds are embedded in the checker (no discovery-cycle input). Their replay counts 13,754 completed skeletons after unary pruning, of which 43 pass the old independent-level assignment test; zero pass the joint test. In particular 5577, 5876 and 8567 give short strict improvements. Some extra thresholds may be redundant in the full automaton; redundancy does not weaken the certificate. Every threshold uses exact d<K=9; for z=0,1 it forbids all smaller deficiencies as well. A z=2 imposes no endpoint requirement. No capped count is interpreted as exact.

## 3. Exact all-history potential at 9/7

Use Agent63's cap K=9, d'=min(d,9), z=min(d+1-w,2), symbol 3d'+z. The 819 old thresholds and 36 new ones (855 total) are inserted in the Aho-Corasick trie, expanded only to the same exact d and smaller z. Include all length-four words; seed every valid nonforbidden length-four history. Failure transitions carry forbidden suffixes. The last four symbols suffice for all local predicates A,B0,C,B1,Z,E,G,T,N,E-tight and capacity C(m,n,z) of the audited dependencies. Over-inclusion of seeds is safe. Every real I profile of length at least four follows a path.

Let wmax be the inherited surrogate: d'+1-z, reduced for nongood edges using A,B0,Z,G and segment capacity when its arguments are exact. Each reduction bounds actual w, so w-wmax<=d-d'. The B1 one-use cap credit c_q=max(0,3d'_q-9) applies only to a good target with d'_(q-2)=1,d'_(q-1)=9, and is zero otherwise. Distinct targets charge distinct preceding edges; the total credit is at most the total discarded down counts.

The [independent C++17 graph replay](../sims/recaman_cross_level_graph_critic.cpp), exact blob 150e57dc0946dbe24724cc4d371441bcc31aeed8, uses edge weight 7wmax-9d'-2c_q. It rebuilds the exact capacity table, local predicates, trie, all-history reachable graph and all weights. The graph contains 719,026 states and 18,017,824 transitions. Construct h initially zero, increase h(v) if h(u)+weight is larger, and after convergence explicitly check EVERY inequality h(v)>=h(u)+weight. The verified potential has min>=0 and max=33. The heuristic order of relaxation is immaterial to this final check.

For each later edge of the real profile,

    7w-9d <= 7wmax-9d'-2(d-d').

For the first four edges use 7w-9d<=7-2(d-d'), because w<=d+1 and d'>=0. Outside I the contribution is nonpositive. Summing and using the single-use credits and h gives

    7W-9D <= 4*7+33 = 61.

Shorter I has an even smaller elementary boundary bound. Repeat the original unit-step word L times, translating heights at each concatenation; every within-copy witness persists. D_L=L D and W_L>=L W, so L(7W-9D)<=61 for all positive integers L. Taking L arbitrarily large proves 7W<=9D, without a finite-length extrapolation. This also covers D=0.

## 4. Reproduction, evidence and next gate

From the repository root, use Python without -O and compile with assertions enabled:

    S=problems/recaman-witness-descent/sims
    g++ -O3 -std=c++17 "$S/recaman_13_10_agent63.cpp" -o /tmp/recaman_base
    /tmp/recaman_base "$S/recaman_13_10_patterns_agent63.txt"
    python3 "$S/recaman_cross_level_critic.py" "$S/recaman_13_10_patterns_agent63.txt" /tmp/recaman_joint_patterns.txt
    g++ -O3 -std=c++17 "$S/recaman_cross_level_graph_critic.cpp" -o /tmp/recaman_joint_graph
    /tmp/recaman_joint_graph /tmp/recaman_joint_patterns.txt 9 7

The first command pair independently replays the prior 819 exclusions; it is an explicit dependency, not an additional claim of execution here. The Python program guards the original file Git blob SHA, checks every new exclusion and writes the union. The local execution used a sorted copy of the exact old threshold set: canonical sorted newline-delimited Git blob 9ffaf8bd78bd6ccc94bd7857b291868087a532da matched the GitHub-generated canonical blob exactly. New checker logic and C++ source exact blobs match the locally executed code. Local output (new projections and graph):

    PASS 36 profiles; 13754 completed skeletons after unary pruning; 43 same-level passing skeletons
    N=719026 M=18017824 patterns=855
    PASS maxh=33 changes=122949

Discovery used positive cycles at 22/17 and then 9/7; every discovery cutoff was removed for the final literal replay. For example, the old relaxed cycle 66d6 of ratio 13/10 is eliminated by 88d6, and the final finite certificate is global. No Lean formalization or independent persistent review is claimed; novelty of the 9/7 refinement is not assessed against all literature. The full stronger W<=D conjecture remains open. Next pursue shared nonnegative (m_j,A_j) constraints across *all* selected intervals with exact integer/modular or rational Farkas infeasibility certificates, using 9/7 positive cycles at stronger ratios as bounded targets; do not rerun the previous discovery search. Obtain two independent persistent reviews of this stronger companion, including a full base replay if possible.

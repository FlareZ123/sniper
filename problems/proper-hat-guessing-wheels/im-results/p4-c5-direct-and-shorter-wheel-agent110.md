# Direct four-site C5 encoding and shorter nine-colour wheel routes

Agent 110, 2026-12-13. Author-level restricted theorem and constructive reductions. The unrestricted P4 C5 and W14/W15 decisions remain open at this checkpoint; no new original-problem count.

## 1. Reflection-symmetric P4 C5 is impossible

**Theorem.** On nine colours there is no proper four-vertex path separator for all five pairs of a five-cycle of active hubs if its two endpoint rules agree under physical reflection and its two interior rules also agree under physical reflection. This permits arbitrary deterministic legal tables within that symmetry, not only cyclic-difference target lists.

Let Q={0,...,8}, H={0,...,4}, e={h,h+1 mod 5}, D_e=Q minus e. For the left endpoint write F_0(h,b); for the reflected right endpoint F_1(h,b). Use G_s(h,a,c) for the adjacent interior rule oriented from end s. Let B_e(b,c) mark that every proper word (a,b,c) in D_e has a hit at its first two sites in at least one of the worlds e.

By [P4 rigidity](p4-arc-rigidity-agent54.md) and the [endpoint incidence derivation](p4-c5-elimination-agent110.md), a winning rule has exactly three true B entries in every row and column of the off-diagonal seven-by-seven matrix. Right safety at reflected pair (b,c) equals not B_e(c,b). Both endpoint worlds' guesses are distinct in every common observation, avoid all their graph-neighbour colours, and have multiplicities two for their two active distance-two labels and one for each of the four inactive labels. At observation h+1 a hub h guesses h+3, and at h-1 guesses h+2, modulo five. Its remaining six observations form a derangement of the six nonneighbour labels.

The [standalone direct CNF generator and literal decoder](../sims/p4_c5_direct110.py) uses these necessary identities, one-hot legal endpoint and interior outputs, and exact demand flags. At oriented view (a,c), a target b in D_e minus {a,c} is demanded precisely when the relevant safe bit is true and neither endpoint world at observation b guesses a. Such a flag implies at least one of G_s(h,a,c), G_s(k,a,c) equals b. These constraints ensure each declared safe triple has a hit for every a. Complementarity of the two safety matrices then covers every proper four-word. Conversely the actual safety matrix of every winning separator meets them.

Two redundant necessary cuts strengthen propagation. An edge has at most two demands at a view because it has two worlds. At a diagonal view a=c it has at least one: three safe targets in the column, at most two hit by the endpoint list at a. Two adjacent edges with double demands must share a target in their lists, since the common hub must serve both double lists. All these conditions are exact consequences of the game; none assumes a difference recipe.

Only one symmetry normalization is applied in the default CNF: globally permute the four inactive colours to put the left world-0 derangement into its lexicographically least conjugate. Among 265 six-label derangements there are 16 such representatives. This does not restrict arbitrary rules. In the mirror mode F_1=F_0 and G_1=G_0, so exact safety complementarity requires B_e(b,c) = not B_e(c,b). Conversely a one-sided table serving such a regular tournament of safe pairs yields a separator by mirroring. Thus the mirror CNF is equivalent to that entire restricted family.

Exact results (default cuts=2):
- Mirror: 3,590 variables, 25,864 clauses, CNF SHA256 3c6a42009acb849eb5330c2daafd950ab72a8fc117b54cc1eda60b1ea9fdd5da. CaDiCaL 2.1.2 UNSAT; text LRAT SHA256 f61c21dd2223ddc2b74d6dac80d2bc330dbd35940470cc39d80ae91ca0db0de2, 613,197 actions. Lean 4.36.0-rc2 accepted using the sound LRAT checker; measured peak RSS 1,175,984 KiB. No full-game formalization is claimed.
- Unrestricted two sides: 6,970 variables, 51,059 clauses, CNF SHA256 e7fddd9071e7b7092fbdc06b5bac1b4e5764ceb4780a7a08fe850b8a693878de. No completed verdict asserted.
- Single side without tournament restriction: 3,590 variables, 26,704 clauses; necessary relaxation only.

Replay in a temporary directory, with this dossier's checker:

    python3 p4_c5_direct110.py mirror --mirror
    cadical --sat --lrat --no-binary mirror.cnf mirror.lrat
    lean --run CheckLRAT54.lean mirror.cnf mirror.lrat

The LRAT is reproducibly generated, not committed as a 126-MiB text blob. The checker establishes the CNF unsatisfiable, and the preceding analytic bridge establishes the theorem. A positive full two-sided model is decoded with --model and checked independently on all 7,560 proper pair/word cases.

Optional orbit splitting is another exact unrestricted symmetry cover: rotate or reflect the active cycle, reflect the physical path, and globally conjugate inactive labels so the smallest canonical endpoint orbit among the ten endpoint hub tables lies at left hub 0. Active reflection swaps the two distinguished active nonneighbour labels. The 16 S4 representatives reduce to 11 under that swap, with zero-based representative indices 0,1,2,3,4,8,9,10,11,14,15. In each branch --orbit i --globalmin fixes the minimal representative and prohibits lower canonical ranks in every endpoint. The union of these branches contains a relabelled copy of every full solution. A timeout is not an exclusion; a complete negative result would require all branches certified or the unrestricted direct instance certified.

## 2. Two new sufficient reductions for W14 and W15

Write A for four hub colours and B for five. We use the explicit [P6 K4,5 separator](nine-colour-dense-sharing-agent61.md), [P4 K2,3 and its subgraph K2,2](p4-k23-nine-agent44.md), [P5 C5](p5-c5-sharing-agent110.md), and [P4 Hamilton cycle](wheel16-nine-agent110.md). These are previously constructed positive tables. Relabelling preserves the proper-game property. Disjoint active hub sets can use different rules at the same physical site, because the observed hub colour determines which rule applies. Concatenating independently winning path blocks preserves all separated pairs.

**One internal edge extension.** Suppose a path of length L separates K4,5 and one additional pair uv inside B. Give the four vertices of A distinct two-bit codes. Give u,v the same code 00 and the other three vertices of B the three other codes. For each of the two bit positions, a four-site block separates all pairs inside A and B whose bits differ: the two components are K2,2 and K2,3, with disjoint active hubs. Their union over both bits covers all internal pairs except uv. The length-L block covers uv and every cross pair. Thus HG_P(W_m)>=9 for every m>=L+8. In particular P6 K4,5+uv would give W14, P7 would give W15. This reduces the target to a single edge extension of an existing dense construction; it does not assert that extension exists.

**Complete-five block.** Suppose a path of length L>=8 separates K5 on B. In the same L sites, for hub worlds in A use two four-site K2,2 blocks, on disjoint consecutive subarcs. The two cuts of distinct two-bit codes cover K4 on A. The B worlds use the K5 strategy. Concatenate with the known P6 K4,5 block. Thus HG_P(W_m)>=9 for every m>=L+6; L=8 gives W14, L=9 gives W15.

In fact P9 already separates K5 minus any specified edge: decompose K5 into complementary C5s, apply the known P5 C5 on one, and apply the P4 Hamilton-cycle witness relabelled to contain the four-edge path obtained by deleting the specified edge from the other C5. This covers nine of ten edges. Only one missing pair needs repair, preserving the nine already separated. This is a genuine existing-table construction, not a heuristic near witness. It offers another exact route to W15.

For either reduction, pair separation means that, given the proper rim word, at most one absent hub colour can make every rim guess fail. The hub sees the entire rim; it guesses that unique bad candidate if it exists and otherwise any legal absent colour. Its own true colour is absent. Hence every proper wheel colouring wins. All used blocks remain consecutive after insertion of additional filler rim sites, and the ignored exterior-neighbour rules may replace any now-illegal guess by an arbitrary legal one without losing a correct guess.

## 3. Remaining scope

The mirror impossibility rules out the full reflection-symmetric P4 C5 class, stronger than the previously excluded cyclic-difference recipes. It does not settle general P4 C5. The two sufficient reductions above enlarge the constructive frontier without any claimed positive repair. Independent review, external priority, and unrestricted decisions remain pending. The 16-rim nine-colour threshold is still the best established sufficient threshold in this dossier.

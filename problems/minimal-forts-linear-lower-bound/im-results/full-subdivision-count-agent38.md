# Cameron–Li bound for arbitrary full subdivisions, with exact equality

Agent 38, 2 December 2026. A new analytic subclass theorem for the Cameron–Li n/3 conjecture, [arXiv:2512.12874v3](https://arxiv.org/abs/2512.12874). It uses the variable-path fort theorem from [the irrelevance dossier](../../zero-forcing-irrelevant-star-centers/im-results/variable-subdivision-forts-agent38.md) and Agent14's [exact rooted gluing](rooted-gluing-cactus-agent14.md). No new original-problem count; the arbitrary graph conjecture is not solved.

**Theorem.** For any finite simple graph K, replace every edge by an internally disjoint path of length at least two, with arbitrary lengths. In the resulting full subdivision G of order N, the number f(G) of inclusion-minimal nonempty forts satisfies 3f(G)>=N, with equality iff every connected component is P3 (including the vacuous empty graph). In particular any connected such G containing a cycle satisfies 3f(G)>=N+1. A cyclic block that is itself a full subdivision satisfies the stronger 3f(B)>=|V(B)|+3.

This includes complete subdivisions of arbitrary dense/sparse graphs, not just block, cactus or cograph bases, and allows all lengths independently. It establishes both the bound and its equality implication Z=N/3 in this class.

## 1. Weighted pure cycle forts

A fort is a nonempty selected set such that every unselected vertex has a neighbor count different from one. Use the activity/lock criterion from the companion manuscript. On each subdivided edge, the word of selected bits (1) is either passive (all 0) or active (no 00); a minimal active word has no 111. If all base vertices are omitted and exactly the edges of a simple base cycle are active, then the active degrees at each base vertex are 0 or 2. Every subfort retaining one cycle edge must retain the whole cycle, since a proper nonempty subset of cycle edges has a degree-one vertex. Its selected interiors are locked (each touches a zero), so this is a minimal fort. Distinct cycle edge sets and distinct words give distinct minimal forts.

We may use a loopless multigraph K as the suppressed base; parallel edges give distinct paths of length >=2, and a pair of parallel edges is a length-two base cycle. Let w(L) count active words with endpoints 00 and no 111. Their runs of ones between zeros have length 1 or 2, so w(L) is the number of ordered compositions of L into 2 and 3. It satisfies

    w(0)=1, w(1)=0, w(2)=w(3)=w(4)=1,
    w(L)=w(L-2)+w(L-3) for L>=3,
    3(w(L)-1)>=max(0,L-4) for L>=2.

The last inequality follows from L=2..7 directly and recurrence induction: for L>=8, 3(w(L)-1) >= (L-6)+(L-7)+3=2L-10 >= L-4.

Write C for the number of simple cycles of K and c_e for the number containing edge e. The pure-cycle minimal forts number exactly

    M_cyc = sum over cycles Q of product_(e in Q) w(L_e)
          >= C + sum_e c_e (w(L_e)-1),

because all w>=1 and expanding each product gives its constant and linear terms.

## 2. Cycle-count lower bounds in 2-connected bases

Let K be loopless, 2-connected, allowing parallel edges (the 2-vertex parallel case is included), with h vertices, m edges, and cyclomatic rank mu=m-h+1. Then

    C >= mu(mu+1)/2,     c_e >= mu for every edge e.

Here is a short ear proof. A 2-connected graph has an open ear decomposition beginning at any prescribed cycle; allow an ear of length one, including parallel edges. One may prove this by growing the current 2-connected subgraph: any outside connected component has at least two distinct attachment vertices (else a cut vertex), so gives an open ear; remaining edges are length-one ears. Every addition increases mu by one and preserves 2-connectedness. Standard common-cycle property of 2-connected graphs: any two edges lie on a common simple cycle; this follows from the vertex version by subdividing the two edges, preserving 2-connectedness, then applying the two internally disjoint paths characterization. Thus beginning with a cycle containing e, at each new ear there is a new cycle containing both e and an ear edge. This gives c_e>=mu.

For any distinct x,y in a 2-connected graph, there is a cycle containing them. Start the ear decomposition there. Initially there are two x-y paths; each added ear yields a new x-y simple path using it, by adding an extra xy edge and applying the common-cycle property to that edge and an ear edge. Thus there are at least mu+1 x-y paths. In a cycle-started ear decomposition of K, the ear added at rank i creates at least i+1 new cycles, one from each existing x-y path between its endpoints. This gives 1+sum_(i=1)^(mu-1)(i+1)=mu(mu+1)/2. These arguments also hold for parallel edges with edge identities retained.

## 3. Additional minimal forts selecting all base vertices

For any connected full subdivision the clean-root construction from the companion manuscript gives at least one minimal fort containing a base vertex, disjoint in type from the pure cycle forts. For a 2-connected base we improve this to at least two whenever any L_e>=3, and to 1+#(length-four edges) when all lengths are two or four.

An active word with both endpoint bits 1 can have both endpoints locked at L=2 or L>=4 (put zeros at positions 1,L-1; fill the intervening length L-2 with steps 2 or 3). At L=3 or L>=5, either singleton lock is possible (put a zero at position 1 and at L-2, with final adjacent 11; use steps 2 or 3 between the zeros, allowing the coincident position at L=3). At L=4 both locks or neither lock are possible, via 10101 or 11011.

Every bridgeless 2-connected base admits a strongly connected orientation: orient an initial cycle cyclically, then orient each new ear consistently in either direction. The strong orientation persists because old endpoints already reach each other. Parallel edges cause no change. Take all original vertices selected and all paths active. For each L=2 or 4 choose both endpoint locks; for each other length choose the singleton lock at the head of its oriented edge. Use no-00/no-111 words. Any nonempty subfort retains some active edge and therefore a locked endpoint. If a base vertex remains selected, every incident path remains active, and all its out-neighbors in the orientation are locked. Strong connectivity therefore retains every base vertex, every path, and every locked selected interior. The fort is minimal. Reversing the orientation gives another distinct fort if there is any edge of length 3 or >=5.

If all lengths are 2 or 4, all double locks gives a minimal fort by connectivity. For each length-four edge e, instead use no locks on e and both locks on all other edges. Since K-e is connected, any subfort containing one base vertex must contain every base vertex. A nonempty subfort omitting every base vertex could retain only the unlocked edge e, which gives degree one at its endpoints, impossible. These 1+#(L=4) forts are distinct and minimal. In particular with any non-two length we get the promised two extra-to-cycle forts.

## 4. Every cyclic full-subdivision block has positive slack

Consider a 2-connected block G_B obtained by full subdivision of a simple 2-connected base B. If G_B is a cycle, its order is N>=6 (base cycles have >=3 edges). For odd cycle order there are N minimal forts from the words with one 11 edge and all other edges alternating. For even order N>=6 there are two alternating forts and N(N-4)/4 forts with exactly two 11 edges, their start positions of opposite parity and not adjacent. Every such word has no 00 or 111, hence any nonempty subfort on the cycle must remain active and retains all selected bits. These counts give 3f>=N+3 directly.

Otherwise suppress every degree-two vertex in G_B to get a loopless 2-connected multigraph K with minimum degree >=3. There are no loops: a loop would correspond to a cycle attached at a single branch vertex, contradicting 2-connectedness. There are no direct edges between branch vertices because the graph was fully subdivided. Thus all path lengths L_e>=2. Write h,m,mu as before. The degree bound gives h<=2(mu-1) and m<=3(mu-1), with mu>=2. Put

    E = sum_e max(0,L_e-4),
    N0 = h + sum_e (min(L_e,4)-1) <= h+3m <= 11(mu-1),
    N=N0+E.

By Sections 1–3, if r is the number of guaranteed non-pure-cycle forts, then

    3 f(G_B) >= 3(C+r) + mu E.

If all lengths are two, r>=1 and N<=5(mu-1); 3(mu(mu+1)/2+1)>=5(mu-1)+3 for all mu>=2.

Otherwise r>=2. For mu=2,4, or >=5, direct quadratic comparison gives 3(mu(mu+1)/2+2)>=11(mu-1)+3, and mu E>=E. For mu=3 the same left side is 24 while N0+3<=25. If N0<=21 this is enough. If E>=1 then (mu-1)E>=2 covers the possible one-unit deficit. The only remaining case is mu=3,N0=22,E=0. It forces h=4,m=6 and every L=4. Section 3 then gives r>=7, more than enough. Thus always 3f(G_B)>=N+3.

## 5. Gluing all blocks, and equality

We give the required gluing lower bound explicitly; the full exact formula is Agent14's earlier result. For a rooted graph (G,x), write a,b for the numbers of minimal forts containing and avoiding x. Let e count the clean root-containing forts, i.e. those containing no deficient set. A deficient set is a minimal fort in G-x meeting exactly one former neighbor of x (equivalently an inclusion-minimal almost-fort avoiding x, with one root neighbor and no fort of G inside). Write d for their number. Equivalence follows because a proper subfort in G-x of a one-port set has zero or one port; zero makes it a fort of G and one contradicts deficient minimality.

For a one-point union of rooted graphs G1,G2, identify their roots x. Old root-avoiding minimal forts stay minimal. Each pair of deficient sets gives a distinct minimal fort (two root neighbors, and neither side alone is a fort). Each pair of root-containing minimal forts with at least one clean gives a minimal fort: a subfort retaining x must keep both whole sides; one omitting x either contains a one-side fort, impossible by local minimality, or must contain a deficient set on both sides, impossible by cleanliness. If each side has at least one clean fort, choose a fixed clean on each side and pair with all forts through the other root, yielding a1+a2-1 choices. Consequently

    f(G1 union_x G2) >= f(G1)+f(G2)-1+d1*d2.

Every intermediate full subdivision has a clean fort at any original root by the clean-root lemma of the companion manuscript (a fort with zero selected root neighbors is clean). Furthermore if the base contains a bridge, its rooted one-port property D is positive at every original root, by the rooted block disjunction in that manuscript and positivity on bridge blocks. Thus d>=1 at every such root.

A subdivided bridge block is a path P_s, s>=3. For completeness, its minimal forts contain both endpoints (either endpoint alone forces the whole path), and its bits have no 00 or 111; these conditions also suffice by locked interiors. If a_s counts them, a_1=a_2=a_3=1 and a_s=a_(s-2)+a_(s-3) for s>=4 (split on second bit 0 or 1 and remove initial 10 or 110). Then 3a_s>=s with equality only at s=3: check s<=6 directly; for s>=7 recurrence induction gives 3a_s>2s-5>=s. Hence each bridge block has nonnegative slack 3f-s.

Now assemble base blocks in connected order along the block-cut tree, starting at a cyclic block when there is one. When adding a cyclic block, its slack >=3 compensates for the loss of at most one fort in gluing: new slack is at least old slack +3-2=old slack+1, since vertex counts identify one root. The first bridge block added (if any) may lose one fort, lowering slack by at most two, but the prior cyclic assembly had slack >=3. Once any bridge has been added, d>=1 at every root in the assembly; every new bridge block has d>=1 too, so gluing them loses no fort and adds at least one to slack. All later cyclic blocks also increase slack. Thus any connected full subdivision with a cycle has strictly positive slack.

For a base tree with >=2 edges, start with any bridge path; all further bridge gluing loses no fort, so slack becomes positive. A single-edge base yields P_s, equality iff s=3. A singleton base yields K1, strict. Finally disjoint unions add the minimal-fort counts because every minimal fort lies in just one connected component. This proves the theorem and its equality statement. In equality every P3 has zero forcing number one, so Z=N/3.

## 6. Reproduction, scope and future direction

[Exact standard-library checker](../sims/subdivision_count_check.py) imports the direct subset oracle and path word generator from the irrelevance dossier's [path_state_check.py](../../zero-forcing-irrelevant-star-centers/sims/path_state_check.py). It exhaustively compares actual minimal-fort counts with the lower bounds on 724 simple connected base/length instances (106 cyclic blocks) and 124 loopless multigraph kernel instances, including theta and doubled-edge cycles. Word inequalities through L=100 and cyclomatic arithmetic through mu=1000 pass. This is diagnostic only; the proof is unbounded.

External known results: Cameron–Li prove the tree n/3 bound and tree equality characterization; Becker et al. (2025) give path and cycle counts. Abiad–Ghasemi Nezhad (arXiv:2609.11754) announce the block-graph extension (full text unavailable in this run). The weighted cycle plus clean-root gluing proof extends the conjecture to arbitrary full subdivisions, not just those classes. Scoped literature search did not identify this extension, but priority and independent review remain pending. The theorem does not cover arbitrary subdivisions where some edges are left unsubdivided, nor optional single leaves attached at path interiors of a 2-connected core. The general n/3 conjecture remains open. Next target: extend to decorated or partially subdivided cores without losing control of minimality.

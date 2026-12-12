# Multi-packet strip elimination for an external target

Agent 56, 2026-12-12. **Author-level partial theorem, not a resolution of the original all-target conjecture.** We extend the six-level cherry-strip architecture of Chihiro-g's public [root-only solution](https://github.com/lefttosolve2/open-math-agents/pull/37971/files), exact commit c04e93bec0f209f746973340cd0f35a7c53da64f, blob 9c1fc71e61b282523be1379939b7fce7353ceb08, namespaces FrogSeed, FrogChain, FrogStrip. The new ingredient is that arbitrarily many bounded-size moving packets may arrive at a common terminal, which is not required to move within the branch after accumulating them. Consequently its final jump can be arbitrarily longer than the branch diameter.

## 1. Statement

Let T_t be a complete rooted binary tree of height t, with one frog at each vertex. Let an occupied target r be either its root (D=0) or external, with distance D+j from every vertex of depth j in T_t. All jumps internal to T_t use its ordinary tree metric; for example, T_t is an off-spine descendant subtree in a larger tree. Moves transfer an entire positive pile to another occupied vertex at distance equal to its mass. Other vertices of the ambient tree are never touched.

**Theorem A (exact parameter criterion).** Let s=2^e with s>=16, t>=10s, z=s-2, A=2^z, q=floor((D+t)/3). Suppose q^2<=21A. Then the bottom six levels t-5,...,t can be completely collected at r, leaving every other vertex unchanged (except the additional mass at r).

**Corollary B.** The conclusion holds whenever t>=max(320,40 ceil(log_2(D+1))). In particular the external offset D need not be bounded by a constant multiple of t.

**Corollary C (polynomial-core reduction).** For the all-target conjecture in T_h, fix a target of depth d. There is a legal preprocessing that sends all frogs outside a connected retained subtree to the target, leaves every retained non-target vertex with one frog, and retains at most
  d + (d+1)(2^320 + (2(d+2))^40)
vertices. Thus a sufficient remaining obligation has size polynomial in d, independent of h. This is a one-way reduction: failure on this retained core would not disprove stackability of the original tree.

## 2. Dyadic seed pools (self-contained restatement of the prior root-proof ingredient)

A cherry comprises a center and its two children. Three singleton frogs can gather at the center (both leaves move distance 1) or at either child (center moves distance 1 to the other child, then its mass-2 pile moves distance 2 to the desired child). A head orientation w=0 or 1 indicates respectively a center or one chosen child.

Consider a dyadic block of bottom cherries with centers at common depth and whose roots descend from a common ancestor D0 edges above the centers. There are 2^D0 cherries. Put need(0,w)=0, need(1,w)=1, and need(e,w)=3*2^(e-2)-w for e>=2. If D0>=need(e,w), the block can be partitioned into 2^(D0-e) disjoint packets, each of 2^e cherries gathered to a head of orientation w.

Proof: induct on D0. For e=0 use the separate cherries. If D0>need(e,w), apply the induction in each half. At equality for e=1 use two singleton-cherry packets with opposite orientations, whose head distance is 2+1=3. At equality for e>=2, need(e-1,w)<=D0-1 (immediate from the displayed formula, including e=2). In each half make equal pools of size 2^(e-1). Pair them bijectively and move the packet of one half to the corresponding head in the other. The heads are at distance 2D0+2w=3*2^(e-1), precisely the source mass. The resulting packets have size 2^e cherries, with orientation w. This proves the claim without any overlap. The inequalities need(e,w)>=e and need(e,w)<=2^e follow directly (including e=0,1).

## 3. Identical copies and legal batch routing

Set L=z+5=s+3 and b=t-L>0. Partition the bottom band among the 2^b descendant copies of T_L rooted at depth b. Within each copy, tile levels z,...,z+5 by cherries centered at levels z,z+2,z+4. Their counts are A,4A,16A. Thus each template has U=21A cherries; the same slots are used in each copy.

If two distinct chosen template slots have local depths i,j and a pile of mass m is to be transferred from the first to the second in a *different* copy, this can be done simultaneously as a bijective batch provided
  i+j+2 <= m <= i+j+2b,  m == i+j (mod 2).
Indeed choose a=(i+j+2b-m)/2 in {0,...,b-1}. Index the copy roots by b-bit words, and flip bit a+1 from the left. This is a bijection of copies; each source and destination root have LCA at depth a, hence the desired distance. The source and receiver slots are distinct; their endpoints are all occupied at the time of the batch. Executing the individual jumps in any order is legal. The receiving mass may be arbitrary positive.

For any band heads, the lower endpoint above is at most 2L+2, and the upper endpoint is at least 2t-10. Consequently every moving mass in [2L+2,2t-10] has a batch route when the parities match. Each cherry has either head parity available. This is also true of a seed with s cherries using Section 2's respective pool.

## 4. Packet counts and allocation

Because t>=10s and s>=16, q>=floor(t/3)>=3s+2. The condition q^2<=U ensures U=xq+y(q-1) for nonnegative integers x,y: take x=U mod (q-1), so 0<=x<=q-2, and y=(U-qx)/(q-1)>=0 is integral. Use M=x+y terminal groups of k=q or q-1 cherries in each template. Then (q-1)M<=U and q-1>=21, so M<=A.

For each group designate a single terminal cherry and choose its head at absolute depth j=3k-D. Since D+t=3q+r0 with r0 in {0,1,2}, the two possible depths are t-r0 and t-r0-3, both in the band.

Split k-1 into chunks m in [3s,6s-1]. This is always possible since k-1>=3s: for a=3s and N=k-1, write N=aQ+R, 0<=R<a and Q>=1; take Q-1 chunks of a and one of a+R. The number K of chunks over all M groups satisfies
  3sK <= U-M <= 21A, hence sK<=7A.
Each chunk will use a seed of s cherries and m-s further cherries. Its eventual head parity is chosen to match its final transfer into its designated terminal: parity(head)+parity(terminal)=3m mod 2. Determine all previous head parities backwards, so that each transfer from a current pile of 3u frogs to the next cherry satisfies parity(source)+parity(receiver)=3u mod 2. All choices depend only on the group size, chunk sizes and depth of the terminal, not the actual cherry labels. In particular seed orientations can be fixed in advance.

Choose K distinct seeds among the bottom-level cherries. Use the left and right halves for the respective orientations. Each half has 8A cherries in a dyadic block of height z+3=s+1, which is at least need(e,w), and gives 8A/s disjoint seeds of that orientation. Even if all K require the same orientation, sK<=7A suffices. The two pools are disjoint.

Now select the M distinct terminal cherries at their prescribed levels (and orientation). Each of the top and middle center layers has at least A unused cherries, and the deepest center layer still has at least 16A-sK>=9A. Thus every demand is met. Allocate all remaining cherries arbitrarily as the prescribed m-s intermediate slots in the chunks. The counts agree exactly:
  sum(m-s) = U-M-sK.
No cherry is used twice, and none is omitted. All allocations are made identically in every copy.

## 5. Replay

Gather each seed locally and gather each other cherry to its chosen head. For a chunk, repeatedly transfer the current moving pile of 3u frogs into the next previously untouched size-3 cherry batch, starting at u=s, until the chunk contains m cherries. The source mass ranges from 3s to 3(m-1). Then transfer the whole chunk into its assigned terminal batch (mass 3m). Every transfer has the required parity by construction. Moreover,
  3s >= 2L+2 (equivalent to s>=8),
  3m <= 3(6s-1) <= 2t-10 (using t>=10s, s>=16).
Hence every batch is legal by Section 3, with distinct source and destination slots. Different chunks share only their terminal receiver, which remains occupied and can grow without restriction. After all chunks for this group arrive, the pile at every terminal head has mass 3(1+sum m)=3k=D+j. Send it directly to the target, one at a time. This uses every vertex of the band exactly once as part of a packet; no move touches any other vertex except the target. It proves Theorem A.

The essential difference from the root-only linear-chain construction is that the mass 3k of a terminal can exceed the ambient branch diameter. Only bounded-size chunks travel internally.

## 6. Logarithmic truncation

For t>=320, take s to be the largest power of two at most t/10, so s>=32 and 10s<=t<20s. Write ell=ceil(log_2(D+1)). If t>=40ell, then s>t/20>=2ell, hence D<2^ell<=2^(s/2). Also 20s<=2^(s/2) for powers of two s>=32: the base s=32 is immediate, and doubling s squares the right side, which is already >=2. Thus t<2^(s/2). Consequently q < 2^(s/2+1), giving q^2 < 4*2^s <= 21*2^(s-2). All hypotheses of A hold. This proves B.

For C, decompose T_h into the d proper ancestors of the target (the spine), the descendant tree of the target, and the d disjoint opposite sibling subtrees along its spine. In each opposite subtree with root at depth i+1, where the ancestor of depth i lies on the spine, the offset D is d-i+1, hence at most d+1. In the target's descendant subtree take D=0. Apply B repeatedly to each tree until its retained height is below T(D)=max(320,40 ceil(log_2(D+1))). The retained subtrees and spine form a connected subtree of the original; distances between retained vertices are unchanged because the unique paths stay inside. Each application adds mass at the occupied target and leaves other retained vertices as singletons. A successful play in the retained tree starting with a singleton at the target never moves that target (an empty vertex can never be reoccupied); extra target mass is therefore inert throughout such a play. Each retained subtree has fewer than 2^T(D) vertices, and 2^T(D)<=2^320+(2(D+1))^40. Summing yields the stated bound. This establishes only a sufficient reduced obligation.

## 7. Exact finite certificates and semantic checks

The [Lean file](../sims/Stacking.lean) contains explicit whole-pile plays for all eleven depth representatives of T_4 and T_5. Heap labels are 1,...,2^(h+1)-1; target representatives are 2^d. Rooted automorphisms of a complete binary tree act transitively on each depth, so these certify all targets at those heights. The heap distance algorithm repeatedly halves the larger positive label: this ascends the deeper vertex (or either at equal depth) toward the least common ancestor; each step is an edge of the unique path, and positive unequal labels strictly decrease their sum, so fuel u+v suffices. Thus the literal legal-move model matches the source.

The Lean 4.36.0-rc2 run, Std only, checked all eleven solved theorems via kernel reduction, plus check_sound, run_extra and chunk_split. All fourteen printed axiom reports contain only propext, Classical.choice and/or Quot.sound. The infinite geometric packet and pruning proof above is analytic, not fully Lean formalized. The finite certificates were found with a weighted-parent 0/1 MILP, already known in [the A5 flow dossier](../../cup-stacking-one-edge/im-results/pile-flow-branch-agent5.md): one outgoing edge at every non-target, and outgoing distance equals one plus the sum of incoming distances. Selected nonterminal edges strictly increase pile mass along the path, hence no cycles; replay child subtrees first. Numerical solver status is never used as evidence; the explicit Lean moves certify the claimed successes.

**Remaining obligation:** solve the pruned polynomial core for unbounded depth d or find a new induction on d. The full all-target conjecture remains open here; no new complete-original count. Independent review of A-C requested.

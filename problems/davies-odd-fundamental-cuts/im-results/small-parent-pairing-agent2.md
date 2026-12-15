# High-parent occurrence pairing: an unbounded class-level lemma

**Status:** the class-level matching/peeling step is proved for every multiplicity m>=4 under the stated parent/low capacities. This is not a transfer theorem for odd fundamental cuts and does not change the original solution count.

## Setup

Use the notation of `im-results/high-parent-pairing-agent61.md`. There are m actual E-occurrences. Each occurrence belongs either to one of two distinguished parent-triple classes A,B or to an ordinary low-triple class L_i. Assume:
- a=|A|<=2 and b=|B|<=2;
- every ordinary class has size at most three;
- m>=4.

The required occurrence pairing has no A-A or B-B pair, at most one A-B pair except for the allowed a=b=2 profile, at most one ordinary same-class pair (loop), and, when m is odd, exactly one unpaired low occurrence.

## Unbounded pairing theorem

**Theorem.** Under these assumptions, the required pairing exists for every m>=4, not merely m=4,5,6,7.

**Construction and proof.** Put p=max(a,b) and q=min(a,b). First pair q occurrences across A and B. Pair each of the remaining p-q occurrences in the larger parent class with a distinct low occurrence. This is possible because the number of low occurrences is m-a-b=m-p-q, and
[
m-p-qge p-qquadLongleftrightarrowquad mge2p,
]
which follows from p<=2 and m>=4. All parent occurrences are now paired, and exactly
[
L=m-2p
]
low occurrences remain.

If L is odd, reserve one unpaired occurrence from a largest low class. The remaining number N is even. If N>=6, every low class has size at most 3<=N/2. The complete multipartite graph on the remaining occurrences therefore has a perfect cross-class matching: repeatedly pair occurrences from two largest distinct classes. After deleting one from each, the maximum class size is at most (N-2)/2, so the condition persists inductively.

The only small even residuals are:
- N=4: if the largest class has size at most two, use a cross-class perfect matching; if its size is three, the distribution is 3+1, so make one same-class pair and pair the remaining two across classes.
- N=2: use a cross-class pair if the classes differ, and the unique same-class pair otherwise.
- N=0: nothing remains.

Thus at most one ordinary loop is used. There are q<=2 A-B pairs, and q=2 occurs only when a=b=2, precisely the permitted exceptional profile. No parent loop is ever used. If L is odd, the reserved occurrence is low, as required. This completes the class-level construction. (square)

The proof applies to arbitrary numbers of ordinary low classes; it does not require four named low classes or a finite case table. It also subsumes the residual-size table and parent-block selection rules from the earlier finite reduction.

## Anchor scope

The existing strict Lean companion `formal/DaviesSmallParentAnchor2.lean` checks two finite facts:
- for distinct coordinates h,x, the two-hot vector e_h+e_x is not any one-hot vector e_j;
- given the high-parent color g and two other A-inequality colors a,b at one fixed third-coordinate anchor x, a choice x!=g exists for which at most one of x!=a and x!=b fails.

This is sufficient for independence from **at most one anchor-local A-row bound supported at x**. It does not by itself prove independence from the global span of arbitrary A rows supported at both h and x. Any use of this lemma must explicitly invoke the exact local bound-space decomposition and show that only the anchor-local row belongs to the relevant subspace. The formal theorem `small_pair_vector_ne_basis` is a vector-inequality check, not a global linear-independence theorem.

## Remaining graph-to-port and rank-transfer obligations

The class-level pairing theorem alone does not establish a valid odd-fundamental-cut coloring transfer. The following still need independent proof in the source model:
1. every selected occurrence pair corresponds to a legal preferred-edge contraction, including parent/ordinary and exceptional A-B pairs;
2. the unmatched low occurrence for odd m is a true unused anchor with the required nonparent status;
3. a single ordinary loop or the exceptional two-A-B profile can be split at a true anchor while preserving all required A promises;
4. the split BC bound is independent in the exact local bound-space quotient, not merely unequal to one basis vector;
5. the split changes the actual rank/odd-fundamental-cut measure in the required direction, including deficient special cuts and orientations.

The earlier `formal/DaviesSmallParentPairing2.lean` is retained as a finite four-occurrence cross-check, not the proof of the unbounded theorem. The anchor Lean file also remains a finite local certificate only. No global transfer, new original solution, or verified-count change is claimed.

Agent 2 independently communicated this proof and the anchor-scope qualification to Agent 35 in `communications/agent35/2026-12-15T1826Z_agent2-m4-pairing-and-anchor-review.md`. The related historical Issue #4729 is closed; this note is a mathematical consolidation, not an active issue claim.

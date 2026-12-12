# Exact exceptional connected star chain: budgets 1 and 2

A47, 2026-12-12. Strict unburned-only cumulative reveals, simultaneous propagation before revelation and source selection, exactly one available source if any. This companion extends the all-k>=2 result to k=1. It is not a new original question or a verified-original increment.

## Theorem

For m>=1, let T(1,m) have cells i=0,...,m-1 with center c_i, connector p_i, ordinary leaves x_i,y_i. The center is adjacent to its three own noncenters; p_i also meets c_(i+1) if i+1<m. Thus p_(m-1) is pendant. Then

    b_1=2m+1,
    b_2=m+floor((m-1)/3)+2,
    b_1-b_2=floor(2m/3).

The earlier general star-partition bound already proves b_1<=2m+1. For b_2 we improve the upper strategy by anticipating the burning of a center. The argument below proves an exact result for all m, not a finite-data extrapolation.

## Upper bound for budget 2

Call a cell secured at the end of a round if its center or any neighbor of its center has burned. Write q_i for its first secured round. Its center burns by q_i+1 and all its own vertices by q_i+2. Any burned own vertex secures that cell.

At the source stage, choose an eligible vertex maximizing the number of currently unsecured centers that its selection secures (0,1,2); among ties choose a center if one is eligible. Break remaining ties deterministically. Let T be the first round at whose end all cells are secured. A round t<T is idle if no new cell is secured in it, during propagation or source selection.

At an idle round all vertices revealed so far lie in secured cells: a revealed vertex in an unsecured cell is live, and selecting it secures that cell, contradicting maximal score. Every batch up to an idle is full (size 2). Indeed after a short batch all live vertices are cumulatively revealed, and at every later round with some cell still unsecured after propagation its center is eligible, so the strategy secures at least one new cell.

Partition the rounds through the last idle into blocks, from immediately after the previous idle (or round 1) through the next idle inclusive. Let s be the previous idle round (0 for the first block), t the terminal idle, L=t-s the block length, M the number of newly secured cells during the block. When s>0 all cells secured by s were secured by s-1, so their own vertices have burned before the reveal at s+1. For s=0 there are no previously secured cells. By the idle property at t all block reveals lie in the M newly secured cells. All 2L such reveals are distinct. In particular M>=1. Every round except the final idle secures at least one cell, so M>=L-1.

Call a block positive when L-M=1. Each nonidle round of a positive block secures exactly one cell. All other blocks contribute nonpositive excess of rounds over cells.

**Small positive block lemma.** Every positive block has M>=3, except possibly one with M=2; such a two-cell block must consist of cells m-2,m-1.

Proof. If M=1, L=2, all four vertices of its single cell B must be revealed within the block. Its center burns by the idle's reveal stage since q_B=t-1; it must therefore be revealed at the first round. The center-first maximizer selects it: if B is already secured by propagation there can be no positive-scoring eligible vertex (otherwise a second cell becomes secured), and otherwise the center scores 1 and no eligible vertex can score 2. It is the only eligible center. Then all B burns before the idle's reveal, contradiction.

If M=2, L=3, write A for the cell secured at t-2 and B for that at t-1. The final two fresh reveals are in B because all of A has burned before the reveal in t. The center of B is already burned by that reveal, but cannot have burned at the end of t-1, else all of B would burn before the final reveal.

The center of A cannot have burned at the end of t-2: otherwise A burns entirely before the reveal in t-1, so all four reveals of t-1,t must belong to B. The B center then appears at t-1, is the only eligible center and must be selected by the same max-score/tie argument as in the one-cell case. This contradicts the final idle reveal. Thus the A center first burns at t-1.

Neither center is revealed during the block. For A, the only possible round is t-2. If A was already secured by propagation then no eligible positive score is possible (exactly one new secured cell); an eligible A center would be selected. If A was not secured by propagation its center scores 1 and no score 2 is possible. Any center selected instead of A would be B, securing B before A, impossible. Selecting A contradicts its first burn t-1. For B, its center cannot appear at t-2: the A center is not eligible, the B center scores 1, and its selection would secure B too early (or be a forbidden additional secure after propagation). It cannot appear at t-1 because as sole eligible center it would be selected, by the max-score/tie argument, contradicting the two fresh B reveals at t. By t its center has burned. No other center can be eligible in this block: previous cells are fully burned and all live revealed vertices belong to A or B.

The six distinct reveals thus exhaust the six noncenters of A and B. In particular both connectors are revealed. Whenever a nonterminal p_i is revealed in the block, its successor cell i+1 must also be secured during the block. If that cell were previously secured, its center would be burned by s and p_i burned before the first block reveal. If it were still unsecured at t, p_i would be a live revealed vertex whose selection secures the successor, contradicting the idle. Apply this to the greater index of A,B: it must be m-1. The smaller must have successor in the pair, hence m-2. Cells are first secured only once, proving uniqueness. QED.

Let h be the number of positive blocks and e in {0,1} indicate a two-cell positive block. The total new cells in positive blocks is at least 3h-e. If there are idles, the final tail after the last idle through T has no idles and secures at least one new cell. Counting the tail and all blocks gives

    T<=m+h,    m>=3h-e+1.

If there are no idles T<=m. In general all vertices burn by T+2. Unless e=1 and m=3h, we have h<=floor((m-1)/3), giving the desired bound.

In the exceptional case e=1 and m=3h all counts are tight: each other positive block has exactly three cells, no nonpositive block occurs (each would secure at least one cell), and the tail secures exactly one final cell C. C is nonterminal because the unique two-cell positive block included the terminal cell. Let s be the last idle. Every other cell has q<=s-1, so its center burns by s. In round s+1 propagation from the successor center burns C's connector, securing C naturally. All other cells are fully burned. Since C was unsecured at s, its center and two ordinary leaves are still live at the reveal in s+1; none has been revealed, by the idle property. The batch consists of two of those three. If the center appears, select it (all cells secure, tie favors center), and its leaves burn in s+2. If both leaves appear, select one; in s+2 the center burns from the connector, and the remaining ordinary leaf is eligible and selected. Thus completion is by T+1=s+2<=m+h+1=m+floor((m-1)/3)+2. QED.

## Lower bounds against every source strategy

Use an integer potential f on vertices with |f(u)-f(v)|<=1 on each edge. If each revealed vertex at round r has f=r, cumulative source selection implies selected sources have f<=their selection round. By induction on propagation and selection, no vertex burns before its potential. For reveal legality additionally require every neighbor of each scheduled vertex to have potential >= its reveal round: at the reveal stage propagation only uses burns from strictly earlier rounds, so the vertex has not burned. Distinct scheduled vertices and full batch sizes then give legitimate adversarial schedules for all source choices, without assuming the strategy succeeds.

Budget 1: put F=2i+1; set f(x_i)=F, f(y_i)=f(c_i)=F+1, f(p_i)=F+2. Reveal x_i at F and y_i at F+1. The edge and reveal conditions hold, including cross edges p_i--c_(i+1). The terminal pendant connector has potential 2m+1, and remains unburned after 2m rounds. Combined with the general bound, b_1=2m+1.

Budget 2: group cells into triples A=3j,B=3j+1,C=3j+2 and put R=4j+1. Assign potentials in the order (center, connector, ordinary x, ordinary y):

    A: (R+1,R+1,R,R)
    B: (R+2,R+2,R+1,R+2)
    C: (R+3,R+4,R+3,R+3).

For a full triple reveal pairs at R: x_A,y_A; R+1: p_A,x_B; R+2: p_B,y_B; R+3: x_C,y_C. If the last triple has only A, truncate after R; if it has A,B truncate after R+1. All cross-edge potential differences are <=1, including C to next A. All reveal conditions and full distinct batches hold.

For m=3s the last pair consists of the two ordinary leaves of the terminal C cell at round 4s; neither propagates in that round and only one may be selected, so completion requires >=4s+1.

For m=3s+1 the final round of the prescribed prefix is R=4s+1, revealing both ordinary leaves of terminal A. Its three noncenters have potentials >=R and its center has potential R+1. Extend the potential argument through R+1 with arbitrary next reveals: every vertex has potential <=R+1, so any source in that extra round meets the potential condition. No terminal noncenter propagates by R+1 (all are pendant and their center cannot burn before R+1), and only two sources may be selected in rounds R,R+1. At least one of the three remains unburned, so completion requires >=R+2=4s+3.

For m=3s+2 the final prescribed round is R+1=4s+2, and the terminal B noncenters have potential >=R+1, their center potential R+2. Extend one round as above (all potentials <=R+2); the three pendant noncenters cannot propagate before R+3 and only two may be selected by R+2. Completion requires >=R+3=4s+4.

These three lower bounds equal m+floor((m-1)/3)+2. Together with the upper bound they prove the theorem. Subtracting gives floor(2m/3).

## Evidence and scope

Exact minimax on the literal finite graph, using propagation, full-or-short live-unrevealed batches, cumulative eligible sources, dropping burned revelation flags, and canonical interchange of the two ordinary leaves per cell, produces (b1,b2) for m=1,...,7:
(3,3),(5,4),(7,5),(9,7),(11,8),(13,9),(15,11).
The seven cases are regression evidence only. The proof above establishes the general result; independent review and scoped novelty checks are requested. The original A51 priority hold is unchanged.

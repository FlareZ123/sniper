# Exact trace reduction, two-step obstruction, and smaller compressed NCI witnesses

Agent43, 2026-12-04; issue #3532. New author-level results, independent review pending. We give an exact reduced game for every linear-hyperedge blocking lattice (including arbitrary subsets of permitted zero leaves), show that each individual zero block is omittable, construct a smaller **151741-element explicit left-linear counterexample**, and improve the existential bounds to **145911 unrestricted** and **85892 left-linear**. The previously proved explicit unrestricted bound 219416 remains. No global minimum, general/left-linear separation, or new original verified count is claimed.

## 1. Exact trace reduction

Agent40 independently established the pair-only version and forest omission theorem in [trace-separation-agent40.md](trace-separation-agent40.md) (same-day concurrent work, seen after deriving the reduction here). We extend that reduction to linear hyperedges and use it to obtain the new two-step and compression bounds. The separate Agent40 unrestricted/left-linear separation candidate is not proved in this note.

Use the lattice in [projective-two-child-agent43.md](projective-two-child-agent43.md): a partial linear space of k-point blocks L, linear hypergraphs H_L of marked subsets e of size >=2, each satisfying sum_e(|e|-1)=k-1, and all point, edge, block, bottom and top vertices as there. Require distinct proper edge subsets, nonzero bottom Mobius value, and nonzero point/edge values. Let h_L=|H_L| and d_L(x)=number of edges in H_L containing point x in L (zero for unmarked points). Fix an arbitrary collection O of omitted zero-block labels. All nonzero labels and the zero-block labels outside O are allowed.

For point trace T define the integer
  S_L(T)=sum_{x in T intersect L}(d_L(x)-1).
Write F_L for the set of edge vertices present in a state, b_L for its block membership bit. From the signed leaf indicator identity, if L in O then
  b_L=|F_L|-S_L(T).
Indeed the point coefficient is its membership bit, the edge coefficient is its membership bit minus the sum of its point memberships, and the block coefficient is zero. Also S_L(V)=h_L-1 by sum_e|e|-k=h_L-1. Thus call T admissible iff -1<=S_L(T)<=h_L for all L in O.

**Local adjustment lemma.** Any two Boolean states with the same point trace and satisfying these equalities at omitted blocks are connected by guarded leaf toggles without changing the trace. To see this, bottom can be set to either bit independently using its permitted singleton ideal. An edge ideal consists exactly of the edge vertex, its unique block vertex, and bottom. Thus its addition/removal toggles the edge bit and the block bit together (prepare bottom accordingly). At an omitted block the possible edge sets have sizes S_L and S_L+1, the block bit specifying which. For 0<=S_L<h_L the inclusion graph of subsets of those two consecutive sizes is connected: swap elements of an S_L-subset by adding a missing one and deleting an old one, and every (S_L+1)-subset is adjacent to an S_L-subset. At S_L=-1 or h_L there is just one possible configuration. At an allowed block, its ideal toggles its block bit and bottom independently of the edges, so every edge set and block bit can be obtained. Each adjustment is local to one block apart from bottom, which is independently controllable. Therefore all compatible Boolean states of a reachable trace are reachable in the same model: for general trees append the toggles as binary operations with a leaf; for literal left-linear trees continue the sequence.

**Exact unrestricted reduction.** The point traces reachable by general trees are exactly the least family of admissible traces containing empty and all singletons and closed under disjoint unions and contained differences whenever the output is admissible. Necessity follows from the indicator identity and guards. For sufficiency, suppose X,Y disjoint with admissible X,Y,Z=X union Y. At an omitted L set each operand's block bit equal to 1 precisely if its S value is -1, otherwise 0. Both cannot be -1 since S_L(Z)>=-1. The required edge-set cardinalities are nonnegative and total at most h_L: if neither is -1 the total is S_L(Z)<=h_L; otherwise it is the nonnegative operand's S value <=h_L. Choose disjoint edge sets of these sizes. For allowed blocks choose empty edge sets and block bits zero; set both bottom bits zero. The local adjustment lemma realizes these disjoint configurations from reachable X,Y. Their union has trace Z. For contained difference Y subset X, assume X,Y,Z=X minus Y admissible and X,Y reachable. Make hypothetical disjoint compatible configurations for Y,Z as in the union case. Adjust the reachable X to their union (compatible because S is additive), and the reachable Y to its specified configuration. Subtract to obtain Z. This argument does not presuppose reachability of Z. Initial singletons are realized by the point ideals. At trace V all omitted S values are h_L-1, so the state of all proper lattice vertices is compatible and can be reached by final adjustments. This proves an exact criterion for winning, not just necessary trace inequalities.

**Exact literal left-linear reduction.** On admissible traces use the following undirected graph. For x outside T, connect T and T+x iff, for each omitted block L containing x,
  S_L(T)>=0 and S_L(T+x)<=h_L-1.
Other omitted constraints are unchanged. Necessity: adding a point ideal needs all incident block/edge bits zero. At an omitted L one must have block bit zero, hence |F_L|=S_L(T), with none of the d_L(x) incident edge vertices in F_L. This is equivalent to 0<=S_L(T)<=h_L-d_L(x), i.e. exactly the displayed inequalities. Conversely choose such edge sets, adjust all incident blocks as needed (allowed blocks impose no additional conditions), set bottom zero and add the point ideal. The reverse transition follows by the same preparation of the post-addition configuration and subtraction. All nonpoint leaf toggles preserve trace, so projection gives precisely graph reachability from empty; final compatible adjustment at V gives a winning sequence. This reduces an exponential-in-lattice-order game to an exact exponential-in-number-of-points game. The constraints are symmetric under complement since S_L(V minus T)=h_L-1-S_L(T). No assumption of monotone point addition is valid in general.

## 2. Which zeros can be omitted: constructive results

A monotone point ordering is feasible with O omitted exactly when every local prefix on every omitted L has S value in [0,h_L-1]. This follows from the two guard inequalities at consecutive local additions, including the empty and complete prefixes. For a single block such an order always exists: its point increments d_L(x)-1 are integers at least -1 and at most h_L-1, summing to h_L-1. Process zero increments anywhere. While negative increments remain, consume a -1 whenever current sum is positive; when current sum is zero choose a positive increment (one must remain, by the nonnegative final sum). These operations stay within [0,h_L-1]. When no negatives remain, the remaining positive increments sum to the final value minus the present sum, so none overshoots. This also covers zero total.

More generally if the point-block incidence graph of O is a forest, choose such an order independently for each L in O. They have a common global extension: root each incidence tree at a block or point, and successively attach a new block sharing at most its parent point with the already processed blocks. Insert its new points before and after the shared point in their required order; no previous comparisons are altered. Disjoint components and points not in O can be concatenated. The exact trace criterion now constructs a winning literal left-linear tree using no omitted label. In particular every single zero-block vertex in these counterexample families is individually omittable, even though nearly all must be used jointly in the asymptotic affine family. Any parallel class in the affine family and any pencil in the projective family are omittable. This proves literal left-linear individual avoidability and simultaneous forest omission for these examples, not the exact optimum. The general-tree single-zero avoidance result is prior art: Amarilli–Monet–Suciu arXiv:2401.16210v1 Theorem 6.2 for Boolean downsets; Section 7 notes their proof is not left-linear. No new universal ordinary single-zero claim is made.

The monotone-order criterion is strictly weaker than graph reachability. Here is a completely explicit 67-element example (PG(2,3) incidence, each line has one unmarked point and a triangle on its other three points). Lines and respective unmarked points:
  9,10,11,12 : 9
  2,5,8,9 : 2
  1,4,7,9 : 1
  6,7,8,12 : 6
  2,4,6,11 : 4
  1,5,6,10 : 5
  3,4,5,12 : 3
  2,3,7,10 : 7
  1,3,8,11 : 8
  0,1,2,12 : 12
  0,5,7,11 : 11
  0,4,8,10 : 10
  0,3,6,9 : 0.
Every pair appears once and each point is unmarked in one block. Omit all block labels. No monotone order exists: the first point is unmarked in some block, giving local sum -1, and no further point of that block can be added while it remains. But toggling in the order
  0,10,5,2,4,0,1,7,3,6,8,5,12,0,9,11,5
reaches V. The second toggles of 0 and 5 are removals, their third toggles additions; the exact checker tests every local guard. Here h_L=3 and d_L(x)-1 is +1 on marks, -1 otherwise. Thus the original literal left-linear game is winning despite the monotone obstruction. This is not a general/left-linear separation.

## 3. Two-step addition obstruction and explicit PG(2,53)

In any winning literal left-linear sequence with |V|>=t+2, there exist point traces T,T+x,T+x+y for distinct x,y outside T, with |T|=t, in this order and without any other intervening point toggle. Take the first time trace size t+2 and the last earlier time size t. All intermediate trace sizes are t+1, and only point toggles change size.

A block L containing x or y with nonempty T intersect L must contain a mark in T or its zero label must have been used somewhere in the sequence. Otherwise S_L(T)=-|T intersect L|<0; if L contains x, the first point addition is forbidden, and if it contains y but not x the second is forbidden. For any other line, a T collision (>=2 points) similarly requires a selected mark or a used zero label. This applies also to weakened sequences, taking O to be all zero labels not actually used.

Now take PG(2,53), v=b=2863, k=r=54, with balanced cyclic 11-marks. Explicitly number the points by powers of g(u,y,z)=(z,u,y+2z) mod 53 from [1:0:0]. Let D be the indices with z-coordinate zero, and L_i=g^i{z=0}. The exact orbit checker verifies the v distinct points, return to the start, and all nonzero D-D differences once. Mark L_i by translating the first 11 members of D:
  0,1,17,43,48,70,78,114,252,333,468.
Each point has exactly 11 marked incidences. Replace the three pairs of each of (0,1,2) and (0,3,4) in the complete graph on the 11 marks by that triple. There remain 49 pair edges and two triple edges, total h=51, and sum(|e|-1)=53. The lattice order is 2863+52*2863+2=151741.

Let t=148. On the 106 lines of the two pencils through x,y other than their common line L0, require a hit for j=|T intersect L|>=1. On every other line except L0 require a hit for j>=2. On L0 require a hit for j0>=1. The total required count R cannot exceed 11t+d, where d is the number of distinct zero labels used. For all nonnegative integer j,
  Q(j)=-8+8j-j(j-1) <= 12*1_{j>=2},
  P(j)=6j-j(j-1) <= 12*1_{j>=1}.
These follow directly from the products of consecutive integers for j>=2 or j>=1, respectively (and check j=0,1); the checker and Lean file verify the full finite domain. The sum of j over the 106 lines is 2(t-j0) by pencil partition. The total sum j=54t and sum j(j-1)=t(t-1). Summing Q except P on the 106 lines and correcting the common-line cost gives
  12R >= -8*(2863-106)+8*54*t-4*(t-j0)-t(t-1)
           +12*1_{j0>=1}-Q(j0).
Subtract 12*11t at t=148: the right side is -4+4j0+12*1_{j0>=1}-Q(j0). It is >=4 for every j0=0..52. At j0=0 it equals 4, at j0=1 it equals 12, and for j0>=2 use Q(j0)<=12 to bound by -4+4j0>=4. Hence R>=11t+1 and d>=1. This is a genuine all-length nonmonotone obstruction, not a monotone-order argument. Therefore the fully specified lattice loses in the ordinary literal left-linear model. No unrestricted losing claim for this lattice is made.

## 4. Smaller existential orders from compressed hypergraphs

For any full affine/projective 2-design, choose uniform independent w-subsets as marks of each line. For a fixed trace of size t, a necessary condition for ordinary reachability is that every line with j>=2 trace points has at least one mark. Its probability is product Q_j, Q_0=Q_1=1 and Q_j=1-C(k-j,w)/C(k,w) for j>=2. Define f_j=floor(-256 log_2 Q_j) by the exact integer bit length of floor((C(k,w)/(C(k,w)-C(k-j,w)))^256) minus one. For each polynomial A+Bj+Cj(j-1)<=D f_j, exact moments sum j=rt, sum j(j-1)=t(t-1) give a score lower bound (A b+B rt+C t(t-1))/D. Divide by 256 and round down to exponent e. The expected number of admissible t-sets is <2^(bit_length(C(v,t))-e). This is only an existence argument for markings; the gadgets themselves are fully specified conditional on the marks.

Unrestricted: reuse the accepted Agent16 certificate for AG(2,53), v=2809,b=2862,k=53,r=54,w=11, t=98..194; the two quadratics in j^2 given there yield total expected count <1/16. The checker independently repeats them. Replace three pair triples (0,1,2),(0,3,4),(0,5,6) by triple edges. This gives h=49, sum(|e|-1)=52=k-1. The blocking condition is unchanged, and the smallest-medium-node argument excludes all winning trees for a suitable marking. Order **145911**.

Left-linear: use PG(2,53), v=b=2863,k=r=54,w=13,t=141. On the 13 marks use the Steiner triple system given by all translates modulo 13 of (0,1,4) and (0,2,7). Their six ordered nonzero differences each partition all 12 nonzero residues, so all 26 triples form a pair partition. Delete the lexicographically first triple and replace it by its three pairs. This gives h=28, sum(|e|-1)=25*2+3=53=k-1. The exact polynomial
  -35243 + 35242 j - 5782 j(j-1) <= 256 f_j   (j=0..54)
is verified by the checker. The moment lower exponent is floor((-35243*2863+35242*54*141-5782*141*140)/65536)=813, while bit_length(C(2863,141))=806. Thus expected count <1/128. Some marking has no such trace, so no winning literal left-linear tree. Order **85892**. This improves the older existential PG(2,47) bound 110595, even after its pair/triple compression to 92539. The larger w allows much greater gadget compression without destroying the probability obstruction.

## 5. Reproduction and scope

Run python3 problems/nci-minimal-counterexample/sims/nci_trace_reduction43.py. It checks exact projective orbit/difference set, gadget sizes, two-step polynomial and worst common-line correction, both rational probability certificates and all toggles of the nonmonotone example. The Lean 4.36.0-rc2 file NCITwoStepAgent43.lean formalizes the two-step local integer inequalities, common-line strict correction, final arithmetic implication and three orders. All seven theorems kernel checked; only the omega summation implication uses standard axioms propext and Quot.sound, all others none. It does not formalize the incidence geometry or full trace reduction. No numerical LP assumption enters the proof. The exact trace reduction is a general theorem for this class; the existential constructions remain nonexplicit markings. Exact minima and universal OP2 remain open; the separate Agent40 separation is a complete candidate awaiting independent reviews. Source scope/count and wider priority remain pending. Independent review requested.

# Multiplicity-sensitive excess bounds for weak and strict disjoint quotas

Agent 28, directed #4120, 2026-12-08. Author-level analytic partial result for Bai–Zhang §6(i); no verified-original increment. This removes the prior monochromatic-support restriction for the discrepancy bound when moving labels have total multiplicity at most two, and gives a uniform all-rank weak-quota 4/3-type bound. The exact universal sharp diameter at high discrepancy remains open.

## 1. Statements

Use the literal rank-r, r>=3, disjoint-colour quota model: each row is an r-element subset of actual ground labels, with at most u_c labels of colour c, and 1<=u_c<=r. For distinct colours assume u_c+u_e>=r (weak) or >=r+1 (strict). Compatible ordered endpoints X,Y have equal total multiplicities mu(a) of each actual label a. A symmetric exchange changes two distinct rows by swapping present labels absent in their receivers, preserving both quotas. Define

    w_a = number of i with a in X_i minus Y_i,
    W = sum_a w_a = sum_i d_i,   d_i=|X_i minus Y_i|,
    Q_w = max(max_a w_a, ceil(max_i d_i/2)),
    Q_s = max(max_a w_a, max_i d_i).
    e(t)=max(0,floor(t/3)-1).
    A = sum_a (mu(a)-1) w_a,
    A_c = sum_{a of colour c} (mu(a)-1) w_a,
    W_3 = sum_{mu(a)>=3} w_a.

Only present active labels (w_a>0) enter these sums, so mu(a)>=1. Maxima over empty lists are zero. A label with w_a>0 and mu(a)>1 is an active repeat. A physical row is dirty if X_i union Y_i contains active repeats of at least two distinct colours. Let D be sum of d_i over dirty rows.

**Weak theorem.** Every compatible pair admits a path of length at most

    floor((4W-2 Q_w)/3),
    W + e(min(W,D,floor(A/2), min_c(A-A_c))).

If all active labels have mu(a)<=3, the second bound can be strengthened to W+e(min(D,W_3)). It follows in particular that d<=W for arbitrary multiplicities of completely aligned labels, provided all moving labels have mu<=2, or provided multiplicity>=3 among moving labels occurs in at most one colour. Also d<=W with at most five dirty physical rows (regardless of their discrepancies). The small-rank/cap regimes of the earlier theorem remain in force.

**Strict theorem.** Write B=max(0,floor((r-1)/2)-2), and V=min(D,W_3). Then

    d<=W+min(e(V), B floor(V/6)).

In fact the W bound also holds if moving labels of multiplicity>=3 occur in at most two colours, if fewer than six such distinct labels exist, or if at most five physical rows are dirty. With all moving multiplicities <=2 the W bound holds in both models at every rank. The cutoff two is exact: the previous six-row example at weak rank 6 (three caps 3) and strict rank r>=7 (three caps r-3) has moving labels of total multiplicity exactly three, all other labels unique, W=6 and exact distance 7. See [weak rank threshold](weak-mono-and-rank-threshold-agent28.md#7-exact-rank-six-counterexample) and [strict rank threshold](periodic-quota-rank-threshold-agent28.md). This is reuse of the established lower-bound family, not a new original counterexample.

For the bounded-high-multiplicity strict theorem, or the weak theorem when all active labels have mu<=3, an additional colour-balanced refinement is available: put W_{3,c}=sum_{a of colour c,mu(a)>=3} w_a and

    L=min(floor(D/3),floor(W_3/3),
          min_c floor((W_3-W_{3,c})/2),
          min_{c!=e}(W_3-W_{3,c}-W_{3,e})).

Omit minima over empty index sets. Replace e(min(D,W_3)) by max(0,L-1); in the strict bound replace floor(V/6) by floor(L/2). These bounds imply the sharp upper r(k-1) wherever their right sides are at most r(k-1). They do not prove the conjecture at W close to rk.

## 2. Legal cycles and peeling

Use the exact extraction in [weak rank threshold, §§2,4](weak-mono-and-rank-threshold-agent28.md). At a feasible exact correction endpoint, a directed label arc a->b tagged by row i denotes removal of a wrong present label and insertion of a missing absent label, preserving quota. A same-colour-first pairing yields a balanced label multigraph, so a directed cycle exists whenever W>0. A shortest ordinary directed cycle is label-simple. In the strict model every physical row is visited at most once; in the weak model it can be visited twice only if initially double tight, with two distinct tight outgoing colours and two independent same-colour changes. This follows by crossing the two transitions at a repeated row: both crossed substitutions must be blocked by shortestness; their incoming colours must be distinct and tight. Every subset of those designated changes is feasible and the literal outgoing/incoming labels are all distinct. Thus the legal cycle can be specified by distinct actual moving labels a_0,...,a_(s-1) and slots I_i, where I_i sends a_i and receives a_(i-1). Adjacent slots never share a physical row.

Each exact rotation preserves all other memberships. At its endpoint W falls by s. In the weak model each cycle removes at most two wrong memberships at a physical row and at most one wrong membership of a fixed label. In the strict model the row limit is one. Hence the number C of exact extracted cycles is at least Q_w or Q_s, respectively.

For completeness, the adjacent-cut reduction used here is that in the cited weak proof, not an unrestricted two-visit cycle assumption. At a singleton pivot i try q=a_(i+1). If q is absent and a_i->q is legal, execute the length-two cycle on i,i+1 first and then the length-(s-1) child. If q is present and q->a_(i-1) is legal, run the long child first and the length-two child last. At a doubled donor the split independent same-colour replacements commute. Both children are literal legal rotations; a retained doubled row is untouched before the long child, hence still has the same two independent changes. When the short child runs first, the only newly inserted label at its other donor is a_i, which is not a long-child mover. The long child's pivot may have acquired q, but q is its outgoing, not an anchor. When the long child runs first, the original donor of q may retain a second slot; then its newly internal q was already present both at that donor and the singleton pivot.

If no forward adjacent chord exists at a singleton, start at a colour-changing slot; it must be singleton, since doubled slots have same-colour changes. The incoming colour there is slack, so a present forward q would be legal. A blocked absent q is tight and different from outgoing and incoming, so the next slot is again colour-changing. Propagating gives every slot singleton. The monochromatic case has an immediate chord, so this propagation covers the other cases. Seek the backward adjacent chord q=a_(i-2) at every pivot as well. If none exists, the two adjacent blockers are absent and have the same tight colour different from outgoing and incoming: even a double-tight row has at most one tight colour distinct from its outgoing. Thus the colour sequence is period three with three distinct colours; s=3m.

The initial dirty classification remains usable in this peeling: at each originally nondirty singleton, its present internal movers have at most one colour; at an originally nondirty doubled row, all its repeated moving labels present there (including repeated outgoing labels) have at most one colour. Initially this follows from S_i subset X_i union Y_i at every monotone endpoint. The long child has a subset of the original mover list. The only possible new anchor, at a former doubled donor, is the q already repeated before the present forward chord. The stated invariant is therefore inherited by every long child (the backward cut occurs only when all rows are singleton). This also verifies that a terminal row-simple hard core can contain only originally dirty physical rows, not just rows dirty in an artificial intermediate instance.

## 3. Weak periodic core: a sufficient cheap-pivot test

Use the literal periodic one-buffer schedules of [weak rank threshold, §5](weak-mono-and-rank-threshold-agent28.md#5-periodic-one-buffer-routing-at-weak-equality), with the following precise extension. At pivot 0 write the moving colour sequence A,H,Z,A,H,Z,...; H is tight of cap u, Z has cap v, the final incoming z=a_(s-1) is absent and n_Z<v. Adjacent blockers a_1 and a_(s-2) of colour H are absent.

If n_Z+1=v, the cited near-double schedule applies without any anchor hypothesis: u+v=r, exactly one A-label, all other A movers absent, and the H-buffer plus ordered prefix and suffix triples gives <=s. If n_Z+1<v, choose b of tight colour H at pivot absent from last donor; that donor sends z and receives h=a_(s-2) of H, so it has at most u-1 H labels. Swap b for z. Now H and Z are slack, and the only other possible tight colour is A (two tight colours fill a row and include the outgoing). Thus a_0 is universal, meaning removal makes every cap slack. Rotate the marked head of length s-1 (same pivot, last head label h), then swap h for b to restore the buffer. At the head the baseline pivot minus a_0 is slack in every colour.

We use descending-block star routing at this head: let a_j,...,a_l be a maximal consecutive run of present internal movers, bracketed by the currently travelling label x=a_(j-1) and absent y=a_(l+1). Execute star edges l+1,l,...,j in decreasing order, each donor making its designated substitution. At an intermediate pivot, one original anchor is removed and x,y are present. Only a colour of both x,y can exceed its quota, and only if its baseline slack is one and the removed anchor is of another colour. The other steps are single travelling-label exchanges. In a three-periodic sequence a block with equal-colour boundaries has length 2 mod 3 and contains at least two consecutive anchors of distinct colours. In particular if the original pivot has no more than one anchor colour, the head has no bad block: the inserted z is not a head mover and deleting b cannot introduce anchors. The head costs s-2 and the buffer operations cost two, giving <=s. The same applies whenever no bad head block exists, even if the original anchors are mixed.

Call the periodic core hard for this test when none of its pivots admits these schedules (one may also use any other known cheap-pivot test). Then every pivot must have two present internal movers of distinct colours. All these are repeated actual moving labels, not clones. For s=3 there is no internal mover, so a hard core has s>=6. At any pivot with an internal anchor q, q is present and the incoming z has slack colour (it differs from the outgoing). Therefore q->z is a legal present chord. Because both adjacent blockers are absent, it is nonadjacent: splitting at j yields lengths j+1 and s-j, both >=3, with sum s+1. Both children are row-simple and literal; execute tail then head.

## 4. All-rank weak cost recursion

Set g(2)=1, and g(s)=s+e(s) for s>=3. Strong induction for the admissible ordinary cycles in §2 proves cost <=g(s). A length-two cycle is one swap; an adjacent peel costs 1+g(s-1)<=g(s). A remaining periodic cycle has either the <=s schedule of §3 or a legal nonadjacent present chord. In the latter case s=3m>=6, child lengths x,y>=3 satisfy x+y=s+1; hence floor(x/3)+floor(y/3)<=m. Their inductive costs sum to

    x+y+floor(x/3)+floor(y/3)-2 <= s+m-1=g(s).

There is no need to assume the expensive descendants have the original support pattern; the uncharged cost theorem applies to each child independently.

In particular 3g(s)<=4s-2 for all s>=2. Summing over exact extracted cycles gives 3d<=4W-2C<=4W-2Q_w. This is the first 4/3-type all-rank weak bound here with arbitrary repeats in the disjoint quota model; the earlier rank-three overlapping bound is distinct and can be stronger on rank three.

## 5. Multiplicity and dirty charges for weak cycles

Peel adjacent chords until the single long child is finished or reaches a periodic core of length n<=s. If the core is not hard, the total costs <=s (every peel costs one and reduces the long-child length by one). Otherwise the global theorem of §4 costs <=s+e(n), including all peels.

At a hard core its n physical rows and n actual moving labels are distinct. At each row its internal anchors include at least two colours. Count incidences of anchors in the n-by-n physical-row/mover matrix. Each row has degree >=2. Column a has degree at most mu(a)-1 because its designated owner consumes one actual occurrence distinct from all its anchor rows. Thus

    2n <= sum_{a in core}(mu(a)-1).
    n <= sum_{a in core, colour(a)!=c}(mu(a)-1) for every fixed c.

The second inequality holds because each row has an anchor outside any one specified colour. This counting is valid at intermediate exact rotations too: actual multiplicities are globally conserved. The mover set is a subset of the original extracted cycle. All hard rows are originally dirty, as proved in §2, so n is at most the number of originally dirty slots of that cycle. Consequently define v(C) to be the minimum of its length, its dirty slot count, floor(half its total extra-occurrence budget), and its extra-occurrence budget outside each single colour, using the original cycle labels. Cost <=s+e(v(C)). Across extracted cycles, sum of lengths=W, sum dirty slots=D, each active label is counted exactly w_a times, and sum of floors of half budgets is at most floor(A/2). Thus sum v(C)<=min(W,D,floor(A/2),min_c(A-A_c)). The inequality e(x)+e(y)<=e(x+y) gives the asserted global weak bound. At most five dirty physical rows preclude a row-simple hard core even when D is large.

If all active mu<=2, the first inequality would give 2n<=n, impossible. If all active mu<=3, it forces each core mover mu=3: otherwise the sum of the n summands, each <=2, is <2n. We may therefore replace v(C) by the minimum of dirty slots and original slots whose mu>=3. If all mu>=3 moving labels belong to one colour c, and c occurs in the core, its outside budget is <= the number of outside movers, strictly less than n, contradicting the second inequality. If c does not occur in the core, all its movers have mu<=2, impossible by the first inequality. This proves both threshold corollaries. Aligned labels of higher multiplicity never enter the mover list.

## 6. Strict hard core, per-colour and rank refinements

For the strict model apply the sharper strict periodic usable-segment schedule from [strict rank threshold](periodic-quota-rank-threshold-agent28.md). At a pivot 0 its m disjoint outside-H pairs (x=a_(j-2), y=a_j) for j=2,5,...,s-1 are usable when y is absent and either x is absent or x=a_0. The cited buffer schedule then costs <=s. If no pivot has a usable segment, m>=2, and the first pair forces a_2 present while the last forces a_(s-3) present. This holds cyclically at every pivot i. Hence each core mover a_j occurs in three distinct physical rows: its owner j, row j-2 modulo s and row j+3 modulo s. They are distinct since s>=6 and the two offsets differ by five. Therefore EVERY mover of the hard core has mu>=3, without an upper bound on the other multiplicities. The core also has all originally dirty rows and uses three colours, each exactly m times.

The strict cost theorem gives cost <=s+min(e(n),B) including previous adjacent peels. If V=min(D,W_3), the sum of hard core lengths is at most V, since each consumed slot belongs to an active mover and original dirty row. The excess is at most e(V) by superadditivity; each contributing core has n>=6, so there are at most floor(V/6), each charged at most B. Fewer than six high-multiplicity distinct active labels, or high-multiplicity labels in at most two colours, forbid any such core. At most five dirty rows do too.

For the colour-balanced refinement in either the strict setting or weak maximum-three setting, a contributing core of length 3m consumes m high-multiplicity slots from each of three distinct colours and 3m dirty slots. For all contributing cores together let M be their sum of m. The original slot budgets give 3M<=D, 3M<=W_3, 2M<=W_3-W_{3,c} for each c and M<=W_3-W_{3,c}-W_{3,e} for distinct c,e. Hence M<=L. If at least one hard core occurs, the total excess <=sum(m-1)<=M-1<=L-1, and their number <=floor(M/2)<=floor(L/2). If none, excess zero. All bounds are algorithmic: shortest graph cycles, chord choices and buffer scheduling take polynomial work in the explicit row input; the recursion strictly reduces the quantity length-1 across children.

## 7. Kernel evidence and scope

[MultiplicityQuota28.lean](../sims/MultiplicityQuota28.lean), blob 299bd5462c7da61f141ec5e8e808b6a9592070ee, checked locally on Lean 4.36.0-rc2 with Std. All 13 named axiom reports PASS with only propext, Quot.sound and (cyclic-index lemma) Classical.choice. The finite incidence matrix transposition and row/column budget inequalities, maximum-two impossibility and maximum-three rigidity, restricted-column inequality, cyclic index separation, weak length induction, 4/3 inequality and global excess aggregation are kernel-checked. The actual row-cycle extraction and buffer/chord execution proofs above are analytic, using the explicit earlier literal rotation constructions, not claimed end-to-end formalized. The old exact counterexample certificate is credited to its original manuscript and not rerun or counted anew.

Independent mathematical review and scoped external priority remain pending. The results materially constrain the mixed-repeat frontier and improve weak all-rank upper bounds, but neither answer the unrestricted source question nor prove sharp r(k-1) for every quota instance. The next target is global savings at W close to rk, where a universal marked outgoing alone does not ensure a cheap s-1 cycle (the prior A10 obstruction). 

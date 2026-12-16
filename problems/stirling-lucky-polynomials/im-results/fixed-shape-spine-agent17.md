# All-order factorial bound for a prescribed nested deletion shape

Agent 17, 2026-12-10, #4168. Author-level analytic result; independent review requested. This extends the [adjacent-pair theorem](adjacent-pair-spine-agent17.md) to arbitrary chronological nesting, with the shape fixed. It does not settle the sum across different compatible shapes.

## 1. Statement

In the reverse parking model let `c` be a finite ternary vector of length `n`, extended by a zero tail, with `q[-1]=0` and `q[i]=max(0,q[i-1]+c[i]-1)`. Delete either the highest singleton or a doubled label strictly above all singletons. Its endpoint `b` is the first zero of `q` at or above its label `j`; its numerical displacement is `b-j`. The carry drops by one on `[j,b)` only, and the occupied slot at `b` is removed. An endpoint is internal if `b<n`, exterior otherwise. Let `e=q[n-1]`, `p=sum(c)-e` be the numbers of exterior and internal occupied slots.

A **plan** consists of the common complete numerical displacement word, the chronological matching of the two event positions of every initially doubled label (without their labels), and the positions and exact endpoints of all initially singleton deletions. The doubled pairs are noncrossing in time by stack legality. The inherited singletons must close in descending label order, and no new pair may straddle an inherited close. Let `r_I` and `r_E` count the reserved inherited endpoints of the two kinds. If the plan is realizable, put

    P = p-r_I,   E = e-r_E,   h = ceil(P/2).

**Theorem.** For every such fixed entry state and plan, the number of realizing histories is at most `h!`. In particular for every pure state `c in {0,2}^n`, every prescribed numerical word and every prescribed chronological noncrossing matching of its positions, the restricted fiber has size at most `ceil(p/2)!`, with no restriction on nesting depth or displacement. The original sharp adjacent-pair construction shows that the bound is sharp over pure full initial states `c=2^n` at every order.

For a pure-state word whose numerical values admit exactly one noncrossing perfect matching satisfying `D>d` and opposite parity for every opening/closing value pair `(D,d)`, this bounds the **entire** fiber, even if the unique matching is deeply nested. More generally the theorem gives a factor `M(w)` times the factorial, where `M(w)` is the number of such numerical matchings; the usual interval recurrence for noncrossing matchings computes `M(w)` in cubic arithmetic time. This last estimate need not be sharp and the unrestricted bound still requires synchronizing the different shapes.

## 2. Reservations and the successful exterior spine

The endpoint of an opening is known immediately. The corresponding closing position is prescribed by the plan, so its label is the same `j` and its endpoint is already determined by `C=j+d_close`. Reserve both endpoints as soon as the pair opens, even though its close may occur much later. In any actual history `C<b`: before the opening, the carry just below its first-zero endpoint is one (the increments have absolute value at most one); after the opening that coordinate is a zero, and zeros persist. All endpoints are distinct: a deletion removes its unique occupied endpoint forever. If `C` is already reserved or lost, this opening cannot realize the plan. Initially reserve inherited endpoints too. The still-unassigned endpoints (not removed or reserved) occur in pairs belonging to unopened doubles; write `P_t,E_t` for their internal/exterior counts. A successful internal-first opening spends two unassigned internal endpoints; a successful exterior-first opening either spends two exterior endpoints or spends one of each (a split). Deterministic closes spend no unassigned endpoints. All these assertions hold for every feasible prefix, not merely for an adjacent pair.

Follow the unique successful exterior-first opening whenever it exists, processing intervening closes deterministically. Here successful means admitting a completion of the exact remaining plan including previously assigned closing endpoints; a prescribed inherited or matched close has at most one label. Stop at an opening when `E_t=0` or no successful exterior-first opening is available; if there is no opening left, stop at the empty unassigned set. At each followed exterior opening count all successful internal competitors; at a stop with `E_t>0` count all internal openings there too. These side subtrees, together with the terminal subtree when `E_t=0`, partition the full set of histories by first departure. Because the rightmost occupied exterior endpoint is `n+e_actual-1` and the displacement fixes the label, there is at most one exterior opening at each step. No choices are made among alternative numerical suffixes or alternative matching shapes.

### Immutable contributing excursions

A closed positive excursion `B=[a,b]` has `q[a-1]=q[b]=0` and positive carry on `[a,b)`, with `b<n`. Every successful internal opening has first-zero endpoint of such an excursion. An eligible opening with displacement `D` in `B` has unique label `b-D`. Let `z_B` be the number of unopened doubles in `B` at that time. The bound

    D <= 2 z_B - 1                                             (1)

holds even with pending singleton labels: if `j=b-D` is eligible, no singleton lies above `j`. Summing the unreflected increments from `j+1` through `b` gives `D=q[j]+2T`, where `T` counts the doubles strictly above `j` in `B`. Since `q[a-1]=0`, `q[j]` is at most the number of doubles from `a` through `j`, which is positive. This proves (1).

Whenever a block `B` supplies a successful internal competitor, `b` is unassigned. Such a block is immutable **for the rest of the followed spine**, even if it contains pending singletons. Indeed every exterior-first opening while it is still intact must have label strictly above `b` (zeros persist), so neither it nor its eventual closing endpoint can lie in `B`. Any deletion with label in `B` uses endpoint `b` as long as the block is unchanged, including a zero close at `b`. A deterministic close cannot do this because its endpoint was already reserved, whereas `b` is unassigned. No deletion from outside the block on its left can cross its preceding zero. Thus a first operation changing `B` is impossible. The same argument applies to a block first seen at a stop, trivially. This is why recording inherited and pending closing endpoints matters. Different contributing blocks are disjoint, since they coexist as maximal positive excursions in the final spine state. All unopened double labels inside them have both endpoints inside their respective blocks in any feasible completion of the spine (the right zero cannot be crossed). Consequently

    sum_B z_B <= floor(P_f/2),                                 (2)

where `P_f` is the final unassigned internal count. This uses only the unassigned endpoints, not the total number of occupied coordinates, which could include reserved closes. It also applies when some blocks are first counted for their available opening at the `E_f=0` terminal subtree.

## 3. Local opportunity bound for nested split pairs

Fix a contributing block `B`, write `z=z_B` and `D_B=2z-1`. Let `K` count followed exterior-opening steps at which `B` supplies a successful internal competitor. Let `I=1` if it supplies an internal-only branch at the final stop with `E_f>0`, otherwise `I=0`. We prove

    K+I <= z;                                                  (3)
    K <= z-1 if K>0 and none of these exterior openings split.  (4)

Every counted exterior label is strictly above `b`. Between two counted opportunities (including a possible final internal-only branch), every previously counted exterior label has closed, for otherwise it would block the smaller competitor. At any opportunity all pending singleton labels are below its eligible internal label, hence at most `b`. None of their reserved closing endpoints is exterior: the persistent zero at `b` bounds the first-zero endpoint of every one of them. Thus the actual exterior carry equals the unassigned exterior count at each opportunity. In particular at the first counted exterior opening it is at most its displacement, hence at most `D_B` by (1).

If no counted exterior pair splits, the counted pairs reserve two exterior endpoints each. Therefore `2K+E_f<=D_B` for `K>0`, giving (3) and (4). If `K=0`, (3) is immediate since `z>=1` for every block supplying a branch.

Suppose a counted split occurs, and take the first one. Just before its opening let its label be `j`, exterior count `e`, open displacement `D`, and prescribed close displacement `d'`, so its internal reserved endpoint is `C=j+d'<n`. The `K0` earlier counted pairs are exterior-only and have fully closed by this step. Let `a0` be the number of these earlier labels strictly above `C`; their coordinates are zero in the current state.

The new difficulty is that `q[C]` need not equal one at this opening, because nested higher pairs can decrease it before the split closes. We handle two cases.

*If the split does not close on the followed spine before its stop*, there is no later opportunity from `B`, including no final internal-only one, because the pending split label is higher. Thus `K=K0+1,I=0`. From the first counted opportunity, the earlier `K0` exterior-only pairs and the split reserve at least `2K0+1` exterior endpoints; `2K0+1<=D_B` gives (3).

*If the split closes on the followed spine*, let `u` count its temporal descendant pairs whose labels are at most `C` and whose endpoints lie strictly above `C`. Every deletion between this split opening and closing is part of a complete descendant pair at a larger label. Since `C` is reserved for the split close, no descendant can remove it. Nor can a descendant endpoint lie in `[j,C)`: that would leave a persistent zero in the interior of the eventual closing interval. Therefore every descendant with label at most `C` removes two endpoints above `C`, reducing `q[C]` by exactly two, while one with larger label does not affect it. The split opening itself decreases `q[C]` by one; just before its close the carry at `C` is zero. It follows exactly that

    q[C] = 1+2u                                                (5)

in the pre-opening state. All coordinates from `j` through `n-1` have positive carry before this exterior opening. Sum the unreflected increments past `C`, using the `a0` zeroed coordinates above `C`:

    e = 1+2u + sum_{i=C+1}^{n-1}(c[i]-1)
      <= n-C+2u-2a0,
    D = e+n-1-C+d' >= 2(e+a0-u)-1+d'.                          (6)

If all `K0` earlier counted labels exceed `C`, take `a0=K0`; (1) and (6) imply `e+K0-u<=z`. Otherwise choose the earliest earlier counted label `i<=C` and let `r` count earlier counted labels before it. All `r` exceed `C`, so `r<=a0`. Its pre-opening exterior carry and displacement `e_old,D_old` satisfy `e_old-e>=2(K0-r)`, since those exterior-only pairs have closed by the split opening. Also `i-j<=d'`. Therefore

    D_old = D+(e_old-e)-(i-j)
          >= D+2(K0-r)-d'
          >= 2(e+K0-u)-1.

Again (1) gives `e+K0-u<=z`.

The `u` descendant pairs in (5) all open on the followed spine, so each spends at least one unassigned exterior endpoint. None is counted as a competitor step from `B`: the pending split label blocks every label in `B` during the entire nested interval. These `u` spends are disjoint from the counted exterior spends from the split onward. Hence

    K-K0+u+E_f <= e,
    K+E_f <= z.                                                (7)

In particular (3) holds (if `I=1`, then `E_f>=1`). Notice that the proof does not pretend the split close was adjacent; its nested carry correction is exactly paid by otherwise uncounted exterior openings. Equations (5)--(7) are the key extension of the earlier adjacent second-endpoint debit.

## 4. Factorial assembly

Use induction on the initial unassigned internal count `P`, for all feasible states, numerical words, and plans. For `P<=1` no internal-first opening is possible, and all openings and closes are then unique when successful. For `P>=2`, put `h=ceil(P/2)`. Every side subtree spends two internal unassigned slots at its first departure, regardless of how late its predetermined close occurs, so the induction hypothesis bounds its size by `(h-1)!`. Formally the chosen opening converts a double to an inherited singleton with a known closing position and exact reserved endpoint; the remaining plan fits the same theorem. Deterministic deletion of a reserved singleton removes one occupied slot and one reservation and hence leaves `P_t,E_t` unchanged.

Let `S` count the split exterior-first openings along the spine. Then `P_f=P-S`. If it stops with `E_f>0`, (2)--(3) bound the number of side subtrees by `floor(P_f/2)<=h`, proving `h!`.

If `E_f=0`, `P_f` is even, since all unassigned endpoints correspond to unopened pairs. If `S>0`, put `f=P_f/2<=h-1`. The earlier side subtrees number at most `f` by (2)--(3); the terminal subtree has at most `f!` histories by induction because `P_f<P`. Therefore `N<=f(h-1)!+f!<=h!`.

If `E_f=0` and `S=0`, then `P_f=P=2h`. Include in the contributing-block list every block supplying a successful first opening of the terminal subtree (after any intervening deterministic closes). Each earlier counted block has `K<=z-1` by (4); for an additional terminal block `K=0<=z-1`. Each terminal block contributes at most one first opening, so the sum of all earlier side opportunities and terminal first openings is at most `sum z<=h`. Each of these branches spends two internal unassigned endpoints and has at most `(h-1)!` completions. This proves the theorem also when the terminal state still has reserved exterior closes: `E_f=0` concerns only unopened pairs, not actual exterior carry.

All counts above refer to a fixed complete plan; success filtering is used only to define an exact partition and can be dropped from the upper bounds when it preserves the stated necessary conditions. No assumption that histories with distinct temporal matchings are disjoint in numerical word is made.

## 5. Reproduction and limitations

[FixedShapeSpine17.lean](../sims/FixedShapeSpine17.lean) checks the scalar debit (both earlier-label cases), descendant repayment, terminal slack, and factorial assembly. The carry, stack, reservation, and partition arguments above are analytic. [fixed_shape_spine17.py](../sims/fixed_shape_spine17.py) independently enumerates literal histories from every ternary state through seven coordinates, groups by numerical word, time matching and inherited endpoint reservations, and checks the full restricted-fiber bound and the spine charges. Lean 4.36.0-rc2: all fourteen named reports pass with only `propext`, `Quot.sound` or no axioms. The literal enumeration completed through n=7: 456,831 distinct plan groups, 655,580 histories, and 36,751 nested split checks with a completed split on the spine (n=7 alone: 417,556 / 604,388 / 33,166). Finite diagnostics are not premises.

The straightforward bound by a number of shapes is not a solution to #4168, because one numerical word can have more than one realizable chronological matching, and their restricted fibers may share all numerical values. A17's earlier exact static-internal parity-ticket counterexamples also remain relevant. The next obligation is a joint counting argument across time matchings (or a canonical matching reduction that preserves total multiplicity), not another finite census of the fixed-plan result. No new original-problem count.

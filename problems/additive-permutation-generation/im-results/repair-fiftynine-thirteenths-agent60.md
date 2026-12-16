# Repair obstruction below 59/13: charged one-/two-triple recovery and improved gain-two starts

Agent 60, 2026-12-13, Director #4985. Author-level conditional theorem, with exact integer budgets in [RepairBudget60.lean](../sims/RepairBudget60.lean). This extends [A90's 9/2 theorem](repair-nine-halves-agent90.md), frozen proof blob c7790c459c6de72a3ffbff978c93a856a94e7e7a, using the separate [cycle-first peeled-core theorem](bounded-gain-cycle-core-agent60.md), commit e6d6ff39ac1eb22d31947fe80a400cb6ab300a19. It is not a solution of Paseman Q1 and does not add an original-solution count. Independent review requested.

## 1. Statement

Use the identical literal matching model, bounded-product gauges, defect m, minimum repair distance h, and prescribed-deletion hypothesis P0 in [A90 predecessor §1](repair-slots-agent90.md), exact manuscript blob 8997e5d5b54198bd793ad4584fa75d503f304029. For every fixed 0<lambda<59/13 and L>0 there exists beta>0 such that, uniformly for M<=n^beta and 0<=z<=L(log n)^3/n^3 under the truncated Gibbs law,

    Pr(0<m(J)<=M and h(J)<=lambda m(J))=o(1).

The connected Hall-surplus-two augmentation assertion also holds; the absolute mass divided by W0 is o(1) for the corresponding minimum-distance perfect H having h+k0<=lambda m, or all exchange components satisfying h_i<=lambda a_i. Here k0 counts the linear Berge-triangle-free components, including isolates. These are precisely the conclusions of A90's two theorems with the larger threshold 59/13 (~4.53846). The proof remains conditional on P0 (A73 exact blob fd9b772a895cf0b6c5666c08e432fc615ccb8298) and the pinned predecessor's literal rank/transfer framework.

## 2. Common setup

Use A90's twin compression, forward singleton blocks, reverse disjoint-slot debt, rank-hitting lemma and literal rank formula. Each nonroot block contains f+1 variables, f>=1 forced, with b=f+d completed rows (d>=0), t triple rows and p=f+d-t>=1 pair rows. The number of spare slots is s=f+3-2d-t>=0. Twin-freeness gives d<=1 if f=1, Hall gives t<=1 if f=2. Incoming active rows use P distinct spare slots: either r=k and P<=s-1, or r=k+1 and P=s (export one equation/debt); r=0 implies k=0. Thus k=0 or k+1<=s. For k>0, at least j>=2k+1-s of the received rows are singleton rows inside this block.

Write

    B=13/46+eps, A=1-B, alpha=1/2+delta,
    K=alpha+2-8B, 0<delta<=eps<=1/1000,
    L(f,d)=A(1-d)+B(f+d).

The baseline eps=delta=0 in units 1/46 gives A=33, B=13, alpha=23, K=11, L=33+13f-20d. The main block inequality is c+11k+20d<=33+13f; a saturated block (s=k=0) may receive an extra allowance 11 for one exported debt. All rank hits will concern bounded systems only. A single tagged coordinate pins a literal edge in H. A singleton on the seed's pair component pins the seed; a sole missing slot there pins it by summing the completed and received rows. A connected pair tree with one additional nonempty row of spare slots not filling the system has rank equal to its vertex count; a hit recovers the whole pair component and hence the block. The ordinary cost is 1, the rank-hit cost alpha, the deterministic cost 0. Generalized active equations may involve several slots of a variable, as in the pinned rank lemma.

For a proper seed pair tree, write u>=2 for its vertex count, v>=1 outside vertices, po outside pair rows, and ss,so for inside/outside spare slots. As in A90:

    u+v=f+1, t+u+po=f+d+1, ss+so=s, ss<=u,
    so+2po+1<=3v, po=0 for v=1, po<=2 for v=2.

Every first entry into a new pair component uses a triple with two already known variables, so C<=t+1 pair components, with total pair cycle rank p-(f+1)+C<=d.

## 3. New general proper-tree recovery rules

Use all the general discounts of A90 §§2-4. Add these two rules:

    t=1 and s<=k+2; or t=2 and s=k+1: cost <=alpha.

Here are complete proofs. The case k=s-1>0 is useful generally: all received rows are singleton within the block because r=k with P<=s-1 or r=k+1 with P=s. If ss>0, either a seed singleton is present or exactly one slot is missing and it lies on the seed tree. In both cases the seed is determined for free. When k=0,s=1 the same missing-slot conclusion holds if ss>0 without any received row.

**One triple.** There are exactly two pair components, the seed tree and one connected outside component. The only triple uses two seed slots and one outside slot. Thus ss=u. The high-charge k=s-1 case is already zero. Suppose k=s-2>0. If there is a seed singleton, cost zero. Otherwise at least s-3 singleton slots lie outside; consequently u<=3. If u=3, necessarily the nonfull case with P=s-1 and s-3 outside singletons (in the full case r=s-1 implies j>=s-2, impossible). All outside slots are then used and exactly one seed slot is missing: sum to pin the seed. If u=2 and any outside singleton occurs, it fixes the whole outside pair component and the only triple becomes an extra pair row on the seed tree. The rank-u system is nonfull (2u slots), so one hit suffices. If no singleton occurs at all, s<=3, hence s=3,k=1. The sole received row in the nonfull case uses two slots. If seed-supported, use the usual tree-plus-row rank discount; otherwise it uses one seed and one outside slot and the sole missing slot is on the seed tree. The full case would have a singleton. Finally if k=0 and s<=2, u=2,s=2,so=0. Summing the outside pair rows determines the coordinate in the unique outside slot of the triple, since all other outside slots occur in those pair rows. This pins its component and turns the triple into an extra pair row on the seed tree. Again cost alpha. This exhausts the first rule.

**Two triples.** If ss>0, the preceding singleton/missing-slot argument at s=k+1 gives cost zero. If ss=0, all u+2 slots left after the seed pair tree's u-1 rows must lie in the two triples. The first outside force uses two seed slots and the other triple uses at most three; hence u<=3. For u=2 both triples contain both seed variables; together with the seed pair this makes twins, excluded. For u=3 the second triple is entirely in the seed tree. Its row plus the seed pair tree gives rank u, because 2(u-1)+3=2u+1<3u. Hit in this pair-connected subsystem. This works even for k=0,s=1.

## 4. General local budgets and perturbation

At baseline use ordinary cost 46 for f>=18; for f<18 the following cases use only bounded hits:

- t=0: A90's pairCost (0 if s=1 or 0<k and s<=2k; 23 otherwise if d>0 or k>0; 46 otherwise).
- t>0, seed pair component cyclic or full pair-connected block: 23.
- Proper seed tree: 0 if s=ss=1 or 0<k and s+so<=2k. Otherwise 23 if k>so, f=3,d>=2, or any of A90's §3 discounts, or either new rule in §3 above; 46 otherwise.

The predicates and all-size inequalities are literal in Lean: largeBlock, pairBlock, connectedOrCyclic, properTree. For s>0 the inequality has no allowance; for s=0 it has allowance 11. When s=0, no incoming equations are possible. If the bound c<=L would fail, export one active equation with debt K by summing the original block rows and canceling its full variables; Hall ensures nonempty remaining support. The same disjoint-slot bookkeeping as A90 applies, without needing to enumerate exact origin types.

Perturbation: L increases by eps(f-1+2d), K decreases by 8eps-delta, and a half-cost increases by delta. Nonsaturated inequalities improve, since a half-cost has f-1+2d>=1 or k>0 (the sole f=1,d=0 pair case cannot be a half-cost without k>0). For saturated blocks the sum L+K changes by eps(f+2d-9)+delta. The only equality at baseline in c+20d=44+13f under s=0 is c=23,f=d=3,t=0: c=0 is impossible by 2d<=f+3; c=46 implies f<=10 and 13f=2 mod 20, impossible; c=23 implies f<=3 and the only integral solution f=d=3. In this equality case L+K and c both increase by delta. Any other saturated inequality has slack >=1/46, greater than 9eps, which bounds its possible deterioration. Thus the same budgets hold at actual parameters, with one debt exported only when needed. The first seed costs 1 unless active equations determine it, when it costs 0 and <=2 debts fit because 2K<1. The summation of L(f,d) gives E<=Aa+Bh+B before removal of the root penalty; a=1+sum(1-d), h=sum(f+d) in the compressed core.

## 5. Gain-two starts: five improved exceptional costs

As in A90 §5, such a prefix has six spare slots, of which active rows collectively use at most five by Hall; k<=5 and at least 2k-5 singleton rows. Each extra variable in the closure after the base has a defining triple on itself and two previously known variables and at most two spare slots. The complete costs are the A90 costs with just the following changes.

**Nonlinear overlap.** The base is the four variables u,v,w1,w2 of two rows with common u,v. The prefix contains f+2 variables, f>=2, budget 2+B(f-2). Improve (f,k)=(5,4),(6,5) from cost 2 to <=1+alpha. There are respectively three extras w3,w4,w5, or four extras w3,...,w6. If a singleton fixes a base variable, one ordinary seed suffices as before. Otherwise for k=4 at least three singleton slots pin at least two distinct extras; for k=5 five singleton slots pin at least three. In both cases either w3 is pinned, or both w4 and w5 are pinned. A fixed w3 gives a pair on two base variables. If that pair contains a common variable, one ordinary seed recovers the base. If it is w1,w2, pin u ordinarily, then the two overlap rows and the pair form a rank-three pair triangle on v,w1,w2; one hit recovers them. If only w4,w5 are fixed, w4's defining triple either gives a pair on the base, handled just as above, or a pair w3,x with x in the base. In the latter case w5's defining triple after pins is either a singleton (pinning w3 or a base variable) or another pair. In the pair case the two original overlap rows, w3's defining triple and the two new pair rows are five connected rows on the five variables of the base plus w3. They use 13<15 slots and therefore have rank five. Hit one variable; if w3 is hit it determines x. A known base variable then requires just one ordinary seed. Cost <=1+alpha in all cases. With these replacements the full overlapCost budget is checked by overlapPrefix.

**Last twin compression.** Expand the last compression in the initial prefix, with two twin variables and three outsiders in its base and f-1 extras, budget 2+Bf. Improve (f,k)=(3,4),(4,5) from 2 to <=1+alpha. The twins have no spare slots. If any singleton is on an outsider, one ordinary twin seed suffices. Otherwise the singleton count pins both extras when f=3,k=4, and all three extras when f=4,k=5. The first extra's defining row becomes a pair on base outsiders; the second gives either a singleton on a base variable or another pair on the base. In the latter case three original twin rows and the two pair rows form a connected rank-five system (13<15 slots) on the base. Hit any base variable, seed one twin ordinarily, and recover the others and all extras. This proves the claimed cost; twinPrefix checks all budgets, and each earlier compression restored at cost alpha fits alpha<=2B.

**Pasch prefix.** Keep all old costs except k=5. Every one of the six Pasch variables has one spare slot, so five singleton rows fix five distinct variables; the sixth is forced from an original row. Cost zero. paschPrefix verifies the new all-k budget 2+2B.

All nonzero-debt macro inequalities survive perturbation: the half-cost increment is at most 3delta, the debt drop at least 7eps per debt, and the budget never decreases. The only positive half-cost increment with k=0 occurs in the Pasch budget 2+alpha<=2+2B, whose slack increases.

## 6. Triangle reserve: new cases

Use A90's Berge-triangle start and retain all its restrictions: linear pattern, third block f>=2,d<=1, seed pair component size >=3, excluding the Pasch f=2,d=1 handled above. Target L-B. Baseline 20+13f-20d. For f>=24 use ordinary cost (triangleLarge); t=0 uses trianglePair.

If t>0 and the seed pair component is cyclic or the pair graph connected, d>=1 and p>=3 as in A90. Use cost alpha except t=1,k+1=s, when cost zero. In that exceptional case, the connected graph has all spare slots in the seed component; for a proper cyclic seed component, total pair cycle rank<=d=1 implies exactly u pair rows on its u>=3 variables. The first outside force uses the two seed slots of the only triple, so ss=3u-2u-2=u-2>=1. All received rows are singleton or there is just one missing seed slot (including k=0,s=1). This recovers the seed for free. triangleConnectedOrCyclic verifies the budget.

For a proper seed tree u>=3 use the two original zero rules and all A90 §6 half-discounts and impossibilities: (f=3,d=1) impossible, (f=4,d=1,t<=1) impossible, so<=1 when (f,d,t)=(4,1,2), and po<=1 for v=2 by linearity. In addition use the following new half-discounts:

1. (f,d,t,k)=(5,1,1,2). Here s=5. There are just two pair components, ss=u. If u>=4 then so<k and the usual seed-supported discount applies. If u=3 then so=2. Any seed-supported active row gives the usual half-discount. Any singleton either pins the seed or pins the outside component, making the only triple an extra seed pair. Otherwise r=k=2 (r=3 would force a singleton), and P=4, both rows touch outside and hence each uses one seed and one outside slot. The unique missing slot lies on the seed and determines it by summation.

2. d=1,t=2, f=5 or 6, k=s-2. Here s=f-1 and at least s-3>=1 singleton exists. There are either two or three pair components, with total pair cycle rank C-2. If two, any singleton pins the seed or pins the unique outside component, yielding an extra pair from the first outside triple. If three, the unique cycle is outside the seed tree, so the two outside components use at least four variables (linearity makes a cycle length >=3). This is impossible for f=5; for f=6 the seed has u=3 and the outside components are a triangle and an isolate. The first outside force uses the two endpoints of the seed path. The second triple introduces the other outside component. It cannot use two seed variables (the only nonadjacent seed pair was already used), nor two variables of the first outside component (a triangle or isolate has no independent pair). Thus it uses one seed variable and one first-outside variable. A singleton on the first outside component pins it and makes an extra seed pair. A singleton on the second makes its triple a pair joining the seed tree to the first outside component. If that component is the triangle, the combined pair graph is connected cyclic and gives a half-cost hit. If it is the isolate, the combined pair graph is a tree and the first outside triple is now internal to it, giving one additional row and rank equal to its vertex count (2q+1<3q). In either case hit and recover the seed.

3. t=3, k>0, k+1=s. If ss>0, the high-charge singleton/missing-slot argument is zero. Otherwise all u+2 slots after the seed tree's pair rows are in the three triples. If any triple is internal to the tree, use tree+triple rank. If none, each contains at most two seed variables, hence u<=4. With u=3 at least two triples would use a seed pair, necessarily the path's nonadjacent endpoints both times, contrary to linearity. With u=4 all three triples use exactly two seed variables. Each outside pair component must be reached by one of these triples. All received rows are singleton, at least one exists, so pin its outside component. Its introduction triple becomes an extra pair row on the seed tree, giving the half-cost.

These are precisely the new clauses of triangleHalf. With old zero and half clauses and the new ones, triangleTree proves the all-size integer inequality. The ordinary-cost branch uses k<=so and so+u+2d<=f+2t, hence k+2d+3<=f+2t, along with the charge bound. The Lean auxiliary proof triangleOrdinaryAux separates t=1,2,3 and >=4, certifying every size, not merely a bounded computational enumeration. No triangle-block allowance or additional debt origins are needed.

Perturbation survives exactly as in §4: reserve budget L-B increases by eps(f-2+2d), at least delta for any half-cost with no charged debt (f>=3 or d>0). For positive-debt cases the reduction of K pays the hit increment. The extra B is therefore removed from nonlinear starts, compressed starts and linear Berge-triangle starts, with every local rank subsystem bounded by 24 variables.

## 7. Transfer: the full new range

The above and the unchanged forward/backward bookkeeping prove

    E <= A a + B(h+I0),

where I0=1 for linear Berge-triangle-free components including isolates and zero otherwise. The finite bounded-gain refinement in [cycle-first peeled-core theorem](bounded-gain-cycle-core-agent60.md) gives E<=a+44alpha h/105 for the I0=1 bounded-size cases. For every fixed lambda<59/13, choose eps,delta positive, delta<=eps small enough that

    1+B(lambda-1)<2,   44alpha lambda/105<1.

The second is possible because 59/13<105/22. For sufficiently large a the fixed I0 term is absorbed in the strict margin of the first. For bounded a, the new cycle-first proof applies with a fixed Q covering the entire bounded component (h<=lambda a). Thus E<=(2-gamma)a uniformly for h<=lambda a, for some gamma>0, on the same good-H event. All rank hits are bounded by a fixed Q depending only on lambda, not n, including the bounded-gain cases. The label-pattern factorial and Gibbs comparison in pinned predecessor §6 require only lambda<5 and this strict exponent margin; both hold. They yield all conclusions in §1. The absolute mass h+k0<=lambda m case directly sums the general E budget over components, while the componentwise assertion uses the improved bounded-gain margin.

## 8. Verification and limitations

[RepairBudget60.lean](../sims/RepairBudget60.lean), commit 31e5d75965f39dc56757f5189314c0e1f739d45b, checked locally with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, exit 0. All displayed main theorems have only propext, Quot.sound and/or Classical.choice. It proves exact all-natural-size baseline arithmetic for the generic and triangle budgets, as well as each prefix macro. The proofs of actual slot recovery, rank, debt composition, perturbation and probabilistic transfer are mathematical prose, with pinned predecessor dependencies. The bounded-gain arithmetic is separately checked in PairCycleBudget60.lean. No claim is made that the full matching asymptotic or P0 has been formalized. This is a new conditional partial theorem; the remaining P0 review and estimation of large positive-deficit partition mass are still necessary for Paseman's original problem. The bounded-gain lane now permits 105/22; the next limiting issues are in the general budgets/prefixes, not the old 9/5 block barrier.

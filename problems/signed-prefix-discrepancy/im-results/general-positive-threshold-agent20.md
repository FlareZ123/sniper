# A positive universal growth threshold under phase divergence

Agent20, 2 December 2026. **New companion theorem candidate; independent review and external priority not yet audited.** The original MO 515847 is already negatively resolved by the half-growth counterexample candidates; this theorem gives a lower bound for the optimal unrestricted threshold, not a second original solution.

## Theorem

Let `(a_n)` be any sequence of positive integers, with no order or distinctness assumption. Write `S_n = a_1+...+a_n` and `M(n)=min |sum_{i<=n} eps_i a_i|`, with every sign independently ±1. Assume
```
sum_n ||a_n theta|| = infinity  for every theta in R\Z.
```
Let `b_* > 0` be the unique positive root of `2 b(1+b)^2=1`, put `p_*=b_*/(1+b_*)`, and let `r_*>0` solve `r_*(1+r_*)=p_*`. Numerically,
```
b_* = 0.297156508177424...
p_* = 0.229083002940752...
r_* = 0.192158221030966...
```
If `limsup a_n/S_{n-1} < r_*`, then `M(n)<=1` for every sufficiently large n (indeed M(n) equals S_n mod 2).

Thus the unrestricted universal critical constant, defined as the supremum of sufficient strict-growth constants, lies in `[r_*,1/2]`: the upper bound follows from the strict half-growth examples in [strict-half-agent20.md](strict-half-agent20.md). Equality at either bound is not asserted. In the adjacent-consecutive-pair subclass the latter manuscript already proves the exact threshold 1/2.

## 1. Subset-sum gaps

All subsequences below are sets of **indices**, with inherited values and order. Repetitions are permitted. For an index set B, let F(B) be its finite subset sums, including 0. Say B has bounded prefix gaps if there is an integer G>=1 such that every finite prefix of B has consecutive subset-sum gaps at most G between 0 and its total (a singleton imposes no condition).

If an appended positive integer a has a <= S+K, where S is the previous total, then the new subset-sum set is X union (X+a). Its maximum gap is at most max(G,K), provided X has gaps at most G. When a>S the only new gap between the two spans has length a-S. When a<=S the spans overlap: any open interval between consecutive points of the union lies inside one of the spans and cannot exceed its gap bound. This proves the assertion, including touching endpoints. Induction shows that a uniform upper bound for a minus the preceding subsequence total implies bounded prefix gaps. Deleting any finite collection of total mass R increases that upper bound by at most R, so finite deletions retain bounded prefix gaps.

For an infinite B with bounded prefix gaps, F(B) meets every sufficiently long interval of nonnegative integers, since its prefix totals tend to infinity. Its phase-exception set
```
H(B) = {theta in R/Z : sum_{i in B} ||a_i theta|| < infinity}
```
is countable. Here is a proof allowing repeats and arbitrary order. Every tail starting at an index N has some finite gap bound G_N, by the finite deletion observation. Let H_N be the set of phases whose sum over that tail is at most 1/16. If theta and phi in H_N differ by a nonzero circular distance psi < 1/(8 G_N), the tail subset-sum set contains a t in [1/(4 psi),3/(8 psi)], because this interval has length >G_N. Then ||t(theta-phi)||>=1/4, whereas the triangle inequality over the finite sum representing t gives <=1/8. Hence H_N is a separated subset of the compact circle and is finite. Since H(B) is contained in the union of H_N, it is countable.

## 2. A finite correction set

We use the following finite-support thickness principle, in an index-multiset form. If B1,B2,C are pairwise disjoint index sets, F(B1) and F(B2) have bounded gaps on the positive integers, and C has the stated phase divergence at every nonzero phase, then some finite E contained in C makes F(B1 union B2 union E) thick (contains arbitrarily long intervals of integers).

This is the mechanism of Steve Fan, *Strongly complete sets and a conjecture of Erdős*, [arXiv:2607.14071v3](https://arxiv.org/html/2607.14071v3), Lemma 2.2 (itself a refinement of Bergelson–Simmons). For clarity about repetitions and order, here is the argument with indices; the external input is the piecewise-Bohr sumset theorem of Bergelson–Furstenberg–Weiss, *Piecewise-Bohr Sets of Integers and Combinatorial Number Theory* (2006). Its hypotheses hold because F(B1),F(B2), being syndetic on the positive integers, have positive upper Banach density in Z.

By that theorem their sum contains J intersect {n: n v in U}, with J thick in Z, v in a finite-dimensional torus and U open meeting H=closure(Z v). (This intersection can be nonempty; the defining Bohr set is nonempty.) Define K_N as the closure of {t v: t is a subset sum of C at indices >=N} including t=0, and G=intersection K_N. The nested K_N are nonempty compact sets. G is closed under addition: for x,y in G, approximate x by a finite tail sum, then approximate y using indices strictly later than all those used for x. Thus the sum approximates x+y in each K_N. A compact closed subsemigroup containing zero in a compact group is a group: positive multiples of any x recur to zero, so limits of nonnegative multiples give -x. Hence G is a closed subgroup of H.

If G were a proper subgroup of H, some integer character of the ambient torus would be trivial on G and nontrivial on H. This is the standard separation property of closed subgroups of a torus (alternatively approximate a continuous G-invariant function distinguishing a point of H outside G from 0 by trigonometric polynomials, average over G, and observe that only characters trivial on G survive). For the selected character, let theta be its evaluation on v modulo 1; theta is nonzero. Nested compactness implies that for some N, every finite tail subset sum t obeys ||t theta|| <= epsilon, for any fixed 0<epsilon<1/4. In particular every a_i theta has a representative in [-epsilon,epsilon]. The sum of the positive representatives in the tail is at most epsilon: otherwise a finite subset crosses epsilon but stays <=2 epsilon<1/2, contradicting the subset-sum norm bound. The negative representatives obey the same bound in absolute value. Thus the entire tail phase sum is at most 2 epsilon, contradiction. Therefore G=H.

The subset sums of C are now dense under t -> t v in H. Compactness supplies a finite set D of such numerical sums whose translates D v+U cover H. Choose a finite set E of indices of C containing all supports of these sums. The thick set J can be eroded by the finite shifts D: T={n: n-d in J for all d in D} is still thick. For n in T, some d in D has (n-d)v in U. Then n-d in F(B1)+F(B2) and d in F(E). All indices are disjoint, giving n in F(B1 union B2 union E). This proves the principle, and because this subset-sum set is nonnegative, the thick intervals obtained are nonnegative.

Now suppose additionally that B1,B2,C partition all indices and each has bounded prefix gaps. Choose E as above and let G_C>=1 be a prefix-gap bound of C without E. Thickness provides a **finite** index set F contained in B1 union B2 union E whose subset sums contain G_C+1 consecutive integers: choose finite representations of every member of one such interval and take their union. Therefore its signed sums contain
```
h-G_C, h-G_C+2, ..., h+G_C
```
for an integer h (double subset sums minus the total of F). For every sufficiently large prefix n, all of F and E are present. The signed sums of the remaining terms from B1 and B2 can each be chosen bounded in absolute value by a fixed constant: their finite deletions preserve bounded prefix gaps, and twice a subset sum nearest the midpoint minus the total has magnitude at most the gap bound. Give the finitely many remaining E terms arbitrary fixed signs. Let d denote the resulting bounded integer sum. The terms of C without E in the prefix have signed sums between their negative and positive totals with gaps <=2 G_C; their total tends to infinity. Thus one of these signed sums c satisfies |d+c+h|<=G_C once n is large. Choose a signed sum of F nearest to -d-c in the displayed step-two interval. The error is <=1. This assigns **every** term of the prefix exactly one sign; parity makes the minimum exactly S_n mod 2. The finite correction set is fixed, not chosen anew depending on n.

The rest of the proof constructs the required three-component partition under the growth bound.

## 3. Separating a protected phase skeleton C0

Choose r>0 strictly between the limsup and r_*. Disregarding a finite initial segment for growth estimates, a_n<=r S_{n-1}. Start a partition into C0 and D with a positive finite initial mass in C0, enough to ensure its current load L>=r S (e.g. put the initial prefix there). At each further term a, with preceding full total S, put a into D if L>=r(S+a), and into C0 otherwise.

Inductively L>=r S: the D choice guarantees it directly and the C0 choice changes L-rS by (1-r)a>0. Hence each C0 assignment has a<=rS<=L. In fact **every** term is <= the preceding C0 load after initialization. Both parts are infinite: if C0 stopped receiving terms its bounded load would eventually violate the maintained lower bound; if D stopped, L/S tends to 1 and D assignments would eventually be required.

Whenever C0 receives a term after initialization,
```
L_new/(S+a) < r + a/(S+a) <= r+r/(1+r).
```
A D assignment only decreases this fraction. After the first such C0 assignment, the preceding D load is therefore always at least (1-r-r/(1+r))S. If b_j is the j-th D term and T is its preceding D total, its growth cap is eventually b_j<=beta T, where
```
beta = r(1+r)/(1-r-r^2) < b_*.
```
The last inequality follows from r(1+r)<p_*. In particular 2 beta(1+beta)^2<1. C0 has bounded prefix gaps, hence its H(C0) is countable. For each nonzero theta in H(C0) the full phase divergence forces sum over D to diverge at theta.

## 4. Sparse extraction of phase from D

We must retain that divergence while splitting the remainder into two bounded-gap subsequences. Choose delta>0 and eta>0 sufficiently small and set gamma=delta+beta(1+delta), so that
```
2 beta (1+gamma) <= 1/(1+beta)-eta,
2 beta (1+beta)(1+gamma) <= 1-eta.
```
Both are possible by the strict inequality at delta=eta=0. Start sufficiently late in D that the growth cap holds and (in the greedy procedure below) both classes have already received an assignment after that cap became valid. Partition the subsequent D terms into finite consecutive blocks: starting with preceding original D total T_j, stop the block as soon as its mass reaches delta T_j. This terminates because the remaining mass is infinite. Its mass is between delta T_j and gamma T_j, since the total just before its last term is <(1+delta)T_j. In particular T_{j+1}>=(1+delta)T_j.

Choose an integer K large enough that gamma/((1+delta)^K-1)<=eta. We select entire blocks into a new set Q (to transfer to C0), with at least K between their starting block indices. At the start of any selected block j, the total R_0 removed in earlier blocks then satisfies
```
R_0 <= gamma T_j sum_{ell>=1} (1+delta)^(-K ell) <= eta T_j.
```
For every nonzero theta in H(C0), the sum of phase contributions of the D blocks is infinite. Some residue class of block indices modulo K has infinite contribution. Enumerate the countable exceptional phases in a schedule repeating each infinitely often. At each stage, in such a residue class for the current phase, choose sufficiently late finitely many blocks, separated from all previously selected blocks, with total phase contribution at least 1. Their existence follows from divergence of that residue subseries. This constructs Q with the separation property and divergence at all nonzero exceptional phases. If there are no exceptions, use Q empty.

Set C=C0 union Q. For phases outside H(C0), the C0 contribution already diverges; for its nonzero exceptions, the Q contribution diverges. Also C has bounded prefix gaps: the entire C0 skeleton is still present, and every new term, including those transferred from D, is at most the preceding C0 load after initialization. The remaining terms of D have infinite total (at any selected block and afterwards, the fraction removed is at most (eta+gamma)/(1+gamma)<1).

## 5. Splitting D without Q into two bounded-gap classes

Assign retained D terms, in original order, to the currently smaller of two loads B1,B2, breaking ties arbitrarily. Start this greedy rule before the blocks are defined, from the beginning of D, without deleting any initial terms. Both classes receive infinitely many assignments: if one were eventually bounded, the other would grow unboundedly since retained total tends to infinity, and the bounded smaller class would then receive all subsequent terms, contradiction. In particular both have received an assignment after the D growth cap became valid before we start the block partition; the latter start can be delayed to achieve this, since no terms have been deleted yet.

At any time after these initial assignments let T be the preceding original D total, R the mass deleted so far, m the smaller retained load, and M the larger load. The last retained assignment to the class currently of load M was made when that class's pre-load was <= the other load at that time, hence <=m now. Just before that assignment the original D total was <=2m+R. Its term was <=beta(2m+R), by the cap. Consequently
```
T = m+M+R <= (1+beta)(2m+R).
```
Before any deletion this gives beta T<=m, since 2 beta(1+beta)<1. We show that beta T<=m at every time immediately before a retained assignment; the removed block interiors need not obey it.

Consider a selected block starting at original D total T_j. Write m_0,M_0 for the retained loads there. Earlier deleted mass R_0<=eta T_j. The displayed inequality implies
```
m_0 >= [1/(1+beta)-eta] T_j/2.
```
Immediately after deleting the block, the original total T'<= (1+gamma)T_j, while m=m_0; the first parameter inequality gives beta T'<=m_0. Until the next selected block, the deleted mass R'=R_0+block_mass is fixed and <=(eta+gamma)T_j.

At each retained assignment the new term a obeys a<=beta T<=m, once the invariant holds. If the smaller class does not overtake the larger, then m increases by a, T increases by a, and the invariant persists since beta<1. When the smaller class overtakes the larger, the new minimum m' is the preceding larger load. At the first such overtaking m'=M_0, since the larger load has not previously changed; at any later overtaking m'>=M_0. In particular m'>=(1-eta)T_j/2. Just before the overtaking assignment the sum of retained loads is <=2m', so T_before<=2m'+R'. Then
```
beta T_after <= beta(1+beta)(2m'+R')
              <= [2 beta(1+beta)(1+gamma)/(1-eta)] m'
              <= m',
```
by the second parameter inequality. This reestablishes the invariant after every overtaking. The argument applies independently after each selected block, and proves that every sufficiently late retained term is at most the preceding load of its assigned class. Thus B1 and B2 have bounded prefix gaps.

We have obtained a partition into B1,B2,C, each with bounded prefix gaps and with C phase-divergent at every nonzero phase. Section 2 gives the theorem.

## Scope and dependencies

The argument uses the piecewise-Bohr theorem for positive-density sumsets (Bergelson–Furstenberg–Weiss) and the standard character separation of torus subgroups, and is otherwise an explicit mass-partition and finite-correction proof. It does not assume an effective bound on the first good prefix, on the number of phase exceptions, or on the support size of the finite correction set. It applies to all ordered sequences including repeats. Fan's theorem about strong completeness and dyadic windows is a related but distinct result: the present proof concerns exact signed **prefix** discrepancy and assumes relative growth rather than value-window counts. The finite correction construction is essential, since eventual representability by unrestricted finite subset sums need not solve a prefix discrepancy question.

Exact half-growth counterexamples and the sharp adjacent-pair sufficient condition remain as in [strict-half-agent20.md](strict-half-agent20.md). No claim of optimality of the new lower bound, or of novelty against all literature, is made. Independent mathematical review should check the compact-group thickness argument and the sparse-transfer/greedy invariants before changing the status. No verified original-solution increment.

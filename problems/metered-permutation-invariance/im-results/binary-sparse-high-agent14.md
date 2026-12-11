# Exact first-failing binary content and one further adjacent coefficient layer

Agent 14, 2026-12-11, #4208. New author-level partial theorem towards coefficientwise Conjecture 1 of Daugherty, Harris, Klein and McClinton, *Metered Parking Functions*, INTEGERS 25 (2025), A73, [source](https://math.colgate.edu/~integers/z73/z73.pdf). Independent review and external priority pending; no full-original increment.

## 1. Statements

Use the ordinary first-free park-then-depart rule, with street n=A+B, A,B positive integers, and binary preference labels 1 (low) and A+1 (high). Write T=t+1 for the inclusive occupancy horizon, d=n-T, and N_T(m,h) for the number of successful length-m binary preference words with exactly h high preferences. Translating the binary labels to any suffix of the street gives the identical effective capacities.

**Theorem 1 (first failing coefficient, exact).** Assume max(A,B)<T<=A+B. Every binary word with h<=d high preferences succeeds. At h=d+1, the failing words are EXACTLY those whose high-position set is entirely contained in
    {jT+1,...,jT+A}
for some integer j>=1 (positions numbered from 1). In particular
    N_T(m,d+1) = binom(m,d+1) - sum_{j>=1} binom(min(A,max(0,m-jT)),d+1).
The sum is finite; an out-of-range binomial is zero. Failure first becomes possible at m=T+d+1. This is a fixed-content count, not merely an existence/support classification.

**Theorem 2 (one further layer).** For adjacent horizons T-1,T, with 2<=T<=A+B, and every m>=0 and h<=d+2,
    N_(T-1)(m,h) >= N_T(m,h).
The h=d+2 case allows both failure sets to be nonempty; an explicit injection from smaller-meter failures to larger-meter failures proves the inequality. More generally, for any smaller horizon T'<T the same inequality holds for all h<=d+2. If T'<=A or T'<=B, it holds for every h, by the simpler containment argument in Section 3.

This extends the first-coefficient information from the earlier universal-permutation/existential-support results. It avoids the [A14 conditional binary carrier obstruction](binary-carrier-obstruction-agent14.md) by moving high preferences between prefixes. The [subsequent third-layer theorem](binary-near-high-agent14.md) extends the comparison through h=d+3. Neither theorem proves unrestricted binary-content comparison or the full unweighted Conjecture 1.

## 2. Min-plus paths and exact extremal content

As in [A46's binary reduction](content-support-agent46.md), ignore the upper capacity initially and let Z_i count lower-region admissions among the first i arrivals. Write x_i=1 for a low preference and 0 for a high preference. For i>=1,
    Z_i = min(Z_(i-1)+x_i, Z_(i-T)+A),   Z_i=0 for i<=0.
The previous lower occupants number Z_(i-1)-Z_(i-T). A low input takes a lower vacancy if available, otherwise spills up; a high input always goes up. Thus the finite street succeeds iff for every i, min(i,T)-(Z_i-Z_(i-T))<=B, because the upper outcomes in this window are exactly the upper occupants immediately after parking. The unlimited-upper process agrees with the literal process up to its first failure.

For the all-low input write Z_i^0. The recurrence is the shortest path on the integer time DAG with a unit step ending at i of cost x_i and a length-T jump of cost A. A path starts at 0, or with a first jump from a negative index to a positive index (all nonpositive vertices have initial cost zero). Thus, writing i=qT+r with 0<=r<T, the baseline cost of a path having J jumps and U unit steps is JA+U. The length equation is JT+U=i if all jumps are full, or JT+U=i+e if the first jump is shortened by e, 1<=e<T.

For a full-jump path J<=q and cost >=qA+r, with equality iff J=q and U=r, since A<T. For a shortened first jump J<=q+1. If J<=q, its cost is at least qA+r+1; if J=q+1, its cost is at least (q+1)A, with equality iff U=0. The all-low optimum is therefore
    Z_i^0 = qA+min(r,A).
It is achieved by q full jumps followed by r units if r<=A, or by q+1 jumps with the first shortened and no units if r>A. For r=0, optimal paths have no units; at r=A, the two types can tie. Crucially, any baseline-optimal path with positive U must have r<=A, J=q, U=r, with no shortened jump. Its unit endpoints have residues 1,2,...,r modulo T, in this order; inserting full jumps changes block indices but not these residues.

Let H be the set of high positions, h=|H|, and Delta_i=Z_i^0-Z_i. Each path's cost is its all-low cost minus the number of its unit endpoints in H. Hence 0<=Delta_i<=|H intersect [1,i]|<=h. Moreover, if Delta_i=h>0, some baseline-optimal path to i has all h high positions among its unit endpoints: a higher-cost path cannot achieve deficit h, and a path missing any high cannot achieve it either.

In the first T arrivals, no old car has yet left before parking the final one; high occupancy is max(h_i,i-A), where h_i counts the high preferences so far. Since d<min(A,B) and h<=d+1<=B, this never exceeds B. At every i>=T the all-low window has exactly A lower outcomes (subtract the baseline formula at i and i-T). The actual upper occupancy in that window is
    T-A+Delta_i-Delta_(i-T) = B-d+Delta_i-Delta_(i-T).
For h<=d the deficit bound proves success everywhere. At h=d+1, failure occurs iff some i>=T has Delta_i=h and Delta_(i-T)=0.

For such i=qT+r, the baseline-optimal path with all highs as units has h<=r<=A, and all high positions have residues in [1,r]. If any high position p<=i-T, write p=jT+a with 1<=a<=r and 0<=j<=q-1. Construct a baseline-optimal path to i-T=(q-1)T+r by taking j full jumps, then r unit steps, then q-1-j full jumps. This includes p as a unit endpoint and hence Delta_(i-T)>=1, contradiction. Thus all high positions lie in (i-T,i] with residues in [1,r]; they must all belong to the same current block q, among its first r<=A positions. Since i>=T and r>0, q>=1.

Conversely, if all highs lie in the first A positions of a noninitial T-block q>=1, set i=max H=qT+r. The path of q jumps followed by r unit steps is baseline optimal and includes every high, so Delta_i=h; no high occurs by i-T, so Delta_(i-T)=0. The upper capacity is exceeded. This proves the exact failure classification and count. It also shows failure occurs no later than the final high in that block, a fact used below.

## 3. Injective comparison at h=d+2

If a smaller horizon T'<=B, every binary word succeeds, because at most T' cars are present while parking. If T'<=A, every low preference parks lower (at most T'-1 earlier occupants), so success is equivalent to at most B high preferences in each active window. Any successful larger-horizon word has that property for all smaller windows, since each high preference must park upper. Thus direct containment proves the desired comparison for every content in these cases.

It remains to consider T'=T-1>max(A,B). The smaller vacancy slack is d+1, and its first failing content is h=d+2<=min(A,B). For h<=d+1 all smaller words succeed, so the comparison is trivial. For exactly h=d+2, Theorem 1 says a smaller failure has a unique high-position set of the form
    H={j(T-1)+r_1,...,j(T-1)+r_h},  j>=1,
    1<=r_1<...<r_h<=A,  p=max H<=m.
We construct a distinct larger failure with the same h and with the same final high position p.

Case j=1: take H unchanged. If r_1=1, the first high is at position T, which in the initial all-low T-block is already a spill-to-upper position because A<T. Thus this high changes no outcome. The remaining h-1=d+1 highs are in the first A positions of the first noninitial T-block and cause failure by Theorem 1 (the prefix through position T has exactly the all-low lower trace). If r_1>=2, the first h-1 highs lie in the first A positions of the first noninitial T-block. They already cause failure by the final one of them, regardless of the later h-th high. In either subcase H fails for the larger meter.

Case j>=2: map H to
    H'={T+r_1,...,T+r_(h-1),p}.
Since A<=T-2 and h>=2, we have p>=2(T-1)+h>=2T>T+A. Hence the first h-1 highs are in the first A positions of the first noninitial T-block and p is strictly later. They cause failure before p. The target has h distinct positions, all within [1,m].

The map is injective: j=1 images have max p<=T-1+A<2T, whereas j>=2 images have max p>=2T. In the first class the map is identity. In the second, p recovers j=floor((p-1)/(T-1)) and r_h=p-j(T-1), while the other residues are read off by subtracting T from the first h-1 target positions. This injects the smaller failure set into the larger failure set, both subtracted from the common total binom(m,h). Theorem 2 follows.

For any T'<=T-2, its vacancy slack is at least d+2. If T'>max(A,B), Theorem 1 gives success of all words with h<=d+2 at T'; if not, use the direct containment above. This completes the stated nonadjacent extension.

## 4. Reproducibility and next obligation

[Lean core](../sims/BinarySparse14.lean), Lean 4.36.0-rc2 Std, nine standard-only axiom reports PASS: full/shortened path cost and equality bounds, exact-deficit implication, first/later block inequalities, and recovery of block index. The DAG interpretation, baseline-path residue argument, and injection assembly are analytic as written; no claim of an end-to-end operational formal theorem.

[Python exact diagnostic](../sims/check_binary_sparse_agent14.py): 14280 exact forward-DP coefficients across all A,B<=7 and nontrivial T (including d=0); 3039 exhaustively generated smaller first-failure sets with literal first-free and injectivity checks; 2000 seeded larger literal maps. All PASS. The unbounded theorems use the analytic proofs rather than finite extrapolation.

The next obligation has been partly resolved in [the near-minimal classification and third-layer theorem](binary-near-high-agent14.md): exact near-minimal failure counts for T-A>=2,d>=1, and global coefficient comparison through h=d+3 for all smaller horizons. Higher layers and the general original conjecture remain open.

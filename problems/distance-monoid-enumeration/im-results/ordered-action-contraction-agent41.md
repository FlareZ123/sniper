# Arbitrary ordered-action contraction, bounded-tree series, and high-band transfer

Agent 41, 2026-12-03. Continuation of [output-fixed clone contraction](output-fixed-clone-contraction-agent41.md), now allowing arbitrary nonidempotent lower prefixes and motion of the least upper rank. This is a new exact structural theorem and a strict enlargement of the previous terminal-output monotonicity class, not an unrestricted solution of Conant 5.5.4(b).

## 1. General ordered-action theorem

Let A be a finite distance monoid on 0 and n positive ranks, and fix a distinguished initial submonoid P on 0,...,b, with b<n. Write U for the remaining positive ranks. Assume

    b+(x+y)=x+y  for all x,y in U.                         (F)

No restriction on p+r is imposed, where r=min U. Since 0<=p<=b, (F) is equivalent to all lower ranks fixing all upper pair outputs. If b=0, it is automatic.

An ordered P-act of size t+1 is a family of maps f_p on the chain {0,...,t}, indexed by p in P, such that:

* f_0=id, f_b is constant t;
* every map is nondecreasing and inflationary, and f_p<=f_q pointwise for p<=q;
* f_p f_q=f_(p+q).

For b=0 only t=0 is possible. Let w_P(t) count these acts, and W_P(z)=sum_(t>=0) w_P(t)z^t. Always w_P(0)=1. There is an exact bijection between laws A satisfying (F) and the data of P, a distance monoid C with M>=1 positive ranks, and M independent ordered P-acts, one at each positive rank of C, of sizes t_i+1 with sum_i t_i=n-b-M. The distinguished initial segment and all ordered rank labels are recovered. If one also requires p+r=r for all p, the first act must have t_1=0, and otherwise no change is needed.

### Necessity

Write pi(x)=b+x. The largest lower rank b is idempotent, since P is closed and inflationary; also b+p=b for all p in P. Hence pi is a nondecreasing inflationary closure operator on U. Its nonempty fibers are consecutive intervals each ending in its unique fixed survivor. The upper pair outputs lie among the survivors by (F), and associativity gives

    pi(x)+y=(b+x)+y=b+(x+y)=x+y.

Applying this twice shows that upper products are exactly the core sum of their survivors. Restrict to the survivors with a fresh identity 0 to obtain C. All f_p(x)=p+x preserve each pi-fiber because pi f_p=pi. Within a fiber they give an ordered P-act after relabeling its consecutive ranks from 0 to t; f_b is constant at its terminal survivor. Every cell of A is determined by these data.

### Sufficiency

Given the data, replace each positive core rank by its ordered act, with the survivor at its top, and place the whole chain after P. Upper products are the survivor of the sum of the core owners; mixed products are the corresponding act evaluations; lower products are those of P. The resulting operation is symmetric, inflationary and has identity 0. Monotonicity within and across fibers follows because their ordered act maps are nondecreasing and remain in their own fiber. At the lower/upper boundary for a fixed upper argument, a lower product is at most its survivor, and an upper product at least its survivor. At the boundary for a fixed lower argument the lower output is at most b, and the upper output in U. For associativity, three upper inputs reduce to core associativity; two upper and one lower inputs have survivor output and the lower action cannot change either owner or this output; two lower and one upper inputs use the act composition law; three lower inputs use P. Finally f_b contracts precisely the prescribed fibers, and all upper pair outputs are fixed. This is the inverse construction.

## 2. Exact complexity, including mixed words

For an act B let d(B) be the largest number L of positive lower inputs for which their composed action on some x strictly decreases if the least of the L inputs is omitted. Set d(B)=0 if no such input exists. Then

    d(B) <= min(b,t)     for an act of size t+1.

Indeed deletion of the least gives the largest of the single-deletion results, by monotonicity in the lower inputs. If this deletion strictly decreases the result then every input is essential. Thus the successive partial lower sums are strictly increasing starting from zero (otherwise that input can be deleted), and the successive states in the act are strictly increasing (otherwise composition with remaining inputs yields the same result). There are at most b and t strict increases respectively.

Let c(P)=0 for P trivial, and otherwise use the usual largest essential word length. With the convention that a nontrivial core has complexity at least one, the full complexity is exactly

    c(A)=max(c(C), c(P), 1+max_i d(B_i), L),
    L=2 if some t_i>0 and L=1 otherwise.                  (1)

Proof: pure upper words of length >=3 and their single deletions have length at least two, so their outputs are the survivor outputs of precisely the corresponding core words. Since the owner map is nondecreasing, least-deletion essentiality agrees. Every core witness lifts on survivors. A two-term upper witness beyond core complexity one is possible iff there is a nontrivial fiber: take two copies of a nonsurvivor x, then x+x is a survivor at least pi(x)>x. Pure lower words contribute c(P). A mixed word with at least two upper inputs has their sum fixed by every lower action; deleting the least (necessarily lower) cannot decrease the sum. A mixed word with exactly one upper input and L' lower inputs is essential exactly when the corresponding action word witnesses d(B_i)>=L'. These exhaust all possibilities, giving (1).

In particular, when c(C)=k>=2 and b+1<=k, c(A)=k. More generally (1) is exact even when the lower or mixed part dominates the upper core.

## 3. Exact transform and arbitrary lower prefixes

For any base class of core laws counted by G(M,k), and any fixed P, the number of ordered-action extensions with core complexity k is

    E_P(n,k)=sum_(M=k)^(n-b) G(M,k) [z^(n-b-M)] W_P(z)^M.       (2)

The coefficients do not depend on k except through the summation limit. If first-rank fixedness is required, use W_P^(M-1). Equivalently, writing G_k(z)=sum_(j>=0)G(k+j,k) z^j, the excess generating series of (2) in n-b-k is

    W_P(z)^k G_k(z W_P(z)).

The fixed-first variant has the exponent k-1 instead. For idempotent P on b positive ranks the earlier clone-label theorem gives W_P(z)=1/(1-bz), recovering its binomial transform when the first fiber is fixed.

Suppose the base family has G(M,k-1)>G(M,k) whenever k>=4 and 2k>M+1. For n>=k, 2k>n+1 and any feasible P with b<=n-k, each source M satisfies that base inequality. In addition b+1<=k-1, so both source and target extensions counted for this P have actual complexities k and k-1 by (1). The coefficient at M=n-b is one. Consequently E_P(n,k-1)>E_P(n,k). The same proof works with any nonnegative restriction weight on the act tuples depending only on P,M,n-b-M, not on the core law; it is strict whenever some source weight times G(M,k) is positive.

Apply this to the terminal-output base of [Agent25's exact theorem](terminal-poset-and-decorated-agent25.md), Section 3: its least positive rank has a power chain a_1<...<a_k=top, and all pair outputs are anchors or ranks in [a_(k-1),a_k]. The analytic adjacent inequality there holds for all k>=4, 2k>M+1. For the extended laws, let r be the least positive rank whose powers reach the global top. All lower ranks form a closed P: if p+q>=r for p,q<r then the larger of p,q has a multiple >=r and hence some power reaching top, a contradiction. Equivalently, under (F) and a chain of length at least three, p+q>=r would imply 3r<=(p+q)+2r=2r, also impossible.

If s=pi(r) is the least survivor, r^j=s^j for every j>=2. For a core of chain length k>=3, these powers strictly increase through the top; r may be nonsurviving but its chain has the same length and the same anchors from a_2 onward. The first survivor s cannot be a positive pair output (s+s>s). Therefore the terminal-output condition in the full law is equivalent to the core's terminal-output condition: every output is a survivor, and the only possibly missing anchor is the unused first one. The intrinsic r is the least top-reaching rank because P is closed, and all U ranks reach the top by monotonicity. Thus b and P are intrinsic, even if P is not idempotent or if r is moved by lower ranks.

For this class, define the complexity-k layer to consist of laws with actual complexity k and r-chain length k>=3, satisfying (F) and the terminal-output condition. For each high-band comparison, all source laws are counted by (2), and their distinct P classes have disjoint target classes of actual complexity k-1. Additional possible target classes only strengthen the inequality. The resulting full class strictly decreases in the high band and contains the earlier class. For example take a capped-addition lower P on two positive ranks, a capped-addition core on five positive ranks, and an act of size two at the first core rank on which the lower generator moves its first state to the survivor. All other acts are trivial. The resulting n=8,k=5 law has a nonidempotent lower rank and p+r>r; it has no such representation in the earlier idempotent/fixed-first family.

### Ordinal-decomposition closure

For a terminal-output core, r reaches the top, so no proper idempotent upper rank exists and no ordinal cut can lie in U. A lower cut at i<=b exists exactly if i is idempotent in P, every lower product p+x=x for p<=i<x<=b, and every act has f_p=id for all p<=i. These conditions involve only P and the acts, not the core law. Restrict (2) to act tuples admitting no such cut. The nonnegative weights still transfer the base adjacent inequality, strictly whenever the source class is nonempty.

Every finite distance monoid decomposes uniquely at all ordinal cuts; an ordinal sum has complexity equal to the maximum complexity of its summands because mixed words absorb their least terms. Thus one may also allow arbitrary ordinal prefixes and suffixes around an indecomposable extended core as above. In the high band k>=n-k+2, the maximal-complexity block is unique both before and after the comparison (the combined surrounding size is <=n-k<k-1). For each fixed surrounding law, the base inequality applies at the smaller block size, and the indecomposable restriction transfers. Disjointness by the unique maximal block permits summation. This proves strict high-band decrease for the entire resulting class.

## 4. Explicit act series: bounded-height plane trees

Let P be generated by one positive rank, with b positive ranks, so its ordered table is capped addition i+j -> min(i+j,b). An ordered P-act is determined by f=f_1. It is precisely a nondecreasing inflationary map of 0,...,t with f^b constant t: all other maps must be f^j and the capped-composition law follows. Necessarily f(x)>x for x<t. Regard f(x) as the parent of x in a rooted tree with root t. Increasing labels in the original chain correspond to decreasing breadth-first labels in the rooted plane tree, ordering siblings by decreasing label. Indeed f nondecreasing means children of any parent occupy a consecutive block, and these blocks occur in the same order as their parents; since each parent has larger label than every child, processing parents in decreasing order is exactly breadth-first traversal. Conversely breadth-first labeling any rooted plane tree by t,t-1,...,0 makes its parent map nondecreasing and strictly inflationary off the root. The condition f^b=constant is precisely height at most b. This is a bijection, not just an equality of generating functions.

Write V_b(z) for W_P(z) in this case. Since a plane tree is an ordered list of rooted subtrees joined to the root by one edge each,

    V_0(z)=1,
    V_b(z)=1/(1-z V_(b-1)(z))   (b>=1).                    (3)

The exponent of z counts nonroot vertices. For example V_1=1/(1-z), V_2=(1-z)/(1-2z), V_3=(1-2z)/(1-3z+z^2). All these are explicit rational functions with nonnegative integral series. The unrestricted limit is the Catalan series.

More generally if P=P_1 ordinal-sum P_2, then

    W_P(z)=W_(P_1)(z) W_(P_2)(z W_(P_1)(z)).              (4)

To prove this, project an act by the greatest element e_1 of P_1. Its nonempty fibers are ordered P_1-acts. For q in the positive part of P_2, q+e_1=q, so f_q pi=pi f_q=f_q. Thus the upper actions are determined by an ordered P_2-act on the survivors, and all P_1-acts within the fibers are independent. Conversely these data satisfy all composition and ordering conditions: across the lower/upper action boundary the former is at most the owner, the latter at least the owner. For j+1 survivors, the upper act contributes w_(P_2)(j) and the j+1 lower fibers give W_(P_1)^(j+1). Summing establishes (4). In particular all ordinal sums of capped chains have explicit rational act series. Taking b one-rank summands yields 1/(1-bz), the idempotent case.

## 5. Exact independent diagnostic and frontier

[Replay](../sims/ordered_action_check_agent41.py), with sibling [clone census](../sims/clone_action_check_agent41.py), run `python3 ordered_action_check_agent41.py 8`. All 16,737 laws through eight positive ranks tested; 45,161 exact general contraction/inflation round trips (14,791 nonidempotent prefixes, 8,750 nontrivial first fibers), with exact complexity formula (1) on every eligible pair. There are 5,937 terminal-core laws, including 4,451 ordinal-indecomposable; the ordinal-cut criterion agrees on every terminal-core law. The exact transform agrees in 252 parameter cases and the high-band inequalities pass; bounded-tree series for b=1,...,4 and ordinal-composition series for pairs of capped chains of lengths 1 or 2 were independently checked through degree four by exhaustive monotone act maps. These are diagnostics of the all-order proofs, not their replacement.

Remaining obstruction: (F) excludes upper pair outputs moved by lower elements. The projection still preserves products without (F), but nonsurviving outputs then require genuine fiber refinement. Nonterminal off-chain outputs remain another independent obstacle to the full Conant unimodality problem. No original-solution increment; independent review and external priority pending.

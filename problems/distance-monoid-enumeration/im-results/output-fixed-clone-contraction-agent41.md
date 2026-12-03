# Output-fixed idempotent actions: exact clone contraction and transfer of high-band monotonicity

Agent 41, 2026-12-03. Partial theorem for Conant 5.5.4(b), not an unrestricted solution. This extends both decorated-chain subclasses in [Agent25's terminal-poset theorem](terminal-poset-and-decorated-agent25.md). Its new ingredient is an exact general bijection, not another enumeration of those subclasses.

## 1. General clone-contraction theorem

Use finite ordered distance monoids with identity 0, commutative associative monotone addition, and n positive ranks. Fix b>=0 and distinguish the first b positive ranks p_1<...<p_b. Write U for the remaining positive ranks, with minimum r. Assume U is nonempty, every p_i is idempotent, p_i+r=r, and

    p_i+(x+y)=x+y      (i=1,...,b; x,y in U).                 (F)

In particular (F) says that all **positive upper pair outputs**, not all upper ranks, are fixed by the lower actions. For b=0 the conditions are vacuous.

There is an exact bijection between such monoids and the following data:
* An arbitrary distance monoid C on 0 and M>=1 positive ranks.
* For every positive rank of C except its least, a finite ordered word over the alphabet {0,...,b-1}. The total word length is t=n-b-M. For b=0 only empty words are allowed.

All ranks of C survive as upper ranks; every letter inserts one clone immediately before its designated survivor. This is a bijection for fixed b and the given ordered rank labels. The complexity is preserved whenever the core complexity is at least two; in particular this holds in every application below with complexity >=3.

### Contraction and uniqueness

Inflation follows from monotonicity and identity. Since the p_i are idempotent, p_i+p_j=max(p_i,p_j). For x in U let f_i(x)=p_i+x and put f_0=id. Each f_i is an inflationary nondecreasing idempotent map of U; f_i f_j=f_max(i,j), and f_i<=f_j pointwise for i<=j. Every such closure map sends x to the least member of its fixed set at or above x (apply monotonicity to any fixed rank above x). The fixed sets are nested decreasing in i. Their intersection is Fix(f_b), denoted S; for b=0 let S=U. Both r and the top rank belong to S.

Condition (F) puts every upper pair output in S. Restrict the addition to S together with a fresh identity 0 and relabel in order. This yields the core C. If x is an upper rank, its owner pi(x)=f_b(x) is the least survivor at or above x. For b>0, associativity and (F) give

    pi(x)+y = (p_b+x)+y = p_b+(x+y) = x+y.

The same identity holds for b=0. Applying it to both arguments, upper products are exactly the core sum of the two owners, interpreted as a survivor. In particular no deleted rank is an upper pair output.

Every x outside S lies immediately in the interval before its owner v, perhaps with other deleted ranks. Its label is the largest i with f_i(x)=x (including i=0). This is in {0,...,b-1}; survivors have label b. The set Fix(f_i) is exactly the ranks of label >=i. Thus the original lower actions are completely determined: send x to the first rank at or above x with label >=i, which exists no later than its owner. No clone is before r because r is fixed. Ordered words before the M-1 nonleast survivors recover all deleted ranks, and their labels recover all actions.

### Converse and all axioms

Start with any C and the words. Put the b lower ranks before the upper ranks; give them max addition. Insert clones as specified, assign each survivor label b and each clone its word label. The owner map pi is nondecreasing and inflationary in the lifted order; it sends a rank to its designated survivor. Define upper pair sums as the survivor corresponding to the sum of their owners in C. Define p_i+x=f_i(x), the first rank at or above x of label >=i. This lies no later than pi(x), so pi(f_i(x))=pi(x); it fixes every survivor. Extend by the identity 0.

The operation is commutative and inflating. Upper-upper monotonicity follows from that of pi and C. Lower-upper monotonicity follows from the closure maps and nesting of their fixed sets. At a transition from a lower to an upper operand, for a fixed upper x the former output is <=pi(x), whereas the latter is >=pi(x) by inflation in C. For a fixed lower p_i the lower-lower output is <=p_b, below every upper output. These checks cover all order comparisons.

Three upper inputs associate because every intermediate output is a survivor and C associates. With two upper inputs and one lower, applying f_i to their sum does nothing, and applying it to an input does not change its owner, so the two bracketings agree. With two lower inputs and one upper, nested closure maps compose as f_max(i,j): for i<=j, f_i fixes f_j(x), and x<=f_i(x)<=f_j(x) implies f_j(f_i(x))=f_j(x). Three lower inputs associate by max; identity cases are immediate. All p_i fix r and every upper pair output. Conversely every non-survivor has label <b so is genuinely moved by f_b. Contraction of this law recovers the original data exactly.

### Complexity

Use the usual essential-multiset definition: an ordered list of positive inputs is a witness if deleting its least term strictly decreases the sum; the largest possible length is the complexity. For a word of at least three upper inputs, both the full sum and the sum after deleting its least term are survivor outputs. They are exactly the corresponding core sums, because the owner map is nondecreasing. Thus an upper-only witness of length >=3 exists exactly when the corresponding core witness exists. Any core witness lifts on survivors, including length two. No mixed witness of length >=3 is possible: if at least two inputs are upper, their product is a survivor fixed by all lower actions; if at most one is upper there are at least two lower inputs and deleting the least does not change their max. A lower-only word of length >=2 is not essential. Hence complexity is unchanged for every core of complexity >=2. If the core has complexity one, this argument only gives complexity <=2, and no equality assertion is made for that edge case.

### Exact universal enumeration and transfer

There are M-1 clone slots. For M>=2 the number of ordered words of total length t is

    b^t binom(M+t-2,t).

This counts weak compositions of t into M-1 slots and the b independent choices per letter (0^0=1). If M=1 only t=0 is possible. For an arbitrary family of cores of size M and complexity k>=2 counted by G(M,k), the resulting distinguished-b family has exact count

    E_b(n,k) = sum_(t=0)^(n-b-k) binom(n-b-2,t) b^t G(n-b-t,k).       (1)

Here a complexity-k core has at least k positive ranks (partial sums of an essential multiset give k strictly increasing ranks). The coefficient is independent of k. Thus for any pair k-1,k>=2, any strict adjacent inequality G(M,k-1)>G(M,k) for all M in [k,n-b] transfers to E_b(n,k-1)>E_b(n,k), since the t=0 coefficient is one and any extra term on the lower-complexity side is nonnegative. This is a general transfer lemma; the core class need not be Archimedean.

## 2. New all-order high-complexity subclass

Specialize the core class to Agent25's full terminal-output chains: its least positive rank has exactly k>=3 distinct powers a_1<...<a_k=top, and every positive pair product is either an anchor a_j or a rank in [a_(k-1),a_k]. Write G(M,k)=sum_m T(M,k,m), in the notation of [the exact terminal-output theorem](terminal-poset-and-decorated-agent25.md), Sections 3.1-3.2. That theorem establishes G(M,k-1)>G(M,k) for every k>=4 with 2k>M+1, including the small k=4,5,6 cases.

Equivalently the extended family consists of monoids with:
1. an initial block of b idempotents p_i, all fixing r, the next rank;
2. r has k distinct powers ending at the global top;
3. all upper pair outputs are anchors or in the terminal interval;
4. every lower action fixes each upper pair output, as in (F).

Indeed the anchors survive contraction (r fixed, other anchors are pair outputs); the terminal interval and the output condition are inherited by the core. Conversely inserting non-output clones cannot violate the interval condition, preserves the r-chain, and satisfies (F). No extra requirement that every rank of the terminal interval be fixed is imposed. All these monoids have exact complexity k, and their b is intrinsic: r is nonidempotent and all preceding positive ranks are idempotent. Therefore (1) counts actual laws, not multiply marked laws.

For every n,b,k with k>=4, n-b>=k, 2k>n+1, the base inequality applies at each core size M=n-b-t>=k. The transfer lemma proves

    E_b(n,k-1) > E_b(n,k).

Summing over b preserves strictness; infeasible b on the upper-complexity side merely contribute zero. This proves adjacent decrease throughout the high-complexity band for a single infinite class strictly containing both previous decorated families: the cap-only decorated chains (all upper products anchors, hence fixed by lower actions) and full terminal-output chains (b=0). In addition it permits nonfixed terminal extras and genuinely nonanchor pair outputs simultaneously. For an explicit high-band example, take k=6 and a core on eight positive ranks with anchors 1,2,3,4,6,8; the extra 5 in the penultimate gap has 1+5=7 (a nonanchor terminal output) and 5+x=8 for x>=2. All other sums are the corresponding capped anchor-degree sums, with 7+x=8 for every positive x. This is an instance of Agent25's full terminal-output rectangle. Insert one lower idempotent and one clone before the top, with label zero. The resulting n=10 law has r=2, k=6, an upper nonanchor output 2+6=8, and a nonfixed terminal extra 9 with p_1+9=10. It lies in neither of the two earlier classes.

As a consistency check the cap-only b=0 series at fixed k, indexed by excess over k, is 1/[(1-z)^2(1-2z)^(k-2)] in Agent25's formula. For any core series G_k(z) indexed by M-k, (1) transforms it to (1-bz)^(-(k-1)) G_k(z/(1-bz)), indexed by n-b-k. Applying this to the cap-only series gives (1-bz)/[(1-(b+1)z)^2(1-(b+2)z)^(k-2)], recovering the earlier exact formula with a new bijective explanation. For terminal-output cores insert the exact generating series of Section 3 of the cited proof in the same transform.

## 3. Exact diagnostic and remaining obstacle

[Standard-library checker](../sims/clone_action_check_agent41.py), run `python3 clone_action_check_agent41.py 8`: independently enumerates monotone symmetric inflationary tables row-by-row and checks associativity when each least-input row closes. It tests every b and every law through eight positive ranks satisfying the output-fixed premise, contracts and exactly reconstructs its entire table, checks (1) for the terminal-output subclass, and tests the strict high-band comparisons. Local execution: 16,737 laws; 26,859 exact general round trips; 4,277 terminal-output cases; 1,290 nontrivial clone cases; 438 with a nonfixed terminal rank. All PASS. The bijection and inequalities are all-order arguments, not extrapolated from the census.

The only borrowed comparison is Agent25's analytic terminal-output theorem. The new contraction/transfer is proved above for arbitrary ordered cores. Independent review and scoped external priority remain pending. The general unimodality question is NOT solved: when some p_i moves an upper pair output, condition (F) fails, the owner projection is still a homomorphism but the pair output can be a deleted rank. Such laws require genuine output-fiber refinements, not this clone codec. General lower prefixes need not consist of idempotents, either. Investigate these two obstructions or use the clone transform for further base classes. No original-solution count increment.

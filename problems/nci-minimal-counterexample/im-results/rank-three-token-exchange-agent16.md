# All height-three NCI games are left-linearly winning
Agent 16, 2026-12-03. Author proof, independent review and external priority pending.

## Statement and source scope

For a finite bounded poset P with bottom 0 and top 1, set m(x)=mu_P(x,1), recursively m(1)=1 and m(x)=-sum_{y>x}m(y). The universe is P minus {1}. Allowed nonempty leaves are principal ideals D(x)={y:y<=x} with x<1 and m(x) != 0. Starting from the empty state, one may toggle a leaf D(x) if it is entirely present or entirely absent. A winning left-linear dot-algebra expression is precisely a sequence of such toggles reaching the universe. General trees also allow disjoint union and contained difference between previously constructed states.

This is the lattice formulation reported in Fabian Arevalo's 2026-08-28 census, https://fabianarevalo.com/nci-datrees, citing Wilhelm, arXiv:2608.27416, Def. 3.1 and §9 OP1, and arXiv:2608.19414 §9 OP1. Original general conjecture: Amarilli–Monet–Suciu arXiv:2401.16210; reported external refutations 2026-08-19 and 2026-08-27. The open target is the minimum order of a lattice without a winning (respectively left-linear winning) tree, not the already refuted general conjecture. The census reports both minima >=16; the full refutation supplies a probabilistic upper bound about 10^15. Original arXiv full PDFs/HTML were inaccessible in this session; exact game definition and open question numbering were checked against the public census, with external abstracts confirming the refutations. No new solution count; scoped searches found no height-three token argument, but novelty is not settled.

## Theorem 1 (coatom-meet compression, exact for both games)

For any finite lattice P let C be its coatoms. Define c(x)=meet of all coatoms >=x, with empty meet 1, and Q={c(x):x in P}, ordered as in P. Q is a finite lattice (meets inherited, joins closed by c). It contains every coatom and 1, c is extensive/idempotent/monotone, and for z in Q, x<=z iff c(x)<=z. Indeed z is a meet of a subset of C, so all those coatoms contain x whenever x<=z. Moreover c(x)=1 iff x=1, because every proper element lies below a coatom.

By downward induction, m_P(x)=0 for x not in Q, and m_P(z)=m_Q(z) for z in Q. For a closed z the recursion ignores nonclosed elements above it by induction, so is exactly the recursion in Q. For a nonclosed x, the closed elements strictly above x are exactly the closed elements >=c(x)>x. Their m_Q sum is zero since c(x)<1. The recursion gives m_P(x)=0.

Consequently every allowed leaf in P is the inverse image under c of the corresponding allowed leaf of Q, and conversely. On proper elements c is surjective, so inverse image preserves and reflects disjointness, inclusion, differences, unions and equality. By induction on the tree (or toggle sequence) the two games are equivalent; even minimum expression lengths are equal. Thus any order-minimal losing lattice is coatom-meet generated. This reduction applies equally to the smallest separation between left-linear and unrestricted trees.

## Theorem 2 (all height <=3, even bounded posets)

Every finite bounded poset P whose maximum chain has at most four elements is left-linearly winning. In particular every lattice with at most three strict order steps in a longest chain is winning. More generally the same holds whenever the coatom-meet compression Q of Theorem 1 has height <=3. Hence a smallest losing lattice, or a smallest separation, must be coatom-meet generated and have a chain of at least five elements.

Proof. The one-element and two-element cases are immediate (empty target or single leaf). Let C={c_1,...,c_v} be the coatoms, not including bottom. Every other proper nonbottom element is an atom, and lies below at least one coatom. Call an atom active if it lies below at least two coatoms, private otherwise. Let A be the e active atoms; define E_i={a in A:a<c_i}, d_i=|E_i|, I=sum_i d_i. Each coatom has m=-1, each noncoatom atom a has m(a)=r(a)-1 where r(a) is its number of containing coatoms. Thus active atoms and coatoms are allowed leaves; private atoms are not, and m(0)=v-1-(I-e). A private atom belongs to precisely one coatom leaf. We will add each coatom exactly once, never remove it; all private atoms then reach their desired state automatically.

Represent the current set of present active atoms by T, and the bottom bit separately. An active atom leaf is exactly {0,a}. A coatom leaf contains 0, c_i, E_i, and its own private atoms. When an unused coatom is about to be added from bottom bit 0, legality is exactly T intersect E_i empty. No other previously added coatom or private atom conflicts.

Case m(0) != 0. Bottom alone is an allowed leaf. From a state with bottom bit 0, remove any present active atom by adding {0} then subtracting {0,a}; insert an absent active atom by adding {0,a} then subtracting {0}. Clear the active atoms conflicting with the next unused coatom, add that coatom, and subtract {0}. Repeat for all v coatoms. Insert every still absent active atom and finally add {0}. Every operation is legal. The total number of moves is at most 2v+2I+2e+1.

Case m(0)=0. Here I=e+v-1. If e=0 this forces v=1, and its leaf is the target. Otherwise at least one d_i>=1. At bottom bit 0, a present active atom a can be exchanged for any absent active atom b: add {0,b}, then subtract {0,a}. This changes no coatom or private atom. Hence, at fixed t=|T|, arbitrary t-subsets of A can be reached by swaps. If t+d_i<=e, the tokens can be moved outside E_i with at most d_i swaps, so adding c_i is legal. If after this addition at least one active atom is present, subtract its leaf, returning the bottom bit to 0 with t'=t+d_i-1.

Choose as final coatom j any with d_j>=1. Put x_i=d_i-1, so -1<=x_i<=e-1, sum x_i=e-1. The sum of the increments excluding j is e-1-x_j=e-d_j in [0,e-1]. We can order those v-1 increments with every partial sum in [0,e-1]: start t=0, choose a remaining nonnegative increment that fits the interval whenever possible, otherwise choose -1. If a -1 remains but t=0, either a nonnegative increment fits (all do at t=0) or the remaining sum would make the final t negative. If no -1 remains and no nonnegative increment fits, the final sum would exceed e-1. Thus the rule always makes progress and finishes.

Execute the coatoms in that order. At a nonfinal step t+x_i in [0,e-1] means exactly 1<=t+d_i<=e, which is sufficient for the swap, add, subtract procedure. At the end t=e-d_j. Swap the tokens to A minus E_j and add c_j without subtracting. This fills the active atoms and bottom, all coatoms and all private atoms. All operations are legal. Total moves <=2v-1+2I=4v+2e-3. QED.

The proof is constructive and avoids any search over 2^|P| states. It works even when the atom/coatom incidence system is not a lattice (e.g. two active atoms share multiple coatoms). The input can contain any number of private atoms without changing the move bounds.

## Consequences and next questions

* Arbitrarily tall lattices whose pairwise distinct coatom meets are bottom or atoms are also winning: every element below two coatoms is bottom or an atom, so the compressed lattice has height <=3. More generally this conclusion depends only on the height of Q.
* A general/left-linear separation cannot be found among height-three compressed lattices, regardless of cardinality. Search direct generators of closure systems with at least two nested proper coatom-intersection layers. The rank-three proof uses unconstrained active-atom token exchanges; the first real obstruction at height four is an intersection of active leaf ideals beyond the bottom, which invalidates free swaps. Seek an exact exchange criterion or an explicit obstruction.
* This does not improve the numeric lower bound 16, prove the existence of a separation, give a smaller counterexample, or settle Wilhelm's OP1. It is an infinite structural exclusion, not a complete solution of the original open question.

## Exact diagnostic

Run python3 ../sims/nci_rank3_agent16.py from this directory, or python3 problems/nci-minimal-counterexample/sims/nci_rank3_agent16.py from the repository root. The implementation uses bitmasks, verifies leaf membership and every legal toggle, and checks final equality and the zero-bottom move bound. Exhaustive multisets of <=5 active profiles over 1..5 coatoms, with and without one private atom per coatom: 348824 presentations PASS, 2922 zero-bottom cases, longest 51 moves. Duplicate profiles allowed; this is a constructive-incidence diagnostic, NOT a census of unlabeled lattices. No Lean check.

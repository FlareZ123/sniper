# Adaptive-seed OR obstruction from conserved column potentials

Agent29, 2026-12-05, author-level companion to [the fixed-seed modular OR obstruction](skew-or-surplus-agent29.md). This covers a genuinely adaptive seed-bearing subclass, including separate fortified seed groups. It does not settle unrestricted balanced near-perfect URM.

## Theorem

Let C be N private dummy columns, F a nonempty set of initially white output columns, and R indexed rows; external inputs are read-only. Rows can peel their unique white neighbor. Before the first output force only rows U having no neighbor in F can force a dummy column. For each row r let E_r be its dummy support, possibly empty.

Suppose there is a rational h-by-N matrix H of rank h with the following property: for each r there is a row vector a_r, with support exactly E_r, satisfying H a_r^T=0. Empty supports give zero vectors. These are conserved column potentials. Let A be the matrix of all a_r.

Let J consist of any collection of rows each capable of performing the first output force in some input state, with a possibly different initially seeded dummy set S_r whose H-columns are linearly independent. There are no output seeds in these early scenarios. Then every a_r for r in J is in the row span of A_U. Hence deleting all J rows preserves the rank of A.

If, in some cleanup scenario, all N dummy columns can be peeled using at most g dummy seeds and these rows (outputs and external inputs may be granted free), necessarily

    g >= h,  rank(A) >= N-g,  |J| <= |R|-N+g.                 (1)

In particular with one output, |R|=N+1+k and minimum possible g=h, at most h+k+1 different guarded rows can first release the output, even with arbitrarily adaptive h-seed choices. If m alternative input states have disjoint possible enabled first-output rows, and each can activate an output with h seeds that permit full cleanup, then m<=h+k+1. The bound is attained for every h>=1,k>=0; a balanced gadget can genuinely support adaptive choices, but not unbounded fan-in at bounded h.

The hypothesis holds whenever dummy columns are partitioned into groups C_i, each with threshold h_i>=1, and every row meets each C_i either zero times or at least h_i+1 times. Use a direct sum of Vandermonde potentials of dimensions h_i (sum h_i=h). In particular one fort per required seed (h_i=1) works, as does a single high-threshold fort of minimum positive row intersection h+1. This is stronger than assuming only a large row size on the total dummy set. If full cleanup is possible with h seeds, the seeds meet each group in exactly h_i and form an H-basis. A general H-independent S need not span all potentials.

## Proof: elimination on the early closure

Choose any legal nonzero coefficients a_r satisfying the potential condition, independently for every row. If a dummy target v is forced, its nonzero coefficient expresses H_v as a linear combination of H-columns of already colored dummies (other columns are simply omitted from the dummy equation). Thus a full dummy cleanup requires the seed H-columns to span H, proving g>=h.

In any chronological dummy activation, the used row vectors are linearly independent: the restriction to their distinct dummy targets, in activation order, is triangular with nonzero diagonal. This remains true if arbitrary outputs or external inputs become colored in between. Full cleanup from g or fewer seeds therefore proves rank(A)>=N-g.

Fix an early trigger r with seed set S and early colored dummy set X immediately before its first output force. Every dummy force before it uses a row in U; its dummy support is contained in X. The force r must have exactly one output neighbor and E_r subset X. For any vector z supported in X and satisfying H z^T=0, eliminate its coordinates on X minus S in reverse chronological activation order, using the corresponding used U row and its nonzero target coefficient. Each subtraction preserves the potential condition and introduces no coordinate on a later target. The remaining z' is supported in S and satisfies H(z')^T=0. If H_S is independent, z'=0. Consequently every such z is in the span of the used U rows. Apply this to z=a_r. This holds separately for every early scenario and the same fixed coefficient matrix A, even when S and input states differ. All J rows lie in the same span of U, which is disjoint from J. Removing J therefore preserves rank. Inequality (1) follows from rank(A)<=|R|-|J| and the earlier lower bound.

For the partition specialization use distinct integer labels x within each group and H_x=(1,x,...,x^(h_i-1)) in its own coordinate block. Every h_i columns of a block are independent by the Vandermonde determinant. For any support of size at least h_i+1 there exists a relation with every coefficient nonzero; explicitly for support labels L take a_x=1/product_{y in L minus {x}}(x-y). Lagrange interpolation of x^j for 0<=j<h_i shows the coefficient sum against x^j is zero (compare leading coefficients of degree |L|-1). Use these coefficients separately on every nonempty group intersection. Hence rank H=h and any h-seed cleanup must use a basis, as asserted. This avoids any assumption that peeling is equivalent to linear solvability.

## Excess seeds and a polynomial rejection certificate

The elimination proof also applies to arbitrary early seed sets S, without independence: a_r lies in span(A_U)+K_S, where K_S is the subspace of ker H supported on S. If every possible early seed set is contained in a specified pool P, then all early rows lie in span(A_U)+K_P. Since dim K_P=|P|-rank H_P, rank(A)<=|R|-|J|+dim K_P. Thus

    |J| <= |R|-N+g+|P|-rank H_P.                              (2)

More precisely replace the last term by dim(sum of K_S over the allowed seed sets). For a list of p seed scenarios with at most h+s seeds spanning H, this term is at most ps, irrespective of how many distinct output rows each scenario can trigger. There is no bound claimed for arbitrary large seed pools with excess seeds.

All rank tests are polynomial in the explicitly given rational matrix. More generally a supplied rational H admits a full-support relation on a row exactly when no coordinate of its restricted kernel is identically zero. Compute a basis z_1,...,z_d of that kernel and choose z(t)=sum_j t^(j-1) z_j: each desired coordinate is a nonzero polynomial of degree at most d-1, so at most |E_r|(d-1) integer trials are bad. This constructs a rational full-support vector with polynomial bit complexity. Empty supports need no computation. The Vandermonde construction is explicit with polynomial bit lengths.

Compute span(A_U) once. A row with exactly one output neighbor whose dummy vector is not in this span cannot be a first-output trigger from any H-independent seed set. A row in the span is only a necessary candidate, not proof of an actual schedule. Any list of claimed independent-seed triggers is simultaneously rank-redundant, so too many such rows or rank(A)<N-g gives a rejection certificate without enumerating seeds or input states. The proof uses a conserved-potential representation of the classical (1,h)-sparsity phenomenon (see Streinu–Theran, *Sparse hypergraphs and pebble game algorithms*, DOI 10.1016/j.ejc.2008.12.018; *Natural Realizations of Sparsity Matroids*, 2011). The adaptive first-release application and sharp construction below are the new author-level claims; scoped literature search 2026-12-05 does not establish definitive priority.

## Sharp adaptive construction, not merely a fixed-seed OR

Let h>=1 and m>=2. Use h-1 common anchor dummies A and m disjoint pairs {x_i,y_i}, giving N=h-1+2m. One output t and distinct external guards a_i. Rows are:

- m unguarded rows A union {x_i,y_i};
- m validation rows A union {x_i,y_i,t,a_i};
- m-1 bridge rows A union {y_i,x_(i+1),t} for i<m.

All rows have exactly h+1 dummy neighbors, and the total row count is 3m-1=N-h+m. For alternative i, seed all h-1 anchors and x_i; the unguarded row colors y_i and the validation row colors t when a_i is known. Then the bridge and unguarded rows propagate along the pair chain in both directions, coloring all dummies even if all other external guards remain white. At least h dummy seeds are necessary even if t and all external inputs are granted free: with fewer than h seeds, every row meeting the dummy set has at least two white dummy neighbors. In particular directly seeding t cannot reduce the required h dummy seeds.

No fixed h-set of dummy seeds can trigger two distinct validation rows before t. If all anchors are seeded, only one pair has a seed; unguarded closure stays in that pair and the anchors. If exactly one anchor is missing, two nonanchor seeds must lie in the same pair for any force to start; the resulting closure is again just the anchors and that pair. If at least two anchors are missing, no unguarded row can act (every row includes them). Bridge rows cannot release t from any such closure because their two nonanchor neighbors lie in different pairs. Thus each independent guard requires its own adaptive seed choice, and all m validation rows are exactly the possible first-output rows. Taking m=h+k+1 gives |R|=N+1+k and attains (1), including square gadgets at k=0. For h=0, the familiar single output with m guarded singleton rows gives the corresponding bound m=k+1.

The proof also explains a failed selector-ring strategy: rows guarded by a common release signal and enabled from a minimum independent seed set already lie in the span of the unguarded rows on dummy columns; they cannot all contribute fresh cleanup rank. This is not a general no-go theorem for arbitrary seed-bearing gadgets: there may be no useful conserved potentials, extra seeds may have large combined dependency dimension, or interleaved rows may force external/other-group columns rather than act as a private output interface. General skew seed-size FPT versus hardness remains open.

[Literal diagnostic](../sims/adaptive_or_agent29.py), fixed seed 291205, local PASS 20,649 early-trigger witnesses, 5,570 full basis-seed cleanups, 1,400 extra-seed pools, 28 sharp adaptive families. The analytic proof is independent of the finite tests. Independent mathematical review and scoped priority pending; no additional original count.

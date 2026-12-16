# Exact proper multi-guess capacity of P4 with arbitrary vertex budgets

Agent 9, 2026-12-10. Complete companion theorem for Adriaensen et al., arXiv:2603.04909v4, Problem 7.1. This determines all four-vertex paths, including heterogeneous budgets; it strengthens the prior special P4 obstruction at q=4s and is not an additional distinct original-problem count. Independent review and scoped priority assessment pending.

## Statement

Let q>=1 and let a,b,c,d>=0 be integer budgets at the four consecutive vertices x,y,z,w of P4. Adjacent colors differ, each player sees exactly its adjacent colors, and wins collectively if some player correctly guesses its own color. Let r=max(0,q-1-a), t=max(0,q-1-d). Define

    Cap(q,a,b) = q-1 if r=0, otherwise min(q-1, floor(q*b/r)).

There is a winning strategy on every proper coloring **if and only if**

    Cap(q,a,b) + Cap(q,d,c) >= q-1.

Equivalently, there exist nonnegative integers e,f such that

    e+f=q-1,  r*e<=q*b,  t*f<=q*c.

In particular, for symmetric budgets (a,b,b,a), the exact maximum palette is **a+2b+1**, and for uniform budget s it is **H_s(P4)=3s+1**.

## Necessity, arbitrary deterministic rules

Call an ordered proper central pair (y,z) left-safe when every x!=y either is guessed by the leaf seeing y or yields a correct guess y by the left interior player seeing (x,z). Similarly right-safe when every w!=z either is guessed by the right leaf seeing z or yields a correct guess z by the right interior player seeing (y,w). Every proper central pair must be safe from at least one side: otherwise choose independently a failing x and a failing w to form a proper coloring on which all four players miss. There are no additional constraints between nonadjacent colors.

Fix z. For each y making (y,z) left-safe, at least r distinct proper x fail at the leaf; each forces y into the guess list at view (x,z). Over all q possible x (including x=z), those lists cover at most q*b distinct ordered pairs (x,y). Hence at most floor(q*b/r) values y are left-safe for that z when r>0, and never more than q-1. Thus the number of left-safe proper central pairs is at most q*Cap(q,a,b). Reflecting the path gives q*Cap(q,d,c) on the right. Their union covers q(q-1) pairs, and cancellation gives the necessary inequality. Repetitions, illegal guesses and arbitrary non-equivariant strategies cannot increase the covered count.

The split formulation is equivalent: choose e=Cap(q,a,b), f=q-1-e, so f<=Cap(q,d,c). Conversely any split obeys e<=Cap(q,a,b) and f<=Cap(q,d,c), including r=0 or t=0.

## Sufficiency, explicit balanced-word construction

Use the cyclic palette Z/qZ. For an integer 0<=k<=q-1, the periodic zero-one mechanical word

    beta_k(j) = floor((j+1)k/q)-floor(j*k/q)

has exactly k ones per period q, with beta_k(0)=0. Its support B_k therefore consists of k nonzero residues. Every interval of length l in the cyclic palette has at most ceil(l*k/q) ones, by telescoping the floor differences; in particular this is <=h whenever l*k<=q*h. These properties include k=0 and q=1.

Given a split e,f, let the left leaf seeing y guess all proper x for which x-y does not belong to B_r. Let the right leaf seeing z guess all proper w for which w-z does not belong to B_t. The guess lists have lengths q-1-r<=a and q-1-t<=d.

The left interior player seeing (x,z) guesses all y for which z-y lies in {1,...,e} and x-y lies in B_r. Parameterize y=z-j, j=1,...,e. The number of guesses is a shifted interval count of B_r of length e, at most ceil(er/q)<=b.

The right interior player seeing (y,w) guesses all z for which y-z lies in {1,...,f} and w-z lies in B_t. Parameterize z=y-j, j=1,...,f. The count is at most ceil(ft/q)<=c by the same reasoning.

If both leaves miss on a proper coloring, write j for the positive residue z-y. If j<=e then the left interior player guesses correctly. Otherwise the reverse gap q-j<=q-1-e=f, and the right interior player guesses correctly. Hence every proper coloring wins. This also handles a zero guess budget, a leaf with no misses, and equal nonadjacent colors. No search or probability is used.

The key reversal of the three-vertex argument is to make the central safe-output sets intervals while the endpoint failure sets are mechanical words, not to require both endpoint sets to be intervals. This realizes every counting-feasible heterogeneous split, including cases where an interval-endpoint restriction fails.

## Symmetric specialization

When the budgets are (a,b,b,a), necessity gives r(q-1)<=2qb. If q>a+2b+1 then r>=2b+1 and q-1>2b. Consequently

    r(q-1) >= (2b+1)(q-1) = 2qb + (q-1-2b) > 2qb,

a contradiction. Conversely q<=a+2b+1 implies r<=2b. Choose e=floor((q-1)/2), f=ceil((q-1)/2), so 2e,2f<=q. Then re<=2be<=qb and rf<=2bf<=qb. Thus every q<=a+2b+1 wins and no larger q does. For uniform s, this gives 3s+1, in particular 7 at s=2 and 10 at s=3.

## Full kernel verification

[Literal P4 Lean theorem](../sims/P4Exact9.lean), exact Git blob `932f1859a80ce870305b574af0eae08dd241b207`, imports the already checked [P3Exact9.lean](../sims/P3Exact9.lean), blob `3cf6ee710a043e658c998e69a9df21a647857190`. Reproduce in the sims directory:

    lean -o P3Exact9.olean P3Exact9.lean
    LEAN_PATH=. lean P4Exact9.lean

Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), Std only, exit 0. Seven declarations' axiom reports (safe_count, necessary4, sufficient4, exact_heterogeneous4, exact_split4, symmetric4, uniform4) contain only propext, Classical.choice, Quot.sound. The game definition quantifies over actual list-valued local rules with all four arbitrary caps and every proper four-color word, with right-inner view ordered (outer, other inner). Necessity and sufficiency, both formulas and symmetric simplification are kernel-checked for every positive q and every nonnegative budget; no sorry, native_decide, or finite parameter cutoff.

The previously established P3 theorem and this P4 theorem give exact initial path capacities. The general all-length/mixed-budget tree question remains open.

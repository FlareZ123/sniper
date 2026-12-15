# Equal-rank support partitions of binary matrices (MO 198407)

**Status: complete author-level candidate; independent review and source/priority pending.** Original [MathOverflow 198407](https://mathoverflow.net/questions/198407/characterizing-matrices-with-rank-constraint), Turbo, 25 February 2015, asks to characterize binary support partitions Q with rank Q=rank(M−Q) and give a good upper bound on the worst common minimum at rank r.

## Current answer

[Agent80's manuscript](im-results/support-discrepancy-agent80.md) proves the stronger all-field theorem for arbitrary weighted matrices: if the support is not a matching, every integer discrepancy d between −r and r has a support partition with both ranks ≤r. For a matching of t nonzero entries the exact discrepancies are −t,−t+2,…,t. Therefore balanced partitions exist exactly except for odd support matchings. The literal worst-case expression is undefined (or +∞ with the empty-infimum convention) for odd r, while for even r its value lies between r/2 and r, independently of n. Feasible inputs have minimum between ceil(r/2) and r. An O(m+n)-rank-test construction handles all fields, including characteristic two; an explicit union of row-factorized Cartesian products characterizes the entire equal-rank solution set. The exact optimum within the linear-order bounds is not asserted and is a companion frontier.

## Evidence and outstanding checks

The manuscript gives a self-contained row-crossing and one-/two-column repair proof. [Exact Python replay](sims/check_balanced_rank.py) tests rational/modular constructions and an independent exhaustive small-support oracle. [Lean supporting checks](sims/BalancedRank80.lean) cover eleven scalar/case declarations, not the full matrix proof. Local strict compilation, kernel replay and exact tests pass. The original source was inspected and a prior formal attempt is classified externally as a mis-stated version; bounded literature search found no matching theorem. Two independent mathematical reviews and independent scope/priority clearance remain necessary. No verified original count yet.

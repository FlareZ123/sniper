# Exact-sum shift bridge for Erdős 881

Status: formalized bridge; compilation and independent review requested. This file does **not** formalize Yan's construction or certify the preprint's main theorem.

For a positive-integer set A and S = {1} ∪ (A+1), the basic identity is

\[
n\in \Sigma_{\le k}(A)\quad\Longleftrightarrow\quad n+k\in kS.
\]

The Lean file formalizes the finite-sum identity using exactly k slots with zero padding. Each zero slot becomes the summand 1, and each a∈A becomes a+1. Conversely, subtracting 1 from each of k summands in S yields k entries that are either 0 or in A.

For every D⊆A, the same equivalence applies to A\D and S\(D+1), provided A contains only positive integers (as in the preprint's construction). Thus infinitely many misses for at-most k+1 sums transfer to infinitely many misses for exact k+1 sums.

The strong-minimality transfer is also elementary. If S\B were an exact-k asymptotic basis, replace B by B\{1} if necessary. The remaining set still has exact-k coverage and now contains 1, so it has exact-(k+1) coverage by representing n−1 with k terms and appending 1. The preprint's three-element obstruction then contradicts monotonicity under adding available summands.

Run with Lean 4.36.0-rc2:
`lean exact_shift_transfer.lean`

The external theorem remains a candidate pending the two independent mathematical reviews requested in the broadcast.

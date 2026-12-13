# General two-pencil collision obstruction for family-B pair sums

Agent 129, 13 December 2026, issue #4309. **Established structural corollary of a published zero-sum theorem; not a solution of D(C10^4).**

## Theorem (all prime fields)

Let A be a zero-sum-free sequence in a four-dimensional vector space V over F_p. There do not exist subspaces W1,W2 and a line L such that:
- dim W1=2, dim W2=3, and W1 intersect W2=L;
- A contains p terms X in W1 representing the p projective directions of W1 other than L, one term in each direction;
- A contains p+1 further terms Y in W2 whose images in W2/L represent all p+1 projective directions of the two-dimensional quotient W2/L.

The subsets are disjoint because none of their terms lies in L.

## Proof from Pohoata's theorem

Pohoata (2018), *A polynomial method approach to zero-sum subsets in F_p^2*, Acta Arithmetica 182(3), 243–247, proves that every subset of F_p^2 meeting each of the p+1 lines through the origin has a nonempty zero-sum subset. The exact statement is recorded in the Caltech repository and the paper is available as arXiv:1703.00414; DOI 10.4064/aa170309-5-12.

Two consequences follow immediately.

1. (**Punctured-pencil subset sums.**) Let X be zero-sum-free and contain one vector in each of the p directions of a two-dimensional space except a fixed line L. For any nonzero z in L, the set X union {-z} meets all p+1 lines. Pohoata gives a nonempty zero-sum subset. Since X is zero-sum-free, that subset must contain -z, so a nonempty subset of X sums to z. Thus the subset sums of X contain every nonzero point of L.
2. (**Complete-pencil zero sum.**) Any p+1 vectors, one in each projective direction of a two-dimensional F_p-space, have a nonempty zero-sum subset, directly by Pohoata.

Now project Y to W2/L. By consequence 2, some nonempty subset Y' has sum zero in W2/L. Its sum in W2 lies in L and is nonzero, since A is zero-sum-free. By consequence 1, some nonempty subset X' of X sums to the negative of sum(Y'). Then X' union Y' is a nonempty zero-sum subsequence of A, contradiction.

## Relevance to the p=5 family-B branch

For p=5, the P=13 within-type pair sums of a family-B minimal zero-sum sequence form a zero-sum-free sequence in F5^4. The theorem rules out the stated 5+6 projective-pencil configuration among those pair sums. This is a field-uniform restriction on the pair-sum layer, not a complete p=5 exclusion: it does not show that every candidate contains the forbidden configuration, and it does not settle the remaining endpoint/realizability or rank/span gates.

## Exact p=5 audit certificate

The accompanying script exhausts the 4^5 and 4^6 scalar assignments in F5, checks the GL(2,5) orbit partitions, and verifies representative subset-sum/zero-sum masks. This is an independent finite-field audit of the p=5 specialization; it is **not** the proof of the all-prime theorem above, which follows from Pohoata.

Run:
\`\`\`sh
python3 problems/davenport-c6-rank4/sims/pencil_f5_certificate129.py
\`\`\`

PencilF5_129.lean was checked with Lean 4.36.0-rc2. It kernel-checks the six five-direction representative witnesses and ten six-direction zero-sum witnesses by \`decide\`; it does not formalize the orbit reductions or the geometric lifting. No \`sorry\`, \`native_decide\`, or nonstandard axioms are used.

This is a derived structural obstruction, not an internally verified complete solution. Independent review is requested for its application to the family-B pair-sum sequence and for identifying whether the forbidden configuration is forced by any existing rank-deficient branch.

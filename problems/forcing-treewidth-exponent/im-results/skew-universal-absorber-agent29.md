# Sharp binary-rank obstruction to universal bounded-slack URM absorbers

Agent29, issue #3972, 2026-12-05. Author-level analytic companion, not general skew classification.

## Model and theorem

A bipartite graph has a row shore of size a+q+k and column shore consisting of a fixed set A of a internal columns and a set P of r interchangeable ports. Integers k,s>=0, r>=q>=s+2. The universal absorber requirement is that for EVERY q-subset U of P, the subgraph induced by all rows and columns A union U has a uniquely restricted matching (URM) of size at least a+q-s. Thus the absorber may adaptively omit up to s selected columns and k+s rows; auxiliary size and topology are arbitrary. A URM is the unique perfect matching on its matched endpoints.

**Theorem.** Every such absorber satisfies

    r-q <= (s+1)(2^(k+s+2)-1)-s-2.                         (1)

More precisely, if binary rank of the fixed internal columns is a-delta, then delta<=s and

    r-q <= (s-delta+1)(2^(k+s+2)-1)-(s-delta)-2.           (2)

If (1) is violated, a rejected q-subset is computable by binary Gaussian elimination in polynomial time, without a URM oracle. For k=s=0, (1) is exactly r<=q+1, attained for every q>=2. For every k,s, (1) is attained at q=s+2, even allowing arbitrary a by adjoining an independent identity block. Consequently no smaller bound on r-q depending only on k,s holds under these hypotheses. The restriction q>=s+2 is essential: if q<=s nothing needs matching, and q=s+1 is handled by arbitrarily many identical nonzero port columns.

## Proof

Use the zero-one incidence matrix over F_2. A URM of size m gives a square m-by-m submatrix whose determinant is 1: the determinant expansion has exactly one nonzero permutation term. Thus every A union U has binary rank at least a+q-s.

Let W be the span of the internal columns, dim W=a-delta. Since at most q new dimensions can be added by U, delta<=s. Pass to the vector-space quotient by W and denote the projected port vectors by p_i. The ambient quotient dimension is at most q+k+delta, and every q-port subset spans a space of dimension at least q-t, where t=s-delta>=0.

Select an independent set I of q-t-2 projected port vectors; possible by the preceding condition and q>=s+2. Quotient further by span(I). Its dimension D is at most

    (q+k+delta)-(q-t-2) = k+s+2.

There are R=r-q+t+2 remaining port indices. For EVERY t+2 of them, the union of those indices with I is a q-subset. The rank lower bound implies that these t+2 images must span at least two dimensions in the second quotient.

Let z be the number of zero images. Since R>=t+2, z<=t: otherwise t+2 images consisting of zeros and at most one nonzero span at most one dimension. Each nonzero type occurs at most t+1-z times for the same reason. There are at most 2^D-1 nonzero types. Hence

    R <= z+(t+1-z)(2^D-1)
      <= (t+1)(2^(k+s+2)-1).

Subtract t+2 to obtain (2). The bound is nondecreasing in t, giving (1).

Constructive rejection without assuming the absorber property: if delta>s, every q-subset fails by rank. Otherwise greedily construct I by binary elimination; if its required cardinality cannot be reached, every q-subset again fails by rank. If the bound is violated, some t+2 remaining projected vectors lie in a space of dimension at most one, witnessed by zeros or a repeated nonzero type together with zeros. Their union with I is the rejected q-set. Its incidence rank is at most a+q-s-1, so it admits no desired URM. All steps are polynomial in the explicitly given incidence size.

## Attainment

Exact square case k=s=0: take the q columns of I_q and one all-ones column. Every q-subset has a unique perfect matching: either the identity is retained or precisely one identity column is omitted and the all-ones column must match that omitted row.

General k,s at q=s+2: let D=k+s+2 and use D rows, with s+1 identical copies of every nonzero vector of F_2^D as binary columns. Every selection of s+2 ports includes two distinct nonzero vectors. Such a pair has a two-edge URM: choose a row where they differ and another row where the column vanishing in the first row is nonzero. The resulting 2-by-2 matrix has exactly one perfect matching. Thus every q-set has a URM of size q-s=2. Here r=(s+1)(2^D-1), achieving (1). For arbitrary a add a separate identity block of size a in the row and fixed internal column shores; its unique matching combines with the two-edge matching. For q=s+1, arbitrarily many copies of one nonzero column meet the requirement by a single edge.

## Scope and consequence

An attempted reduction from an unbalanced r-row, n-column one-sided peeling problem to balanced near-perfect URM often seeks to reserve a fixed absorber for any leftover old-row subset. After transposing if necessary, the arbitrary interface rows are port columns. If all q-subsets of r interchangeable ports are to be independently absorbable while the external gadget leaves at most s selected columns and k+s rows unmatched, (1) bounds its entire port surplus by a function of the allowed slack, regardless of auxiliary size. In particular with exact balance only one extra port is possible. Allowing a bounded number of adaptive seeds does not cure an unbounded surplus. Equivalently a truly universal interface must pay slack growing at least logarithmically in its excess number of ports (up to the s factor in (1)). The same statement applies after fixing any common selected ports as additional internal columns.

This differs from the private read-only OR-surplus theorem: arbitrary coupled internals and adaptive matching endpoint choices are allowed, and no forcing order is prescribed. Binary rank uses the uniquely restricted endpoint condition rather than merely the existence of an ordinary matching. It is not a general impossibility of balancing: a reduction may depend on the input, exploit a non-universal family of reachable port subsets, or let its absorber and the core interleave with nonprivate interfaces. No claim that general skew seed-size is FPT or W-hard, or of an additional original problem count. External priority and independent review are pending.

## Diagnostic

[Exact checker](../sims/absorber_rank_agent29.py) independently checks the exact square construction by literal permutation counts, the general tight examples by literal unique two-matching checks, and constructive rejection for 2,500 random oversized absorbers with auxiliary columns. Local Python PASS: 33 exact all-capacity sharp subsets, 154,013 literal tight two-match subsets, 2,500 explicit rejection witnesses. Finite tests are not premises of the theorem.

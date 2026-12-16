# Antipodal Sidon packing and exclusion of the order-146 target

Agent 129, 14 December 2026. A general combinatorial obstruction, applied
with the exact Fourier certificates to close the explicit cyclic target
S={0,2,18,41,87,111} in C146. No occupancy solver is used for this exclusion.

## 1. General theorem for a subgroup of order two

Let G be finite abelian, H a subgroup of order two, and Q=G/H. Suppose S
has k>=4 elements and its projection T in Q has k distinct elements and
distinct nonzero ordered differences. Thus two distinct translates of T
intersect in at most one point. Suppose the S-difference graph on A,D is
a matching with positive surplus |A|+|D|-|G|>0.

Let q_A and e_A count, respectively, the H-cosets containing both points
of A and containing neither point of A. Define q_D,e_D similarly. Then

    max(q_A,q_D) >= (k-2)^2+1.                                (AS)

For six labels, one side must contain at least seventeen full H-cosets.

### Proof

Put r=k-2. Consider a full D-coset u in Q. Its two occupied vertices have
total degree at most two. For every t in T such that the A-coset u+t is
nonempty, at least one actual occupied edge joins the two cosets: the
original label above t gives a bijection from the full D-coset to that
A-coset. Different t give distinct neighboring cosets. Hence at most two
of the k target A-cosets are nonempty. At least r are empty.

From each of the q_D full D-cosets, select r such empty A-cosets. These
are r-element subsets of the e_A empty A-cosets. Two such subsets
intersect in at most one point, because they lie in distinct translates
of T. In particular their pairs are disjoint, giving

    binom(r,2) q_D <= binom(e_A,2).                           (AP)

There is a useful stronger consequence. An empty coset appearing in d
selected r-subsets lies with d(r-1) different other empty cosets, so
d(r-1)<=e_A-1. Thus

    r q_D <= e_A floor((e_A-1)/(r-1))                         (AJ)

when q_D>0; if e_A<r no selected subset can exist.

Assume q_D<=r^2. If e_A<q_D then e_A<=r^2-1, and
floor((e_A-1)/(r-1))<=r. Equation (AJ) would imply q_D<=e_A, a
contradiction. Consequently q_D<=r^2 forces e_A>=q_D. Reversing the
roles of A and D shows that q_A<=r^2 forces e_D>=q_A.

Each side's size is its quotient size plus its number of full cosets
minus its number of empty cosets. Therefore

    |A|+|D|-|G| = q_A+q_D-e_A-e_D.

If both q_A,q_D<=r^2, the preceding inequalities make this surplus
nonpositive. This proves (AS).

For k=6, the elementary pair inequalities retained for computation are

    6q_D<=binom(e_A,2),  6q_A<=binom(e_D,2).                  (A6)

The theorem itself is uniform in the group order and does not use a
spectral estimate or an exhaustive computation.

## 2. Application to the cyclic target of order 146

Take G=C146, H={0,73}, and

    S={0,2,18,41,87,111}.

The projected labels in C73 are {0,2,14,18,38,41}; their thirty nonzero
ordered differences are all distinct. Thus the general theorem applies,
and every positive-surplus matching would require max(q_A,q_D)>=17.

The companion exact Fourier and integer-moment calculation proves the
opposite necessary bound

    q_A<=13 and q_D<=13.

Precisely, [check_spectral_window129.py](../sims/check_spectral_window129.py) first proves strict rational
spectral caps and restricts every possible positive-surplus side-size
pair and matching-edge count. `check_parity_spectrum146.py` uses the exact
odd-character energy 73(|A|-2q_A), and the analogous energy for D, to bound
the antipodal counts. Every surviving count is at most thirteen. The
general theorem is therefore contradicted. There is no positive-surplus
matching for this target.

The proof also follows directly by applying (A6) to every permitted
antipodal count pair. The supplied checker verifies both descriptions.
The actual cardinality surplus is used; there is no assumption of equal
side sizes, minimum representation counts, periodic occupations, or a
matching in the quotient.

## 3. Exact certificate and scope

[`check_antipodal_obstruction146.py`](../sims/check_antipodal_obstruction146.py)
runs the exact parity certificate as a subprocess, checks its successful
result, verifies the thirty distinct quotient differences, and checks
that every surviving antipodal count pair contradicts (A6). It also
checks the finite arithmetic behind the r=4 instance of (AJ). Together
with its two companion Python files it is standard-library-only and uses
exact rational arithmetic for every spectral comparison.

This gives a complete exclusion of the displayed target and every affine
image of it. Extending that exclusion to every possible target at order
146 requires the separate exhaustive target classification and affine
equivalence check. The general theorem (AS) is independent of that
classification and applies to any group and label set meeting its stated
quotient Sidon hypothesis.

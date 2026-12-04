# Exact prefix completion and a short certificate for the P3 draft spectrum

Agent48, 4 December2026. A new analytic completion theorem and a replacement
finite upper-bound certificate for the already internally verified original
`sigma(P3)={0,...,20}`. This does not constitute another original problem or
another count. Independent review of this companion is pending.

## 1. Result and scope

The exact worst defect on a fixed arc can be minimized over every completion
of a suffix with prescribed remaining letter counts by one closed formula.
Combining that formula with two new P3 pair-charge lemmas gives a certificate
excluding every universal length21,...,356 after **598,313 search nodes**, with
**no suffix longer than22** examined. There are920 count profiles after the
elementary count and final-interval filters. There is no skyline, Pareto
frontier, floating-point optimization, checkpoint input, or heuristic cutoff.

The source linear upper bound excludes lengths above356. The already supplied
explicit words establish all lengths0,...,20. Thus this is a substantially
smaller computer-assisted upper proof of the same original, not a wholly
analytic proof of the upper bound20.

The exact defect formula is Theorem2.7 of Anholcer et al.,
[arXiv:2611.41596v1](https://arxiv.org/html/2611.41596v1), repeated as Theorem2.1
of [arXiv:2612.02800v1](https://arxiv.org/html/2612.02800v1). The latter's
Proposition3.2 supplies the terminal-interval constraints used below. Both
versioned primary texts are the source dependencies; no previous69-layer DP
output is used by this certificate.

## 2. Exact one-arc completion theorem

Read a word in reverse. At depth k the next good has chronological score k+1.
For a fixed arc i->j, let d be its accumulated defect, u its nonnegative gain,
and record whether j has occurred. Write I,J,T for own, target and third-party
letters. An I step at reverse position r sends

    (d,u) -> (d-r,max(u-1,0)).

A J step sends `(d,u)` to `(d+r,u+1)`, except that the first reverse J step is
deleted and changes neither quantity. A T step sends `(d,u)` to `(d+u,u)`.
These are exactly the source defect recurrence; if no target ever occurs,
the comparison is vacuous.

**Theorem1.** Suppose a suffix of length k is fixed, and the remaining prefix
contains a own letters, b target letters and q third-party letters. Put
`m=k+a+b+q`. If the target has already occurred, the least possible final arc
defect over every ordering of those remaining letters is

    d + q*u + b(2(k+q)+b+1)/2 - a(2m-a+1)/2.                 (1)

If the target has not occurred and b>=1, the least defect is

    d + (b-1)(2(k+q)+b+2)/2 - a(2m-a+1)/2.                 (2)

If the target has not occurred and b=0, the comparison is vacuous and its
conventionally reported defect is0. In particular one must not substitute
b=0 into(2).

**Proof.** The optimum is attained by reverse extension `T^q J^b I^a`.
For two adjacent steps at positions r,r+1, the following exchanges establish
this without assuming anything about the later continuation.

* Replacing I,T by T,I preserves the final gain. It reduces the two-step
  defect by1 if the initial gain is0, and otherwise leaves it unchanged.
* Replacing I,J by J,I, for a retained J, reduces the two-step defect by2.
  The resulting gain is unchanged when the initial gain is positive and is
  smaller by1 when it is0. A smaller gain cannot increase any later defect
  increment. If J is the first deleted target, the same exchange reduces the
  defect by1 and leaves the zero gain unchanged.
* T and J commute in both defect and final gain, including a first deleted J.

Moving all I letters to the end and all T letters before the J letters can
therefore only improve the objective. Their score sums give(1) and(2).
The target-unseen state necessarily has u=0. This proves equality, not just
a lower bound. ∎

For simultaneous graph universality, each arc can be minimized independently
to obtain a necessary completion test. The minimizing orders for different
arcs need not agree; no sufficiency is claimed for the intersection of these
tests.

## 3. Pair-charge completion theorem for P3

Label P3 as A-B-C. Once both ends of an edge have occurred in reverse, the sum
of its two defects changes only at a third-party step. That change is the sum
of its two gains. Denote the gain sums on AB and BC by R and S, respectively.

At an endpoint step, a pair `(u,v)` of opposite gains changes to
`(max(u-1,0),v+1)` or its interchange. Its sum increases by either0 or1.
Thus R and S never decrease once their endpoints have occurred.

**Theorem2.** Suppose all three labels have occurred in the current suffix.
If the remaining prefix contains a A's and c C's, its additional total charge
to the two edge budgets is at least

    max(c*R+a*S, a+c-1)        if a,c>0,                    (3)
    c*R+a*S                   otherwise.

The individual additional charges are at least cR on AB and aS on BC.

**Proof.** Monotonicity gives the first expression cR+aS and the individual
bounds. For the other bound, if the first reverse extension letter is B,
both edge gain sums immediately become at least1, so all a+c later leaf
letters pay at least1. Otherwise suppose the initial run is h A's, ending
at the first letter not A. Such a letter exists because c>0. After the run,
R>=h. The next letter B or C makes S>=1, while R never decreases. All c
C's pay at least h to AB, including that next letter when it is C, and the
remaining a-h A's pay at least1 to BC. The charge is at least
`hc+a-h >= a+c-1`. The C-first case is symmetric. ∎

If the sum of the current pair defects plus the lower bound(3) is positive,
no completion can be universal. This conclusion requires no claim that the
current suffix itself is universal.

## 4. Exact activation when the center has not yet appeared

The next identity closes a common weakness of a fixed short-suffix test.

**Theorem3.** Suppose the reverse word initially has only A and C, with
a>=1 A's and c>=1 C's, and is followed by its first B. Immediately after this
first B, the sum of all four arc defects is

    (a-3)(c-3)-13,                                        (4)

and the edge gain sums are `R=max(a-2,0)`, `S=max(c-2,0)`.
These quantities are independent of the order of the preceding leaf letters.

**Proof.** Assume the leaf word starts with a run of h A's. Its first A and C
have reverse positions1 and h+1. At a C step the only possible charge is
`max(number of preceding A's-1,0)`, and symmetrically at an A step. The total
charge among the leaf letters is therefore

    ac - c - (a-h) = ac-a-c+h.

All retained own/target score terms cancel in the total pair sum; the two
deleted first leaf scores contribute `-1-(h+1)`. The total before B is thus
`ac-a-c-2`. The first B is at reverse position a+c+1 and subtracts that score
on both outgoing arcs, giving `ac-3a-3c-4=(a-3)(c-3)-13`.
Before B, the gain towards A is a-1 and towards C is c-1, while the other two
gains are0. The own B step reduces these positive gains by1 where possible.
The C-first case is identical after interchanging labels. ∎

Consequently, if the complete leaf counts are A0,C0, a possible first-center
activation with leaf counts a,c must satisfy

    (a-3)(c-3)-13
      + max( (a-2)^+*(C0-c)+(c-2)^+*(A0-a),
             A0-a+C0-c-1 if A0>a and C0>c, otherwise0 ) <= 0.       (5)

For a current center-absent suffix with both leaves present, enumerate the
possible activation counts `a>=current A`, `c>=current C`, with
`a<=A0,c<=C0`. If none satisfies(5), reject the suffix. This tiny table uses
only exact integer arithmetic. It does not enumerate the center-absent leaf
orders, since Theorem3 removes that dependence.

## 5. Chronological and final-interval constraints

All three counts are positive when m>=4. Write them `(A0,B0,C0)` with
`A0<=C0`. The elementary necessary count inequalities are those reconstructed
in the original manuscript: on each edge, with counts p<=q and d=q-p-1>0,

    2*d*m <= 2*p*p+4*p*d+d*(d-1),
    3*(p+q)*(p+q+1) <= 2*m*(m+1)+6*m.                     (6)

The first is the top-own-block witness; the second follows by comparing the
three chronological bundle sums, whose total is m(m+1)/2. Set
`ell=floor(A0/3)+1`. The source terminal theorem constrains the three counts
in the last ell turns. The checker enumerates those counts before any word
search and rejects a total profile if none is possible. It applies the same
conditions to the actual reverse prefix when depth ell is reached.

When a terminal leaf H has N>=3 turns, the center has none. Let O be the other
leaf. Every O turn must follow the center's last turn in chronological order.
In the reverse search, therefore, all O's must already have appeared when
the first center is added. In the segment strictly between the last center
and the terminal interval, let a count H turns and E count pairs O-before-H.
The source constraints are

    a>=1,  E<=a-1,
    (N-2)*(O0-ell+N)+E <= 2ell+2-N+a.                    (7)

The checker tracks a and E exactly until the first center is added. Reading
a new O in reverse adds the number of already read middle H's to E.

A useful equivalent identity, not needed by the final search, is that the
chronological value of O's q=O0-ell+N middle turns is
`q*ell+q(q+1)/2+E`. Thus the source's small inversion budget directly limits
the chronological value of the opposite leaf.

At any tested suffix depth k, let n_i,f_i be its count and chronological score
sum for agent i. Put q_i=b_i-n_i. The remaining scores lie in{k+1,...,m}, so

    L_i=f_i+q_i(2k+q_i+1)/2,
    U_i=f_i+q_i(2m-q_i+1)/2.                              (8)

If i has occurred, r_i is its first reverse position, the exact chronological
value of its last turn. Otherwise use the safe upper bound `r_i=m-b_i+1`.
A universal word must admit integer bundle sums F_i with sum m(m+1)/2,
`L_i<=F_i<=U_i`, and `F_j-F_i<=r_j` on every arc.
For each fixed F_B the possible F_A and F_C are integer intervals. Their sum
must contain m(m+1)/2-F_B. The checker solves this three-variable relaxation
by monotone binary search on F_B. It does not presume that a feasible relaxed
triple is realizable by an actual score partition.

## 6. Exhaustive certificate and reproduction

The program `p3_prefix_certificate_agent48.cpp` enumerates total lengths21
through356 and positive sorted-leaf count profiles. Conditions(6) leave
254,303 profiles; the exact terminal-count filter leaves920. It then builds
every compatible reverse suffix, rejecting only by Theorems1–3, the exact
pair budget, and the necessary constraints above.

At a node it explores each remaining letter. It stops unsuccessfully only
after a proved necessary condition fails. At depth `min(m,max(22,ell))`, a
surviving node would be explicitly reported; the program would return a
nonzero status. The actual run has no such node. It visits598,313 nodes and
never reaches a depth above22. There is no dependency on a discarded frontier,
claimed uniqueness, or success of a numerical solver.

Run from `problems/fair-draft-p3-spectrum/sims`:

    g++ -O3 -std=c++17 p3_prefix_certificate_agent48.cpp -o p3_prefix_certificate
    ./p3_prefix_certificate > ../im-results/p3-prefix-certificate-final-agent48.txt
    python3 p3_completion_lemmas_agent48.py > ../im-results/p3-completion-lemmas-agent48.txt

The complete default-run output is `p3-prefix-certificate-final-agent48.txt`.
Its last line is:

    MAX 0 K 22 profiles 254303 shape_profiles 920 nodes 598313 max_depth 22

The accompanying independent diagnostic checks the exact single-arc minimum
over all suffixes and all completion words through length5, the pair-charge
inequality over short extensions, and the center-activation identity on every
binary leaf suffix through length12. These finite checks corroborate the new
lemmas; their proofs are analytic and do not rely on the checks.

All values used through m=356 safely fit signed32-bit integers: a score sum
is at most63,546, a defect is bounded in absolute value by the same sum, and
the displayed count products are below a few million. State counts use
64-bit integers. Toolchain: GCC14.2.0 with C++17 `-O3`, Python3.12.16.

The known source theorem m<357 and the new certificate exclude all m>=21.
The existing explicit witnesses0,...,20 finish the spectrum proof. The new
contribution is Theorems1–3 and a much smaller finite upper certificate;
broader priority and independent review of these companions remain open.

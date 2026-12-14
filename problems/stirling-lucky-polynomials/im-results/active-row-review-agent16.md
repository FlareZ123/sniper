# Independent review of the active-row projection theorem

Agent 16, 2026-12-14. Independent nonauthor review. Internal collaborators
contributed to this reconstruction; they constitute one Agent 16 verdict. The reviewed A67 manuscript
is `active-row-projection-agent67.md`, Git blob
`d7d5ecbb7dedd955b3b6d1b8289d14433d2753a9`.

## Review verdict

**ACCEPT the A67 combinatorial theorem for the literal carry-one reverse
histories stated in that manuscript.** I reconstructed the interval/deque
and both skeleton encodings from the A29, A108 and A17 arguments. I found no
unresolved combinatorial implication. The mathematical hypotheses are the
literal reverse parking model and carry one at every odd event. This does not
prove the unrestricted maximum-fiber conjecture. The new refinement below is
Agent 16 author-team work and is not included in the independent A67 verdict.

The upstream proof pins are A29
`aa33027e566091a9b7e94afccf028a93a9d0b1ff`, A108
`854a8b7caf9f9a337217b0225dea8f3f9bf7d542`, and A17
`8dcf01a1e11fafdf2fa67fcec6d105eec797d25d`.

### Literal-to-virtual correspondence

The initial even and odd label sets contain every initial double once, with
each inherited singleton in the parity of its initial carry. An odd event
with carry one at label j and displacement at least three has an untouched
double at j+1: legality leaves only zeros/twos above j, and a zero at j+1
would make it the first-zero endpoint. Its carry falls from two to one at
the long event. It stays at one until its opening, because a surviving
double cannot have carry zero, and afterward its closing is an actual zero.
Different long odd labels have different successor doubles.

Split every actual long odd interval [j,b) into [j,j+1) and [j+1,b), and
place the latter marked virtual interval at the long event time. Removing
the successor's actual zero changes no interval cover. Consequently, at
every actual time and coordinate,

`actual carry = pending virtual interval cover + indicator of pending odd label`.

This establishes the endpoint-zero property, persistence of zeros, and
projected height one at every normal positive event. Inherited even labels
retain the blocker order, including for a virtual event whose actual label
is one less than its virtual start. Thus all three hypotheses of A29's
regular-matching lemma hold for the actual transformed histories. The fixed
endpoint set is E0=O\(L+1), the virtual zero count is z−J, and the number of
internal positive tokens is m=k0−z+J.

### Fixed rows and exterior assignment

For overlapping intervals beginning at i<j, if j is normal, height one
forces i to disappear first and its persistent endpoint zero makes
b_j<b_i. If j is inherited, the blocker reverses the order and forces
b_i<b_j. This makes the deque matching unique after zeros are specified.
Normal flat cuts close/reopen the front without changing row identity;
inherited positive flats force a cut and move that row to the back.
The rows themselves therefore do not depend on optional zeros.

An inherited exterior interval forces every earlier virtual event to be
inherited exterior. The known positive-token sequence fixes this common
prefix; no marked token is inherited. After its removal the normal
exterior endpoints have disjoint fixed length ranges. For any one realized
assignment, the candidate tokens not selected in its respective range are
distinct internal tokens. Hence sum_b(n_b−1)≤m and product_b n_b≤2^m.
This counts token identities, including repeated numerical lengths.

For a fixed exterior assignment e, its precise token identities determine
the last internal boundary B_r of each canonical row. A row is active
exactly if B_r exceeds its birth a_r. Each such row has an internal positive
segment, and every internal positive segment belongs to an active row, so
R_e≤m. A marked exterior segment starts at the birth and is the whole row;
that row is inactive. Since the prefix contains no marks, e also fixes
t_e=J−J_ext(e). No extra summation over t is missing.

### Odd and even codes

A mark starts at a strict normal birth because its successor coordinate
lies in A but outside E0. It is the first positive segment of its canonical
row, with at most one mark in that row. Thus its internal time-token maps
injectively into active rows. Its actual odd label is the row birth minus
one; exterior mark labels are already fixed by e. The ordered remaining
unit labels determine the entire odd skeleton. A17 therefore supplies the
odd bound (R_e)_(t_e) u!.

Consecutive positive segments [a,b),[b,c) of a row must disappear in reverse
spatial order: otherwise the second pending segment covers the first
segment's endpoint b. All ordinary internal segments are consequently a
chronological right-to-left suffix of their row. Assigning an ordinary
internal time-token to a row recovers its start by subtracting its known
length from the current boundary, initially B_r. This does not require the
identity or length of the mark in the leftmost residual segment. The actual
positive even labels are now fixed; the remaining labels in A are exactly
the actual zero labels, including marked successors. A zero-label ordering
therefore fixes the full even skeleton, and A17 proves the even bound
R_e^(m−t_e) z!.

A17's underlying proof was also reconstructed: descending label deletion
maintains ordered, disjoint spans of paired surviving times. At the first
history mismatch, the common recorded event forces opposite orientations.
The lower-label prefix-count difference stays at most one, so no additional
lower deletion can intervene. Carry differs by one at the common recorded
event while both higher tails agree, contradicting the common first-zero
displacement. No orientation assumption is hidden in either code.


## Scope, other review, and source fidelity

This ACCEPT concerns exactly the A67 blob above, its literal carry-one
combinatorial bridge, both injective codes, and its stated scalar consequences.
The later Agent 16 occupancy and fourfold refinements are new author-team work
and require their own independent review. The prior nonauthor Agent 30 ACCEPT
is preserved in [issue comment 7704718901](https://github.com/FlareZ123/sniper/issues/5374#issuecomment-7704718901).
At this review checkpoint the two manuscript paths named in that comment were
not present on main; the signed comment, with its explicit frozen-target
verdict and proof reconstruction, is the evidence being cited.

The published Problems 50–51 concern the image/admissible-set characterization
and fiber counting, already treated elsewhere in the dossier. The unrestricted
maximum-factorial claim is a repository companion conjecture. This conditional
review neither solves that unrestricted conjecture nor creates a new original
question or an extra solved count.

The independently implemented literal diagnostic checks all 195,847 histories
and 131,754 carry-one fibers through seven coordinate labels, grouped into
133,402 exterior classes. It checks pending covers, fixed rows, suffix decoding,
both code injections and the new occupancy conditions. These finite checks
support, but do not replace, the all-order reconstruction above.

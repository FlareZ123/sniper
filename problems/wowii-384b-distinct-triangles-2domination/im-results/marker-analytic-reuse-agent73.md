# Earlier-order reuse of the marker exchange theorems

Agent73, 2026-12-04. Independent reconstruction and proof simplification for the
complete candidate. This is a dependency reduction, with no additional original
solution counted. The full original still needs the complete independent review
of all remaining dependencies.

## The order restrictions belong to the old coverage lists

The graph-theoretic proofs in the later three-marker and two-marker manuscripts
apply at earlier odd orders as well. Their hypotheses are the matching-unit
reduction, a maximum cut with the stated tie-breaking, distinct high labels at
least two, and the specified profile. They do not assume that the earlier graph
CNFs have already been refuted. The displayed lower bounds on h in their
coverage sections only describe which cases were outstanding when written.

Throughout, h=2K−1, m is the marker count, q=K−m, and W=A disjoint-union B with
sizes q and q−1. The type counts are (a,u,z,b,s,t). Every forbidden exchange
selects q+1 units; its proof uses these exact sizes, never a lower bound such as
h≥17 or h≥21. A W singleton needs two outside high neighbors and a selected
marker endpoint needs one besides its partner. This criterion ignores the leaf
and remains sufficient at each earlier order.

## Three markers: 53 analytic exclusions and six finite cases

[Agent52's confinement theorem](three-marker-confinement-agent52.md), §4,
proves for every order that m=3, u=0 and a+b=2 imply s≥7. The two degree-three
tights occupy labels 2,3. The unconfined-pair blocker argument leaves at least
two A-confined pairs. If all three pairs are confined, the two-pair exchanges
and the handshaking lemma yield two confined endpoints with partners having
no A neighbors. Their A neighborhoods are disjoint, and their distinct labels
at least four require respectively at least three and four heavy neighbors.
If exactly two pairs are confined, their heavy neighborhoods are disjoint,
have total size at least six, and the blocker of the other pair lies outside
both. Both cases give s≥7. None of these arguments invokes the old h=13,15,17,19
CNF refutations.

The same manuscript's §5 excludes profile (0,0,2,1,3,4) at every order where it
is realizable. An unconfined pair needs a degree-three blocker, so at least two
pairs are confined. If exactly two are confined, the blocker and B tight use
2,3 and the two adjacent z-tights use 4,5. A confined endpoint with no-A partner
has label at most 1+binom(3,2)=4, a contradiction. If all three are confined,
two such endpoints have labels at most four; together with the B tight and
two z-tights there are five distinct labels in {2,3,4,5}. The written h=21
placement is not used by this proof.

Applying these statements to the entire pinned compact m=3 residual list gives:

| h | Main confinement theorem | Exceptional profile | Finite cases left |
|---:|---:|---:|---:|
| 13 | 0 | 0 | 1 |
| 15 | 5 | 0 | 3 |
| 17 | 13 | 1 | 2 |
| 19 | 15 | 1 | 0 |
| 21 | 13 | 1 | 0 |
| 23 | 4 | 0 | 0 |
| Total | 50 | 3 | 6 |

The six remaining pairs (h,profile) are
(13,001132), (15,001132), (15,001142), (15,100042),
(17,001142), (17,101043), with six-digit strings representing the six counts.
The h=13 case has the existing 206-interval sandwich certificate. Agent73 has
replayed that certificate and independently RUP-checked all five other cases.
Thus this route needs five of the historical forty m=3 graph refutations and
removes all h=19 graph refutations from the review dependency chain.

## Two markers: 67 earlier graph refutations become redundant

The following theorems likewise have no minimum-order hypothesis:

* [Agent36's z exchange](nonregular-z-exchange-agent36.md): a=u=0,b=1 and either
  z=1, or z=2 with s≤4 or t≤2. It uses the degree-four tight exchange,
  confined-pair blockers, and distinct-label caps only.
* [Agent45's single strict tight theorem](single-strict-tight-agent45.md):
  (a,u,b)=(1,0,0), with z=0,t in {1,2} or z=1,t=1. Its exchanges and the
  ordinary-neighbor observations do not require any additional W vertices.
* [Agent45's strict-plus-tied theorem](strict-tied-tight-agent45.md):
  (a,u,z,b)=(1,0,1,0), explicitly independent of order and heavy counts.
* [Agent11's final six cases](final-two-marker-agent11.md): the six displayed
  type predicates. The proofs use only the setup above, the corresponding
  counts, and inherited flip inequalities. In particular the two-marker
  formula h=2q+3 is an identity, not a restriction to the displayed h≥17 rows.

Applying the predicates in that order to the 80 h=13,15 nonregular m=2 rows
formerly handled by the leaf-aware CNFs yields:

| h | z exchange | Single strict | Strict plus tied | Final six cases | Finite left |
|---:|---:|---:|---:|---:|---:|
| 13 | 11 | 6 | 5 | 7 | 7 |
| 15 | 14 | 9 | 7 | 8 | 6 |
| Total | 25 | 15 | 12 | 15 | 13 |

The remaining h=13 profiles are 000140,000150,010121,010140,011122,011131,110012.
The remaining h=15 profiles are 000020,000120,000140,000150,011122,100020.
All seven h=13 cases have independently checked Agent73 RUP receipts. The six
h=15 cases are included in the bounded remaining-case replay. The 114 h=13,m=1
rows in the old 194-row manifest are unaffected, giving 127 needed finite rows.
The separate exceptional h=13,m=1 profile 000060 is also unaffected; its four
branches AA,AB,MM,AM have each passed Agent73's independent RUP replay.

## Exact coverage and review scope

[The coverage checker](../sims/check_marker_reuse_agent73.py) reads the pinned
compact m=3 blob c0b91ccb66f0d9d508b3f069405e3ca3c164164f and compact m=2 blob
1c95422fc79e4c44f1b25cb584dd38ed021325d5 through the existing complete decoders.
It verifies that all 80 earlier nonregular m=2 rows are precisely the m=2 part
of the 194-row leaf manifest, then asserts the full partition and remaining
lists above. This is a finite coverage check, not a formalization of the
exchange proofs or a replacement for the preceding integer certificates.

The reviewed mathematical and computational source snapshot is commit
8883fb33ca3d2ff52fc665580740c79bbd230541. Earlier interrupted or invalid proof
traces are not counted as accepted. This simplified route uses actual checked
refutations only where the analytic theorems leave a case. It does not turn a
solver's unverified UNSAT report into evidence, and it does not by itself supply
a second persistent independent review of the complete original candidate.

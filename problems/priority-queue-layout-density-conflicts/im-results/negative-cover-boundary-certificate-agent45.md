# A recognized negative-pair cover for complementary boundary sectors

Agent 45, 2026-12-14; author-level certificate and parameter analysis. This is a sufficient certificate,
recognized from the original two-SAT formula without a boundary model table.
It also gives exact parameters for the selector and expired-star families.

## 1. Boundary projection and the rooted incompatibility graph

Let F be the satisfiable two-CNF for one B component and L its long boundary.
Find any full model sigma of F. First identify every base-forced long value
by two-SAT and substitute it. For each remaining long coordinate x, let p_x
mean that x differs from sigma(x). Thus the projected boundary relation R
contains the all-zero assignment, and each p_x can be one in some model.

Existential projection preserves two-CNF: eliminating one Boolean variable
by resolution adds only clauses of length at most two. Therefore R has an
equivalent two-CNF consisting only of positive implications p_x -> p_y and
negative pairs not(p_x and p_y). Positive units and two-positive clauses
would fail at zero; negative units are absent after forced values are removed.

All the required information is obtained directly from F. Test

    F + p_x + not p_y    for implication p_x -> p_y,
    F + p_x + p_y        for incompatibility of x and y.

An unsatisfiable test certifies the indicated implication or forbidden pair.
There are O(|L|^2) tests, each on the original formula. In particular short
vertices are existential witnesses, not coordinates that must be fixed.

Collapse mutually implying positive long literals into classes. This is
equivalence of the deviation bits, including equivalence through arbitrary
short vertices. Let H_sigma have one vertex per resulting varying class,
and an edge AB if a positive representative of A is incompatible with a
positive representative of B. The answer is independent of representatives.
There are no loops, since every retained positive class is individually
feasible. This quotient matters: fixing one long coordinate fixes its whole
class, whereas an unquotiented cover can overcharge duplicated coordinates.

## 2. Vertex-cover certificate and recognition

**Theorem.** If K is a vertex cover of H_sigma of size k, choose one long
coordinate from each class in K and call that set S. For every feasible
assignment alpha to S, propagate all long values forced by F+alpha. The
remaining varying long relation has a complementary pair. More precisely,
in the fixed sigma orientation it is a pure implication relation.

**Proof.** Use the projected two-CNF above. Every negative binary clause
meets a selected class, so substituting alpha turns it into a satisfied
clause, a unit, or a contradiction. Implication clauses remain implications,
units, or constants. Reject contradictory sectors and propagate units.
After substituting the resulting forced coordinates, all remaining clauses
are implications. Both all zero and all one satisfy them, proving the
complementary-pair claim. This is a statement about projected long values;
their two full B extensions need not be complementary on short vertices.

A cover of size at most k is recognized by the elementary branching rule:
choose an uncovered edge AB and recurse with A or B included. Its search
tree has at most 2^k leaves. Thus the certificate is found in

    O(|L|^2 * TwoSAT(F) + 2^k * poly(|L|))

time. No long-boundary models are enumerated. Once the cover is obtained,
the at most 2^k conditional formulas can be constructed and checked in FPT
time. A cover itself certifies the complementary property of every sector;
enumerating all 2^k sectors is unnecessary merely to verify the certificate.

For several B components use the maximum cover size per component. The
median construction stores history in only one component. Combining this
certificate with the separately proved least-sector UFA gives the announced
width bound

    6(m+1)^2 * 3^k * max_C (|L_C|+1)^2.

Here the sum of marker domains over the 2^k sector guesses is
sum_alpha 2^(number of positive selected coordinates in alpha) = 3^k;
infeasible sectors only decrease this sum. This invocation relies on the
least-sector uniqueness proof, not on treating an arbitrary union of sector
DFAs as unambiguous. It preserves distinct words and prescribed P-letter
weights, not B-extension multiplicity.

## 3. Sufficiency is not necessity

The graph is reference-dependent. A complementary pair elsewhere in R need
not include the chosen reference sigma. Already R={00,10,01}, rooted at 00,
has H_sigma=K_2 and cover number one, although 10 and 01 are complementary
and no conditioning is needed.

There is a second, independent reason that covering every *entailed* negative
pair is not necessary, even if all conditional sectors must be pure
implications in the original orientation. Take

    F = (u -> s) AND not(s and v),    sigma=(0,0,0).

All three variables vary. Its incompatibility edges are sv and uv. The set
S={s} does not cover uv. Nevertheless s=0 forces u=0 and leaves v free;
s=1 forces v=0 and leaves u free. Both residual sectors are pure implication
relations. The extra edge uv was inherited through u -> s and does not
require a separately selected endpoint.

Consequently this graph-cover parameter is a sound, efficiently recognized
upper certificate for a strong complementary-sector backdoor. It is not a
necessary characterization of all such backdoors, and a negative result for
one reference or one candidate cover must not be reported as absence of a
backdoor. One may try additional reference models or use the independent
two-copy complementary-boundary test first; no FPT claim for optimizing over
all references is made here.

## 4. Exact selector parameters and a strict k=1 extension

In the connected C4 selector family, the long relation is exactly

    R_m = {0,e_1,...,e_m}.

The two long coordinates a_i,b_i encode the same signal, so they constitute
one varying positive-equivalence class per signal. The parameter below is
on these m classes, not on the 2m displayed long vertices.

With reference 0, every pair of positive signals is incompatible. Thus
H_0=K_m and its minimum cover is m-1.

With reference e_1, put z_1=1-s_1 and z_j=s_j for j>1. The relation is
specified by z_j -> z_1 for every j>1, together with the forbidden pairs
z_i,z_j for distinct i,j>1. Hence H_(e_1) is an isolated z_1 plus K_(m-1),
and its minimum cover is max(0,m-2). These are all possible references, so
the best reference-rooted cover number is exactly max(0,m-2).

This also equals the minimum number of signal classes in *any* strong
complementary-sector backdoor. If k signal classes are conditioned, their
all-zero sector retains R_(m-k). For r>=3, R_r has no complementary pair:
every model has at most one one, while a complementary pair would have r
ones between them. For r=2 the two unit vectors are complementary; for r=1
both bit values occur; r=0 is the trivial singleton. Any sector fixing a
selected signal to one forces every other signal to zero. Therefore all
sectors are complementary exactly when m-k<=2.

In particular m=3 has k=1 but no unconditional complementary pair. This is
a strict extension of the previously proved complementary-boundary sector.
The deterministic selector lower bound 2^m is compatible with FPT width
3^(m-2) times a polynomial; it does not refute the new parameterized UFA.

## 5. Expired stars have k=0 despite exponential boundary tables

The expired-star B component has center palette {0,2} and m+1 long leaves
with palette {0,1}. Its exact boundary relation has 1+2^(m+1) models: center
0 forces every leaf to 1, while center 2 permits every leaf independently.
Use the first of those models as sigma. Let c mean center 2 and y_i mean
leaf i is 0. The whole projected relation is

    y_i -> c,    for all i.

There are no incompatible positive pairs, so H_sigma is edgeless and k=0.
The all-zero and all-one boundary assignments are complementary. Adding
arbitrarily many internally ending short leaves of the same type does not
alter this projected relation: their witnesses can always be chosen.

Thus the new certificate includes an exponential-table k=0 family and also
the noncomplementary selector at m=3 with k=1. It is a substantive bridge
between the complementary-boundary compiler and the bounded-table UFA,
without a requirement to construct the exponential boundary table.

## Compiler consequence

The [least-sector conditioning theorem](boundary-conditioning-projection-agent45.md) uses this certificate to give a compiler with width at most 6(m+1)^2*3^k*max_C(|L_C|+1)^2. Only the unique least compatible sector accepts, so overlapping sector languages do not multiply projected-word counts. The theorem also permits conditioning short coordinates when markers use a full original reference; the original rooted coloring formula then gives an alternative bipartite negative-clause graph with a polynomial-time minimum-cover certificate. That original-basis bipartiteness is not a property of the semantic projected graph analyzed here.

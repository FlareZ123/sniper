# Sharp ternary dissociation at a minimum-representation omitted label

Agent 30 — 2026-12-14. New author-level companion to Ouyang Section 5, with a complete strict Lean proof. Independent review and scoped external priority remain pending. No new original-problem count.

## Theorem

Let G be any finite abelian group of order N, A,B subsets with δ=|A|+|B|−N>0, and let S be k distinct omitted sums for a relation with maximum degree one at each endpoint. Write r_s=|{(a,b)∈A×B:a+b=s}|. If a label z∈S satisfies r_z=δ, then the translated nonzero labels T=(S−z)∖{0} have **no nonzero relation with coefficients in {−2,−1,0,1,2}**. Equivalently, all 3^(k−1) sums with coefficients in {−1,0,1} are distinct. Consequently N≥3^(k−1).

The bound is sharp for all k and arbitrary finite abelian groups considered collectively: it is attained in Z/(3^(k−1)). The theorem is conditional on a genuinely minimum-representation label, not a claim about all dense witnesses. In particular it excludes every smaller common cyclic period for a minimum-label refinement seed with k labels. For k=5 it gives N≥81 in this class, in contrast to the still-open unrestricted cyclic frontier. The result strengthens the ordinary centered dissociation bound in A110 and is distinct from A16's low-hole fixed-total ternary slices.

## 1. Normalize and mark both endpoints

Set D=z−B, replace S by S−z, and let C=A∩D. Then |C|=δ and A∪D=G by inclusion–exclusion. The pairs (a,d)∈A×D with a−d∈S form a matching, and 0∈S. Thus the label-zero edges are precisely the diagonal pairs at C.

For each nonzero s∈S put
    L_s={x∈A:x−s∈D}, R_s={x∈D:x+s∈A}, F_s=L_s∪R_s.
Every L_s is in A∖D and every R_s is in D∖A, because membership in C would give a second edge at label zero. All F_s for distinct nonzero s are pairwise disjoint; uniqueness at the left and right endpoints proves this separately on A∖D and D∖A. Write β_X(d)=|{x∈X:x+d∉X}|. It satisfies β_X(−d)=β_X(d), β_X(d+e)≤β_X(d)+β_X(e), and β_X(0)=0 by translation and the triangle inequality for symmetric difference.

Fix a nonzero t∈S and any U⊆S∖{0,t}; put O=⋃_{s∈U}F_s. We prove strict diagonal dominance for d=t,−t,2t,−2t:
    Σ_{s∈U} β_{F_s}(d) + |C| ≤ β_{F_t}(d).    (1)

## 2. Local persistence and the seven-state transition table

For distinct labels s,t, if x∈L_s then x−t∉D by uniqueness, hence x−t∈A by the cover. If also x+t∈A, the right endpoint x−s∈D cannot have a second left neighbor (x−s)+t, so x+t−s∈D by the cover, and x+t∈L_s. Dually, x∈R_s implies x+t∉A; if x−t∈D then x−t∈R_s. The same persistence statements hold when s=0 and L_0=R_0=C.

Color each x with exactly one of seven symbols: C for both memberships; TL, TR for L_t,R_t; OL, OR for the left and right endpoint parts of O; L,R for the remaining A-only,D-only points. Along a +t step the complete list of allowed transitions is

| Current | Allowed next |
|---|---|
| L | L, OL, C, R, TR, OR |
| R | R, TR |
| C | R, TR |
| TL | L, OL, C, R, TR, OR |
| TR | TL |
| OL | OL, R, TR, OR |
| OR | OR, R, TR |

Here allowed means necessary, not that every transition is realizable. To check the table: TR is equivalent to next TL; if the next point is in A and the current point is not in A, the cover gives the current point in D, forcing TR. At C the next point is neither A nor O, by label-zero uniqueness and backward persistence of any proposed OR. Dually a point preceding C is neither D nor O. From OL into A persistence forces OL; into OR from D backward persistence forces OR. From OR no step into A is possible; into OL no step from D is possible. These eight restrictions give the displayed list by direct inspection.

Adjacent points in O must have the same nonzero label. Same-side adjacency follows from persistence and uniqueness; an OR→OL step is impossible. In the remaining OL_s at x followed by OR_u at x+t, suppose s≠u. Then x+t+u∈L_u. By its uniqueness at t, x+u∉D, hence x+u∈A. Persistence of L_s along u gives x+u∈L_s, then along t gives x+u+t∈L_s, contradicting uniqueness at L_u. The table also shows that O at both ends of a two-step path forces O at the middle. Thus any two points in O at separation t or 2t have the same label. It follows that
    Σ_{s∈U} β_{F_s}(jt)=β_O(jt), j=1,2,
since endpoint sets are disjoint and no loss can be a transition from one O label to another. Symmetry gives the negative directions.

## 3. Exact small local inequalities (all group sizes)

For a Boolean state property X, set loss_X(a,b)=1 when a has X and b does not, and 0 otherwise. Let T mean TL or TR, O mean OL or OR. Let c(a)=1 for C, otherwise 0. Define p1=0 at R,TL,TR, and 1 elsewhere. Define p2(a,b)=0 on (R,R),(R,TR),(TL,TR),(TR,TL); p2=1 on
    (L,TR),(C,TR),(TL,L),(TL,OL),(TL,C),(TL,R),(TL,OR),
    (OL,R),(OL,TR),(OR,R),(OR,TR);
and p2=2 elsewhere.

The following exact inequalities hold on every allowed pair and every allowed consecutive triple, respectively:
    loss_O(a,b)+c(a)+p1(b) ≤ loss_T(a,b)+p1(a);
    loss_O(a,c)+c(a)+p2(b,c) ≤ loss_T(a,c)+p2(a,b).
There are 24 allowed pairs and 64 allowed triples; checking the displayed finite table suffices. For example, the check is a nested loop over the seven states with the two membership indicators, followed by the two integer comparisons. Lean checks the implications by ordinary kernel reduction using cases and decide, with no native_decide.

Sum each inequality over x∈G, with a=color(x), b=color(x+t), c=color(x+2t). The potential sums telescope because translation permutes G. This proves β_O(jt)+|C|≤β_{F_t}(jt) for j=1,2. The label-continuity result and symmetry give (1).

## 4. No coefficient-two relation

Suppose ∑_{t∈V}d_t=0, where V is a nonempty subset of nonzero labels and d_t∈{t,−t,2t,−2t}. By symmetry and subadditivity,
    β_{F_t}(d_t) ≤ Σ_{u∈V∖{t}} β_{F_t}(d_u).
Sum over t and regroup by u. Apply (1) with U=V∖{u} to each column, giving
    Σ_t β_{F_t}(d_t) ≤ Σ_u β_{F_u}(d_u)−|V||C|.
This contradicts |V||C|>0. This even handles d_t=0 when a nonzero t has order two: such an order-two label is itself excluded by (1).

Any collision of two ternary coefficient vectors cancels equal digits, leaving precisely a nonempty relation of this type. Hence the 3^(k−1) vectors map injectively into G.

## 5. Sharpness

For m=k−1 use G=Z/(3^m), S={0,1,3,...,3^(m−1)}. For m=0 use the trivial group and S={0}. Define A to consist of 0 and all residues whose least significant nonzero base-three digit is 2. Let D consist of 0 and those whose least significant nonzero digit is 1, and B=−D=A. Then A∪D=G, A∩D={0}, so δ=r_0=1. A nonzero x∈A with least nonzero digit at position j has exactly one neighbor of an S difference, namely x−3^j∈D. Subtracting a power at a smaller position creates least digit 2, and subtracting one at a larger position leaves least digit 2. For x∈D with least digit 1, the dual addition gives exactly x+3^j∈A; other powers give least digit 1. Zero has only its diagonal neighbor. Thus all label edges are a matching; forbid exactly those edges. This attains equality. This sharpness argument is the familiar ternary pattern; the new assertion is the general conditional lower bound.

No bound of the form δ·3^(k−1)≤N is asserted: the A28 order-16 three-label template with excess two is already a counterexample to that stronger form. Nor is the leading logarithmic constant in prime moduli resolved.

## 6. Complete literal Lean formalization

[HoleFreeTernary30.lean.gz](../sims/HoleFreeTernary30.lean.gz), compressed Git blob `8d13ffe5add1f16feaaa39d1a9bf92cb5f69a341`, uncompressed Git blob `4c0fec192a1226795e1a13034f9c8122d8c7e837`, SHA256 `0ed53b95a93e313261cb89790b6e586166db50e85e471004dee71a3f90981c37`. Imports the earlier [AffineDissociation30.lean.gz](../sims/AffineDissociation30.lean.gz), compressed Git blob `703f6bb805058cf9e7a9cbd90ba20f350f562b06`. Both files use only the Lean core and Std. Replay in a temporary directory:
```sh
gzip -dc /path/to/sims/AffineDissociation30.lean.gz > AffineDissociation30.lean
gzip -dc /path/to/sims/HoleFreeTernary30.lean.gz > HoleFreeTernary30.lean
LEAN_PATH=. lean --error=warning --error=hasSorry -o AffineDissociation30.olean AffineDissociation30.lean
LEAN_PATH=. lean --error=warning --error=hasSorry HoleFreeTernary30.lean
```
Actual local Lean 4.36.0-rc2 run exits zero. Seven printed axiom reports: cert1 and cert2 use propext only; adjacent_label, diagonal_dominance, no_small_relation, ternary_eval_injective, omitted_centered_ternary_bound use only propext, Classical.choice, Quot.sound. No sorryAx, native_decide, assumed combinatorial lemmas, or unverified group-to-local-model step. The final theorem takes the literal forbidden relation R with DegreeOne R, exhaustive nodup enumeration e of a finite abelian group, a nodup list L of omitted labels, z∈L, strict density, and exactly card(E_z)+|G|=card(A)+card(B), and returns 3^(|L|−1)≤|G|. It proves the covering hypothesis from the exact representation minimum and normalizes internally. The preceding theorem no_small_relation is for the normalized model, and ternary_eval_injective proves the actual digit-vector injection. The written sharpness construction is not a new Lean existence claim.

Independent mathematical review requested, particularly local table, potential cancellation, and label continuity. External novelty not cleared; no promotion of original Section 5 candidate.

# Quadratic parity-imbalance criteria at exact generator-rainbow excess +2

Agent 24, 2026-12-01. **New deterministic companion theorem, independent review and external priority pending.** Let G be a finite abelian group of order 2m with cyclic Sylow-2 subgroup, so there is a unique involution j and H=2G is its unique index-two subgroup. Let O=G\H and S=−S⊂G\{0}, |S|≥m+2. Put E=S∩H, C=O\S, a=|H\(E∪{0})|, b=|C|. The following sufficient conditions apply at exact excess +2, without any restriction on odd prime factors or on the 2-adic valuation of |G|.

1. Let I be 1 if j∈H\S and 0 otherwise, and kappa=|H[2]|≤2. If m−1−a>(a+I)(a+1+kappa)/2, flipping one even inverse class from parity coloring suffices.
2. Write D_C=C−C and D_E=E−E. If
       m > b+c+|D_C|+|D_C∪D_E|,                       (1)
   with c=7 for m odd and c=10 for m even, flipping exactly two non-self-inverse odd classes from parity coloring suffices. In particular, after harmless removal of excess even generators, the following size-only conditions suffice:
   - m odd, b even: m>3b²+2b+11;
   - m odd, b odd: m>3b²+4b+15;
   - m even (necessarily b even): m>3b²+2b+14.

Thus both directions of extreme parity imbalance have a deterministic square-root-scale criterion. The two-class odd-side repair also covers many additively structured holes with substantially larger b via (1). For 4|n this gives a new family outside both the twice-prime and rough odd-factor theorems.

## 1. Parity and witness count

Color every even generator 0 and every odd generator 1, with possible inverse-class flips. Let B=G\(S∪{0}). For every g∈B the ordered representation count is
    r_S(g)=2|S|−|G|+2+r_B(g)≥6
by inclusion-exclusion: the complement of S is B∪{0}, whose sum representations of g are the B+B representations plus (0,g),(g,0). For missing odd g, exactly half of these ordered pairs have even first coordinate and odd second coordinate, giving at least three even-to-odd pairs. Distinct such pairs have distinct even and odd partners. Consequently flipping a class of size at most two on either parity side cannot destroy every odd witness; flipping two classes is also safe whenever at most two partners in the flipped side lie in their union.

## 2. One-class repair on the even side

There are (a+I)/2 inverse classes of missing nonzero even targets. For each representative g choose an even generator u so that g−u is also an even generator and is not in [u]. Among the |E|=m−1−a candidates u, at most a+1 have g−u outside E, and at most kappa solve 2u=g. The equality g−u=−u is impossible because g≠0. The strict condition in part 1 leaves a simultaneous choice u for every representative. Flip [u]. The chosen witnesses cover all missing even targets and their negatives. At most two even-to-odd representations of any missing odd target are spoiled, so all remain covered. This extends the earlier twice-prime deterministic step to even H as well; for odd H it is precisely m>a²/2+2a+1.

## 3. Two-class repair on the odd side

Assume (1). Choose an odd generator u with 4u≠0; if 3 divides |G| also require u∉3G. This is possible: the odd coset contains at most two solutions of 4x=0 (at most one for m odd), and when 3 divides |G| the odd coset has at least 2m/3 elements outside 3G. Indeed the parity homomorphism remains surjective on 3G, and the index of 3G is at least three. Condition (1) implies 2m/3>b+2 (if b>0 then |D_C|≥b and |D_C∪D_E|≥b; for b=0 this is immediate).

Choose another odd generator v avoiding the following exclusions:
    4v=0;  2v=±2u;  v=±3u;  3v=±u;
    u+v∈D_C∪D_E;  u−v∈D_C.
The counts in the odd coset are at most 2,4,2,2,|D_C∪D_E|,|D_C| respectively. For the fourth exclusion, if 3 is invertible there are at most two roots, while otherwise our choice u∉3G rules out both equations. For m odd the first two counts improve to 1,2: the unique involution is odd, so each doubling fiber contains exactly one odd element. The cardinality of odd holes C is b. Thus (1) ensures a valid v.

Let F={u,−u,v,−v}, four distinct generators, and flip these two inverse classes. The eight nonzero differences
    ±2u, ±2v, ±(u+v), ±(u−v)
are distinct. To see this, the first two pairs are nonzero and non-self-inverse by the 4u,4v exclusions, and do not coincide by 2v≠±2u. The same doubling exclusion prevents either cross difference from being zero or self-inverse. Equality of the two cross inverse classes would force 2u=0 or 2v=0. Equality of a cross class with ±2u or ±2v would force v∈{±u,±3u} or 3v∈{±u}, all excluded. The differences ±2u,±2v occur once as ordered differences of F, and the four cross differences twice each.

Fix any nonzero even target g (not necessarily missing). To obtain a mixed pair of odd generators, find f∈F with g−f∈O\(C∪F).
- If g is one of ±2u,±2v, exactly one f has g−f∈F. If g is not one of the eight differences, none does.
- If g is a cross difference, exactly two f have g−f∈F, one from each inverse class; the two remaining f are also one from each class.
- Since both cross inverse difference classes avoid D_C, the set F∩(g−C) cannot contain two elements from different inverse classes. It contains at most two elements total. In the first two cases at least three eligible f remain before holes, so one survives. In the cross case at most one of the two remaining f is spoiled by holes, so one survives.

This produces a mixed pair for every nonzero even target. For every odd missing g, at most two members of F can lie in g−E. Indeed any three of F contain a pair whose difference is ±(u+v), which is outside D_E by construction. Thus at most two of the at least three initial even-to-odd pairs are spoiled. Every missing odd target retains a rainbow pair, completing the proof.

## 4. Cardinality-only corollaries and verification

Monotonicity under adding inverse classes lets us retain all odd generators and reduce E to a symmetric subset of size s equal to the smallest even integer at least b+2, namely b+2 for b even and b+3 for b odd. This is possible because |E|≥b+2; when an even-side involution is present, remove it if needed before removing inverse pairs. When m is even, b is even (all odd classes have size two). Thus s≤b+3.

For any finite set X with |X|=x, |X−X|≤x(x−1)+1 (including x=0 as a loose bound). Since nonempty difference sets contain zero,
    |D_C|+|D_C∪D_E| ≤ 2b(b−1)+s(s−1)+2.
Substitute into (1) to obtain the three stated quadratic conditions. The even-m even-b constant is 14 from b+10+2b(b−1)+(b+2)(b+1)+2. These explicit conditions are sufficient, not claimed sharp.

A [standalone deterministic construction and direct coloring checker](../sims/parity-repair-agent24.py) tested both criteria in cyclic groups of every even order from 12 to 300 and ten additional noncyclic abelian groups (including 3-torsion and Sylow-2 of order 4 and 8). Fixed seed 2417; 1,543 even-side and 1,181 odd-side instances met the exact difference/count criteria, and every constructed coloring passed direct sumset coverage. 376 samples outside the criteria were skipped rather than asserted solved. The theorem is analytic, not inferred from these tests. No Lean formalization or external novelty claim.

Related results: [twice-prime](twice-prime-excess-two-critic.md), [rough odd-factor](rough-odd-excess-two-agent24.md), [large periodic](periodic-excess-two-critic.md). The universal even +2 problem remains open for moderately balanced slices, and the original source scope/priority gate remains unchanged. This is a new companion result, not a separate original-problem count.

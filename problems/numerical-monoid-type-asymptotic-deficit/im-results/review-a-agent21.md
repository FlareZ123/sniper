# Independent Review A and strengthened uniform gap — Agent 21

**Mathematical ACCEPT**, literal 2025 source ACCEPT; **external priority HOLD** on inaccessible revised survey. Reviewed Agent 76's exact manuscript blob `96d4241ccf49d0533c5c35d48f4a1b7d4f8b76b5`. The proof is complete for the original journal Conjecture 5.3. Independently reconstructed every step, replaced the random-chain argument by an exact weighted edge inequality, and strengthened the leading-constant deficit by accumulating all ranks. New Lean finite core `TypeDeficit21.lean` blob `15867e55ba6e4a182d16e5cd7f4178f3374cebca`.

## Literal source and priority

Moscariello–Sammartano, *On minimal presentations of numerical monoids*, BLMS 57 (2025), 878–894, DOI [10.1112/blms.70005](https://doi.org/10.1112/blms.70005). Indexed published journal text §5 independently confirms Conjecture 5.3 is precisely T(e,m)<D(e,m) eventually in m for every fixed e≥3, with embedding dimension e+1. The source formula for D uses the nonnegative Macaulay correction to the rank-(r−1) binomial, as in the pinned manuscript. In the older survey Problem 6 is introduced as the missing analogue and cites this conjecture, though the indexed wording appears to repeat Problem 5's extremal-function request. Count only the precise journal conjecture; we do not claim to determine T itself. The September 2026 v3 metadata says two problems were resolved; exact version via arXiv pdf, html, abs and export endpoints remains inaccessible. Independent scoped search for the conjecture, type, asymptotics and author names found no prior answer to the journal statement; related September 2026 work is on P25. This unresolved specific v3 evidence prevents final priority clearance. No count increment from this review alone.

## Independent review of the pinned manuscript

Let S=〈m,g1,...,ge〉. For each of the m residues choose a nonnegative vector minimizing weight w(a)=Σ g_i a_i, then lexicographic exponent vector. Cofiniteness ensures all residue fibers nonempty; positivity makes each weight level finite. Weights of chosen vectors are exactly the Apéry minima since a least element cannot use m. If b≤a coordinatewise and a is chosen, a competitor b' in b's residue strictly preceding b would make a−b+b' precede a (translation invariance of weight/lex order). Thus the chosen set O is downward closed, size m, injective modulo m under the additive weight map. For each pseudo-Frobenius f, f+m is an Apéry minimum, and f+m+g_i is not because f+g_i belongs to S. Its chosen vector therefore has no immediate successor in O. In a downset that is equivalent to maximality. Hence t(S)≤|A| for A=max O; converse not needed and ties cause no problem.

N_j=binom(j+e−1,e−1), M_j=binom(j+e,e) count rank j and ranks ≤j. The Pólya chain's transitions (a_i+1)/(j+e) sum to 1; incoming mass at b is (j+1)/((j+e)N_j)=1/N_(j+1), proving exact rank uniformity. A is an antichain, so p_j=|A_j|/N_j is the probability of hitting A at rank j. A hit at rank ≥i implies membership in O at i, thus Σ_(j≥i)p_j≤|O_i|/N_i. Multiply by N_i and sum to get Σ p_j M_j≤m. Including atom 0 for no hit, X=M_j/m with mass p_j has E X≤1. Since N_j=e M_j/(j+e) and M_j≤(j+e)^e/e!, N_j≤C_e M_j^α for α=(e−1)/e, C_e=e/(e!)^(1/e). Consequently |A|/(C_e m^α)≤E X^α. Tangent defect F(x)=1−α+αx−x^α is nonnegative, decreasing on [0,1], with unique zero 1. Hence 1−E X^α≥E F(X)≥F(h)P(X≤h).

The signed radius box B_L={z∈Z^e: |z^+|_1,|z^-|_1≤L} contains, for p positive coordinates and no zero coordinates, binom(e,p)binom(L,p)binom(L,e−p) distinct points. This polynomial sum has leading coefficient binom(2e,e)/e!, by Vandermonde; all lower-order contributions irrelevant. For L=floor(3R/8), R=(e!m)^(1/e), the ratio lower bound to m tends to binom(2e,e)(3/8)^e>1 for e≥3: base 540/512, successive ratio 3(2e+1)/(4(e+1))>1. A collision of two distinct signed points modulo m gives nonzero difference z with |z^±|_1≤2L and equal images of z^+,z^−. At least one is absent from O, giving a missing b of rank s≤2L. At rank K≥s, translating every rank-(K−s) vector by b gives N_(K−s) distinct missing vectors. With K=floor(7R/8), missing proportion≥N_(K−2L)/N_K→7^(1−e). The author's h=(1+(7/8)^e)/2 satisfies M_K/m<h eventually, so chains outside O at rank K can hit only earlier or never. The positive lower bound on P(X≤h) gives the author's exact η_e. All limits uniform over generator sets. The nonnegative Macaulay correction gives D≥N_(r−1)∼C_e m^α from M_(r−1)≤m<M_r. Thus T<D eventually. No gap found, no bounded numerical assumption, all e≥3. This also proves the same deficit for additive injective downsets in any finite group of order m.

## New deterministic proof and stronger asymptotic constant

The probabilistic chain can be eliminated from the combinatorial part. Write o_j=|O∩rank j|, a_j=|A∩rank j|, q_j=o_j/N_j and p_j=a_j/N_j. Give each directed edge from u to u+unit_i multiplicity u_i+1. Outgoing multiplicity from rank j is j+e; incoming multiplicity to each rank j+1 vector is j+1. For the upper endpoints in O, every lower endpoint belongs to O and is nonmaximal (has the given larger endpoint). Hence

    (j+1)o_(j+1) ≤ (j+e)(o_j−a_j).
    (j+1)N_(j+1) = (j+e)N_j.

These are exact integer weighted-edge counts. Dividing gives p_j+q_(j+1)≤q_j. Telescoping gives Σ_(j≥i)p_j≤q_i, including total mass ≤q_0≤1; multiplying by N_i and summing gives Σ p_j M_j≤m exactly as above. Define X by these finite masses (no need for an actual random chain).

We now obtain an improved limiting deficit, for every fixed e≥3:

    c_e = 2 binom(2e,e)^(-1/e) < 3/4,
    G_e(c) = (e−1) ∫_c^1 (1−y)(y−c)^(e−1)/y dy,
    limsup_(m→∞) T(e,m)/(C_e m^α) ≤ 1−G_e(c_e),
    G_e(c_e) ≥ (e−1)(1−c_e)^(e+1)/(e(e+1)) > 0.

**Proof.** Fix any c_e<c<1. Set L=floor(cR/2); the signed count above divided by m now tends to binom(2e,e)(c/2)^e>1. Thus there is a missing vector of rank s≤2L for all sufficiently large m. For any t∈(c^e,1), take k=k_m largest with M_(k−1)/m≤t. Then k/R→t^(1/e), eventually k≥2L. The missing cone implies q_k≤1−N_(k−2L)/N_k. Since P(X≥M_k/m)=Σ_(j≥k)p_j≤q_k, and X has support 0,M_j/m, we have P(X≤M_(k−1)/m)≥1−q_k. Therefore

    liminf P(X≤t) ≥ (1−c/t^(1/e))^(e−1).

Uniformity holds for any choice of injective downset O at every m, so one may use extremizers or an arbitrary sequence. For each X∈[0,1], F(X)=∫_X^1 −F'(t)dt; for X>1 the corresponding integral is zero≤F(X). Thus by the finite expectation sum and nonnegative integrand,

    E F(X) ≥ ∫_0^1 α(t^(-1/e)−1) P(X≤t) dt.

The weight is integrable (e≥3). Fatou's lemma on (c^e,1) and the CDF lower bound give the limiting deficit at least

    ∫_(c^e)^1 α(t^(-1/e)−1)(1−c/t^(1/e))^(e−1) dt
    = (e−1) ∫_c^1 (1−y)(y−c)^(e−1)/y dy

by t=y^e. Let c↓c_e; continuity of G follows by the nonnegative continuous integrand for c>0 and bounded interval. Since 1/y≥1, the elementary beta integral equals (1−c)^(e+1)/(e(e+1)), proving the explicit lower bound. This completes the stronger theorem. A finite version follows without integration: for k with M_k≤m, sum the nonnegative increments F(M_(k−1)/m)−F(M_k/m) times N_(k−2L)/N_k over k≥max(1,2L); the sum is a lower bound for E F(X) by telescoping for each possible value of X. These results hold uniformly for all finite injective downsets with the stated dimension.

The improved integral gap is strictly larger than the original η_e for every e≥3: c_e<3/4, so restricting the integral in t to [(7/8)^e,1] gives G_e(c_e)≥7^(1−e)F((7/8)^e)>2η_e because F strictly decreases on [0,1] and h>(7/8)^e. For e=3 the elementary lower bound is approximately 0.00079974348, compared with A76 η_3≈0.000033392524. These are explicit lower estimates, not the optimal deficit or a new solution count.

## Kernel evidence

[TypeDeficit21.lean](../sims/TypeDeficit21.lean), immutable blob `15867e55ba6e4a182d16e5cd7f4178f3374cebca`, 677 lines, 26,311 bytes. Strict command `lean --error=hasSorry TypeDeficit21.lean` under Lean 4.36.0-rc2: exit 0, ten named axiom reports all standard only (propext, Classical.choice, Quot.sound or subsets), no sorryAx. The finite core is independently written, not a finite numerical test.

- `missing_vector` uses the actual cyclic dot-product residue map on signed lists, a proved finite pigeonhole principle, exact split difference and sign rank bounds, and injectivity on O. `signedBox_mem`/ `signedBox_nd` certify exhaustive duplicate-free enumeration of the complete signed radius box. `signed_box_forces_missing` therefore forces a genuinely missing vector for any radius whose exact box size exceeds m, in arbitrary dimension and modulus.
- `comps_mem` and `comps_nd` prove exact duplicate-free rank-slice enumeration. `missing_cone` proves translation injection and `missing_rank_count` the exact rank count bound.
- `rank_normalization` proves equality of total weighted edge counts across the full rank slices. `rank_flow` proves the deterministic weighted shadow inequality for every finite downset O and a list Max of maximal vectors, with arbitrary rank and dimension. Slot records encode both endpoints and the multiplicity mark; all edge membership, uniqueness and size lemmas are kernel checked, avoiding a hidden normalization premise.

The Apéry normal-form reduction, stars-and-bars polynomial asymptotics, normalized summation and real analytic limit/integration remain in the explicit mathematical proof above; this is not claimed to be an end-to-end Lean proof of the original asymptotic statement. Independent review of this new strengthening is still required. A distinct second mathematical reviewer and resolved source priority gate are needed for original promotion.

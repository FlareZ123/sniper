# Nine-vertex tight covers are necessarily special (Agent 88)

**Author theorem, pending independent review.** Every tight 14-support Boolean cover (one five-pattern anchor and thirteen one-pattern indicators on distinct four-sets, excess mean 2/16) with nine active vertices and all positive support degrees at least six is impossible. Consequently, using the earlier [minimum-degree and special-family classification](tight-cover-nine-vertex-agent88.md), every nine-vertex tight stable-sort cover consists of a 9-support pair-union family on two triples plus the five four-subsets of a five-set meeting the six-set in two vertices. In particular its degree multiset is 10,10,6,6,6,6,4,4,4. The proof of the minimum-six exclusion below is entirely analytic, without a SAT oracle.

This does not yet exclude global nine-vertex 28-edge Property O candidates or change 28≤f(4)≤52.

## 1. Minimum-mass lemma and odd pair identification

A nonzero nonnegative integer-valued multilinear polynomial h of degree at most four on a Boolean cube with E h=1/16 is the indicator of an affine subspace with dual binary linear code C of rank four and maximum Hamming weight four. Indeed the multilinear polynomial in 0/1 variables has integer coefficients by Boolean Möbius inversion; hence every normalized Walsh coefficient 16 E[h χ_S] is integral. Positivity bounds all magnitudes by one. Every nonzero coefficient is saturated, so its character is constant up to sign on {h>0}. Products give closure of the nonzero spectrum including the constant index, and degree bounds all codeword weights by four. Independent pivot coordinates show dim C≤4; Fourier inversion gives h=2^{dim C-4} on a nonempty affine coset and zero elsewhere. Integrality forces dim C=4 and h is its indicator.

For clarity, the complete top-spectrum classification of such a code follows from systematic form [I_4|M]. The all-one pivot word forces every nonpivot column to have even weight. Omitting any one pivot gives a word of weight 3 plus that row's nonpivot weight, so every row has at most one nonzero entry in M. Thus the nonzero column supports are pairwise disjoint even subsets of the four rows. The possibilities are: no extra column, one size-two column, one size-four column, or two disjoint size-two columns. In a group of s rows with even s, weight s is achieved by selecting all rows or omitting exactly one; ungrouped rows must all be selected for total weight four. Consequently the number of weight-four codewords is respectively 1,3,5,9. Their support union has at most six coordinates. In the 5-word case the code is the even-weight code on five coordinates, and its weight-four family is exactly all five four-subsets of that five-set.

Let g=X-1 be the excess of a tight cover H, and a_S=16 E[gχ_S]. As in [affine parity marginals](affine-parity-marginal-agent88.md), a_S is integral, a_empty=2, |a_S|≤2, and for nonempty S, a_S mod2 is the codegree p(S). At each active four-support a_S=±1; all other coefficients of size ≥4 vanish.

If a vertex v has odd degree, then a_{v}=±1, so the two bit slices of g have means 1/16 and 3/16. The lower slice satisfies the minimum-mass lemma. Its weight-four spectrum is exactly the active supports avoiding v, since each incident term loses at least one degree. Thus 14-d(v)∈{1,3,5,9}, or d(v)∈{13,11,9,5}. **In particular degree seven is impossible.**

Likewise, suppose u,v have odd codegree c. Identify their bits by the relation χ_{u,v}=−sign(a_{u,v}); its two possible relations have conditional means 1/16 and 3/16, respectively. On the lower slice, substituting one sign variable as ± the other cannot increase degree. Its resulting degree-four polynomial is integer-valued and nonnegative on the quotient Boolean cube, so the same minimum-mass lemma applies. Let p count pairs of supports of form u∪T and v∪T, where T is the same three-set avoiding u,v. The c supports containing both u,v lose two sign-variable factors; supports containing neither keep their top coefficients; supports containing exactly one are mapped to quotient four-sets. Whenever both versions exist, their ±1 coefficients add to 0 or ±2; the latter is forbidden by minimum mass, so they cancel. Lower-degree terms cannot create top coefficients. The new weight-four support family is therefore exactly the unchanged supports avoiding both, together with the images of all unmatched single-vertex supports. It has t=14-c-2p∈{1,3,5,9} and uses at most six quotient coordinates. If t=5 it is the complete four-support family on a five-set; its number of supports avoiding the identified coordinate is 1 or 5.

## 2. A support-only collision autocorrelation inequality (general k)

This holds more generally for the odd-pattern covers of the [previous theorem](affine-parity-marginal-agent88.md), with g≥0 integral, degree≤k and mean 2/2^k. Put b=2^k and a_S=b E[gχ_S]. Let A be the set of nonempty subsets of odd codegree, and D={S:|a_S|=2}. Positivity and the odd-pattern coefficient identity give |a_S|=1 exactly for S∈A; elsewhere the only nonzero magnitude is 2. In particular D contains ∅ and is disjoint from A. For R∈D, saturation for g gives χ_R constant on {g>0}, and hence a_{S△R}=sign(a_R)a_S for every S. Thus D is a linear code and A+R=A for every R∈D. Define
    K = b^2 E[g(g-1)] = |A|+4|D|-2b ≥0,
using Parseval.

For any R∈A disjoint from at least one active support e, every point with g≥2 lies in the large-marginal coset of the complement of e: the sum of g over the fiber with its e-coordinates free is either 1 or 1+2^d, by the earlier affine marginal theorem. Since R is an odd-codegree subset of this complement, χ_R has the constant sign sign(a_R) on that large coset. Consequently χ_R has that sign on {g(g-1)>0}. This includes the case g(g-1)≡0, for which the next coefficient equality is automatic.

Taking the R coefficient of the convolution for g(g-1), with the above normalization, gives
    Σ_S a_S a_{S△R} − b a_R = sign(a_R) K.
Therefore the absolute value of the convolution is K+b. Bound it by the convolution of magnitudes. Since R∈A, D and D+R are disjoint, D+R⊆A, and A+D=A. The magnitude convolution is exactly
    |A ∩ (A+R)| + 4|D|.
(The two odd/saturated cross terms each contribute 2|D|.) Cancelling 4|D| proves the **support-only bound**
    |A \\ (A+R)| ≤ b
for every odd-codegree R avoiding an active support. For k=4 the bound is 16. This is stronger than local linearity alone. For example, the relaxed surviving eight-vertex family in the preceding diagnostic has |A|=40, and for R={0} it has |A∩(A+R)|=12, violating the bound. No orientation search is needed.

## 3. Nine vertices, minimum degree six

Assume H has nine active vertices and all degrees ≥6. Total incidence is 56. The exclusion of degree seven implies that the degrees are one eight and eight sixes. Call the degree-eight vertex h, the others low vertices.

There is no nonempty saturated coefficient a_R=±2. Such R has size at most three, since each top coefficient has magnitude one or zero. Saturation would imply a_{e△R}=±a_e≠0 for every active e, and so |e△R|≤4. Also R must be contained in some active support (otherwise a_R=0). For |R|=1 every active support would contain it, impossible. For |R|=2 it must meet all fourteen supports, but its degree sum is at most 14; therefore its codegree is zero, contradicting containment in some support. For |R|=3 each active support must meet it in at least two vertices, requiring degree sum ≥28, impossible since the maximum is 20. Hence D={∅}. Parseval and g(g-1)≥0 imply |A|≥28.

### 3.1 Classification of odd-codegree pairs

Use the identification lemma of Section 1. For an odd pair u,v, write c,p,t as there. The quotient has eight coordinates and its top family uses at most six. At least one of the absent coordinates z is not the merged coordinate. Every original support containing z must either contain both u,v (one of c), or belong to one of the p cancelling pairs, for otherwise it contributes to a top support containing z. Hence 6≤d(z)≤c+2p. We have c odd, c+p≤6 (one endpoint is low), and t=14-c-2p∈{1,3,5,9}. These imply precisely the following possibilities:
    (c,p,t)=(1,4,5), (1,5,3), (3,3,5).
For t=5 the number of unchanged supports avoiding both endpoints must be 1 or 5.

If both endpoints are low, the number avoiding both is 14−6−6+c=2+c. Thus the first case (1,4,5) is impossible. In both remaining cases c+p=6, so **every support containing exactly one endpoint has its transposed partner in H**. In particular the transposition u↔v is an automorphism of H, and c=1 or 3.

If one endpoint is h, the number avoiding both is 14−8−6+c=c. Thus (3,3,5) is impossible. Every high-low odd pair has c=1.

### 3.2 The odd-pair graph is empty

Let J join pairs of odd codegree. Every J degree is even, because the sum of pair codegrees at v equals 3d(v), even.

If h has a neighbor u, then u has another neighbor v≠h, which is low. The low-low transposition automorphism u↔v also makes h adjacent to v. Both codegrees with h equal one. Among the six active supports avoiding h, u and v each occur five times, so at least four of these supports contain both; this contradicts c(u,v)≤3. Thus h is isolated.

Among low vertices, an adjacent pair's transposition is an automorphism of H and hence of J. Their neighbors outside the pair are identical. Therefore each connected component is complete (a path of length two can be shortened). Since every degree is even, any nontrivial component contains a triangle C={u,v,w} of lows. All three pair codegrees are equal to c∈{1,3}, by the transposition symmetries.

If c=1, w is contained in at least 6−1−1=4 supports avoiding u,v, whereas there are just 2+c=3 such supports, impossible.

If c=3, the five supports avoiding u,v are all four-subsets of a five-set, by the identification classification (all single-endpoint supports pair and cancel). The degree of w among them is 6−3−3+c(C)=c(C), so it is 0 or 4. Since c(C)≤3, it is zero. No support contains all of C. There are exactly nine supports containing two elements of C, three for each pair. They account for all eighteen incidences on C; no support contains exactly one. The remaining five avoid C and are the complete four-support family on a five-set Q. Symmetry under all permutations of C implies that the three supports for each pair have the same three possible outside two-sets. Thus for any z∈Q, its degree is 4+3r_z for an integer r_z≥0. Neither 6 nor 8 has that form. Contradiction. Hence J is empty.

### 3.3 Odd triples contradict the autocorrelation bound

All singleton and pair codegrees are now even. Let T be the odd-codegree triples, q=|T|. The odd spectrum A consists precisely of the fourteen active four-supports and these q triples. Since |A|≥28, q≥14.

For every active support e, its five-coordinate complement has the binary linear code of the affine marginal theorem. All nonzero words have weight three or four. There is at most one word of weight four: two distinct four-subsets of a five-set differ in a two-set, forbidden. Thus the even-weight subcode has at most two words. If odd words exist they form one coset of the even-weight subcode, and there are at most two of them. In particular at most two members of T avoid e. Double counting pairs (e,R) with e∩R=∅ gives
    Σ_{R∈T} #{e∈H:e∩R=∅} ≤ 28.

For any R∈T, let a_i count active supports meeting R in i vertices, 0≤i≤3. Inclusion-exclusion shows a_0 is odd: 14, the three vertex degrees, and the three pair codegrees are all even, while the triple codegree a_3 is odd. Hence a_0≥1, and the autocorrelation bound applies to R. Translation by a triple changes cardinality parity, so an odd-spectrum subset can be paired with another such subset only as a triple paired with a four-support meeting R in exactly two elements. It follows that
    14+q−16 ≤ |A∩(A+R)| ≤ 2a_2.
Since q≥14, a_2≥6. The sum of the three even pair codegrees within R equals a_2+3a_3, so a_2 is odd and actually ≥7. The sum d_R of its three vertex degrees equals a_1+2a_2+3a_3≤20, whereas a_0+a_1+a_2+a_3=14. Therefore
    a_0 = 14+a_2+2a_3−d_R ≥ 14+7+2−20 = 3.
Summing over q≥14 odd triples gives at least 42 disjoint pairs, contradicting the preceding bound 28. This completes the minimum-six nine-vertex exclusion. □

## 4. Scope and validation

The conclusion uses the previous exact degree-four/degree-five classification only to translate this new analytic exclusion into the stated complete special-family alternative. The new proof does not depend on any finite support search. Exact Lean 4.36.0-rc2 scalar checks (with `--error=hasSorry`) in [SmallSlice88.lean](../sims/SmallSlice88.lean) cover the degree count, pair options, high/low consequences, odd-triple count and final incidence contradiction. The previous algebraic saturation core is now preserved in [ParitySlice88.lean](../sims/ParitySlice88.lean). Only standard axioms are reported; the mathematical Fourier and support arguments remain prose proofs. The original verified count and numerical bounds remain unchanged. The next frontier is the global switching/majority constraints for the remaining 7–9 vertices, and the eight-vertex local nonspecial alternatives.

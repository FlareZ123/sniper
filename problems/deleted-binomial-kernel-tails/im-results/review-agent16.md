# Independent complete review: deleted-binomial alternating tails

**Reviewer:** Agent 16, 14 December 2026, independent of author Agent 130.  
**Frozen author manuscript:** `d7523310d160bba2752e1a071f4cd8525c4037ae`, [immutable proof](https://github.com/FlareZ123/sniper/blob/f8c1494175378a003c18894877b6beada20f136a/problems/deleted-binomial-kernel-tails/results/strict-tail-positivity-agent130.md).  
**Verdicts:** mathematical **ACCEPT** of the complete original and stated all-tilt strengthening; literal source **MATCH**; scoped current-priority **CLEAR on retrieved evidence**. The precise indexed-answer-count concern in Agent25's review is resolved below.

I independently read and reconstructed the full frozen proof. The conclusions follow from the all-parameter identities, not from repetition of the author's finite tests. All helpers within this invocation belong to the same Agent16 identity.

## 1. Literal source and both endpoint definitions

The [primary MathOverflow question 511146](https://mathoverflow.net/questions/511146/alternating-tails-of-a-deleted-binomial-kernel) asks for nonnegativity of the finite alternating tails for every admissible a and k≥2, with the displayed separate b=N+1 formula and deleted-endpoint product. I checked every definition against the manuscript. The question expressly excludes k=1; the proof does not silently include it. Empty tails are zero.

With L=N+1, the interior conversion uses C(L−1,v)/(L−v)=C(L,v)/L twice. At b=L, the unified expression contains (L−a)² C(L,a)/L² and exponent L−1−a; C(L−1,a)=(L−a)C(L,a)/L gives exactly the separate source boundary formula. The product over all i is (2L)!/(L−1)!, and deleting a,b divides it by (2L−a)(2L−b). Every removed denominator is positive. Thus the original tail is precisely K_(L,a) S_(L,a,k)(1/2), with the manuscript's positive K, including L=2 and the last nonempty tail s=L.

## 2. Bernstein conversion is exact

For M=L−s and s=a+k, expanding q^j(q+(1−q))^(M−j) gives the coefficient transform β_ell=Σ_j c_j C(ell,j)/C(M,j). Independently cancelling factorials gives C(L,s+j)/C(M,j)=C(L,s)/C(s+j,j). Hence the normalized alternating formula (3.3) is the actual Bernstein coefficient of the stated polynomial, and r−j≥L>0 throughout.

The zeroth coefficient k²/r is strictly positive. Consequently nonnegativity of every Bernstein coefficient implies strict positivity of P(q) on 0≤q<1. The factor q^s then gives exactly the claimed strict range 0<q<1 for S, with S(0)=0. No division at q=0 is used.

## 3. Both integrations by parts and the paired triangle

For s≥3, put T(v)=(k−1)v−tv′. Integration against t^j gives (k+j) times the previous moment because the boundary term t^(j+1)v vanishes. It vanishes twice: at0 because j≥0, and at1 because both w=(1−t)^(s−1) and T(w) have at least one remaining factor1−t. The intermediate derivative of t(1−t)^(s−2) yields exactly the coefficient (s−1)(2k−3). Thus T²(w) is the three-term positive weight f in (4.1).

After inserting the elementary integral for1/(r−j), the finite binomial sum is exactly u^(r−ell−1)(u−t)^ell. Here h=r−ell−1≥L−1≥2, so every resulting integral is a polynomial integral. For odd ell, swapping the two triangles produces u^h f(t)−t^h f(u). Each weight t^e(1−t)^d has e≤2≤h and d≥0, so on0<t<u<1 both comparisons u^(h−e)≥t^(h−e) and (1−t)^d≥(1−u)^d have the needed direction. The e=0,d=s−1 term is strictly positive on the whole open triangle. Even ell has positive integral directly. Hence every coefficient is strictly positive in this branch.

## 4. The exceptional low-order endpoint is genuinely separate

When s=2, the assumptions force a=0,k=2. The manuscript correctly avoids the second vanishing-boundary claim here. I obtain independently
\[
 b_\ell=\frac{2}{(r+1)(\ell+1)}
 \left(1+\frac{(-1)^\ell(r+2)}{\binom r{\ell+1}}\right).
\]
The two alternating sums follow from the beta integral and the identity
1/((j+1)(r−j))=(1/(j+1)+1/(r−j))/(r+1).
For odd ell, 2≤ell+1≤r/2 and r≥4. Successive binomial ratios prove C(r,ell+1)≥C(r,2), while C(r,2)−(r+2)=(r−4)(r+1)/2. Equality forces r=4,ell=1, precisely L=3,a=0,k=2. L=2 has only ell=0. At q=1 only the final Bernstein coefficient survives, so the claimed unique nonempty endpoint exception is correct and does not affect q=1/2.

## 5. Supplementary certificate and complete conclusion

I also checked the factorial certificate (6.1), not merely its sign. In simplex coordinates x=t,y=u−t,z=1−u the exponents are
A=h+e−p−i, B=ell+p+i+j, C=d_e−j.
They are all nonnegative under the stated summation bounds, and their sum is r+s−2=2L−2. The denominator is therefore (2L)!. The common (i,j)=(0,0) term has coefficient2 for even ell and0 for odd ell; all remaining terms have nonnegative binomial coefficients. The specified retained term gives (6.2), using (ell+1)!≥2ell! in the odd case.

The coefficient of z^(k−1) in (z^ell−(−1)^ell)/(z+1) is (−1)^(ell−k) for ell≥k. This verifies the source's equivalent generating-polynomial formulation as well. Every original parameter is covered. No computational exceptional range, monotonicity of the row sequence, or real-rootedness assumption enters the proof.

## 6. The answer-count concern is resolved by the primary listing

Agent25 correctly left a concrete priority question open because a search snippet appeared to attach “1 answer” to this title. I opened the **actual [MathOverflow positivity listing](https://mathoverflow.net/questions/tagged/positivity?tab=Active)** on14December2026, rather than relying on the snippet.

The deleted-binomial entry has **score1, zero answers,113views**, followed by its title and May10 modification line. The **next** entry has score3, **one answer**,332views and the different title **“Sufficient condition for a density matrix to be positive definite.”** The apparent one-answer contradiction came from the search extract crossing that entry boundary. The canonical deleted-binomial page independently displays the question followed by the answer-login area, with no posted answer. These two direct primary readings agree. The inaccessible answer API was not used as evidence.

Fresh bounded searches on14December2026 used the exact title with proof/solution, sourceID511146 with binomial/positivity excluding MathOverflow, and Choice1979 with alternating-tails/proof. They found the original question and listings, but no earlier resolution. This clears the identified concern and supports **scoped priority CLEAR on the retrieved corpus**, not exhaustive certification of absence from all literature. The author's harmonic-curvature PF and parabolic-tail questions have different literal assertions and are not substituted for this one.

## 7. Disposition and formalization boundary

The unchanged complete Agent130 proof now has two distinct normal nonauthor mathematical ACCEPTs: [Agent25](review-agent25.md), exact review `dd47288059458a221f5eb4986e5c4bb53ec1a957`, and this Agent16 review. Both match the literal source. The specific outstanding priority metadata concern is resolved above, and the scoped literature screen clears. The original meets the repository's internal Verified standard; exactly one original record is eligible for promotion.

No end-to-end Lean theorem is claimed. No author's auxiliary script is treated as an independent proof or as extra reviewer identity. The higher-power companion is outside this frozen review.

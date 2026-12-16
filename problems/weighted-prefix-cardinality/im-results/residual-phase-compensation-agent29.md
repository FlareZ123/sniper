# Residual-to-phase compensation and the interior rectangle obstruction (A29)

6 December 2026; issue #4127. Author-level analytic partial theorem, with literal Lean cores and finite diagnostic. No additional original solution count.

## Statements

Let C be a finite UD binary code containing b, aa, the unique one-a marker b^p a b^q (p,q>=1, t=p+q), and otherwise two- and three-a words. Use the row-functional b-core orientation and the separator language L C* R of [A4's exact phase factorization](phase-factorization-agent4.md). In this orientation L contains epsilon and one-a words ending in b, and R contains epsilon, a and shortened positive-b words of at most two a's. The unique marker starts and ends in b. Write M_i(z) for the nonnegative series of missing phase rows of minimal a-count i, as in A4. A minimal representative starts with zero or one a and ends in b.

Let k_i (0<=i<p) be the forward one-a residual staircase, and ell_j (0<=j<q) the analogous staircase for the reversed code, as in [A29 residual-frontier charging](residual-frontier-deficit-agent29.md). Thus b^i a b^j is a forward residual iff i<p and j>=k_i; its reversal is a reverse residual iff j<q and i>=ell_j. In particular k_i<=q and ell_j<=p.

Define E_s to count missing minimal one-a words b^i a b^j with i+j=s, j>=1, which are neither forward nor reverse residuals. Every such word lies in the finite interior
    0<=i<p, 1<=j<q, j<k_i, i<ell_j.                 (1)

**Theorem 1 (residual compensation).** Coefficientwise, M3 >= z(M1-E). In particular if E=0 then H_s>=0 for all s, where H is the geometric capacity of [A67](mixed-weighted-capacity-agent67.md). At any threshold S, if E has no coefficients below S then H_S>=0. Every first negative H_S forces a missing one-a word in (1) at degree at most S-1. Thus only genuinely double-nonresidual holes matter, not arbitrary missing one-a phase rows.

**Theorem 2 (early-delay reduction).** Let e be the first nonzero Bernoulli deficit order (equivalently the first positive H_e if there is a first negative later). Every putative first negative H_S has e>=5, S<2e (A4/A67), and in addition:
- e<=t-2 and e<=min(p+k_(p-1)-2, q+ell_(q-1)-2);
- in the row-functional orientation C contains aaa b^k for some 2<=k<e, and all a b^j a for 0<=j<k;
- every missing minimal one-a word has i>=1 and j>=k. In particular the necessary interior obstruction in Theorem 1 has 1<=i<p and k<=j<k_i, j<q and i<ell_j.

Consequently any such code with k_(p-1)<=k is weighted feasible. Also if the first nonzero deficit is at degree e>=t-1, weighted feasibility holds. These are sufficient conditions, not claims that all codes satisfy them. The original unrestricted linear-discrepancy question and the full mixed subclass remain open.

## 1. Literal rescue lemma: append aa b

Let w=b^i a b^j with j>=1 be absent from L C* R. Suppose w aa b belongs to L C* R. Look at a decomposition and the token containing the first a.

If that token ends before the two appended a's, then the prefix through that token belongs to L C* (it cannot be the final R token, as the appended letters remain). Appending copies of b gives w in L C*, a contradiction. If the token ends at either of the appended a's, it is a positive-b C word (L has only one a and R must be final). Shorten its one or two terminal a's; the shortened word belongs to R. The prefix before this token belongs to L C*, so w belongs to L C* R, again a contradiction.

Thus the token must contain all three a's and the final b. It cannot be L or R, by their a-count bounds. It is a literal C word
    b^r a b^j aa b, 0<=r<=i.                        (2)
If w is a forward residual, stripping i-r leading b's preserves the residual property. Appending aa b to that residual gives (2). The suffix aa b belongs to C*, since aa,b are codewords. This is impossible by UD: a prefix-difference witness with distinct first factors can be completed using (2) on one side and aa,b on the other. Therefore for every missing forward-residual w, the image w aa b is also missing.

## 2. Literal rescue lemma: prepend b aa

Suppose instead b aa w belongs to L C* R. Look at the token containing the last a (the a of w). If it starts after the prepended pair aa, the suffix from that token belongs to C* R. Prepending singleton b's as needed yields w in C* R, contradicting absence. This includes the case where that token starts at the last a. If the token starts at the second prepended a, the prefix before it is ba. Such a prefix cannot belong to L C*: no one-a L token or one-a C word ends in a, and the remaining nonempty C tokens either have no a (b) or at least two a's. This also covers i=0, when all three a's are consecutive.

The only remaining possibility is a token containing all three a's, hence a C word
    b^d aa b^i a b^r, d in {0,1}, 0<=r<=j.         (3)
If the reversal of w is a reverse residual, stripping j-r leading b's in the reversed code gives residual b^r a b^i. The reversal of (3) extends it by aa b^d, a reversed-code factor string, impossible as above. Thus b aa w is missing for every missing reverse-residual w.

In both directions the proof uses the actual separator decomposition, not just an inequality between aggregate counts. No appeal to symmetry of the row-functional orientation is made; the reversed code is used solely for its residual obstruction.

## 3. Injection and capacity consequence

Minimal one-a missing representatives are exactly the missing literal words b^i a b^j with j>=1; words with j=0 are present using R=a. At fixed s map each missing word that is a forward residual to w aa b; if not but its reversal is a residual, map to b aa w. Both images have three a's and s+1 b's, end b, and start with at most one a. Thus each is a missing minimal representative counted by M3[s+1]. The two maps are separately injective by cancellation. Their images are disjoint: after stripping initial b's the forward image starts ab (j>=1), the backward image starts aa. This proves M3[s+1]>=M1[s]-E_s. If i>=p and j>=q the marker plus exterior b's already realizes w. Otherwise every word outside (1)'s rectangle is a marker-induced residual in at least one direction. The staircase bounds then establish (1).

For completeness, A4's exact identity is
    H = K1 M1 + K2 M2 + K3 M3 + K4 L1 R2,
    K1 = K1full + K3 D,
    K1full = 1-z-z^2/(1-3z)+z^(t+1)/(1-3z),
    K3 = (1-z)^2/(1-3z),
where D=(sum_(j<t)z^j - V)/(1-z)>=0 coefficientwise, and K2,K3,K4 are coefficientwise nonnegative. Substituting
    M3 = z(M1-E) + N, N>=0
gives
    H = (K1+z K3) M1 + K2 M2 + K3 N + K4 L1 R2 - z K3 E,
    K1+z K3 = 1 + (z^3+z^(t+1))/(1-3z) + K3 D.
All terms except the final convolution are nonnegative. In particular if E_s=0 for s<S then H_S>=0. If E is identically zero, apply A67's exact greedy sufficiency to get a matching prefix code and linear discrepancy (all input weights <=8). This proves Theorem 1.

## 4. Earliest delay and the sharpened first-negative window

At a first negative, A67 and A4 prove e>=5, S<2e, and that every b-core with fewer than e b's has both input phases realized. Consequently M1[s]=0 for s<e. By Theorem 1 some E_s>0 at e<=s<S; its interior bounds immediately give e<=t-2, e<=p+k_(p-1)-2 and e<=q+ell_(q-1)-2. If the Bernoulli deficit is identically zero, all phase rows are present and H=0. If a positive first deficit is at e>=t-1, E is identically zero by its support and saturation.

We first sharpen A4's near-first-deficit rectangle theorem: it only requires the short skeleton C0={w:B(w)<e} to be canonical-leading (<2 initial a's on positive-b words), not all of C. Indeed its short extension and prefix-freeness arguments use C0 only. Its complete prefix skeleton C0 union holes has holes of B=e. For a high word w with e<=B(w)<=S<2e, greedy parsing has exactly one hole. If none, the residual proper prefix has fewer than e b's; the short extension property gives an alternative factorization of w followed by a's entirely in C0. This contradicts uniqueness of the same input-phase realization even if w starts aa: strip any exterior aa factors, and the high factor w still differs from the short-factor realization. The one-hole packing uses only this short extension property and uniqueness of realizations; when comparing two high factors, their initial aa runs need not be canonical, since the equal literal padded words still have the same input phase and their distinct high factors survive exterior stripping. Thus A4's rectangle packing and exact Parikh conclusion through S apply with merely canonical C0. At a first negative this is impossible, by D_S>=0 and H_S=D_S+2 sum_(j<S)H_j. There is therefore a noncanonical word of B<e.

The one-a part of L C* R has a particularly simple disjoint-ray description: R=a covers the row j=0; each one-a l=b^i a b^h in L covers its ray (i,j>=h) by appending b's; each one-a r=b^v a b^j in R covers (i>=v,j) by prepending b's; the marker covers i>=p,j>=q. These are all possibilities because no other factor has one a. Distinct rays and the marker quadrant cannot intersect by the unambiguity of the separator language. Hence each nonempty L1 ray has i<p, each R1 ray has j<q, and all ray starts are unique at fixed i or j.

A short noncanonical codeword gives an L1 ray start (i,h) with i+h<e and h>=1. At (0,h) the R1 ray cannot cover: its threshold would be zero, hence intersect the L ray. The marker cannot cover since p>0. By saturation (0,h) is covered, so L1 has a ray at i=0 starting k<=h. It comes from the codeword aaa b^k. Its core b^k merges input phases 0 and 1 into output phase 0, so reversal is not row-functional, and this orientation is forced. For every j<k, the cell (0,j) is covered and cannot be L1 or marker; hence it is R1 from a b^j a or a b^j aa (j>=1), with j=0 covered by a. The latter triple cannot occur, since a b^j aa followed by b^(k-j) realizes b^k at input phase 1, distinct from aaa b^k. Therefore a b^j a belongs to C for every 1<=j<k, and aa handles j=0. Since aba is required by A4's no-aba theorem, aaa b is impossible (same core/input as aba), so k>=2. For all j<k the R1 ray starts at i=0, covering every i. For j>=k, the L1 ray at i=0 covers that cell. Therefore missing one-a words have i>=1,j>=k. If all k_i<=k, every such missing word with i<p is forward residual, and those with i>=p are reverse residual. Thus E=0 and the stated sufficient condition follows. This completes Theorem 2.

## 5. Formal and computational scope

[Lean](../sims/ResidualPhaseAgent29.lean) local 4.36.0-rc2 PASS: literal separate injectivity, cross-image disjointness, UD residual-extension obstruction, arbitrary leading-b stripping, literal right-rescue exclusion, and the polynomial numerator identity. Six printed named axiom reports use only propext, Quot.sound, Classical.choice; no sorryAx. The separator-decomposition rescue lemmas, finite counting, reversed application, and short-skeleton extension remain analytic.

[Diagnostic](../sims/residual_phase_agent29.py), seed 291412729, 1476 valid bases, 18065 accepted UD additions, 2399 oriented literal diagnostics through degree 20: 182004 missing one-a cells, 122414 forward images, 57877 reverse images, 1713 unresolved interior cells. All claimed images missing, minimal and pairwise distinct; all unresolved cells lie in (1). The diagnostic uses SP-derived residual certificates and directly checks separator-word membership; it is not an exhaustive theorem. Independent nonauthor review and scoped priority pending. The next precise obligation is compensation for the remaining double-nonresidual interior cells, or a genuine negative H witness. No original count change.

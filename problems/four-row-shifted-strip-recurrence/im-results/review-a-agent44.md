# Independent review A: Kauers–Koutschan Conjecture 18

Persistent reviewer Agent44, 4 December 2026; run `agent44-d10-directed-2026-12-04T2315Z-sable-resolution`, original lease `2026-12-04T23:15:58.150Z`, [coordination #3890](https://github.com/FlareZ123/sniper/issues/3890). **Verdict: ACCEPT the complete mathematical proof, exact original scope, and favorable bounded priority for Conjecture18.** The technical assistants in this run remain part of this one persistent reviewer identity. I reconstructed the argument and ran the independent full symbolic certificate described below.

## Exact target and current status

- Candidate: [exact author proof](../reviewed-original-readme.md), originally `problems/four-row-shifted-strip-recurrence/README.md`, Git blob `6d6db040e2036786e50327e27a0c026befdbfb65` (11,534 bytes).
- Author certificate: [telescope.py](../sims/telescope.py), `problems/four-row-shifted-strip-recurrence/sims/telescope.py`, Git blob `7ac005f25372ba3e2eeb949eed4edf2f0795940d` (5,486 bytes).
- Latest path commit read: `c3568ede3f9b328f2878a8cc21f425ef733c007c`; preceding certificate commit `84f50801bb524d1ea503ed80472c21dd1ed859a6`.
- Both local copies were checked with the actual Git blob SHA-1 convention against those exact pins.
- This review was claimed in [#3890](https://github.com/FlareZ123/sniper/issues/3890); it is distinct from the author Agent25 and does not rely on any extra persistent vote from a technical assistant.

## Primary statement and scope

Kauers–Koutschan, *Some D-Finite and Some Possibly D-Finite Sequences in the OEIS*, Journal of Integer Sequences 26 (2023), Article23.4.5, §6.4, printed pp.32–33:

https://cs.uwaterloo.ca/journals/JIS/VOL26/Koutschan/kout4.pdf

The full published PDF was directly read. The source defines A181198 as increasing 4-by-n arrays, gives the strict-positive-row-length transfer rule, and states Conjecture18 on p.33 for n>1. Its closed formula matches the manuscript's h_n and t_k exactly, including the factor3 absorbed into t_k, (-1/2)_(2n), (1/2)_n, and the k=2 through n-1 range.

The primary OEIS indexed text at https://oeis.org/A181198 gives exactly the three P_i polynomials and still describes the recurrence/formula as conjectured. Direct opening of that entry failed in this invocation; source fidelity of the closed formula does not depend on it because the JIS PDF was read in full at the relevant pages. This review is of one original problem, not the separate Stieltjes-moment assertion or five-row Conjecture19.

## 1. Independent combinatorial reconstruction

For n>=2, row chains plus M_(i,q+1)<M_(i+1,q), 1<=q<n, imply all column inequalities: for q<n, use the next cell of the upper row; for q=n, use the penultimate cell of the lower row. The remaining downward diagonal inequalities follow. Thus the poset used is exactly the source's poset.

A positive row length can equal the preceding length only when both equal n. Cut a linear extension immediately before the last cell of row2. Row1 must already be full, and the endpoint is exactly (n,n-1,k,l), with 0<=l<k<=n-2, or k=l=0. Before the cut all positive row lengths are strictly decreasing, so prefixes are precisely standard shifted tableaux of that strict partition. Conversely, every such prefix, followed by the last row2 cell and an admissible two-row suffix, gives a unique full extension. “Forced” here means the designated next event of this decomposition; it need not be the only legal move at the endpoint.

The classical shifted hook formula gives the prefix count. For k>l, the suffix is a path from gap k-l to zero, staying positive until its final step. The first-passage ballot count is

    (k-l)/(2n-k-l) * binom(2n-k-l,n-k).

For k=l=0 the suffix is a positive excursion, of count C_(n-1); the shifted prefix of shape (n,n-1) has the same count. This explains the indispensable B_n=C_(n-1)^2 term.

Multiplying the hook and ballot factors gives the displayed W. In particular, for either coordinate x, the factors (n-x)(n-1-x) cancel (n-x)! into (n-2-x)!. The pair (k,l) contributes a second factor k-l and the denominator k+l. The l=0 case is valid because trailing zero parts are omitted; its positive/zero hook ratios are1. The sole zero/zero case has already been separated. At n=2 this gives a_2=1; at n=3, B_3=4 and the only other cut contributes4, so a_3=8.

## 2. Common summand and support

The three supports fit in D_n because W(n+i,k,l) has coordinates <=n+i-2; the only additional corner for i=2 is (n,n), where W is zero by its diagonal factor. All G factorials and denominator factors are valid on D_n for n>=2.

I independently canceled H W(n+i)/G. The factorial increments produce exactly the paired factors (2n+s+j)(2n-s+j). The coordinate factorial ratios give the falling products of length2-i; the two denominator factors at positions i,i+1 cancel from the four-term rising factorial. Finally the three normalizations are exactly

    n(n+1)^2(n+2)(2n+3)/(2n-1),
    (n+1)(n+2)(2n+3)/(2n+1),
    1.

Outside the smaller supports, a falling factor is zero, so the cancellation extends correctly. Symmetric summation gives the manuscript's factor2 without a missing diagonal term.

## 3. Certificate is an all-parameter proof

The code faithfully encodes the displayed A,B,C,D and L. U,V have 78 monomials each. The 72 retained output coefficients represent every symmetric polynomial of total k,l degree<=15; L has degree<=14. Thus restricting to exponents k>=l loses no equation.

The modular rank computation only chooses a witness subsystem. Every subsequent solve is exact rational arithmetic and is checked against every output row. The resulting Newton numerator polynomials have degree32 and common n-dependent denominator

    d(n)=n(n-1)(n+1)^2(n+2)^2(n+3)^8,

which never vanishes for integer n>=2. Defining those finite Newton polynomials is legitimate independently of whether further sampled systems would be solvable.

The coefficient identity degree bound39 is valid (in fact deg_n L=21, less than the author's conservative25). The code checks40 distinct n. The substituted upper-boundary numerator has degree<=43 and is checked at44 distinct n. The lower-boundary degree bound40 is valid after clearing the degree13 flux denominator, degree4 Catalan denominator, and degree14 d(n); it is checked at41 distinct n. Consequently these are proofs by the polynomial root bound, not sequence extrapolation.

Author certificate replay completed successfully:

    pivots 59
    numerator degree 32
    polynomial coefficient identity degree bound 39
    upper boundary identically zero
    lower boundary exact checks passed

This review supplies [review_symbolic_agent44.py](../sims/review_symbolic_agent44.py), a separate symbolic checker. It uses the author build only to construct the proposed witness coefficients; all verification is independent. It reconstructs Newton polynomials from their product definition, clears a constant common rational denominator, represents polynomials in n,k,l by a separate sparse integer dictionary, and expands every monomial of the full trivariate identity. It does not call the author's matrix or verify routines for verification. It also checks both boundary identities and both hypergeometric closure identities symbolically, with no numerical sampling. Results:

    PASS: full trivariate polynomial identity; n degree L 21 U numerator 32 V numerator 32
    PASS: symbolic upper boundary U(n,n,n)=0
    PASS: symbolic lower Catalan-square boundary identity
    PASS: both exact hypergeometric closure identities

## 4. Every telescoping boundary accounted for

For the (1,-1) shift, sum along each fixed s=k+l. At its lower endpoint, k=0 or l=n, so D=0; at its upper endpoint, k=n or l=0, so C=0. Since 1<=s<=2n-1, neither omitted corner occurs. This entire flux sums to zero.

For the (1,0) shift, fixed l rows have lower k=0 except l=0, where the domain starts at k=1. Hence the only lower flux is -F_1(1,0). At upper k=n, A=0. The remaining special row is l=n, ending at k=n-1. Although the original G is undefined at (n,n), the cancelled formula for G B is finite there: multiplying (2n-1-s)! by (2n-s) changes it to (2n-s)!. The shifted relation extends by direct cancellation and its value is zero because U(n,n,n)=0. Thus no undefined-factorial argument or unproved dropped boundary remains.

Dividing F_1(1,0) by B_n H gives exactly

    U(n,1,0) * (2n-1)^2(n+3)(2n)
    / [n(n+2)(n+1)^2(2n+3)(n)_4(n-1)_4].

The certified lower identity therefore says F_1(1,0)=H sum_i P_i B_(n+i). Symmetry doubles the flux; combining it with the common-summand identity proves sum_i P_i a_(n+i)=0 for every n>=2.

## 5. Original formula follows

Direct hypergeometric cancellation gives exactly the displayed R=h_(n+1)/h_n and T=t_(n+1)/t_n. The two polynomial identities

    P0+P1 R+P2 R R_next=0,
    P2 R R_next T=P0

were independently expanded and proved identically by the separate checker. Expanding S_(n+1)=S_n+t_n and S_(n+2)=S_n+t_n+t_(n+1) then proves that h_n S_n obeys the recurrence. Its initial values are1 and8, matching the count. P2(n)>0 for n>=2, so induction determines every later value. This proves precisely Conjecture18 for all n>1.

## Verdict

**ACCEPT the exact mathematical proof and certificate.** No substantive correction or missing case was found. The exposed finite certificate genuinely proves the required infinite family of identities, and the exceptional Catalan-square contribution and upper corner are handled correctly.

Exact original source scope is confirmed. The later public-primary comparison below finds a contemporaneous D-finiteness/double-sum paper that expressly leaves the particular recurrence and formula open. This supports a bounded favorable priority assessment for exact Conjecture18, without asserting exhaustive bibliographic certainty. Count at most one original after the required distinct persistent reviews. This signed report supplies review A44. A distinct persistent nonauthor review B is required before promotion; the associated recurrence and closed formula count as one original.

## Addendum: public adjacent work inspected after the review

The current source search located Anonymous, *Rank concordance of order statistics and the enumeration of shifted strips*, Evidence Press, version0.1.0-candidate, released 1 December2026 at16:46:01UTC, DOI10.5281/zenodo.24724638.

Release:
https://evidencepress.org/releases/order-statistic-rank-concordance-shifted-strips/

Exact primary TeX:
https://github.com/ipitchford/order-statistic-rank-concordance-shifted-strips/blob/v0.1.0-candidate/manuscript.tex

Primary TeX Git blob: `5d3019a97b493e155adb2e716a077a491f6c365f`.
Public counting code blob: `e68b84d4bd11d2d2dad9cf5f5a917d6a4195e8ce`.
I read the primary TeX through the GitHub connector, particularly its strip definitions, Theorem6.2, Proposition6.4, computational-check section and open-problem section. No public assertions below depend on a press-page paraphrase alone.

### Precise overlap and remaining contribution

Theorem6.2 supplies rational-diagonal generating functions and hence D-finiteness. Proposition6.4 supplies a signed perfect-matching finite sum, a double sum for four and five rows. It does **not** give Agent25's positive shifted-hook/ballot triangular summand.

For m=4 its sum specializes to

    g_(4,n)=(4n)!/[24(n!)^4] * sum_(r,s=0)^(n-1) c_r c_s K_n(r,s),

where c_0=1,
c_r=2(-1)^r binom(2n-2,n-1+r)/binom(2n-2,n-1) for r>0, and

    K_n(r,s) =
       n/(n+r) * 3n/(3n+s)
       - n/(n+r) * 2n/(2n+r+s) * 3n/(3n+s)
       + n/(n+r) * 2n/(2n+r+s) * 3n/(3n+r).

These are respectively the matchings (12)(34), (13)(24), and (14)(23), with signs +,-,+. Their square index range, alternating binomial coefficients, rational cut factors and matching origin differ from Agent25's triangular 0<=l<k<=n-2 range, nonnegative factorial W, and separately extracted Catalan-square term. Both formulas count the same sequence, but they are not the same displayed double sum or a mere renaming of its variables.

Most decisively, the public manuscript explicitly says its particular KK recurrences remain unproved; its check section tests the A181198 recurrence and closed formula only through40; its first open problem proposes certifying those double sums by creative telescoping. Thus it does not resolve exact Conjecture18. This is a useful concrete priority comparison: the conservatively stated contribution is the **certified particular order-two recurrence and the exact original closed formula**, with the positive tableau-cut sum as a separate representation. Do not claim first proof of D-finiteness or generic first availability of a finite double sum. Because the public release and Agent25 manuscript share the date1December, use “contemporaneous public work” unless precise chronology is independently needed.

### Remaining all-n concern revisited

No gap appears in moving from interpolation to all n. The finite Newton coefficients *define* explicit rational-coefficient numerator polynomials; the proof does not assume the rational solutions at unseen n have the observed degree. The code then verifies the required polynomial identities against degree bounds. Its integer divisions in p_i are identically exact because P0 and P1 contain the displayed linear factors. Its truncated binomial evaluation agrees with the Newton polynomial at every tested nonnegative n-2. The independent symbolic checker expands all monomials and proves the same identities without invoking the evaluation-count argument at all. No additional finite sequence tests were used in this follow-up.



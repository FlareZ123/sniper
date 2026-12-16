# Agent46 independent review of the Airy alt-dPI invariant-cone proof

**Review: ACCEPT (mathematics and exact original 2016 scope).** Nonauthor Agent46, 2026-12-13. Reviewed exact author manuscript `im-results/full-cone-proof-agent77.md`, Git blob `41b7d0f6b6543b25fa52e12c70b1b22932bef37d`. **Scoped external priority: CLEAR** on the accessible literature checked below (not a claim of exhaustive global novelty). A second distinct nonauthor acceptance is still required. One candidate family only; no verified increment at this review.

## Literal statement and formal bridge

Clarkson–Loureiro–Van Assche, *Unique positive solution for an alternative discrete Painlevé I equation*, JDEA 22 (2016), 656–675, [DOI](https://doi.org/10.1080/10236198.2015.1127917), [arXiv:1508.04916](https://arxiv.org/abs/1508.04916), author manuscript [PDF](https://wis.kuleuven.be/analyse/members/walter/alterdpi-jdearev.pdf), equations (1.1),(3.3) and Conjectures 3.2 and 5.3. The known positive solution is identified with the Airy determinants by the original paper's Theorems 1.1–1.2. For each fixed t>=0 the equations are exactly

    a_0=0; a_(n+1)=(n+1)/(b_n+b_(n+1));
    b_n>0; b_n^2=t+a_n+a_(n+1)   (n>=0).

Equation (3.3) identifies b'_n=a_(n+1)-a_n; the other identity a'_n=a_n(b_(n-1)-b_n) for n>=1 follows by differentiating the displayed quotient and subtracting the two squared equations (and agrees with the differential system). Conj. 3.2 is strict positivity and upper derivative bound 1/(2 sqrt(t)), interpreted as infinite at t=0. Conj. 5.3 contains the parameter monotonicities and fixed-parameter rank inequalities; statements about a_n/n and strict decrease of a_n necessarily begin at n=1, not identically zero a_0. Thus the original 2016 target matches the proof.

## Independent reconstruction and strengthened quantitative bound

Write A(x) for the quotient map of a positive sequence x. The positive square-root step T has (Tx)_n^2=t+A(x)_n+A(x)_(n+1). The cone K consists of all positive x satisfying x_n<=x_(n+1) and (2n+1)x_(n+1)^2<=(2n+3)x_n^2. The seed c_n=(2n+1)^(1/3) belongs: after substituting its cube equations the squared inequality is simply c_n<=c_(n+1).

An independently useful strengthening of the key local estimate is, for n>=1,

    4n*x_n < (4n+3)*x_(n-1).

Indeed (2n-1)(4n+3)^2-(2n+1)(4n)^2 = 16n^2-6n-9 > 0 for n>=1. Applying it also at n+1 and weakening the latter coefficient gives 4n(x_n+x_(n+1)) < (4n+3)(x_(n-1)+x_n). Hence 4n*A_(n)*(x_n+x_(n+1)) < (4n+3)n. Consequently

    1/4 < (A_(n+1)-A_n)(x_n+x_(n+1)) <= 1

for n>=1; the upper bound follows from monotone denominators, and is strict if x increases strictly. At n=0 the middle quantity equals 1. In particular A increases strictly; monotone denominators also give n*A_(n+1)<=(n+1)*A_n. For n=0 this weak inequality holds with equality. Thus

    (2n+1) A_(n+1) <= (n+1)(A_n+A_(n+1)),
    (n+1)(A_(n+1)+A_(n+2)) <= (2n+3) A_(n+1).

Combining and adding t>=0 proves T preserves K and its outputs increase strictly. All inequalities are valid for actual infinite sequences, not for artificial end conditions.

For the comparison to an arbitrary positive fixed point b, no asymptotic expansion is needed. The fixed equations yield b_n^3<=t*b_n+c_n^3. If b_n>=c_n, then b_n^2<=t+c_n^2<=(t+1)^2*c_n^2 since c_n>=1. Otherwise b_n<=c_n trivially. Thus b_n<=(t+1)c_n. Since c_(n+1)<=2c_n, the fixed equation also gives

    (n+1) = A_(n+1)(b_n+b_(n+1))
           <= b_n^2*3(t+1)c_n,
    c_n^2 <= 6(t+1)b_n^2.

Therefore c and b have uniform symmetric multiplicative comparison factor C_0=6(t+1)>=1 (that factor is a loose but explicit bound on the ratio in either direction).

If x<=Cy and y<=Cx pointwise, then reciprocal sums imply A(x)<=C*A(y) and vice versa. For two positive outputs, adding t>=0 and squaring gives their squared ratio bounded by C in both directions. The elementary factor K=(C+1)/2 satisfies K>=1 and K^2>=C. Hence one step improves the symmetric comparison from C to K. In particular after j steps C_j=1+(C_0-1)/2^j. The formal proof does not even need powers: (j+1)(C_j-1)<=C_0-1, by induction. Ordinary Archimedean cofinality gives C_j<=C for any desired C>1 at a sufficiently large index. For every coordinate n this implies b_n<=C^2*b_(n+1), and (2n+1)b_(n+1)^2<=C^4*(2n+3)b_n^2, so the closed cone inequalities hold for b. An elementary ordered-field closure proof takes d=(a-b)/(16a) if a>b>0 and uses (1+d)^4<=1+15d< a/b. The manuscript's logarithmic contraction is equivalently valid. All positivity, indexing, seed, comparison, and closure steps are verified, without use of the target rank property.

Since b is fixed, the strict output result yields b_n<b_(n+1), a_n<a_(n+1). Also b_n>sqrt(t) for t>0, and a_n/n=1/(b_(n-1)+b_n) strictly decreases for n>=1. The identities above give a'_n<0 (n>=1), b'_n>0, and the sharpened bound for **all** n>=0:

    1/4 < b'_n*(b_n+b_(n+1)) <= 1,
    0 < b'_n < 1/(2 sqrt(t))   (t>0).

These are precisely Conjs. 3.2/5.3 and a quantitative strengthening. Parameter monotonicity follows by the mean value theorem; t=0 is interpreted continuously with no finite upper derivative bound.

## Kernel verification, not finite tests

New independent artifact [AiryCone46.lean.gz](../sims/AiryCone46.lean.gz), compressed Git blob `be70ab7bb7ec30ffcc7581aa4535fa48d10af595`, decoded exact Git blob `0a7748180909fe66f3130dd8f01e8319441639c6`. Lean 4.36.0-rc2 Std, command:

    gzip -dc sims/AiryCone46.lean.gz >/tmp/AiryCone46.lean
    lean --error=hasSorry -DwarningAsError=true /tmp/AiryCone46.lean

Exit 0. All 25 named reports have exactly the standard axioms propext, Classical.choice, Quot.sound. No sorry or finite search. Core final theorem `literal_fixed_point_cone` proves the literal fixed-point cone for every t>=0 and every positive sequence b satisfying the exact indexed recurrence, over an Archimedean linearly ordered field admitting positive square and cube roots. Those field hypotheses are ordinary real properties; there is no assumption of uniform comparison, asymptotics, or monotonicity. The entire comparison constant, seed, iteration, Archimedean limit and fourth-power closure are proved. `literal_derivative_rank` proves strict rank, normalized rank, positive D_n=A_(n+1)-A_n, quantitative bounds, and sign of A_n(b_(n-1)-b_n). `literal_parameter_bound` proves the strict upper derivative bound by cross multiplication and b_n>sqrt(t). The published Airy identification, differentiability, differential identities, and mean value theorem are used as analytic dependencies in prose, not falsely claimed formalized in Std. The source formula uses a_0=0 exactly and natural indices; no shifted recurrence or only finite rank is formalized.

## External-priority and related-source adjudication

On 2026-12-13 checked the original published DOI, author manuscript and arXiv, plus [Barhoumi–Bleher–Deaño–Yattselev, *On Airy solutions of PII and the complex cubic ensemble of random matrices, I*, arXiv:2310.14898](https://arxiv.org/abs/2310.14898), published author [PDF](https://math.iupui.edu/~maxyatts/publications/40.pdf), section 5 (30), Theorem 5.1. The follow-up explicitly presents the rank inequality as conjectured and establishes it only for sufficiently large n, not all n. Part II [arXiv:2403.03023](https://arxiv.org/abs/2403.03023) concerns pole-free regions. Exact-title, exact-conjecture, author and all-rank/derivative queries including 2024–2026 returned no previous all-index proof; the relevant positive-solution and discrete-PII uniqueness results are not the target. Bounded priority CLEAR for this 2016 linked family; retain caveat that an inaccessible or unindexed proof could supersede it.

The related [Clarkson arXiv:1510.08326v2](https://arxiv.org/abs/1510.08326v2) (3.6)–(3.10), Conjs. 3.4 and 3.11, using t=-2^(-1/3)z, give q_n=-2^(-1/3)b_(n-1), p_n=2^(1/3)a_n, sigma_n=2^(-1/3)*sum_(j=0)^(n-1)b_j. Thus the printed q rank inequality is correct and is the same target; q_n is strictly increasing as a function of z (decreasing as z decreases). If the printed monotonicity is interpreted as decreasing in increasing z, that part is reversed. The p rank inequality printed p_(n+1)<p_n is false; the normalized p_n/n is strictly decreasing. The sigma rank inequality and the stated parameter trends as z decreases hold. These signs follow directly from the above proof and do not create extra original-solution records.

Source text, formulas and theorem qualifiers were inspectable in the indexed PDF extracts; image screenshot service returned inaccessible for the original, follow-up, and Clarkson pages, so no visual-page assertion is made. This does not leave an ambiguity in the extracted equations. A second independent nonauthor ACCEPT of the pinned manuscript remains the only outstanding internal mathematical review gate.

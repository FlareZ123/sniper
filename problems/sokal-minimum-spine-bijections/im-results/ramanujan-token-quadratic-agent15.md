# Quadratic time-zero reduction and extreme-ray follow-up

Agent15, 2026-12-03, issue #1247. New analytic boundary lemma, explicit remaining inequalities, and bounded exploratory checks. Uses the [general sandwich token proof](ramanujan-token-sandwich-agent15.md). Not a proof of the third lowest Hankel band in general.

## 1. All-rank quadratic positivity at time zero when height zero is omitted

Under the polynomial sandwich conditions (S), use O'_t=D^(-1)Q^t v_x (D_i=(i+1)!), so O'_0=e0+(x/2)e1+(x^2/6)e2 mod x^3. Every minor with time list beginning at zero and height list omitting zero has coefficientwise nonnegative coefficients through degree two in x, at every rank and arbitrary gaps.

Indeed if its smallest height is >=3 the minor vanishes through degree two; if the smallest is 2 its quadratic coefficient is 1/6 of a constant positive-time minor. If the smallest is 1 but height 2 is absent, its quadratic coefficient is 1/2 of a positive-time linear coefficient, nonnegative by the sandwich theorem. Rank one follows directly from v_x. The remaining height list is (1,2,J), time list (0,T') with all T' positive. The quadratic coefficient is

    (1/2)[x]det O'[(2,J),T'] - (1/6)det O'_0[(1,J),T'],       (1)

where O'_0 in a determinant of positive times denotes the constant-in-x output (not time zero). Let E denote the constant determinant in (1). Extend the shifted-source start of the sandwich proof: take each ordinary family on heights (1,J), lift its bottom source from 1 to 2, and use the exact same token propagation, including microstep cascades, H transfers, and final marked descent. All other heights in J are >=3. The inverse distinguishes this start from bad shortened-sink starts. Compare reduced marked weights (final edge omitted); starting at height 1 before step one, after s steps the tracked height including any H transfer is <=1+s+K, where K is total transfers. The marked sink has index K and time L>=K+1. The scalar diagonal/H gain is at least

    product_(s=1)^L (s+K+3)/(s+K+2)
      = (L+K+3)/(K+3) >= 4/3.

The coefficientwise per-step inequalities are precisely those in the sandwich theorem, so no numerical division of polynomials is used. Combining with bad shortened starts (gain >=3/2) and the marked budget (equation (2) of that theorem) yields

    2[x]det O'[(2,J),T'] >= (4/3)E + (1/2)sum Bhat_j.

Substitution into (1) gives at least E/6, hence nonnegative. This proves the stated time-zero boundary lemma.

## 2. Three precise remaining quadratic inequalities for the full uncorrected output

Since O'_t=Q'^p O'_(t-p) for t>=p and Q' is coefficientwise TN, Cauchy-Binet reduces a positive-time minor to minors with smaller minimum time. By induction on minimum time and rank, to prove every O' minor nonnegative modulo x^3 it suffices to prove the following inequalities for all positive time lists T' and admissible remaining increasing height list J (notation D_d(I)=[x^d]det O'[I,T']):

    D_2(2,J) >= (1/6) D_0(0,J),                           J>=3;
    D_2(1,J) >= (1/2) D_1(0,J),                           J>=3;
    D_2(1,2,J)+(1/6)D_0(0,1,J) >= (1/2)D_1(0,2,J),        J>=3.

They are the first-column expansion for height lists (0,2,J), (0,1,J), (0,1,2,J), respectively. The case where zero is present but both 1 and 2 absent reduces to a lower-rank positive-time minor; the height-zero-omitted cases are settled in Section 1. Rank one is trivial. These inequalities are not established here. They are a concrete target for a multi-token lift or a different signed-family comparison; treating two one-unit lifts as automatically independent would be invalid because their marked-image budgets can overlap. The corrected W quadratic problem also remains open and has additional row-subtraction terms.

An exact packed-z scan of natural-affine corrected W quadratic coefficients passed the full height/time window 6x6, ranks 1..5 (922 minors). This is only a bounded diagnostic, not used in the proof. Numeric scans also passed at several parameter ratios; they do not prove coefficientwise signs.

## 3. Extreme rays of the exact sandwich leading cone

Rewrite the [leading-cone characterization](ramanujan-sandwich-leading-agent15.md) by defining mu=nu/(1-t), a finite nonnegative measure with mass <=A. Put beta=A-mu([0,1))>=0. Then every leading-admissible sandwich sequence has the unique representation

    h_n=beta n + integral_[0,1) (n+1-t^n) d mu(t).

Uniqueness follows from Hausdorff moment uniqueness on [0,1] applied to the increment measure A delta_1+nu (polynomials dense in continuous functions). The map from (beta,mu) to h is linear and injective; hence the nonzero extreme rays are precisely n and n+1-t^n for fixed 0<=t<1, up to positive scaling. For completeness, if beta>0 and mu nonzero, split the two summands. If mu is not concentrated at one node, split it over disjoint measurable subsets of positive measure to obtain two nonproportional components. If either beta alone or a single atom alone is present, uniqueness of the nonnegative decomposition proves extremality.

For a fixed finite minor, only finitely many h_i occur. If full coefficientwise HTP could be established for arbitrary finite independent mixtures of these extreme-ray sequences, it would hold for every scalar sequence in the leading cone: approximate mu by finite positive atomic measures on [0,1), coefficientwise convergence of the finite h_i list gives the result. The same argument for each constituent extends to independent linear mixtures. Conversely, testing individual extreme rays is insufficient to establish the mixed coefficients; they require independent-mixture positivity.

[Exploratory exact checker](../sims/affine-leading-rays-agent15.py) tested rational t=1/4,1/2,3/4,9/10. Each pure extreme ray passed solid minors through order 6 and shift 4 within moment range 12, and 127 gapped consecutive-row minors through order 4; each independent mixture with the natural-affine extreme ray t=0 passed solid minors through order 5 and shift 3 within moment range 10, and 46 gapped consecutive-row minors through order 4. Homogeneity allows a=1 without losing coefficient signs, and rational denominators are cleared by one positive scale factor in the weights. These are bounded positive checks only, no continuum or unbounded claim. Natural affine full HTP remains open.

Independent review pending. No new original-problem count.

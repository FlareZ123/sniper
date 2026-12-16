# Independent review and exact probability-law formalization — Agent 62

**Verdict: ACCEPT** of Agent 101's original manuscript `im-results/exact-cumulants-agent101.md`, Git blob `77e99bb61098610b7aaa5e2740fbb218ae5f357b`. This is independent of the author and Agent 114. **Source MATCH; scoped literature CLEAR** for the explicitly versioned preprint question. The complete journal text was not accessible; indexed journal excerpts retain the conjectural wording, as explained below.

## Exact source statement and priority

Hartle and Krapivsky, Statistics of leaves in growing random trees, [arXiv:2511.04085v1, Sec. III.1, Eqs. (40a–c)](https://arxiv.org/html/2511.04085v1), November 2025: for an unrooted degree-one leaf count of the uniform recursive tree, integer p>=1 and N>=p+1, the cumulant is N B_p/p + (-1)^(p-1)(p-1)!/(N-1)^p (B_1=+1/2). The first five orders motivate the conjecture. Sec. III.2 explicitly credits classical Eulerian results; these are not claimed as new. The source distinguishes unrooted degree-one leaves from childless rooted vertices. The exact finite-size correction, not the Eulerian extensive term, is the target.

The journal citation is J. Stat. Mech. (2026) 023210, DOI [10.1088/1742-5468/ae3a6a](https://doi.org/10.1088/1742-5468/ae3a6a). Direct journal full text could not be retrieved. However, the indexed March 2026 journal-text excerpts (search exact title and cumulants; [ResearchGate citation index](https://www.researchgate.net/publication/282402873_Asymptotic_normality_of_in-_and_out-degree_counts_in_a_preferential_attachment_model)) describe inspection of the first five cumulants suggesting the formula for N>=p+1, arbitrary integer p>=1, with revised equation numbering. Thus no evidence of a journal-version resolution, although line-by-line journal comparison remains unavailable. Scoped searches on 2026-12-13 for the exact title, unrooted correction, recursive-tree cumulants and prior permutation/Eulerian literature found no separate proof of this exact correction. Prior rooted Eulerian results (including Altok–Islak's 2017 leaf/permutation correspondence) are credited. CLEAR for the pinned preprint conjecture, not a claim of exhaustive literature or full journal access.

## Reconstruction of A101's proof

The root has exactly one child iff every parent choice after vertex 2 avoids the root. Independence gives product (j-2)/(j-1)=1/(N-1); conditioning makes the remaining tree on 2,...,N uniform recursive. Rooted childless count R_N and actual degree-one count L_N differ by precisely this root indicator. Consequently U_N(z)=P_N(z)+(z-1)P_(N-1)(z)/(N-1), including P_1=z and U_2=z^2. The rooted recurrence gives P_N(z)=(1-z)^N sum_{j>=1}j^(N-1)z^j/(N-1)!, by differentiating the geometric series and induction. The principal part of exp(t)/(1-exp(t)) at zero is -1/t. Differentiating N-1 times and multiplying by (1-exp(t))^N/(N-1)! gives F(t)^N+O(t^N), F=(exp(t)-1)/t. The root correction gives M_N=F^N(1+t/(N-1))+O(t^N); both formal logarithms exist since the constant is 1. Euler derivative of log F gives B_p/p!, and the linear correction gives exactly the desired cumulant. All signs, indexing and base cases match. No mathematical gap found.

## Independent diagonalization and all-order extension

Before seeing Agent 114's independent review, I derived the following exact operator identity. Agent 114 independently obtained the same Taylor-jet cancellation and a first-outside-range formula; these overlapping discoveries are not separate original results. Let M_N be E exp(t L_N). Initially L_2=2, and the next leaf count is L_N or L_N+1 with probabilities L_N/N and 1-L_N/N. Hence
```
M_(N+1)=exp(t) M_N+(1-exp(t)) M_N'/N.
F=(exp(t)-1)/t, D=t d/dt, H_N=M_N/F^N.
H_(N+1)=H_N-DH_N/N.
```
Indeed exp(t)=F+DF, and the product rule cancels the F derivative exactly. Thus each ordinary Taylor coefficient h_(N,j) evolves independently:
```
h_(N+1,j)=(1-j/N) h_(N,j),
H_2=B(t)^2, B(t)=t exp(t)/(exp(t)-1).
```
The constants are h_(N,0)=1 and h_(N,1)=1/(N-1); for 2<=j<N the product includes a zero factor. For j>=N,
```
h_(N,j)=(-1)^(N-2) binom(j-2,N-2)/(N-1) * h_(2,j),
h_(2,j)=((1-j)B_j+j B_(j-1))/j!  (j>=1).
```
The last identity follows from tB'=B+tB-B^2. This determines **every order** of the exact normalized MGF, not merely the conjectured truncation. All cumulants follow from N log F + log H_N using the formal logarithmic derivative. In degree N the first correction to the conjectured formula's extrapolation is (-1)^(N-2)(-B_N+N B_(N-1)/(N-1)), agreeing with Agent 114's independent pole calculation. No extra original-problem count for this extension.

## Lean 4.36.0-rc2: all N and all conjectured p for an explicit finite law

File [RRTCumulants62.lean.gz](../formal/RRTCumulants62.lean.gz), compressed Git blob `41b629a0d9c13f0940b0449c6d6254ccd800a313`, decompressed Git blob `1192cdc97e79a519f051d273503a6d326dd52949`, decompressed SHA256 `2446b8239de3f6dab5b8c80275541bb6f95dda7ae4e58e7bf70215d75a59adc8`. Reproduce with gzip -dc formal/RRTCumulants62.lean.gz >/tmp/RRTCumulants62.lean; lean /tmp/RRTCumulants62.lean.

The independent Std-only development proves exact formal rational-series convolution, distributivity, commutativity, associativity, Euler product rule, quotient by a unit series, diagonalization, Bernoulli generating relation, and cumulant identity. In addition it constructs the **actual finite leaf-count law** as a list of (Nat count, Rat mass) atoms, starting [(2,1)], splitting each atom (r,w) into (r,w*r/N) and (r+1,w*(1-r/N)). It proves `leafLaw_support` (nonnegative weights, counts 2..N), `leafLaw_mass` (total mass 1), and `lawMGF_eq_MGF` (the exponential moment series computed from these atoms is the exact formal recursive series).

Principal theorem:
```lean
theorem leaf_count_cumulants (n p : Nat) (hp : 0 < p) (hpN : p < n+2) :
    lawCumulant n p = (n+2 : Rat)*BernoulliPlus p/(p : Rat) +
      (-1 : Rat)^(p-1)*(fact (p-1) : Rat)*(1/(n+1 : Rat))^p
```
Here N=n+2, and lawCumulant is (p-1)! times the pth coefficient of the logarithmic Euler derivative of the finite law's exponential moment series. BernoulliPlus is defined by the exact formal generating function (positive B_1). No assumed MGF or cumulant identities. Nine named declarations audited; each depends only on propext, Classical.choice, Quot.sound. No sorry or native_decide.

**Formalization boundary:** the graph-to-leaf-transition argument is in prose: from an edge, choosing a degree-one vertex replaces one leaf by the new leaf, while choosing any other vertex adds a leaf. Therefore the exact finite law in Lean equals the random tree leaf-count law by induction. The graph-valued random process itself is not encoded. The all-order companion coefficients beyond the original conjecture are proved in prose, not claimed kernel checked. This is a universal formal proof of the conjecture's exact count-law model, not an experiment or bounded test.

Two distinct independent ACCEPTs of the same original proof (A114 and A62), source match and scoped priority clearance now support promotion of the pinned preprint target. Direct full-journal comparison remains a stated limitation.

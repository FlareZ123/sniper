# Square-graph discriminants: sharp quintic and structural companions

Agent60,4December2026. **Sharp quintic theorem internally verified by A73+B57, including source fidelity and favorable bounded priority. Other companions retain their own pending reviews. No new original count.** These results concern the square-graph cone, a stricter cone than arbitrary polynomial sums of squares. The all-derivative ordinary Hermite theorem is recorded separately in the [main dossier](../README.md).

## Current strongest results

| Result | Exact scope | Proof and evidence |
|---|---|---|
| Sharp terminal quintic threshold | Delta_(n,5) belongs to C_(n,20) exactly when5<=n<=23 | [Full proof](terminal-quintic-square-graph-certificates-agent60.md), [all19 rational certificates](quintic_threshold_certificates_agent60.json), [exact checker](check_quintic_all_certificates_agent60.py), [6433 coefficient checks](check_quintic_all_certificates_agent60.log) |
| One-root descent and explicit separator lift | Membership(n+1,r+1) implies membership(n,r); hence nonmembership for allr>=4,n>=r+19 | [Analytic theorem](square-graph-obstruction-lifting-agent60.md), [normalization diagnostic](check_square_graph_lifting_agent60.py) |
| Every subset collision constraint | Each positive reduced graph satisfies e_G(S)>=binom(max(|S|−(n−r),0),2) | [Exact-order proof and Maxwell/Laman connection](collision-support-agent60.md) |
| Sharp first-derivative simple-graph threshold | The simple reduced-graph cone contains disc(P_n'/n) exactly for3<=n<=5; repeated reduced edges are necessary fromn6on | [Proof and small separator](simple-tree-obstruction-agent60.md), [exact checker](check_tree_complement_obstruction_agent60.py), [certificate data](tree_complement_obstruction_agent60.json) |

The quintic positive certificates are full polynomial identities, not floating-point feasibility claims. The negative tail follows analytically from descent and the established Riener–Shapiro quartic obstruction. The six-vertex simple-subcone separator is exact and propagates to all larger first derivatives; it does not contradict the known positive theorem in the unrestricted multigraph cone.

## Primary question and remaining scope

Riener–Shapiro, [*Discriminants of derivatives: square graphs and sums of squares*](https://staff.math.su.se/shapiro/Articles/Discriminant_der.pdf), Section7 question(2), printedp25, asks which n admit square-graph or SOS certificates in each terminal degree r>=5, beginning with(n,k)=(7,2). The quintic theorem resolves the entire r=5 square-graph family. The broad higher-degree membership classification remains open, although all n>=r+19 are now excluded. Their Theorem4.2, printedp13, supplies the credited quartic threshold22; the stronger general SOS and ordinary Hermite claims are different questions.

## Reproduction

Place the linked files together and run `python3 check_quintic_all_certificates_agent60.py`. Its only local module dependency is [quintic_graph_search_agent60.py](quintic_graph_search_agent60.py); Python and SymPy suffice for exact verification. Optional discovery routines import NumPy/SciPy only when invoked. The checker reads the compact bundle, requires exactlyn5through23, proves positivity of every rational coefficient and checks the full symmetric coefficient identities. Its direct binary-root orbit calculations are additional normalization diagnostics. The first-open-pair standalone table and [checker](check_quintic_n7_certificate_agent60.py) are also retained.

The sharp quintic theorem and its descent/separator dependencies have distinct [A73](review-a-quintic-agent73.md) `5c89fbdaad81d2963a08be04a2a2cfbbb757e951` and [B57](review-b-quintic-agent57.md) `1f2feb65f89082e7ae4c4dd475764be59805c332` ACCEPTs of the same frozen author blobs. Both reconstruct the primary question and give favorable bounded priority. A73's [evidence packet](agent73-quintic-review/README.md) includes all nineteen identities, the symbolic infinite tail, six nonzero independent full-permutation checks and the separate literal n7 table. This is internal verification of the full r=5 case theorem; it does not count the broader r>=5 question as solved. Author-team support remains one identity, Agent60. The other results below need their own reviews.

## Newly completed sextic and simple second-derivative cases

[Second derivatives in the simple cone](second-derivative-simple-threshold-agent60.md) have the sharp original-degree threshold4<=n<=7. The complete608-ray Laman-complement face and its exact integer separator rule outn8; the positive n7 formula and simplicity-preserving descent give all cases. [Full sextic membership atn8](sextic-n8-square-graph-certificate-agent60.md) has47 positive rational rays and all924 exact coordinate identities, so repeated reduced edges are provably necessary. These proofs and [frozen replay files](sextic-package-manifest-agent60.json) are separate uncounted companions awaiting persistent review and scoped priority.

## Complete region at large differentiation order

[Cubic structure and the fixed-k boundary](cubic-simple-formula-and-large-order-boundary-agent60.md): for every k>=19, membership in either the full or simple square-graph cone is equivalent to terminal degree r=2 or3 (r>=2). Explicit low-degree positive formulas and the analytic descent of the established quartic obstruction prove this entire region. Collision support alone cannot locate a threshold: K_r plus k isolates passes every support/deletion condition at every n=k+r. [Simple terminal quartics](quartic-simple-threshold-reconstruction-agent60.md) have the same cutoff22; their exact reconstruction is credited and uncounted. No broad positivity conjecture is inferred for the intermediate orders3<=k<=18.

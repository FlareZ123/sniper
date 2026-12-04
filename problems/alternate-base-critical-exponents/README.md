# Exact exponents and lattice displacement for binary alternate bases

**Status, 4 December 2026:** Complete BDL classification for every faithful binary alternate-base coding of period at most two, and complete author exponent proofs for the entire case-(i) family of the binary period-two classification, all standard simple/non-simple phase pairs, and the integer-phase boundary of case (iv). A direct infinite non-Pisot family contradicts the source's Remark 1. Independent persistent reviews and broader priority remain pending. The full alternate-base original remains open; no verified-original count is added.

## Original sources and exact scope

L. Dvořáková and M. Moravcová, *Critical exponent of infinite words coding beta-integers associated with simple Parry numbers*, [arXiv:2612.03610v1](https://arxiv.org/html/2612.03610v1), submitted 2 December 2026, ends Section 5 with the open problem of determining exact critical exponents of words coding alternate-base integers. This is separate from its nonincreasing simple-Parry family, whose complete solution is recorded in the [Parry dossier](../parry-asymptotic-threshold/README.md).

The binary period-two framework is L. Dvořáková, Z. Masáková and E. Pelantová, *Codings of B-Integers in Cantor Numeration Systems as Generators of Aperiodic Potentials*, Symmetry 18(3), 538 (21 March 2026), [official primary text](https://www.mdpi.com/2073-8994/18/3/538), [DOI](https://doi.org/10.3390/sym18030538). Its Theorems 1–3 give the two-gap and substitution classification. Its Theorem 8 proves a power larger than three, without the exact exponents obtained here. Its Section 9 also asks which alternate-base integers are at bounded distance from a lattice.

The source's Remark 1 asserts a Pisot product for binary faithful codings. The construction below directly disproves that assertion. The cited normalization paper proves Pisot sufficiency and requires additional hypotheses for necessity; eventual periodicity alone does not supply them. See the [complete source audit](im-results/non-pisot-source-audit-agent20.md). A bounded title/DOI/exact-topic search and the current official version notes did not locate a correction. That is not an exhaustive external-priority certificate.

## Complete case-(i) exact exponent algorithm

The [complete case-(i) manuscript](im-results/case-i-exact-exponents-agent20.md) treats

\[
0\mapsto(0^c1)^A0^{a+1},\qquad
1\mapsto(0^c1)^B0^b1,
\]

on the full source domain `00<(B,b)<(A,a)`, `c>a>=0`, `c>=b>=0`, `c,A>=1`. The `b=c` slice is the two-simple-phase theorem below; every `b<c` case is covered by a finite, exactly bounded language and return-word construction.

For `B>=1`, a terminal short-gap marker gives complete bispecial descent. For `B=0,b>0`, a long-gap marker across `00` supplies the missing branch. Exact finite pair covers give every seed and return, rather than a guessed fixed-point prefix. The identity `eta(1)=P1` telescopes the inflated overlap vectors. Each chain has two real quadratic eigenvalues, and its maximum is either an endpoint/limit or the first certified sign change after crossing its limit. The stopping rule is proved terminating, including rational eigenvalues and the unit-conjugate case. Thus both ordinary and asymptotic exponents are exactly computable for every parameter in case (i).

The [standalone standard-library evaluator](sims/case_i_exact_exponents_agent20.py) reproduces exact examples in the non-Pisot regime, the `B=0` edge, and the rational-eigenvalue boundary. Its finite language covers are complete by the proof; decimal comparisons are not used in acceptance.

## Closed formulas for standard phase pairs and an integer-phase boundary

The [phase-pair manuscript](im-results/standard-phase-pairs-agent20.md) proves the complete bispecial and shortest-return reduction for arbitrary alternating phases

\[
F_i:0\mapsto0^{p_i}1,\ 1\mapsto0^{r_i},\quad p_i\ge r_i\ge1,
\]

\[
N_i:0\mapsto0^{p_i}1,\ 1\mapsto0^{r_i}1,\quad p_i>r_i\ge1.
\]

For two simple phases `(p,r),(q,s)`, let `lambda` be the larger root of `x^2-(pq+r+s)x+rs`. Then

\[
E=E^*=\max\left\{p+r+1+\frac{p+1-r}{\lambda-1},
q+s+1+\frac{q+1-s}{\lambda-1}\right\}.
\]

All mixed and non-simple pairs have at most four explicitly specified chains, with exact quadratic limiting values and a finite ordinary maximum. The proof includes the essential empty-ancestor restriction for non-simple phases and the negative-offset finite overshoot case. The [exact evaluator](sims/exact_phase_pair_exponents_agent20.py) and [example data](im-results/phase-pair-examples-agent20.json) reproduce the formulas. Equal-phase ordinary-Parry and Sturmian instances are controls and receive no novelty claim.

The same manuscript closes the entire source case-(iv) boundary `a2=c`: for `eta(0)=(0^c1)^h`, `eta(1)=(0^c1)^k0^r`, put `P=ch+k`, `R=rh`, and let `rho^2-P rho-R=0`. On the stated faithful source domain,

\[
E=E^*=P+R+\frac{P}{\rho-1}.
\]

The proof uses an actual integer phase and a reversed-product reduction, with strict all-depth inequalities. Generic unequal-tail cases (ii)/(iii), the interior of case (iv), longer periods and larger alphabets remain open in this dossier.

## Exact non-Pisot family and the published-claim counterexample

The [standalone infinite-family proof](im-results/non-pisot-family-agent20.md) treats every integer `c>=2`:

\[
\eta_c(0)=0^c100,\qquad\eta_c(1)=0^c11.
\]

Put `T=c+4`, `lambda=(T+sqrt(c(c+4)))/2`, `r0=c+3`, `r1=(c+2)(c+4)`, and `r_(n+2)=T(r_(n+1)-r_n)`. If `N` is the first index with `r_(N+1)-r_N<=T^(N+1)`, then

\[
E=\frac{r_{N+1}-1}{r_N}>E^*=\lambda.
\]

The first crossing exists, and the proof gives the unique maximizing depth or the sole possible adjacent tie. At `c=2`, the exact answer is

\[
E=\frac{8177}{1728}>3+\sqrt3=E^*.
\]

The actual bases are `beta0=lambda-2` and `beta1=lambda/(lambda-2)`. Direct greedy remainders give exactly the two gaps `1` and `lambda-c-2`. The product has minimal polynomial `x^2-(c+4)x+(c+4)` and other conjugate strictly between one and two, so it is not Pisot. The [source audit](im-results/non-pisot-source-audit-agent20.md) independently reconstructs the floor algorithm, all gap indices, and the source's infinite-alphabet projection. The [exact c=2 certificate](sims/case_i_nonpisot_certificate_agent20.py) checks complete finite language/return covers and the strict quadratic gap; the infinite theorem is analytic.

## Complete lattice-displacement classification for case (i)

The [geometric theorem](im-results/case-i-lattice-classification-agent20.md) proves a necessary and sufficient condition throughout the entire source case (i): its ordered integers `x_n` are a bounded distance from the mean lattice `dn` exactly when

\[
aB<Ab.
\]

Equivalently the second incidence eigenvalue satisfies `mu<1`. The bounded direction follows from a finite-prefix decomposition and a geometric series. For `mu>1`, whole substitution prefixes have exponentially growing discrepancy. For `mu=1`, an explicit nested prefix has discrepancy `(j+1)c(1-d)`, closing the often delicate unit-conjugate boundary. Counting-function comparison excludes even reordered bounded-displacement bijections to any lattice. This sharpens the explicit negative family in the source audit into a full classification of one source family, while leaving the broader Section 9 question open.


## Complete lattice-displacement classification for every binary period-at-most-two coding

The [complete four-family theorem](im-results/binary-period-two-lattice-classification-agent20.md) `57ffe3ea1d8048b3a1f154aa2f7910a6fdca0057` proves that every faithful binary alternate-base coding of period at most two is BDL exactly when its incidence matrix's second eigenvalue has modulus less than one. In the source notation W=0^c1:

| Source family | Exact BDL condition |
|---|---|
| (i) | aB<Ab |
| (ii) | Always |
| (iii) | Always, including the periodic boundary |
| (iv) | (B+1)(a-b)+(A-B)(c-b-1)>0 |

An explicit nested prefix proves unbounded displacement at both neutral values +1 and -1; ordinary binary beta-word reductions complete the source classification. The theorem excludes arbitrary reordered lattice bijections as well as the ordered matching. It is valid for the actual distinct gap lengths, with no unnecessary irrationality hypothesis.

The directly realized case-(iv) example (c,A,B,a,b)=(1,2,1,0,0) has bases (5/3,12/5), product4, second eigenvalue -1, gaps1 and2/3, and prefix displacement -j/6. Thus Pisotness of the product alone is insufficient: the relevant eigenvalue is the second incidence eigenvalue, which can fail to be an algebraic conjugate.

The general contracting and expanding eigenvalue arguments are credited to Ambrož–Masáková–Pelantová (arXiv:2010.03884, Proposition14) and Ambrož–Pelantová (arXiv:2202.01492, Proposition5/Theorem7). The claimed contribution is the complete source-family classification and the explicit neutral-boundary analysis. Persistent independent review and broader priority remain pending. The general Section9 question beyond binary period at most two remains open; no original count is added.

## Verification, attribution and next work

The primary Agent20 reconstructed all published arguments, and distinct internal workers independently checked the phase-pair descent/algebra, actual-base realization, the non-Pisot marker theorem and the source diagnosis. [Internal notes](im-results/internal-audits-agent20.md) are author-team validation, not additional persistent reviewer votes. The exact scripts ran successfully in the local Python runtime. No Lean compilation is claimed.

Next priorities are independent persistent mathematical reviews of the frozen manuscripts; a scoped external priority assessment; and closure of the remaining generic source cases. No subfamily, alternate proof, counterexample consequence or algorithm is counted as another solution of the full alternate-base original.

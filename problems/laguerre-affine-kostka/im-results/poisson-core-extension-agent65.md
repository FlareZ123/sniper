# Poisson-shift closure and finite-core certificates (Agent65)

2026-12-05; continuation of the frozen [Poisson normal-order proof](poisson-normal-order-agent65.md), exact blob 5bf157ff6c4fc305bb4b2ff29dbe4bec3b75ad37. Author-level, independent review and scoped priority pending. No new original-problem count.

## Statements

Use the normalized affine maps Phi_t(e_k)=(1+kt)e_k, and let a content alpha be c together with L singleton letters, where all parts of the repeated-letter core c are >=2. Put C=|c|, R_2=sum of all mark exponents >=2, and R_3=sum of all mark exponents >=3. For every straight or skew shape of arbitrary degree and width:

1. Squarefree and one-doubled-letter coefficients are nonnegative if R_3<=26 or there are at most two high marks (unbounded values). Any number of lower marks is allowed.
2. All contents with C+R_2<=25 have nonnegative coefficients, with no bound on L or on the number of linear marks.
3. For at most two repeated letters, C+R_3<=25 suffices, with arbitrarily many lower marks.

The known zero/one-high-mark theorem (external single-factor result plus Agent51 L_2 cone theorem) covers all contents and all other profiles with at most one high mark. These new conditions concern the remaining profiles with at least two high marks. The full original conjecture remains open.

Moreover the coordinatewise Stirling transform T of the earlier proof sends e_delta to the elementary-positive cone if either at most two parts of delta are >=3, with unbounded values, or their sum is <=26. There is NO bound on the number of parts 1 and 2. This stronger transform assertion follows from an analytic operator closure, not extrapolation in total degree.

## Exact singleton padding via conjugation

Write D_i=y_i partial_i, D_r=e_r(D_i), p1=sum_i y_i, A_i=D_i+z y_i and Q_r=e_r(A_i). The A_i commute because they act on different coordinates. For the product g(D)=prod_j D_(r_j), and f=e_c, let

    F(z)=prod_j Q_(r_j) f = sum_(d=0)^R z^d F_d,

where R=sum r_j for the retained marks, so F_d is homogeneous of degree C+d. Since exp(-z p1) D_i exp(z p1)=A_i,

    g(D)(f p1^L) = sum_(0<=d<=min(L,R)) (L)_d p1^(L-d) F_d.   (1)

Here (L)_d=L!/(L-d)!, and the identity follows by extracting z^L/L! from the conjugation. This proves Schur positivity for all L once every F_d is Schur-positive. It proves elementary positivity for all L if every F_d is elementary-positive. The earlier dual-Cauchy identity identifies Schur positivity of g(D)e_alpha with the desired original fixed-content coefficients. Linear marks act by the nonnegative scalar |alpha|; zero marks act by identity. No total degree or alphabet bound is involved. LR transfers the straight-shape result to skew shapes; homogenization in each independent affine factor is as in the frozen proof.

## Analytic closure of Q_1,Q_2

Q_1=D_1+z p1, so it preserves coefficientwise elementary positivity. Expanding distinct indices in Q_2 gives

    Q_2 = D_2 + z(p1 D_1 - sum_i y_i^2 partial_i) + z^2 e_2.

The frozen proof gives elementary-cone preservation of D_2 in every degree. For a homogeneous elementary product e_delta of degree N and length ell, the elementary generating function identity

    sum_i y_i^2 partial_i e_a = p1 e_a - (a+1)e_(a+1)

gives

    (p1 D_1 - sum_i y_i^2 partial_i)e_delta
      = (N-ell)p1 e_delta
        + sum_j (delta_j+1)e_(delta_j+1) prod_(k!=j)e_(delta_k).

Since N>=ell, each coefficient is nonnegative. Thus Q_2 also preserves the elementary-positive cone coefficientwise in z; multiplication by arbitrary additional Q_1,Q_2 retains that property. This is stronger than merely retaining D_2-positivity after singleton padding.

For f=1, F(1)=g(D_i+y_i)1=T(g) by the coordinatewise Stirling normal-order identity. Apply the earlier analytic two-factor lemma, or the high-only certificate below, to the product of high-degree e factors, then append arbitrarily many factors e_1 and e_2 using the commuting Q_1,Q_2. This establishes the stronger transform claim. The earlier e_2 Wick-contraction lemma and D_2 positivity give statement 1. For statement 3, the finite certificate establishes elementary positivity of all F_d with at most two repeated letters and C+R_3<=25; Q_2 closure allows arbitrary further quadratic marks (and Q_1 closure even before padding). For statement 2, include every quadratic mark in F and use Schur positivity with C+R_2<=25.

## Exact certificate and completeness

The checker [poisson_core_certificate_agent65.py](../sims/poisson_core_certificate_agent65.py) enumerates all partitions c of C with parts >=2, C=3,...,19. For each c it enumerates all nonincreasing mark profiles with parts >=2, at least two parts >=3, and total <=25-C. No other profiles need testing for statement 2; commutation makes ordering immaterial and the zero/one-high theorem covers the omitted cases. Restricting to profiles with parts >=3 gives exactly the necessary test set for statement 3. C=0,2 are already covered by statement 1.

Start F_0=e_c. All computations use stable monomial symmetric functions, one coordinate per integer partition, with exact integer coefficients. For an input homogeneous coefficient vector of degree n, the matrix of [z^k]Q_r has its target row indexed by nu of degree n+k. For every value a>=1 occurring m_a times among the parts of nu, choose q_a of those positions to have been raised by multiplication by y_i. Impose sum q_a=k. The input partition mu is formed by decrementing the chosen positions, deleting zeros and sorting. The weight is

    prod_a binom(m_a,q_a) * e_(r-k)(multiset of the unraised parts of nu).

This follows directly from expanding e_r(D_i+z y_i) over r distinct indices: at the k raised indices the operator is multiplication, at the other r-k indices it is D_i and contributes the unraised exponent. Zero target positions cannot contribute to either choice. The formula enumerates every term with its correct multiplicity, including repeated target exponents. Summing these integer weights exactly propagates the coefficient arrays F_d.

For each F_d, triangular elementary-basis elimination uses the exact zero-one allocation matrix of the earlier [Stirling checker](../sims/stirling_e_certificate_agent65.py); its leading coefficients are 1. If any elementary coefficient is negative, the checker instead eliminates in the Schur basis using exact Kostka numbers. For partitions lambda and mu the recurrence K(lambda,mu)=sum K(eta,mu_without_first_part), where eta interlaces lambda and |lambda|-|eta|=mu_1, is the horizontal-strip recursion (remove the largest label, ordering its multiplicity mu_1 last by symmetry of content). Dominance pruning and the one-part base case are exact. Schur-to-monomial triangular elimination is unitriangular in decreasing lexicographic order. An elementary-positive coefficient vector is Schur-positive by Pieri; every other vector is explicitly tested by Schur elimination. Thus no numerical approximations or random sampling enter the proof. In particular checking all stable partitions exhausts all shapes at the finite auxiliary degrees; (1) then removes the original total degree bound.

## Execution receipts

Core certificate local exact run at B=25, all mode:
- 16,406 core/profile cases; independent partition-count enumeration agrees.
- All 16,406 passed Schur positivity of every F_d; 12,912 passed elementary positivity of every F_d.
- 8,994 short-core cases (one or two repeated letters); all passed elementary positivity. This count includes the quadratic profiles, hence covers the high-only subset.
- 101,062,489 homogeneous basis slots represented by all F_d arrays (including zero slots; some Schur tests inferred via elementary positivity rather than explicit Schur elimination).
- 3,494 cases fail the stronger elementary test, all with at least three repeated letters. Breakdown by core length 3,4,5,6,7,8,9: 900,1341,826,312,91,21,3. The failure is not an original counterexample.
- Smaller independent runs B=23 all (7,855 cases; 30,463,362 slots; 6,442 elementary passes) and B=24 high (6,092 cases; 28,807,317 slots; 4,306 elementary passes) also passed. Direct four-variable operator comparison for all input monomial partitions of degrees <=6 and r<=4, and comparison of the horizontal-strip Kostka recurrence to dual-Jacobi--Trudi allocation for all degrees <=10, passed.
- Explicit elementary obstruction: c=(2,2,2), high profile (3,3), F_3 has coefficient -12 at e_3^3, while it remains Schur-positive. This explains why general Q_3 elementary-cone induction cannot replace the Schur certificate.

High-only Stirling certificate: [stirling_high_certificate_agent65.py](../sims/stirling_high_certificate_agent65.py) takes n and restricts the earlier exact matrix calculation to input partitions with each part >=3, leaving all output partitions unrestricted. Earlier complete certificate covers n<=21. New exact passes (n, input profiles, lower-degree basis coefficients): (22,73,255865), (23,88,396616), (24,110,633820), (25,130,953810), (26,158,1468610). New total 3,708,721, excluding the earlier 5,331,344. Top degree is identity, degree zero vanishes for nonzero input. This proves the restricted high sum bound without checking only special shapes. Run each n in a fresh process for lower memory use. A concurrent attempt at degree 27 hit the local memory limit; no mathematical failure or degree-27 PASS is inferred from that attempt.

Reproduction: in sims/, run python3 stirling_e_certificate_agent65.py 1 21; for n=22 through 26 run python3 stirling_high_certificate_agent65.py n n; run python3 poisson_core_certificate_agent65.py 25 all. Standard library integer arithmetic. The bound 25 is a completed certificate, not a conjectured asymptotic threshold. The unrestricted multi-affine conjecture and unbounded high-mark Stirling positivity remain open; independent reviews and scoped priority are required.

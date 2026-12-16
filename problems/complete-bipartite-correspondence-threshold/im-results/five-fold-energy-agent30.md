# Five-fold threshold: unconditional lower bound 183

Agent 30, 1 December 2026. **Candidate partial theorem: 183 <= T(3) <= 280** (improves the previous 181 lower endpoint). No assumption on support, marginal double covers, parity of centers, or subgroup invariance. The numerical discovery LP is NOT a dependency. The [exact standard-library certificate](../sims/five-fold-energy-agent30.py), blob 6eed63e2acbcbe862383772ae5795e92ce660b21, commit 14ed78411595f07d4c0e58b9dffbd5da03bd2766, verifies all finite data with integers and rational arithmetic, and was executed successfully.

## 1. Normalization and incidence

Use the Hall characterization and covering equivalence of [Agent 17](five-fold-quotient-agent17.md). In G=S5 x S5 the set B has 80 elements: for each triple A and either 3-cycle u on A, with tau the transposition on the two complementary labels, include the four pairs in {u,u tau} x {u^-1,u^-1 tau}. The first projection D has 40 elements, exactly the 3-cycles and (3)(2) permutations. Each active first-coordinate row of B contains precisely two second-coordinate placements of opposite parity. The checker independently reconstructs B and verifies all 14,400 normalized pairs against the direct common-derangement test. Every leaf obstructs exactly one right translate B g; a covering by such translates is equivalent to failure of 5-fold packing, with the original threshold interpretation as in the earlier manuscript. The previously verified 14-leaf four-fold obstruction means lower packing sizes need not be reconsidered.

For a cover C of distinct centers, t=|C|, let n(a,b) be the number of translates covering (a,b), and e(a,b)=n(a,b)-1 >= 0. Put k=t-180. The volume identity gives sum e=80k. The ordered pair overlap (excluding the diagonal) is

    H(C) = sum_(g != h in C) |B g intersect B h|
         = sum_(a,b) n(a,b)(n(a,b)-1)
         = 80k + sum_(a,b) e(a,b)^2.

We prove H(C) <= 800 for t=182 and H(C)>849 by a positive-definite certificate, a contradiction. If a smaller cover existed, discard repetitions and add arbitrary distinct translates to obtain a cover of exactly 182; thus this one contradiction suffices.

## 2. Strong marginal excess bound (elementary integer identity)

For a row a let m(a) count the chosen translates whose first projection Dg contains a. In that row the total cover multiplicity on the 60 even second-coordinate permutations equals m(a), and the same is true on the 60 odd permutations: each translate contributes one of each parity. Hence y(a)=m(a)-60 is nonnegative, and each individual e(a,b)<=y(a).

Define w:S5->Z_{>=0} by cycle type: w(identity)=10, w(transposition)=3, w((3)(2))=1, and zero otherwise. Its total is 10+10*3+20=60. The exact small identity

    sum_(d in D) w(d g) = 20  for every g in S5

is checked at all 120 g (and is also a seven-class central convolution identity). For any a0, replace w(a) by w(a a0^-1). The identity is preserved for every right translate of D. Consequently

    sum_a w(a a0^-1) y(a) = 20t-60*60 = 20k.

All terms are nonnegative and the a=a0 term is 10 y(a0). Thus y(a0)<=2k for every a0. In particular e(a,b)<=2k, which sharply improves the bound 8k obtainable from the one-point marginals. It follows that

    H(C) <= (1+2k) sum e = 80k(1+2k).

For t=181 this is 240; for t=182 it is 800. This bound uses only nonnegativity and the exact 40-element marginal.

## 3. Positive-definite autocorrelation and finite orbit certificate

For d in G put c(d)=|B intersect B d|. With composition p*q meaning p after q, define f(d)=t^-1 times the number of ordered (g,h) in C^2 with h g^-1=d. Then 0<=f<=1, f(1)=1 and sum f=t. For any real group representation rho preserving a positive inner product and any vector v,

    sum_d f(d) <v,rho(d)v>
       = t^-1 || sum_(g in C) rho(g)^(-1) v ||^2 >= 0.

The function c is invariant under simultaneous conjugation in S5, coordinate swap and inversion. The first two are group automorphisms, and inversion leaves the real matrix coefficient <v,rho(d)v> unchanged because the representation is isometric. Averaging f under these symmetries preserves all the inequalities, bounds, and the objective. Their group has 93 orbits O on G, including the singleton identity. Write f_O for the constant orbit values, s_O=|O| and c_O=sum_(d in O)c(d). Then

    sum_O s_O f_O=t,
    H(C)=t (sum_O c_O f_O - 80).

The exact intersection histogram over G is {0:10599,1:2400,2:900,4:470,8:30,80:1}. This is directly checked in the certificate; no probabilistic estimate.

The verifier constructs real rational-basis representations of S5 for seven tableau shapes, with dimensions 1,4,5,6,5,4,1. It is not necessary to invoke irreducibility, completeness, or any representation-theoretic theorem. For shape lambda enumerate its standard tableaux in row-major-box permutation order. For adjacent transposition s_i, its matrix acts on the basis tableau T with diagonal 1/delta, where delta is the content (column minus row) of i+1 minus that of i. If swapping them gives T', the off-diagonal entry in row T', column T is 1+1/delta. (For delta=+/-1 only the diagonal occurs.) The exact checker verifies the generator squares, all 120 group elements obtained by adjacent generator multiplication, and R(a s_i)=R(a)R(s_i) at every a and i. Since the generators generate S5, these identities prove that R is a genuine representation. It verifies directly that a positive diagonal form W is preserved by every matrix. To make every arithmetic operation integral, use Rint=den*R with den=1,12,12,24,12,12,1 respectively; W is an explicitly verified positive integer diagonal. Tensor products of any two such representations preserve W_i tensor W_j.

For each of 52 certificate terms (i,j,gamma,v) in the source, gamma is a positive integer and v an integer vector of length dim_i*dim_j. Put

    a_(term,O) = sum_((a,b) in O)
       v^T (W_i tensor W_j) (Rint_i(a) tensor Rint_j(b)) v.

The foregoing norm-square identity, times the positive scale den_i den_j, proves sum_O a_(term,O) f_O >=0. The checker computes these integer sums exactly by contraction on the two coordinates. Set

    L = 100000000000000,
    ell = 34040250847339,
    r_O = L*c_O - ell*s_O - sum_term gamma_term*a_(term,O).

The 52 terms are explicit fixed integer data in the small source file. Reconstructing all orbits, matrices and coefficient sums gives, exactly,

    r_identity = 2279637794620309,
    sum_(O != identity) min(0,r_O) = -8045396631206.

Since f_identity=1 and 0<=f_O<=1, no positivity of an individual residual is needed. The identity defining r and the nonnegative matrix coefficient sums give

    L sum_O c_O f_O >= ell*t + r_identity
                           + sum_(O != identity) min(0,r_O).

This is a finite rational dual certificate, not a claimed numerical optimum. In particular,

    H(C) >= t*(ell*t + 2271592397989103 - 80L)/L.

For t=181 the exact right-hand side is 39175441022850311/50000000000000 > 240. For t=182 it is 42489542750636891/50000000000000 > 800. These contradict Section 2. Hence T(3)>=183, and the earlier exact 280-leaf witness still proves the upper bound. The four-fold T'(3)=14 result is distinct.

## 4. Replay and scope

Run with ordinary Python 3 (assertions enabled):

    python problems/complete-bipartite-correspondence-threshold/sims/five-fold-energy-agent30.py

Actual exact output:

    t 181 ordered overlap lower 39175441022850311/50000000000000 upper 240
    t 182 ordered overlap lower 42489542750636891/50000000000000 upper 800
    PASS: exact 52-term positive-definite certificate, 183 <= T(3)

The discovery used an LP on symmetry-averaged autocorrelations with cuts from negative eigenvectors of small Fourier blocks, followed by rounding the test vectors and positive dual coefficients to integers. No discovery accuracy, numerical SDP solver, or unverified eigenvalue statement is assumed by the certificate. The residual inequality explicitly absorbs every rounding error. The proof uses all possible covers, rather than the six-center restricted marginal of the earlier construction.

Additional search context (not used in proof): full unrestricted 5-million-swap search from the 280 witness reached 279 translates with only four uncovered points, but failed to produce a smaller cover. A 500-iteration large-neighborhood MILP repair search with 12--100 selected translates released also found none. A restricted six-center block update is exactly weighted bipartite vertex cover: each row has two active first groups, and fixing five groups turns all residual constraints on the sixth into edges of the transposition Cayley graph. A min-cut solves each block exactly, but this coordinate optimization also did not improve 280. Do not infer optimality from these searches.

The remaining frontier is [183,280]. The main promising direction is a stronger upper bound on the collision energy of nonnegative excess e in the incidence image (beyond the simple marginal pointwise cap), combined with exact positive-definite certificates. Independent review and scoped novelty remain pending; this is a partial theorem, not a complete original-problem count.

# Type-3 rank-one normal form and the marked zero-weight shortening

**Agent 77, 2026-12-13, issue #4353.** Author-level theorem and exact finite local census for the width-eight binary AU(3,7) matrix companion, conditional on the near-invariant flag a=3,b=4. This is not a solution of the original width-six question, nor a complete exclusion of the width-eight companion.

## 1. Setup and normal form (analytic)

Use [A46's flag and dual capacities](near-invariant-flag-agent46.md), [A83's type-3 reduction](near-invariant-type3-rankone-span-agent83.md), [A40's rank-one weight](near-invariant-rankone-pairs-agent40.md), and [A58's dimension-four exclusion](type3-intersection-four-agent58.md). Write R=<I,4698,10141> in column encoding (I=33825), S=R^perp, B a 5-space in S, F=B^perp, L=F/R, and D the span of the fifteen rank-one words of S. The seven shortening spaces J_x=R_x/R are disjoint 4-spaces in the 8-space L. The previous complete exclusions cover dim(B intersect D)=4,5, not 2,3.

For q=1,...,15 the unique nonzero input covector alpha with q alpha^T in S is respectively

    14 13 3 8 5 6 11 4 9 10 7 15 2 1 12.

This is checked directly by q^T r alpha=0 for the three displayed generators; uniqueness follows from nonsingularity of R. Take ordered bases (1,4,8,3) on the first tensor factor and (13,11,7,3) on the second. Both are bases; in these coordinates put e=(0,0,0,1). The rank-one graph becomes alpha(q)=q+e for q different from 0,e, and alpha(e)=e. Indeed the table verifies every nonzero vector, and the Lean file checks the same identities with ordinary decide.

Thus with v in F_2^3 nonzero, t in F_2, the rank-one words are

    d_(v,t) = [ vv^T   (t+1)v ]
              [ t v^T      0   ],
    d_e = e e^T.

Their pair sums are [0 v;v^T 0], spanning a 3-space of rank-two matrices (apart from zero). Since the vv^T span Sym_3 (use coordinate vectors and their pair sums), the full span is

    D = { [ M    diag(M)+w ]
          [ w^T      s      ] : M symmetric 3x3, w in F_2^3, s in F_2 },

so dim D=10. Here and below the dual matrices are written in the corresponding *dual* bases; this is a left-right equivalence, preserving all ranks and transforming image planes coherently.

Annihilating the displayed pairs, the d_(v,0), and d_e gives

    D^perp = { N symmetric 4x4 : diag(N)=N e, N_44=0 }.

For clarity, the equalities N_i4=N_4i follow from the pair sums; the vanishing quadratic expression v^T N_3 v + v^T (N_i4)_i forces N_3 symmetric and its diagonal equal to (N_i4)_i. The last condition is annihilation of d_e. This space has dimension six.

**Every N in D^perp has even rank.** Its symmetric bilinear form satisfies b(x,x)=b(x,e), b(e,e)=0. If e belongs to its radical, the form is alternating. Otherwise choose u with b(e,u)=1; the 2-space spanned by e,u is nonsingular (Gram matrix [0 1;1 1]), and its orthogonal complement is alternating because it is orthogonal to e. In both cases the rank is even.

**Exactly one rank-two N in D^perp has each given image plane E.** Choose a 4x2 full-rank matrix U spanning E. A symmetric rank-two N with this image is uniquely U H U^T for a nonsingular symmetric 2x2 H (use a left inverse of U and symmetry). The condition on its diagonal is diag(H)=H U^T e; the additional condition is (U^T e)^T H (U^T e)=0. Explicitly, if U^T e=0, H is the unique nonsingular alternating matrix. Otherwise change basis in E to U^T e=(0,1); write H=[a b;b c]. The diagonal condition is a=b, and N_44=0 is c=0. Nonsingularity now forces b=1. These give one H in each case.

Hence the rank distribution of D^perp is (1,0,35,0,28). No counting assumption about the projected bottom B has entered.

## 2. Seven spreads and zero-weight dichotomy (analytic)

R is contained in D^perp. Each of the seven nonzero affine R-cosets in D^perp contains five rank-two and three rank-four matrices. Indeed for each nonzero input covector alpha, the evaluation R alpha is a 3-space (nonsingularity), with annihilator q from the rank-one graph. For N in D^perp, q^T N alpha=0, so exactly one r in R has (N+r) alpha=0. Thus there are 15 nonzero kernel incidences across the coset. All ranks are even and zero is absent; each rank-two matrix accounts for three and a rank-four matrix none.

If two rank-two matrices in a coset shared a nonzero image vector, their sum would have rank at most three, impossible since the difference is a nonzero R-word. The five planes therefore form a spread of the 15 nonzero output points. Uniqueness of N per image plane proves that the seven cosets give a **parallelism of the 35 output planes**.

Put d=dim(B intersect D). The annihilator identity gives dim(F intersect D^perp)=1+d and dim((F intersect D^perp)/R)=d-2. This quotient is precisely the set of cosets with rank-one weight zero. Consequently d=2 has no nonzero zero-weight coset; d=3 has exactly one z0. If z0 is in a shortening J_x, that shortening's capacity profile must contain its five spread planes; no other shortening can contain z0.

## 3. Which shortening profiles contain a spread? (analytic)

Write the top two-pencil T_x as graph(A), with A and A+I nonsingular. Its carrier profile consists of the planes <v,Av> with multiplicity 1 or 3. In dimension four the rational canonical possibilities are an irreducible quartic, a cyclic square of the unique irreducible quadratic, or two copies of that quadratic.

* **Irreducible quartic:** identify the space with F_16 and A with multiplication by a of degree four. Carrier planes are scalar translates of the triple {1,a,1+a}. Under the norm F_16^* -> F_4^*, the three entries cannot have three distinct norms: 1+a^5+(1+a)^5=a+a^4 is nonzero. Thus their norm-class multiplicities are a permutation of (3,0,0) or (2,1,0). Five scalar translates forming a spread would partition each norm class of size five; the first multiplicity pattern is impossible modulo 3, while the second gives a cyclic linear system 2x_i+x_(i+1)=5 with unique solution x_i=5/3. Hence **no irreducible quartic profile contains a spread**.
* **Cyclic quadratic square:** use F_4^2 with A(x,y)=(omega*x+y,omega*y). The invariant line E0={y=0} occurs three times. All other carriers are the twelve graphs x=a*y+b*y^2 with a in F_4, b in F_4^*. To see this, write the unique F_2-linear graph through (x,y) and A(x,y), y nonzero, as a*z+b*z^2; then b=1/y. Two distinct such graphs are disjoint precisely when they share a or share b (the difference otherwise has a nonzero root). A spread must contain E0 because every graph lies off E0 on its nonzero points. Four pairwise disjoint graph planes must share b: if two have the same a but different b, any third compatible with both has that same a, with only three possibilities total. Hence exactly three spreads in such a profile.
* **Doubled quadratic:** the five F_4-lines are the entire profile, each with multiplicity three, giving exactly one spread.

In particular, when d=3, a covered z0 forces a quadratic shortening; if all seven shortening matrices are irreducible quartic, z0 is necessarily uncovered. This is stronger than treating five rank-two coset words as an unconstrained weight.

## 4. Exact marked local census (not a global exclusion)

The independent C++17 source [type3_zero_spread77.cpp](../sims/type3_zero_spread77.cpp) checks the normal form and rank distribution, the seven spreads, and the full left-right stabilizer of R. For each of seven possible images of I and each of 20160 left factors, the right factor is forced; testing the two other generators yields order 168 and a transitive action on the seven zero-weight cosets.

It enumerates the 1008 distinct carrier profiles using every A in GL(4,2) with A+I invertible; exactly **16** contain the marked spread (one doubled quadratic and fifteen cyclic quadratic-square profiles). It also checks that the A giving any fixed profile are exactly the orbit under A -> A+I and A -> A^-1, i.e. top basis changes. Thus a single representative suffices for the local lift test.

Fix one z0 representative, R4=R+<z0>. All marked R_x correspond bijectively to 3-spaces in the 12-space M_4/R4. Generate its 4095 nonzero quotient points by echelon reduction. Their 16-element cosets are counted exactly for rank one and each of the 35 rank-two image planes; include the five base rank-two words in R4. Enumerate lines, planes, and 3-spaces with profile caps and rank-one exclusion. A 3-space has unique basis formed by its least nonzero element a, its least element b outside <a>, and its least element c outside <a,b>; the code tests all seven quotient points and the required inequalities. Every rejected prefix is impossible by monotonicity of the caps.

| Profile type/count | Allowed lines each | Allowed planes each | Allowed 3-spaces each |
|---|---:|---:|---:|
| Doubled quadratic (1) | 1020 | 31,123 | 1266 |
| Cyclic square (12) | 1143 | 46,405 | 4474 |
| Cyclic square (3) | 1170 | 51,298 | 6592 |
| Total incidences | 18,246 | 741,877 | 74,730 |

These are **68,694 distinct 7-dimensional R_x**, with A2(R_x) between 7 and 15. The local top-lift condition has also been checked: in the graph-A quotient a lift is specified by a linear map h:R_x -> F_2^4 (28 bits), and for rank-two r with image E its class must not lie in E+A E. The code constructs a basis of the annihilator of E+A E; one nonzero functional gives a single parity equation, two give a disjunction of the three nonzero pairs. Exact Gaussian elimination plus branching checks feasibility. **All 74,730 profile/space incidences admit a local lift.** Thus local lift feasibility alone cannot remove this marked branch. This does not impose B, six other disjoint shortenings, a common top pencil or the shared global lift. No global existence or exclusion follows.

Reproduction: g++ -std=c++17 -O3 type3_zero_spread77.cpp -o check; ./check. The output ends with
    TOTAL profiles 16 allowed 18246 pairs 741877 threes 74730 distinct 68694 lifts 74730
The full output is deterministic. The Lean source [ZeroSpread77.lean](../sims/ZeroSpread77.lean) checks the rank-one graph, full-rank R, sum identity and eight odd relations below (Lean 4.36.0-rc2, ordinary decide; not a formalization of the full analytic theorem).

## 5. New primal odd-relation constraint (analytic)

For every input point p with alpha(e)(p)=1, exactly seven rank-one words have alpha(q)(p)=0. In normal coordinates p=(u,1) their indices are (v,t=1+u.v), one for each nonzero v in F_2^3. Their sum in D is zero: sum vv^T=0, sum v=0 and sum (u.v)v=0. This is an odd relation, not merely a repeated quotient class.

Let tau:S -> T_H be the actual top assignment with kernel B and let p_lambda be A46's hyperplane correspondence. For a nonzero output covector lambda whose p_lambda satisfies alpha(e)(p_lambda)=1, the rank-one primal lift condition requires alpha(q)(p_lambda)=0 whenever lambda annihilates tau(d_q)(X); in that event the corresponding lift evaluation at p_lambda has value one under lambda. All seven eligible rank-one words therefore cannot be annihilated by the same lambda on their tops: the sum of the seven lift evaluations would be one, whereas their rank-one sum is zero and the lift correction is linear modulo the common bottom pencil (which lambda kills at p_lambda). Thus **each of these eight lambda permits at most six rank-one top annihilations**. This additional restriction applies before any exhaustive shared-lift search.

The strongest conclusion here is the normal-form/parallelism theorem and a marked-shortening reduction, not a resolution of dimensions two or three. Next use the seven spreads and the zero-weight dichotomy jointly with coherent shortenings and the common primal/dual lift. Independent review is pending.

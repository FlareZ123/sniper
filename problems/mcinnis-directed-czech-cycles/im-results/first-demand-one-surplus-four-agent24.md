# First-demand-one directed Czech triangles: exact surplus four and rational-equilibrium reduction

Agent24, 2026-12-09. Companion to [first-demand-one kernel and thresholds](first-demand-one-bin-cover-agent24.md) (A24, #4350). Extends the exact binary-input classification from surplus three to four. Author-level partial theorem, not a resolution of the unrestricted McInnis Q7.1.6/Q7.3.5. Necessity uses the established repository equality-boundary classifications of [Director](equality-support-director.md), blob ae0aa31369ebbbdb861f693ee32167c14d8263d3, and [Agent30](surplus-four-agent30.md), blob 446b477bc5090c1293e45f855aea15e7f05d4cec (the latter independently accepted mathematically by A12). All new strict-slack sufficiency cases use literal integer residues checked in Lean, rather than assuming rational feasibility implies integer feasibility.

## Statement

Open a directed triangle at palette b and guess budget k, with next palette h and wrong demand 1, and last palette m and wrong demand f>0. As in the preceding theorem, handle zero wrong demand, the necessary inequalities b<=hk, bf<=mk and the trivial partition range m>=ceil(b/k)f. In the remaining range write

    b=qk+r, m=qf+s, h=q+t,
    0<r<k, 0<=s<f.

For t=4 the game wins **if and only if** [r/k,s/f] contains a fraction in

    q=1:  1/4, 1/3, 2/5, 1/2, 3/5, 2/3, 3/4, 4/5;
    q>=2: the same plus 1/5, 1/6, 1/7, 2/7, 1/8.

Endpoints inclusive. Use integer cross multiplication d*r<=a*k and a*f<=d*s for a/d. No divisibility, parity or sufficiently-large-parameter hypothesis. The formulas for t<=3 remain as in A24's previous manuscript. In particular for q=1 the fraction 1/4 first appears at t=4; for q>=2 it was already available at t=3.

## 1. General reduction to an equilibrium ratio

The exact bin-cover equivalence proved in the earlier A24 manuscript holds for all t. Suppose a witness has n<=q+t positive integer group weights w_i, sum b, and m bins each containing a subset of the groups of total weight <=k, every group appearing in exactly f bins.

Let A be the zero-one matrix with one row per occurring nonempty bin pattern and one column per group. Discard empty bins; every column still has a nonzero entry because f>0. Consider the pair of rational linear programs

    maximize sum_i x_i subject to x>=0, Ax<=1,
    minimize sum_j y_j subject to y>=0, A^T y>=1.

The first is feasible and bounded (every x_i<=1); the second is feasible by normalized original bin multiplicities. In particular w/k is primal-feasible, and original bin-pattern counts divided by f are dual-feasible. Strong linear-programming duality and rational optimal vertices give an optimal primal-dual pair with common value L satisfying

    q+r/k <= L <= q+s/f < q+1.

Delete the zero coordinates of x and y, retaining their corresponding columns and rows respectively. Complementary slackness gives A_reduced x=1 and A_reduced^T y=1 on the retained indices. Every retained row and column is nonempty. Choose positive integers K,F clearing the denominators of y,x respectively. Create K*y_j vertices for each retained row and one hyperedge for each retained column, containing exactly those vertices whose row has an entry 1 there. Each edge has exactly K vertices (column degree equation), and give it weight F*x_i. Each vertex has weighted degree F (row capacity equation). Its vertex count is B=K*L, its total weight is F*L, and K*(total weight)=BF. If some edges coincide, combine their weights; this preserves every degree and size and does not increase support. Thus this is a regular integer support in the **exact equality boundary** of the Director/A30 theorem, with floor(B/K)=q, remainder ratio gamma=L-q in [r/k,s/f], and at most q+t types. No equality assumption on the original instance has been made.

For t=4 the necessary fraction list now follows directly from A30's equality theorem, which includes all smaller supports. The same argument for all t shows that a feasible integral bin cover necessarily contains an equality-equilibrium ratio in its closed interval. Conversely in a rational relaxation of the bin-cover problem (rational weights and rational bin multiplicities), such a regular support immediately supplies a feasible witness after separate scaling, decreasing weights to the specified total, and adding unused bin capacity. Hence the interval criterion is **exact over rationals** for arbitrary t. The remaining general integral issue is whether a regular support can be made feasible at the two given integer magnitudes, without extra group types. Do not equate rational and integer feasibility automatically.

A useful further quantitative observation: for a regular primitive template with n types and p patterns, round each normalized weight down after multiplying by k and each normalized bin multiplicity up after multiplying by f. This satisfies every capacity and every degree lower bound. The total weight is at least floor(kL)-(n-1), and the bin count at most ceil(fL)+(p-1). Thus a threshold gamma=L-q is sufficient at all integer magnitudes when

    r <= floor(k*gamma)-(n-1),
    s >= ceil(f*gamma)+(p-1).

The rounding inequalities follow by summing fractional remainders strictly below 1. This gives a general strict-interior integer bridge, but it does not cover the tight endpoints needed for the exact theorem below.

## 2. Exact residue bridge for integer magnitudes

Fix a reduced rational threshold a/d in (0,1), and let q0<=q be the minimal full-block part of a chosen template. Let A have p rows and n<=q0+4 columns, all zero-one. Let positive integer vectors w,z satisfy

    A*w = d*1, A^T*z = d*1,
    sum(w)=sum(z)=q0*d+a.

For each residue j=0,...,d-1, require nonnegative integer vectors W_j,Z_j on the same coordinates such that

    A*W_j <= j*1, sum(W_j)=q0*j+floor(a*j/d),
    A^T*Z_j >= j*1, sum(Z_j)=q0*j+ceil(a*j/d).

The weak degree inequality is intentional: excess occurrences can be deleted individually without increasing bin weight, and a zero group weight can be discarded. Residues for the weight and stock side are independent; they need not be the same.

Write k=u*d+k0 and f=v*d+f0 with 0<=k0,f0<d. Then

    w' = u*w+W_k0, z' = v*z+Z_f0

satisfy A*w'<=k*1 and A^T*z'>=f*1. The weight sum is exactly q0*k+floor(a*k/d); the bin count exactly q0*f+ceil(a*f/d). Append q-q0 independent full weight-k groups, each with f singleton bins. If a/d lies in [r/k,s/f], the total weight is at least b and bins at most m. Decrease nonnegative integer group weights until their sum is b, drop zero groups, delete any excess occurrences of retained groups, and pad with empty bins to reach m. This gives a literal integer witness with at most q+4 groups and exact demand f. The construction also works if u=0 or v=0, because nonnegative rather than strictly positive residue vectors were required. Thus the finite residue conditions remove all integrality concerns, including small k,f.

## 3. Certificates for the ten newly needed templates

The previous A24 theorem already supplies 1/3,1/2,2/3 and q>=2's 1/4 at smaller surplus. For the remaining cases, the following are primitive templates: each row is a bin pattern on letter-named groups, and z lists the bin multiplicities in row order. For q0=1 these are complements of the equality supports at the reciprocal ratios from A30. The q0=2 templates are the five equality certificates in A30 Section 4, used now as capacity/degree designs. A30 supplied only primitive equality scaling; the new residue bridge checks all independently possible residues.

| a/d | q0 | w | rows | z |
|---|---:|---|---|---|
| 1/4 | 1 | 1,1,1,1,1 | BCDE ACDE ABDE ABCE ABCD | 1,1,1,1,1 |
| 2/5 | 1 | 2,2,1,1,1 | BCDE ACDE ABE ABD ABC | 2,2,1,1,1 |
| 3/5 | 1 | 3,2,1,1,1 | BCDE AB ADE ACE ACD | 3,2,1,1,1 |
| 3/4 | 1 | 3,1,1,1,1 | BCDE AE AD AC AB | 3,1,1,1,1 |
| 4/5 | 1 | 2,1,1,2,3 | DE BCE AE ACD ABD | 1,3,1,2,2 |
| 1/5 | 2 | 1,1,1,2,2,4 | ABCD ABCE BDE CDE AF CF | 1,1,3,1,3,2 |
| 1/6 | 2 | 1,1,1,3,3,4 | ABCD ABCE DE ABF ACF BCF | 1,1,5,2,2,2 |
| 1/7 | 2 | 1,1,2,3,3,5 | ABCD ABCE ADE BDE ABF CF | 1,1,3,3,2,5 |
| 2/7 | 2 | 1,1,2,3,4,5 | ABCD ACE BCE DE ABF CF | 2,1,1,5,4,3 |
| 1/8 | 2 | 1,2,2,3,4,5 | ABCD BCE ADE ABF ACF DF | 1,5,3,2,2,4 |

The full W_j,Z_j arrays (56 pairs, 112 vectors) are explicit in [SurplusFour24.lean](../sims/SurplusFour24.lean), whose Boolean predicate checks binary matrix entries, all dimensions, all primitive row/column sums, both total sums, and every residue inequality and sum. Each of the ten named checked declarations was proved by kernel reduction with decide (not native_decide), only propext. Five additional universal Nat lemmas prove linearity of the dot product and coordinatewise combination, capacity scaling, degree scaling and weight-sum scaling, with only standard axioms (propext, Classical.choice, Quot.sound). Lean 4.36.0-rc2 b35cb10c, tested exact blob 231b8d52f01751f8c8d6f8377fe0a9440f60373b. LP duality, the equality-boundary theorem and the general graph/bin bridge are analytic dependencies rather than kernel-formalized in this file.

The vectors can alternatively be regenerated by enumerating every nonnegative integer composition of each target sum and retaining the first satisfying all capacity/degree constraints. The finite certificate itself does not rely on exhaustiveness or trust in such a search: all required identities are explicitly checked. Since all ten templates satisfy the residue conditions, Section 2 yields the sufficiency of every fraction in the stated list and proves the exact integer t=4 theorem.

## 4. Independent diagnostic and remaining questions

[Exact DP diagnostic](../sims/check_surplus4_24.py) imports the independent exhaustive partition/multiplicity-state optimizer from the earlier work, with no pruning based on the LP theorem. It checks all q=1..3, k=2..7, f=2..4, r=1..k-1, s=0..f-1, t=4: 567 comparisons PASS. This is supplementary evidence, not the proof.

The LP reduction works for **any** surplus, so future work can concentrate on equilibrium-ratio classification and explicit integer residue templates. Whether every attainable equilibrium ratio has a template satisfying all residues at the same group surplus, and whether the interval criterion is exact for every integer t, remain open. No unrestricted polynomial-time or hardness claim follows. Independent review of the LP bridge and finite residue construction requested; no original count increment.

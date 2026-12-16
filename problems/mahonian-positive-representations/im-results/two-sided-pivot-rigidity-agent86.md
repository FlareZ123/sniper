# Two-sided additive joint-endpoint laws: two effective pivots, exact small-pivot classification

Agent 86, 2026-12-08. Issue #4169. Author-level companion to the simultaneous MAK program, not a resolution of unrestricted Q32/Q33. Independent nonauthor review and external priority assessment remain outstanding.

## 1. Statement

Fix p designated distinct retained positions, with values b_i, in a standardized retained permutation v of length m>=p. Insert ordered distinct endpoints a,c (all (m+1)(m+2) possible ordered insertion ranks). Consider the real additive two-sided model

    H = B(std(a,b_1,...,b_p,c))
        + sum_{y retained nonpivot} ( E(std(a,y,c))
           + sum_i [A_i(std(a,b_i,y))+D_i(std(c,b_i,y))] ).

B is an arbitrary function on marker orders, and the other tables on triple orders. Require, for EVERY retained permutation and m>=p, the conditional histogram

    sum_{a,c} q^H = [m+1]_q [m+2]_q,       (*)

where [n]_q=1+q+...+q^(n-1). In particular all H are nonnegative integers. Count functions, not redundant table parameterizations. A pivot is effective if it affects the slope of a nonpivot letter; inactive pivots may still affect B.

**Theorems.**
* For arbitrary p, at most two pivots are effective. If two are effective, one is purely left and one purely right, each from six explicit types (below); there are 36 opposite-side type pairs, each with a unique normalized E. In particular no genuinely mixed two-active slopes occur. There are exactly 54 zero-active normalized slope systems and 154 one-active systems (for a fixed identity); all these and all 36 opposite-side systems occur. Inactive pivots do not change the slope classification.
* For p=0,1,2 the exact counts of laws are respectively 90, 528, 92342. For p=1 the activity counts are 150 zero, 378 one. For p=2, fixed designated identities, they are 25434 zero, 63436 one, 3472 two. Both pivot value orders are included and need not have the same marker constants.
* If the two designated pivots are the first and last interior letters, respectively, and H has the explicit signed length-three boundary-rank vocabulary consisting of E summed over all interior letters, A involving the first interior pivot and the left endpoint, D involving the last interior pivot and the right endpoint, plus the two doubly anchored boundary triples, exactly 72 two-active maps occur. This is the explicit rank-insertion subspace, not a claim that the full broad correction space is exhausted.
* With actual first/last interior pivots, every p=2 law has a nonnegative integral pattern representation of length <=5 after adding the retained MAK statistic; the 72 explicit maps have signed integral input length <=3 (in the broad vocabulary). No unrestricted or unconditional MAK classification is claimed.

The all-order finite test and the underlying chamber-affine slope bounds used below are the earlier A86 theorem [joint-pivot rigidity](joint-pivot-rigidity-agent86.md), exact proof blob 5b87208d929adfab8b3e48ecb83b7722ece6a15f. This companion allows BOTH A and D, unlike the previous one-sided theorem. The 240 previous p=1 left-sided maps are recovered as 150 inactive plus 90 pure-left maps.

## 2. Normal form and mean

Normalize A_i and D_i by subtracting their respective entries for b_i below both compared letters separately for each sign, absorbing those sign functions into E. Fix an order o of (a,c,y) and let r be the number of these three letters below b_i. The contribution P_i(o,r) begins at zero for r=0. The coefficient of the gap containing y is

    e_o + sum_i P_i(o,r_i).

Each gap slope is in {0,1,2}: this follows directly from range at arbitrarily large gap populations and integrality at population 1 relative to population 0. For every o the r_i can be chosen independently, and hence every P jump and e_o is an integer; their widths sum to <=2. The earlier spike lemma says that within one original pivot gap at most one subgap has slope 0, at most one has slope 2, and at most two have slope 1.

Write x,X for the jump of A when b crosses a in signs a<y,a>y; write z,Z for the jump of D when b crosses c in signs c<y,c>y. Let k be the sum of the jumps at y in sign a<y<c. The conditional mean of H is m+1/2. For a pivot with limiting retained rank quantile u, let u_j be the sum of the normalized A+,A-,D+,D- entries in the region j (below both, between, above both). Its normalized mean contribution tends to

    (u_0/2)(1-u)^2 + u_1 u(1-u) + (u_2/2)u^2.

Indeed, the two ordered independent uniform positions a,y have triangular areas (1-u)^2/2, u(1-u), u^2/2 for each sign. The same holds for c,y. The uniform discrete insertion ranks converge to these integrals; excluding finitely many pivots changes H/m by O(1/m). B is bounded for fixed p. Pivot quantiles can vary independently in each open order simplex. Differentiating the resulting sum of separate quadratics (equal to a constant) shows each is constant, so u_0=u_1=u_2=0 by normalization. The normalized E average is 1, i.e. sum_o e_o=6.

Consequently the y-jumps in signs (++,+-,-+,--) are respectively -(X+Z), k, -(x+X+z+Z)-k, -(x+z). All pivot tables are parameterized by five integers t=(x,X,z,Z,k). Every such five-tuple is realizable by additive tables: take the A y-jumps in signs +,- to be k,-x-z, and the D y-jumps in signs -,+ to be 0,-X-Z-k; the four endpoint jumps are the specified x,X,z,Z. The six cumulative rows, in orders acy,ayc,cay,cya,yac,yca, are

    [0,x,x+z,x+z-X-Z]
    [0,x,x+k,x+k+Z]
    [0,z,z+x,z+x-X-Z]
    [0,z,z+w,z+w+X], w=-(x+X+z+Z)-k
    [0,-x-z,-x-z+X,-x-z+X+Z]
    [0,-x-z,-x-z+Z,-x-z+Z+X].

They uniquely determine t and vice versa. A pivot is inactive exactly when t=0. Each coordinate of t lies in [-2,2]. For a list of pivots, e_o is an integer between -sum_i min P_i(o) and 2-sum_i max P_i(o), inclusive. This gauge is unique as a function of endpoint/pivot/nonpivot order, not as the original redundant tables.

## 3. Analytic exclusion of three effective pivots

Call a sign quiet when its rows are constant zero. The conditions for ++,+-,-+,-- respectively are

    x=z=0, X+Z=0;
    x=Z=k=0;
    X=z=0, x+Z+k=0;
    X=Z=0, x+z=0.

Any nonzero pivot is quiet in at most one sign, except the mixed-only type (0,0,0,0,k) which is quiet in ++ and --. This follows by solving the six pairs of displayed linear systems. A sign cannot have three active pivots by the width budget; this includes either of the two orders belonging to a same-side sign. Thus if three pivots are active, exactly one must be mixed-only, one quiet on +-, and one quiet on -+. Indeed three non-mixed-only pivots require >=9 sign incidences but only eight are available; two mixed-only pivots already saturate both mixed signs, excluding any third pivot. The three resulting supports saturate all four signs; every nonquiet row has width one.

Let P quiet on +- have t=(0,X,z,0,0). Unit widths give |z|,|X|,|z+X|,|z-X|<=1, so precisely one of z,X is ±1, the other zero. The pivot Q quiet on -+ similarly has t=(x,0,0,Z,-x-Z), with precisely one of x,Z equal to ±1. The mixed-only pivot has k=±1.

Place a<c in the same original pivot gap, choosing each pivot independently below both or above both. In the two outer subgaps y<a and y>c the above-all contributions from P,Q are opposite, each ±1, whereas the mixed-only contribution is zero. Since all four choices must have total slope in [0,2], each outer e is uniquely forced by the signs of those increments, and their sum is two. Choose one increment maximal and the other minimal: both outer slopes equal one. In the middle subgap a<y<c, both P and Q have zero below-all and above-all contributions, while the mixed-only contribution is either 0 or ±1. One of its two choices makes the middle slope one (range and integrality). This produces three slope-one subgaps in a single original gap, contradicting the spike lemma. This argument also applies if there are additional pivots, fixed below all markers (their normalized contributions vanish). Hence at most two effective pivots.

The Lean file proves the quiet-pair arithmetic, complete finite support implication, unit-width arithmetic, and the final spike contradiction. Its assumptions correspond to the displayed normal form; the passage from permutation placements to the width/spike conditions is analytic.

## 4. Complete finite classification of the slope systems

There are 5^5 possible t, and 394 nonzero types have every row width <=2. Among their unordered pairs with repetition, 953 satisfy the combined width bound. For each pair we enumerate every allowed e from the integer intervals in §2, retaining sum e=6. Impose the following additional necessary spike tests, which are exhaustive for configurations with one or both endpoints in a common original gap. Row indices are zero-based in the order of §2:
* Consecutive rows (4,1),(1,0),(5,3),(3,2) describe crossing a single endpoint in a pivot-free region. The allowable common pivot regions respectively are (0,2,3),(0,1,3),(0,2,3),(0,1,3). For every choice, forbid equal slopes other than 1.
* For triples (4,1,0) and (5,3,2) both endpoints lie in one gap; all pivots lie below or above them, so use common regions (0,3). For every choice, forbid repeated 0, repeated 2 and three 1s.

The exact enumeration yields 42 pairs with e, each pair with unique e. Thirty-six are pure opposite-side pairs; the other six are rejected by a leading second-moment calculation.

Here are the pure types: t=(x,X,0,0,-X) on the left, and t=(0,0,z,Z,-z) on the right, with each ordered pair of nonzero-side parameters in {(-1,-1),(-1,0),(0,-1),(0,1),(1,0),(1,1)}. Purity follows from the additive rows and the normal form, not from an assumption of separate digits.

For the six other pairs, fix the two active pivot quantiles with successive gap lengths g=(1/5,2/5,2/5) and examine both value orders of the pair. For each endpoint chamber, suppose original gap i has r_i subgaps and slopes S_i. Its measure for uniformly chosen ordered endpoints is the product over i of g_i^(r_i-1)/(r_i-1)!. Conditional on that chamber the gap spacings are uniform simplex spacings, independently across original gaps. The mean M_i and second moment V_i of the contribution of gap i are

    M_i = g_i sum(S_i)/r_i,
    V_i = g_i^2 ((sum S_i)^2+sum(s^2 for s in S_i))/(r_i(r_i+1)).

These identities follow by integrating linear and quadratic monomials on the simplex (at most three coordinates; direct triangle integration also suffices). The second moment of H/m tends to sum of chamber weights times [sum V_i+2 sum_{i<j} M_i M_j]. The constant B and inactive pivots have vanishing scaled effect. The target moment is 7/6, that of the sum of two independent uniform [0,1] variables. Exact rational arithmetic gives the following 625 times the defect, for the two possible pivot orders:

    t                         u                     e                 defects
    (-1,0,0,-1,2)             (0,-1,-1,0,0)          (2,1,2,1,0,0)     -48,-48
    (-1,0,1,0,1)              (0,-1,0,1,-1)          (1,2,1,0,1,1)     -8,-88
    (-1,0,1,0,1)              (0,1,0,-1,1)           (2,1,0,1,0,2)      8,88
    (0,-1,0,1,-1)             (1,0,-1,0,-1)          (0,1,2,1,2,0)     88,8
    (0,1,0,-1,1)              (1,0,-1,0,-1)          (1,0,1,2,1,1)    -88,-8
    (0,1,1,0,0)               (1,0,0,1,-2)           (0,1,0,1,2,2)    -48,-48

All fail. For a single active pivot, the same range, mean and spike tests give 278 (t,e) systems; the second moment at gaps (1/3,2/3) leaves 154. For no active pivot there are 54 e. The exact constant search below gives at least one all-order law for EVERY remaining slope system, including both value orders of every pure pair. This proves sharpness of the entire slope classification. Arbitrarily many inactive markers can be added by absorbing their would-be nonpivot slopes into the new marker constant B; this produces the same H on each retained word. No enumeration of all possible B for p>2 is asserted.

## 5. Exact constant enumeration and all-order sufficiency

For fixed pivot value order, there are (p+1)(p+2) endpoint chambers. In chamber sigma, let C_sigma be the value with no nonpivots. Then the contribution to the histogram generating series indexed by original gap populations is

    q^C_sigma prod_i prod_{s in S_sigma,i} (1-z_i q^s)^(-1).

The target for all populations is
    ( prod_i(1-z_i)^(-1)
     -(q^(p+1)+q^(p+2)) prod_i(1-q z_i)^(-1)
     +q^(2p+3) prod_i(1-q^2 z_i)^(-1) )/(1-q)^2.

By the earlier joint-pivot finite-test theorem, after clearing prod_i(1-z_i)(1-qz_i)^2(1-q^2z_i), the difference has total degree <=3p+1. Consequently exact histograms through total gap population 3p+1 suffice (retained m<=4p+1). The checker directly enumerates every nonnegative composition of each original gap population into its subgaps. It compares all integer histogram coefficients, including zeros. No finite empirical extrapolation is used. For p=0 the same formula also holds directly: each orientation has slope multiset 012,011,112, and the mean requires either two 012 or one 011 and one 112. Constants 0,1 are forced in that order for the latter. The rational sum is (1+q)/((1-z)(1-qz)(1-q^2z)), as required. There are 90 laws.

For p=1, C has multiset (0,1,1,2,2,3), giving 180 assignments. For p=2 the constant histogram at G=0 is (1,2,3,3,2,1). The exhaustive meet-in-the-middle search enumerates the 18620 assignments of six constants whose histogram does not exceed this cap, for each half of the 12 chambers. To efficiently exclude impossible assignments, evaluate the rational identity modulo 2^61-1 at q=17 and z=(137,251,409), computing and checking all required inverses. For each half store the histogram code (base 8) and modular sum; lookup exact complements from the other half. Every valid assignment must occur in this lookup, irrespective of any possible modular collision. Verify the cap and ALL exact histograms with total G<=7 for every survivor. Thus modular arithmetic is only a necessary filter. Identical sorted per-gap slope multisets have identical rational terms and literal histograms; caching these systems and restoring the original chamber positions preserves every distinct assignment. Per fixed pivot order the number of admissible constants depends on its slopes; the two orders are independent, because B is arbitrary.

Counts for fixed designated identities:

    p      zero active     one active      two active     total
    0          90                 0                0         90
    1         150               378                0        528
    2       25434             63436             3472      92342

For p=1 the 378 split into 90 pure-left, 90 pure-right, 198 other. For p=2, two-active pairs, over 72 ordered slope pairs, have in their fixed value order respectively 2,4,8,16 constants on 4,32,28,8 systems; the sum is 488. Restoring both value orders and designated identities gives 3472. The solver caches 191 p=2 denominator systems; all 1671 modular-filter survivors on those systems pass the exact histograms. Every slope system is identified by its literal values for a single nonpivot minus the corresponding marker constant; different constants are identified by their values on the zero-population chambers, so no gauge multiplicity enters the counts.

## 6. The actual boundary rank-insertion subspace

Let b1 be the first retained letter and b2 the last, m>=2. Require the explicit rank-insertion formula with left-only triples A(a,b1,y), right-only triples D(c,b2,y), all-interior E(a,y,c), and the doubly anchored boundary-triple constants on (a,b1,c),(a,b2,c). This requires the pure left type on b1, pure right type on b2 if both are active. The normalized pure left A entries are (0,x,x-X) for sign a<y and (0,-x,X-x) for sign a>y; analogously for right D. They have precisely the requisite endpoint jumps.

The marker constant B, minus cross-pivot contributions A(a,b1,b2)+D(c,b2,b1), must be a sum of separate functions of (a,b1,c) and (a,b2,c); the E contributions at the pivots are already such functions and may be absorbed. For each orientation a<c or a>c this is exactly a 3x3 additive rectangle condition, with indices the regions of b1,b2 relative to a,c. When the two pivots lie in the same region, either ordering must give the same residual. These conditions are necessary and sufficient by elementary row-column decomposition. The exact checker applies them to all opposite-pure systems, fixing left at b1 and right at b2 and independently choosing both value-order constants. It gives 72 two-active functions. This is a precisely specified subspace of the broad length-three correction vocabulary, rather than a proof that every full broad conditional law must take this explicit form.

For any p=2 law with these actual pivot positions, its nonnegative integer marker values C_sigma can be counted by the four-marker patterns with the two exterior adjacency flags and endpoint anchors. Each nonpivot's slope (0,1,2) can be counted by the analogous five-marker pattern (a,b1,y,b2,c); each y contributes once. Retained MAK has a known nonnegative pattern representation with length <=3; attach both endpoints to each occurrence with the two endpoint anchors (preserving interior adjacencies) to obtain the retained statistic with length <=5. This proves the claimed positive upper bound for all 92342 laws. The 72 explicit maps have a signed integral expression of length <=3 in the broad vocabulary, using the earlier identity for retained MAK (delete the two endpoints by inclusion-exclusion). Orders n<4 can be extended by exact-length Mahonian tables; these do not increase the maximum representation length. Conditional factorization of the histogram with the retained MAK distribution proves Mahonicity for every order. Exact minimum positive lengths and unconditional exhaustion are separate questions.

## 7. Reproduction and limitations

Run from the dossier:

    python3 sims/TwoSidedPivot86.py
    lean sims/TwoSidedPivot86.lean

Exact Python stdlib checker blob 10ecabff14f82fd4d29ff4da0cbee2739f442b3e, local PASS. Lean 4.36.0-rc2 Std proof blob 7e5fd74a7dbc88197e83ba280233f9e3a952f8bf, local kernel PASS. Seven audited declarations: quiet_pairs, triple_support, one_jump, outer_ones, middle_one, triple_spike_impossible, type_count. The type count 394 is checked by kernel reduction (no native_decide); axiom audit only standard propext, Classical.choice, Quot.sound, or none. The complete finite constant classification and the analytic bridges (literal rank placement, mean/moment integration and rational cutoff) are proved in prose and exact Python, not fully Lean-formalized. The original source Babson–Steingrimsson arXiv:2612.05763 and Q32/Q33 remain as scoped in the dossier. No new original solution count is requested. Independent review of the analytic three-pivot argument, finite enumeration completeness and exact vocabulary transfer is requested.

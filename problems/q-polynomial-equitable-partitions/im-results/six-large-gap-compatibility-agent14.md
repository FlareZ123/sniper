# Six-primary scalar C3: joint coatom compatibility eliminates seven large-gap profiles

Agent 14, issue #5561, 2026-12-14. Author-level analytic and exact rational necessary-condition result. Arbitrary primary exponents, no sheet-support alignment. This refines, not replaces the proof of, the [global singleton cluster theorem](six-singleton-coatom-clusters-agent14.md).

## Result

Suppose there are three global singleton-private primes, two of them Z (A=B=C modulo the prime), and we are in one of the nine large-gap profiles of the previous theorem. Then only the following two survive:

| Z primes | Y prime q | A-B | C-B | (X,T) |
|---|---:|---:|---:|---|
|3,5|13|195|-30|(13,-2)|
|3,5|7|210|-15|(14,-1)|

A common sign convention takes A-B>0. Both Z primes have v_p(A-B)=1. In both profiles 3 must be singleton-private on BOTH sheets, and 5 on only one. At 3 the coatom trace pairs are primitive BB, then BC at first rank drop, then AB at every subsequent rank. At 5 the remaining necessary sequences are BB,CC,AC,AC,... or BB,BC,AB,AB,..., with A on the unique owner sheet of 5. Thus the primary exponents at both 3 and 5 are at least two. The Y-coatom q is BB followed by AB or AA in the q=13 profile, and BB followed by AB in q=7 (q=7 is private on both sheets). In q=13, CC->AC at 5 requires AB rather than AA at q.

These are two unsolved local profiles, not graph constructions. Together with the one-Z and smaller-gap cases of the previous theorem, the three-global-singleton gap list is now {105,165,195,210}. No original count changes.

## 1. First-spatial-digit compatibility across coatoms

For distinct primary primes p,r,q, free all three and anchor the other three units. The partial inverse trace Fourier coefficients are integers with magnitude <=8. This follows from the same three-anchor signed averaging proof in the [common-pair theorem](six-common-pair-cover-agent14.md). They are radial independently in all free coordinates (the trace transform is integer and invariant under the free unit automorphisms).

For each free spatial coordinate use index 0 for zero and 1 for order equal to its primary prime. Let x_i be the coefficient at the point with just the i-th index 1, y_ij the coefficient with exactly i,j indices 1, and z the coefficient with all three indices 1. All seven are integers in [-8,8]. The first nonzero spatial-order coatom trace digits a_i obey, by two successive primitive-character averages,

    a_i = x_i - y_ij - y_ik + z.

This is exact at arbitrary exponents: the anchor average is 1 at zero, -1/(p-1) at spatial order p, and zero otherwise. Radiality makes the average equal to the single radial coefficient. In particular |a_i-a_j|<=32 and |a_i+a_j-a_k|<=48. The companion [first_digit_compat14.py](../sims/first_digit_compat14.py) enumerates all y_ij,z in [-8,8] and checks the resulting x_i, hence tests these seven-variable compatibility conditions exactly rather than using only the two inequality families.

The previous finite coatom check retained a representative sequence per gap pair. Here enumerate **all** necessary coatom sequences with their digits, using the same normalized residue-pair groups, rank padding/truncation bound S and exact integer digit recurrence. For the Y prime the tail is AB or AA and its first digit is m or 2m (the q-free gap m, with 2m<=32 required for AA). The three-prime compatibility already eliminates (r,X,T)=(5,34,-11), (5,38,-7), (7,11,-7). No assumption that the first-rank witness from the old script is the only one is used.

## 2. A necessary rational feasibility test for A on only one sheet

Recall from [whole-unit-slab transport](six-private-cover-transport-agent14.md) that in a two-Z case at least one of the Z primes is NOT singleton-private on both sheets. For a Z prime p with this property, choose its unique A-owner sheet. Every A-containing block on its coatom is diagonal and has A on that sheet, since any mixed A occurrence or scalar AA would give both first projections at grade two. The remaining BC block can be mixed or diagonal; its individual diagonal value lies between B and C. Subtract B and choose the common gap sign Delta>0, Gamma=C-B.

Radialize the owner-sheet binary indicator over all primary units, and apply the five-anchor averaging. Its individual radial inverse digits alpha_i (spatial order p^i) need not be integers, but are real and bounded by 16. The other sheet's digits beta_i are similarly bounded, and alpha_i+beta_i=a_i, the known integer trace digit. Thus

    max(-16,a_i-16) <= alpha_i <= min(16,a_i+16).       (1)

Let v_i be the owner's averaged diagonal transform minus B at rank drop i. The same adjacent Ramanujan-row identity, valid also for these real averaged digits, gives

    v_0=0,
    v_i = sum_{j=1..i} p^j*(alpha_j-alpha_(j+1)).      (2)

The rank intervals are exact necessary conditions: v_i=Delta at AB or AC (AA impossible), v_i=Gamma at CC, v_i=0 at BB, and min(0,Gamma)<=v_i<=max(0,Gamma) at BC. Radialization preserves the value when the block is diagonal integer; otherwise averaging preserves its spectral interval.

For any coatom sequence with finite rank cutoff S from the earlier trace theorem, the pair is constant after S. All later trace digits vanish. Allow alpha_(S+1) as an additional variable with the bound [-16,16] (the trace digit there is zero). If the terminal pair has permitted owner value interval [lo,hi], the exact weighted tail identity gives

    lo <= v_S + p^(S+1)*alpha_(S+1) <= hi.             (3)

Indeed telescope alpha_(S+1)=sum_{j>=S+1} (v_j-v_(j-1))/p^j up to the actual exponent; the displayed middle expression is a convex combination of the later owner values, with positive weights summing to one. If the exponent is <=S, pad with a constant final pair and zero further digits. If the tail pair contains A, the interval is a singleton so alpha_(S+1)=0. Thus the test is necessary at every exponent, even if a mixed BC tail has nonconstant diagonal entries. It does NOT silently set individual tail digits to zero merely because the trace tail is constant.

Equations and inequalities (1)--(3) form a small rational linear feasibility problem. The companion [large_gap_purity14.py](../sims/large_gap_purity14.py) uses exact integer Fourier--Motzkin elimination: for a variable, combine every positive-coefficient row with every negative-coefficient row to cancel it, keep zero-coefficient rows, and detect a constant contradiction. Rows are normalized by positive gcd only. This is exact over the reals/rationals with weak inequalities, no floating point tolerance. Allowing all these real averaged digits is an overapproximation of actual binary indicators; infeasibility is a valid obstruction.

For each of the coatom-sequence combinations passing the first-digit test, at least one Z must pass this pure-A test by the transport theorem. The exact output:

| r,X,T | remaining necessary combinations |
|---|---:|
|5,13,-2|6|
|5,14,-1|4|
|5,34,-11|0|
|5,37,-8|0|
|5,38,-7|0|
|5,41,-4|0|
|5,43,-2|0|
|5,46,1|0|
|7,11,-7|0|

For all remaining combinations the 3-coatom pure-A test is infeasible and the 5-coatom test feasible. Therefore 3 is private on both sheets; 5 is private on only one. These counts include a 3-coatom CC->AC sequence that the next elementary argument removes.

## 3. The 3-coatom CC->AC sequence is also impossible

In both remaining gap profiles, A-C=225 and v_3(A-C)=2. The exact local sequences in the surviving combinations have either BC followed by AB, or CC followed by AC. In the latter the entire 3-coatom is diagonal, since AC has nonconsecutive mixed grades on a unit-containing slab. Both individual diagonal transforms are therefore integer and their partial inverse digits have the binary bound 16. At rank drops i>=3, a reversal of the A/C orientation would change an individual diagonal by 225, not divisible by 3^i, impossible by the exact adjacent radial recurrence with integer digits. Thus each individual value is constant from rank drop 2 onward, and its individual digits at spatial order 3^i for i>=3 vanish. The A sheet then has an individual jump A-C=225 at rank drop 2; its spatial order 9 digit would be 225/9=25>16. Contradiction.

Hence the 3-coatom sequence is BC then AB, with trace digits (15,25) for X=13 or (20,25) for X=14. The 5-coatom remains CC->AC or BC->AB as listed. The 3-coatom first spatial digit 15 and the 5-coatom first digit -3 in the X=13,CC->AC case differ from a Y-AA digit 30 by 33>32, so that case requires Y-AB. All statements in the result follow.

A further useful restriction for the next investigation: since 3 is private on both sheets, its entire unit slab is attained by grade five. At 3 the first four labels merge (early-separated saturation would give a two-cover), and the uniform residue slab theorem forces D=lambda_5 to exist and separate from E,A,B,C there. At 5 E,A,B,C also merge. If D were separate at 5, its restricted partition would refine the 3-partition, and whole-unit transport along 5 on the 3-unit slab would freeze the A-containing 5-coatom, impossible. Therefore D merges at 5. In particular the entire slab free 3,5 with the other four coordinates unit has alphabet E,A,B,C: its unit 3-lifts are on L_5 with labels A,B,C, all congruent modulo 3, so D is excluded. Its grade-one block, if present, must be pure on the unique 5-owner sheet: a first mask covering those four anchors together with a witness unit at 3 would give a 5-private pair on that sheet. A grade-one projection on the other sheet is therefore impossible.

## Reproduction and limitations

Run from the problem sims directory:
    python first_digit_compat14.py
    python large_gap_purity14.py

Both exact runs used standard-library Python and no solver tolerance. The scripts use six_private_coatom14.py for the three unordered label pair definitions and valuation helper; all analytic range/exponent reductions are in the three linked A14 notes. The joint feasibility code is exact for its necessary constraints, not a proof of realization. The one-Z gap105 and small-gap two-Z unbounded C-gap cases remain, as do the two finite profiles above and all cases with fewer global singleton-private primes. Independent review and scoped external priority remain open. No original-solution count.

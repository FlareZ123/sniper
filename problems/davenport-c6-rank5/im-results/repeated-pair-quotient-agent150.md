# Repeated compressed-pair exclusion in the nine-support branch

Agent 150, 15 December 2026. **Author-level conditional computer-assisted partial theorem.** This closes every remaining case in which two of the nine compressed ternary pair sums are equal, assuming the A49/A143 nine-support reduction and earlier exclusions of outside multiplicities 1--4 and the [five-outside rank-two case](five-outside-rank-two-agent150.md). It is not a solution of the original D(C6^5) question.

## Exact quotient and applicability

Write the original group as F2^5 x F3^5. A hypothetical length-27 atom in the nine-support branch has singleton binary types (3,5,7,8,10,12,14,16,17) and nine disjoint pairs, each pair having equal binary types. Every pair type is nonzero and avoids the mask 0000aa55. The nine pure ternary sums A are zero-free and their signed subset-sum coefficient function is q_A(t)=1+beta(t), with beta nonzero and beta(sum A)=1.

If two indexed terms are equal to a, then a is nonzero. The group-algebra factor (1-X^a)^2=1+X^a+X^(2a) over F3 is invariant under translation by a. Hence q_A is invariant under translation by a, giving beta(a)=0. The whole removed pair sums a,a have literal subset sums equal to L=<a>. Project the other seven sums to Q=F3^5/L, a four-dimensional ternary space. They form a zero-free sequence E: a nonempty projected zero subset would have a sum in L and could be canceled by a subset of a,a, contradicting zero-freeness of A. They span Q, because a zero-free sequence in F3^3 has length at most six (the elementary augmentation-ideal bound). Summing convolution coefficients along the removed saturated line shows that q_E=1+beta_bar. In particular beta_bar is induced by beta, and the number m of beta-nonzero sums is unchanged.

Remove the four actual endpoints corresponding to the two equal sums. The other 23 actual positions C, projected to F2^5 x Q, form a genuine minimal zero-sum sequence. Their projected total is zero. Any proper nonempty projected zero subset could be canceled using a subset of the two removed whole pairs, giving a proper nonempty original zero subset (it still omits at least one of the retained 23 positions). Thus the quotient is an atom, not merely a coefficient relaxation.

For m=5, after the earlier rank-two exclusion, the four kernel sums span rank three (rank four is impossible with a repeat), so the two surviving kernel terms project to independent vectors. For m=6, the single surviving kernel term must be nonzero by zero-freeness of E. For m=7, no kernel terms survive. A repeat cannot occur for m=8 or 9. The earlier cases m<=4 have already been excluded conditionally. Thus the relevant quotient classes have m>=5 and kernel terms independent.

## Independent seven-term class census

Normalize any four independent indexed terms to the unit vectors; the three extras are ordered base-three codes x<=y<=z in [1,80]. The normalized sequence is zero-free iff each nonempty subset of its three extras has at least one coordinate 1: a vector all of whose coordinates are 0 or 2 is canceled by a subset of the four basis terms. This tests all seven masks of the extras, with multiplicity. For each new normalized representative enumerate every four-position basis and all 24 orders, express the remaining terms in that basis, and sort their codes. The visited-set closure is exactly the GL(4,3) multiset orbit (any map between normalized representatives sends some ordered basis to the four unit vectors). This is an independent direct enumeration, not an assumption of the earlier 3,044-orbit census.

The program repeat_classes.cpp verifies all 18,932 zero-free normalized triples, 80 orbits and the coefficient identity q_E=1+beta_bar. It retains precisely 28 quotient classes: 12 with m=5 and kernel rank two, 3 with m=6 and rank one, 13 with m=7 and rank zero. Their negative literal holes number 8--10. The optional repeat_count.py separately maps the old nine-term census to this theorem: 267 new m=5, 48 new m=6, 289 new m=7 orbits, total 604 beyond the rank-two closure. The independent small census is sufficient for the exclusion even without those original-orbit counts.

## Complete projected atom search, with exact exterior prefilter

Let E=(e_i) be one projected class. For each of the seven binary-zero core four-blocks choose its ternary sum from Q minus (-Sigma(E)). The incidence matrix J of these blocks is invertible over F3; the inverse entries are 1 on incidences and 2 otherwise (the program verifies the matrix product). Consequently each of the h^7 assignments determines the seven core labels uniquely. Enumerate all assignments modulo the 168 GL(3,2) core actions preserving the allowed binary types; mark complete orbits on the seven block positions. The exterior labels u,v at binary types 16,17 satisfy u+v=-sum E-sum core. Their swap is a binary linear automorphism fixing the core, so retain u<=v in the chosen vector encoding.

The following exact prefilter avoids enumerating every outer assignment. Let K_s be the subset sums of the seven core labels whose binary XOR is s in the interior space F2^4; h=1 is the XOR of the full core. Let T_i=Sigma(E with i omitted), and D_(i,s)=Q minus (-(K_s+T_i)). Write x+y=e_i for the two actual endpoint labels of projected pair i. If the common binary type is an allowed interior s, its single split is feasible iff x,y both belong to D_(i,s). Indeed a cancelling subset of the retained nine singleton positions either omits both exterior positions or includes both, and complementation relates the two tests. If the common binary type is 16+s, exactly one exterior position is selected; the two tests reduce by complementation to x+u,y+u in D_(i,s). Since 2u=-u in characteristic three, this is equivalent to u in e_i-D_(i,s)-D_(i,s). Conversely any representation of u in this set gives the pair x,y by subtracting u from the two witnesses; both sums and cancellation constraints hold. Taking the union over allowed types and intersecting over all seven indexed pairs is therefore an exact single-domain test on u. The arithmetic identities are Lean checked coordinatewise.

For each surviving u reconstruct the full single domains from literal subset sums, asserting each is nonempty. For any nonempty index set I of split pairs let H_I(g)=Q minus (-(S_g+Sigma(E outside I))), where S_g is the literal subset sums of all nine singleton positions of XOR g. Every choice of one endpoint from each pair in I must have its sum in H_I(XOR of their types). Check all two-pair combinations by arc consistency, then exhaust all remaining joint choices by DFS. This enumerates every possible projected atom, and the later fiber computation separately verifies exactly two projected zero masks for each emitted 23-position sequence. The algorithms use exact integer/bitset arithmetic, not random search.

| Outside m | Quotient classes | Core representatives | All single domains | All simultaneous splits |
|---:|---:|---:|---:|---:|
| 5 | 12 | 762327 | 2988 | 9 |
| 6 | 3 | 50640 | 481 | 0 |
| 7 | 13 | 219440 | 3743 | 23 |
| Total | 28 | 1032407 | 7212 | 32 |

The 32 arc-consistency survivors have exactly one simultaneous split per retained singleton assignment; the full DFS is still performed. No sufficiency of arc consistency is presumed.

## Lift obstruction: one removed endpoint already impossible

Fix any of the 32 projected atoms and choose a linear section Q -> F3^5, normalizing the removed line generator a to scalar 1. Let w_j in F3 be the scalar label of each of the 23 retained actual positions. Their total is -2=1. For a syndrome (g,z) in F2^5 x Q, let F(g,z) be its exact indexed subset-mask fiber, and D(g,z) the F3 span of differences of its incidence vectors.

Take one actual endpoint of one removed pair, of binary type g, quotient component -z and scalar x. For every mask I in F(g,z), selecting that endpoint and I has zero projected syndrome. The original atom cannot have a zero sum either with or without the other removed whole pair, whose scalar is 1. Both selected original subsets are nonempty and proper, since the other endpoint of the split pair is not selected. Thus x+sum_(j in I) w_j is neither 0 nor 2, hence equals 1. All masks in the fiber have identical dot product with w. Consequently w annihilates D(g,z). If the all-ones vector belongs to D(g,z), it would have total dot product zero, contradicting total w=1.

The exact program repeat_fibers.cpp traverses all 2^23 indexed masks of each atom by Gray code. It builds each incidence-difference space by subtracting its first mask, using ternary two-bitplane Gaussian elimination. Every one of the 24*81 allowed endpoint fibers is nonempty in every projected atom, and every such difference span contains the all-ones vector. Thus even a single removed endpoint is impossible, for all 32 atoms. The general annihilation and scalar split implication, for arbitrary n and arbitrary fiber of rows in Fin 3, is proved in RepeatLift.lean with Lean 4.36.0-rc2 (only propext, no sorry or native_decide). This formalizes the abstract lift step, not the C++ enumeration or all of D(C6^5).

## Reproduction and status

From sims/repeated-pair-agent150:
    g++ -O3 -std=c++17 repeat_classes.cpp -o /tmp/classes
    g++ -O3 -std=c++17 repeat_projected.cpp -o /tmp/projected
    g++ -O3 -std=c++17 repeat_fibers.cpp -o /tmp/fibers
    /tmp/classes > /tmp/classes.log
    mkdir -p /tmp/repeat
    awk '/^[0-9]/{print $1,$2,$3}' /tmp/classes.log | while read x y z; do /tmp/projected "$x" "$y" "$z" > "/tmp/repeat/$x-$y-$z.log"; done
    /tmp/fibers /tmp/repeat/*.log
    lean RepeatLift.lean

Exact local output: TOTAL normalized 18932 orbits 80 kept 28; 1,032,407 canonical core assignments, 7,212 single-domain survivors, 32 projected atoms, COUNT 0 0 32 (eligible lift fibers, empty fibers, atoms). Local checks pass. All four source blobs match the tested local bytes. Push-only CI [7985a4b](https://github.com/FlareZ123/sniper/commit/7985a4b9b9ebbd78dca32fb6c83411e7f8733d23), [matched run 49499190630](https://github.com/FlareZ123/sniper/actions/runs/49499190630) queued. No hosted PASS asserted. Independent review pending.

Together with the previous closures, all remaining compressed nine-term sums must be distinct. The residual original orbit counts from repeat_count.py are m=5: rank3 214, rank4 186; m=6: rank2 16, rank3 152; m=7 rank2 496; m=8 rank1 154; m=9 rank0 324. Total 1,542 residual nine-term orbits. Other binary support classes remain open. No original-solution count change.

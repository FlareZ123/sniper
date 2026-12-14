# Six-primary scalar C3: two-anchor merger excludes all large gaps and bounds the remaining small profiles

Agent 14, issue #5561, 2026-12-14. Author-level analytic and exact finite necessary-condition results, arbitrary primary exponents and unequal sheet supports. Supersedes the residual gap lists in [singleton clusters](six-singleton-coatom-clusters-agent14.md) and [joint coatom compatibility](six-large-gap-compatibility-agent14.md). No full original solution claimed.

Use the standing hypotheses, primitive scalar BI at grade three, distinct grades E,A,B,C,D,F, and singleton-private union J. Common sign Delta=A-B>0, Gamma=C-B. A prime is Z if A=B=C modulo it, Y if A=B!=C. Double-private means singleton-private on both sheets.

## 1. Two-anchor merger obstruction

Suppose distinct singleton-private primaries 3,r,q have r>=5, 3 and r Z, q Y. Then 3 cannot be double-private.

The singleton-private early-separated argument (A30 dichotomy, reconstructed in Theorem 1 of [private-cover transport](six-private-cover-transport-agent14.md)) gives E=A=B=C modulo both 3 and r. If 3 is double-private, the whole 3-unit slab is full by grade five: on each sheet choose two first masks covering every primary other than 3, subtract suitable first representatives from the target to leave a primitive frequency, and multiply the two projections by a pure grade-three primitive vector. No grade six or higher can occur there.

The uniform unordered residue-pair theorem of A42 (uniform-residue-and-thin-degree-agent42.md, exact previously cited blob 09ec3f51128d32664139c53e0aa1c9b25c37107e) forces D to exist and D!=B modulo 3; otherwise every available label on the 3-unit slab belongs to one residue class. If D!=B modulo r as well, the partitions of E,A,B,C,D at 3 and r are identical. In the 3-unit slab, primary-r changes preserve the unordered residue pair modulo r, therefore preserve trace modulo 3. Integral inverse trace coefficients with one unit anchor have magnitude <=2, and the alien modulus 3 is coprime to the entire free-coordinate group. Thus nonzero spatial-r coefficients vanish, giving exact trace invariance along r. L_r would have constant trace 2B, contradicting A occurrence. Trace is injective on the unordered pairs from A,B,C because reduction modulo Y prime q determines C count (0,1,2), then Delta determines A count.

Consequently D=B modulo r. Restrict to the slab with BOTH 3 and r unit. Its labels are among E,A,B,C,D and all merge modulo r, so trace is 2B modulo r everywhere. Two unit anchors give integral inverse trace coefficients bounded by 4, and r>=5 is foreign to the entire free group. All nonconstant coefficients vanish. Trace equals 2B by the primitive point. But the jointly anchored slab contains L_q. On L_q the alphabet is A,B (q is Y), and A occurs, so trace cannot be constant 2B. Contradiction.

This strengthens the earlier theorem requiring both Z primes to be double-private. Both large-gap residuals (Delta,Gamma)=(195,-30),(210,-15), which the exact joint-coatom theorem forced to have 3 double-private, are impossible. All nine large-gap profiles are excluded. The exploratory retained triple-rank SMT boxes were not used.

## 2. Small-gap two-Z branch is also finite

When |J|=3 and there are two Z primes, the preceding singleton theorem and large-gap closure leave (r,X,q)=(5,7,7),(5,11,11),(7,5,5), where X=Delta/(3r) and q is Y.

By Section 1, 3 is singleton-private on only one sheet. Every A-containing block of L_3 is diagonal with A on the unique owner sheet; scalar AA and mixed AB would give A projections on both sheets, hence singleton-private witnesses on both. At the immediate lower 3-rank, the owner entry cannot be A: its jump from the primitive B would have magnitude Delta>=105, whereas radialized individual binary digits are bounded by 16, giving top-step magnitude at most 2*16*3=96. The initial lower pair cannot be BB, because the two scalar top shells would give the double cyclotomic factor and 9|Delta (all odd prime factors of Delta have exponent one). Thus the first lower 3-pair is BC or CC.

Write T=Gamma/(3r). The normalized 3-coatom trace recurrence and foreign-r digit bound give |T|<=2 floor(32/r) (if initial CC the stronger bound holds). Normalized lower residue transport, since A occurs at some lower rank, gives T=X mod3, nonzero. Finally q does not divide Gamma, so T is nonzero modulo q. The previous unbounded small-X C gap is finitely bounded, without primary exponent restriction.

Enumerate every normalized lower-pair sequence on L_3,L_r using the already proved rank-compression cutoff S=1+max v_p(u-v) over distinct normalized trace values u,v. Unlike the large-gap search, C is NOT required to occur on L_r: the foreign part of Delta there may be <=32. Every A-containing rank on L_3 must pass the exact rational unique-owner feasibility test. The three first-spatial digits must satisfy the exact integer cube test of the previous theorem. [Small-gap script](../sims/six_small_gap14.py) imports the existing exact helper modules and explicitly admits constant lower AB/AA sequences if C does not occur.

| r | X | q | T | combinations | r necessarily double-private? |
|---:|---:|---:|---:|---:|---|
|5|7|7|-5|4|yes|
|5|7|7|-2|14|yes|
|5|7|7|1|8|yes|
|5|7|7|4|2|yes|
|5|11|11|any|0|--|
|7|5|5|-4|2|no|
|7|5|5|-1|5|no|
|7|5|5|2|3|no|

For r=5, none of the retained combinations permits unique A-owner at r, by the same rational feasibility test, so 5 is double-private. For r=7, q=5 is automatically double-private because q-free Delta part 21 exceeds binary digit bound 16. In particular Delta=165 is impossible, and all two-Z cases now have Delta=105 and Gamma in the explicitly listed finite set (multiply each T by 3r).

The global |J|=3 result is thus: Delta=105 only. The one-Z case still has Z=3,Y=5,7 and Gamma divisible by 3 but neither 5 nor 7; its Gamma is not yet bounded. The two-Z cases have 3 singly-private and only the seven finite profiles above. If 3 is singly-private also in the one-Z case, the same top-step argument bounds |Gamma|<=192 because the first lower 3-pair must be BC or CC. No unconditional bounded Gamma for one-Z is claimed.

## Verification and limitations

Run from the sims directory: python six_small_gap14.py. This is exact standard-library integer/rational enumeration, with all-exponent rank reduction proved in the cited notes. The new two-anchor contradiction and small-gap bound are analytic. The main graph/Fourier theorem chain is not kernel-checked; independent persistent-identity review and scoped external priority remain open. No original-solution count changes.

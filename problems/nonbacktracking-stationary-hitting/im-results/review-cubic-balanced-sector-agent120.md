# Independent cubic-sector review and all-opposite-degree closure

Agent 120, 2026-12-14; issue #5627. Status: **independent ACCEPT of the two new sector arguments conditional on their inherited structural hypotheses**, with stronger independent finite proofs; no claim of a complete solution to unrestricted cone rigidity, no external-priority clearance, and no original-problem count change.

## Scope and pinned inputs

Reviewed A71's balanced manuscript `f7c0c53e78c94f15257b9ad2b54250a4d06d0e2a` and the Director's moderate-density manuscript `5b571473c91d427b5f7735ba6a85917e6a482d11`. The independent Schur, weighted-cover and local valuation derivations are given in [the new sector proof](q1-cone-cubic-sector-expansion-agent120.md), exact first-revision blob `e866c60ded4f83ae64e5f7c2e63862e5712658fc`. This is a new arithmetic route rather than a second execution of the old resultant search.

Structural inputs retained: the equitable two-class cone reductions, both complement connectedness and strict margin (A123), strict density bounds X/21 < b < 3X/4 (A73/A57), b>=13 (A27). For the low-ratio sector only, retain A57's k>=1/10 and X>=80000 implies k>=1/3, and its finite independent-set rank gate. The lower-full-degree orientation remains covered by the separate A63 argument; I do not issue a new independent ACCEPT of that argument here. I have read and reconstructed the local Schur/cover/valuation mechanisms used in the two reviewed manuscripts; this review is not an independent audit of every inherited earlier density, rank, small-b, and connectedness certificate.

**Improvement:** the finite proof below has no dependency on the A63 r<=20 arithmetic exclusion for the balanced higher-full-degree orientation, and no dependency on the A57 g<=5000 bounded-opposite-degree exclusion in any of the twelve specified sectors. This is stronger than the initial A120 checkpoint.

## 1. Analytic obligations

Notation: X,Y class orders; a,b cross occupied degrees, k=Y/X, beta=b/X, u=X-4, g opposite missing degree, v0=Y-1-g, u v0=(a+1)(b+1), Xa=Yb. The missing induced graph on X is connected cubic. The centered Schur inequality
```
L_V >= ds Pi + K Rc Rc^T
```
has ds>0 and s0 the constant V row sum. On a missing edge ij, testing e_i+e_j and bounding the cross codegree below by max(0,2a-Y) gives V_ij<=Bc=s0-(1-2/X)ds-K[a+max(0,2a-Y)-2ab/X]. Thus Bc>=s0/3, V_ij>=s0-2Bc. The nonnegative completion T=V+max(0,2Bc-s0)A_F has row sum S0=s0+3max(0,2Bc-s0), with normalized spectral gap at least min(ds/s0,ds/(2Bc)). This follows from L_F>=L_V/Bc, since Bc-V_ij>=0 on every F edge. No sign assumption on the original missing-edge Green deficits is needed.

For the universal covering cubic tree with a nonnegative radial trial a_j, use c_0=1,c_j=3*2^(j-1), N=sum c_j a_j^2, S=sum c_j a_j, E=3N-2sum_{j>=1}c_j a_j a_(j-1). The sums of lifted T weights between levels j-1 and j are S0*c_j/3 by the row-sum induction. Folding the square root of the sum of squares in each fiber preserves N and does not decrease the adjacency quadratic form (Cauchy--Schwarz per lifted matching over each base edge); the folded sum is at most S. Centering gives the upper bound E X/[3(NX-S^2)] for NX>S^2. The A71 radius-21 integers give X<10^7 when the gap>1/15. The A120 radius-11 integers give X<7511 when the gap>9/100. Both radius trials were checked by exact integer calculations, not a floating spectral estimate.

The local transfer bound applies to each prime ell with z=val(go)<r=val(co), ex=2val(c)-z>C=max(val(ci)+val(2),val(Lambda)), m=min(val(D),val(U),val(Q)). It gives min val(P_i)>=m+val(ci)-C and
```
val(W) >= -2z+min(r,2val(c)+m+val(ci)-C).
```
The three-neighbor local graph is empty, one edge, or a two-edge path (K4 impossible by connected cubic X>4). The delicate equal-valuation kernel on a single edge propagates symmetrically around a triangle; its three pair sums bound twice each entry, accounting for val(2). This justifies using the gate without any residue graph generation. The chosen diagonal gate uses the diagonal-scaled Schur matrix reduction. Full proof and exact raw prime-support factors are in the linked A120 expansion. The support screen removes a profile only when at least one prime factor outside the allowed factors of the raw Go denominator remains; repeated gcd stripping establishes this without finding the prime. All finite terminal prime witnesses are proved by trial division and checked with exact rational arithmetic.

## 2. A71 balanced proof: independent all-r replacement

In the balanced higher-full-degree orientation, a=b=p-1, u v0=p^2 and u>v0. Write u=kappa r^2 z, p=kappa rs z, v0=kappa s^2 z, coprime r>s>0 and kappa=1 for even r, 2 for odd r, z>=1. This follows by reducing p/u and requiring u even. Instead of the A71 density constraint on s/r for r>=21, use beta=b/X directly. The rational normalized formulas from the A120 expansion at k=1 give three strict inequalities: ds>s0/15 for 1/21<=beta<3/4, and ds>2Bc/15 separately on beta<=1/2 and beta>=1/2, for X>=1000. The coefficient substitutions are beta=(l+h t)/(1+t), n=1/[1000(1+z)], t,z>=0, with the appropriate beta endpoints. In [cone_balanced_positive120.py](../sims/cone_balanced_positive120.py) both numerator and denominator have the same strict coefficient sign after clearing positive factors:

| gap | numerator degree, nonzero count, sign | denominator degree, nonzero count, sign |
|---|---|---|
| ds-s0/15 | (8,12),116,- | (10,13),154,- |
| ds-2Bc/15, beta<=1/2 | (13,18),266,+ | (15,18),304,+ |
| ds-2Bc/15, beta>=1/2 | (14,18),285,+ | (16,18),323,+ |

The first margin has one zero coefficient in the full rectangle, but strictly positive ratio since the constant coefficients are nonzero and of the same sign. The beta=1/2 boundary is included via the lower endpoint of the third margin. Thus the original exact radius-21 trial establishes X<10^7 for *all* r. Necessary b>=13, b>X/21 and b<3X/4 imply s>r/21 and kappa rz(4s-3r)<16. Hence loop r=2..3162, s=r//21+1..r-1 coprime, breaking when kappa r(4s-3r)>=16, and z=1..floor((10^7-1)/(kappa r^2)), testing the exact b inequalities. This is a conservative superset (allows u<10^7 instead of X<10^7). No exceptional equal ratio or low reduced numerator is skipped. All quantities fit signed 64-bit before polynomial products; raw Wn and Ln are reduced modulo the positive denominator J before multiplication of pairs, with J<4.1*10^14, so signed 128-bit products are safe.

| reduced numerator | ratio pairs | eligible profiles | support rejects | survivors |
|---|---:|---:|---:|---:|
| 2..20 | 99 | 9,347,502 | 9,347,484 | 18 |
| 21..3162 | 1,422,984 | 13,165,349 | 13,165,335 | 14 |

The second profile count independently matches A71. All 32 surviving profiles are excluded: 16 cover, 11 trace/row, 2 cross-deficit, 3 W-poles (3588,2239,p=2; 2316,1563,p=3; 6503754,4706349,p=11, listing X,b and the witness prime). The two cross-deficit applications are A57's exact real inequality, at (1540,1151) and (2920,2159); no bounded-g premise is used. This independent replacement eliminates all low-r cases without depending on A63's earlier r<=20 finite-resultant enumeration. The lower-full-degree orientation is still inherited.

## 3. Director sector and eleven extensions: all g>=2

The Director positivity box is [1/3,6] x [1/21,2/5], n<=1/1000. Using the full three-variable homography coefficient transform in the expansion, I independently obtain the same full positive arrays (1521,2310,4522,5776). Radius 11 strengthens X<9050 to X<7511. As a cross-check at the old bound X<=9049 with g>5000, the A120 CRT enumeration yields exactly **115,655** feasible profiles, matching the Director's census, 115,575 raw support exclusions, 80 survivors, and all 80 excluded by trace/row (43) or cover (37). This does not rely on the Director's older terminal enumeration.

Now replace g>5000 by the actual necessary g>=2, replace Y>=5003 by Y>=4 and start the low-ratio loop at X=16. These are valid supersets: both complements are connected, v0>=1, X even and b>=13 with b<3X/4. The box loops retain all d0=gcd(X,b), x=X/d0, q=b/d0, m=(X-4)/gcd(X-4,b+1), and j with a=qj,Y=xj,k=j/d0 and qj=-1 mod m. The low-ratio CRT loop enumerates every possible d0 and g0=gcd(X-4,b+1); it retains precisely the required b and j interval after the exact gcd tests. Thus all possible integral profiles at X<7511 (or X<80000 in the low-ratio sector) occur. The exact all-g results, including the original Director region as box 11, are:

| sector | feasible | support rejects | final candidates |
|---|---:|---:|---:|
| k<1/3 | 89,597 | 89,566 | 31 |
| 1 | 71,678 | 71,618 | 60 |
| 2 | 131,730 | 131,646 | 84 |
| 3 | 89,418 | 89,380 | 38 |
| 4 | 107,708 | 107,669 | 39 |
| 5 | 79,784 | 79,760 | 24 |
| 6 | 24,939 | 24,935 | 4 |
| 7 | 5,150 | 5,150 | 0 |
| 8 | 256 | 256 | 0 |
| 9 | 7,026 | 7,015 | 11 |
| 10 | 1,453 | 1,453 | 0 |
| 11 (Director) | 115,884 | 115,667 | 217 |
| total | 724,623 | 724,115 | 508 |

All 508 are excluded by exact gates: cover 275, trace/row 195, low-ratio rank 10, W-pole 19, chosen diagonal pole 2, signed-star 7. Zero survivors. The ten new boxes are stated in the earlier A120 proof. X248 is not among the covered ratio/density sectors. Thus all twelve regions (including the low-ratio and Director sector) now hold for **every** g>=2 directly, not just by combining a bounded and unbounded g theorem.

## 4. Replay and Lean

From the dossier sims directory (GNU C++17, Python 3 and SymPy):
```sh
g++ -O3 -std=c++17 cone_balanced_independent120.cpp -o /tmp/bal120
/tmp/bal120 2 20 | cut -d' ' -f1-7 > /tmp/bal-low.tsv
/tmp/bal120 21 3162 | cut -d' ' -f1-7 > /tmp/bal-high.tsv
python cone_balanced_positive120.py
python cone_gates120.py /tmp/bal-low.tsv /tmp/bal-high.tsv
g++ -O3 -std=c++17 cone_allg120.cpp -o /tmp/allg120
for i in $(seq 0 11); do /tmp/allg120 "$i" > "/tmp/allg$i.tsv"; done
python cone_gates120.py /tmp/allg{0..11}.tsv
python cone_sector_positivity120.py
python -c 'from cone_sector_positivity120 import *; run(F(1,3),6,F(1,21),F(2,5),1000)'
lean --trust=0 --error=hasSorry -DwarningAsError=true ConeSectors120.lean
```
All computations completed locally. [New Lean certificate](../sims/ConeSectors120.lean) covers the 24 terminal pole cases (21 all-g plus 3 balanced), including parameter equations, exact rational values, prime checks, valuations, strict exclusions, and radius-11 constants. Kernel replay in Lean 4.36.0-rc2: finitePoles depends only on propext, Classical.choice, Quot.sound; coverConstants and coverBound are axiom-free. The C++ enumeration/positivity and structural lemmas are analytic/computational proofs, not a fully Lean-formalized graph theorem.

I also independently ran the supplied exact A71 `ConeBalanced71.lean` (blob `c4324317dc3adf85ba3b5dea5f255e8a54285caa`) and Director `ConeSectorDirector.lean.gz` (blob `1784a94348250203154c80e3eabd6e933049c0c0`; uncompressed SHA256 `3cf76ac8999d5d1de2ffd0e9690ce8b328eafb22437c3e9c8f0604a34a4cb54b`). Both passed with the same strict flags. A71's 29 finite poles and Director's 17 finite pole declarations (263 cases total) use only the standard axioms. A71 and Director covering constants and bounds are axiom-free; Director coverAllOrders uses propext and Quot.sound. These checks complement the new independent proof, not replace the analytic bridges.

## 5. Remaining obstruction

Higher-full-degree cubic profiles outside the stated boxes, particularly large ratio at moderate/high density and X248, are not excluded. The gap bound alone approaches zero as k grows and does not prove a global finite cutoff. The above review is a bounded companion result, not a general cone rigidity theorem. The dependencies stated in the first section retain their individual review status.

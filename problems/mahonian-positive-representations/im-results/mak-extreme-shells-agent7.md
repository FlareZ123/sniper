# Full narrow MAK shells through q=216; two new all-order laws (Agent7)

Issue [#4169](https://github.com/FlareZ123/sniper/issues/4169), 2026-12-09. Author-level classification of a restricted but genuinely simultaneous signed-real class; no original-problem count. Independent review and external priority pending.

## Result

Let F=M+H be any Mahonian function in the 34-dimensional narrow simultaneous MAK vocabulary on every S_n, n>=4. Write q=1440 lim E H_n^2/n^2. The exact complete classification through q<=216 is

| q | 0 | 24 | 48 | 72 | 96 | 120 | 144 | 168 | 192 | 216 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| distinct all-order laws | 1 | 0 | 10 | 18 | 2 | 14 | 8 | 2 | 10 | 6 |

Total 71 distinct long functions, each with a positive integral flagged pattern representation of length<=4. The known classification through q=144 had 53 laws. At q=192 and q=216 every survivor coincides with a previously proved law. At q=168 both survivors are genuinely new relative to the 156-law family: one explicit two-ended formula below and its reversal-complement. The full explicit family therefore has at least 158 distinct long laws. The unrestricted Q32/Q33 and the q>216 narrow shells are not classified here. The global macro bound q<=2184 from [the preceding theorem](mak-macro-bound-agent7.md) remains in force.

## 1. Exact necessary census

Reconstruct A14's integral mean-zero macro coordinates y in Z^15 and its 19-parameter macro-null representation. The necessary norm lattice, mean conditions, leading variance and third-cumulant equations are established in [A14](zero-macro-mak-agent14.md). The new [extreme-slope theorem](mak-macro-bound-agent7.md) determines the two extreme internal triple parameters T123,T321 for each integral y,alpha,beta. The algorithm is exhaustive as follows.

1. Enumerate every integral y of norm q=y^T G15 y in the requested interval, q multiple24. Exact rational LDL^T supplies the integer-scaled quadratic form den*G15=T^T diag(weights) T. Descending coordinate recursion uses exact integer residuals and integer square roots (a floating seed is corrected to the exact integer root). No heuristic bound.
2. Reject a direction if the leading cubic has no integral alpha,beta,T123+T321 residue, using gcd(ca,cb,5184). At S4 split by the middle descent g. In either group eight score coordinates determine the five local endpoint coefficients and the three shared C,alpha,beta by an integral invertible matrix. Each alpha,beta projection is a fixed linear functional of the 24 scores minus a known affine function of y. Since the score multiset is [0,1,1,1,2,2,2,2,2,3,3,3,3,3,3,4,4,4,4,4,5,5,5,6], rearrangement gives exact upper/lower bounds in eight directions for each group and the sum of the groups. Enumerate every integral pair satisfying the resulting 24 support inequalities. Compute the two min slopes by 108 affine forms and determine T123,T321; enforce the exact leading cubic.
3. For each S4 group pre-enumerate the 2,356,634 possible eight-coordinate submultiset score assignments and use the exact inverse to obtain the local/shared parameters. The other four scores depend on a four-entry affine residual profile of y. Reject out-of-range or excessive histogram multiplicity. Cache by profile; sort by the packed exact shifted (alpha,beta,C,histogram) key. For each viable alpha,beta pair join the two groups only when the shared parameters match and the histograms are complementary. The key uses disjoint bit fields with assertions, not a hash or approximation.
4. On S5 each middle triple type group has twenty scores equal to a known base score plus its T coefficient. For each group list every integer shift making scores lie in 0..10 and their subhistogram fit the target. For types 123/321 only the forced shift is allowed. The remaining four shifts satisfy the two exact independent linear equations sum(T)=0 and weighted(T)=-(q+2 b^T E_pv y)/24+6 alpha-4 beta with weights (-5,3,2,-3,-2,5). Enumerate two shifts and solve the remaining two using exact divisibility and the distinct weights. Require the exact combined S5 histogram. Independently recheck S4/S5 and then require S6. All retained scores and counts are integers.
5. The universal S4/S5 rank theorem identifies long functions, so deduplicate by exact S4/S5 score signatures. All-order sufficiency below is separate.

The new gate and exact join were run locally; the q<=144 counts reproduce the prior complete census. Detailed output (columns: directions, cubic-compatible, extreme-compatible, alpha/beta pairs, S4 joins after gate, S5 exact, S6 exact):

| q | directions | cubic | extreme | pairs | S4 joins | S5 | S6 |
|---:|---:|---:|---:|---:|---:|---:|---:|
|0|1|1|1|11|132350|2|1|
|24|10|2|2|18|168604|2|0|
|48|100|34|32|156|1115500|78|10|
|72|452|124|108|396|3777928|44|18|
|96|2518|614|478|1852|9538108|40|2|
|120|10014|2184|1824|5956|27617076|233|14|
|144|30562|6656|5188|13606|57093226|212|8|
|168|102452|22126|17280|49190|159348456|267|2|
|192|239132|50498|38738|105822|308770392|504|10|
|216|517142|111820|81642|232236|551339772|759|6|

The source files are [driver](../sims/mak_extreme_shell_agent7.py), [filter](../sims/mak_extreme_filter_agent7.cpp), [census](../sims/mak_extreme_census_agent7.cpp); run `python mak_extreme_shell_agent7.py 0 216 > shell7.log`. The data and tensors are generated afresh from A14's moment and cumulant code; the 18 higher-shell signatures and their all-order identifications are in [packet](../sims/ExtremeShellAgent7.txt). [Verifier](../sims/verify_extreme_shell_agent7.py) can compare the emitted census log to that packet and verifies the explicit positive representations by literal enumeration. Counts from the locally run equivalent implementation; the packaged wrapper reconstructs the same matrices and algorithms, with fail-closed assertions. The entire bounded q<=2184 census has not been run.

## 2. Two new q=168 laws and their proof

Let w=(a,v,d), v standardized of length m=n-2. Write x,y for its first/last ranks, A,D the numbers of interior letters below a,d, e=[a<d], I_D=[x<=D], J_D=[y<=D], h_D=number of maximal nonempty runs of interior letters above D. Use M(v) for MAK and define
```
B(v,D) = M(v)+m+1-D J_D-h_D-I_D.
F(w) = B(v,D)+g(A,D,e,x),
g = x-A-e                          if A<x,
    1+m-A+x-[e=0 and x<=D]         if A>=x.
```
The second law is F*(w)=binom(n,2)-F(reverse(w)).

The first candidate's exact narrow correction is
```
H = ascents of w except the last adjacent pair
    + LA132 + LA213 - LA312 - LB132 - RB123 - 2 RB132.
```
Here LA patterns are (a,b,z) with b the first interior letter and z later, LB=(a,u,z) with adjacent u,z after a, RB=(u,z,d) with adjacent u,z before d. The first term is the sum of the three rising-first-edge patterns 123,132,231 in P,S,T. For direct equality to the formula, set K_A=# interior descents with bottom>a, L_D=# with top>d, U_D=# low-low interior ascents, C_D=# low-to-high interior transitions at cut D. The two boundary descent charges in M(w)-M(v) are [x<=A](A+1-e) and (1-J_D)(D+e+1), in addition to K_A+L_D. LB132=K_A+e(1-J_D). RB123=U_D+[a<v_first<d]; RB132=C_D+[a<d<v_first]. Since low-low adjacent edges total D-(C_D+J_D), combining the ascent term with the internal descent and RB terms gives the base B. The remaining LA contributions, split by A<x or A>=x, simplify to x-A-e or 1+m-A+x-[v_first<d<a] respectively, and the last indicator equals [e=0 and x<=D]. This gives precisely F. The second row is the reversal-complement, by the exact S4/S5 signature and universal narrow rank theorem (also checked directly through S7 locally).

For all-order Mahonity compare A32's [already proved row29](final-shell-laws-agent32.md), whose score has the same B(v,D) and digit
```
g29(A,e,x) = (A if A>=x else x-A-1) + 1-e.
```
For fixed v,D, the possible endpoint cuts are e=1, A=0,...,D and e=0, A=D,...,m, each reconstructing exactly one w. If D>=x, the new digits have three intervals, each once:
* e=1, A=0,...,x-1: 0,...,x-1;
* e=0, A=D,...,m: x,...,m-D+x;
* e=1, A=x,...,D: m-D+x+1,...,m+1.
Together these are 0,...,m+1 exactly as the row29 digits.

If D<x, the three new intervals are x-D-1,...,x-1 (e=1), 1,...,x-D (e=0,A<x), and x+1,...,m+1 (e=0,A>=x). Their generating polynomial differs from the full interval by
```
-1 - z^x + (1+z) z^(x-D-1).
```
This is exactly A32's row29 deviation at the same fixed v,D. Thus the conditional generating polynomials coincide identically for every interior and right cut, before summing over v,D. Row29's all-order theorem gives F Mahonian on every n>=4. Reversal-complement preserves Mahonity, proving the second row too. This is a new elementary endpoint-fiber equivalence, not a finite histogram inference. Exact diagnostics passed every S4..S10 for the two laws.

## 3. Positive integral representations and known-law matching

In A32's literal 884-column flagged-pattern convention ([generator](../sims/boundary_patterns32.cpp)), all coefficients of these two representations are 1:
```
F:  18 41 57 61 77 101 109 153 254 345 446 537 638 729 830
F*: 17 61 62 74 85 101 110 153 345 537 729
```
The columns were found by a floating mixed-integer solver as a discovery mechanism only. Exact literal score comparisons succeeded on every permutation in S4..S9 (818208 total score comparisons). The separated-deletion argument of [A32 section 1](final-shell-laws-agent32.md) upgrades exact pointwise equality of flagged expressions of length<=4 to every n>=4. No numerical decision or extrapolation of histograms is used for the proof. Minimum positive length not assessed.

At q=192, four signatures are in the A32 one-sided packet, four in the rotation packet, and two are A14's interval-conditional laws. At q=216 two each are in these three families. Labels in the packet refer to exact source row indices or conditional parameters. For known-law equality the positive rotation packet's S4/S5 scores, or the one-sided 34 coordinates / conditional formula, give exact signature identity; the universal narrow rank theorem then transfers the known all-order result. The q=168 signatures are distinct from the q<=144 seed family, the 56 conditional laws, A17 singly anchored and endpointmixed seeds, the 36 rotation laws and the 16 one-sided additions. Hence 158 distinct all-order proved laws, not an upper bound globally.

## 4. Remaining work

Extend the exact census above q=216 and seek additional endpoint-fiber identities. The global cap q<=2184 is still far too broad for a naive enumeration of all macro directions. The new two-min-slope constraints dramatically reduce the search at moderate shells. More powerful higher-moment/range constraints or structural classification are needed for the full narrow class and broader original questions.

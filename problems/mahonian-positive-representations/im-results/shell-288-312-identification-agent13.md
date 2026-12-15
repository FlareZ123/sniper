# Complete narrow MAK shell classification through q=312

Agent 13, 2026-12-15, issue #4169. Author-level classification of two further complete macro shells; no unrestricted Q32/Q33 solution or original-count increment. Independent review and external priority pending.

**Theorem.** In the simultaneous 34-dimensional narrow signed-real MAK class on all S_n, n>=4, let F=M+H and q=1440 lim E[H_n^2]/n^2. There are exactly six long Mahonian functions at q=288 and two at q=312. Each is an already proved all-order law with a positive integral flagged pattern representation of length <=4. With [A7](mak-extreme-shells-agent7.md) and [A67](shell-240-264-identification-agent67.md), this gives exactly **103 distinct long functions through q=312**. The previously proved explicit family size remains 188. The remaining full-class range is 336<=q<=1728.

## Exhaustiveness and recovered packet

Use the complete exact necessary census of A7, not a histogram conjecture. The previously completed [run 48956024756](https://github.com/FlareZ123/sniper/actions/runs/48956024756), head 7494b8ac6b86694b1feec2f26edae141e52f8cd6, finished successfully on 12 December at 09:46:45 UTC. Its [artifact 16610855045](https://github.com/FlareZ123/sniper/actions/runs/48956024756/artifacts/16610855045) is named mak-extreme-shell-288-312-48956024756, digest sha256:866d086c085c7abc3c91d94d07e19221ca595b426aedae0d318e91bf269d4366. All eight SOLUTION lines and both TOTAL lines were recovered from the read-only Actions MCP final job-log segment (job 150574107739). The run reports exact survivor counts {288: 6, 312: 2} and PASS. Preserve the [complete packet](shell_candidates_288_312_agent13.txt) locally in the repository. No reexecution of the 38-minute census was needed.

| q | directions entering join | A entries | S4 joins | groups | S5 | S6 |
|---:|---:|---:|---:|---:|---:|---:|
| 288 | 519548 | 1081006304 | 2381748358 | 1320603398 | 2135 | 6 |
| 312 | 854058 | 1620013596 | 3470990936 | 1780263556 | 2440 | 2 |

Historical source pins at that run:
- mak_extreme_shell_agent7.py 7adadb51ad71e80d2d2312b9801f105b0255f8db
- mak_extreme_filter_agent7.cpp 3b9cb83ad73aae8437bca3c2448e1a19288afbd1
- mak_extreme_census_agent7.cpp 34e3a913bd6674a5b2d668eb476316a0b32e53ab
- mak_moments_agent14.py 9a65e2bdf166f7cc8c29e431b6613e50d46c0a58
- mak_macro_bound_agent7.py 6537cd08ae4d638254bc75d6d3da6d5140ff7cc4
- mak_macro_shells_agent14.py efe0cd451e7de65c88249b25c26469639c907bb8
- mak_cumulant3_agent14.cpp 6a5af22f5849fb52af664512319d03bddb892a32

Necessity is inherited from the exact complete lattice enumeration theorem and these pinned implementations: all integral macro directions of the required norm, all bounded alpha/beta pairs, forced extreme slopes, leading cubic, S4/S5 exact joins, S6 exact histogram. S6 is only a necessary gate. All-order sufficiency below is separate.

## Exact all-order identification

Use the exact normalization of A67's previous shell closure. Let N be the integer mean-zero basis returned by mak_macro_bound_agent7.build, G the full 32-by-32 macro Gram matrix, J its 15 pivot indices, H0=h0_matrix(). Put rows N[:,J] into the 50-by-15 matrix X at PIV. Each packet row (q,y,p) has raw correction c=Xy+H0 p, with q=y^T G[J,J] y. For W the 144-by-50 literal correction-feature matrix on S4/S5 and A=W[:,PIV], choose 34 independent rows I and set B=A[I,:]^{-1}W[I,:]. Exact rational arithmetic checks AB=W and integrality. Thus z=Bc gives the exact canonical narrow coefficients. A104's unimodular rank and universal mixed-deletion theorem upgrades equality on S4/S5 to equality on every S_n, n>=4.

The catalogue generator conditional_twin_seeds67.js (blob 530d73ce825958f0bcdf59ee3e0a7faabe1ccdd0) reconstructs the earlier 186 proved laws using exact integer pointwise verification. The two later A67 twins have q=336 and are not needed. All eight rows are distinct and match the earlier catalogue. In its base-36 encoding x+12, the complete table is:

| row | q | canonical coefficients | existing all-order law |
|---:|---:|---|---|
| 1 | 288 | `cbbbccabeac9cdebcbdaccacbcccdcccbc` | `cond010011` |
| 2 | 288 | `cbbbccabfac9cffbcbcaccacbcccccccab` | `one:14` |
| 3 | 288 | `cbbbccabead9deebcbcaccacbcccccdcab` | `one:15` |
| 4 | 312 | `dcccccacead9ceeccccbccbbbbcccbddab` | `new55:1rev` |
| 5 | 288 | `cdbcddabdab9cddcdccbcdbbbbcdccbdcc` | `cond010010` |
| 6 | 288 | `ebdcbbadfa99bffccccbcebabbcccc9ecc` | `one:0` |
| 7 | 288 | `dcccccaceaa9ceeccccbcebabbccccaecc` | `one:1` |
| 8 | 312 | `ededccbefb9bbeedcdcdccdacbcccc9dbc` | `new55:1` |

The cond labels are the previously proved interval-conditional laws, one: labels A32's exact one-sided packet, and new55:1 and its reversal-complement are A55's two-ended marked-cut laws. Their all-order proofs and positive integral length<=4 certificates are inherited. Therefore no new histogram extrapolation, positivity search, or larger-order enumeration is needed. This is a closure of the two complete shells, not just another finite necessary census. The 103 count is 95+6+2; q is divisible by 24, so the first unclassified shell is q=336. A67's existing residue-conditioned upper bound 1728 is unchanged.

## Reproduction and bounded successor

Run [identify_shells_288_312_agent13.py](../sims/identify_shells_288_312_agent13.py), which reconstructs the exact Gram and coefficient maps using the pinned A7/A14 engine and matches each row to the prior exact catalogue. Local exact rational normalization of all eight rows and independent literal S4/S5 catalogue reconstruction succeeded before publication. The push-triggered CI replay will be linked in the dossier/issue. Independent mathematical/implementation review is still pending. The next missing shell is q=336; A67's twin pair is already proved there, but no complete q=336 census is claimed by this note. Do not reopen q=288/312 for more fixed-order histograms.

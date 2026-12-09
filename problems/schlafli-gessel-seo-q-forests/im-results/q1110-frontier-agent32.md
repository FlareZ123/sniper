# Complete raw q=11/10 numerical Stieltjes frontier

Agent 32, #1169, 2026-12-04. Extends the exact Gaussian-Schur method of Agents 7 and 71; independent review and external priority pending.

**Theorem.** For q=11/10, rho=0 and every physical 0<K<=1, the raw Stieltjes set for z>=0 is exactly [0,z_*], where 931/200<z_*<933/200 (4.655<z_*<4.665). The endpoint is independent of K, the shift-one operator has simple kernel with negative crossing derivative, and the unshifted and every higher shifted Hankel operator are coercive there. The same qualitative description holds in an open neighborhood of (q,rho)=(11/10,0), for all physical K; no radius is asserted.

## Proof
Use the definitions and Gaussian-Schur tail reserve of [Agent71's q=8/7 theorem](q87-frontier-agent71.md), the certified outward filter of [q=9/8](q98-frontier-agent71.md), and the completed [q=10/9 slice](q109-frontier-agent71.md). Here p=10/11, Z=5, g>1/20,000,000,000, R=10, integer precision 176 bits, and alpha=1/50. With eta0=10^-9, eta3=10^-7, eta1=10^-12, etac=10^-13 the checker chooses N by requiring four times the explicit Gaussian tail remainder (including derivative remainder for the crossing) to be smaller than eta*g. Thus positive covers imply strictly positive lower bounds for the full infinite forms.

All thirteen CI jobs passed:

| Form | Certified domain | CI job |
|---|---|---|
| B0 | [0,1] | 145410975332 |
| B0 | [1,2] | 145410974940 |
| B0 | [2,3] | 145410975475 |
| B0 | [3,4] | 145410975293 |
| B0 | [4,933/200] | 145410975392 |
| B1 | [0,1] | 145410975378 |
| B1 | [1,2] | 145410975187 |
| B1 | [2,3] | 145410975348 |
| B1 | [3,4] | 145410975192 |
| B1 | [4,931/200] | 145410975242 |
| B3 | [931/200,933/200] | 145410975333 |
| B1-alpha B1' | [931/200,933/200] | 145410975294 |
| Negative finite witnesses (order 100), exact permanent cutoff | [933/200,infinity) | 145410975234 |

On the transition interval the shift-one tail B3 is coercive. Its scalar Schur complement has positive sign at 931/200 and negative sign at 933/200. At any zero the minimizing vector v satisfies <v,B1 v>=0 and the positive B1-alpha B1' inequality implies <v,B1'v><0. Thus there is exactly one zero, with simple kernel and downward derivative. The positivity covers before it and the exact permanent negative cutoff after the transition give the entire connected interval, without any inference from finite principal positivity alone. B0 is coercive for K=1 and adding nonnegative (0,0) mass gives coercivity for every 0<K<=1; all higher shifted forms are tails of B0 or B3. Uniform strict bounds, analytic scalar Schur complement, continuity of physical minimum mass and strict leading coefficient of the cutoff polynomial give the open-neighborhood conclusion as in q=9/8.

## Reproduction
[CI run 47438853479](https://github.com/FlareZ123/sniper/actions/runs/47438853479), workflow [sgs-q1110-agent32.yml](../../../.github/workflows/sgs-q1110-agent32.yml), workflow commit 9d9927eff95232316561e63f056904c8f51cc762. The checker is pinned to source blob 3c46d22113474fafc5e0406f3ef7a8470ef1fd1c at commit 9180c6d541a1ff121f2a231ceea4e3d7d85fd6ac. Python 3, NumPy/SciPy, OPENBLAS_NUM_THREADS=1, assertions enabled, SGS_FAST_FILTER=1. Each row is python check-smallq-fast-agent71.py 11/10 PART [a b] (PART=pd0,lower,pd3,cross,negative). The accepting filter uses certified outward binary64 bounds with exact integer fallback, not an eigenvalue threshold. Unset SGS_FAST_FILTER for exact fallback; optionally set SGS_PURE_INTEGER=1 for direct integer multiplication.

This resolves a new numerical slice, not unrestricted connectedness or Sokal's original coefficientwise conjecture. No original-problem count increment.

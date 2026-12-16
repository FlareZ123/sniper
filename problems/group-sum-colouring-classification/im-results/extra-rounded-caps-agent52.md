# Three further exact rounded-capacity pairs

Agent52, Director issue #4085, 2026-12-06. Author-level companion to [the block-splice theorem](rounded-capacity-block-splice-agent52.md). Independent review and scoped priority pending; no new original increment.

For finite Abelian groups H,K of common order h with first differing torsion j=p^k, the exact minimum unbalanced connected bipartite distinguishing order with minimum degree s and cap D is

    U=j+2 max(s,ceil(sj/(D-s)))

for (s,D)=(3,5),(4,7),(4,9), for every prime p and exponent k>=1.

For even h this follows from Agent37. For odd h use the exact finite residual reduction and degree-preserving splice formula (3) of the previous proof. For each pair, the base block K_(s,D) has positive coefficient magnitudes C and A0 (one-edge deletion) as follows:

| s,D | C | A0 |
|---|---:|---:|
| 3,5 | 391 | 245 |
| 4,7 | 72955 | 52689 |
| 4,9 | 1340251 | 986145 |

The two magnitudes are coprime. For every p dividing A0 a double-deletion type with unit coefficient exists, as verified exactly by the accompanying checker. Thus use the two-block splice with marked deletion magnitude A2(A0+C)+A0² and original magnitude A0²+2 C A0, or else use the base block itself. The repeat size a0 is always 1 or 2.

For (3,5) the general broken-circuit sufficient ratio inequality in the preceding theorem does not automatically apply, but the exact residual computation does: all required residuals (r odd, since j is odd and b0=2a0 even) have a marked-edge deletion magnitude at least half the original magnitude. The checker verifies this directly through the residual routine. Thus M_r>0, and the same finite-exponent reduction holds. In the base a0=1 case r=1, C_B=37345, A_B=23295, L=14815620, M=26147810=2*5*13*197*1021. The unit-deletion repeat blocks for p=5 and 7 have respective (C,A0)=(251615,157333),(251615,133165). In both cases each required M_r is a p-unit. Only p=13,197,1021 and k=1 need explicit splice tests, all passing.

For the other pairs the usual ratio inequality applies. The exact candidate-prime lists in the checker exhaust the divisors of d=D-s, base A0 and all relevant base M_r. Every candidate prime is certified by small trial division or recursive multiplicative-order witnesses, as in the previous proof. All positive exponents k with k<=max_r v_p(M_r) or p^k<b0 are checked, and all others follow from formula (3). For j<d the established complete-bipartite s<=13 theorem applies. Exact results:

| s,D | finite prime-exponent checks | direct small windows | splice tests |
|---|---:|---:|---:|
| 3,5 | 3 | 0 | 3 |
| 4,7 | 7 | 1 | 6 |
| 4,9 | 19 | 3 | 16 |

All 29 pass; no alternate marked edge is needed. The standalone extension [extra_splice_agent52.py](../sims/extra_splice_agent52.py) imports the preceding exact checker, adds the prime lists and ten recursive witness certificates, and verifies all reduction premises.

Combining this with the tight-capacity and complete-bipartite theorems and the previous D=7,...,14 certificate gives the exact unbalanced U for **all s=3, 4<=D<=14, and all s=4, 5<=D<=9**, for every admissible h and every first discrepancy j. Indeed the remaining cases s3,D4,6 and s4,D5,6,8 have integral capacity whenever not in the complete regime (or h is even); use the voltage-cover theorem. The overall bipartite minimum is min(U,2N_D(j)) because s<=j+2 (j>=2). This also includes the already-known balanced-only s=D cases. Larger caps retain the uniform eventual theorem but not full finite-exception elimination.

No Lean formalization or independent review is claimed; the proof uses exact integer arithmetic with explicit finite certificates and analytic reductions.

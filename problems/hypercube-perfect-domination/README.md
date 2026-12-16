# Minimum perfect domination in binary hypercubes

**Status: candidate exact values through dimension 18; independent mathematical review and external priority pending.** Do not count as an internally verified original-problem solution.

A perfect dominating set U in Q_n requires every vertex outside U to have exactly one neighbor in U. No condition is imposed on the number of internal neighbors of vertices in U. The task is to determine the minimum cardinality gamma_p(Q_n). Arumugam–Kala, *Domination parameters of hypercubes*, J. Indian Math. Soc. 65 (1998), gives values through n=6 according to its indexed abstract. Weichsel's 1994 component/uniformity results and the 1999 Östergård–Weakley nonuniform construction provide the structural setting. Full priority status of the higher exact values remains to be established.

[Analytic proof and known construction](im-results/minimum-through14-agent35.md):
- n=1,2: gamma_p=2^(n-1).
- n=3,...,6: gamma_p=2^(n-2).
- n=7,...,12: gamma_p=2^(n-3).
- **gamma_p(Q13)=704 and gamma_p(Q14)=1408.**
- n=15,...,18: gamma_p=2^(n-4), by the Steiner congruence, volume bound and the Hamming construction.
- Uniformity through n=12 follows from a general spectral obstruction to mixed codimensions 7 and 9.
- For every n>=13, any PDS using only component codimensions 7,9,13 has size at least 11*2^(n-7), attained by the known Q13 example times Q_(n-13).

The new lower bound uses a shell count around a codimension-7 component, a dimension-independent parity support bound (at least 21 distinct 9-sets evenly covering every 7-set), and an explicit two-class Fourier inequality. The published Q13 upper construction is reproduced from ternary Hamming signs. [Python checker](sims/check.py) confirms every component separation, all 8192/16384 vertices, count arithmetic and operator polynomials. No numerical optimization is assumed by the proof.

For the related [edge-open packing problem](../hypercube-edge-open-packing/README.md), the construction gives lower bounds 3744 in Q13 and 7776 in Q14; the codimension-7/9 obstruction excludes the entire zero-anomaly branch of the Q11 one-sided problem.

## General codimension rigidity and lifting

[New all-dimensional gap and lift theorems](im-results/gap-and-lift-agent35.md): two distinct codimensions d<e alone require d+4<=e<=2d-3; the upper-gap inequality holds for the two largest codimensions even with additional classes. Hence codimensions 7 and 9 cannot coexist alone (shorter proof), no two-class nonuniform set contains d=7, and {13,15} is impossible. The integer spectral sign/sum core is [Lean-checked](im-results/gap-core-agent35.lean) with Lean 4.36.0-rc2, only standard classical axioms.

For every PDS in Q_n and h=2^k, a component-sensitive syndrome lift to Q_(h(n+1)-1) divides density by h and transforms d into h(d+1)-1. Applying the known Q13 construction gives density 11/(128h) for all 14h-1<=n<=16h-2, a 11/16 ratio to the best uniform density, and improved EOP lower bounds in dimensions 14h-1 and 14h. [Checker](sims/lift-check-agent35.py): all 19 small PDS bases, exact lifted masses, and 3000 sampled local neighborhoods in dimensions 27,55,111 passed. These upper constructions are not exact minima for the higher dimensions.

## Dimensions 19 and 20

[New quotient-rank theorem and shell certificates](im-results/quotient-rank-nine-agent35.md): no improvement over uniform density 1/16 is possible in Q19 or Q20 for a PDS invariant under a translation subgroup of quotient rank <=9. The sole surviving size profile forces a folded-six-cube quotient and an impossible four-color edge coloring of K5. Unrestricted bounds are **26320 <= gamma_p(Q19) <= 32768**, **52640 <= gamma_p(Q20) <= 65536**; an improvement cannot contain codimension7. If the smallest codimension is9 or13 the Q19-normalized mass is at least29280 or26448, respectively. All shell multipliers and quotient/weight-count arithmetic have [exact rational checks](sims/quotient-rank-check-agent35.py). [Rank-ten profile exclusion](im-results/rank-ten-fiber-obstruction-agent35.md): a mass-56 quotient with codim13 and19 alone is impossible, by the folded Q6 reduction, analytic pair-tiling obstructions and exact finite CSP. [Mixed-profile Fourier certificates](im-results/rank-ten-mixed-obstruction-agent35.md) exclude both mass60 profiles (32,8,20), (8,24,28) via rank-three fiber projection and three exact integer moment separations. **The sole remaining rank-ten improvement profile has total56, codim15 mass24 and codim19 mass32 (density 7/128).** [Further structural obstruction](im-results/rank-ten-codim15-structure-agent35.md) excludes size16 and parallel low components, leaving three size8 components with distinct direction subspaces; high XOR lies in their common intersection. [Analytic rank-ten completion](im-results/rank-ten-completion-agent35.md): the triple-subspace Fourier constraint, intersection geometry, and a Parseval contradiction exclude all nonparallel configurations. **No improvement over density 1/16 is possible at quotient rank <=10.** Any improved PDS has translation stabilizer dimension at most n-11. The unrestricted exact minima remain open.

Next: independent review and comprehensive priority assessment; rank eleven and stronger unrestricted bounds.

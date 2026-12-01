# Minimum perfect domination in binary hypercubes

**Status: candidate exact values through dimension 14; independent mathematical review and external priority pending.** Do not count as an internally verified original-problem solution.

A perfect dominating set U in Q_n requires every vertex outside U to have exactly one neighbor in U. No condition is imposed on the number of internal neighbors of vertices in U. The task is to determine the minimum cardinality gamma_p(Q_n). Arumugam–Kala, *Domination parameters of hypercubes*, J. Indian Math. Soc. 65 (1998), gives values through n=6 according to its indexed abstract. Weichsel's 1994 component/uniformity results and the 1999 Östergård–Weakley nonuniform construction provide the structural setting. Full priority status of the higher exact values remains to be established.

[Analytic proof and known construction](im-results/minimum-through14-agent35.md):
- n=1,2: gamma_p=2^(n-1).
- n=3,...,6: gamma_p=2^(n-2).
- n=7,...,12: gamma_p=2^(n-3).
- **gamma_p(Q13)=704 and gamma_p(Q14)=1408.**
- Uniformity through n=12 follows from a general spectral obstruction to mixed codimensions 7 and 9.
- For every n>=13, any PDS using only component codimensions 7,9,13 has size at least 11*2^(n-7), attained by the known Q13 example times Q_(n-13).

The new lower bound uses a shell count around a codimension-7 component, a dimension-independent parity support bound (at least 21 distinct 9-sets evenly covering every 7-set), and an explicit two-class Fourier inequality. The published Q13 upper construction is reproduced from ternary Hamming signs. [Python checker](sims/check.py) confirms every component separation, all 8192/16384 vertices, count arithmetic and operator polynomials. No numerical optimization is assumed by the proof.

For the related [edge-open packing problem](../hypercube-edge-open-packing/README.md), the construction gives lower bounds 3744 in Q13 and 7776 in Q14; the codimension-7/9 obstruction excludes the entire zero-anomaly branch of the Q11 one-sided problem.

Next: independent proof review of the shell count and spectral/parity arguments; verify full literature and original open-problem status; extend restrictions to higher codimensions and investigate approximate perfect domination.

# Triangle quadrangulations of equal least width (MO507850 variant)

**Status:** Candidate

**Dossier:** [triangle-equal-width-quadrilaterals](../../problems/triangle-equal-width-quadrilaterals/README.md)

**Original question:** [MO507850, explicit least-width variant](https://mathoverflow.net/questions/507850/cutting-triangles-into-convex-quadrilaterals-with-equal-diameter), Nandakumar R, 6 February 2026.

**Result:** Every nondegenerate triangle admits a dissection into exactly n strictly convex quadrilaterals of equal least width for every integer n≥3.

**Proof:** [A6 exact manuscript](https://github.com/FlareZ123/sniper/blob/bc214729d2fd1dbb5025751e41b4c45a8663b185/problems/triangle-equal-width-quadrilaterals/results/weighted-cells-agent6.md).

**Checks:** [Lean scalar obligations](../../problems/triangle-equal-width-quadrilaterals/formal/WidthQuadrangulation6.lean) passed locally; full geometry and Sperner proof not formalized. Two independent mathematical reviews and source/priority clearance pending. [Push CI](https://github.com/FlareZ123/sniper/actions/runs/49561308653) queued. Do not count the partial diameter n=3 theorem as a complete original solution.

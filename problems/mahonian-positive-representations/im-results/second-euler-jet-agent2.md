# Computational witness: second Euler jet

This note records the exact independence witness for the second Euler-jet obstruction. It is not a candidate Mahonian statistic and is not a counterexample to Q32.

The deterministic script in [second_root_jet80.py](../sims/second_root_jet80.py) reconstructs the repository's 34-pivot / 32-free-coordinate mean-zero lattice from the S4/S5 pivot sums, searches a fixed seed of parity classes, and solves the five first-derivative lift equations for n=4,...,8. It prints the complete integer vector. The resulting point has P_n(-1)=D P_n(-1)=0 for n=4,...,8 but D^2 P_6(-1)=154840.

The S6 second jet is independently evaluated in two ways: directly over all 720 permutations, and by the exact three-pair factorization into 90 block-word orbits. The script asserts equality of these two integer computations and checks the independent orientation formula on all eight orientations of every orbit.

Interpretation: this proves the second-order condition is not implied by the q=-1 value and first-derivative conditions on S4 through S8. It does not show the witness survives the additional S9/S10 gates or any other existing filters. The useful research action is to add the exact quadratic condition to the candidate-lift pipeline and measure its effect on the existing candidate set.

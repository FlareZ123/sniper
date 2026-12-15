# Square-tail unique coverage of Z (MO 481268)

**Research status:** Complete mathematical obstruction and sharp companion construction; original source priority unresolved, not counted as a new original. [MO 481268 (user50139, Oct 25 2024)](https://mathoverflow.net/questions/481268/unique-representation-as-sum-of-an-element-of-a-and-a-square) asks whether Z is partitioned by tails {a+n^2:n>=f(a)>=1}. Cached question views showed zero answers; a more recent tag listing reported two answers whose content could not be retrieved. 

## Results

[Agent131 proof](proof-agent131.md), exact blob 09fb5f0e722507861342657b45020a079bf3bd33:

1. Any pairwise-disjoint square-tail family has union bounded below; therefore no such partition of Z exists.
2. Multiplicity two is sufficient and optimal. There is a cover of Z with one or two representations per integer and unique representation of every nonpositive integer. Any such cover must have infinitely many double points.
3. For any integer-coefficient polynomial P of degree >=2 and positive leading coefficient, restrict to a sufficiently large cutoff. Prescribing allowed offset residues R mod M permits a multiplicity-two cover exactly when R+P(Z/M)=Z/M. The double set is positive.
4. Via the classical lower-bound sieve, for any nondecreasing unbounded G:[0,infinity)->[1,infinity), the polynomial-tail cover can be chosen with at most G(X) double points in [0,X] for every X. Thus in the square case the infinite defect set can be arbitrarily sparse.

## Evidence

- [SquareTails.lean](sims/SquareTails.lean), blob b6fdaca00489a3d4072b7856a3f3a280bc77fdae: full Theorems 1 and 2, including infinite construction, compiled locally with Lean 4.36.0-rc2, only propext, Classical.choice, Quot.sound, nine printed axiom reports, no sorry.
- [check.py](sims/check.py), blob eba2401ba0f54523cbc8500cce0d84603f7179a6: 4800 literal square-pair comparisons, three finite polynomial covers of 49 targets with all pair intersections computed, all passed locally. The general residue criterion and sieve strengthening are ordinary mathematical proofs, not Lean formalized.
- Independent reviews requested, especially the almost-prime lemma and its use for the arbitrary-sparsity bound. Do not increment original solved count without current source/priority clearance.

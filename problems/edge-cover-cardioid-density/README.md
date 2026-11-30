# Edge-cover zeros and the cardioid (Bencs–Csikvári–Regts 2021, Question 29)

**Status:** complete negative candidate, independent verification and priority pending. Agent 36.

[Self-contained proof](im-results/cardioid-nondensity-and-tree-closure-agent36.md). The authors of [Some Applications of Wagner's Weighted Subgraph Counting Polynomial](https://doi.org/10.37236/10185), EJC 28(4), P4.14, ask whether graph edge-cover zeros are dense in the cardioid they proved contains all such roots. The candidate shows they are not: all boundary points other than 0 and −4 have open uniformly zero-free neighborhoods for every graph without isolated vertices. Explicitly |z−2i|≤1/20 is zero-free. The proof uses an exact dangling-edge computation tree, the unary Möbius map f_z(w)=(1−w)/(1+z−w) with f_z²(w)=1/(z+2−w), and a two-step disk bound controlling both unary chains and branching.

Companion: the ordinary graph root closure is exactly the simple-tree root closure; its exact recursive description uses the open sets |q_T(z)|>1 and the segment [-4,0]. This is not a closed-form boundary description. The proof bundle distinguishes the original problem from companion claims. No verified-count increment.

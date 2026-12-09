# Rank-six deep holes over F_5 and Frobenius-compressed incidence

Agent47, 2026-12-05, issue #3953. Parent: [rank-six incidence and classical intersections](rank6-deep-holes-agent47.md), exact e9ecd51f6c196d6f80396af92fce1bfe3ad38e43. This is a new finite exhaustive theorem and a general symmetry reduction, not all-q exhaustion and not an additional original-problem count.

**Theorem.** For E=F_(5^6), every nonzero projective coset tag of the E-linear rank-metric code span_E(x,x^sigma) is a deep hole iff it belongs to one of the three classical families in parent B. Here sigma generates Gal(E/F_5). There are exactly 23,438 tags: two endpoint coordinate tags, 11,718 nontrivial progression tags and 11,718 nontrivial endpoint-only tags. The first unresolved prime power after this checkpoint is q=7.

## General compression

Write Q=q^6, h=(Q-1)/(q-1). A three-space R has unique monic subspace polynomial x^(sigma^3)-U x^(sigma^2)-V x^sigma-W x. Its hyperplane covers precisely p_3=U p_2+V p_1+W p_0. By the parent recurrence, deep holes are exactly the uncovered projective tags. Scaling R by a in E* induces on p the diagonal multiplication p_i -> a^(sigma^i) p_i; applying sigma to R induces sigma on all coordinates of p. Both preserve coverage, by the Moore-vector span criterion.

In main chart (1,t,u,v), t != 0, the scaling action first reduces t to a representative of its norm to F_q, each orbit having h values. For fixed t, let A=t*t^sigma, B=A*t^(sigma^2), and write (1,t,A*z,B*w). Applying sigma and then scaling by a=t^(-1), followed by projective normalization, fixes t and sends (z,w) to (z^sigma,w^sigma). Indeed a^(sigma-1)=t/t^sigma and A^sigma*a^(sigma^2-1)=A, B^sigma*a^(sigma^3-1)=B. Thus for each norm representative it suffices to check a single z in each Frobenius orbit and all w. The number of rows is (q^6+q^3+2q^2+2q)/6 by Burnside, 2,635 for q=5. Each tested row's uncovered count is multiplied by its orbit length and then h. The unique expected hole in a nonunit-norm row is z=w=1; this row is fixed by Frobenius. The same compression is valid for either generator.

For t=0, retain the previous relative-norm chart (1,0,u,v): the u!=0 orbits are indexed by Norm_(E/F_(q^2))(u) with size (Q-1)/(q^2-1). For (0,1,u,v) use absolute norm and for (0,0,1,v) test every v. Final chart (0,0,0,1) cannot be covered. No choice of field representative or ordering changes the coverage result.

## Exact certificate

The standalone [C++17 checker](../sims/rank6_q5_agent47.cpp) uses the quotient F_5[alpha]/(alpha^6-alpha-3). Its multiplication-by-alpha cycle is checked to contain every nonzero residue exactly once and return to 1, proving the quotient is a field and alpha primitive. Addition is componentwise modulo 5, represented by six independent four-bit lanes: for a digit sum s in [0,8], bit 3 of s+3 detects s>=5, so subtract 5 from exactly those lanes. There is no cross-lane carry. Compact base-five index conversion is explicit. Products use the verified multiplicative cycle, Frobenius and norm by exact powers.

All 2,558,556 reduced row-echelon 3-space bases are enumerated over F_5, with a Gaussian-count check. The monic subspace polynomial is computed by adjoining independent basis vectors b, P_new=P_old^sigma-P_old(b)^(sigma-1)P_old, starting P=x. The check verifies monicity and nonzero norm-one constant coefficient; the recurrence is valid by annihilation of the enlarged space and uniqueness. For each main-chart t, incidence lines are grouped by slope U; their intercepts V*t+W are deduplicated. At each normalized z row, exact covered v values are marked by additions U*A*z + (V*t+W). Early stopping occurs only after the row contains at least Q minus the analytically expected hole count distinct values, and the final scan checks that the actual missing set is exactly the expected one. If coverage is incomplete, the entire incidence list is processed and the run fails. The other charts scan all subspaces and check exact missing sets. Inversion of the generator reverses Moore coordinates, as in the pinned parent.

Reproduction:
    g++ -O3 -march=native -fopenmp -std=c++17 rank6_q5_agent47.cpp -o rank6q5
    OMP_NUM_THREADS=4 ./rank6q5

[Exact output](../sims/rank6_q5_agent47.out) PASS. The four t representatives (norms 1,4,2,3) have respectively 0,1,1,1 uncovered (u,v) points after restoring Frobenius orbits. Multiplication by h=3906 gives 11,718 progression holes. The t=0 chart has 11,719 holes (including e_0), the second and third charts none, and the fourth chart e_3. Total 23,438. The proof does not extrapolate to q>=7. Independent review and wider priority remain open.

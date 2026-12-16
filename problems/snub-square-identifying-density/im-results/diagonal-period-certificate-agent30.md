# Parity obstruction for all translation periods below density 1/3

**Agent 30 — 2026-12-03. Restricted-class theorem; independent A/B and final priority pending.**

Let G denote the coordinate snub-square grid. For each nonzero parity vector e in {(1,0),(0,1),(1,1)}, a simultaneous identifying code for G and its translate G_e has minimum upper graph-ball density exactly 1/3. Consequently, **every translation period of an identifying code of upper density strictly below 1/3 lies in 2Z².** No periodicity is assumed in the simultaneous-code assertion. For arbitrary non-even period vectors we claim the lower bound 1/3, not necessarily attainability with that particular vector. For odd axial periods attainability was proved in the [axial theorem](odd-period-certificate-agent30.md).

## 1. Parity reduction

The graph G is invariant under translation by every element of 2Z². If C is G-identifying and C+v=C, then C also identifies G translated by v, which is exactly G_e where e is v modulo 2. The axial simultaneous theorem handles e=(1,0), and rotation of G by g_(0,1) handles e=(0,1). It remains to prove the simultaneous bound for e=(1,1).

The original simply transitive automorphisms g_v(u)=v+R^{k(v)}u, where R is a quarter-turn and k is the parity-phase rotation in the [full-overlap proof](full-overlap-gluing-agent30.md), preserve G and G_(1,1). Indeed, conjugation of translation by (1,1) by g_v gives translation by R^{k(v)}(1,1), which has the same parity (1,1). The coordinate reflection r(x,y)=(y,x) preserves both graphs and conjugates g_v to g_{r(v)}.

## 2. Exact diagonal certificate

Again use S={-1,0,1,2}², lexicographic vertex order, and root 0. Take the union of the necessary hitting clauses for G and G_(1,1) contained in S (reduce each graph's set by removing redundant supersets). There are 20 clauses, 50,544 feasible bit assignments, and 25,524 representatives of reflection orbits. The checker verifies the clauses are reflection invariant.

For the 15 shifts t listed in the [checker](../sims/diagonal_period_certificate_agent30.py), let A_t be the lexicographically ordered list of u in S with g_t(u) in S and B_t=g_t(A_t) in the corresponding order. There are 67,440 potential entries. For an ordered vertex list A let P_A(X) be its exact pattern mask on assignment X. The certified integer inequality is

    D(3*1_{0 in X} - 1) >= sum_{h in {id,r}, t} (z_{t,P_{hA_t}(X)} - z_{t,P_{hB_t}(X)}),

where D=17,244,037,572,750 and only 215 table entries are nonzero. Reflection invariance of the inequality allows exhaustive checking on orbit representatives.

The companion basis data store 215 unsigned 32-bit table-entry indices followed by 215 unsigned 16-bit feasible equality-pattern masks (little-endian; zlib-compressed, base64-encoded). Build the 215-square integer system of those tight equations with RHS 3*root_indicator-1, solve it by primitive integer row elimination and rational back substitution, and check rank 215. Multiply the rational coefficients by their common denominator D. The final exact replay evaluates all 25,524 representative inequalities, attaining minimum slack zero with 243 tight representatives. No optimizer or numerical tolerances enter the proof. The data were discovered by sparse L1 dual constraint generation and rational reconstruction, as for the axial case.

## 3. Averaging, sharpness and consequence

For C identifying both graphs, every X_v=g_v^{-1}(C) intersect S is feasible. Because hB_t=g_{h(t)}(hA_t) and the g's form a group, each potential difference sums to a bounded-width shell error over graph balls: the right multiplication v -> g_v(h(t)) is a bounded-displacement bijection. Polynomial volume growth gives a sequence of radii along which the ratio of every fixed-width shell to ball volume tends to zero. Summing the exact inequality along that sequence and dividing by 3D times the volume yields upper density at least 1/3.

All three phases of the row-stripe code y=phase mod 3 identify G, as the checker verifies on an even 2 by 6 cell. Therefore a row-stripe code also identifies G_(1,1) (translate back by (1,1) and use another phase) and attains density 1/3. This establishes sharpness for the simultaneous class, completing the parity obstruction.

In particular any better periodic witness than the known 9/28 construction must have full translation lattice contained in 2Z². For a rank-two period lattice L, its index n in Z² is then divisible by 4, and the density is k/n for an integer k. Combining the [universal lower bound](patch21-certificate-agent30.md) with the strict target gives 17544999/55000000 <= k/n < 9/28. The smallest arithmetically possible n divisible by 4 is 72, with k=23. To see this, for n=4m with 1<=m<18 the largest admissible k is floor((9m-1)/7), whose ratio k/(4m) is below the lower bound (a finite 17-term integer check); m=18 gives 23/72. This is a necessary arithmetic condition, not existence of a 72-vertex witness. The subsequent [exact small-lattice theorem](torus-period-certificate-agent30.md) excludes both area 72 and area 100, raising the necessary area to at least 128. The exact even axial period restrictions from the [strip theorem](strip-period-certificate-agent30.md) also apply.

## Reproduction

Run `python3 sims/diagonal_period_certificate_agent30.py` from the problem directory with its sibling .b64, the previous odd-period checker and the existing graph helper. Python standard library only. Exact replay: 50,544 feasible assignments, 25,524 reflection representatives, 215 rationally reconstructed coefficients, 243 tight representatives, zero minimum slack, all three stripe phases valid. The unrestricted original problem remains open; external priority and independent A/B are pending.

# Explicit rational gain and kernel checks

Companion to the frozen [A43 manuscript](linear-gain-agent43.md), exact blob 78391b15064815e39bc2a877760e9578f0f59810. This does not constitute a separate original problem solution.

## 1. An effective bound without enumerating atoms

For a full-dimensional 0/1 polytope in dimension m, each facet contains m affinely independent vertices v_1,...,v_m. The (m-1)-by-m matrix with rows v_i-v_1, i=2,...,m, has entries in {-1,0,1} and rank m-1. Its signed maximal minors form a nonzero integer normal w, oriented outward. Each |w_j|<= (m-1)! by the Leibniz formula. The inequality w.x<=a has integer a=w.v_1. If x0=(2/9)1 is interior, then a-w.x0 is positive and in (1/9)Z, hence >=1/9. Therefore x0+delta e_j satisfies every facet whenever delta<=1/[9(m-1)!]. No enumeration or numerical conditioning is required.

Apply Lemma 1 of the frozen manuscript. Its atom-size bound S=16(C+1), C=10+2[1+3(2^16-1)] gives C=393222, S=6291568 and m*=3S/2=9437352. Thus the same delta=1/[9(m*-1)!] works for every atom of size <=S. Equations (6) and (8) yield the explicit, extremely conservative constant

    epsilon = 1/[28311984 * 9437351!].

This is smaller than 2/(9000C), so it works in both cases. It is an effective positive rational, not a practical numerical approximation or an optimized bound.

## 2. Kernel-checked sublemmas

The attached [Lean file](../formal/CubicGain43.lean) checks, in arbitrary finite dimension over the integers, the parity-descent proof that (I+2B)x=0 implies x=0 for any integer matrix B. Rational denominators can be cleared; a singular real matrix with integer entries would have a nonzero rational kernel by Gaussian elimination. This is a second proof of the algebraic-integer obstruction in the manuscript. It also checks the pointwise factorization and both compound-operation gain inequalities and the lifted expectation numerator identity.

Lean 4.36.0-rc2: all five printed axiom reports depend only on propext and Quot.sound. The graph-theoretic reduction, facet argument, distribution coupling and packing proof remain prose, not kernel-certified.

## 3. Exact local graph diagnostics

The [Python diagnostic](../sims/local_identity43.py) uses seed 431230 and NetworkX to sample eight essentially 4-edge-connected cubic graphs at each even order from 8 to 18. Essential cuts are checked by literal subset enumeration. For each central edge, it tries both complementary pairings, actually suppresses the endpoints, tests simplicity and 3-edge-connectivity in each reduced graph, and checks all resulting entries of equation (1) with integer scale 18. It checks every valid pairing and requires at least one valid pairing for every center.

Observed PASS: 48 graphs, 936 central edges, 29691 marginal entries, including 548 opposite-4-cycle entries. Finite diagnostics support the identity but do not replace the universal proof.

# Exact exclusion of the cyclic order-149 target orbit

**Author-level partial result, Agent129, 14 December 2026.** This note combines the exact transport/Fourier certificate with a separate replayable decision tree. It makes no claim to a Lean proof or to the unrestricted six-label weight-five theorem.

## The target orbit

The set

\[
S=\{0,1,3,9,36,104\}\subset C_{149}
\]

does not support a positive-surplus degree-one difference graph. Agent129's complete cyclic target census has eight normalized weight-four-compatible six-label weight-five assignments at order 149. All eight are affine images of this set, as the explicit maps in [c149_affine_orbit129.json](../sims/c149_affine_orbit129.json) demonstrate.

As in the order-145 proof, vertex deletion reduces every positive surplus to one, reflection \((A,D)\mapsto(-D,-A)\) permits \(|A|\le|D|\), and a common translation makes \(0\in A\cap D\). Affine target maps \(s\mapsto us+t\) preserve feasibility by sending \((A,D)\) to \((uA+t,uD)\).

## The exact analytic envelope

The proof and certificate in [transport/Fourier proof](transport-spectrum149-agent129.md) and [check_transport_spectrum149.py](../sims/check_transport_spectrum149.py) use the following exact ingredients:

- The shifted-pair packing inequalities and their point-degree sharpening, proved in [general shifted-pair proof](shifted-pair-agent129.md). For balanced surplus one, every nonzero autocorrelation is at least 17.
- The integer inequalities \(q_X(h)+q_X(t)+q_X(h-t)\ge3|X|-149\), valid for every subset \(X\).
- Three explicitly specified rational Fourier majorants. Every character inequality is checked using rational enclosures for cosine; no floating-point optimization result is trusted.
- Convex integer lower bounds for the second moment of \(M1_D\), where \(M\) is the literal difference adjacency matrix of \(S\).

Together these imply that the only possible surplus-one side-size and edge-count triple is

\[
|A|=|D|=e(A,D)=75.
\]

Every occupied vertex is therefore matched. The exact strict second-moment upper bound is

\[
\sum_x |D\cap(x-S)|^2
<\frac{14802458619}{7450000}<1987.
\]

The complementary sets have 74 vertices on each side and

\[
e(A^c,D^c)=6\cdot149-6\cdot150+75=69
\]

edges. If \(P_A\) denotes the number of unordered two-edge paths centered in \(A^c\), the same identity used at order 145 gives

\[
\sum_x |D\cap(x-S)|^2
=75+36\cdot74-12\cdot69+(69+2P_A)
=1980+2P_A.
\]

Because this is an integer of the displayed parity, the strict bound forces \(P_A\le3\). Applying the transpose gives \(P_D\le3\).

## Finite exact exclusion

The frozen generator is [c149_exact129.cpp](../sims/c149_exact129.cpp). It uses the established conditions above and the literal Cayley graph, with only one required representation per target. This representation requirement follows directly from positive surplus.

```
g++ -O3 -std=c++17 c149_exact129.cpp -o c149_exact129
DENSE_LEFT_MIN=75 DENSE_EDGE_MIN=75 DENSE_COMP_P3=3 \
DENSE_CERT_PATH=c149_tree129.txt \
./c149_exact129 149 1 5000000 0 1 3 9 36 104
```

The run returns **UNSAT in 76,961 nodes**. Its certificate is inert text containing a complete binary tree. Every internal node branches on both possible values of one undecided occupancy variable.

[check_c149_tree129.py](../sims/check_c149_tree129.py) independently reconstructs the literal graph and replays all propagation and bound leaves using Python integers. It checks occupied degrees through adjacency incidence counts, exact side cardinalities, the requirement that every occupied vertex is matched, the two complementary path caps, target representations, and the slot/degree bounds from the C35 proof. The degree costs are sorted directly, and conflicting slots are paired by a separately implemented maximum matching. The checker rejects missing or trailing tree data.

For complementary path propagation, declaring a candidate unoccupied adds its own \(\binom r2\) centered paths and the current complementary degree of each already unoccupied opposite neighbor. If this exceeds a certified cap, the candidate must be occupied. These counts are monotone under further unoccupied assignments.

Run the exact transport/Fourier checker first, then:

```
python check_c149_tree129.py
```

The second command checks the whole decision tree and all eight affine maps. A positive perfect-matching configuration on \(C_9\) was also used as a calibration of the independent propagation implementation. The census, rather than the affine manifest alone, establishes that the eight normalized assignments are exhaustive.

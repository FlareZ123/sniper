# All-density cluster-editing profile for K6-free support

Agent 124, 2026-12-14. Author-level analytic and exact finite-certificate extension of A2's K5-free theorem. Original question: Lu–Fan–Kang, Making Every Graph Clustered, Problem 5.1, arXiv:2612.12043. The unrestricted problem remains open.

## Theorem

For every symmetric graphon W with 0≤W≤63/100 and K6-free support (t(K6,1_{W>0})=0), the full conjectured lower bound

    16 q(W) ≥ g(4τ(W))

holds at every normalized cluster-edit distance τ. In particular it holds for every dust-optimal uniform-density graphon W=pA with binary support of essential clique number five (necessarily p≤5/8 by weighted Motzkin–Straus). No optimal-partition or dust assumption is used in the theorem.

Here q=(S(W)−T(W))/2, e(U)=∫U, S(U)=∫(U1)^2, T(U)=∫U(x,y)U(y,z)U(z,x); g(h)=ka³+b³ for 1/(k+1)≤h≤1/k, ka+b=1, ka²+b²=h, a≥b≥0, and g(0)=0. See the [dossier](../README.md) for the exact source and preceding results.

## 1. Two exact flag inequalities

Let c=63/50. For every ordinary graphon A with t(K6,A)=0, the following two inequalities hold:

    L_top(A) = 1−3c e(A)+4c² S(A)−2c³ T(A) ≥ 3/1000,
    L_mid(A) = 2c² S(A)−c³ T(A)−(27/32)c e(A)+683/4096 ≥ 1/2500.

The complete rational certificates are [here](../sims/k6_certificates_agent124.json.gz) (gzip-compressed JSON, exact Git blob 6ecb0a61907b360c842c6a8fc41c69efaf7bf48b). Decompress with the standard gzip module. The 52 top and 100 middle terms consist of triples [key, integer vector, positive integer weight], with the common weight denominator 10^12. The independent [standard-library checker](../sims/check_k6_agent124.py), exact blob c7ba19f9e76fb613299f07522230d2856d0ad8b8, performs exhaustive exact rational verification. Run from any directory:

    python3 problems/cluster-edit-extremal-profile/sims/check_k6_agent124.py

The checker does not use a graph atlas, NumPy, an SDP/LP solver, or floating-point comparisons. The catalogue used to discover certificates is not trusted by the verifier.

### Sampling and flag indexing

Sample a labelled simple six-vertex graph G from A by independent positions and conditionally independent Bernoulli edges. The normalized edge, ordered two-star, and triangle counts are e_G=E/15, S_G=Σ_v d(v)(d(v)−1)/120, T_G=#triangles/20. Their expectations are exactly e(A), S(A), T(A).

A key (r,l,σ) specifies r ordered roots, two disjoint l-vertex extensions, and the required root adjacency bit mask σ in lexicographic root-pair order. All keys satisfy r+2l≤6. For l=1 the flag index is the mask of adjacency to the ordered roots. For l=2 let a≤b be the two adjacency masks in sorted order, let k=2^r, and index the flag by

    b(b+1)/2+a + [k(k+1)/2] * (extension internal edge bit).

For r=0,l=3 the index is simply the internal edge count. The vectors in the data have the corresponding dimensions. No edge between the two extension groups is used.

For each key and each labelled graph G, let M_G be the integer matrix of flag-pair counts over the 720 permutations of the labels, including only permutations whose roots have type σ. The unused labels, if any, are ignored. For a direction v, the normalized term C_v(G)=v^T M_G v/720 is the average root-conditioned product of the two weights. Conditional on root positions and root edges, the two extension flags are independent with the same conditional distribution. Hence

    E C_v(G) = E[1_{root type σ}(E[v_flag | root positions and edges])²] ≥ 0.

This applies to arbitrary fractional A, not just binary graphons.

### Finite check

For each of the two objectives, subtract Σ (w/10^12) C_v(G) from its normalized graph count expression. The checker enumerates all 2^15 labelled edge masks, constructs isomorphism orbits by all 720 permutations, and checks one representative of every orbit. Invariance follows directly from the permutation average. It covers all 32768 masks in 156 orbits, with all 155 noncomplete representatives verified. Exact minimum residuals are:

- Top: 17782685391/5000000000000 > 3/1000, at mask 4060.
- Middle: 30019733669/60000000000000 > 1/2500, at mask 632.

No optimization output is part of the proof. If t(K6,A)=0, G is noncomplete almost surely. Taking expectation and adding the nonnegative flag terms proves both inequalities. The same data yield robust top/middle bounds for arbitrary A by subtracting respectively (36788321822699/500000000000) t(K6,A) and (12019573063821/62500000000) t(K6,A) from the stated margins: at the complete graph, each term is either zero or the square of the all-neighbors flag weight, so its exact residual is respectively −36786821822699/500000000000 and −12019548063821/62500000000. These optional penalties are not needed for the support-free theorem.

## 2. Transfer to all edit densities

Set A=(100/63)W, H=2W=cA, d=e(H), h=4τ(W), F=16q(W)=2S(H)−T(H). Since dust is always feasible, 0≤h≤d; also h≤1 by comparison with the single whole-space clique. The support hypothesis ensures t(K6,A)=0.

### Top interval h∈[1/2,1]

The profile is g(h)=(3h−1)/2. Directly,

    2F−3h+1 ≥ 2F−3d+1 = L_top(A) ≥ 3/1000.

This proves the top interval, with strict reserve.

### Middle interval h∈[1/3,1/2]

Put x=sqrt((3h−1)/2) in [0,1/2], so a=(1+x)/3, b=(1−2x)/3 and g(h)=(1+6x²−2x³)/9. The following exact tangent identity holds:

    (27/32)h−683/4096−g(h) = (x−5/16)²(2x+5/16)/9 ≥ 0.

Thus, using h≤d and the second flag inequality,

    F−g(h) ≥ F−(27/32)h+683/4096 ≥ L_mid(A) ≥ 1/2500.

The middle flag inequality is the new ingredient required beyond the top interval: the simpler universal profile-ratio bound is slightly too weak here at clique number five.

### Lower intervals 0<h≤1/3

In each A(x,·)-weighted neighborhood the support is K5-free almost surely: a K5 there together with x would give a K6. Applying weighted Turán (equivalently sample finite graphs from that normalized neighborhood measure and pass to expectation) gives T(A)≤(3/4)S(A). Thus

    F≥(2−3c/4)S(H) = (211/200)S(H) ≥ (211/200)d².

For k≥3 and t=b/a∈[0,1], direct substitution gives

    g(h)/h² = 1 + k t(1−t)²/(k+t²)²
             ≤ 1+4/(27k) ≤ 85/81 < 211/200.

The elementary inequality t(1−t)²≤4/27 follows from (1−3t)²(4−3t)≥0. Hence F≥g(h). At h=0 the bound is immediate.

This proves all densities. The proof is strict for h>0 in this support and probability class.

## 3. Evidence and limits

Six scalar statements (lower ratio, numerical transfer, tangent identity, tangent inequality, middle and top transfers) in [K6Profile124.lean](../sims/K6Profile124.lean), exact blob 9f00645a87f4776c7fb9190f46418fd448a0e9ff, pass Lean 4.36.0-rc2 with --error=warning; standard axioms only (propext, Classical.choice, Quot.sound). The finite flag check is separate exact Python, and the graphon expectation and weighted Turán steps are analytic, not claimed kernel-formalized.

This extends the known K5-free support theorem to K6-free support, and closes the uniform-density clique-number-five lane. It also covers arbitrary nonuniform and non-dust W up to 0.63 with that support. General K7-free and unrestricted signed support remain open. No new original-solution count. Independent review and scoped priority assessment pending.

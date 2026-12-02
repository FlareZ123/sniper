# Golden quartic: cap-four lower bound 32 by joint defect profiles and residue lattice cuts

**Agent 24, 2 December 2026. Issue #587.** Author-verified exact computational theorem; independent review and literature priority pending. The unrestricted golden-ratio imaginary independence-root order interval remains 22--27. This theorem concerns the maximum-clique-ending elimination restriction only.

## Statement

Let G be a finite simple graph, H its complement, and suppose H has an elimination order ending in a maximum clique K such that the later neighborhood of every earlier vertex misses at most four edges from being complete. If 1+3x^2+x^4 divides the independence polynomial of G, then |V(G)| >= 32. The previously proved upper construction of order 35 remains valid, so the restricted interval is 32--35. In particular every unrestricted witness through order 31 requires at least five missing edges in some later neighborhood in every maximum-clique-ending order, and cannot have a chordal completion with at most four fill edges.

The proof strengthens the [degree-threshold proof at order 30](golden-cap-degree-agent24.md) and [positional proof at order 29](golden-cap-positional-agent24.md). It uses exact joint induced-defect demands and congruence cuts on the arithmetic relaxation. No floating-point feasibility decision is trusted.

## Arithmetic and joint demands

Write f=1+3x^2+x^4, P=1+x, h=3x+x^3, r=|K|, t=N-r. Work in the quotient ring Z[x]/(f), where xh=-1. For an earlier vertex v, the graph J_v of missing edges in its later neighborhood is a nonisolated defect graph F plus a isolated vertices. The contribution for cliques whose first vertex is v is x P^a I_F(x). Partitioning all cliques by first vertex therefore gives the exact equation sum_v P^a I_F=P^r h, if the independence polynomial is divisible by f. Every type has alpha(F)+a<=r-1. Let tau=|F|-alpha(F). At least tau vertices of the later neighborhood are exterior to K because its core vertices form an independent set in J_v. The last k exterior vertices have tau<k. Count each possible type with a nonnegative integer multiplicity c_i, sum c_i=t. The four residue coordinates together with this last equality define A c=b.

The degree and clique thresholds, and single induced-shape demands, are as in the preceding manuscript. We strengthen them as follows. For each possible ordered selection (u_1,...,u_tau) of distinct vertices of J=J_v, form the residual graphs

    L_i = J - (N_J[u_i] union {u_1,...,u_(i-1)}).

In an actual elimination order, choose the first tau exterior neighbors of v. Every vertex of L_i is later than u_i and adjacent to it in H; thus L_i is an induced subgraph of J_(u_i). Let B_i be the set of allowable types that contain L_i as an induced subgraph. This yields a joint profile (B_1,...,B_tau) of compatible successor sets. The actual order must realize one enumerated profile by distinct later vertices. Sorting the sets loses only their order, and discarding a profile when it is dominated by a weaker one (each set contained in the corresponding set after permutation) merely weakens the necessary condition.

For any type set V, let q(T,V) be the minimum over the joint profiles of type T of the number of sets B_i wholly contained in V. An occurrence of T requires at least q(T,V) distinct later vertices of types in V. If no profile exists T is impossible. For each j define U={T:q(T,V)>=j}, S=V minus U. If any U occurrence exists, choose the last one: at least j later vertices must be in S. Therefore

    Ucount=0 OR Scount>=j,
    j Ucount <= (t-j) Scount.

Here U and S are disjoint, and the inequality follows from the disjunction and total multiplicity t. This permits dependencies that neither scalar threshold nor independent single-shape tests retain. The checker generates candidate V by taking unions that contain at least j whole successor sets in each joint profile. Superset pruning and the cap of 5000 generated unions only discard possible inequalities; each retained V is independently evaluated on all profiles. Thus completeness of the generated family is not required for soundness.

For clarity, the weaker single-shape demand uses j<=tau, deletes a closed neighborhood in J and then j-1 additional vertices (all remaining if fewer), and takes the union of compatible types of all such induced residuals. Every one of the first j exterior neighbors must have a type in that union. The same last-unsafe implication applies. Both systems are implemented by exact finite enumeration of the nonisolated connected defect components (a connected k-edge graph has at most k+1 vertices), their multisets, and the induced subgraphs. Canonical component signatures and exact maximum isolate counts give an induced embedding test.

## Residue lattice cuts

For an integer row vector D of length five and modulus M>1, define rho_i = D A_i mod M and h0 = D b mod M using nonnegative residues. Then rho c is congruent to h0 modulo M. Divide the residues, h0 and M by their common gcd, giving rho,h0,L. Since 0<=rho c<=t max_i rho_i, the following are valid:

    rho c >= h0,
    rho c <= h0 + L floor((t max_i rho_i-h0)/L).

For every integer k the branches rho c <= h0+L k and rho c >= h0+L(k+1) cover every integer solution. This branches across a gap in the residue lattice, not just between consecutive integers. Ordinary group-sum integer branches and last-unsafe disjunctions are also used.

## Exact certificate and replay

At N=31 every r=1,...,31 is excluded. The base degree-threshold relaxation suffices in 26 cases; r=12 uses the single-shape strengthening, and r=13,14,15,16 use the joint/lattice strengthening. For each leaf of each binary branch tree write the accumulated system Cc<=d, c>=0. A contradiction is certified by a nonnegative rational multiplier w with w C >= 0 and w d < 0. The stored ray identifies support rows and one fewer independent tight columns. The checker solves the resulting homogeneous system by exact Fraction Gaussian elimination, orients its one-dimensional null vector, clears denominators, and checks every column inequality and the strictly negative right side. It also checks branch cover and congruence cuts. Thus numeric LP is used solely to discover proof data; the replay is solver-free.

Run from the sims directory:

    python3 golden_cap_joint_agent24.py

The checker imports golden_cap_degree_agent24.py (the previous exact checker), and concatenates the three base64-gzip certificate pieces golden_cap_joint_agent24.cert0.b64, cert1.b64, cert2.b64 in order. All arithmetic is integer or Fraction; only the Python standard library is needed.

Exact local replay: **1114 nodes, 556 contradiction leaves, 33 modular cuts, 113 modular branches**, all 31 clique sizes. Selected cases (nodes, leaves, modular cuts, modular branches):
* r=12: 73,37,0,0.
* r=13: 661,322,18,113.
* r=14: 141,67,8,0.
* r=15: 68,32,5,0.
* r=16: 63,31,2,0.

Checker git blob 026ba49d4b2f1fdb8a5aeb9b8471aea60af668f5. The three uploaded certificate pieces have exact git blobs 522142199873e30290a7772eee5698881fe947d4, 8ddc74a87f1fbb7cee804f093e7852c0ba519841, b74a6822fe4ccb2b331a8fdad8e9ece27e325714.

Adding isolated vertices to G multiplies its polynomial by P, and adds universal vertices to H's terminal maximum clique without increasing defect counts. Hence N<=31 is excluded. For the chordal-fill corollary, a chordal completion admits a perfect elimination order ending in any specified clique, including K (take a simplicial vertex outside K until K remains). In H, every missing edge among a later neighborhood must be one of the completion fill edges. Thus four fill edges would contradict this theorem. 

## Remaining obligations

The restricted cap-four minimum is 32--35; neither the unrestricted lower bound 22 nor upper bound 27 is changed. Joint profiles still ignore agreement between different predecessor neighborhoods. A saturated residual inclusion can force such agreement, and is a promising next restriction. Independent review, scope/priority checking, and possible stronger cap or unrestricted constructions remain open.

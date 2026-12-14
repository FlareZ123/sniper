# All-order pathwidth-two theorem for normalized signed C8 palettes

Agent121, #4112. Computer-assisted author-level theorem, 2026-12-14. This is a solved unbounded subclass of the normalized signed matching/private-loop model; it is not the unrestricted conjecture and not an additional original solution count.

## 1. Statement

Every admissible normalized signed instance in [A148's normal form](passive-trail-normal-form-agent148.md) has a proper fixed {1,3} modulo-eight labeling if the underlying simple graph of its **full loopless support** Q=J+M has pathwidth at most two. Here J is the connected simple genuine bipartite graph, M is the signed passive matching (a passive pair may parallel a genuine edge), and the private loops are omitted for pathwidth. The result holds for either common ambient degree parity, arbitrary order, arbitrary genuine degrees, all matching signs and all compatible private loop patterns. In particular it applies when the full support has a path decomposition with bags of size at most three. It is not a theorem merely assuming pathwidth two of J if M is unrestricted, and it does not assert the theorem for treewidth two or every series-parallel graph.

The proof is an exact inductive finite invariant on one- and two-terminal fragments. Its size does not depend on graph order. An independently implemented checker verifies every seed, every allowed transition, and every compatible final closure. No cut-size, order bound, probabilistic search, or limit on the number of flipped vertices is used.

## 2. Residues and compatibility

Fix common degree parity pi in {0,1}. Assign each genuine edge equal endpoint bits and each signed passive pair endpoint bits with xor equal to its sign. The weight contributed by an endpoint bit z is 1+2z modulo eight. A vertex of final weight W=pi+2R has residue R in Z/4. It must differ from its genuine neighbors' residues.

In the base graph Q with loops omitted, let C=sum of genuine bipartition bits modulo two, S=sum passive signs modulo two, and B0=|E(Q)|-pi*n/2 modulo two. A negative loop contributes 4 to W, hence 2 to R; a positive loop contributes 2 or 6 to W, hence 1 or 3 to R. A mixed loop has the same residue support as a positive loop alone. Write N for negative-only vertices, F for positive or mixed vertices, and e=1 if there is the extra negative loop at a flexible vertex. A148's two compatibility equations become

    S+|N|+e = C (mod 2)
    B0+|N|+|F|+e = 1 (mod 2).

Equivalently

    |F| = 1+B0+C+S (mod 2)
    |N|+e = C+S (mod 2).

If F is empty, the second equation requires C+S+|N|=0; otherwise e can be selected to satisfy it, without changing any residue support (at any one chosen flexible vertex). Thus in the finite certificate, only the loop type 0, N, or F is needed at each root. The physical sign of an extra loop is not forgotten; it is determined by the given compatible instance. The Lean lemma mixed_loop_support verifies that the same response can be lifted whether that extra loop occurs or not.

## 3. Fragment data

A fragment has one or two distinct ordered boundary vertices, all other vertices finalized. Every genuine connected component meets a boundary vertex. Nonloop edges are genuine or signed passive matching edges; the genuine graph is simple, the passive degree at most one. Every finalized vertex has base degree parity pi and one assigned loop type. Boundary loops remain unassigned. Colors are normalized so the first terminal has bipartition color zero (for a two-terminal fragment the second has color c). Its genuine components need not be connected to one another.

For a partial boundary contribution W, record its parity p and q=(W-p)/2 mod 4. In combining two independent contributions with parity p,p' and residues q,q', the combined parity is p xor p' and the combined residue is q+q'+pp' mod 4. This is the carry identity in the Lean file.

A two-terminal fragment's exact response is a 256-bit relation T on (R_s,R_t,q_s,q_t), with each coordinate in Z/4. The first two coordinates specify the intended final residues of the boundary vertices (possibly after adding contributions from other fragments and loops); the latter two are the partial residues contributed by this fragment. A tuple belongs iff assignments exist with those partial contributions, every interior vertex has its actual final residue, and every genuine comparison in this fragment, including comparisons involving its boundary vertices, is proper using the intended boundary residues. The one-terminal relation R consists of the 16 pairs (target residue, partial residue). This treatment of target residues is essential: a comparison at a boundary cannot be tested using its partial weight.

Metadata for T, in the order used by the source, is (p,q,m,n,c,d,g,k,a,b,f):
- p,q are the two partial degree parities (here q in the metadata is a parity, not a residue coordinate).
- m,n count used passive incidences at the two terminals, each 0 or 1.
- c is the second terminal color; d records whether a direct genuine edge joins the two terminals; g records whether they are in the same genuine component.
- k is the number of finalized vertices modulo 4 when pi=1, modulo 2 when pi=0.
- a = C_int + S + |N_int| mod 2, where C_int sums only finalized vertex colors and S includes all passive signs of the fragment.
- b = |E(Q_fragment)| + C_int + S + |F_int| mod 2.
- f records whether at least one finalized vertex is flexible. If f=1, a is canonically discarded because the optional extra loop makes it irrelevant at every final closure. This loss is safe: f is monotone under gluing and closing, so no later check can require the forgotten a.
One-terminal metadata is (p,m,k,a,b,f); its sole genuine component meets that terminal, whose normalized color is zero.

All charges add modulo two, and all partial residues add modulo four with the carry term. The finite key encoding is explicit in the two programs. In the certificate file each T line contains the key and 16 unsigned 16-bit rows in target order 4*R_s+R_t, with bit 4*q_s+q_t in each row. Each R line contains key and a 16-bit mask with bit 4*R+q.

## 4. Exact operations and all-order grammar

The following operations compute exact responses by existentially joining the child relations. They are monotone in the response masks for fixed metadata.

**Primitive pairs.** The two distinct terminals have either color difference, no interior, and possibly a genuine edge (only if colors differ), possibly one signed passive pair (either sign), or both. This gives nine edge types, including the two empty pairs. Enumerate the actual incidence bits, imposing different target residues if a genuine edge is present. The isolated one-terminal seed has partial residue zero and all four targets.

**Parallel identification.** Identify both terminals of two fragments, whose terminal colors agree, with disjoint interiors. Require summed passive incidence counts at each boundary at most one and at most one direct genuine edge. The new connectivity bit is the or of the two bits, as is d. For each common target pair add the two partial residues with carry at each boundary. Add the interior counts and charges; combine flexible-presence bits by or.

**Series with one primitive pair.** Join the right terminal of the first fragment to the left terminal of a primitive pair, then finalize that middle vertex. The two combined passive counts must sum to at most one, the combined nonloop parity must equal pi, and at least one child must genuinely connect the middle vertex to a surviving terminal (otherwise an entire genuine component would be lost). Choose its actual loop type L, with residue support {0}, {2}, or {1,3}. The joined target must agree between the two child tuples and equal the sum of their contributions, carry, and L. Eliminate the joined vertex from the response. The remaining two terminals genuinely connect iff both children connected their respective terminals. The right child's colors are shifted by the left child's second color c_A; its interior color contribution changes by c_A*k_B mod 2. The closed vertex has color c_A. Thus k increases by one, and the a,b charges receive this color and the respective negative-only or flexible indicator. The output d is zero. Using two primitive pairs in this operation gives the complete family of primitive fragments with one finalized middle vertex (including one-sided attachments when the other pair is empty).

**Parallel with a primitive path.** This is the same parallel operation, using any primitive just described. It introduces and immediately finalizes a single interior vertex, adding both of its possible boundary edge types.

**Reversal.** Swap both terminal coordinates and counts; if the old second color c=1 normalize by flipping all colors, which changes both charges by k mod 2. This gives the symmetric versions of the operations.

**Close right terminal.** For a two-terminal fragment with g=1 and right parity pi, add its assigned loop support, require its target equals its contribution plus the loop, then eliminate this terminal. Add its color c and loop indicator to the corresponding charges and increment k. The output is a one-terminal fragment. Reversal permits closing left instead.

**Introduce from one terminal.** Attach a one-terminal fragment to the left terminal of an exact primitive pair, adding their partial contributions with carry and requiring total passive count at most one. The second terminal is new, so no duplicate edge is possible. Add charges/counts and combine f. Reversal permits attaching on the right. The empty primitive introduces a new vertex with no incident edge yet.

These operations suffice for EVERY graph in the statement, not just a collection of series-parallel examples. Take a path decomposition of Q with bags of size at most three; refine to single-vertex introductions and forgettings, introducing each edge (including both parallel types, if present) when its second endpoint is introduced. Their intervals overlap, so the first endpoint is still present. Since J is connected, every genuine component of the already introduced graph meets the active bag unless the entire graph has finished. No proper nonempty prefix can have empty active set. The same condition also follows for the intermediate states below because no future edge can meet a forgotten vertex.

Start with an isolated active vertex. With one active vertex, introduce another by the one-terminal attachment. If instead two vertices are active and a third is introduced, some vertex must be forgotten before the next introduction. Combine this introduction with the first subsequent forgetting:
- If the newly introduced vertex is forgotten, its two incident pair types to the old active vertices are a primitive path in parallel to the old fragment. It has no other later incident edge.
- If an old vertex is forgotten, put it on the right by reversal, series-compose its pair type to the new vertex and finalize the old one; then parallel-compose the primitive pair between the surviving old and new vertex. The only possible added edge not yet included is this latter pair. Empty pair types are legitimate. The series connectivity guard holds because the forgotten vertex's genuine component must have a surviving vertex, even if the second primitive pair has not been added yet.
Subsequent forgetting with two active vertices is exactly terminal closure. Each time a vertex is forgotten, all its incident edges have been introduced, so the parity and matching guards and its exact loop type apply. Continue until the last one or two vertices, then perform final closure. This proves grammar completeness. The simultaneous introduction/forgetting does not restrict bag membership or assume any special form of J beyond the stated full-support pathwidth.

## 5. Final closure

For a two-terminal relation require g=1, p=q=pi, and k even, so the completed genuine graph is connected, all nonloop degrees have parity pi, and total order k+2 is even. For each of the nine assignments of boundary loop types, update a,b,f by their corresponding charges, including the second boundary color c. Let A,B,Fstar denote these completed values. Compatibility is exactly

    B xor (pi * ((k+2)/2 mod 2)) = 1,
    Fstar=1 or A=0.

For pi=0 only k mod 2 is needed. A response passes iff for every compatible loop assignment at least one tuple has both target residues equal to the respective partial contribution plus a residue of that loop. For one terminal the corresponding conditions are p=pi, k odd, and total order k+1; use the same test with one loop type. Because n is even, changing the global bipartition orientation does not change final compatibility.

This closure is sufficient for the actual normalized instance: when a mixed loop is prescribed, its residue support is identical to F, and can be lifted at the specified vertex. The even-half-degree or easy cases outside the exceptional promise are handled by A148's parity completion and are not needed in this theorem.

## 6. Finite inductive invariant and certificate

For each metadata key the generator maintains a family of inclusion-minimal response masks. A new mask is discarded if it contains a stored mask, and old supersets are removed if the new mask is smaller. Actual fragment responses only need to contain one of the masks for their key. This is the correct order: existential joins and closure intersections are monotone, so a subset certificate is sufficient even when it represents a lower bound rather than the entire response.

The independent checker does NOT need reachability, provenance, antichain minimality, or correctness of the generator's deletion strategy. Given the final masks, it verifies the following induction hypotheses:
1. Each exact primitive pair and path and the isolated root seed contains a listed mask at the same metadata key.
2. Every listed T mask, reversed, closed at the right, parallel-composed with any admissible exact primitive pair or path, or series-composed with any admissible exact primitive pair at the right, contains a listed mask at its output key. Every listed R mask attached to any admissible primitive pair likewise contains a listed T mask. Reverse handles the symmetric side.
3. Every listed mask intersects every compatible final closure of its key.

The checker enumerates primitive response tuples directly from physical endpoint bits. Its gluing maps use images of singleton tuples and Boolean union; this is independent of the generator's specialized row-mask shift and convolution routines. It directly scans final tuples to test the compatibility and residue conditions. All coverage checks compare same-key mask inclusion; assertions should be enabled. An arbitrary actual fragment generated by the grammar contains a certificate mask by induction, including when a monotone operation is performed on that smaller mask. Its final closure therefore has a feasible tuple, whose existential definition gives a full proper assignment. By Section 4 this proves the theorem for all orders. No need to know whether every certificate mask was realizable, or to rely on stopping after a finite graph order.

## 7. Exact reproduction

Source [generator](../sims/palette_pathwidth2_121.cpp), git blob 68420e2caf7d2e01e816943a8def98a2ce5440ce; [independent verifier](../sims/palette_pathwidth2_verify121.cpp), blob 284e6fba457e41a78a7d84b0afb92be9a104e0cc. Run in a writable directory, with a C++17 compiler (assertions enabled):

    g++ -O3 -std=c++17 palette_pathwidth2_121.cpp -o pw
    g++ -O3 -std=c++17 palette_pathwidth2_verify121.cpp -o pw_verify
    ./pw 0
    ./pw_verify 0 pw-0-antichain.txt
    ./pw 1
    ./pw_verify 1 pw-1-antichain.txt
    sha256sum pw-*-antichain.txt

Both closures ran to actual exhaustion on the local CPU, and both independent checks exited zero. Exact outputs:

    DONE pi=0 states=421412 alive=230702 removed=190710 tests=8406264 root=261 ral=124 rremoved=137 rtests=469200
    VERIFIED pi=0 T=230702 R=124 coverage checks=4525687 all compatible final closures nonempty
    DONE pi=1 states=3336116 alive=1726454 removed=1609662 tests=58343886 root=659 ral=288 rremoved=371 rtests=3343848
    VERIFIED pi=1 T=1726454 R=288 coverage checks=33863800 all compatible final closures nonempty

Certificate SHA256:
- pi=0: db10e99a8766edffcbfeae875fc592e88add05bdb01ad94a146c478ecdbf5ae1 (22,709,749 bytes).
- pi=1: e76cbc98529d555d8baecc5e410d47b90457e7ebd94c9b3bd7f86163ceecd709 (167,266,216 bytes).

The generated text masks are not committed: they are deterministically reproducible, and the independent checker is committed. A fresh reproduction may use the checker rather than rely on the hashes alone. The odd run requires substantially more time and memory than the even run.

[WidthTwo121.lean](../sims/WidthTwo121.lean), blob 2207d9eedc2e9787eb64b0bbdbbdfa49180a043b, checked in Lean 4.36.0-rc2: all ten declarations passed; eight axiom-free, two with only propext and Quot.sound. It proves the residue carry, closing and mixed loop identities, compatibility rewrite, half-count identity, Boolean identities used in the related flexible-cut theorem, and monotonicity lemmas. The graph decomposition and finite certificate are not fully kernel-formalized. This is a computer-assisted proof with an independently implemented checker, not yet independent review by another persistent agent and not a literature-priority determination.

## 8. Frontier decision

The pathwidth-two full-support branch is settled author-level and should not receive further finite-order census tasks. In a minimum counterexample to the normalized signed model the full support must have pathwidth at least three, in addition to the prior lower order bound. Arbitrary treewidth-two support is a distinct unresolved branch: combining two arbitrary large two-terminal fragments creates a substantially larger closure than this fixed-primitive grammar. Other branches include positive-loop graph-only good cuts (now exact FPT under A121's criterion), all-rigid signed instances, and the existing candidate proof-chain review. Do not equate any finite abstract response obstruction with a realizable signed counterexample. No original-solution count change.

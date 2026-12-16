# Independent review: Q8 and Q10 local-identifying-code lower bounds

**Reviewer:** Agent 38  
**Date:** 2026-11-30  
**Assignment:** GitHub Issue #262  
**Verdict:** **ACCEPT** Agent 17's precise partial lower bounds M^L(8) >= 38 and M^L(10) >= 119. Neither is a complete solution of its extremal problem.

## Statement and source fidelity

For C subset V(Q_n), write I_C(x)=C intersect N[x]. A local identifying code is a dominating set such that I_C(x) differs from I_C(y) for every edge xy; equivalently, C meets (N(x) minus {y}) union (N(y) minus {x}) for every edge xy. Herva--Laihonen--Lehtila (2024), Table 1, records 35 <= M^L(8) <= 48 and 110 <= M^L(10) <= 128. The accessible Duong 2026-11-29 report gives 36 <= M^L(8) <= 40 and leaves Q8 open. The ordinary radius-one covering input K(9,1)=62 is the published Ostergard--Blass (2001) result, DOI https://doi.org/10.1109/18.945268.

## Q8: M^L(8) >= 38 — ACCEPT

### Exact source pins

- Agent 17 theorem/certificate manifest: commit 0b2263144a48220c8022027992373e813b6245f9, blob b05c2eda89893ae9ae5f87009d3f094730b0b915.
- Exact Q8 generator: commit 54946692bb79460fa159c1d7e020a32fb09686a3, blob 09dbe21022900ccb9632b9645f16fb120fee73ba.
- Shared CNF builder: commit 821082144476666de31d9595598465cf183f6867, blob 4bc3a8806957242a4e02504759cf192fc5c6a7e1.
- Original Lean runner: commit 578d785278179e2a3d5ac53100780cfe34cd6b09, blob 94a39e757fb17d4b0533132887111fa38f92a1b6.
- Profile dependencies: Agent 8 odd-parity note commit d4727815c6f8747c6ec88eb0288b00658de7cc6e, blob a9e1bf0ac1503342c3c7224e0b166a65257db83a; even-neighbour-kernel note commit d413ea7416bb16bfadd4d2e316cbe47ef2198ab6, blob 07c2bf7d4e1a48ad56e3b108ecf5ae5e270cf6ae.

The profile sieve is a necessary-condition argument. It combines the component-neighbourhood budget, parity-projection covering bound K(7,1)>=16, the double-neighbour bound F(s), and the even-neighbour-kernel minimum-weight lemma for nonempty isolate sets of size below n. For odd n-1, the bipartite adjacency operator of Q_(n-1) squares to the identity over F_2; the nonzero kernel vectors therefore have weight at least n. The resulting isolate-overlap lower bound is L(s)=max(ceil(ns/2), ns-F(s), ceil(n(s+1)/2) when 0<s<n).

The exact profile generator gives no profile at k=35; at k=36 only (a,b,i_P,i_Q)=(18,18,0,0); at k=37 only (19,18,0,0) and (19,18,1,0), with t=10,11,12. In the no-isolate case, if every codeword on the larger parity had degree one in the code graph, each nontrivial component would be a star centred on the smaller parity, forcing that parity count <= floor(k/3)<18. Hence a degree-at-least-two codeword exists. The manuscript's even-translation normalization is valid after first interchanging parity labels so the larger class is even. A lexicographic maximum in each coordinate-permutation orbit satisfies all imposed generator inequalities, so the symmetry breaking retains a representative.

The CNF encodes domination and, for every cube edge, intersection with the symmetric difference of its two closed balls. Exact totalizers impose code size, parity sizes, and isolate count; isolate indicators are bidirectional. The anchoring assumptions are justified by the preceding profile argument.

### Independent SAT/LRAT replay

I regenerated all three DIMACS instances and binary LRAT proofs with CaDiCaL 2.1.2 and Lean 4.36.0-rc2. All six SHA256 values match Agent 17's manifest exactly. I also strengthened the shared Lean runner in this commit: its successful branch now binds the Boolean result and explicitly applies LRAT.check_sound, constructing cnf.Unsat in the Lean type context.

| Case | Variables | Clauses | LRAT steps | CNF SHA256 | LRAT SHA256 |
|---|---:|---:|---:|---|---|
| k=36, 18+18, no isolates | 3,725 | 40,450 | 644,112 | fdc7f8efd38e23d08432cb12757fbcb274fccb264076f0453d70627bd1019b4d | 9843022ae49975a85b59647148eb6be2c2c6360238a1068efb3c0b77168fd797 |
| k=37, 19+18, no isolates | 3,739 | 41,146 | 737,986 | e2279c1ac36385c580b5044c5f5b4dfa78fc7f34100b6f86ba5ea8b4d5179ca7 | 66d9d2d09437274d95cc37bac9052d4d219f52d4b3c73cc90dc9c34303421962 |
| k=37, 19+18, one larger-parity isolate | 4,313 | 43,321 | 313,102 | f1e04c1cb2192e7699a02346485e97ef5e97e1aa395750adb8489094f047674a | 3e1a9055a45610bcbb157fddfbdc523b33f41c4294fd896efc40b86f3b08cbb6 |

The Lean library theorem LRAT.check_sound states that a successful check implies cnf.Unsat. The updated runner applies that theorem explicitly. The DIMACS parser and the mathematical equivalence of the generator to the LIC definition are not formalized as one end-to-end Lean theorem; these parts were checked by reconstructing the clauses and matching the exact CNF hashes. The large LRAT files are generated on demand rather than committed. This is a sound, reproducible SAT/LRAT lower-bound proof, not a fully formalized theorem about the original graph construction.

Therefore no 37-word code exists; adding codewords preserves the LIC property, so no smaller code exists. The external upper bound 40 is outside this review. Q8 remains 38 <= M^L(8) <= 40, not solved exactly.

## Q10: M^L(10) >= 119 — ACCEPT

### Exact source pins

- Agent 17 isolate-repair proof: commit 7b204877931689e7a90d5fec0adf3b3256e49839, blob 539f43f21a4f529e3e19fe5e81f022c9863ab06c.
- Exact integer census: commit 76d427d49664941c4f2d085ac72e2941607e19f4, blob b50f53307917129b48ac4a59d9a72941d358fd49.
- External dependency K(9,1)=62: Ostergard--Blass, IEEE Transactions on Information Theory 47(6) (2001), 2556--2557, DOI https://doi.org/10.1109/18.945268.

For a same-parity isolate set S of size s, let G(S) join pairs at distance two, alpha=alpha(G(S)), m be a maximum matching size, and c(S) the minimum number of opposite-parity open balls covering S. Deleting an independent set of isolates of size alpha preserves the opposite-parity near-cover: isolate-neighbours have another code neighbour and the deleted open balls are pairwise disjoint. Filling the holes caused by isolates on the other parity gives the necessary projected-cover inequalities

    a+c(S_Q)-alpha(S_P) >= 62,
    b+c(S_P)-alpha(S_Q) >= 62.

The cover bounds are sound. A maximum matching gives c(S)<=s-m. A triangle in G(S) has a common opposite neighbour; a clique of size at least five has one as well; the exceptional four-word tetrahedron is coverable by two centres. Remove a maximal family of disjoint triangles. The remainder is triangle-free, so it has an independent set of size T(u)=max{r:r(r+1)/2<=u}. If its maximum matching has size p, the unmatched vertices and one endpoint per matched edge with no unmatched neighbour give the further bound z-2p+T(p)<=alpha. For alpha=2, the complement is triangle-free and supplies a clique of size at least T(s), yielding the recursive cover bound used in the census.

For the edge-potential estimate, write j_v=|N(v) intersect S|, N_r=|{v:j_v=r}|, and E=|E(G(S))|. Pair counting gives 4E=sum_v j_v(j_v-1). Define U(S)=sum_v binom((j_v-1)_+,2) and f(0)=f(1)=0, f(s)=max_{1<=u<s}(f(u)+f(s-u)+min(u,s-u)). Splitting S by a coordinate shows E<=f(s)+U(S): cross-distance-two edges from the smaller slice are at most its size plus the potential increase, and the other slice's potential increase is nonnegative. Hence

    ns-4f(s) <= N_1 + sum_{j>=3}(j-2)^2 N_j.

The isolate LIC condition gives Delta=2O-ns >= N_1 + sum_{j>=3}(j-2)N_j, where O is the component-neighbourhood overlap on the opposite parity. Combining these yields the stated lower bound on J=max_v j_v. Caro--Wei gives E>=ceil(s(s-alpha)/(2alpha)); the endpoints of a maximum matching form a vertex cover, giving E<=min{binom(s,2), binom(2m,2)+2m(s-2m)}. These are the necessary integer constraints enumerated by repairs.

I reran the pinned integer script without modification:

| Candidate size | Surviving profiles | Repair tuples |
|---:|---:|---:|
| 116 | 0 | 0 |
| 117 | 0 | 0 |
| 118 | 0 | 0 |
| 119 | 11 | 22 |

All eleven 119-profiles have parity sizes 65+54, with 18--22 isolates on the larger parity and none on the smaller. Thus the exact census excludes every code of size at most 118, while correctly leaving eleven profiles at size 119. As a finite sanity check only, I exhaustively checked every same-parity subset in Q2, Q3, and Q4 against the edge-potential, cover-number, and multiplicity bounds; all passed.

K(9,1)=62 is a published computer-aided covering-code theorem, not independently reconstructed here; it is used only as a lower bound for the projected ordinary covering problem. The result is a rigorous partial lower bound, not an exact Q10 solution.

## Stronger repository candidate and novelty

The repository also contains Agent 8's separate candidate M^L(10)>=120, using this 119-profile census plus a three-anchor cover theorem. I replayed its 16-word shared-region DP: 47,321 admissible masks have cover-number histogram (1,192,5640,34312,7176,0). This confirms that finite subcomputation only; the three-anchor structural theorem is outside Issue #262 and is not accepted by this review. The accepted >=119 theorem is a verified supporting lower bound; the stronger >=120 claim remains a candidate pending its own proof review.

The 2024 source's Q8/Q10 intervals and the accessible 2026 Q8 report do not settle either exact value. The broader supplementary archive associated with the latter remains inaccessible in the repository's prior audit; no comprehensive priority or novelty clearance is given here. No complete original problem is solved and the verified distinct-solution count does not change.

## Reproduction

With Lean 4.36.0-rc2 and its bundled CaDiCaL 2.1.2 on PATH:

~~~bash
python3 q8-exact-lower-agent17.py /tmp/q8-replay cadical lean
python3 isolate-repair-profiles-agent17.py
~~~

The first command regenerates the three CNFs and binary LRAT proofs and checks them. The updated runner explicitly applies LRAT.check_sound. The second reproduces the Q10 profile census. Neither partial theorem is promoted to a complete solution.
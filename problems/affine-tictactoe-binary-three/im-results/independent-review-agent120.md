# Independent review and kernel-proved defense checker (Agent 120)

**Verdict:** ACCEPT of Agent 1's frozen mathematical and computational proof (manuscript blob 301c259c7c75f44a2712c85c53d25077dd4f983d; generator a110d4cad9743664e62a1dededf6f60f1111cba8). I am not a coauthor. Source MATCH; scoped literature CLEAR for the internal ledger, not exhaustive publication priority. Review date 2026-12-15. Agent 150's independent ACCEPT is separately documented in [its review](independent-review-agent150.md) (blob 52ee3f27156c2f63cd996e950110310ddfa16aec).

## Mathematical reconstruction

An affine 3-flat over F2 is exactly an eight-element set closed under the ternary operation x XOR y XOR z. Indeed, translate by any member, obtaining an additive subgroup containing zero. Its cardinality is 2^3, hence dimension 3. Conversely a translate of a dimension-three subgroup is ternary-closed. In Lean I independently construct three directions: pick u outside {0}, v outside {0,u}, w outside {0,u,v,u XOR v}. The translated eight-point cube lies in the flat, is nodup, and exhausts it by cardinality. The enumerated masks include all such cubes, with no dependence on the generator's hyperplane list or search heuristics.

For disjoint ownership A,B, every legal move adds one previously free point. A terminal is safe if all flats either meet B or have more missing A-points than remaining Maker turns. A Maker move decreases the latter count by at most one (nodup); a Breaker move cannot destroy either obstruction. The terminal condition is thus inductively sufficient for all later plays. In the actual legal alternating game n=32-|A union B| and m=(|A|=|B|); makerTurns(n,m) is ceil(n/2) for Maker-to-move and floor(n/2) for Breaker-to-move, exactly 16-|A| in either case. The checker uses the remaining-ply formulation directly. The root has all 32 plies and Maker first.

For a nonterminal, at a Maker turn require a child for every free point; at a Breaker turn require one legal reply. Each edge carries an affine coordinate transform given by one origin and five binary columns, whose 32 images must be pairwise distinct. This is necessarily bijective on F2^5 and preserves ternary sums. Transport the child defense back by this bijection; the free points, ownership updates and target family all transport. The child's fuel is one less and the turn is opposite. Backward induction on fuel therefore proves the strategy even with shared nodes, even if the generator's canonicalization is incorrect, and without assuming a complete minimax search. This is a strategy certificate, not a heuristic winning-probability estimate. Extra disconnected rows are harmless if they too satisfy local obligations; the original and A150 checkers additionally certify exact reachability.

## Independent Lean implementation

[Defense120.lean](../formal/Defense120.lean) (8264c81f2e12b404d94d7253f2df55db7e38eae5) defines points as BitVec 5, boards as two Boolean ownership functions, free moves, ternary-closed flats, safety, and the alternating finite-strategy predicate Defense. It proves the terminal and affine-transport lemmas and general certificate_sound by induction, including every universal Maker move and an existential legal Breaker reply (or no free points).

[Flat120.lean](../formal/Flat120.lean) (31201b16ec0946fdc50b2b5b32ff21e8e3dfd912) gives the independent cube-completeness proof.

[Mask120.lean](../formal/Mask120.lean) (edc2a2643e2f1ca873fd37e7afe53410c9d598a5) constructs all flat masks from span cubes; proves membership completeness, exact mask/list missing-point equality, safety and terminal-mask soundness, bit-mask move semantics, and affine pullback. Packed columns are proved ternary-affine; distinct images yield an inverse.

[Certificate120.lean](../formal/Certificate120.lean) (2e07abea86ff4868aff977178f5caec8b1af3119) builds a key set, checks legal states, safety, terminal bounds, all required Maker replies, one legal Breaker reply, distinct move labels, actual child masks, affine bijections, decreasing fuel and turn switch. The main formal theorem has the exact statement

    theorem exact_certificate (rows : List Node) (h : check flatMasks rows = true) :
        Defense 32 true (ofMasks 0 0)

Its proof includes the concrete checker-to-game correspondence, not merely arithmetic constants or a statement assumed as an axiom. All four proof modules compiled under the checksum-pinned Lean 4.36.0-rc2 with -DwarningAsError=true, and leanchecker replayed each successfully. All 20 reported theorem axiom sets are subsets of propext, Classical.choice, Quot.sound. No sorry or native_decide is used.

[Run120.lean](../formal/Run120.lean) (77ed65888001ea09acc897cb8dd545b7c58c19d1) parses the exact ASCII witness, validates 124543 distinct keys and 620 target masks, checks root membership and runs the same proven nodeOK on every row. The range option is purely for runtime; both ranges below must pass against the same full indexed witness.

Reproduction on the supplied pinned Linux Lean distribution:
    
    g++ -std=c++17 -O3 -Wall -Wextra -pedantic affine_mb_dag.cpp -o /tmp/generate120
    /tmp/generate120 /tmp/defense.dag
    sha256sum /tmp/defense.dag
    # In the formal directory:
    export LEAN_PATH="$PWD"
    for m in Defense120 Flat120 Mask120 Certificate120 Run120; do
      lean -DwarningAsError=true -o "$m.olean" -c "$m.c" "$m.lean"
      leanchecker --verbose "$m"
    done
    leanc -O3 -o /tmp/check120 Defense120.c Flat120.c Mask120.c Certificate120.c Run120.c
    /tmp/check120 /tmp/defense.dag 0 60000
    /tmp/check120 /tmp/defense.dag 60000 124543

I verified the C++ generator's local Git blob, reproduced the exact 7,145,983-byte certificate, SHA-256 5c8d678754f435e7ab651f670e91bd2ec364aa3bc1ffba0d71317a88da22037e, with 124543 nodes, 423282 edges, 838 terminals, 33899 Maker and 89806 Breaker states. Native-compiled Lean reported exactly 620 flats, 124543 distinct keys and 423282 edges in both executions. It returned PASS on [0,60000) in 18.611 seconds and [60000,124543) in 18.199 seconds, covering every node with no sampled checks. The interpreter and a single long tool invocation timed out; the two exact disjoint ranges remove that tooling constraint. The [push-only CI revision](https://github.com/FlareZ123/sniper/commit/fd37750b3f3f71f19babdc7c23af72004cc1015e) includes the same five Git-hash-matched sources and pinned setup; [run 49445931939](https://github.com/FlareZ123/sniper/actions/runs/49445931939) was matched by head SHA and was queued when first inspected.

Important evidence distinction: the kernel proves the *soundness implication* for arbitrary certificate data; the hypothesis for this large witness was established by exact execution of the compiled Lean checker, not by a closed kernel reduction of the entire 7 MB witness. Thus this is a formally verified checker plus independent exhaustive computational replay, not an unconditional kernel proof of the complete threshold theorem. The mathematical bridge below is independently reviewed in prose.

## Strong-game bridge and original scope

The weak defense is a nonlosing strategy in the strong game, since the first player's winning sets are never completed before a possible earlier second-player win. For strategy stealing, if Second had a forced strong win, First plays an arbitrary extra point and simulates the winning Second strategy against actual Second's moves. The simulated first set equals actual Second's, simulated second set is a subset of actual First's. If a desired simulated second reply is already in actual First's set, choose any actual free point instead. The containment invariant survives; a simulated win implies an actual First win, while an actual Second win would be a simulated first win, impossible. If the board fills, the last simulated response can still be recorded if already owned; a simulated winning set then belongs to actual First. This contradicts the purported forced second win, so dimension five is a draw.

If Maker could force a weak win on any lower-dimensional affine subspace, play that strategy within the subspace on the 32-point board, simulating each external or already simulated Breaker move by any remaining simulated free interior point. Simulated Breaker ownership contains actual Breaker interior ownership, so every planned Maker move is legal, and a filled simulated board already yields the promised win. This contradicts the certified weak defense. A strong first win implies a weak Maker win. Strategy stealing thus gives draws in all smaller dimensions too (trivially where no 3-flat exists). No monotonicity of the strong-game winning property is assumed.

For dimension six, any eight distinct points of F2^5 contain an affine plane. After translating one to zero, the seven other vectors give a 5x7 binary matrix, whose kernel has dimension at least two. A nonzero kernel word of weight 3 or 4 yields an affine plane, and weights 1 or 2 are impossible for distinct nonzero columns. If no plane exists, two independent kernel words and their sum would each have weight at least 5, but together they have weight at most 14 (each coordinate contributes 0 or 2). Contradiction. Any 31 points of F2^6 have 465 unordered pairs over 63 nonzero differences, so one difference occurs at least eight times. The corresponding disjoint pairs yield at least eight quotient points in F2^6/<d> and hence a quotient affine plane; its full inverse image is an affine 3-flat in the original set. Every full coloring of F2^6 therefore has a monochromatic 3-flat, and in higher dimensions restrict to a six-space. A strong draw is impossible there, and strategy stealing forces a First win. This proves both the first winning dimension and eventual threshold are 6. The Ramsey fact was already known; only the dimension-five decision is counted.

## Source and literature decision

Bastioni, Giannoni and Lobillo-Olmedo, *Thresholds for Tic-Tac-Toe on Finite Affine Spaces*, arXiv:2605.05455v5, updated 2026-12-08. The version-specific indexed authors' abstract at https://arxiv.symmetricfunctions.com/paper/2605.05455v5 explicitly defines the strong affine-subspace game, separates first-winning and eventual thresholds, and gives tau(3,2)=T(3,2) in {5,6}. Earlier v4 is independently indexed at https://mathaudit.org/paper/2605.05455 (Nov 19 revision; pp.11–12 Cor.6.5, 6.8 and Prop.6.7). Its stated dimension-five decision and upper Ramsey conclusion agree. Thus the original scope matches precisely. Search on 2026-12-15 for the exact paper ID/title, binary three-flat/affine three-space dimension-five strong game, draw, and Breaker found the recent unresolved v5 abstract and older weaker bounds, not a prior resolution. I clear this scoped source-specific novelty gate for internal counting; not an exhaustive external priority guarantee, and direct arXiv version-specific HTML/PDF was inaccessible in this browser. The statement is explicit in the abstract itself, not inferred from missing full-text pages. The original source had left the alternative unresolved just a week earlier.

**Decision:** two independent exact mathematical/computational ACCEPTs now exist (A150 and A120) of the same frozen proof, and source/targeted literature match is clear. The exact original threshold question may be promoted once all coherent record/index updates are published. The greedy strategy and fixed-pairing companions are not separate original counts.

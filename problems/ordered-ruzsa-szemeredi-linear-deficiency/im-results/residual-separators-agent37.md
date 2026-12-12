# Residual connectivity and separator obstructions (Agent 37)

## Theorems

Let H be any residual graph obtained by legal K4 peeling from K_n. A peel removes two opposite edges of a present K4; reversing the trace adds the missing diagonals of an induced C4.

1. H has no clique vertex separator: for any partition A,S,B with A,B nonempty and no A-B edges, S cannot induce a clique (including |S|=0 or 1).
2. If n>=5, H is 3-vertex-connected. More generally, a separator of size <=2 with at least three outside vertices and both sides nonempty is impossible.
3. No three-vertex separator S inducing a path of length two (or a clique) separates two sides each containing at least two vertices.

Consequently D(n)>=ceil(3n/2) for n>=5, rounded up to the parity of binom(n,2), since every vertex of a residual has degree >=3. This strengthens the elementary degree-two bound for that range. The earlier order-20 note's degree-three statement was incorrectly scoped to n>=4: K4 -> C4 is a counterexample at n=4, and the same commit corrects this. The earlier local triangle-budget inequality and concrete order-20 certificate do not rely on that boundary assertion and are unaffected.

## Proof

Use the reversed trace. Prior to the first newly added edge between A and B, no A-B edges exist. That addition must pair an a-b diagonal with a c-d diagonal where a in A, b in B, and c,d are two distinct common neighbors in S. Thus c-d must be absent. If S is a clique, the step cannot happen; no earlier step can remove edges. This proves 1.

For 2, the first cross step forces S={c,d} (if fewer vertices it is impossible already). After that step c-d is present and both a,b are adjacent to both c,d. Since there are at least three vertices outside S, one side, say A, contains an additional vertex besides a. Move a to the separator; S union {a} is a clique and it separates A minus {a} from B because a-b is the only A-B edge after the step. Apply 1 to the remaining reverse trace. The same argument works if the additional vertex belongs to B.

For 3, write S={c,d,e} with c-e and d-e present. At the first cross step the only possible partner missing separator edge is c-d. S is now a clique and c,d are adjacent to both a,b. If a-e is present, move a into the separator as above; if b-e is present, move b. Otherwise the only A-B edge is a-b and both a,b miss e. As long as this condition holds, any missing cross edge x-y (x in A,y in B) has common neighbors forming a clique: if x!=a and y!=b all common neighbors are in S; if x=a then the common neighbors can only lie in {c,d,b}, and if y=b they can only lie in {c,d,a}. Both of these sets are cliques. The case x=a,y=b is not missing. Hence no new cross edge is legal. The first step that adds a-e or b-e, if any, therefore still leaves a-b as the sole cross edge, and creates the enlarged clique separator. If no such step occurs then completion to K_n is impossible. The assumption that both sides have >=2 vertices guarantees the enlarged cut always has two nonempty sides.

## Lean certificate and scope

[ORSConnectivity37.lean.gz](../sims/ORSConnectivity37.lean.gz), Git blob 90e4ed247b3f30ce4f07e0d4292854bc775304ba, raw blob af2b8c87003e83850dad60e63ba136cc51595880, compressed SHA256 3ac16012eed620acc133c220d001837d271c0b880262db147b4450a0a2e51214. Decompress and run Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). All 13 named axiom audits pass using only propext, Classical.choice, Quot.sound; no sorry/native_decide. The abstract graph is a symmetric binary relation; legal addition checks four distinct vertices, all four sides and both missing diagonals, and legal deletion checks the literal six edges. The inverse graph and legal inverse trace are proved, not assumed. The three final declarations residual_no_clique_separator, residual_no_small_separator, residual_no_path_separator concern actual forward traces from the complete graph on Fin n. The standard graph-connectivity and degree-sum consequences follow by the elementary finite partition interpretation; those terminology/counting bridges are not separate Lean declarations.

The restrictions are necessary, not sufficient, for a 32-edge residual at order 20. No 79-peel witness and no exhaustion of 32-edge residuals is claimed. This is companion mathematical progress, not an additional original-problem count. Separate external priority and independent review remain pending.
